Funcion llenarburbuja ( lista, tamano )
	definir i Como Entero
	para i <- 1 hasta tamano hacer
		escribir "digite el numero de la posicion ", i
		leer lista[i]
	FinPara
Fin Funcion

SubProceso MostrarVector(lista, tamano)
    Definir i Como Entero
    Escribir "--- LISTA ORDENADA ---"
    Para i <- 1 Hasta tamano Hacer
        Escribir "Posición ", i, ": ", lista[i]
    FinPara
    Escribir "----------------------"
FinSubProceso
SubProceso OrdenarBurbuja(lista, tamano)
    Definir i, j Como Entero
    Definir aux Como Real
    
    // El primer ciclo controla cuántas "pasadas" damos
    Para i <- 1 Hasta tamano - 1 Hacer
        // El segundo ciclo compara parejas vecinas
        Para j <- 1 Hasta tamano - i Hacer
            // SI el de la izquierda es mayor al de la derecha... ¡Cambio!
            Si lista[j] > lista[j+1] Entonces
                aux <- lista[j]
                lista[j] <- lista[j+1]
                lista[j+1] <- aux
            FinSi
        FinPara
    FinPara
    
    Escribir "¡Notas ordenadas con éxito!"
FinSubProceso

Algoritmo burbuja
	definir tamano, orden Como Entero
	tamaño = 5
	dimensionar orden[tamano]
	llenarburbuja(orden,tamaño)
	ordenarburbuja(orden, tamano)
	mostrarvector(orden,tamano)
	
FinAlgoritmo
