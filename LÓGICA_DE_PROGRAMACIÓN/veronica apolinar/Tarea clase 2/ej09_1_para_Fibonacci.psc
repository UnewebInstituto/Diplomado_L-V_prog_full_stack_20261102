Algoritmo ej09_1_para_Fibonacci
	// Declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	// Inicializar
	n1 <- 1
	n2 <- 1
	n <- 8
	suma <- 0
	// Proceso
	Escribir n1
	Escribir n2
	Para i<-1 Hasta n Con Paso 1 Hacer
		suma <- n1 + n2
		Escribir suma
		n1 <- n2
		n2 <- suma
	FinPara
	Escribir 'Fin del programa...'
FinAlgoritmo
