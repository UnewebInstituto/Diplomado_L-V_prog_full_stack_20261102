Algoritmo ej17_caso_practico_arreglo
	//definicion de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	//declaracion de variables
	Definir n,i,j Como Entero
	Definir continuar Como Caracter
	//inicializacion de variables
	continuar<-"S"
	Mientras  continuar == "S" o continuar =="S" Hacer
		n <- 0
		Mientras n < 0 o n > 100 Hacer
			Escribir "escribir el numero de personas a encuestar"
			Escribir " minimo 0 maximo 100 : "
			leer n
			si n <0 o n > 100 Entonces
				Escribir "ERROR: minimo 1 maximo 100"
			FinSi
		FinMientras
		i <- 0
		Mientras i < n Hacer
			Escribir "ingresa la edad de la persona " , i+1,":"
			Leer edad[i]
			i<- i + 1
		FinMientras
		//**************************
		Mientras i<n-1 Hacer
			j<-0
			Mientras j< n-i Hacer
				si edad[j] > edad[j+1] Entonces
					aux <- edad[j]
					edad[j] <- edad[j+1]
					edad[j+1] <- aux
				FinSi
				j<-j+1
			FinMientras
			i <- i+1
			Escribir " minima edad ingresada:", edad[0]
			Escribir " maxima edad ingresada;", edad[-1]
		Escribir "¿Desea efectuar un nuevo proceso (S/N)"
		Leer continuar
	FinMientras
FinMientras

FinAlgoritmo
