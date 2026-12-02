Algoritmo ej09_para_fibonacci
	//Defino variables
	Definir n1, n2, suma Como Entero
	Definir n, i Como Entero
	
	n1 <- 1
	n2 <- 1
	n <- 10
	suma <- 0
	
	// Proceso
	Escribir n1
	Escribir n2
	
	// El ciclo arranca en 3 porque ya mostramos los primeros 2 términos
	Para i <- 3 Hasta n Con Paso 1 Hacer
		suma <- n1 + n2
		Escribir suma
		n1 <- n2
		n2 <- suma
	FinPara
	
	Escribir "Fin del programa."
FinAlgoritmo
