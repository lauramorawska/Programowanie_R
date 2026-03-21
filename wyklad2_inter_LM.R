library(R6)
# Interaktywne ćwiczenia 1
# zad 1
samochod <- list(marka = "BMW", rok = 2004)
class(samochod) <- "Samochod"
print.Samochod <- function(x) {
  cat("Samochód:", x$marka, "- Rok:", x$rok, "\n")
  }
print(samochod)



# zad 2
setClass("Samochod",
         slots = list(marka = "character", rok = "numeric"),
         validity = function(object) {
           if (object@rok < 2000) return("Samochód musi być młodszy niż 2000 rok")
           TRUE
         }
)
setMethod("show", "Samochod", function(object) {
  cat("Samochód:", object@marka, "- Rok:", object@rok, "\n")
})

samochod <- new("Samochod", marka = "BMW", rok = 2004)
show(samochod)


# zad3
library(R6)

Samochod <- R6Class("Samochod",
                    public = list(
                      marka = NULL,
                      rok = NULL,
                      
                      initialize = function(marka, rok) {
                        self$marka <- marka
                        self$rok <- rok
                      },
                      
                      zmien_marke = function(nowa_marka) {
                        self$marka <- nowa_marka
                      },
                      
                      zmien_rok = function(nowy_rok) {
                        self$rok <- nowy_rok
                      },
                      
                      pokaz = function() {
                        cat("Marka:", self$marka, "\n")
                        cat("Rok:", self$rok, "\n")
                      }
                    )
)

samochod <- Samochod$new("BMW", 2004)
samochod$pokaz()
samochod$zmien_marke("Toyota")
samochod$zmien_rok(2015)
samochod$pokaz()