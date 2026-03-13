# INTERAKTYWNE ĆWICZENIA 1
# przełożenie z scheme do r
suma <- function(x,y) {
  x + y
}

# funkcja anonimowa (funkcja bez nazwy)
function(x){
  x*x*x
}

# funkcje wyższego rzędu
# lapply() - wykonuje funkcje dla kazdego elementu listy osobno
l_fun <- function(lista, funkcja) {
  lapply(lista, funkcja)
}
#przyklad
l_fun( list(1,2,3), function(x) x+x)




# INTERAKTYWNE ĆWICZENIA 2
# Stwórz wektor liczb od 1 do 10 i oblicz ich średnią.
my_vect <- 1:10
mean(my_vect)

# Utwórz macierz 3x3 z wartości od 1 do 9 i pomnóż ją przez 2.
macierz <- matrix(1:9, 3, 3)
macierz*2

# Stwórz ramkę danych z informacjami o produktach (nazwa, cena, ilość). 
# Dodaj kolumnę z całkowitym kosztem (cena * ilość).
df <- data.frame(
  nazwa = c("jablko", "gruszka", "cytryna"),
  cena = c(2.0, 3.0, 5.0),
  ilosc = c(10, 5, 2)
)

df$koszt <- df$cena * df$ilosc

df

# Utwórz listę zawierającą wektor, macierz i ramkę danych.
# Wyświetl element ramki danych z listy.
my_list <- list(
  wektor = my_vect,
  macierz = macierz,
  ramka = df
)

my_list$ramka[2,2]



# INTERAKTYWNE ĆWICZENIA 3
# Utwórz pętlę for, która iteruje po liczbach od 1 do 10 i wyświetla tylko liczby parzyste.
for (wartosc in my_vect) {
  if (wartosc%%2==0) {
    print(wartosc)
  }
}

# Napisz pętlę while, która zaczyna od liczby 100 i odejmuje 10, dopóki liczba nie osiągnie 50.
x <- 100
while (x >= 50) {
  print(x)
  x <- x - 10
}

# Stwórz program, który na podstawie wartości zmiennej x (tekst) wypisuje komunikat
# za pomocą switch (np. “dzień tygodnia”).
y <- "poniedzialek"
dni <- switch(y,
              poniedzialek  = print("Pierwszy dzien tygodnia"),
              wtorek = print("Drugi dzien tygodnia"),
              sroda = print("Trzeci dzien tygodnia"),
              czwartek = print("Czwarty dzien tygodnia"),
              piatek = print("Piaty dzien tygodnia"),
              sobota = print("Szosty dzien tygodnia"),
              niedziela = print("Siodmy dzien tygodnia")
              )

# Wykorzystaj if-else, aby określić, czy liczba jest dodatnia, ujemna czy równa zero.
z <- -23
if (z > 0){
  print("z jest wieksze od 0")
} else if (z < 0){
  print("z jest mniejsze od 0")
} else {
  print("z jest rowne 0")
}



# INTERAKTYWNE ĆWICZENIA 4
# Napisz funkcję silnia, która oblicza silnię liczby całkowitej.
silnia <- function(n){
  if (n==0) return (1)
  n*silnia(n-1)
}

print(silnia(4))

# Utwórz funkcję czy_pierwsza, która sprawdza, czy liczba jest pierwsza.
czy_pierwsza <- function(n) {
  if (n == 2) {return (TRUE)}
  if (n <= 1) {return (FALSE)}
  for (i in 2:(n-1)){
    if (n %% i == 0) {return (FALSE)}
  }
  return (TRUE)
}

czy_pierwsza(2)
czy_pierwsza(10)
czy_pierwsza(13)

# Zdefiniuj funkcję, która przyjmuje listę liczb i zwraca ich średnią oraz odchylenie standardowe.
lista <- c(1,2,3,4,5,6,7,8,9)
statystyki <- function(x) {
  srednia <- mean(x)
  odchylenie <- sd(x)
  return (list(sr = srednia, odch = odchylenie))
}

wynik <- statystyki(lista)
wynik$sr
wynik$odch

# Stwórz funkcję, która na podstawie podanych danych (imie, wiek, oceny) generuje ramkę danych.
stworz_ramke <- function(imie, wiek, oceny) {
  return(data.frame(Imie = imie, Wiek = wiek, Ocemy = oceny))
}

ramka <- stworz_ramke(c("Laura", "Jola", "Mariola"), c(23, 19, 25), c(5.0, 4.5, 3.0))
ramka












