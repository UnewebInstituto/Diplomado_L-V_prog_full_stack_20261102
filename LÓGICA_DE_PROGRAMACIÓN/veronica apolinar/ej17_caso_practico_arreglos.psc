Algoritmo ej17_caso_practico_arreglos
	// Definicion de arreglos
	Dimensionar nombre[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaracion de variables
	Definir i, n, j, auxiliar Como Entero
	Definir continuar Como Caracter
	// Inicializacion de variables
	continuar <- 'S'
	Mientras continuar == 'S' o continuar == 's' hacer
		n<-0
		Mientras n <= 0 o n > 100 Hacer
			Escribir 'Ingrese el numero de personas a encuestar '
			Escribir 'Minimo 1 maximo 100: '
			leer n
			si n <= 0 o n > 100
				Escribir "ERROR: Minimo 1 maximo 100: '
			FinSi
		FinMientras
		// Edad
		Mientras i < n Hacer
			Escribir "Ingrese la edad de la persona ', i+1, ': '
			Leer edad[i]
			i<-i+1
		FinMientras
		//Proceso ordenamiento edad 
		i<-1
		Mientras i < n-1 Hacer
			j<-0
			Mientras j < n-i Hacer
				si edad[j] > edad[j+1] Entonces
					auxiliar <- edad[j]
					edad[j] <- edad[j+1]
					edad[j+1] <- auxiliar
				FinSi
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
		Escribir 'Menor edad de las personas ingresadas: ", edad[0]
		Escribir 'Mayor edad de las personas ingresadas: ", edad[n-1]
		//
		Escribir 'Desea efectuar un nuevo proceso (S/N)?:'
		Leer continuar
	FinMientras
	
FinAlgoritmo
