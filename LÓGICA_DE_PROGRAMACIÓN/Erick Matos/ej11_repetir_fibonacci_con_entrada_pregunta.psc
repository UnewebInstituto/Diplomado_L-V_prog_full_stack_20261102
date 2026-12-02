Algoritmo ej11_repetir_fibonacci_con_entrada_pregunta
	Definir n1, n2, suma Como Real
	Definir n, i Como Entero
	Definir continuar Como Cadena
	continuar <- 'S'
	// Ciclo exterior: siempre pide al menos una serie y repite si el usuario dice S o s
	Repetir
		// Entrada de datos
		Escribir "Por favor, ingrese el primer valor."
		Leer n1
		Borrar Pantalla
		Escribir "Por favor, ingrese el segundo valor."
		Leer n2
		Borrar Pantalla
		Escribir "Ingrese cantidad de valores en la serie."
		Leer n
		Borrar Pantalla
		
		suma <- 0
		// Valida si el valor de n es mayor a 0.
		Si n <= 0 Entonces
			Escribir "La cantidad de valores debe ser mayor a 0."
		SiNo
			Si n = 1 Entonces
				Escribir n1
			SiNo
				Escribir n1
				Escribir n2
				i <- 2
				
				// Como Repetir se ejecuta al menos una vez, solo entramos si n > 2
				Si n > 2 Entonces
					Repetir
						suma <- n1 + n2
						Escribir suma
						n1 <- n2
						n2 <- suma
						i <- i + 1
					Hasta Que i >= n
				FinSi
			FinSi
		FinSi
		Escribir "¿Desea generar una nueva serie Fibonacci (S/N)?"
		Leer continuar
	Hasta Que continuar <> "S" Y continuar <> "s"//Acción
	Borrar Pantalla
	Escribir "Fin del programa."
FinAlgoritmo