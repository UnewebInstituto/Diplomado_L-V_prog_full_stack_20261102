Algoritmo ej11_para_fibonacci_con_entrada_pregunta
	//Defino variables
	Definir n1, n2, suma Como Real
	Definir n, i Como Entero
	Definir continuar Como Cadena
	
	continuar <- "S"
	
	// Ciclo principal para repetir todo el programa
	Mientras continuar == "S" O continuar == "s" Hacer
		// Entrada de datos
		Escribir "Por favor, ingrese el primer valor:"
		Leer n1
		Borrar Pantalla
		Escribir "Por favor, ingrese el segundo valor:"
		Leer n2
		Borrar Pantalla
		Escribir "Ingrese cantidad de valores en la serie:"
		Leer n
		Borrar Pantalla
		
		suma <- 0
		
		// Valida que n sea mayor a 0
		Si n <= 0 Entonces
			Escribir "La cantidad de valores debe ser mayor a 0."
		SiNo
			Si n = 1 Entonces
				Escribir n1
			SiNo
				Escribir n1
				Escribir n2
				
				Para i <- 3 Hasta n Con Paso 1 Hacer
					suma <- n1 + n2
					Escribir suma
					n1 <- n2
					n2 <- suma
				FinPara
			FinSi
		FinSi
		// Pregunta
		Escribir 'Desea generar una nueva serie Fibonacci (S/N)?'
		Leer continuar
		Borrar Pantalla
	FinMientras
	Escribir "Fin del programa."
FinAlgoritmo
