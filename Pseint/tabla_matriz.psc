SubProceso prom <- calcularpromedio ( tabla, fila, col )
	definir i, j como entero;
	definir prom Como Real;
	suma <- 0;
	para i <- 1 hasta fila Hacer
		para j <- 1 hasta col Hacer
			suma <- suma + tabla[i,j];
		FinPara
	FinPara
	prom <- suma / (fila * col);
FinSubProceso

SubProceso  llenarmatriz ( tabla,fila, col)
	definir i, j Como Entero;
	para i <- 1 hasta fila Hacer
		para j <- 1 hasta col Hacer
			escribir "digite el valor para la posicion[", i ",", j "]:";
			leer tabla[i,j];
		FinPara
	FinPara
FinSubProceso

Proceso tabla_matriz
	definir mi_tabla Como real;
	definir fila, col Como Entero;
	
	escribir "cuantas filas desea:";
	leer fila;
	escribir "cuantas columnas desea:";
	leer col;
	
	dimensionar mi_tabla[fila, col];
	
	llenarmatriz(mi_tabla, fila, col);
	resultado <- calcularpromedio(mi_tabla, fila, col);
	
	mostrar "tu promedio fue de: ", resultado;
FinProceso
