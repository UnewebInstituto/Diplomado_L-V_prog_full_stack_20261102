Algoritmo ej17_caso_practico_arreglos
	// Definición de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaración de variables
	Definir i, j, n, aux Como Entero
	Definir continuar Como Caracter
	// Inicialización de variables
	continuar <- "S"
	Mientras continuar == "S" o continuar == "s" Hacer
		n <- 0
		Mientras n <= 0 o n >100 Hacer
			Escribir "Ingrese el número de personas a encuestar"
			Escribir "Mínimo 1 máximo 100:"
			Leer n
			si n <= 0 o n >100 Entonces
				Escribir "ERROR: Mínimo 1 máximo 100:"
			FinSi
		FinMientras
		i <- 0
		Mientras i < n Hacer
			Escribir "Ingrese la edad de la persona ", i+1, ":"
			leer edad[i]
			i <- i + 1
		FinMientras
		//  Ordenamiento de arreglos
		//********************************************************
		i <- 1
		Mientras i<n-1 Hacer
			j <- 0
			Mientras j<n-i Hacer
				Si edad[j]>edad[j+1] Entonces
					aux <- edad[j]
					edad[j] <- edad[j+1]
					edad[j+1]<-aux
				FinSi
				j <- j+1
			FinMientras
			i <- i+1
		FinMientras
		Escribir "Mínima edad ingresada:", edad[0]
		Escribir "Máxima edad ingresada:", edad[n-1]
		//********************************************************
		Escribir "¿Desea efectuar un nuevo proceso (S/N)?"
		Leer continuar
	FinMientras
FinAlgoritmo
