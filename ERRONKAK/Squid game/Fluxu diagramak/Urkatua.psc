Algoritmo Urkatua
	Definir hitza, letra, sekretua Como Cadena
	Definir i, aukerak, asmatutakoak, aurkitutakoak Como Entero
	Dimensionar hitzak(7)
	hitzak[1] <- 'Etxea'
	hitzak[2] <- 'Mendia'
	hitzak[3] <- 'Ordenagailua'
	hitzak[4] <- 'Txakurra'
	hitzak[5] <- 'Itsasoa'
	hitzak[6] <- 'Euria'
	hitzak[7] <- 'Zuhaitza'
	sekretua <- hitzak[azar(7)+1]
	Dimensionar hitza(20)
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
	SiNo
		Escribir 'Galdu egin duzu!'
		Escribir 'Hitza zen: ', sekretua
	FinSi
FinAlgoritmo
