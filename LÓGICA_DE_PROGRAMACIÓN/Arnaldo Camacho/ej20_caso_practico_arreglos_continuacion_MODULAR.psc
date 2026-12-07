Funcion reporte(argNombre,argApe,argPeso,argEst,argEda,argSex, cantidad)
	
	Escribir "reporte de los datos ingresados"
	i<-0
	Escribir " Nombre.apellido, sexo,peso,estatura"
	Mientras i< cantidad Hacer
		Escribir "argNombre[i], ",", argApe[i] , ",", argPeso[i] , ",", argEst[i] ,",", argEda[i],argSex[i] "," "
		i<-i+1
	FinMientras
	
FinFuncion












Algoritmo ej18_caso_practico_arreglos_continuacion
	// Definición de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaración de variables
	Definir i, j, n, auxEntero,cntHombre,cntMujer Como Entero
	Definir continuar Como Caracter
	Definir sumaEdad,sumaPeso,sumaEstatura,auxReal como real
	
	// Inicialización de variables
	continuar <- "S"
	Mientras continuar == "S" o continuar == "s" Hacer
		n <- 0
		cntHombre<- 0 
		cntMujer<-0
		sumaEdad<- 0
		sumaEstatura<- 0
		sumaPeso <- 0
		///////////////////////////////
		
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
			//procesamieto de edad
			edad[i]<--1
			Mientras  edad[i] < 0 o edad[i] > 120 Hacer
				Escribir "Ingrese la edad de la persona ", i+1, ":"
				leer edad[i]
				si edad[i] <0 o edad[i] >120 Entonces
					Escribir "ERROR: la edad de estar comprededida entre 0 y 120 años"
				SiNo
					//acumular la edad ingresada 
					sumaEdad <- sumaEdad + edad[i]
				FinSi
			FinMientras
			//procesamiento de estatura
			estatura[i] <- 0
			mientras estatura[i] <= 0 o estatura[i] > 2.5 Hacer
				Escribir "Ingrese la estatura de la persona " , i+1,":"
				Leer estatura[i]
				si estatura[i] <= 0 o estatura[i] > 2.5 Entonces
					Escribir "ERROR; la estatura debe ser mayor a 0 y <= 2.5 metros"
				SiNo
					sumaEstatura<-sumaEstatura+estatura[i]
				FinSi
			FinMientras
			
			
			/////////peso
			peso[i] <- 0
			mientras peso[i] <= 0 o peso[i] > 200 Hacer
				Escribir "Ingrese la peso de la persona " , i+1,":"
				Leer peso[i]
				si peso[i] <= 0 o peso[i] > 200 Entonces
					Escribir "ERROR; la peso debe ser mayor a 0 y <= 200kg"
				SiNo
					sumaPeso<-sumaPeso+peso[i]
				FinSi
			FinMientras
			
			
			//procesamiento de sexo
			sexo[i] <- ""
			mientras sexo[i] <>"F" y sexo[i] <> "f"  y sexo[i] <> "M" y sexo[i]<> "m" Hacer
				
				Escribir "Ingrese la sexo de la persona " , i+1,":"
				
				Leer sexo[i]
				si sexo[i] <>"F" y sexo[i] <> "f"  y sexo[i] <> "M" y sexo[i]<> "m" Entonces
					Escribir "ERROR; la sexo debe ser F O M"
				SiNo
					si sexo[i] == "F" o sexo[i]== "f"
						cntMujer<-cntMujer+1
					sino
						cntHombre<-cntHombre+1
					FinSi
					
				FinSi
			FinMientras
			
			nombre[i] <-""
			apellido[i]<-""
			
			mientras nombre[i] = " " o apellido[i] = "" Hacer
				Escribir "ingrese nombre de la persona " , i+1, ":"
				Leer nombre[i]
				Escribir "ingrese apellido de la persona " , i+1, ":"
				Leer apellido[i]
				si nombre[i] = "" o apellido[i] = "" Entonces
					Escribir " ERROR: debe ingresar nombre y apellido"
					
				FinSi
			FinMientras
			
			i <- i + 1
		FinMientras
		
		
		reporte(argNombre,argApe,argPeso,argEst,argEda,argSex,n)
		
		Escribir "RESUMEN"
		//  Ordenamiento de arreglos
		//edad
		//********************************************************
		i <- 1
		Mientras i<n-1 Hacer
			j <- 0
			Mientras j<n-i Hacer
				Si edad[j]>edad[j+1] Entonces
					auxReal <- edad[j]
					edad[j] <- edad[j+1]
					edad[j+1]<-auxReal
				FinSi
				j <- j+1
			FinMientras
			i <- i+1
		FinMientras
		
			//peso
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
			
				//// estatura
				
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
		Escribir " Promedio de edad......:",sumaEdad/n
		//////////////////////////////////////////////
		Escribir "Promedio estatura:",sumaEstatura/n
		Escribir " Minimo estatura Iingresado: " , estatura[0]
		Escribir "Maximo estatra ingresado:", estatura[n-1]
		//****************************************************
		Escribir "promedio de hombres....", cntHombre/n*100,"%"
		Escribir "promedio de mujeres...." ,cntMujer/n*100,"%"
		////////////////////////////////////////////////
		Escribir "promedio peso:",sumaPeso/n
		Escribir " Minimo peso Iingresado: " , peso[0]
		Escribir "Maximo peso ingresado:", peso[n-1]
		///////////////////////////////////////////////
		
		//********************************************************
		
		Escribir "¿Desea efectuar un nuevo proceso (S/N)?"
		Leer continuar
	FinMientras


FinAlgoritmo
