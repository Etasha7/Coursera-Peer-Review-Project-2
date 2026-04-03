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

# plot3.R
library(ggplot2)

# 1. LOAD DATA
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

# 2. SUBSET AND AGGREGATE
# Filter for Baltimore City
baltimore_data <- subset(NEI, fips == "24510")

# Summing emissions by YEAR and TYPE
baltimore_type_totals <- aggregate(Emissions ~ year + type, baltimore_data, sum)

# 3. SHOW ON SCREEN (RStudio Plots Pane)
# Using the Grammar of Graphics to map color to the 'type' variable
g <- ggplot(baltimore_type_totals, aes(year, Emissions, color = type)) +
  geom_line(size = 1) +
  geom_point(size = 3) +
  labs(title = "PM2.5 Emissions in Baltimore City by Source Type (1999-2008)",
       x = "Year", 
       y = "Total PM2.5 Emissions (Tons)") +
  theme_minimal()

print(g)

# 4. SAVE TO FILE (Creates the PNG)
# Note: ggplot2 objects must be explicitly 'print()'ed or saved to appear in a device
png("plot3.png", width=640, height=480)
print(g)
dev.off()