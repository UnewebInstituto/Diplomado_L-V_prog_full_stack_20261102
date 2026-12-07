Funcion mostrarMensaje(tipoMsj, contenido)
	// Tipos de mensaje
	// 1: Éxito
	// 2: Alerta
	// 3: Error
	Segun tipoMsj
		1: 
			Escribir "***************** Éxito *********************"
			Escribir contenido
			Escribir "*********************************************"
		2:
			Escribir ">>>>>>>>>>>>>>>> Atención <<<<<<<<<<<<<<<<<<<"
			Escribir contenido
			Escribir ">>>>>>>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<<<<<<<<"
		3:
			Escribir "------------------ Error --------------------"
			Escribir contenido
			Escribir "---------------------------------------------"
		De Otro Modo:
			Escribir "Error en el uso del proceso mostrarMensaje() "
			Escribir "parámetro: ", tipoMsj , " no válido."
	FinSegun
FinFuncion

Algoritmo ej21_resolvente
	// Declaración de variables
	Definir a,b,c,x1,x2,subRadical Como Real
	Definir mensaje, continuar Como Caracter
	// Inicialización de variables
	continuar <- "S"
	Mientras Minusculas(continuar) == "s" Hacer
		Escribir "Cálculo de la resolvente (Ecuación de 2do. Grado)"
		a <- 0
		Mientras a == 0 Hacer
			Escribir "Ingrese el valor de a:"
			Leer a
			si a == 0 Entonces
				mensaje <- "El valor de * a * debe ser diferente de 0"
				// Error == 3
				mostrarMensaje(3, mensaje)
			FinSi
		FinMientras
		Escribir "Ingrese el valor de b:"
		Leer b
		Escribir "Ingrese el valor de c:"
		Leer c
		subRadical <- b * b - 4 * a * c
		si subRadical < 0 Entonces
			mensaje <- "La expresión sub radical no puede ser negativa"
			// Alerta == 2
			mostrarMensaje(2, mensaje)
		SiNo
			// RC() es Raíz Cuadrada
			x1 <- (-b + RC(subRadical)) / 2*a
			x2 <- (-b - RC(subRadical)) / 2*a
			// El signo + actua como operador de concatenación
			mensaje <- "x1:" + ConvertirATexto(x1) + ",x2:" + ConvertirATexto(x2)
			// Éxito == 1
			mostrarMensaje(1, mensaje)
		FinSi
		Escribir "¿Usted desea efectuar un nuevo cálculo (S/N):?"
		leer continuar
	FinMientras
	
FinAlgoritmo
