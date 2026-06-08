#Add new .env variables (access to database)
readRenviron(here::here(".env"))

#functions
# importation des fonctions de base à partir du fichier
source(here::here("fonctions", "function_import_from_mosaic.R"))
source(here::here("fonctions", "function_encoding_utf8.R"))

query <- read_sql_query(here::here("sql", "chiffres_cles_spipoll_charles_2025.sql"))
chiffres_cles_spipoll <- import_from_mosaic(query,
                                            database_name = "spgp",
                                            force_UTF8 = TRUE)
readr::write_excel_csv2(chiffres_cles_spipoll, paste0("chiffres_cles_spipoll_", Sys.Date(), ".csv"))
