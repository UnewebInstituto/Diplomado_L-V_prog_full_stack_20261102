Algoritmo ej12_mientras_anidado_multiplicar
	// Declaracion de variables
	Definir n Como Entero
	definir i Como Entero
	definir j Como Entero
	//Inicializacion de variables
	n<- 9
	i<- 1
	Mientras i <= n Hacer
		Escribir 'Tabla de multiplicar del: ', i 
		j<-1
		Mientras j <= n Hacer
			Escribir i, 'x', j '=', i*j
			j<- j+1
		FinMientras
		i <- i+1
	FinMientras	
FinAlgoritmo
