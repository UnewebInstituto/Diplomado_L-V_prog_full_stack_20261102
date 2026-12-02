Algoritmo ej17_caso_practico_arreglos
	//Definición de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	//Declaración de variables
	Definir i, n, j, aux Como Entero
	Definir continuar Como Caracter
	//Inicialización de variables
	continuar <- "S"
	
	Mientras continuar == "S" o continuar == "s" Hacer
		n <- 0
		Mientras n <= 0 o n > 100 Hacer
			Escribir "Ingrese el número de personas a encuestar:"
			Escribir "Mínimo 0 máximo 100:"
			Leer n
			si n <= 0 o n > 100 Entonces
				Escribir "ERROR! Mínimo 0 máximo 100, ingrese un número entre este rango:"
			FinSi
		FinMientras
		
		i <- 0
		
		Mientras i < n Hacer
			Escribir "Ingrese la edad de la persona", i + 1, ":"
			leer edad[i]
			i <- i + 1
		FinMientras
		//Ordenamiento de arreglos
		//******************************************************
		i <- 1 //Indice para recorrido
		//Tamaño del arreglo
		Mientras i < n - 1 Hacer
			j <- 0
			Mientras j < n - i Hacer
				Si edad[j] > edad[j+1] Entonces
					aux <- edad[j] //asigno a aux el valor de edad[j]
					edad[j] <- edad[j+1]//asigno a edad el valor de j+1
					edad[j+1] <- aux// asigno a j+1 el valor de aux
				FinSi
				j<- j + 1//j se incrementa en 1
			FinMientras
			i <- i + 1
		FinMientras
		//********************************************************
		Escribir "MINIMA edad ingresada:", edad[0]
		Escribir "MAYOR edad ingresada:", edad[n-1]
		
		Escribir "Desea efectuar un nuevo proceso (S/N) ?"
		Leer continuar
	FinMientras
FinAlgoritmo
