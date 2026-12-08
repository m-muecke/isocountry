# Historical ISO currency codes

ISO 4217 currencies that have been withdrawn for a country (list three),
e.g. the national currencies replaced by the euro. A few of the codes
are still in
[isocurrency](https://m-muecke.github.io/isocountry/reference/isocurrency.md),
either for another country, e.g. `"IDR"`, withdrawn for Timor-Leste, or
under a new currency name, e.g. `"TRY"`, formerly the New Turkish Lira.
Country names and codes are taken from
[isocountry](https://m-muecke.github.io/isocountry/reference/isocountry.md)
where the country still exists. Former countries, e.g. Czechoslovakia,
and the European Monetary Co-operation Fund keep their own name and have
`NA` codes. Codes that SIX lists without a country or institution, e.g.
`"XFO"` for the gold franc, are not included.

## Usage

``` r
isocurrency_historical
```

## Format

A data frame with 7 variables and one row per withdrawn currency,
country, and withdrawal date:

- currency_name:

  ISO currency name

- currency_code:

  ISO 4217 alphabetic code, e.g. `"DEM"`

- currency_number:

  ISO 4217 numeric code, e.g. `"276"`

- withdrawal_date:

  withdrawal date as `"YYYY-MM"`, or a range such as `"1989 to 1990"` or
  `"1990-07 to 1990-09"`

- country_name:

  country name

- country_code:

  ISO 3166-1 alpha-2 code, e.g. `"AF"`

- country_number:

  ISO 3166-1 numeric code, e.g. `"004"`

## Source

Published free of charge by SIX, the ISO 4217 maintenance agency, at
<https://www.six-group.com/en/products-services/financial-information/market-reference-data/data-standards.html>.
ISO permits free use of the ISO 4217 currency codes.

## See also

[isocurrency](https://m-muecke.github.io/isocountry/reference/isocurrency.md)
for current currencies.

## Examples

``` r
head(isocurrency_historical)
#>     currency_name currency_code currency_number withdrawal_date  country_name
#> 1         Afghani           AFA             004         2003-01   Afghanistan
#> 2          Markka           FIM             246         2002-03 Åland Islands
#> 3         Old Lek           ALK             008         1989-12       Albania
#> 4 Andorran Peseta           ADP             020         2003-07       Andorra
#> 5  Spanish Peseta           ESP             724         2002-03       Andorra
#> 6    French Franc           FRF             250         2002-03       Andorra
#>   country_code country_number
#> 1           AF            004
#> 2           AX            248
#> 3           AL            008
#> 4           AD            020
#> 5           AD            020
#> 6           AD            020
```
