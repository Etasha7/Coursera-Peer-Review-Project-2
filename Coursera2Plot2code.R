# STEP 1: LOAD THE DATASETS
# Ensure summarySCC_PM25.rds and Source_Classification_Code.rds 
# are in your current working directory.

# This first file contains the 6 million+ rows of PM2.5 emissions data
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

# This second file provides a mapping for the Source Classification Codes (SCC)
if(!exists("SCC")){
  SSCC <- readRDS("Source_Classification_Code.rds")}

# 1. LOAD DATA
# Use relative paths so the code runs on any computer.
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

#PLOT 2
# 2. SUBSET AND AGGREGATE
# Filter for Baltimore City, Maryland (fips == "24510")
baltimore_data <- subset(NEI, fips == "24510")

# Summing total emissions by year for Baltimore
baltimore_totals <- aggregate(Emissions ~ year, baltimore_data, sum)

# 3. SHOW ON SCREEN (RStudio Plots Pane)
barplot(
  height = baltimore_totals$Emissions, 
  names.arg = baltimore_totals$year, 
  xlab = "Year", 
  ylab = "PM2.5 Emissions (Tons)",
  main = "Total PM2.5 Emissions in Baltimore City (1999-2008)",
  col = "salmon"
)

# 4. SAVE TO FILE (Creates the PNG)
png("plot2.png", width=480, height=480)
barplot(
  height = baltimore_totals$Emissions, 
  names.arg = baltimore_totals$year, 
  xlab = "Year", 
  ylab = "PM2.5 Emissions (Tons)",
  main = "Total PM2.5 Emissions in Baltimore City (1999-2008)",
  col = "salmon"
)
dev.off()