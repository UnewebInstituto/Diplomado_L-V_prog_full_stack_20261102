Algoritmo ej10_algoritmo_mientras_fibonacei_con_entrada
	//declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	definir i Como Entero
	Definir suma Como Real
	//entrada de datos desde el mundo exterior
	Escribir " ingrese el primer valor:"
	Leer n1
	Escribir "ingrese el segundo valor:"
	leer n2
	Escribir "ingrese cantidad de valores en la serie:"
	leer n
	//inicializacion de variables
	suma <-0
	i<- 2
	//Proceso 
	Escribir n1
	Escribir n2
	Mientras i < n Hacer
		suma <- n1 + n2
		Escribir suma
		n1<-n2
		n2<-suma
		i<-i + 1
	FinMientras
	Escribir "findelprograma"
	
FinAlgoritmo
