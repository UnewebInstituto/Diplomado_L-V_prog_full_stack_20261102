Algoritmo ej09_algoritmo_mientras_fibonacei
	//declaracion de variables
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	definir i Como Entero
	Definir suma Como Real
	//inicializacion de variables
	n1<- i
	n2 <- 1
	n<- 10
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
