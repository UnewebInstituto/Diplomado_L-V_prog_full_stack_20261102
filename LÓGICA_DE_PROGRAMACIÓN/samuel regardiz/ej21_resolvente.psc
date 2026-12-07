Funcion mostrarMensaje(tipoMsj, contenido)
	//tipo de mensaje
	// 1:exito
	//2:alerta
	//3:error
	Segun tipoMsj
		1:
			Escribir "************** EXITO *****************"
			Escribir contenido
			Escribir "**************************************"
		2:
			Escribir ">>>>>>>>>>>>>>>> ATENCION <<<<<<<<<<<"
			Escribir contenido
			Escribir ">>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<<<<"
		3:
			Escribir "------------ error -----------------"
			Escribir contenido
			Escribir "------------------------------------"
		De Otro Modo:
			Escribir "error en el uso del proceso mostrarmsj"
			Escribir "parametro: ", tipoMsj , " no valido."
	FinSegun
FinFuncion

Algoritmo ej21_resolvente
	//declaracion de variavles
	Definir a,b,c,x1,x2, subradical Como Real
	Definir mensaje,continuar Como Caracter
	//inicializacion de variables
	continuar <- "S"
	Mientras  Mayusculas(continuar) == "S" Hacer
		Escribir "calculo de la resolvente"
		a <- 0
		Mientras a == 0 Hacer
			Escribir "ingrese el valor de a:"
			Leer a
			si a == 0 Entonces
				mensaje <- "error: el valor de a debe ser diferente de 0"
				mostrarMensaje(3, mensaje)
			FinSi
		FinMientras
	Escribir "ingrese el valor de b"
	Leer b
	Escribir "ingrese el valor de c"
	Leer c
	subRadical <- b * b - 4 * a * c
		si subradical < 0 Entonces
			mensaje <- "error: la expresion sub radical no puede ser negativa"
			mostrarMensaje(2, mensaje)
		SiNo
			x1 <- (-b + RC(subRadical))/2*a
			x2 <- (-b - RC(subRadical))/2*a
			mensaje <- "x1:" + ConvertirATexto(x1) + "x2:" + ConvertirATexto(x2)
			mostrarMensaje(1, mensaje)
		FinSi
		Escribir "¿usted desea efectuar un nuevo calculo (S/N):?"
		Leer  continuar
	FinMientras
FinAlgoritmo
