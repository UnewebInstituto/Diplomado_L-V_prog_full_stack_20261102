Algoritmo Eje0015_Matrices_carga
	//Diclaracion de la matriz 3x3
	Dimensionar A[3,3]
	// Declaracion de variables
	Definir i Como Entero
	Definir j Como Entero
	// Inicializacion y Proceso 
	i <- 0
	Mientras i < 3
		j <- 0
		Mientras j < 3 Hacer
			Escribir "Ingrese el valor de la posicion", i , "," , j, ":"
			leer A[I,J] 
			j <- j + 1
		FinMientras
		i <- i + 1
	FinMientras
	Escribir "contenido de los valores cargadas"
	Mientras i < 3
		j <- 0
		Mientras j < 3 Hacer
			
			Escribir i, "," , J ":" , A[I,J] 
			j <- j + 1
		FinMientras
		i <- i + 1
	FinMientras
 	Escribir "Fin del programa"
	
FinAlgoritmo
