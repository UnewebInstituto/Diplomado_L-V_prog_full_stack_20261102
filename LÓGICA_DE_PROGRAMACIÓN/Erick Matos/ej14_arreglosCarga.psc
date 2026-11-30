Algoritmo ej14_arreglosCarga
	//Definir arreglo con el máximo a contener
	Dimensionar alumnos(30)
	Definir i, n Como Entero//i es el contador , n valor tope
	//Proceso 
	n <- 0
	Mientras n <= 0 o n>30 Hacer
		Escribir "¿Cuantos estudiantes desea registrar?"
		Leer n
		si n <= 0 o n >30 Entonces
			Escribir "ERROR! : Debe ingresar un valor entre 1 y 30."
		FinSi
	FinMientras
	i <- 0
	Mientras i < n Hacer
		Escribir "Ingrese el nombre del estudiante", i + 1, " : "
		Leer alumnos[i]
		i <- i + 1
	FinMientras
	Escribir "Listado de estudiantes ingresados : "
	i <- 0
	Mientras i < n Hacer
		Escribir alumnos[i]
	FinMientras
	Escribir "FIN DEL PROGRAMA"
FinAlgoritmo
