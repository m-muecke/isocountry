# Changelog

## isocountry (development version)

## isocountry 0.9.0

CRAN release: 2026-12-09

### Breaking changes

- All datasets are now plain data frames instead of tibbles, and the
  package no longer depends on tibble. Use
  [`tibble::as_tibble()`](https://tibble.tidyverse.org/reference/as_tibble.html)
  if you prefer tibbles.
- `isocountry`’s `country_code` column (the ISO 3166-1 numeric code) is
  renamed to `country_number` to match `isocurrency` and
  `isocurrency_historical`. Code that uses `isocountry$country_code` now
  gets `NULL` without a warning, so update it to use `country_number`.
  The alpha-2 code is still `alpha_2` in `isocountry` and `country_code`
  in the other datasets.
- `isocountry`’s `region_code`, `subregion_code`,
  `intermediate_region_code`, and `m49_code` columns are now three-digit
  strings as defined by the UN M49 standard, e.g. `"004"` instead of
  `4`, so `m49_code` matches `country_number`.
- `isocurrency`’s `country_name` column now uses the names from
  `isocountry`, e.g. “Bahamas” instead of “Bahamas (the)” and “Naoero”
  instead of “Nauru”. Code that filters or joins on the old names now
  silently finds no match, so use `country_code` instead.
- `isocurrency`’s new `currency_minor_unit` and `is_fund` columns come
  before the country columns, so code that indexes `isocurrency` by
  position needs updating.

### New features

- `isocurrency` is now built from the official ISO 4217 lists published
  by SIX instead of iban.com. Currency names follow SIX, which changes
  “Caribbean guilder” to “Caribbean Guilder”.
- `isocurrency` gains a `currency_minor_unit` column with the number of
  decimal places of each currency, e.g. `2` for the euro.
- `isocurrency` gains an `is_fund` column that flags funds codes such as
  `"CHE"` for “WIR Euro” and `"USN"` for “US Dollar (Next day)”.
- New `isocurrency_historical` dataset with ISO 4217 currencies that
  have been withdrawn for a country, e.g. the national currencies
  replaced by the euro.
- New `isomic` dataset with ISO 10383 market identifier codes (MICs) for
  exchanges and other trading venues.

## isocountry 0.8.0

CRAN release: 2026-09-17

- `isocountry` now uses the ISO 3166-1 name “Naoero” for Nauru (NR).

## isocountry 0.7.0

CRAN release: 2026-08-21

- Updated the `isocurrency` data to the latest version (2026-08).

## isocountry 0.6.1

CRAN release: 2026-06-29

- The `isocurrency` data now includes Eswatini (currency code SZL),
  which was previously dropped due to a country name mismatch (the
  source still lists it as “Swaziland”).

## isocountry 0.6.0

CRAN release: 2026-02-05

- Updated the `isocurrency` data to the latest version (2026-02).

## isocountry 0.5.0

CRAN release: 2025-07-11

- Updated the `isocurrency` data to the latest version (2025-07).
- Added OECD, EU, EMU, and EEA membership status to the `isocountry`
  data ([\#31](https://github.com/m-muecke/isocountry/issues/31)).

## isocountry 0.4.0

CRAN release: 2025-06-06

- Updated the `isocurrency` data to the latest version (2025-06).

## isocountry 0.3.0

CRAN release: 2024-11-28

- Updated the `isocountry` data to the latest version (2024-11).

## isocountry 0.2.0

CRAN release: 2024-04-09

- Updated the `isocountry` data to the latest version (2024-04).

## isocountry 0.1.0

CRAN release: 2024-01-31

- Initial CRAN submission.
