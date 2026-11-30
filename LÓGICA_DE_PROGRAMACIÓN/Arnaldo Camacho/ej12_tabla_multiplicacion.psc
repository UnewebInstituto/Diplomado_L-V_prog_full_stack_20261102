Algoritmo ej12_tabla_multiplicacion
	//declaracion de variables
		Definir i Como Entero
		definir j Como Entero
		Definir n Como Entero
		n<-9
		i<-1
		
		Leer numero
		mientras i <= n Hacer
			j<-1
			Escribir "Ingrese el numero de la tabla de multiplicar:",i
			mientras j <= n Hacer
				Escribir i,"x",j, "=" i*j
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
FinAlgoritmo
