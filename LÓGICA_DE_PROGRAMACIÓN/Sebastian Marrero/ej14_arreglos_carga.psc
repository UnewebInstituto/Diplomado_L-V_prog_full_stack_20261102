Algoritmo ej14_arreglos_carga
	// declaracion de variables
	// Definir un arreglos con el maximo a contener 
	Dimensionar alumnos[30]
	Definir i Como Entero // contador
	Definir n Como Entero // valor tope
	// Proceso  de entrada
	i <- 0
	n <- 0
	Mientras n <= 0 o n >=30 Hacer
		Escribir "cuantos estudiantes va a ingresar"
		leer n
		si n <= 0 o n >= 30 Entonces
			Escribir "ERROR: debe ingresar un valor entre 1 y 30"
		FinSi
	FinMientras
	i<- 0
	Mientras i < n Hacer
		Escribir " ingrese el nombre del estudiante " , i + 1, ":"
		leer alumnos[i]
		i <- i + 1
	FinMientras
	Escribir "listado de estudiantes ingresados"
	i<-0 
	mientras i < n hacer 
		Escribir alumnos[i]
	FinMientras
	Escribir "cuantos estudiantes va a ingresar"
FinAlgoritmo
