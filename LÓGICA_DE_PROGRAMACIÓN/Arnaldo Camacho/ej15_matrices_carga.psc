Algoritmo ej15_matrices_carga
	// DECLARACION DE LA MATRIZ 3x3
	Definir i Como Entero
	Definir j Como Entero
	Dimensionar A(3,3)
	// inicializacion y Proceso
	i <- 0
	Mientras i<3 Hacer
		j <- 0
		Mientras j<3 Hacer
			Escribir 'ingrese el valor de la posicion ', i, ',', j, ','
			Leer A[i,j]
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
	Escribir "contenido de los valores cargados"
	i <- 0
	Mientras i<3 Hacer
		j <- 0
		Mientras j<3 Hacer
			Escribir 'ingrese el valor de la posicion "
			Escribir  i,",",j,";", A[i,j]
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
	Escribir 'fin'
FinAlgoritmo
