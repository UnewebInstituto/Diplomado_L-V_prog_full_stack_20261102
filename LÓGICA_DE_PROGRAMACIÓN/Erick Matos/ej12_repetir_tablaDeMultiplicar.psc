Algoritmo ej12_repetir_tablaDeMultiplicar
	//Defino variables.
	Definir i, j, n Como Entero
	
	n <- 9
	i <- 1
	
	// Ciclo repetir
	Repetir
		Escribir ""
		Escribir "Tabla de multiplicar del: ", i
		
		j <- 1
		// Ciclo multiplicación
		Repetir
			Escribir i, " x ", j, " = ", i * j
			j <- j + 1
		Hasta Que j > n
		
		i <- i + 1
	Hasta Que i > n
	
	Escribir ""
	Escribir "Fin del programa."
FinAlgoritmo
