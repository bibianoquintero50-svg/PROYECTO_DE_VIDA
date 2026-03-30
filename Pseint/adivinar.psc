Algoritmo adivinar
	definir numero, numero_secreto, intentos como entero
	
	numero_secreto <- Aleatorio(1,10)
	numero <- 0
	intentos <- 3
	
	Repetir
		Mientras numero <> numero_secreto Hacer
			mostrar "---------------------"
			escribir "digite el numero"
			leer numero
			
			si numero = numero_secreto
				mostrar "acertastes"
			SiNo
				mostrar "te quedan ", intentos - 1
				Escribir  "incorrecto vuelve a intentarlo"
			FinSi
			intentos <- intentos - 1
		Fin Mientras
	Hasta Que (intentos = 0)
	
FinAlgoritmo
