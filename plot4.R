library(data.table)
data <- fread("household_power_consumption.txt", na.strings = "?")
sub_data <- data[Date %in% c("1/2/2007", "2/2/2007")]
sub_data[, Datetime := as.POSIXct(strptime(paste(Date, Time, sep = " "), "%d/%m/%Y %H:%M:%S"))]

png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))
plot(sub_data$Datetime, sub_data$Global_active_power, type = "l", xlab = "", ylab = "Global Active Power")
plot(sub_data$Datetime, sub_data$Voltage, type = "l", xlab = "datetime", ylab = "Voltage")
plot(sub_data$Datetime, sub_data$Sub_metering_1, type = "l", xlab = "", ylab = "Energy sub metering")
lines(sub_data$Datetime, sub_data$Sub_metering_2, col = "red")
lines(sub_data$Datetime, sub_data$Sub_metering_3, col = "blue")
legend("topright", col = c("black", "red", "blue"), lty = 1, bty = "n", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"))
plot(sub_data$Datetime, sub_data$Global_reactive_power, type = "l", xlab = "datetime", ylab = "Global_reactive_power")
dev.off()
