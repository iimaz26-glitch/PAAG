Algoritmo Erronka
	Definir jolasten Como Lógico
	Definir urkatuaIrabazi, harriIrabazi, quizIrabazi Como Lógico
	jolasten <- Verdadero
	Mientras jolasten Hacer
		urkatuaIrabazi <- Urkatua
		Si urkatuaIrabazi Entonces
			harriIrabazi <- Harriorriar
			Si harriIrabazi Entonces
				quizIrabazi <- Galdetegia
				Si quizIrabazi Entonces
					Limpiar Pantalla
					Escribir 'ZORIONAK! JOKO GUZTIAK IRABAZI DITUZU!'
					Esperar Tecla
					jolasten <- Falso
				SiNo
					GameOver()
				FinSi
			SiNo
				GameOver()
			FinSi
		SiNo
			GameOver()
		FinSi
	FinMientras
FinAlgoritmo

Función emaitza <- Urkatua
	Definir hitza, asmatutakoa, hutsak Como Cadena
	Definir erantzuna, letraActual Como Cadena
	Definir hitzak Como Cadena
	Definir saiakerak, i, posicion Como Entero
	Definir irabazi, denaAsmatuta Como Lógico
	Dimensionar palabras(5)
	palabras[1] <- 'programa'
	palabras[2] <- 'ordenagailua'
	palabras[3] <- 'teklatua'
	palabras[4] <- 'pantaila'
	palabras[5] <- 'kodigoa'
	posicion <- Aleatorio(1,5)
	hitza <- palabras[posicion]
	asmatutakoa <- ''
	hutsak <- ''
	saiakerak <- 8
	irabazi <- Falso
	Mientras saiakerak>0 Y irabazi=Falso Hacer
		Limpiar Pantalla
		Escribir '===== URKATUA ====='
		Escribir 'Geratzen diren saiakerak: ', saiakerak
		Escribir ''
		Para i<-1 Hasta Longitud(hitza) Hacer
			letraActual <- Subcadena(hitza,i,i)
			Si Contiene(asmatutakoa,letraActual) Entonces
				Escribir letraActual, ' 'Sin Saltar
			SiNo
				Escribir '_ 'Sin Saltar
			FinSi
		FinPara
		Escribir ''
		Escribir 'Gaizki esandako letrak: ', hutsak
		Escribir ''
		Escribir 'Sartu letra bat edo hitz osoa:'
		Leer erantzuna
		Si erantzuna=hitza Entonces
			irabazi <- Verdadero
		SiNo
			Si Longitud(erantzuna)>1 Entonces
				saiakerak <- saiakerak-1
				Escribir 'Hitz osoa ez da zuzena!'
			SiNo
				Si Longitud(erantzuna)=0 Entonces
					Escribir 'Sartu letra bat!'
				SiNo
					Si Contiene(asmatutakoa,erantzuna) O Contiene(hutsak,erantzuna) Entonces
						saiakerak <- saiakerak-1
						Escribir 'Letra hori lehenago esan duzu!'
					SiNo
						Si Contiene(hitza,erantzuna) Entonces
							asmatutakoa <- Concatenar(asmatutakoa,erantzuna)
							Escribir 'Ondo! Letra zuzena da.'
						SiNo
							hutsak <- Concatenar(hutsak,erantzuna)
							saiakerak <- saiakerak-1
							Escribir 'Letra hori ez dago hitzean!'
						FinSi
					FinSi
				FinSi
			FinSi
		FinSi
		denaAsmatuta <- Verdadero
		Para i<-1 Hasta Longitud(hitza) Hacer
			letraActual <- Subcadena(hitza,i,i)
			Si Contiene(asmatutakoa,letraActual)=Falso Entonces
				denaAsmatuta <- Falso
			FinSi
		FinPara
		Si denaAsmatuta Entonces
			irabazi <- Verdadero
		FinSi
		Si irabazi=Falso Y saiakerak>0 Entonces
			Esperar Tecla
		FinSi
	FinMientras
	Limpiar Pantalla
	Si irabazi Entonces
		Escribir 'ZORIONAK! HITZA ASMATU DUZU!'
	SiNo
		Escribir 'GALDU DUZU!'
	FinSi
	Escribir 'Hitza zen: ', hitza
	Esperar Tecla
	resultado <- irabazi
FinFunción

Función emaitza <- Contiene(Cadena,letra)
	Definir i Como Entero
	encontrado <- Falso
	Para i<-1 Hasta Longitud(Cadena) Hacer
		Si Subcadena(Cadena,i,i)=letra Entonces
			encontrado <- Verdadero
		FinSi
	FinPara
FinFunción


Función emaitza <- Harriorriar
Definir usuario, maquina Como Entero
Definir puntosUsuario, puntosMaquina Como Entero

puntosUsuario <- 0
puntosMaquina <- 0

