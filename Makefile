.PHONY: update isocountry isocurrency isomic

update: isocountry isocurrency isomic

isocountry:
	@Rscript data-raw/isocountry.R

isocurrency: isocountry
	@Rscript data-raw/isocurrency.R

isomic:
	@Rscript data-raw/isomic.R
