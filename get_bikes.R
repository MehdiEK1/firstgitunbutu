### V2: Hent ét API-kald og gem som RDS (OSLO VERSION)

library(httr)
library(jsonlite)

# 1. Hent data fra citybik.es (OSLO)
url <- "https://api.citybik.es/v2/networks/oslo-bysykkel"
response <- GET(url)

# 2. Print for debugging
raw_json <- content(response, "text", encoding = "UTF-8")
print(raw_json)

# 3. Parse JSON → liste
data_parsed <- fromJSON(raw_json, flatten = TRUE)

# 4. Dataframe med stations
stations <- data_parsed$network$stations

# 5. Lav timestamp til filnavn
timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
filename <- paste0("oslo_", timestamp, ".rds")

# 6. Gem RDS
saveRDS(stations, filename)

# 7. Bekræft
print(paste("Saved file:", filename))
