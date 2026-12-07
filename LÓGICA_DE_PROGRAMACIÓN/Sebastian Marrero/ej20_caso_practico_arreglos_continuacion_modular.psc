Funcion reporte(argNombre, argApellido, argSexo, argEdad, argPeso, argEstatura)
	Escribir "Reporte de los datos ingresados"
	i <- 0
	Escribir "nombre, apellido, sexo, edad, peso, estatura"
	Mientras i < n Hacer
		Escribir argNombre[i] , ",", argApellido[i], ",",argSexo[i], ",",argEdad[i], ",",argPeso[i], ",", argEstatura[i] 
	FinMientras
FinFuncion


Algoritmo ej20_caso_practico_arreglos_continuacion_modular
	// Definición de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaración de variables
	Definir i, j, n, auxEntero, cntHombre, cntMujer Como Entero
	Definir continuar Como Caracter
	Definir sumaEdad, sumaPeso, sumaEstatura, auxReal Como Real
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
			// Procesamiento de Nombre y Apellido
			nombre[i] <- ""
			apellido[i] <- ""
			Mientras nombre[i] == "" O apellido[i] == "" hacer
				Escribir "Ingrese el nombre de la persona ", i+1, ":"
				Leer nombre[i]
				Escribir "Ingrese el apellido de la persona ", i+1, ":"
				Leer apellido[i]
				Si nombre[i] == "" o apellido[i] == "" Entonces
					Escribir "ERROR: Debe ingresar nombre y apellido"
				FinSi
			FinMientras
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
			estatura[i] <- 0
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
			
			// Procesamiento de sexo
			sexo[i] <- ''
			Mientras sexo[i] <> 'F' y sexo[i] <> 'f' y sexo[i] <> 'M' y sexo[i] <> 'm' Hacer
				Escribir "Ingrese el sexo de la persona (F/M):", i+1, ":"
				Leer sexo[i]
				Si sexo[i] <> 'F' y sexo[i] <> 'f' y sexo[i] <> 'M' y sexo[i] <> 'm' Entonces
					Escribir "ERROR: Sexo debe ser F (Femenino) o M (Masculino)"
				SiNo
					Si sexo[i] == 'F' o sexo[i] == "f" Entonces
						cntMujer <- cntMujer + 1
					SiNo
						cntHombre <- cntHombre + 1
					FinSi
				FinSi
			FinMientras
			
			i <- i + 1
		FinMientras
		//Reporte de datos
		reporte(argNombre, argApellido, argSexo, argEdad, argPeso, argEstatura)
		Escribir "Reporte de los datos ingresados"
		i <- 0
		Escribir "nombre, apellido, sexo, edad, peso, estatura"
		Mientras i < n Hacer
			Escribir nombre[i], apellido[i], sexo[i], edad[i], peso[i], estatura[i]
			i <- i + 1
		FinMientras
		Escribir "Resumen:"
		//  Ordenamiento de arreglos
		// Edad
		//********************************************************
		i <- 1
		Mientras i<n-1 Hacer
			j <- 0
			Mientras j<n-i Hacer
				Si edad[j]>edad[j+1] Entonces
					auxEntero <- edad[j]
					edad[j] <- edad[j+1]
					edad[j+1]<-auxEntero
				FinSi
				j <- j+1
			FinMientras
			i <- i+1
		FinMientras
		// Peso
		i <- 1
		Mientras i<n-1 Hacer
			j <- 0
			Mientras j<n-i Hacer
				Si peso[j]>peso[j+1] Entonces
					auxReal <- peso[j]
					peso[j] <- peso[j+1]
					peso[j+1]<-auxReal
				FinSi
				j <- j+1
			FinMientras
			i <- i+1
		FinMientras
		// Estatura
		i <- 1
		Mientras i<n-1 Hacer
			j <- 0
			Mientras j<n-i Hacer
				Si estatura[j]>estatura[j+1] Entonces
					auxReal <- estatura[j]
					estatura[j] <- estatura[j+1]
					estatura[j+1]<-auxReal
				FinSi
				j <- j+1
			FinMientras
			i <- i+1
		FinMientras
		
		
		Escribir "Mínima edad ingresada:", edad[0]
		Escribir "Máxima edad ingresada:", edad[n-1]
		Escribir "Promedio de edad.....:", sumaEdad/n
		
		Escribir "Mínima estatura ingresada:", estatura[0]
		Escribir "Máxima estatura ingresada:", estatura[n-1]
		Escribir "Promedio de estatura.:", sumaEstatura/n
		
		Escribir "Mínimo peso ingresado:", peso[0]
		Escribir "Máximo peso ingresado:", peso[n-1]
		Escribir "Promedio de peso.....:", sumaPeso/n
		
		Escribir "% de Hombres.........:", cntHombre/n*100 , "%"
		Escribir "% de Mujeres.........:", cntMujer/n*100 , "%"
		//********************************************************
		Escribir "¿Desea efectuar un nuevo proceso (S/N)?"
		Leer continuar
	FinMientras
FinAlgoritmo
