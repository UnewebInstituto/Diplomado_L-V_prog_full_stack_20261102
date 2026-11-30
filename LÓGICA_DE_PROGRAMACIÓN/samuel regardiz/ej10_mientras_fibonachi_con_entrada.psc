Algoritmo ej10_mientras_fibonachi_con_entrada
	//declaracion de variables
	Definir n1 Como Real
	Definir m2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	definir suma Como Real
	//entrada de datos desde el mundo exterior
	Escribir "ingrese el primer valor"
	leer n1
	Escribir "ingrese el 2do valor"
	Leer n2
	Escribir "ingrese cantidad de valores en la serie"
	leer n
	suma <- 0
	i <- 2
	//Proceso 
	Escribir n1
	Escribir n2
	Mientras i < n Hacer
		suma <- n1 + n2
		Escribir suma
		n1 <- n2
		n2 <- suma
		i <- i +1
	FinMientras
	Escribir "fin del programa"
FinAlgoritmo
