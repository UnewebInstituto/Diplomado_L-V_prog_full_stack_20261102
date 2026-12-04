Funcion suma <- sumar (arg1, arg2)
	Definir suma Como Real
	suma <- arg1 + arg2
FinFuncion

Funcion resta <- restar (arg1, arg2)
	Definir resta Como Real
	resta <- arg1 - arg2
FinFuncion

Funcion multiplica <- multiplicar (arg1, arg2)
	Definir multiplica Como Real
	multiplica <- arg1 * arg2
FinFuncion

Funcion divide <- dividir (arg1, arg2)
	Definir divide Como Real
	si arg2 == 0 Entonces
		Escribir "ERROR!: División por cero."
	SiNo
		divide <- arg1 / arg2
	FinSi
FinFuncion

Algoritmo ej19_funciones
	//Declaracion de variables
	Definir n1, n2 Como Real
	Definir continuar Como Caracter
	Definir operacion Como Entero
	//Inicialización de variables
	continuar <- "S"
	//Proceso PRINCIPAL
	Mientras continuar == "S" O continuar == "s" Hacer
		Escribir "Bienvenido a la Calculadora"
		Escribir "Ingrese el 1er. valor: "
		Leer n1
		Escribir "Ingrese el 2do. valor: "
		Leer n2
		Escribir "Qué operación desea efectuar?: "
		Escribir "1 - Sumar."
		Escribir "2 - Restar."
		Escribir "3 - Multiplicar."
		Escribir "4 - Dividir."
		Leer operacion
		Segun operacion
			1:Escribir "Resultado de la suma es: ",sumar(n1,n2)
			2:Escribir "Resultado de la resta es: ",restar(n1,n2)
			3:Escribir "Resultado de la multiplicacion es: ",multiplicar(n1,n2)
			4:Escribir "Resultado de la división es: ",dividir(n1,n2)
			De Otro Modo:
				Escribir "Opción no válida. Intente de nuevo."
		FinSegun
		Escribir "Desea efectuar un nuevo calculo (S/N)?: "
		Leer continuar
		
	FinMientras
FinAlgoritmo
