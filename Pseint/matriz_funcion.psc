// Esta función llena la matriz que le enviemos
Funcion LlenarMatriz(mat, filas, cols)
	Definir i, j Como Entero
	Para i <- 1 Hasta filas Hacer
		Para j <- 1 Hasta cols Hacer
			Escribir "Digite para la posicion [", i, ",", j, "]: " Sin Saltar
			Leer mat[i, j]
		FinPara
	FinPara
FinFuncion

// Esta función solo se encarga de mostrarla
Funcion MostrarMatriz(mat, filas, cols)
	Definir i, j Como Entero
	Escribir "--- CONTENIDO DE LA MATRIZ ---"
	Para i <- 1 Hasta filas Hacer
		Para j <- 1 Hasta cols Hacer
			Escribir mat[i, j], "  " Sin Saltar
		FinPara
		Escribir "" // Salto de línea al terminar la fila
	FinPara
FinFuncion

Algoritmo matriz_funcion
	Definir mi_tabla Como Entero
	// 1. Dimensionamos en el principal
	Dimensionar mi_tabla[3, 3]
	
	// 2. Llamamos a las funciones pasando la matriz
	LlenarMatriz(mi_tabla, 3, 3)
	Limpiar Pantalla
	MostrarMatriz(mi_tabla, 3, 3)
	
FinAlgoritmo