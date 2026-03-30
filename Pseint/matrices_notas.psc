Funcion aprobarreprobar ( tabla, fila, columna, listanombre )
    Definir i, j Como Entero
    Definir suma, prom, mayores como real
	definir nombremayor como caracter
    mayores <- -1
    Para i <- 1 Hasta fila Hacer
        suma <- 0 // ¡IMPORTANTE! Reiniciar la suma para cada estudiante
        Para j <- 1 Hasta columna Hacer
            suma <- suma + tabla[i, j] // <--- Corregido: i y j
        FinPara
        
        prom <- suma / columna // Promedio = suma de notas / cantidad de notas
        si prom > mayores Entonces
			mayores <- prom
			nombremayor <- listanombre[i]
		FinSi
		
        Si prom >= 6 Entonces
            Escribir "El estudiante ", listanombre[i], " aprobo con: ", prom
        Sino
            Escribir "El estudiante ", listanombre[i], " reprobo con: ", prom
        FinSi
    FinPara
	escribir "el mayor promedio fue de ", nombremayor " con ", mayores
FinFuncion

Funcion llenarnota ( tabla, fila, columna, listanombre ) // Añadí listanombre para el Escribir
    Definir j, i Como Entero
    Para i <- 1 Hasta fila Hacer
        Para j <- 1 Hasta columna Hacer
            Escribir "Digite la nota ", j, " de ", listanombre[i], ":"
            Leer tabla[i,j]
        FinPara
    FinPara
FinFuncion

Funcion nombreestudiante ( listanombre, cantidad )
    Definir i Como Entero
    Para i <- 1 Hasta cantidad Hacer
        Escribir "Nombre del estudiante ", i, ":"
        Leer listanombre[i]
	finpara
FinFuncion

Algoritmo matrices_notas
    Definir cantEstudiantes, cantNotas Como Entero
    
    Escribir "Cuantos estudiantes son:"
    Leer cantEstudiantes
    Escribir "Cuantas notas son:"
    Leer cantNotas
    
    // Definimos los tipos de datos correctos
    Definir matrizNotas Como Real
    Definir listaNombres Como Cadena // Los nombres son texto
    
    Dimension matrizNotas[cantEstudiantes, cantNotas]
    Dimension listaNombres[cantEstudiantes]
    
    // Pasamos las variables reales a las funciones
    nombreestudiante(listaNombres, cantEstudiantes)
    llenarnota(matrizNotas, cantEstudiantes, cantNotas, listaNombres)
    aprobarreprobar(matrizNotas, cantEstudiantes, cantNotas, listaNombres)
FinAlgoritmo