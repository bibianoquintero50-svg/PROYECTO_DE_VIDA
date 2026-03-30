Algoritmo EXAMEN_matematicas
	definir opciones,numero1, numero2, contador, correcto, incorrecto Como Entero
	definir resultado,resultado_usuario como real
	Repetir
		mostrar "------------------------------------"
		numero1 <- Aleatorio(1,100)
		numero2 <- Aleatorio(1,100)
		opciones <- Aleatorio(1,4)
		Segun opciones Hacer
			1:
				mostrar "resuelve:", numero1 " + ", numero2
				leer resultado_usuario
				resultado <- numero1 + numero2
				si resultado = resultado_usuario Entonces
					mostrar "CORRECTO"
					correcto <-  correcto + 1
				SiNo
					mostrar "INCORRECTO era ", resultado
					incorrecto <-  incorrecto + 1
				FinSi
			2:
				mostrar "resuelve:", numero1 " - ", numero2
				leer resultado_usuario
				resultado <- numero1 - numero2
				si resultado = resultado_usuario Entonces
					mostrar "CORRECTO"
					correcto <-  correcto + 1
				SiNo
					mostrar "INCORRECTO era ", resultado
					incorrecto <-  incorrecto + 1
				FinSi
			3:
				mostrar "resuelve:", numero1 " * ", numero2
				leer resultado_usuario
				resultado <- numero1 * numero2
				si resultado = resultado_usuario Entonces
					mostrar "CORRECTO"
					correcto <-  correcto + 1
				SiNo
					mostrar "INCORRECTO era ", resultado
					incorrecto <-  incorrecto + 1
				FinSi
			4:
				mostrar "resuelve:", numero1 " / ", numero2
				leer resultado_usuario
				resultado <- numero1 / numero2
				si resultado = resultado_usuario Entonces
					mostrar "CORRECTO"
					correcto <-  correcto + 1
				SiNo
					mostrar "INCORRECTO era ", resultado
					incorrecto <-  incorrecto + 1
				FinSi
			De Otro Modo:
				mostrar "reinicie"
		Fin Segun
		contador <-  contador + 1
	Hasta Que (contador = 5)
	mostrar "------------------------"
	mostrar "tuvistes ",correcto " correctas y ",incorrecto " incorrectas"
FinAlgoritmo
