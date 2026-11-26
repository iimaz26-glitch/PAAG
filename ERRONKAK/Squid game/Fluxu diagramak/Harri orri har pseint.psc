Algoritmo Sin_titulo
	Definir Jokalaria, Ordenagailua Como Entero
	Definir Ronda, Irabazitakoak, Galduak Como Entero
	Irabazitakoak <- 0
	Galduak <- 0
	Para Ronda<-1 Hasta 3 Hacer
		Escribir 'Harri, Orri o Har'
		Escribir '1. Harri'
		Escribir '2. Orri'
		Escribir '3. Har'
		Escribir 'Aukeratu bat:'
		Leer Jokalaria
		Si Jokalaria<1 O Jokalaria>3 Entonces
			Escribir 'Aukera hau ez da baliagarria'
		SiNo
			Ordenagailua <- Aleatorio(1,3)
			Escribir ''
			Escribir 'Zure aukera: ', Jokalaria
			Escribir 'Ordenagailuak aukeratu du: ', Ordenagailua
			Si Jokalaria=Ordenagailua Entonces
				Escribir 'Enpate'
			SiNo
				Si (Jokalaria=1 Y Ordenagailua=3) O (Jokalaria=2 Y Ordenagailua=1) O (Jokalaria=3 Y Ordenagailua=2) Entonces
					Escribir 'Irabazi egin duzu'
					Irabazitakoak <- Irabazitakoak+1
				SiNo
					Escribir 'Galdu egin duzu'
					Galduak <- Galduak+1
				FinSi
			FinSi
		FinSi
	FinPara
	Escribir ''
	Escribir 'Zuk irabazitako rondak: ', Irabazitakoak
	Escribir 'Ordenagailuak irabazitako rondak: ', Galduak
FinAlgoritmo
