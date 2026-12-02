Algoritmo ej10_para_fibonacci_con_entrada
	//Defino variables
	Definir n1, n2, suma Como Real
	Definir n, i Como Entero
	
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
	
	// Validar que n es mayor a 0.
	Si n <= 0 Entonces
		Escribir "La cantidad de valores debe ser mayor a 0."
	SiNo
		Si n = 1 Entonces
			Escribir n1
		SiNo
			// Si n es 2 o más, mostramos los dos primeros valores
			Escribir n1
			Escribir n2
			
			// Si n es exactamente 2, i inicia en 3 (3 > 2), por lo que 
			// el ciclo Para no da ninguna vuelta y termina correctamente.
			Para i <- 3 Hasta n Con Paso 1 Hacer
				suma <- n1 + n2
				Escribir suma
				n1 <- n2
				n2 <- suma
			FinPara
		FinSi
	FinSi
	
	Escribir "Fin del programa."
FinAlgoritmo
