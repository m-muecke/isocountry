# ISO currency codes

ISO 4217 currency codes (list one) with the number of minor units and
the countries using each currency. Country names and codes are taken
from
[isocountry](https://m-muecke.github.io/isocountry/reference/isocountry.md).
Entries without a country are not included, e.g. `"XDR"`, the special
drawing right of the International Monetary Fund, `"XAU"` for gold, and
`"XXX"` for transactions without a currency.

## Usage

``` r
isocurrency
```

## Format

A data frame with 8 variables and one row per currency and country:

- currency_name:

  ISO currency name

- currency_code:

  ISO 4217 alphabetic code, e.g. `"AFN"`

- currency_number:

  ISO 4217 numeric code, e.g. `"971"`

- currency_minor_unit:

  number of digits after the decimal separator

- is_fund:

  is the code a funds code rather than a currency, e.g. `"CHE"` for the
  WIR Euro

- country_name:

  ISO country name

- country_code:

  ISO 3166-1 alpha-2 code, e.g. `"AF"`

- country_number:

  ISO 3166-1 numeric code, e.g. `"004"`

## Source

Published free of charge by SIX, the ISO 4217 maintenance agency, at
<https://www.six-group.com/en/products-services/financial-information/market-reference-data/data-standards.html>.
ISO permits free use of the ISO 4217 currency codes.

## Details

Some countries have funds codes next to their currency, e.g. `"CHE"` and
`"CHW"` for Switzerland or `"USN"` for the United States of America.
Drop the rows where `is_fund` is `TRUE` to keep only the currencies.

Antarctica, the State of Palestine, and South Georgia and the South
Sandwich Islands have no rows because ISO 4217 lists no currency for
them.

## See also

[isocurrency_historical](https://m-muecke.github.io/isocountry/reference/isocurrency_historical.md)
for withdrawn currencies.

## Examples

``` r
head(isocurrency)
#>    currency_name currency_code currency_number currency_minor_unit is_fund
#> 1        Afghani           AFN             971                   2   FALSE
#> 2           Euro           EUR             978                   2   FALSE
#> 3            Lek           ALL             008                   2   FALSE
#> 4 Algerian Dinar           DZD             012                   2   FALSE
#> 5      US Dollar           USD             840                   2   FALSE
#> 6           Euro           EUR             978                   2   FALSE
#>     country_name country_code country_number
#> 1    Afghanistan           AF            004
#> 2  Åland Islands           AX            248
#> 3        Albania           AL            008
#> 4        Algeria           DZ            012
#> 5 American Samoa           AS            016
#> 6        Andorra           AD            020
```
