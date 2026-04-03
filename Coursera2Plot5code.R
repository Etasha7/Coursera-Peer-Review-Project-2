# STEP 1: LOAD THE DATASETS
# Ensure summarySCC_PM25.rds and Source_Classification_Code.rds 
# are in your current working directory.

# This first file contains the 6 million+ rows of PM2.5 emissions data
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

# This second file provides a mapping for the Source Classification Codes (SCC)
if(!exists("SCC")){
  SCC <- readRDS("Source_Classification_Code.rds")}




# plot5.R

library(ggplot2)

# 1. LOAD DATA
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

# 2. SUBSET AND AGGREGATE
# Filter for Baltimore City (fips == "24510") AND motor vehicles (type == "ON-ROAD")
baltimore_vehicles <- subset(NEI, fips == "24510" & type == "ON-ROAD")

# Summing emissions by year
vehicle_totals <- aggregate(Emissions ~ year, baltimore_vehicles, sum)

# 3. SHOW ON SCREEN (RStudio Plots Pane)
g <- ggplot(vehicle_totals, aes(factor(year), Emissions)) +
  geom_bar(stat = "identity", fill = "steelblue", width = 0.6) +
  labs(title = "Motor Vehicle PM2.5 Emissions in Baltimore City",
       subtitle = "1999 - 2008",
       x = "Year", 
       y = "Total PM2.5 Emissions (Tons)") +
  theme_classic()

print(g)

# 4. SAVE TO FILE (Creates the PNG)
png("plot5.png", width=480, height=480)
print(g)
dev.off()