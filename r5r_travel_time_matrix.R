# ------------------------------------------------------------------------
# Travel Time Matrix Calculation using R5R
# Munich Hospital Accessibility Analysis - Older Population (60+)
#
# Computes travel times from hospital locations (origins) to nearby public
# transport stops (destinations) using a combined Walk + Transit mode,
# reflecting a slower walking speed appropriate for older adults.
#
# Reconstructed from the code screenshot (Figure 10) in the report.
# Adjust file paths below to match your local R5R data directory.
# ------------------------------------------------------------------------

options(java.parameters = "-Xmx4G")

# 1) Build transport network, pointing to the path where OSM and GTFS data are stored
library(r5r)
path <- "C:/Users/maham/Desktop/R5latest/R5DATA"
r5r_core <- setup_r5(data_path = path, verbose = FALSE)

# 2) Load origin/destination points and set arguments
o_points <- read.csv("C:/Users/chat/Desktop/R5latest/R5DATA/Hospitals.csv")
d_points <- read.csv("C:/Users/chat/Desktop/R5latest/R5DATA/PT_stops.csv")

mode <- c("WALK", "TRANSIT")
max_walk_time <- 10      # minutes
walk_speed <- 2.5        # kph (slower pace for older population)
max_trip_duration <- 30  # minutes
departure_datetime <- as.POSIXct("14-08-2024 14:00:00",
                                  format = "%d-%m-%Y %H:%M:%S")

# 3) Calculate a travel time matrix
ttm <- travel_time_matrix(r5r_core = r5r_core,
                           origins = o_points,
                           destinations = d_points,
                           mode = mode,
                           walk_speed = walk_speed,
                           departure_datetime = departure_datetime,
                           max_walk_time = max_walk_time,
                           max_trip_duration = max_trip_duration)

# 4) Write results to CSV for isochrone generation in QGIS
location <- paste0("C:/Users/chat/Desktop/R5latest/R5DATA/ttm_munich.csv")
write.csv(ttm, location, row.names = FALSE)

# ------------------------------------------------------------------------
# Note: ttm.csv is used as the input travel-time file for isochrone
# generation (30-min combined walk+transit, and 15-min walking-only) in QGIS.
# ------------------------------------------------------------------------
