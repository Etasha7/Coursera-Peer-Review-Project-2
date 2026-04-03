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

# plot1.R
# 1. LOAD DATA
# CRITICAL: Use relative paths so the code runs on any computer.
# Ensure the .rds files are in the SAME folder as this script.

if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

# 2. AGGREGATE DATA
total_emissions <- aggregate(Emissions ~ year, NEI, sum)

# 3. SHOW ON SCREEN (This makes it appear in RStudio)
barplot(
  height = total_emissions$Emissions / 10^6, 
  names.arg = total_emissions$year, 
  xlab = "Year", 
  ylab = "PM2.5 Emissions (Millions of Tons)",
  main = "Total US PM2.5 Emissions (1999-2008)",
  col = "skyblue"
)

# 4. SAVE TO FILE (This creates the PNG)
png("plot1.png", width=480, height=480)
barplot(
  height = total_emissions$Emissions / 10^6, 
  names.arg = total_emissions$year, 
  xlab = "Year", 
  ylab = "PM2.5 Emissions (Millions of Tons)",
  main = "Total US PM2.5 Emissions (1999-2008)",
  col = "skyblue"
)
dev.off()