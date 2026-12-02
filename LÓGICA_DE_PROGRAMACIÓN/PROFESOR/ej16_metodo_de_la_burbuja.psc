Algoritmo ej16_metodo_de_la_burbuja
	// https://es.wikipedia.org/wiki/Algoritmo_de_ordenamiento
	// https://es.wikipedia.org/wiki/Ordenamiento_de_burbuja
	// Declaración del arreglo
	Dimensionar A(8)
	// Declaración de variables
	Definir i, j, n, aux Como Entero
	// Inicialización de variables
	A[0] <- 6
	A[1] <- 5
	A[2] <- 3
	A[3] <- 1
	A[4] <- 8
	A[5] <- 7
	A[6] <- 2
	A[7] <- 4
	n <- 8
	i <- 1 // Tamaño del arreglo
	Escribir 'Contenido del arreglo inicial' // Indice para recorrido del arreglo
	Escribir '| ', A[0], ' | ', A[1], ' | ', A[2], ' | ', A[3], ' | ', A[4], ' | ', A[5], ' | ', A[6], ' | ', A[7], ' |'
	Mientras i<n-1 Hacer
		j <- 0
		Mientras j<n-i Hacer
			Si A[j]>A[j+1] Entonces
				aux <- A[j]
				A[j] <- A[j+1]
				A[j+1]<-aux
			FinSi
			j <- j+1
		FinMientras
		Escribir 'Resultado después de iteracción:', i
		Escribir '| ', A[0], ' | ', A[1], ' | ', A[2], ' | ', A[3], ' | ', A[4], ' | ', A[5], ' | ', A[6], ' | ', A[7], ' |'
		i <- i+1
	FinMientras
FinAlgoritmo
