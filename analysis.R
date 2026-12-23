#load the libraries
library(dplyr)
library(ggplot2)

#load the data
df = read.csv("titanic.csv")

#print the number of passangers
print(nrow(df))

#print the mean age
print(mean(df$Age, na.rm = TRUE))

#create a histogram of age
hist = ggplot(df, aes(x = Age)) +
geom_histogram() +
labs(title = "Age of passengers", x = "Age", y = "Count")

#save the histogram
ggsave("age_hist.png", plot = hist, width = 6, height = 4)
