Algoritmo ej16_metodo_De_la_burbuja
	//Declaracion del arreglo 
	Dimensionar A[8]
// inicializacion de variables
	A[0]<-6
	A[1]<-5
	A[2]<-3
	A[3]<-1
	A[4]<-8
	A[5]<-7
	A[6]<-2
	A[7]<-4
	//declaracion de variables
	Definir i,n Como Entero
	definir j , aux  Como Entero

	i<-1//indice para recorrido
	n<-8//tamaño del arreglo
	Escribir "arreglo inicial"
	Escribir "|",A[0],"|",A[1],"|",A[2],"|",A[3],"|",A[4],"|",A[5],"|",A[6],"|",A[7],"|" 
	
	Mientras i<n-1 Hacer
		j<-0
		Mientras j< n-i Hacer
			si A[j] > A[j+1] Entonces
				aux <- A[j]
				A[j] <- A[j+1]
				A[j+1] <- aux
			FinSi
			j<-j+1
		FinMientras
		Escribir "resultado despues de iteraccion :",i
		Escribir "|",A[0],"|",A[1],"|",A[2],"|",A[3],"|",A[4],"|",A[5],"|",A[6],"|",A[7],"|" 
		
		i<-i+1
	FinMientras
FinAlgoritmo
