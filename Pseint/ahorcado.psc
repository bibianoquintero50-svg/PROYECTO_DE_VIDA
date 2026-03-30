Algoritmo ahorcado
	definir x, n, a, error Como Entero
	definir palabra_secreta, vector1, vector2, letra Como Caracter
	mostrar "ingrese la palabra secreta:"
	leer palabra_secreta
	Limpiar Pantalla
	n =longitud(palabra_secreta)
	Limpiar Pantalla
	dimensionar vector1[n], vector2[n]
	para x <- 1 hasta n con paso 1 Hacer
		vector1(x) <- Subcadena(palabra_secreta,x,x)
		vector2(x) <- "_"
	FinPara
	a = 0
	mientras a < 5 Hacer
		para x <- 1 hasta n con paso 1 Hacer
			escribir vector2(x) sin saltar
		FinPara
		escribir ""
		escribir "ingresa una letra:"
		leer letra
		error = 1
		para x <- 1 hasta n con paso 1 Hacer
			si letra == vector1(x) Entonces
				si vector2(x) == "_" Entonces
					vector2(x) = letra
					c = c + 1
					error = 0
				FinSi
			FinSi
		FinPara
		si c == n Entonces
			escribir "adivinastes la palabra era ",(palabra_secreta)
			a = 6
		SiNo
			si error = 1 Entonces
				a = a + 1
			FinSi
			si a == 1 entonces
				mostrar "."
				mostrar "."
				mostrar "."
				mostrar "."
				mostrar "te quedan cuatro intentos"
			finsi
			si a == 2 entonces
				mostrar ".", "|||||"
				mostrar "."
				mostrar "."
				mostrar "."
				mostrar "te quedan tres intentos"
			finsi
			si a == 3 entonces
				mostrar ".", "|||||"
				mostrar ".", "  O  "
				mostrar "."
				mostrar "."
				mostrar "te quedan dos intentos"
			finsi
			si a == 4 entonces
				mostrar ".", "|||||"
				mostrar ".", "  O  "
				mostrar ".", "  ^  "
				mostrar "."
				mostrar "te queda un intento"
			finsi
			si a == 5 entonces
				mostrar ".", "|||||"
				mostrar ".", "  O  "
				mostrar ".", "  ^  "
				mostrar ".", "  ^  "
				mostrar "estas ahorcado"
			FinSi
		FinSi
	FinMientras
FinAlgoritmo
