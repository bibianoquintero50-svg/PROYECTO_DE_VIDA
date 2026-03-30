Algoritmo mayor
	definir cantidad, i, mayor, numero Como Entero
	
	escribir "digite la cantidad de notas"
	leer cantidad
	
	mayor <- 0
	
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		escribir "digite el numero:"
		leer numero
		
		si numero > mayor Entonces
			mayor <- numero
		FinSi
	Fin Para
	
	mostrar "el mayor de los numeros es ", mayor
FinAlgoritmo
