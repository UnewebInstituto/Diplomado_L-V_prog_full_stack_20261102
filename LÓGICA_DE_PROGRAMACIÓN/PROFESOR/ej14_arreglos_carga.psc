Algoritmo ej14_arreglos_carga
	// Declaración de variables
	// Definir un arreglos con el máximo a contener
	Dimensionar alumnos(30)
	Definir i Como Entero
	Definir n Como Entero
	// Proceso de entrada
	n <- 0 // Contador
	Mientras n<=0 O n>30 Hacer // Valor Tope de entradas
		Escribir '¿Cuántos estudiantes va a ingresar?'
		Leer n
		Si n<=0 O n>30 Entonces
			Escribir 'ERROR: Debe ingresar un valor entre 1 y 30'
		FinSi
	FinMientras
	i <- 0
	Mientras i<n Hacer
		Escribir 'Ingrese el nombre del estudiante ', i+1, ':'
		Leer alumnos[i]
		i <- i+1
	FinMientras
	Escribir 'Listado de estudiantes ingresados'
	i <- 0
	Mientras i<n Hacer
		Escribir alumnos[i]
		i <- i+1
	FinMientras
	Escribir 'Fin del programa...'
FinAlgoritmo
