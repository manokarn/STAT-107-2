# functions to clean dataset before analysis

# preprocess convert any games with NA as their year to numeric
# and drops games where year/publisher is missing
preprocess_data <- function(df) {
  df |>
    suppressWarnings(mutate(Year = as.numeric(Year))) |>
    filter(!is.na(Year)) |>
    filter(Publisher != "N/A")
}