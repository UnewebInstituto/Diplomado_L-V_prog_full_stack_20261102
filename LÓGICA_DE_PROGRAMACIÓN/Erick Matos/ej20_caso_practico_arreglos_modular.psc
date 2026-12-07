Algoritmo ej20_caso_practico_arreglos_modular
	//Definicion de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	//Declaracion de variables
	Definir i, n, j, aux Como Entero
	Definir continuar Como Caracter
	Definir nombre, apellido Como Cadena
	Definir peso, estatura Como Real
	Definir sexo Como Caracter
	Definir sumarPeso, sumarEstatura, promedioPeso, promedioEstatura Como Real
	Definir conteoM, conteoF Como Entero
	Definir porcentajeM, porcentajeF Como Real
	Definir mayorEstatura, menorEstatura Como Real
	//Inicializacion de variables
	continuar <- "S"
	Mientras continuar == "S" o continuar == "s" Hacer
		n <- 0 //Numero de personas que va a capturar
		Mientras n <= 0 o n > 100 Hacer
			Escribir "Ingrese el numero de personas a encuestar:"
			Escribir "Minimo 0 maximo 100:"
			Leer n
			si n <= 0 o n > 100 Entonces
				Escribir "ERROR! Minimo 0 maximo 100, ingrese un numero entre este rango:"
			FinSi
		FinMientras
		//Captura de datos y validación.
		i <- 0
		Mientras i < n Hacer
			Escribir "Ingrese el nombre de la persona ", i + 1, ":"
			leer nombre[i]
			Escribir "Ingrese el apellido de la persona ", i + 1, ":"
			leer apellido[i]
			Escribir "Ingrese sexo de la persona ", i + 1, "(M/F)", ":"
			Leer sexo[i]
			Mientras sexo[i]<>"M" y sexo[i]<>"m" y sexo[i]<>"F" y sexo[i]<>"f" Hacer
				Escribir "ERROR! Carácter invalido. Solo permite M,m,F,f. Vuelva a ingresar el sexo."
				Leer sexo[i] 
			FinMientras
			Escribir "Ingrese el peso de la persona (en Kg) ", i + 1, ":"
			Leer peso[i]
			Mientras peso[i] <= 0 o peso[i] > 300 Hacer
				Escribir "ERROR! Peso inválido. Ingrese un valor mayor a 0 y menor o igual a 300 kg:"
				Leer peso[i]
			FinMientras
			Escribir "Ingrese la estatura de la persona ", i + 1, "(en metros, ej. 1.75):"
			Leer estatura[i]
			Mientras estatura[i]<= 0 o estatura[i] > 2.5 Hacer
				Escribir "ERROR! Estatura inválida. Ingrese un valor mayor a 0 y hasta 2.5 metros:"
				Leer estatura[i]
			FinMientras
			Escribir "Ingrese la edad de la persona ", i + 1, ":"
			leer edad[i]
			Mientras edad[i] <= 0 O edad[i] > 120 Hacer
				Escribir "ERROR! Edad inválida. Ingrese un valor mayor a 0 y menor o igual a 120:"
				Leer edad[i]
			FinMientras
			i <- i + 1
		FinMientras
		Escribir "=== RESUMEN DE PERSONAS ENCUESTADAS ==="
		i <- 0
		Mientras i < n Hacer
			Escribir "----------------------------------------"
			Escribir "Persona ", i + 1, ":"
			Escribir "  Nombre:   ", nombre[i], " ", apellido[i]
			Escribir "  Edad:     ", edad[i]
			Escribir "  Sexo:     ", sexo[i]
			Escribir "  Peso:     ", peso[i], " Kg"
			Escribir "  Estatura: ", estatura[i], " m"
			i <- i + 1
		FinMientras
		
		Escribir "----------------------------------------"
		Escribir "Datos sobre esta encuesta:"
		
		//Inicializo variables de suma
		sumarPeso <- 0
		sumarEstatura <- 0
		//Promedio peso y estatura
		i <- 0
		Mientras i < n Hacer
			sumarPeso <- sumarPeso + peso[i]
			sumarEstatura <- sumarEstatura + estatura[i]
			i <- i + 1
		FinMientras
		promedioPeso <- sumarPeso / n
		promedioEstatura <- sumarEstatura / n
		Escribir "Promedio de peso: ", promedioPeso, " Kg"
		Escribir "Promedio de estatura: ", promedioEstatura, " m"
		
		//Porcentaje de hombres y mujeres
		//Inicializo variables de conteo 
		conteoM <- 0
		conteoF <- 0
		i <- 0
		Mientras i < n Hacer
			Si sexo[i] == "M" O sexo[i] == "m" Entonces
				conteoM <- conteoM + 1
			SiNo
				conteoF <- conteoF + 1
			FinSi
			i <- i + 1
		FinMientras
		
		porcentajeM <- (conteoM * 100) / n
		porcentajeF <- (conteoF * 100) / n
		
		Escribir "Porcentaje de hombres (M): ", porcentajeM, "% (", conteoM, " de ", n, ")"
		Escribir "Porcentaje de mujeres (F): ", porcentajeF, "% (", conteoF, " de ", n, ")"
		
		//Mayor y menor estatura
		mayorEstatura <- estatura[0]
		menorEstatura <- estatura[0]
		i <- 1
		Mientras i < n Hacer
			Si estatura[i] > mayorEstatura Entonces
				mayorEstatura <- estatura[i]
			FinSi
			Si estatura[i] < menorEstatura Entonces
				menorEstatura <- estatura[i]
			FinSi
			i <- i + 1
		FinMientras
		
		Escribir "Mayor estatura ingresada: ", mayorEstatura, " m"
		Escribir "Menor estatura ingresada: ", menorEstatura, " m"
		
		//Ordenamiento de arreglos
		//******************************************************
		i <- 0 //Indice para recorrido
		//Tamaño del arreglo
		Mientras i<n-1 Hacer
			j <- 0
			Mientras j < n - 1 - i Hacer
				Si edad[j] > edad[j+1] Entonces
					aux <- edad[j] //asigno a aux el valor de edad[j]
					edad[j] <- edad[j+1]//asigno a edad el valor de j+1
					edad[j+1] <- aux// asigno a j+1 el valor de aux
				FinSi
				j<- j + 1//j se incrementa en 1
			FinMientras
			i <- i + 1
		FinMientras
		Escribir "Mínima edad ingresada:", edad[0]
		Escribir "Máxima edad ingresada:", edad[n-1]
		
		//********************************************************
		Escribir "Desea efectuar un nuevo proceso (S/N) ?"
		Leer continuar
	FinMientras
FinAlgoritmo
