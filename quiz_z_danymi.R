dane <- read.csv("q1_data.csv")

# zad1
colnames(dane)

# zad2
head(dane,2)

# zad3
str(dane)

# zad4
tail(dane, 2)

# zad5
dane[47,]

# zad6
summary(dane)
sum(is.na(dane$Ozone))

# zad7
mean(dane$Ozone, na.rm = TRUE)

# zad8
podzbior <- dane[dane$Ozone > 31 & dane$Temp >90,]

mean(podzbior$Solar.R, na.rm = TRUE)

# zad 9
m6 <- dane[dane$Month == 6,]
mean(m6$Temp, na.rm = TRUE)

# zad10
m5 <- dane[dane$Month == 5,]
max(m5$Ozone, na.rm = TRUE)
