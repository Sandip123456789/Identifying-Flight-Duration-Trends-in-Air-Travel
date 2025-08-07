# Import required packages
library(dplyr)
library(readr)

# Load the data
flights <- read_csv("flights2022-h2.csv")
airlines <- read_csv("airlines.csv")
airports <- read_csv("airports.csv")

# Join the flights, airlines, and airports data frames together
all_join <- flights %>%
  left_join(airlines, by="carrier") %>%
  rename(airline_name = name) %>%
  left_join(airports, by=c("dest" = "faa")) %>%
  rename(airport_name = name)

# Find flight duration in hours
transformed_data <- all_join %>%
  mutate(flight_duration = air_time/60)

#Analyzing average flight duration and number of flights for each airline and airport combination
analysis_output <- transformed_data %>%
  group_by(airline_name, airport_name) %>%
  summarize(avg_flight_duration = mean(flight_duration, na.rm = TRUE), count = n()) %>%
  ungroup()

