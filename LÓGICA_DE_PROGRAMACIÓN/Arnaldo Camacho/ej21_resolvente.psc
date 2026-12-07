Funcion  mostrarMensaje(tipomsj, contenido)
	Segun tipomsj
		1:
			Escribir " ******** EXITO *********"
			Escribir contenido
			Escribir "**************************"
			
		2:
			Escribir " >>>>>>>> Atencion <<<<<<<<"
			Escribir contenido
			Escribir ">>>>>>><<<<<<<<"
			
		3: 
			Escribir " ---------- ERROR ----------"
			Escribir contenido
			Escribir  " ------------------------"
			
		De Otro Modo:
			Escribir "ERROR en el uso del proceso mostrarMensaje()"
			Escribir "Parametro " , tipomsj, "no valido"
		
	FinSegun
FinFuncion






Algoritmo ej21_resolvente
	// DECLARACION DE VARIABLES	
	
	Definir a,b,c,x1,x2,subRadical Como Real
	definir mensaje, continuar Como Caracter
	
	//INICIALIZACION DE VARIABLES
	
	continuar<- "S"
	
		mientras Mayusculas(continuar) == "S"  Hacer
			Escribir " Calculo de la resolvente ( ecuacion de 2do.grado)"
			a <- 0
			Mientras a == 0 Hacer
				Escribir"ingrese el valor de a"
				leer a
				si a ==  0 Entonces
					mensaje <-"error el valor de (a) debe ser diferente de 0" 
					mostrarMensaje(3,mensaje)
				FinSi
				
					Escribir " ingrese valor de (b)"
					leer b
					escribir " ingrese valor de (c)"
					leer c
					subRadical <- b * b - 4 * a * c
					
					si subRadical < 0 Entonces
						mensaje <- " ALERTA : la expresion subRadical no puede ser negativa "
						mostrarMensaje(2,mensaje)
					SiNo
						x1 <- ( -b + RC(subRadical)) / 2*a
						x2 <- ( -b - RC(subRadical)) / 2*a
						mensaje <- " x1:" + ConvertirATexto(x1) + "x2:" + ConvertirATexto(x2)
						
						mostrarMensaje(1,mensaje)
					FinSi
			FinMientras
			
			
			
			
			Escribir "Usted desea efectuar un nuevo calculo (S/N)"
			leer continuar
		FinMientras
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
FinAlgoritmo
