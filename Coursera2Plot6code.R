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


# plot6.R

library(ggplot2)

# 1. LOAD DATA
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}

# 2. SUBSET AND PREPARE DATA
# Filter for both Baltimore (24510) and LA (06037) for motor vehicles (ON-ROAD)
compare_data <- subset(NEI, (fips == "24510" | fips == "06037") & type == "ON-ROAD")

# Add a 'city' column with descriptive names instead of FIPS codes
compare_data$city <- ifelse(compare_data$fips == "24510", "Baltimore City", "Los Angeles County")

# Summing emissions by year and city
city_totals <- aggregate(Emissions ~ year + city, compare_data, sum)

# 3. SHOW ON SCREEN (RStudio Plots Pane)
# Faceting allows us to see both cities side-by-side for direct comparison
g <- ggplot(city_totals, aes(factor(year), Emissions, fill = city)) +
  geom_bar(stat = "identity") +
  facet_grid(. ~ city) +
  labs(title = "Motor Vehicle Emissions: Baltimore vs. Los Angeles",
       subtitle = "Comparison of Total PM2.5 Tons (1999-2008)",
       x = "Year", 
       y = "Total PM2.5 Emissions (Tons)") +
  theme_bw() +
  theme(legend.position = "none") # Legend is redundant because of facets

print(g)

# 4. SAVE TO FILE (Creates the PNG)
png("plot6.png", width=640, height=480)
print(g)
dev.off()