Algoritmo ej14_arreglosCarga
	// Definir arreglo con el máximo a contener
	Dimensionar alumnos(30)
	Definir i, n Como Entero
	// Proceso
	n <- 0 // i es el contador , n valor tope
	Mientras n<=0 O n>30 Hacer
		Escribir '¿Cuantos estudiantes desea registrar?'
		Leer n
		Si n<=0 O n>30 Entonces
			Escribir 'ERROR! : Debe ingresar un valor entre 1 y 30.'
		FinSi
	FinMientras
	i <- 0
	Mientras i<n Hacer
		Escribir 'Ingrese el nombre del estudiante', i+1, ' : '
		Leer alumnos[i]
		i <- i+1
	FinMientras
	Escribir 'Listado de estudiantes ingresados : '
	i <- 0
	Mientras i<n Hacer
		Escribir alumnos[i]
		i <- i+1
	FinMientras
	Escribir 'FIN DEL PROGRAMA'
FinAlgoritmo
