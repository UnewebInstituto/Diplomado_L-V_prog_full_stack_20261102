Algoritmo ej11_1_para_Fibonacci_con_entrada_pregunta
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
		Escribir 'Programa serie Fibonacci"
		// Entrada de datos desde el mundo exterior
		Escribir 'Ingresar el primer valor'
		Leer n1
		Escribir  'Ingrese el segundo valor'
		Leer n2
		Escribir 'Ingrese cantidad de valores en la serie'
		Leer n
		// Inicializar
		suma <- 0
		// Proceso
		Escribir n1
		Escribir n2
		Para i<-3 Hasta n Con Paso 1 Hacer
			suma <- n1 + n2
			Escribir suma
			n1 <- n2
			n2 <- suma
		FinPara
		Escribir 'Desea generar una nueva serie (S/N)?'
		Leer continuar
	FinMientras
	Escribir 'Fin del programa...'
FinAlgoritmo
