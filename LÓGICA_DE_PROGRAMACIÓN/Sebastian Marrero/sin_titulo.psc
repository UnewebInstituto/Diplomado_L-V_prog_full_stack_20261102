Algoritmo ej18_caso_practico_arreglos_continuacion
	// Definición de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaración de variables
	Definir i, j, n, aux, cntHombre, cntMujer Como Entero
	Definir continuar Como Caracter
	Definir sumaEdad, sumaPeso, sumaEstatura Como Real
	// Inicialización de variables
	continuar <- "S"
	Mientras continuar == "S" o continuar == "s" Hacer
		n <- 0
		cntHombre <- 0
		cntMujer <- 0
		sumaEdad <- 0
		sumaPeso <- 0
		sumaEstatura <- 0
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
			// Procesamiento de edad
			edad[i] <- -1
			Mientras edad[i] < 0 O edad[i] > 120 Hacer
				Escribir "Ingrese la edad de la persona ", i+1, ":"
				leer edad[i]
				Si edad[i] < 0 O edad[i] > 120 Entonces
					Escribir "ERROR: La edad debe estar comprendida entre 0 y 120 años"
				Sino
					// Acumular la edad ingresada
					sumaEdad <- sumaEdad + edad[i]
				FinSi
			FinMientras
			
			// Procesamiento de estatura
			peso[i] <- 0
			Mientras estatura[i] <= 0 O estatura[i] > 2.5 Hacer
				Escribir "Ingrese la estatura de la persona ", i+1, ":"
				Leer estatura[i]
				Si estatura[i] <= 0 O estatura[i] > 2.5 Entonces
					Escribir "ERROR: La estatura debe ser > 0 o <= 2.5 metros"
				SiNo
					sumaEstatura <- sumaEstatura + estatura[i]
				FinSi
			FinMientras
			
			
			// Procesamiento de peso
			peso[i] <- 0
			Mientras peso[i] <= 0 O peso[i] > 200 Hacer
				Escribir "Ingrese el peso de la persona ", i+1, ":"
				Leer peso[i]
				Si peso[i] <= 0 O peso[i] > 200 Entonces
					Escribir "ERROR: El peso debe ser > 0 o <= 200 kilogramos"
				SiNo
					sumaPeso <- sumaPeso + peso[i]
				FinSi
			FinMientras
			// 
			sexo[i] <- ""
			Mientras sexo[i] = 0 O peso[i] > 200 Hacer
				Escribir "Ingrese el peso de la persona ", i+1, ":"
				Leer peso[i]
				Si peso[i] <= 0 O peso[i] > 200 Entonces
					Escribir "ERROR: El peso debe ser > 0 o <= 200 kilogramos"
				SiNo
					sumaPeso <- sumaPeso + peso[i]
				FinSi
			FinMientras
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
		Escribir "Promedio de edad.....:", sumaEdad/n
		Escribir "Promedio de estatura.:", sumaEstatura/n
		Escribir "Promedio de peso.....:", sumaPeso/n
		//********************************************************
		Escribir "¿Desea efectuar un nuevo proceso (S/N)?"
		Leer continuar
	FinMientras
FinAlgoritmo
