Algoritmo Sin_titulo
	Definir Erantzuna, Puntuak Como Entero
	puntos <- 0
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
FinAlgoritmo
