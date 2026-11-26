Algoritmo B2_Autobus
	Definir saldua, gastua Como Real
	Definir erantzuna Como Cadena
	saldua <- 15
	gastua <- 0
	Escribir "Bidaia bat egin nahi duzu? (Bai/Ez)'
	Leer erantzuna
	Mientras erantzuna='Bai' Y saldua>=1.20 Hacer
		gastua <- gastua+1.20
		saldua <- saldua-1.20
		Escribir 'Egindako gastua: ', gastua, ' ?'
		Escribir 'Gelditzen zaizun dirua: ', saldua, ' ?'
		Si saldua>=1.20 Entonces
			Escribir '¿Beste bidaia bat egin nahi duzu? (Bai/Ez)'
			Leer erantzuna
		SiNo
			Escribir 'Ez duzu diru nahikoa beste bidaia batentzarako'
		FinSi
	FinMientras
	Escribir 'gastua guztira: ', gasto, ' ?'
	Escribir 'gelditzen zaizun dirua: ', saldo, ' ?'
FinAlgoritmo
