Algoritmo contador
	definir i como entero
	Para i <- 1 Hasta 100 Con Paso 1 Hacer
		si i mod 3 == 0 y i mod 5 == 0 Entonces
			mostrar "FIZZBUZZ"
		SiNo
			si i mod 3 == 0 Entonces
				mostrar "FIZZ"
			SiNo
				si i mod 5 == 0 Entonces
					mostrar "BUZZ"
				SiNo
					mostrar i
				FinSi
			FinSi
		FinSi
	Fin Para
FinAlgoritmo
