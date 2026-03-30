// Función para capturar los datos de los alumnos
Funcion CargarDatos(noms Por Referencia, nts Por Referencia, cantAlu, cantNot)
	Definir i, j Como Entero
	Para i <- 1 Hasta cantAlu Hacer
		Escribir "Nombre del alumno #", i, ":" Sin Saltar
		Leer noms[i]
		
		Para j <- 1 Hasta cantNot Hacer
			Escribir "  -> Ingrese Nota ", j, " de ", noms[i], ":" Sin Saltar
			Leer nts[i, j]
		FinPara
		Escribir "---------------------------------"
	FinPara
FinFuncion

// Función para procesar los promedios
Funcion ProcesarPromedios(nts Por Referencia, proms Por Referencia, cantAlu, cantNot)
	Definir i, j Como Entero
	Definir suma Como Real
	Para i <- 1 Hasta cantAlu Hacer
		suma <- 0
		Para j <- 1 Hasta cantNot Hacer
			suma <- suma + nts[i, j]
		FinPara
		proms[i] <- suma / cantNot // Guardamos el promedio en el vector
	FinPara
FinFuncion

// Función para mostrar el reporte final tipo tabla
Funcion MostrarReporte(noms Por Referencia, nts Por Referencia, proms Por Referencia, cantAlu, cantNot)
	Definir i, j Como Entero
	Limpiar Pantalla
	Escribir "=== REPORTE ACADÉMICO FINAL ==="
	Escribir "ALUMNO        | NOTAS         | PROMEDIO"
	Escribir "----------------------------------------"
	Para i <- 1 Hasta cantAlu Hacer
		Escribir noms[i], "    " Sin Saltar
		Para j <- 1 Hasta cantNot Hacer
			Escribir nts[i, j], "  " Sin Saltar
		FinPara
		Escribir " |  ", proms[i]
	FinPara
	Escribir "----------------------------------------"
FinFuncion

Algoritmo GestorNotasPro
	// Definimos las dimensiones del sistema
	Definir cantAlu, cantNot Como Entero
	cantAlu <- 3 // 3 Alumnos
	cantNot <- 3 // 3 Notas por cada uno
	
	// Declaramos nuestras estructuras de datos
	Dimensionar nombres[cantAlu]    // Vector de Cadenas
	Dimensionar notas[cantAlu, cantNot] // Matriz de Reales
	Dimensionar promedios[cantAlu]  // Vector de Reales para resultados
	
	// Ejecución del programa
	Escribir "BIENVENIDO AL SISTEMA ESCOLAR 2026"
	Escribir "=================================="
	
	CargarDatos(nombres, notas, cantAlu, cantNot)
	ProcesarPromedios(notas, promedios, cantAlu, cantNot)
	MostrarReporte(nombres, notas, promedios, cantAlu, cantNot)
	
	Escribir "Proceso finalizado con éxito."
FinAlgoritmo