Mientras puntosUsuario<2 Y puntosMaquina<2 Hacer
	Limpiar Pantalla
	Escribir '===== HARRI ORRIAR ====='
	Escribir ''
	Escribir 'Puntuazioa:'
	Escribir 'Jokalaria: ', puntosUsuario
	Escribir 'Ordenagailua: ', puntosMaquina
	Escribir ''
	Escribir '1. Harria'
	Escribir '2. Orri'
	Escribir '3. Har'
	Escribir 'Aukeratu:'
	Leer usuario
	
	Mientras usuario<1 O usuario>3 Hacer
		Escribir 'Aukera okerra!'
		Leer usuario
	FinMientras
	
	maquina <- Aleatorio(1,3)
	
	Escribir ''
	Escribir 'Ordenagailuak aukeratu du: ', Ordenagailua
	
	Si usuario=maquina Entonces
		Escribir 'EMPATE!'
		
	SiNo
		Si (usuario=1 Y Ordenagailua=3) O (usuario=2 Y Ordenagailua=1) O (usuario=3 Y Ordenagailua=2) Entonces
			Escribir 'ZORIONAK! IRABAZI DUZU!'
			puntosUsuario <- puntosUsuario+1
		SiNo
			Escribir 'GALDU DUZU!'
			puntosMaquina <- puntosMaquina+1
		FinSi
	FinSi
	
	Esperar Tecla
FinMientras

Limpiar Pantalla
Escribir '===== EMAITZA ====='
Escribir 'Jokalaria: ', puntosUsuario
Escribir 'Ordenagailua: ', puntosMaquina

Si puntosUsuario=2 Entonces
	Escribir 'ZORIONAK! JOKOA IRABAZI DUZU!'
	resultado <- Verdadero
SiNo
	Escribir 'GAME OVER! ORDENAGAILUAK IRABAZI DU!'
	resultado <- Falso
FinSi

Esperar Tecla
FinFunción


Función emaitza <- Galdetegia
	Definir i, erantzuna, correcta Como Entero
	Definir preguntas, opcion1, opcion2, opcion3, opcion4 Como Cadena
	Dimensionar preguntas(4)
	Dimensionar opcion1(4)
	Dimensionar opcion2(4)
	Dimensionar opcion3(4)
	Dimensionar opcion4(4)
	preguntas[1] <- 'Zenbat da 5+5?'
	opcion1[1] <- '8'
	opcion2[1] <- '10'
	opcion3[1] <- '12'
	opcion4[1] <- '15'
	preguntas[2] <- 'Zein planeta ezagutzen da planeta gorria bezala?'
	opcion1[2] <- 'Venus'
	opcion2[2] <- 'Jupiter'
	opcion3[2] <- 'Marte'
	opcion4[2] <- 'Saturno'
	preguntas[3] <- 'Gizakia lehen aldiz ilargira heldu zen urtea?'
	opcion1[3] <- '1965'
	opcion2[3] <- '1969'
	opcion3[3] <- '1975'
	opcion4[3] <- '1980'
	preguntas[4] <- 'Zenbat jokalari ditu futbol talde batek?'
	opcion1[4] <- '9'
	opcion2[4] <- '10'
	opcion3[4] <- '11'
	opcion4[4] <- '12'
	resultado <- Verdadero
	i <- 1
	Mientras i<=4 Y resultado Hacer
		Limpiar Pantalla
		Escribir 'Galdera ', i, ' / 4'
		Escribir ''
		Escribir preguntas[i]
		Escribir ''
		Escribir '1. ', opcion1[i]
		Escribir '2. ', opcion2[i]
		Escribir '3. ', opcion3[i]
		Escribir '4. ', opcion4[i]
		Escribir ''
		Escribir 'Aukeratu erantzuna (1-4):'
		Leer erantzuna
		Mientras erantzuna<1 O erantzuna>4 Hacer
			Escribir 'Aukera okerra! Saiatu berriro.'
			Leer erantzuna
		FinMientras
		Según i Hacer
			1:
				correcta <- 2
			2:
				correcta <- 3
			3:
				correcta <- 2
			4:
				correcta <- 3
		FinSegún
		Si erantzuna=correcta Entonces
			Escribir 'ERANTZUN ZUZENA!'
		SiNo
			Escribir 'ERANTZUN OKERRA!'
			Escribir 'GAME OVER'
			resultado <- Falso
		FinSi
		Si resultado Entonces
			Esperar Tecla
		FinSi
		i <- i+1
	FinMientras
	Si resultado Entonces
		Limpiar Pantalla
		Escribir '4 GALDERAK ZUZEN ERANTZUN DITUZU!'
		Esperar Tecla
	FinSi
FinFunción

Función GameOver
	Limpiar Pantalla
	Escribir '===================='
	Escribir '     GAME OVER'
	Escribir '===================='
	Escribir ''
	Escribir 'Sakatu tekla bat berriro hasteko...'
	Esperar Tecla
FinFunción
