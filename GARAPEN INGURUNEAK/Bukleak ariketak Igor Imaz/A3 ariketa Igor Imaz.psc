Algoritmo A3
	Definir pertsona, Kantitatea Como Entero
	Definir prezioa, gastua, guztira, media Como Real
	guztira <- 0
	Para persona<-1 Hasta 8 Hacer
		Escribir 'Pertsona ', pertsona
		Escribir 'Zenbat bokata jan ditu?'
		Leer Kantitatea
		Escribir 'Zenbat da bokata bakoitzaren prezioa?'
		Leer prezioa
		gastua <- Kantitatea*prezioa
		Escribir 'Pertsona horren gastua: ', gastua
		guztira <- guztira+gastua
	FinPara
	media <- guztira/8
	Escribir 'Gastua guztira: ', guztira"
	Escribir 'Pertsona bakoitzeko gastua: ', media
FinAlgoritmo
