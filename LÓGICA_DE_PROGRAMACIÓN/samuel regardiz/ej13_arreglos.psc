Algoritmo ej13_arreglos
	//declaracion de variabbles
	Dimensionar alumnos[5]
	Definir i Como Entero
	//inicializacion
	alumnos[0] <- "veronica"
	alumnos[1] <- "arnaldo"
	alumnos[2] <- "samuel"
	alumnos[3] <- "erick"
	alumnos[4] <- "sebastian"
	//visualisacion del contenido del arreglo
	i <- 0
	Escribir  "estudiantes de curso de programacion"
	Mientras i < 5 Hacer
		Escribir alumnos[i]
		i <- i + 1
	FinMientras
	Escribir "fin del programa"
FinAlgoritmo
