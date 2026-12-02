Algoritmo ej11_2_repetir_Fibonacci_con_entrada_pregunta
	// Declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	Definir continuar Como Caracter	
	continuar <- 'S'
	// Proceso
	Mientras continuar == 'S' o continuar == 's' Hacer
		// Titulo
		Escribir 'Programa serie Fibonacci'
		// Entrada de datos desde el mundo exterior
		Escribir 'Ingresar el primer valor'
		Leer n1
		Escribir  'Ingrese el segundo valor'
		Leer n2
		Escribir 'Ingrese cantidad de valores en la serie'
		Leer n
		// Inicializar
		i <- 2
		suma <- 0
		// Proceso
		si n>2
		Escribir n1
		Escribir n2
			Repetir
				suma <- n1 + n2
				Escribir suma
				n1 <- n2
				n2 <- suma
				i <- i+1
			Hasta Que i > n-1
		SiNo
			si n=1
				Escribir n1
			SiNo
				Escribir n1
				Escribir n2
			FinSi
		FinSi
	
		Escribir 'Desea generar una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'Fin del programa...'	
FinAlgoritmo
