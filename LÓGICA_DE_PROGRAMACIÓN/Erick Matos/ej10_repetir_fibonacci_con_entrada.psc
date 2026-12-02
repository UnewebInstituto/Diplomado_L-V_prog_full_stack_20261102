Algoritmo ej10_repetir_fibonacci_con_entrada
	//Defino variables.
	Definir n1, n2, suma Como Real
	Definir n, i Como Entero
	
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
	
	// Validar que n sea mayor a 0.
	Si n <= 0 Entonces
		Escribir "La cantidad de valores debe ser mayor a 0."
	SiNo
		Si n = 1 Entonces
			Escribir n1
		SiNo
			Escribir n1
			Escribir n2
			i <- 2
			
			// Como n >= 2, al llegar aquí i vale 2 y n es al menos 2.
			// Si n = 2, da 1 vuelta calculando el 3.er término? No: si n = 2,
			// solo queremos 2 términos, por eso verificamos antes si n > 2.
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
	
	Escribir "Fin del programa."
FinAlgoritmo