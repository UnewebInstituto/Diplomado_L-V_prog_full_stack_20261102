Algoritmo ej15_matrices_carga
		// Declaración de la matriz
		Dimensionar A(3,3)
		// Declaración de variables
		Definir i, j Como Entero
		// Inicialización y Proceso
		i <- 0
		// Ciclo externo
		Mientras i < 3 Hacer
			j <- 0
			//Ciclo interno
			Mientras j<3 Hacer
				Escribir 'Ingrese el valor de la posición', i, ',', j, ':'
				Leer A[i,j]
				j <- j+1
			FinMientras
			i <- i+1
		FinMientras
		Escribir "contenido de los valores cargados"
		i <- 0
		Mientras i < 3 Hacer
			j <- 0
			Mientras  j < 3 Hacer
				Escribir i, "," , j, ":" , A[i,j]
				j <- j + 1
			FinMientras
			i <- i+1
		FinMientras
		Escribir 'Fin del programa'
FinAlgoritmo
