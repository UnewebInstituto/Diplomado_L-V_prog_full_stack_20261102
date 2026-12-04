Algoritmo ejercicio_clase3
	// Definicion de arreglos
	Dimensionar nombre[100]
	Dimensionar apellido[100]
	Dimensionar edad[100]
	Dimensionar peso[100]
	Dimensionar estatura[100]
	Dimensionar sexo[100]
	// Declaracion de variables
	Definir continuar, genero, nombre, apellido, sexo Como Caracter
	Definir i, n, j, f, m, edad Como Entero
	Definir f1, m1, auxiliar, pesoPro, peso, estaturaPro, estatura Como Real
	// Inicializacion de variables
	continuar <- 'S'
	Mientras continuar == 'S' o continuar == 's' hacer
		n<-0
		Mientras n <= 0 o n > 100 Hacer
			Escribir 'Ingrese el numero de personas a encuestar '
			Escribir 'Minimo 1 maximo 100: '
			leer n
			si n <= 0 o n > 100 Entonces
				Escribir 'ERROR: Minimo 1 maximo 100: '
			FinSi
		FinMientras
		// Peso**************
		i<-0
		f<-0
		m<-0
		Mientras i < n Hacer
			Escribir 'Ingrese el nombre de la persona ', i+1, ' : '
			Leer nombre[i]
			Escribir 'Ingrese el apellido de la persona ', i+1, ' : '
			Leer apellido[i]
			Escribir 'Ingrese la edad de la persona ', i+1, ' : '
			Leer edad[i]
			Escribir 'Ingrese el peso de la persona ', i+1, ' : '
			Leer peso[i]
			Escribir 'Ingresa la estatura de la persona ', i+1, ' : '
			Leer estatura[i]
			genero<-''
			Mientras genero <> 'F' y genero <> 'f' y genero <> 'M' y genero <> 'm' hacer
				Escribir 'Ingresa el sexo de la persona ', i+1, ' (F/M) : '
				Leer genero
				si genero <> 'F' y genero <> 'f' y genero <> 'M' y genero <> 'm' Entonces
					Escribir 'Error: Escriba F o M para el genero'
				FinSi
			FinMientras
			// cantidad de hombres y mujeres
			si genero == 'F' o genero == 'f' Entonces
				sexo[i]<-genero
				f<-f+1
			SiNo
				si genero == 'M' o genero == 'm' Entonces
					sexo[i]<-genero
					m<-m+1
				FinSi
			FinSi
			//******************
			i<-i+1
		FinMientras 
		//*******************
		//Calulo de promedio de peso
		i<-0
		pesoPro<-0
		Mientras i < n Hacer
				pesoPro <- pesoPro + peso[i] 
			i<-i+1
		FinMientras
		pesoPro<-pesoPro/n
		Escribir 'El promedio del peso de las personas es de: ', pesoPro
		//*******************
		//
		//Calulo de promedio de estatura
		i<-0
		estaturaPro<-0
		Mientras i < n Hacer
			estaturaPro <- estaturaPro + estatura[i] 
			i<-i+1
		FinMientras
		estaturaPro<-estaturaPro/n
		Escribir 'El promedio de las estaturas de las personas es de: ', estaturaPro
		//*******************
		//
		//Proceso de porcentaje de hombres y mujeres
		f1<-f*100/n
		m1<-m*100/n
		Escribir 'La muestra tiene ', f1, '% de mujeres y ', m1, '% de hombres'
		//
		//Proceso ordenamiento peso *****************
		i<-0
		Mientras i < n-1 Hacer
			j<-0
			Mientras j < n-i-1 Hacer
				si peso[j] > peso[j+1] Entonces
					auxiliar <- peso[j]
					peso[j] <- peso[j+1]
					peso[j+1] <- auxiliar
				FinSi
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
		Escribir 'Menor peso de las personas ingresadas: ', peso[0]
		Escribir 'Mayor peso de las personas ingresadas: ', peso[n-1]
		//*******************
		//
		//Proceso ordenamiento estatura *****************
		i<-0
		Mientras i < n-1 Hacer
			j<-0
			Mientras j < n-i-1 Hacer
				si estatura[j] > estatura[j+1] Entonces
					auxiliar <- estatura[j]
					estatura[j] <- estatura[j+1]
					estatura[j+1] <- auxiliar
				FinSi
				j<-j+1
			FinMientras
			i<-i+1
		FinMientras
		Escribir 'Menor estatura de las personas ingresadas: ', estatura[0]
		Escribir 'Mayor estatura de las personas ingresadas: ', estatura[n-1]
		//*******************
		Escribir 'Desea efectuar un nuevo proceso (S/N)?:'
		Leer continuar
	FinMientras
FinAlgoritmo

	
	

