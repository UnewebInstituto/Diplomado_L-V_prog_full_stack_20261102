Algoritmo ej10_mientras_fibonacci_con_entrada
	// Declaracion de variables
	Definir n1 Como Real
	definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	definir suma Como Real
	// Entrada de datos desde el mundo exterior
	Escribir "Ingrese el 1er. valo:"
	leer n1
	Escribir "ingrese el 2do. valor:"
	leer n2 
	Escribir "ingrese cantidad de valores en la serie:"
	leer n
	// inicialisacion de variable 
	suma <- 0
	i <- 2
	// proceso 
	Escribir n1 
	Escribir n2 
	Mientras i < n Hacer
		suma <- n1 + n2
		Escribir suma 
		n1 <- n2 
		n2 <- suma 
		i <- i + 1 
	FinMientras
	Escribir " fin del programa"
FinAlgoritmo
