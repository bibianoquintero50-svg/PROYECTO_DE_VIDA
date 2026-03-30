Algoritmo cine_gestor_pro
	definir datos, i, suma, par, impar, mayor, menor como entero
	
	dimensionar datos[5]
	
	para i <- 1 hasta 5 Hacer
		escribir "por favor digite el numero para la posicion ", i ":"
		leer datos[i]
	FinPara
	mayor <- datos[1]
	menor <- datos[1]
	para i <- 1 hasta 5 hacer
		suma <- suma + datos[i]
		
		si datos[i] mod 2 = 0 Entonces
			par <- par + 1
		SiNo
			impar <- impar + 1
		FinSi
		
		si datos[i] > mayor Entonces
			mayor <- datos[i]
		finsi
		si datos[i] < menor Entonces
				menor <- datos[i]
		FinSi
	FinPara
	
	mostrar "DATOS FINALES:"
	mostrar ""
	mostrar "la suma de tus datos fue de ", suma
	mostrar ""
	mostrar "total de numeros pares de tus datos fue de ", par
	mostrar ""
	mostrar "total de numeros impares de tus datos fue de ", impar
	mostrar ""
	mostrar "el numero mayor fue ", mayor
	mostrar ""
	mostrar "el numero menor fue ", menor
FinAlgoritmo
