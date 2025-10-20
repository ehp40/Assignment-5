data <- read.csv("multiTimeline.csv", skip = 2)

colnames(data) <- c("Week", "Interest")

data$Week <- as.Date(data$Week, format = "%m/%d/%Y")


ts_data <- ts(data$Interest, frequency = 52, start = c(2020, 39))  # 9/27/2020 is around week 39 of 2020


stl_decomp <- stl(ts_data, s.window = "periodic")


plot(stl_decomp)
