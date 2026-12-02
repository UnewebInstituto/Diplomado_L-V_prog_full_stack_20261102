Algoritmo ej16_metodo_de_la_burbuja
	//Declaración del arreglo
	Dimensionar A[8]
	//Declaración de variables
	Definir i, n , j, aux Como Entero
	//Inicializar variables
	A[0] <- 6
	A[1] <- 5
	A[2] <- 3
	A[3] <- 1
	A[4] <- 8
	A[5] <- 7
	A[6] <- 2
	A[7] <- 4
	n <- 8
	i <- 1 //Indice para recorrido
	 //Tamaño del arreglo
	Escribir "Contenido del arreglo inicial"
	Escribir " | ",A[0]," | ",A[1]," | ",A[2]," | ",A[3]," | ",A[4]," | ",A[5]," | ",A[6]," | ",A[7]," | "
	Mientras i < n - 1 Hacer
		j <- 0
		Mientras j < n - i Hacer
			Si A[j] > A[j+1] Entonces
			aux <- A[j] //asigno a aux el valor de A[j]
			A[j] <- A[j+1]//asigno a j el valor de j+1
			A[j+1] <- aux// asigno a j+1 el valor de aux
			FinSi
			j<- j + 1//j se incrementa en 1
		FinMientras
		Escribir 'Resultado después de iteracción:', i
		Escribir '| ', A[0], ' | ', A[1], ' | ', A[2], ' | ', A[3], ' | ', A[4], ' | ', A[5], ' | ', A[6], ' | ', A[7], ' |'
		i <- i + 1
	FinMientras
FinAlgoritmo
