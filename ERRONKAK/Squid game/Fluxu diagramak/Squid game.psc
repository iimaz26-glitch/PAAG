Algoritmo Hiru_Jolasak
	Definir emaitza1, emaitza2, emaitza3 Como Entero
	
	emaitza1 <- Juego1()
	
	Si emaitza1=1 Entonces
		emaitza2 <- Juego2()
		
		Si emaitza2=1 Entonces
			emaitza3 <- Juego3()
		FinSi
	FinSi
FinAlgoritmo


Funcion emaitza <- Juego1()
	Definir hitza, letra, sekretua Como Cadena
	Definir i, aukerak, asmatutakoak, aurkitutakoak Como Entero
	Definir hitzak Como Cadena
	Definir emaitza Como Entero
	
	Dimensionar hitzak(7)
	Dimensionar hitza(20)
	
	hitzak[1] <- 'Etxea'
	hitzak[2] <- 'Mendia'
	hitzak[3] <- 'Ordenagailua'
	hitzak[4] <- 'Txakurra'
	hitzak[5] <- 'Itsasoa'
	hitzak[6] <- 'Euria'
	hitzak[7] <- 'Zuhaitza'
	
	sekretua <- hitzak[azar(7)+1]
	
	Para i<-1 Hasta Longitud(sekretua) Hacer
		hitza[i] <- '_'
	FinPara
	
	aukerak <- 6
	asmatutakoak <- 0
	
	Mientras aukerak>0 Y asmatutakoak<Longitud(sekretua) Hacer
		Escribir 'Hitza: 'Sin Saltar
		
		Para i<-1 Hasta Longitud(sekretua) Hacer
			Escribir hitza[i]Sin Saltar
			Escribir ' 'Sin Saltar
		FinPara
		
		Escribir ''
		Escribir 'Gelditzen zaizkizun aukerak: ', aukerak
		Escribir 'Sartu letra bat:'
		Leer letra
		
		aurkitutakoak <- 0
		
		Para i<-1 Hasta Longitud(sekretua) Hacer
			Si Minusculas(Subcadena(sekretua,i,i))=Minusculas(letra) Entonces
				Si hitza[i]='_' Entonces
					hitza[i] <- Subcadena(sekretua,i,i)
					asmatutakoak <- asmatutakoak+1
				FinSi
				aurkitutakoak <- 1
			FinSi
		FinPara
		
		Si aurkitutakoak=0 Entonces
			aukerak <- aukerak-1
			Escribir 'Letra ez dago hitzean'
		SiNo
			Escribir 'Oso ondo, asmatu duzu!'
		FinSi
	FinMientras
	
	Si asmatutakoak=Longitud(sekretua) Entonces
		Escribir 'Zorionak, irabazi egin duzu!'
		Escribir 'Hitza zen: ', sekretua
		Escribir ''
		emaitza <- 1
	SiNo
		Escribir 'Galdu egin duzu!'
		Escribir 'Hitza zen: ', sekretua
		emaitza <- 0
	FinSi
FinFuncion


Funcion emaitza <- Juego2()
	Definir Jokalaria, Ordenagailua Como Entero
	Definir Ronda, Irabazitakoak, Galduak Como Entero
	Definir emaitza Como Entero
	
	Escribir 'Bigarren jolasa hasten da'
	
	Irabazitakoak <- 0
	Galduak <- 0
	Ronda <- 1
	
	Mientras Ronda<=3 Hacer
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
					Ronda <- Ronda+1
				SiNo
					Escribir 'Galdu egin duzu'
					Galduak <- Galduak+1
					Ronda <- Ronda+1
				FinSi
			FinSi
		FinSi
	FinMientras
	
	Escribir ''
	Escribir 'Zuk irabazitako rondak: ', Irabazitakoak
	Escribir 'Ordenagailuak irabazitako rondak: ', Galduak
	
	Si Irabazitakoak>Galduak Entonces
		emaitza <- 1
	SiNo
		Escribir ''
		Escribir 'Galdu egin duzu!'
		emaitza <- 0
	FinSi
FinFuncion


Funcion emaitza <- Juego3()
	Definir Erantzuna, Puntuak Como Entero
	Definir emaitza Como Entero
	
	Escribir ''
	Escribir 'Hirugarren jolasa hasten da'
	
	Puntuak <- 0
	
	Escribir 'Galderen jolasa'
	Escribir 'Erantzun hurrengo 3 galderei'
	Escribir ''
	
	Escribir '1. Zenbat da 9 + 8?'
	Escribir '1. 17'
	Escribir '2. 23'
	Escribir '3. 16'
	Leer Erantzuna
	
	Si Erantzuna=1 Entonces
		Escribir 'Zuzena'
		Puntuak <- Puntuak+1
	SiNo
		Escribir 'Ez da zuzena'
	FinSi
	
	Escribir ''
	Escribir '2. Zenbat hanka ditu armiarma batek?'
	Escribir '1. 6'
	Escribir '2. 8'
	Escribir '3. 10'
	Leer Erantzuna
	
	Si Erantzuna=2 Entonces
		Escribir 'Zuzena'
		Puntuak <- Puntuak+1
	SiNo
		Escribir 'Ez da zuzena'
	FinSi
	
	Escribir ''
	Escribir '3. Proiektua gaindituko dugu?'
	Escribir '1. Bai'
	Escribir '2. Agian'
	Escribir '3. Ez'
	Leer Erantzuna
	
	Si Erantzuna=1 Entonces
		Escribir 'Zuzena'
		Puntuak <- Puntuak+1
	SiNo
		Escribir 'Ez da zuzena'
	FinSi
	
	Escribir ''
	Escribir 'Amaierako emaitza'
	Escribir 'Lortu dituzu ', Puntuak, ' Puntu 3tik'
	
	Si Puntuak=3 Entonces
		Escribir 'Perfekto denak asmatu dituzu'
	SiNo
		Si Puntuak=2 Entonces
			Escribir 'Oso ongi'
		SiNo
			Si Puntuak=1 Entonces
				Escribir 'Hurrengoan izango da'
			SiNo
				Escribir 'Berriz saiatu'
			FinSi
		FinSi
	FinSi
	
	Si Puntuak>=2 Entonces
		Escribir 'Zorionak, hiru jolasak gainditu dituzu!'
		emaitza <- 1
	SiNo
		Escribir 'Galdu egin duzu!'
		emaitza <- 0
	FinSi
FinFuncion