Algoritmo D1_FutbolTaldekoGolgileak
	Definir i, golak, golmaximoak, jokalariak Como Entero
	golmaximoak <- -1
	jokalariak <- 0
	Para i<-1 Hasta 11 Hacer
		Escribir 'Sartu jokalariaren gol kopuruak', i, ':'
		Leer golak
		Si golak>gol maximoak Entonces
			golmaximoak <- golak
			jokalaria <- i
		FinSi
	FinPara
	Escribir 'Gol gehiena sartu dituen jokalaria da ', jugador
	Escribir 'Sartu ditu ', gol maximoak, ' gol.'
FinAlgoritmo
