Funcion mostrarMensaje(tipoMsj, contenido)
	// tipos de mensaje
	// 1: exito
	// 2: alerta
	// 3: error
	Segun tipoMsj
		1: 
			Escribir "******************* exito *******************"
			Escribir contenido
			Escribir "*********************************************"
		2:
			escribir ">>>>>>>>>>>>>>>>>> atencio <<<<<<<<<<<<<<<<<<"
			Escribir contenido 
			escribir ">>>>>>>>>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<<<<<<"
		3:
			
			Escribir "------------------- error -------------------"
			Escribir contenido
			Escribir "---------------------------------------------"
		De Otro Modo:
			Escribir "ERROR en el uso del proceso mostrar Mensaje() "
			Escribir "parametro " , tipoMjs , " no valido."
	FinSegun
FinFuncion
Algoritmo ej21_resolvente
	//Declaracion de variables
	Definir a, b, c, x1, x2, subRadical Como Real
	Definir mensaje Como Caracter
	Definir continuar Como Caracter
	// Inicializacion de variables
	continuar <- "s" 
	Mientras Minusculas(continuar) == "s" Hacer
		Escribir "calculo de la resolvente (Ecuacion de 2do. grado)"
		a <- 0
		mientras a == 0 hacer
			Escribir " ingrese el valor de a:"
			leer a
			si a == 0 Entonces
				mensaje <- " el valor de * a * debe ser diferente de 0"
				// error == 3
				mostrarMensaje(3, mensaje)
			FinSi
		FinMientras
		Escribir " ingrese el valor de b:"
		leer b
		Escribir " ingrese el valor de c:"
		leer c
		subRadical <- b * b - 4 * a * c
		si subRadical < 0 entonces
			mensaje <- "la exprecion sub radical no puede ser negativa"
			// alerta == 2
			mostrarMensaje(2, mensaje)
		sino
			//RC () es raiz cuadrada
			x1 <- (-b + rc(subRadical)) / 2*a
			x2 <- (-b - rc(subRadical)) / 2*a
			// El signo + actua como operador de concatenacion
			mensaje <- "x1:"  + ConvertirATexto(x1) + "x2:" + ConvertirATexto(x2)
			// exito == 1
			mostrarMensaje(1, mensaje)
		FinSi
		Escribir "desea efectuar un nuevo calculo (S/N):?"
		leer continuar
	FinMientras
FinAlgoritmo

