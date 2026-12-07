Funcion potencia <- FuncionPotencia(base,expo)
Si base = 0 Y expo <= 0 Entonces
	Escribir "Error: 0 elevado a exponente negativo no esta definido."
	//resultado <- 0
SiNo
	Si base <= 0 Y expo <> trunc(expo) Entonces
		Escribir "Error: base negativa con exponente decimal en los reales."
		//resultado <- 0
	SiNo
		//resultado <- a * (x ^ n)
		definir i Como Entero
		definir potencia Como Entero
		potencia <- 1
		i <- 0
		Mientras i < expo Hacer
			potencia <- potencia * base
			i <- i + 1
		FinMientras

	FinSi
FinSi
FinFuncion


algoritmo tarea_de_calculadora_revisado
Definir resultado Como Real


//Proceso EjemploPotencia
//Definir a, x, n, y Como Real
	Definir x, n, yResultado Como Real
	
	//Escribir "Ingrese coeficiente a: "
	//Leer a
	Escribir "Ingrese base x: "
	Leer x
	Escribir "Ingrese exponente n: "
	Leer n
	
	//y <- FuncionPotencia(a, x, n)
	//yResultado <- FuncionPotencia(a, x, n)
	yResultado <- FuncionPotencia(x,n)
	// Escribir "f(", x, ") = ", a, " * (", x, ")^", n, " = ", y
	Escribir "La potencia de ", x , " elevado a ", n , " es igual a : ", yResultado
FinAlgoritmo