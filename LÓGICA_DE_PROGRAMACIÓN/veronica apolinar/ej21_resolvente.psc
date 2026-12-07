Funcion mostrarMensaje(tipoMsj, contenido)
	// Tipos de mensaje
	// 1: Exito
	// 2: Alerta
	// 3: Error
	Segun tipoMsj
		1: 
			Escribir '************** Exito **************'
			Escribir contenido
			Escribir '***********************************'
		2:
			Escribir '>>>>>>>>>>>>>> Alerta <<<<<<<<<<<<<<'
			Escribir contenido
			Escribir '>>>>>>>>>>>>>>>>>><<<<<<<<<<<<<<<<<<'
		3:
			Escribir '-------------- Error ---------------'
			Escribir contenido
			Escribir '------------------------------------'
		De Otro Modo:
			Escribir 'Error en el uso del proceso mostrarMensaje()'
			Escribir 'Parametro: ' tipoMsj, 'no valido.'
		
	FinSegun
FinFuncion
Algoritmo ej21_resolvente
	// Declaracion de variables
	Definir a, b, c, x1, x2, subRadical Como Real
	Definir mensaje, continuar Como Caracter
	// Inicializacion de variables
	continuar<-'S'
	Mientras Mayusculas(continuar) == 'S'  Hacer
		Escribir 'Calculo de la resolvente (Ecuacion de 2do grado)'
		a<-0
		Mientras a == 0 hacer
			Escribir 'Ingrese el valor de a:'
			Leer a
			si a == 0 Entonces
				mensaje <- ' El valor de a debe ser diferente de cero' 
				// Error == 3
				mostrarMensaje(3, mensaje)
			FinSi
		FinMientras
		Escribir 'Ingrese el valor de b:'
		Leer b
		Escribir 'Ingrese el valor de c:'
		Leer c
		subRadical <- b * b - 4 * a * c
		si subRadical < 0 Entonces
			mensaje <- 'La expresion sub radical no puede ser negativa'
			// Alerta == 2
			mostrarMensaje(2, mensaje)
		SiNo
			// RC() es raiz cuadrada
			x1<- (-b + RC(subRadical))/ 2*a 
			x2<- (-b - RC(subRadical))/ 2*a 
			// El signo de + actua como aperador de concatenacion
			mensaje <- 'x1: ' + ConvertirATexto(x1) + ', x2: ' + ConvertirATexto(x2)
			// Exito == 1
			mostrarMensaje(1, mensaje)
		FinSi
		
		Escribir 'Usted desea efectuar un nuevo calculo? (S/N):'
		leer continuar
	FinMientras
FinAlgoritmo
