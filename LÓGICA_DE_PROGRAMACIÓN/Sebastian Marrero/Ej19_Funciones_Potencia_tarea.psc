
	Funcion suma <- sumar(arg1, arg2)
		Definir suma Como Real
		suma <- arg1 + arg2
FinFuncion

Funcion resta <- restar(arg1, arg2)
	Definir resta Como Real
	resta <- arg1 - arg2
FinFuncion

Funcion multiplica <- multiplicar(arg1, arg2)
	Definir multiplica Como Real
	multiplica <- arg1 * arg2
FinFuncion

Funcion divide <- dividir(arg1, arg2)
	Definir divide Como Real
	Si arg2 == 0 Entonces
		Escribir "Error: Division por cero"
	SiNo
		divide <- arg1 / arg2
	FinSi
FinFuncion

Funcion pot <- potenciar(base, exponente)
	Definir pot Como Real
	Definir i Como Entero
	pot <- 1 
	Para i <- 1 Hasta exponente Con Paso 1 Hacer
		pot <- pot * base
	FinPara
FinFuncion

Algoritmo Ej19_Funciones_Potencia_tarea
	// Declaracion de variables
	Definir n1, n2 Como Real
	Definir operacion, aux Como Entero
	Definir continuar Como Caracter
	
	// Inicializacion de variables
	continuar <- "S"
	
	// Proceso principal
	Mientras continuar == "S" o continuar == "s" Hacer
		Escribir "Bienvenido a la calculadora"
		Escribir "Ingrese el primer valor (o base para potencia):"
		Leer n1
		
		Escribir "Ingrese la operacion:"
		Escribir "1 - Sumar"
		Escribir "2 - Restar"
		Escribir "3 - Multiplicar"
		Escribir "4 - Dividir"
		Escribir "5 - Potencia (exponente entero positivo)"
		Leer operacion
		
		Segun operacion Hacer
			1:
				Escribir "Ingrese el segundo valor:"
				Leer n2
				Escribir sumar(n1, n2)
			2:
				Escribir "Ingrese el segundo valor:"
				Leer n2
				Escribir restar(n1, n2)
			3:
				Escribir "Ingrese el segundo valor:"
				Leer n2
				Escribir multiplicar(n1, n2)
			4:
				Escribir "Ingrese el segundo valor:"
				Leer n2
				Escribir dividir(n1, n2)
			5:
				Escribir "Ingrese el exponente (entero positivo mayor que 0):"
				Leer aux
				Si aux > 0 Entonces
					Escribir potenciar(n1, aux)
				SiNo
					Escribir "Error: el exponente debe ser un entero positivo mayor que 0."
				FinSi
			De Otro Modo:
				Escribir "Operacion no valida. Intente de nuevo"
		FinSegun
		
		Escribir "Desea efectuar un nuevo calculo(S/N):"
		Leer continuar
	FinMientras
FinAlgoritmo

