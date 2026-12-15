
bucket_name <- "piednoir"
csv_path <- "diffusion/projet/input/loto_201911.csv"

loto_raw<- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = csv_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

