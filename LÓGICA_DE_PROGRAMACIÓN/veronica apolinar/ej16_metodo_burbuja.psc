Algoritmo ej16_metodo_burbuja
	//https://es.wikipedia.org/wiki/Algoritmo_de_ordenamiento
	//https://es.wikipedia.org/wiki/Ordenamiento_de_burbuja
	//
	// Declaracion del arreglo
	Dimensionar A[8]
	// Declaracion de variables
	Definir i Como Entero
	Definir j Como Entero
	Definir n como entero
	Definir auxiliar Como Entero
	// Inicializacion
	A[0]<-6
	A[1]<-5
	A[2]<-3
	A[3]<-1
	A[4]<-8
	A[5]<-7
	A[6]<-2
	A[7]<-4
	
	i<-1 // Indice para recorrido del arreglo
	n<-8 // Tamano del arreglo
	//Titulo 
	Escribir 'Metodo burbuja'
	// Muestra arreglo antes de ordenar
	Escribir 'Arreglo sin ordenar:'
	Escribir "| ", A[0], " | ", A[1], " | ", A[2], " | ", A[3], " | ", A[4], " | ", A[5], " | ", A[6], " | ", A[7], " |"
	//
	//Proceso 
	Mientras i<n-1 Hacer
		j<-0
		Mientras j<n-i Hacer
			si A[j]>A[j+1] Entonces
				auxiliar <- A[j]
				A[j] <- A[j+1]
				A[j+1] <- auxiliar
			FinSi
			j<-j+1
		FinMientras
		Escribir 'Ciclo ', i,
		Escribir "| ", A[0], " | ", A[1], " | ", A[2], " | ", A[3], " | ", A[4], " | ", A[5], " | ", A[6], " | ", A[7], " |"
		i<-i+1
	FinMientras
	//
	//Muestra el arreglo ordenado
	Escribir 'Arreglo ordenar:'
	Escribir "| ", A[0], " | ", A[1], " | ", A[2], " | ", A[3], " | ", A[4], " | ", A[5], " | ", A[6], " | ", A[7], " |"
	
	Escribir 'Final del programa'
FinAlgoritmo
