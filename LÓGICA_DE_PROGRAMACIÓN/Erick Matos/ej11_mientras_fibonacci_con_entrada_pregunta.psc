Algoritmo ej11_mientras_fibonacci_con_entrada_pregunta
	Definir n1 Como Real
	Definir n2 Como Real
	Definir n Como Entero
	Definir i Como Entero
	Definir suma Como Real
	Definir continuar Como Cadena
	continuar <- 'S'
	// Proceso
	Mientras continuar=='S' O continuar=='s' Hacer
		// Entrada de datos
		Escribir 'Por favor, ingrese el primer valor.'
		Leer n1
		Borrar Pantalla
		Escribir 'Por favor, ingrese el segundo valor.'
		Leer n2
		Borrar Pantalla
		Escribir 'Ingrese cantidad de valores en la serie.'
		Leer n
		Borrar Pantalla
		suma <- 0
		i <- 2
		Escribir n1
		Escribir n2
		Mientras i<n Hacer
			suma <- n1+n2
			Escribir suma
			n1 <- n2
			n2 <- suma
			i <- i+1
		FinMientras
		Escribir 'Desea generar una nueva serie Fibonacci (S/N)?'
		Leer continuar
		Borrar Pantalla
	FinMientras
	Escribir 'Fin del programa.'
FinAlgoritmo
