Algoritmo ej11_algoritmo_mientras_fibonacei_con_entrada_pregunta
	// declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	Definir continuar Como Caracter
	// Proceso
	continuar <- 'S'
	Mientras continuar=='S' O continuar=='s' Hacer
		// entrada de datos desde el mundo exterior
		Escribir ' ingrese el primer valor:'
		Leer n1
		Escribir 'ingrese el segundo valor:'
		Leer n2
		Escribir 'ingrese cantidad de valores en la serie:'
		Leer n
		// inicializacion de variables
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
		Escribir '¿ Desea generar una nueva serie (s/n)?'
		Leer continuar
	FinMientras
	Escribir 'findelprograma'
FinAlgoritmo
