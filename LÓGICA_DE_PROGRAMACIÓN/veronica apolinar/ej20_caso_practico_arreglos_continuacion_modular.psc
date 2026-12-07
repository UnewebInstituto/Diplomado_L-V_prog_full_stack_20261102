Funcion reporte(argNom, argApe, argEda, argEst, argPes, argSex, cantidad)
	Definir i Como Entero // Variable privada
	Escribir 'Reporte de los datos ingresados'
	i<-0
	Escribir 'Nombre, Apellido, Edad, Estatura, Peso, Sexo'
	Mientras i < cantidad Hacer
		Escribir argNom[i], ', ', argApe[i], ', ',  argEda[i], ', ', argEst[i], ', ', argPes[i],  ', ', argSex[i]
		i<-i+1
	FinMientras
FinFuncion
Algoritmo ej18_caso_practico_arreglos_continuacion
	// Definicion de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaracion de variables
	Definir i, n, j, auxiliarEntero, cntHombre, cntMujer Como Entero
	Definir continuar Como Caracter
	definir sumaEdad, sumaPeso, sumeEstatura, auxiliarReal Como Real
	// Inicializacion de variables
	continuar <- 'S'
	Mientras continuar == 'S' o continuar == 's' hacer
		n<-0
		cntHombre<-0
		cntMujer<-0
		sumaEdad<-0
		sumaPeso<-0
		sumaEstatura<-0
		Mientras n <= 0 o n > 100 Hacer
			Escribir 'Ingrese el numero de personas a encuestar '
			Escribir 'Minimo 1 maximo 100: '
			leer n
			si n <= 0 o n > 100
				Escribir "ERROR: Minimo 1 maximo 100: '
			FinSi
		FinMientras
		i<-0
		Mientras i < n Hacer
			// Procesamiento de nombre y apellido\
			nombre[i]<-''
			apellido[i]<-''
			Mientras nombre[i] == '' o apellido[i] =='' hacer
				Escribir 'Ingrese el nombre de la persona ', i+1, ': '
				leer nombre[i]
				Escribir 'Ingrese el apellido de la persona ', i+1, ': '
				leer apellido[i]
				si nombre[i] == '' o apellido[i] =='' Entonces
					Escribir 'ERROR: Debe ingresar nombre y apellido'
				FinSi
			FinMientras
			
			// Procesamiento de edad
			edad[i] <- -1
			Mientras edad[i] < 0 o edad[i] > 120 hacer
				Escribir 'Ingrese la edad de la persona ', i+1, ': '
				Leer edad[i]
				si edad[i] < 0 o edad[i] > 120 Entonces
					Escribir 'ERROR: la edad debe estar comprendida entre 0 y 120 años'
				SiNo
					// Acumular la edad ingresada
					sumaEdad <- sumaEdad + edad[i]
				FinSi
			FinMientras
			//Procesamiento de estatura
			estatura[i]<-0
			Mientras estatura[i] <= 0 o estatura[i] > 2.5 Hacer
				Escribir 'Ingrese la estatura de la persona ', i+1, ':'
				leer estatura[i]
				si estatura[i] <= 0 o estatura[i] > 2.5 Entonces
					Escribir 'ERROR: La estatura debe ser > a 0 o <= 2.5 metros'
				SiNo
					sumaEstatura <- sumaEstatura + estatura[i]
				FinSi
			FinMientras
			//Procesamiento de peso
			peso[i]<-0
			Mientras peso[i] <= 0 o peso[i] > 200 Hacer
				Escribir 'Ingrese el peso de la persona ', i+1, ':'
				leer peso[i]
				si peso[i] <= 0 o peso[i] > 200 Entonces
					Escribir 'ERROR: El peso debe ser > a 0 o <= 200 kilos'
				SiNo
					sumaPeso <- sumaPeso + peso[i]
				FinSi
			FinMientras
			//Procesamiento de sexo
			sexo[i]<-''
			Mientras sexo[i] <> 'F' y sexo[i] <> 'f' y sexo[i] <> 'M' y sexo[i] <> 'm' Hacer
				Escribir 'Ingrese el sexo de la persona ', i+1, ' (F/M):'
				leer sexo[i]
				si sexo[i] <> 'F' y sexo[i] <> 'f' y sexo[i] <> 'M' y sexo[i] <> 'm' Entonces
					Escribir 'ERROR: El sexo debe ser F (Femenino) o M (Masculino)'
				SiNo
					si sexo[i] == 'F' o sexo[i] == 'f' Entonces
						cntMujer<-cntMujer+1
					SiNo
						cntHombre<-cntHombre +1
					FinSi
				FinSi
			FinMientras
			i<-i+1
		FinMientras
		//Reporte
		//Se difine el proceso reporte, que se encarga de listar el proceso
		reporte(nombre, apellido, edad, estatura, peso, sexo, n)
		
		Escribir 'Resumen:' 
		//Proceso ordenamiento edad 
		i<-1
		Mientras i < n-1 Hacer
			j<-0
			Mientras j < n-i Hacer
				si edad[j] > edad[j+1] Entonces
					auxiliarEntero <- edad[j]
					edad[j] <- edad[j+1]
					edad[j+1] <- auxiliarEntero
				FinSi
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
		//Proceso ordenamiento peso 
		i<-1
		Mientras i < n-1 Hacer
			j<-0
			Mientras j < n-i Hacer
				si peso[j] > peso[j+1] Entonces
					auxiliarReal <- peso[j]
					peso[j] <- peso[j+1]
					peso[j+1] <- auxiliarReal
				FinSi
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
		//Proceso ordenamiento estatura 
		i<-1
		Mientras i < n-1 Hacer
			j<-0
			Mientras j < n-i Hacer
				si estatura[j] > estatura[j+1] Entonces
					auxiliarReal <- estatura[j]
					estatura[j] <- estatura[j+1]
					estatura[j+1] <- auxiliarReal
				FinSi
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
		Escribir 'Menor edad ingresada: ", edad[0]
		Escribir 'Mayor edad ingresada: ", edad[n-1]
		Escribir 'Promedio de edad: ', sumaEdad/n
		Escribir 'Menor estatura ingresada: ", estatura[0]
		Escribir 'Mayor estatura ingresada: ", estatura[n-1]
		Escribir 'Promedio de estatura: ', sumaEstatura/n
		Escribir 'Menor peso ingresada: ", peso[0]
		Escribir 'Mayor peso ingresada: ", peso[n-1]
		Escribir 'Promedio de peso: ', sumaPeso/n
		Escribir '% de Hombres: ', cntHombre/n*100, '%'
		Escribir '% de Mujeres: ', cntMujer/n*100, '%'
		//******************************************
		
		//
		Escribir 'Desea efectuar un nuevo proceso (S/N)?:'
		Leer continuar
	FinMientras
	
FinAlgoritmo
