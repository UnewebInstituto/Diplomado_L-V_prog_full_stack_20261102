Funcion suma<- sumar(arg1,arg2)
	Definir suma Como Real
	suma <- arg1 + arg2
FinFuncion
Funcion resta<- restar(arg1,arg2)
	Definir resta Como Real
	resta <- arg1 - arg2
FinFuncion
Funcion multiplica<- multiplicar(arg1,arg2)
	Definir multiplica Como Real
	multiplica <- arg1 * arg2
FinFuncion
Funcion divide<- dividir(arg1,arg2)
	Definir divide Como Real
	si arg2 == 0 Entonces
		Escribir "Error: Division por cero"
	sino
		divide <- arg1 / arg2
	FinSi
FinFuncion

	
Algoritmo Ej19_Funciones
	// Declaracion de variables
	Definir n1, n2 Como real
	Definir operacion Como Entero
	Definir continuar Como Caracter
	// Inicializacion de variables
	continuar <- "S"
	// Proceso principal
	Mientras continuar == "S" o continuar == "s" Hacer
		Escribir "bienvenido a la calculadora"
		Escribir "ingrese el primer valor"
		leer n1
		Escribir "ingrese el secundo valor"
		leer n2
		Escribir "ingrese la operacion"
		Escribir "1 - sumar"
		Escribir "2 - restar"
		Escribir "3 - multiplicar"
		Escribir "4 - dividir"
		leer operacion 
		segun operacion 
			1: escribir sumar(n1,n2)
			2: escribir restar(n1 ,n2)
			3: escribir multiplicar(n1,n2)
			4: escribir dividir(n1,n2)
		De Otro Modo: escribir "Operacion no valida. Intente de nuevo"
		FinSegun
		Escribir "Desea efectuar un nuevo calculo(S/N):"
	FinMientras
FinAlgoritmo
