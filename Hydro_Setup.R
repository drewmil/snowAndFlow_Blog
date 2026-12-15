packageLoad <-
  function(x) {
    for (i in 1:length(x)) {
      if (!x[i] %in% installed.packages()) {
        install.packages(x[i])
      }
      library(x[i], character.only = TRUE)
    }
  }


packages <- c(
  "tidyverse",
  "palmerpenguins",
  "markdown",
  "ggthemes",
  "RColorBrewer",
  "viridis",
  "plotly",
  "patchwork",
  "lterdatasampler",
  "rstatix",
  "dataRetrieval",
  "ggpubr",
  "zoo", 
  "lubridate", 
  "snotelr",
  "climateR",
  "sf",
  "dataRetrieval",
  "hydrogeofetch",
  "terra",
  "leaflet",
  "gt",
  "DT",
  "jsonlite",
  "xml2",
  "mapview"
)

packageLoad(packages)
