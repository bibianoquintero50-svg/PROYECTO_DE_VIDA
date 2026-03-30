Algoritmo mayormenor
	definir num1,num2,num3 como enteros
	escribir "digite el numero 1:"
	leer num1
	escribir "digite el numero 2:"
	leer num2
	escribir "digite el numero 3:"
	leer num3
	mayor<-num1
	si num2>mayor Entonces
		mayor<-num2
	FinSi
	si num3>mayor Entonces
		mayor<-num3
	FinSi
	
	mostrar "el numero mayor es:", mayor
FinAlgoritmo
