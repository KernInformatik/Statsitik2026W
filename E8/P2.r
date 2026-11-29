load("/media/ssd/Statsitik2026W/E8/plants.rdata")
print(plants)
boxplot(plants,horizontal = TRUE,
        ylab  = "Fertilizer",
        xlab  = "Height (cm)",
        names = c("Fertilizer A", "Fertilizer B"),
        col   = c("red", "green"),
        main  = "plant heights")
