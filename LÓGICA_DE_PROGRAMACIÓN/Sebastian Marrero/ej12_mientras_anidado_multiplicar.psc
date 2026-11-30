Algoritmo ej12_mientras_anidado_multiplicar
	// Declaracion de variables
	Definir i Como Entero
	definir j Como Entero
	Definir n Como Entero
	// inicializacion de variables
	n <- 9
	i <- 1 
	// Proceso 
	mientras i <= n hacer 
		Escribir "tabla de multiplicar del:" i
		j <- 1
		mientras j <= n Hacer
			Escribir i, "x" , j "=" , i*j
			j <- j + 1
		FinMientras
		i <- i + 1
	FinMientras
FinAlgoritmo 
