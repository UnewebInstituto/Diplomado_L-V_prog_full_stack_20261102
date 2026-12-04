Algoritmo ej17_caso_practico_arreglo
		// Definicion de arreglos
		Dimensionar nombre[100]
		Dimensionar apellido[100]
		Dimensionar edad[100]
		Dimensionar peso[100]
		Dimensionar estatura[100]
		Dimensionar sexo[100]
		
		// Declaracion de variables
		Definir n, i, j, auxEdad Como Entero
		Definir auxPeso, auxEstatura Como Real
		Definir auxNombre, auxApellido, auxSexo, continuar Como Caracter
		
		// Inicializacion de variables
		continuar <- "S"
		
		Mientras Mayusculas(continuar) == "S" Hacer
			n <- -1
			Mientras n < 0 o n > 100 Hacer
				Escribir "Escribir el numero de personas a encuestar"
				Escribir "Minimo 0, maximo 100: "
				Leer n
				Si n < 0 o n > 100 Entonces
					Escribir "ERROR: minimo 0, maximo 100"
				FinSi
			FinMientras
			
			Si n > 0 Entonces
				// Lectura de datos de cada persona (indices de 0 a n-1)
				i <- 0
				Mientras i < n Hacer
					Escribir "--- Persona ", i + 1, " ---"
					Escribir "Nombre: "
					Leer nombre[i]
					Escribir "Apellido: "
					Leer apellido[i]
					Escribir "Edad: "
					Leer edad[i]
					Escribir "Peso (kg): "
					Leer peso[i]
					Escribir "Estatura (m): "
					Leer estatura[i]
					Escribir "Sexo (M/F): "
					Leer sexo[i]
					i <- i + 1
				FinMientras
				
				// Ordenamiento burbuja por edad ascendente sincronizando todos los arreglos
				i <- 0
				Mientras i < n - 1 Hacer
					j <- 0
					Mientras j < n - 1 - i Hacer
						Si edad[j] > edad[j + 1] Entonces
							// Intercambio de edad
							auxEdad <- edad[j]
							edad[j] <- edad[j + 1]
							edad[j + 1] <- auxEdad
							
							// Intercambio de nombre
							auxNombre <- nombre[j]
							nombre[j] <- nombre[j + 1]
							nombre[j + 1] <- auxNombre
							
							// Intercambio de apellido
							auxApellido <- apellido[j]
							apellido[j] <- apellido[j + 1]
							apellido[j + 1] <- auxApellido
							
							// Intercambio de peso
							auxPeso <- peso[j]
							peso[j] <- peso[j + 1]
							peso[j + 1] <- auxPeso
							
							// Intercambio de estatura
							auxEstatura <- estatura[j]
							estatura[j] <- estatura[j + 1]
							estatura[j + 1] <- auxEstatura
							
							// Intercambio de sexo
							auxSexo <- sexo[j]
							sexo[j] <- sexo[j + 1]
							sexo[j + 1] <- auxSexo
						FinSi
						j <- j + 1
					FinMientras
					i <- i + 1
				FinMientras
				
				// Resultados de edad minima y maxima con su respectiva persona
				Escribir ""
				Escribir "=== RESULTADOS POR EDAD ==="
				Escribir "Minima edad: ", edad[0], " anos - ", nombre[0], " ", apellido[0], " (", Mayusculas(sexo[0]), ", ", peso[0], " kg, ", estatura[0], " m)"
				Escribir "Maxima edad: ", edad[n - 1], " anos - ", nombre[n - 1], " ", apellido[n - 1], " (", Mayusculas(sexo[n - 1]), ", ", peso[n - 1], " kg, ", estatura[n - 1], " m)"
				
				// Listado ordenado
				Escribir ""
				Escribir "=== LISTADO ORDENADO POR EDAD ==="
				i <- 0
				Mientras i < n Hacer
					Escribir i + 1, ". ", nombre[i], " ", apellido[i], " | Edad: ", edad[i], " | Peso: ", peso[i], " | Estatura: ", estatura[i], " | Sexo: ", Mayusculas(sexo[i])
					i <- i + 1
				FinMientras
			SiNo
				Escribir "No se ingresaron personas (n = 0)."
			FinSi
			
			Escribir ""
			Escribir "¿Desea efectuar un nuevo proceso (S/N)?"
			Leer continuar
		FinMientras
FinAlgoritmo

