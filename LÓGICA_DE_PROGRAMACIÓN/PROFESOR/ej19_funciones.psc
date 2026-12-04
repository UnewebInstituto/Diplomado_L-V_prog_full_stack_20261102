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
		Escribir "Error: División por cero"
	Sino
		divide <- arg1 / arg2
	FinSi
FinFuncion

Algoritmo ej19_funciones
	// Declaración de variables
	Definir n1, n2 Como Real
	Definir operacion Como Entero
	Definir continuar Como Caracter
	// Inicialización de variables
	continuar <- "S"
	// Proceso principal
	Mientras continuar == "S" O continuar == "s" Hacer
		Escribir "Bienvenido a la Calculadora"
		Escribir "Ingrese el 1er. Valor:"
		Leer n1
		Escribir "Ingrese el 2do. Valor:"
		Leer n2
		Escribir "Ingrese la operación a efectuar"
		Escribir "1 - Sumar"
		Escribir "2 - Restar"
		Escribir "3 - Multiplicar"
		Escribir "4 - Dividir"
		Leer operacion
		Segun operacion
			1:Escribir sumar(n1,n2)
			2:Escribir restar(n1,n2)
			3:Escribir multiplicar(n1,n2)
			4:Escribir dividir(n1,n2)
			De Otro Modo:Escribir "Opción no válida. Intente de nuevo."
		FinSegun
		Escribir  "¿Desea efectuar un nuevo cálculo (S/N):?"
		Leer continuar
	FinMientras
	
FinAlgoritmo
