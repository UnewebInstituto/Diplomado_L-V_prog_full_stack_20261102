Algoritmo ej14_arreglos_Carga
	// Declaracion de variables
	// defininir un arreglo con el maximo a contenter
	Dimensionar alumnos(30)
	Definir i Como Entero
	Definir n Como Entero
	// proceso de entrada
	i <- 0 // contador
	n <- 0 // valor tope de entradas
	Mientras n<=0 O n>30 Hacer
		Escribir 'cuantos estudiantes desea ingresar'
		Leer n
		Si n<=0 O n>30 Entonces
			Escribir 'error: debe ingresar un valor entre 1 y 30'
		FinSi
	FinMientras
	i <- 0
	Mientras i<n Hacer
		Escribir 'ingrese el nombre del estudiante', i+1, ':'
		Leer alumnos[i]
		i <- i+1
	FinMientras
	Escribir 'listado de estudiantes ingresados'
	i <- 0
	Mientras i<n Hacer
		Escribir alumnos[i]
		i <- i+1
	FinMientras
	Escribir 'fin'
FinAlgoritmo
