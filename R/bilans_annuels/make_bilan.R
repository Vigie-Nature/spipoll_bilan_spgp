#' Visualisation spipoll
#' 
#' @description 
#' Créer des outils pour synthétiser la participation à l'observatoire du Spipoll
#' 
#' @author Charles Thévenin \email{thevenin.charles@gmail.com}
#' 
#' @date 2022/11/04




#packages
library(sf)
library(tmap)
library(RMySQL)
library(here)
library(lubridate)
library(data.table)
library(dplyr)
library(ggplot2)
library(gridExtra)
library(rmarkdown)
library(knitr)
library(cowplot)
library(leaflet)

## Load Project Addins (R Functions and Packages) ----


#Add new .env variables (access to database)
readRenviron(here::here(".env"))

#functions
# importation des fonctions de base à partir du fichier
source(here::here("fonctions", "function_import_from_mosaic.R"))
source(here::here("fonctions", "function_encoding_utf8.R"))

## Global Variables ----

# définir l'année focale du bilan (souvent année en cours - 1)
annee_bilan <- year(Sys.Date())-1

# Ddéfinir recul temporel pour la dataviz
annees_recul <- 1


# palette de couleur du Spipoll, manuellement assignée aux 7 groupes
palette_spipoll <- c("Diptères" = "#FF3300", #orange
                     "Hyménoptères" = "#B5F500", #vert
                     "Coléoptères" = "#D5002A", #rouge
                     "Lépidoptères" = "#FFE800", #jaune
                     "Hemiptères" = "#006C80", #bleu
                     "Arachnides" = "#4D0059", #violet
                     "Autres" = "#333333") #gris
palette_opie <- c("#232323", #noir logo
                  "#129877", #vert logo
                  "#b9b1a6", #gris clair
                  "#1976b7", #bleu
                  "#be385a") #rouge

## Run Project ----

# Créer un dossier spécifique pour l'année dans l'arboresence 
dir.create(here::here("reporting"), showWarnings = FALSE)
dir.create(here::here("reporting", "bilans_annuels"), showWarnings = FALSE)
dir.create(here::here("reporting", "bilans_annuels", paste0(annee_bilan)), showWarnings = FALSE)

# List all R scripts in a sequential order and using the following form:
source(here::here("programs", "bilans_annuels", "01_data_bilans.R"))
source(here::here("programs", "bilans_annuels", "02_tableaux_bilans.R"))
source(here::here("programs", "bilans_annuels", "03_graphiques_bilans.R"))
source(here::here("programs", "bilans_annuels", "04_render_bilans.R"))

