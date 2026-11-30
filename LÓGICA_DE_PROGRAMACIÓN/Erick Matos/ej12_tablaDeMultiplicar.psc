Algoritmo ej12_tablaDeMultiplicar
	Definir i, n, j Como Entero
	i <- 1
	n <- 10
	Mientras i<n Hacer
		Escribir "Tabla de multiplicar del: ", i
		j <- 1
		Mientras j < n
			Escribir i, " x ", j, " = ", i*j
			j<-j+1
		FinMientras
		i<-i+1
	FinMientras
	Escribir "Fin del programa."
FinAlgoritmo
