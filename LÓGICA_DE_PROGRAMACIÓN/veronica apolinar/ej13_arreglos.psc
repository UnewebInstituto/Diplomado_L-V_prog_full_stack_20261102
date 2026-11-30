Algoritmo ej13_arreglos
	// Declaracion de variables
	Dimensionar alumnos[5]
	Definir i como entero
	// Inicializacion
	alumnos[0] <- 'Veronica'
	alumnos[1] <- 'Arnaldo'
	alumnos[2] <- 'Samuel'
	alumnos[3] <- 'Erick'
	alumnos[4] <- 'Sebastian'
	// Visualizacion del contenido del arreglo
	i <- 0
	Escribir 'Estudiantes del curso de Logica de Programacion'
	Mientras i < 5 Hacer
		Escribir alumnos[i]
		i <- i + 1
	FinMientras
	Escribir 'Fin del programa'
FinAlgoritmo
