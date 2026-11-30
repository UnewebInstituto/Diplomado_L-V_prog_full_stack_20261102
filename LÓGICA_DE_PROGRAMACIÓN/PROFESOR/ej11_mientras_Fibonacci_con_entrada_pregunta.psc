Algoritmo ej11_mientras_Fibonacci_con_entrada_pregunta
	// Declaración de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	Definir continuar Como Cadena
	continuar <- 'S'
	// Proceso
	Mientras continuar=='S' O continuar=='s' Hacer
		// Entrada de datos desde el mundo exterior
		Escribir 'Ingrese el 1er. Valor:'
		Leer n1
		Escribir 'Ingrese el 2do. Valor:'
		Leer n2
		Escribir 'Ingrese cantidad de valores en la Serie:'
		Leer n
		// Inicialización de variables
		suma <- 0
		i <- 2
		Escribir n1
		Escribir n2
		Mientras i<n Hacer
			suma <- n1+n2
			Escribir suma
			n1 <- n2
			n2 <- suma
			i <- i+1
		FinMientras
		Escribir '¿Desea generar una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'Fin del programa...'
FinAlgoritmo
