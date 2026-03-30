Algoritmo primo
	definir numero, i, contador Como Entero
	
	escribir "digite un numero:"
	leer numero
	
	Para i<-1 Hasta numero Con Paso 1 Hacer
		si numero mod i = 0 Entonces
			contador = contador + 1
		FinSi
	Fin Para
	
	si contador = 2 Entonces
		mostrar "tu numero es primo"
	SiNo
		mostrar "tu numero no es primo"
	FinSi
FinAlgoritmo
