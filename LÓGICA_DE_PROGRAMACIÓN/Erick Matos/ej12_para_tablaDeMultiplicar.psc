Algoritmo ej12_para_tablaDeMultiplicar
	//Defino variables
	Definir i, j, n Como Entero
	
	n <- 9
	
	// Ciclo
	Para i <- 1 Hasta n Con Paso 1 Hacer
		Escribir ""
		Escribir "Tabla de multiplicar del: ", i
		
		// Ciclo multiplicación
		Para j <- 1 Hasta n Con Paso 1 Hacer
			Escribir i, " x ", j, " = ", i * j
		FinPara
	FinPara
	
	Escribir ""
	Escribir "Fin del programa."
FinAlgoritmo