Algoritmo ej12_2_repetir_anidado_multiplicar
	// Declaracion de variables
	definir i Como Entero
	definir j Como Entero
	//Inicializacion de variables
	i<- 1
	Repetir
		Escribir 'Tabla de multiplicar del: ', i  // Accion o conjunto de acciones
		j<-1
		Repetir
			Escribir i, 'x', j '=', i*j // Accion o conjunto de acciones
			j<- j+1
		Hasta Que j>9 // Incremento de la variable de control
		i<- i+1
	Hasta Que i>9 // Incremento de la variable de control
	Escribir 'Fin del program...'
FinAlgoritmo
