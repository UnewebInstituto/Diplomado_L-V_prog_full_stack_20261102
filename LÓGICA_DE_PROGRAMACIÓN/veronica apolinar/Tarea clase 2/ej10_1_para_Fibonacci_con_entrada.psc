Algoritmo ej09_1_para_Fibonacci
	// Declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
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
	Escribir 'Fin del programa...'
FinAlgoritmo
