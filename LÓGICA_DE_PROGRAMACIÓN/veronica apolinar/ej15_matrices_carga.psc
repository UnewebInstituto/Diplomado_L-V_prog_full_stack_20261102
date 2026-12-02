Algoritmo ej15_matrices_carga
	// Declaracion de la matriz 3x3
	Dimensionar A[3,3]
	// Declaracion de variables
	Definir i Como Entero
	Definir j Como Entero
	// Inicializacion y proceso
	i<-0
	Mientras i<3 Hacer
		j<-0
		Mientras j<3 Hacer
			Escribir 'Ingrese el valor de la posicion ', i, ',', j, ':'
			Leer A[i,j]
			j<-j+1
		FinMientras
		i<-i+1
	FinMientras
	Escribir 'Contenido de los valores cargados: '
	i<-0
	Mientras i<3 Hacer
		j<-0
		Mientras j<3 Hacer
			Escribir i, ',', j, ':', A[i,j]
			j<-j+1
		FinMientras
		i<-i+1
	FinMientras
	Escribir 'Fin del programa...'
FinAlgoritmo
