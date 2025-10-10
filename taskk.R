# FULL EDA: UNIVARIATE, BIVARIATE, MULTIVARIATE ANALYSIS

library(ggplot2)
library(dplyr)
library(psych)
library(forecast)
library(zoo)

# --- Load and Prepare Data ---
data("sunspots")

sun_df <- data.frame(
  Sunspots = as.numeric(sunspots),
  Date = seq(from = as.Date("1749-01-01"), by = "month", length.out = length(sunspots))
)

# Add Year and Month columns
sun_df$Year <- as.numeric(format(sun_df$Date, "%Y"))
sun_df$Month <- format(sun_df$Date, "%b")

# UNIVARIATE ANALYSIS (Single Variable)


cat("\n--- UNIVARIATE ANALYSIS ---\n")

# Structure and Summary
str(sun_df)
summary(sun_df$Sunspots)
describe(sun_df$Sunspots)

# Descriptive statistics
mean_val <- mean(sun_df$Sunspots)
median_val <- median(sun_df$Sunspots)
mode_val <- as.numeric(names(sort(table(sun_df$Sunspots), decreasing = TRUE)[1]))
sd_val <- sd(sun_df$Sunspots)
var_val <- var(sun_df$Sunspots)
range_val <- range(sun_df$Sunspots)

cat("Mean:", mean_val, "\n")
cat("Median:", median_val, "\n")
cat("Mode:", mode_val, "\n")
cat("SD:", sd_val, "\n")
cat("Variance:", var_val, "\n")
cat("Range:", range_val, "\n")

# Visuals
# Histogram
ggplot(sun_df, aes(x = Sunspots)) +
  geom_histogram(binwidth = 10, fill = "skyblue", color = "black") +
  labs(title = "Distribution of Monthly Sunspots", x = "Sunspots", y = "Frequency")

# Density plot
ggplot(sun_df, aes(x = Sunspots)) +
  geom_density(fill = "orange", alpha = 0.6) +
  labs(title = "Density Plot of Sunspots", x = "Sunspots", y = "Density")

# Boxplot
ggplot(sun_df, aes(y = Sunspots)) +
  geom_boxplot(fill = "lightgreen") +
  labs(title = "Boxplot of Sunspots", y = "Sunspots")

# Outliers
outliers <- boxplot.stats(sun_df$Sunspots)$out
cat("Number of outliers:", length(outliers), "\n")

# BIVARIATE ANALYSIS (Two Variables)


cat("\n--- BIVARIATE ANALYSIS ---\n")

# Sunspots over time
ggplot(sun_df, aes(x = Date, y = Sunspots)) +
  geom_line(color = "blue") +
  labs(title = "Monthly Sunspots Over Time", x = "Year", y = "Sunspots")

# Yearly average trend
yearly_avg <- sun_df %>%
  group_by(Year) %>%
  summarise(Avg_Sunspots = mean(Sunspots))

ggplot(yearly_avg, aes(x = Year, y = Avg_Sunspots)) +
  geom_line(color = "darkred") +
  labs(title = "Average Yearly Sunspots", x = "Year", y = "Mean Sunspots")

# Seasonal pattern by month
month_avg <- sun_df %>%
  group_by(Month) %>%
  summarise(Avg_Sunspots = mean(Sunspots))
month_avg$Month <- factor(month_avg$Month, levels = month.abb)

ggplot(month_avg, aes(x = Month, y = Avg_Sunspots)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Average Sunspots by Month", y = "Average Sunspots")

# Correlation between Year and Sunspots
cor_val <- cor(sun_df$Year, sun_df$Sunspots)
cat("Correlation between Year and Sunspots:", cor_val, "\n")

# Scatter plot with regression
ggplot(sun_df, aes(x = Year, y = Sunspots)) +
  geom_point(alpha = 0.3) +
  geom_smooth(method = "lm", color = "red") +
  labs(title = "Year vs Sunspots (with Trend Line)")

# 3️⃣ MULTIVARIATE ANALYSIS (More than Two Variables)


cat("\n--- MULTIVARIATE ANALYSIS ---\n")

# Rolling mean (adds temporal smoothness)
sun_df$RollingMean_10yr <- rollmean(sun_df$Sunspots, 120, fill = NA)

ggplot(sun_df, aes(x = Date)) +
  geom_line(aes(y = Sunspots), color = "gray", alpha = 0.6) +
  geom_line(aes(y = RollingMean_10yr), color = "red", size = 1) +
  labs(title = "10-Year Rolling Mean of Sunspots", y = "Sunspots")

# Time series decomposition
sun_ts <- ts(sun_df$Sunspots, start = c(1749, 1), frequency = 12)
decomp <- decompose(sun_ts)
plot(decomp)

# Seasonal plot (multivariate pattern by year + month)
ggseasonplot(sun_ts, year.labels = TRUE, main = "Seasonal Plot: Sunspots")

# Correlation matrix (Year, Sunspots, Rolling Mean)
corr_data <- sun_df %>%
  select(Year, Sunspots, RollingMean_10yr) %>%
  na.omit()
cor_matrix <- cor(corr_data)
print(cor_matrix)

# Heatmap
library(reshape2)
melted_corr <- melt(cor_matrix)
ggplot(melted_corr, aes(x = Var1, y = Var2, fill = value)) +
  geom_tile() +
  geom_text(aes(label = round(value, 2))) +
  scale_fill_gradient2(low = "blue", high = "red", mid = "white", midpoint = 0) +
  labs(title = "Correlation Heatmap", fill = "Correlation")

cat("\n✅ Univariate, Bivariate, and Multivariate EDA Completed Successfully!\n")
