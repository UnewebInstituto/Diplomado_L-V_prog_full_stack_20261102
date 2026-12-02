Algoritmo ej17_Caso_pratico_arreglos
	//
	Dimensionar nombre[100] , apellido[100], edad[100], peso[100], estatura[100], sexo[100]
	//
	Definir i, n, j , aux Como Entero
	Definir continuar Como Caracter
	//
	continuar<- "S'
	Mientras continuar == "S' o continuar == 's" Hacer
		n <- 0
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
			Escribir  "ingrese la edad de la persona" ,  i + 1, ":"
			leer edad[i]
			i <- i + 1
		FinMientras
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
		
		
		
		
		
		Escribir " desea efectuar un nuevo proceso (S/N) "
		leer continuar
	FinMientras
FinAlgoritmo
