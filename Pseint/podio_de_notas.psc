Funcion   encontrar ( tabla,fila,columa,listanombre,listaProm )
	definir i Como Entero
	definir buscado Como Caracter
	definir encontrado Como Logico
	encontrado <- falso
	escribir "escriba el nombre del estudiante:"
	leer buscado
	para i <- 1 hasta fila hacer 
		si listanombre[i] == buscado Entonces
			mostrar "encontrado!"
			escribir "=============================="
			mostrar "el estudiante ", listanombre[i]
			escribir "=============================="
			mostrar "tiene el puesto numero ",i
			escribir "=============================="
			mostrar "con un promedio de ", listaProm[i]
			encontrado <- Verdadero
		FinSi
	FinPara
	si encontrado == falso Entonces
		mostrar "el nombre del estudiante no esta en la base de datos"
	FinSi
Fin Funcion

Funcion  mostrarpodio ( tabla, fila, columna, listanombre, listaProm )
	definir i Como Entero
	Escribir "--- EL PODIO ---"
	para i <- 1 hasta fila Hacer
			escribir "=============================="
			Escribir i,"er Lugar: ", listanombre[i], " con ", listaProm[i]
	FinPara
Fin Funcion

// 1. Calculamos los promedios y los guardamos en el vector 'listaProm'
Funcion CalcularPromedios ( tabla, fila, columna, listanombre, listaProm )
    Definir i, j Como Entero
    Definir suma Como Real
    Para i <- 1 Hasta fila Hacer
        suma <- 0
        Para j <- 1 Hasta columna Hacer
            suma <- suma + tabla[i,j]
        FinPara
        listaProm[i] <- suma / columna // Guardamos el resultado en el vector
		escribir "============================================"
        Escribir "El estudiante ", listanombre[i], " tiene promedio: ", listaProm[i]
    FinPara 
Fin Funcion

// 2. Ordenamos AMBOS vectores al mismo tiempo
Funcion OrdenarBurbuja ( listaProm, listanombre, fila )
    Definir i, j Como Entero
    Definir auxNot Como Real
    Definir auxNom Como Caracter
    Para i <- 1 Hasta fila - 1 Hacer
        Para j <- 1 Hasta fila - i Hacer
            Si listaProm[j] < listaProm[j+1] Entonces // Menor que (<) para de Mayor a Menor
                // Intercambio de notas
                auxNot <- listaProm[j]
                listaProm[j] <- listaProm[j+1]
                listaProm[j+1] <- auxNot
                // Intercambio de nombres (Sincronizados)
                auxNom <- listanombre[j]
                listanombre[j] <- listanombre[j+1]
                listanombre[j+1] <- auxNom
            FinSi
        FinPara
    FinPara
Fin Funcion
Funcion llenarnota ( tabla, fila, columna, listanombre ) // Añadí listanombre para el Escribir
    Definir j, i Como Entero
    Para i <- 1 Hasta fila Hacer
        Para j <- 1 Hasta columna Hacer
			escribir "=============================="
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
Algoritmo podio_de_notas
	definir opcion como entero
	definir cantAlum, cantNot, i Como Entero
	
	Escribir "Cantidad de alumnos:"
	Leer cantAlum
	Escribir "Cantidad de notas por alumno:"
	Leer cantNot
	
	// Dimensionamos todo
	Definir notas Como Real
	Dimension notas[cantAlum, cantNot]
	
	Definir nombres Como Caracter
	Dimension nombres[cantAlum]
	
	Definir promedios Como Real // <--- Aquí nace el vector de promedios
	Dimension promedios[cantAlum]
	
    repetir
		escribir "=============================="
		escribir "          BIENVENIDO          "
		escribir "=============================="
		Escribir "1. Poner datos"
		Escribir "2. mostrar podio"
		Escribir "3. encontrar estudiante"
		escribir "4. salir"
		escribir ""
		leer opcion
		
		segun opcion hacer
			1:
				// Llamadas
				nombreestudiante(nombres, cantAlum)
				llenarnota(notas, cantAlum, cantNot, nombres)
				
				// Pasamos 'promedios' para que la función lo llene
				CalcularPromedios(notas, cantAlum, cantNot, nombres, promedios)
				
				// Ahora 'promedios' ya tiene datos, los ordenamos
				OrdenarBurbuja(promedios, nombres, cantAlum)
			2:
				mostrarpodio(notas, cantAlum, cantNot, nombres, promedios)
			3:
				encontrar(notas, cantAlum, cantNot, nombres, promedios)
		FinSegun
	Hasta Que opcion == 4
FinAlgoritmo