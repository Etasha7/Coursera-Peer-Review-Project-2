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


# plot4.R

library(ggplot2)

# 1. LOAD DATA
if(!exists("NEI")){
  NEI <- readRDS("summarySCC_PM25.rds")
}
if(!exists("SCC")){
  SCC <- readRDS("Source_Classification_Code.rds")
}

# 2. IDENTIFY COAL COMBUSTION SOURCES
# We search the Short.Name column for both 'comb' and 'coal' (case-insensitive)
combustion_related <- grepl("comb", SCC$Short.Name, ignore.case=TRUE)
coal_related <- grepl("coal", SCC$Short.Name, ignore.case=TRUE)

# Combine the logical vectors to find indices where BOTH are true
coal_combustion_scc <- SCC[combustion_related & coal_related, "SCC"]

# 3. SUBSET AND AGGREGATE
# Filter NEI for only the SCC codes we identified
coal_data <- subset(NEI, SCC %in% coal_combustion_scc)

# Summing emissions by year across the US
coal_totals <- aggregate(Emissions ~ year, coal_data, sum)

# 4. SHOW ON SCREEN (RStudio Plots Pane)
g <- ggplot(coal_totals, aes(factor(year), Emissions / 10^5)) +
  geom_bar(stat="identity", fill="darkslategray", width=0.7) +
  labs(title="Total US Coal Combustion-Related PM2.5 Emissions",
       x="Year", 
       y="Emissions (10^5 Tons)") +
  theme_minimal()

print(g)

# 5. SAVE TO FILE (Creates the PNG)
png("plot4.png", width=480, height=480)
print(g)
dev.off()