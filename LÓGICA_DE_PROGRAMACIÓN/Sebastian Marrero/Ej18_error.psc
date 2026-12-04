Algoritmo Ej18_error
	//
	Dimensionar nombre[100] , apellido[100], edad[100], peso[100], estatura[100], sexo[100]
	//
	Definir i, n, j , aux, cntHombre, cntMujer Como Entero
	Definir continuar Como Caracter
	Definir sumaEdad, sumaPeso, sumaEstatura Como Real
	
	//
	continuar<- "S'
	Mientras continuar == "S' o continuar == 's" Hacer
		n <- 0
		cntHombre<- 0
		cntMujer<- 0
		sumaEdad<- 0
		sumaEstatura<-0
		sumaPeso<-0
		Mientras n <= 0 o n > 100 Hacer
			Escribir "ingrese el numero de personas"
			Escribir "minimo 1 maximo 100:"
			leer n
			si n <= 0 o n > 100 Entonces
				Escribir 'Error : minimo 1 maximo 100"
			FinSi
		FinMientras
		i <- 0
		mientras i < n Hacer
			//
			edad[i] <- -1
			Mientras edad[i] < 0 o edad[i]  >120 Hacer
			 Escribir  "ingrese la edad de la persona" ,  i + 1, ":"
			 leer edad[i]
			 si edad[i] <0 o edad[i] > 120 Entonces
				 Escribir "ERROR: la edad debe estar comprendido entre 0 y 120 anos"
			 sino 
				 //
				 sumaEdad <- sumaEdad + edad[i]
			 FinSi
		 fin mientras
		 //
		 estatura[i] <- 0
		 
		 mientras estatura[i] <= 0 o 0 > estatura[i] > 2.5 Hacer
			 Escribir "ingrese la estatura de la persona",i+1,":"
			 leer estatura[i]
			 si estatura[i] <= 0 o estatura >[i] 2.5 Entonces
				 Escribir "ERROR: la estaturadebe ser mayor a 0 y menor o igual 2.5 metros"
			 SiNo
				 sumaEstatura <- sumaEstatura + estatura[i]
			 FinSi
			 i <- i + 1
		 FinMientras
		 
		FinMientras
		
		peso[i] <- 0
		mientras peso[i] <= 0 o 0 > peso[i] >200 Hacer
			Escribir "ingrese la peso de la persona",i+1,":"
			leer peso[i]
			si peso[i] <= 0 o peso[i] > 200 Entonces
				Escribir "ERROR: la peso debe ser mayor a 0 y menor o igual 2.5 metros"
			SiNo
				sumaPeso <- sumaPeso + peso[i]
			FinSi
			i <- i + 1
		//
		
		
		
		
		
		
		
		
		
		
		
		
		
		
		i <- 1
		Mientras i < n - 1 Hacer
			j <- 0
			Mientras j < n - i Hacer
				si edad[j] > edad[j+1] Entonces
					aux <- edad[j]
					edad[j] <- edad[j + 1]
					edad[j + 1] <- aux
				FinSi
				j <- j + 1
			FinMientras
			i <- i + 1
		FinMientras
		Escribir " minima edad ingresada :", edad[0]
		Escribir " maxima edad ingresada :", edad[n-1]
		Escribir "promedio de edad .....:" , sumaEdad/n
		Escribir " promedio de estatura....." sumaEstatura/n
		Escribir "promedio de peso.:" , sumaPeso/n
		
		
		
		
		Escribir " desea efectuar un nuevo proceso (S/N) "
		leer continuar
	FinMientras
FinAlgoritmo
