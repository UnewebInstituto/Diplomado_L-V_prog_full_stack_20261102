Algoritmo ej13_arreglos
	// declaracion de variables
	Dimensionar alumnos[5]
	Definir i Como Entero
	// inicializacion 
	alumnos[0] <- 'Veronica"
	alumnos[1] <- "Arnaldo"
	alumnos[2] <- "samuel"
	alumnos[3] <- "Erick" 
	alumnos[4] <- "Sebastian"
	// visualizacion del contenido de arreglo
	i <- 0
	Escribir "Estudiantes del curso de logica de programacion"
	Mientras i < 5 hacer 
		Escribir  alumnos[i] 
		i <- i + 1
	FinMientras
FinAlgoritmo
