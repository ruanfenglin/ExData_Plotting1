library(data.table)
data <- fread("household_power_consumption.txt", na.strings = "?")
sub_data <- data[Date %in% c("1/2/2007", "2/2/2007")]
sub_data[, Datetime := as.POSIXct(strptime(paste(Date, Time, sep = " "), "%d/%m/%Y %H:%M:%S"))]

png("plot2.png", width = 480, height = 480)
plot(sub_data$Datetime, sub_data$Global_active_power, type = "l", xlab = "", ylab = "Global Active Power (kilowatts)")
dev.off()
