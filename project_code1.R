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


