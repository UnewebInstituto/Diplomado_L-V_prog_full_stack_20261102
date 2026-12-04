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
	si arg2 == 0 Entonces
		Escribir 'Error: Division por cero'
	SiNo
		divide <- arg1 / arg2
	FinSi
FinFuncion

Algoritmo ej19_funciones
	// Declaracion de variables
	Definir n1, n2 Como real
	Definir operacion Como Entero
	Definir continuar Como Caracter
	// Inicializacion de variables
	continuar<-'S'
	//Proceso principal
	Mientras continuar == 'S' o continuar == 's' Hacer
		Escribir 'Bienvenido a la calculadora'
		Escribir 'Ingrese el 1er valor:'
		Leer n1
		Escribir 'Ingrese el 2do valor:'
		Leer n2
		Escribir 'Ingrese la operacion a efectuar'
		Escribir '1 - Sumar'
		Escribir '2 - Resta'
		Escribir '3 - Multiplicar'
		Escribir '4 - Dividir'
		Leer operacion
		Segun operacion
			1:Escribir sumar(n1,n2)
			2:Escribir restar(n1,n2)
			3:Escribir multiplicar(n1,n2)
			4:Escribir dividir(n1,n2)
			De Otro Modo:
				Escribir 'Opcion no valida. Intente de nuevo'
		FinSegun
		Escribir 'Desea efectuar un nuevo calculo (S/N):'
		Leer continuar
		
	FinMientras
	
FinAlgoritmo
