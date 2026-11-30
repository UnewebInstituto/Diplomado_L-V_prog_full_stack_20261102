Algoritmo ej12_mientras_anidado_multiplicar
	// Declaración de variables
	Definir i Como Entero
	Definir j Como Entero
	Definir n Como Entero
	// Inicialización de variables
	n <- 9
	i <- 1
	// Proceso
	Mientras i<=n Hacer
		Escribir 'Tabla de multiplicar del: ', i
		j <- 1
		Mientras j<=n Hacer
			Escribir i, ' x ', j, ' = ', i*j
			j <- j+1
		FinMientras
		i <- i+1
	FinMientras
FinAlgoritmo
