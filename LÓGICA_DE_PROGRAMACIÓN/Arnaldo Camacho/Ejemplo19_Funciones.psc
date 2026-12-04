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
	si ar == 0 Entonces
		escribir " error: division por cero"
	SiNo
		divide<-arg1 / arg2
	FinSi
FinFuncion



Algoritmo Ejemplo10_Funciones
	//declaracion de variables
	Definir n1,n2 Como real
	Definir operacion Como Entero
	Definir continuar Como Caracter
	//inicializacion de variables 
	continuar<-"S"
	//Proceso principal
	Mientras continuar == "S" o continuar == "s" Hacer
		Escribir "Bienvenido a la Calculadora"
		Escribir " ingrese el primer valor"
		Leer n1
		Escribir " ingrese el segundo valor"
		Leer n2
		Escribir "ingrese la operacion a efectuar"
		Escribir "1- sumar"
		Escribir "2- restar"
		Escribir "3- multiplicar"
		Escribir "4- dividir"
		Leer operacion
		Segun operacion 
			1: 	Escribir sumar(n1,n2)
			2: 	Escribir restar(n1,n2)
			3: 	Escribir multiplicar(n1,n2)
			4: 	Escribir dividir(n1,n2)
				 De otro modo:Escribir " Opcion no valida. Intente de nuevo"
			
		FinSegun
		
		
		Escribir "¿Desea efectuar un nuevo calculo? (S/N)"
		Leer continuar
	FinMientras
FinAlgoritmo
