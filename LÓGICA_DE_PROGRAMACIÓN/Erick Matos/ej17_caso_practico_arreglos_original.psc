Funcion reporte (argNombre, argApellido, argEdad, argPeso, argEstatura, argSexo, cantidad)
	Definir i Como Entero//variable privada
	Escribir "Reporte de los datos ingresados: "
	i <- 0
	Escribir "Nombre, Apellido, Sexo, Edad, Peso, Estatura"
	Mientras i < cantidad Hacer
		Escribir argNombre[i],",", argApellido[i],",", argEdad[i],",", argPeso[i],",", argEstatura[i]
		i <- i + 1
	FinMientras
FinFuncion

Algoritmo ej17_caso_practico_arreglos
		//Definición de arreglos
		Dimensionar nombre[100]
		Dimensionar apellido[100]
		Dimensionar edad[100]
		Dimensionar peso[100]
		Dimensionar estatura[100]
		Dimensionar sexo[100]
		//Declaración de variables
		Definir i, n, j, auxEntero, cntHombre, cntMujer Como Entero
		Definir continuar Como Caracter
		Definir sumaEdad, sumaPeso, sumaEstatura, auxReal Como Real
		//Inicialización de variables
		continuar <- "S"
		
		Mientras continuar == "S" o continuar == "s" Hacer
			n <- 0
			cntHombre<-0
			cntMujer<-0
			sumaEdad<-0
			sumaPeso<-0
			sumaEstatura<-0
			Mientras n <= 0 o n > 100 Hacer
				Escribir "Ingrese el número de personas a encuestar: "
				Escribir "Mínimo 0 máximo 100:"
				Leer n
				si n <= 0 o n > 100 Entonces
					Escribir "ERROR! Mínimo 0 máximo 100, ingrese un número entre este rango:"
				FinSi
			FinMientras
			
			i <- 0
			
			Mientras i < n Hacer
				//Procesamiento de nombre y apellido
				nombre[i] <- ""
				apellido[i] <- ""
				Mientras nombre[i] == "" o apellido[i] == "" Hacer
					Escribir "Ingrese el nombre de la persona: ", i + 1, ":"
					leer nombre[i]
					Escribir "Ingrese el apellido de la persona: ", i + 1, ":"
					leer apellido[i]
					Si nombre[i] == "" o apellido[i] == "" Entonces
						Escribir "Error: Nombre y apellido no pueden estar vacios."
					FinSi
				FinMientras
				//Procesamiento de edad
				edad[i] <- -1
				Mientras edad[i] < 0 o edad[i] > 120 Hacer
					Escribir "Ingrese la edad de la persona: ", i + 1, ":"
					leer edad[i]
					Si edad[i] < 0 o edad[i] > 120 Entonces
						Escribir "Error: La edad debe estar comprendida entre 0 y 120 años."
					SiNo
						//Acumular la edad ingresada
						sumaEdad <- sumaEdad + edad[i]
					FinSi
				FinMientras
				//Procesamiento de estatura
				estatura[i]<-0
				Mientras estatura[i] <= 0 o estatura[i] > 2.5 Hacer
					Escribir "Ingrese la estatura de la persona: ", i + 1, ":"
					Leer estatura[i]
					Si estatura[i] <= 0 o estatura[i] > 2.5 Entonces
						Escribir "ERROR: La estatura debe ser mayor a 0 o menor o igual a 2.5m."
					SiNo
						sumaEstatura <- sumaEstatura + estatura[i]
					FinSi
				FinMientras
				//Procesamiento de peso
				peso[i]<-0
				Mientras peso[i] <= 0 o peso[i] > 200 Hacer
					Escribir "Ingrese el peso de la persona: ", i + 1, ":"
					Leer peso[i]
					Si peso[i] <= 0 o peso[i] > 200 Entonces
						Escribir "ERROR: el peso debe ser mayor a 0 o menor o igual a 200kg."
					SiNo
						sumaPeso <- sumaPeso + peso[i]
					FinSi
				FinMientras
				//Procesamiento de sexo
				sexo[i]<-""
				Mientras sexo[i] <> "F" y sexo[i] <> "f" y sexo[i] <> "M" y sexo[i] <> "m" Hacer
					Escribir "Ingrese el sexo de la persona: ", i + 1, ":"
					Leer sexo[i]
					Si sexo[i] <> "F" y sexo[i] <> "f" y sexo[i] <> "M" y sexo[i] <> "m" Entonces
						Escribir "ERROR: sexo debe ser F (Femenino) o M (Masculino)."
					SiNo
						si sexo[i] == "F" O sexo[i] == "f" Entonces
							cntMujer <- cntMujer + 1
						SiNo
							cntHombre <- cntHombre + 1
						FinSi
					FinSi
				FinMientras
				i <- i + 1
			FinMientras
			Escribir "Resumen: "
			Escribir "MINIMA edad ingresada: ", edad[0]
			Escribir "MAYOR edad ingresada: ", edad[n-1]
			
			Escribir "MINIMA estatura ingresada: ", estatura[0]
			Escribir "Máxima estatura ingresada: ", estatura[n-1]
			
			Escribir "MINIMO peso ingresado: ", peso[0]
			Escribir "MAYOR peso ingresado: ", peso[n-1]
			
			Escribir "Promedio de edad: ", sumaEdad/n
			Escribir "Promedio de estatura: ", sumaEstatura/n
			Escribir "Promedio de pesos: ", sumaPeso/n
			
			Escribir "Porcentaje de hombres :", cntHombre/n*100, "% "
			Escribir "Porcentaje de mujeres :", cntMujer/n*100, "% "
			
			//******************************************************
			//se define el proceso reporte, que se encargara
			//de listar el detalle de los datos que han sido cargados
			reporte(nombre, apellido, edad, peso, estatura, sexo, n)
			//******************************************************
			
			//Ordenamiento de arreglos
			i <- 0//Indice para recorrido
			Mientras i < n - 1 Hacer
				j <- 0
				Mientras j < n - i Hacer
					Si edad[j] > edad[j+1] Entonces
						auxEntero <- edad[j] //asigno a aux el valor de edad[j]
						edad[j] <- edad[j+1]//asigno a edad el valor de j+1
						edad[j+1] <- auxEntero// asigno a j+1 el valor de aux
					FinSi
					j<- j + 1//j se incrementa en 1
				FinMientras
				i <- i + 1
			FinMientras
			//********************************************************
			i <- 0
			Mientras i < n - 1 Hacer
				j <- 0
				Mientras j < n - i Hacer
					Si peso[j] > peso[j+1] Entonces
						auxReal <- peso[j] //asigno a aux el valor de peso[j]
						peso[j] <- peso[j+1]//asigno a peso el valor de j+1
						peso[j+1] <- auxReal// asigno a j+1 el valor de aux
					FinSi
					j<- j + 1//j se incrementa en 1
				FinMientras
				i <- i + 1
			FinMientras
			//*******************************************************
			i <- 0
			Mientras i < n - 1 Hacer
				j <- 0
				Mientras j < n - i Hacer
					Si estatura[j] > estatura[j+1] Entonces
						auxReal <- estatura[j] //asigno a aux el valor de estatura[j]
						estatura[j] <- estatura[j+1]//asigno a estatura el valor de j+1
						estatura[j+1] <- auxReal// asigno a j+1 el valor de aux
					FinSi
					j<- j + 1//j se incrementa en 1
				FinMientras
				i <- i + 1
			FinMientras
			Escribir "Desea efectuar un nuevo proceso (S/N) ?"
			Leer continuar
		FinMientras
FinAlgoritmo

