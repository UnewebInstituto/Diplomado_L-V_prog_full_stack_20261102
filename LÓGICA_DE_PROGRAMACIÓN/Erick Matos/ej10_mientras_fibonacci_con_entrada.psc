Algoritmo ej10_mientras_fibonacci_con_entrada
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	// Entrada de datos
	Escribir 'Por favor, ingrese el primer valor.'
	Leer n1
	Escribir 'Por favor, ingrese el segundo valor.'
	Leer n2
	Escribir 'Ingrese cantidad de valores en la serie.'
	Leer n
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
	Escribir 'Fin del programa.'
FinAlgoritmo
