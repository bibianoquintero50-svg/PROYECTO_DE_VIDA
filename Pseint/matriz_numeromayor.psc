Funcion numeromayor ( tabla, fila, col )
	definir posf, posc, i, j Como Entero
	definir mayor Como Real
	mayor <- tabla[1,1]
	posf <- 0
	posc <- 0
	
	para i <- 1 hasta fila Hacer
		para j <- 1 hasta col Hacer
			si tabla[i,j] > mayor Entonces
				escribir "trono actualizado"
				mayor <- tabla[i, j]
				posf <- i
				posc <- j
			FinSi
		FinPara
	FinPara
	escribir "tu numero mayor fue: ", mayor " en la fila ", posf " y en la columna ", posc 
Fin Funcion

Funcion  llenarmatriz ( tabla, fila, col )
	definir i, j Como Entero
	para i <- 1 hasta fila Hacer
		para j <- 1 hasta col Hacer
			escribir "digite el numero para la posicion [", i ",", j "]:"
			leer tabla[i, j]
		FinPara
	FinPara
Fin Funcion

Algoritmo matriz_numeromayor
	definir matriz, fila, col Como Entero
	
	escribir "cuantas filas desea:"
	leer fila
	escribir "cuantas columnas desea:"
	leer col
	
	dimensionar matriz[fila, col]
	
	llenarmatriz[matriz, fila, col]
	numeromayor[matriz, fila, col]
FinAlgoritmo
