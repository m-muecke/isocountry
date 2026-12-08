library(data.table, warn.conflicts = FALSE)
library(xml2)

source("data-raw/utils.R")

base_url <- "https://www.six-group.com/dam/download/financial-information/data-center/iso-currrency/lists"

read_six <- function(file, entry) {
  entries <- read_xml(file.path(base_url, file)) |> xml_find_all(entry)
  fields <- c("CtryNm", "CcyNm", "Ccy", "CcyNbr", "CcyMnrUnts", "WthdrwlDt")
  data <- setDT(lapply(setNames(nm = fields), function(field) {
    squish(xml_text(xml_find_first(entries, field)))
  }))
  # SIX marks funds, e.g. "CHE" for the WIR Euro, with an attribute on the currency name
  data[, IsFund := xml_attr(xml_find_first(entries, "CcyNm"), "IsFund")]
  data
}

# SIX uses the ISO 3166 names in upper case, e.g. "KOREA (THE REPUBLIC OF)", while isocountry uses
# e.g. "Korea, Republic of"
normalize_name <- function(x) {
  x |>
    tolower() |>
    gsub("’", "'", x = _) |>
    sub(" \\(the\\)$", "", x = _) |>
    sub(" \\((the )?([^()]+)\\)$", ", \\2", x = _)
}

# names that don't match after normalization, including former names in the historical list
country_overrides <- c(
  "bolivia" = "BO",
  "burma" = "MM",
  "falkland islands (the) [malvinas]" = "FK",
  "holy see, vatican city state" = "VA",
  "lao" = "LA",
  "nauru" = "NR",
  "netherlands" = "NL",
  "saint martin" = "MF",
  "saint-barthélemy" = "BL",
  "southern rhodesia" = "ZW",
  "swaziland" = "SZ",
  "turkey" = "TR",
  "united states" = "US",
  "venezuela" = "VE",
  "vietnam" = "VN",
  "zaire" = "CD"
)

# entries that aren't countries
non_countries <- c(
  "Arab Monetary Fund",
  "European Monetary Co-operation Fund (EMCF)",
  "European Union",
  "International Monetary Fund (IMF)",
  "Member Countries of the African Development Bank Group",
  "Sistema Unitario de Compensacion Regional de Pagos \"Sucre\""
)

# countries in the historical list that no longer exist
former_countries <- c(
  "Czechoslovakia",
  "German Democratic Republic",
  "Netherlands Antilles",
  "Serbia and Montenegro",
  "Union of Soviet Socialist Republics",
  "Yemen, Democratic",
  "Yugoslavia"
)
no_country <- c(non_countries, former_countries)

isocountry <- fread(
  "data-raw/isocountry.csv",
  select = c("alpha_2", "name", "country_number"),
  col.names = c("country_code", "country_name", "country_number"),
  colClasses = "character",
  na.strings = "",
  encoding = "UTF-8"
)

country_lookup <- data.table(
  from = c(
    normalize_name(isocountry$country_name),
    names(country_overrides),
    normalize_name(no_country)
  ),
  to = c(isocountry$country_code, unname(country_overrides), rep(NA, length(no_country))),
  # SIX publishes the names in upper case, so keep our spelling for the ones without a country
  label = c(rep(NA, nrow(isocountry) + length(country_overrides)), no_country)
)

stopifnot("Country lookup names must be unique" = !anyDuplicated(country_lookup$from))

add_country <- function(data) {
  data[, name_key := normalize_name(CtryNm)]
  unmatched <- data[!country_lookup, on = .(name_key = from), unique(CtryNm)]
  if (length(unmatched) > 0L) {
    stop("Unmatched country names: ", toString(unmatched), call. = FALSE)
  }

  data[country_lookup, on = .(name_key = from), let(country_code = i.to, label = i.label)]
  data <- mergelist(list(data, isocountry), on = "country_code", how = "left", mult = "error")
  data[, country_name := fcoalesce(country_name, label)]
  data
}

isocurrency <- read_six("list-one.xml", "//CcyNtry") |>
  _[!is.na(Ccy) & !startsWith(CtryNm, "ZZ")] |>
  add_country() |>
  _[
    !is.na(country_code),
    .(
      currency_name = CcyNm,
      currency_code = Ccy,
      currency_number = CcyNbr,
      currency_minor_unit = as.integer(replace(CcyMnrUnts, CcyMnrUnts == "N.A.", NA)),
      is_fund = IsFund %in% "true",
      country_name,
      country_code,
      country_number
    )
  ] |>
  unique()

stopifnot("Expected at least one fund in `isocurrency`" = any(isocurrency$is_fund))

isocurrency_historical <- read_six("list-three.xml", "//HstrcCcyNtry") |>
  _[!startsWith(CtryNm, "ZZ")] |>
  add_country() |>
  _[, .(
    currency_name = CcyNm,
    currency_code = Ccy,
    currency_number = CcyNbr,
    # SIX writes one year range as "1989-1990" instead of "1989 to 1990"
    withdrawal_date = sub("^([0-9]{4})-([0-9]{4})$", "\\1 to \\2", WthdrwlDt),
    country_name,
    country_code,
    country_number
  )] |>
  unique() |>
  # an entry withdrawn only because the country was renamed, e.g. Swaziland, is still current
  _[!isocurrency, on = .(currency_name, currency_code, country_code)]

stopifnot(
  "`withdrawal_date` must be a date or a range of dates" = all(grepl(
    "^([0-9]{4}-(0[1-9]|1[0-2])( to [0-9]{4}-(0[1-9]|1[0-2]))?|[0-9]{4} to [0-9]{4})$",
    isocurrency_historical$withdrawal_date
  ))
)

setDF(isocurrency)
setDF(isocurrency_historical)

fwrite(isocurrency, "data-raw/isocurrency.csv", quote = TRUE, na = "")
fwrite(isocurrency_historical, "data-raw/isocurrency_historical.csv", quote = TRUE, na = "")
usethis::use_data(isocurrency, isocurrency_historical, overwrite = TRUE)
