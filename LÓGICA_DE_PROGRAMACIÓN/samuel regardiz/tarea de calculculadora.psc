algoritmo sin_titulo
Definir resultado Como Real

Si x = 0 Y n <= 0 Entonces
	Escribir "Error: 0 elevado a exponente negativo no esta definido."
	resultado <- 0
SiNo
	Si x <= 0 Y n <> trunc(n) Entonces
		Escribir "Error: base negativa con exponente decimal en los reales."
		resultado <- 0
	SiNo
		resultado <- a * (x ^ n)
	FinSi
FinSi
FinFuncion

Proceso EjemploPotencia
	Definir a, x, n, y Como Real
	
	Escribir "Ingrese coeficiente a: "
	Leer a
	Escribir "Ingrese base x: "
	Leer x
	Escribir "Ingrese exponente n: "
	Leer n
	
	y <- FuncionPotencia(a, x, n)
	Escribir "f(", x, ") = ", a, " * (", x, ")^", n, " = ", y
FinProceso
FinAlgoritmo