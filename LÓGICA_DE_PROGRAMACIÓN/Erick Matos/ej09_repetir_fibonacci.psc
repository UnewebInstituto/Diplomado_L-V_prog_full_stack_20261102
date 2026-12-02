Algoritmo ej09_repetir_fibonacci
	//Defino variables
		Definir n1, n2, suma Como Entero
		Definir n, i Como Entero
				
		n1 <- 1
		n2 <- 1
		n <- 10
		suma <- 0
		i <- 2
		
		// Proceso
		Escribir n1
		Escribir n2
		
		Repetir
			suma <- n1 + n2
			Escribir suma
			n1 <- n2
			n2 <- suma
			i <- i + 1
		Hasta Que i >= n
		
		Escribir "Fin del programa."
FinAlgoritmo

