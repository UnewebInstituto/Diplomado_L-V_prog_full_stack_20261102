Algoritmo ej09_mientras_Fibonacci
	// Declaración de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	// Inicialización de variables
	n1 <- 1
	n2 <- 1
	n <- 10
	suma <- 0
	i <- 2
	// Proceso
	Escribir n1
	Escribir n2
	Mientras i<n Hacer
		suma <- n1+n2
		Escribir suma
		n1 <- n2
		n2 <- suma
		i <- i+1
	FinMientras
	Escribir 'Fin del programa...'
FinAlgoritmo
