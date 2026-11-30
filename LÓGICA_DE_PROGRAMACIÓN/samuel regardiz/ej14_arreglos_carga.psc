Algoritmo ej14_arreglos_carga
	Dimensionar alumnos[30]
	Definir i Como Entero //contador
	Definir n como entero //valor tope de entradas
	//Proceso de entrada
	i <- 0
	n <- 0
	Mientras n <= 0 o n > 30 Hacer
		Escribir  "cuantos estudiantes desea ingresar"
		Leer n
		si n < 0 o n > 30 Entonces
			Escribir "error debe ingresar un valor  entre 1 y 30"
		FinSi
	FinMientras
	i <- 0
	Mientras i < n Hacer
		Escribir "ingrese el nombre del estudiante", i+1, ":"
		Leer alumnos[i]
		i <- i +1
	FinMientras
	Escribir "listado de estudiantes ingresados"
	i <- 0
	Mientras i < n Hacer
		Leer  alumnos[i]
		i <- i + 1
	FinMientras
	Escribir "fin del programa"
FinAlgoritmo
