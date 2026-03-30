
Funcion ganar <-validacion_ganar ( tablero, ficha )
	definir ganar como entero
	Si (tablero[1,1]=ficha Y tablero[1,2]=ficha Y tablero[1,3]=ficha) O (tablero[2,1]=ficha Y tablero[2,2]=ficha Y tablero[2,3]=ficha) O (tablero[3,1]=ficha Y tablero[3,2]=ficha Y tablero[3,3]=ficha) Entonces 
		ganar <- 1 
	FinSi
	// Columnas
	Si (tablero[1,1]=ficha Y tablero[2,1]=ficha Y tablero[3,1]=ficha) O (tablero[1,2]=ficha Y tablero[2,2]=ficha Y tablero[3,2]=ficha) O (tablero[1,3]=ficha Y tablero[2,3]=ficha Y tablero[3,3]=ficha) Entonces 
		ganar <- 1 
	FinSi
	// Diagonales
	Si (tablero[1,1]=ficha Y tablero[2,2]=ficha Y tablero[3,3]=ficha) O (tablero[1,3]=ficha Y tablero[2,2]=ficha Y tablero[3,1]=ficha) Entonces 
		ganar <- 1 
	FinSi
Fin Funcion

Funcion  mostrartablero ( tablero, puntos_x, puntos_o, ronda_actual )
	definir f, turnos, ganar como entero
	definir ficha como caracter
	mostrar "========================"
	mostrar "puntaje:"
	mostrar "X = ", puntos_x
	mostrar "O = ", puntos_o
	mostrar "========================"
	turnos <- 0
	ganar <- 0
	ficha <- "X"
	Escribir "=== TRES EN RAYA ==="
	Para f<-1 Hasta 3 Hacer
		Escribir "  ", tablero[f,1], " | ", tablero[f,2], " | ", tablero[f,3]
	FinPara
Fin Funcion

Funcion creartablero ( tablero Por Referencia )
	definir f, c como entero
	Para f<-1 Hasta 3 Hacer
		Para c<-1 Hasta 3 Hacer
			tablero[f,c] <- "-"
		FinPara
	FinPara
Fin Funcion

Algoritmo TresEnRaya
    Definir tablero, ficha Como Caracter
	Definir fila, col, turnos, ganar, rondas_deseadas, ronda_actual, puntos_x, puntos_o Como Entero
	Dimension tablero[3,3]
	
	Escribir "¿Cuántas rondas desean jugar?"
	Leer rondas_deseadas
	puntos_x <- 0; puntos_o <- 0; ronda_actual <- 1
	
	Mientras ronda_actual <= rondas_deseadas Hacer
		creartablero(tablero)
		turnos <- 0; ganar <- 0; ficha <- "X"
		
		Mientras turnos < 9 Y ganar = 0 Hacer
			mostrartablero(tablero, puntos_x, puntos_o, ronda_actual)
			Escribir "Turno de: ", ficha
			Escribir "Fila (1-3): " 
			Leer fila
			Escribir "Columna (1-3): " 
			Leer col
			
			Si fila >= 1 Y fila <= 3 Y col >= 1 Y col <= 3 Entonces
				Si tablero[fila,col] = "-" Entonces
					tablero[fila,col] <- ficha
					turnos <- turnos + 1
					ganar <- validacion_ganar(tablero, ficha)
					
					Si ganar = 0 Entonces // Si no ganó nadie, cambiar ficha
						Si ficha = "X" Entonces 
							ficha <- "O" 
						Sino 
							ficha <- "X" 
						FinSi
						FinSi
					Sino
						Escribir "Casilla ocupada. Enter."; 
						Esperar Tecla
					FinSi
				Sino
					Escribir "Fuera de rango. Enter."; 
					Esperar Tecla
				FinSi
			FinMientras
			
			mostrartablero(tablero, puntos_x, puntos_o, ronda_actual)
			Si ganar = 1 Entonces
				Escribir "¡Ganó ", ficha, "!"
				Si ficha = "X" Entonces
					puntos_x <- puntos_x + 1 
				Sino 
					puntos_o <- puntos_o + 1 
				FinSi
				Sino
					Escribir "¡Empate!"
				FinSi
				
				ronda_actual <- ronda_actual + 1
				Escribir "Presiona Enter para continuar..."; 
				Esperar Tecla
			FinMientras
			
			Escribir "FIN DEL JUEGO. Marcador final X:", puntos_x, " O:", puntos_o
FinAlgoritmo