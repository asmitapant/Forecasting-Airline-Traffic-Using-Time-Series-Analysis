# Load built-in dataset (monthly airline passengers from 1949 to 1960)
data("AirPassengers")

# Convert to time series object
passenger_ts <- AirPassengers

# View structure
str(passenger_ts)
plot(passenger_ts,
     main = "Monthly Airline Passengers",
     ylab = "Number of Passengers",
     xlab = "Year",
     col = "blue")

# Decompose into trend, seasonal, and random components
decomposed <- decompose(passenger_ts)

# Plot components
plot(decomposed)

# Install and load forecasting package
#install.packages("forecast")
library(forecast)

# Fit model and forecast
model <- auto.arima(passenger_ts)
future <- forecast(model, h = 12)

# Plot forecast
plot(future)
