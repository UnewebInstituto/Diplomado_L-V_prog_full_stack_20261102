Algoritmo ej14_arreglos_carga
	// Declaracion de variables
	// Definir un arreglo com el maximo a contener
	Dimensionar  alumnos[30]
	Definir i Como Entero // Contador
	Definir n Como Entero // Valor Tope de entrada
	//Proceso de entrada
	n<-0
	Mientras n <= 0 o n > 30 Hacer
		Escribir 'Cuantos estudiantes va a ingresar?"
		Leer n
		si n <= 0 o n > 30 Entonces
			Escribir 'Error: Debe ingresar un valor entre 1 y 30'
		FinSi
	FinMientras
	i<-0
	Mientras i < n Hacer
		Escribir 'Ingrese el nombre del estudiante', i+1, ":"
		Leer alumnos[i]
		i<-i+1
	FinMientras
	Escribir 'Listado de estudiantes ingresados'
	i<-0
	Mientras i<n Hacer
		Escribir alumnos[i]
		i<-i+1
	FinMientras
	Escribir 'Fin del programa'
FinAlgoritmo
