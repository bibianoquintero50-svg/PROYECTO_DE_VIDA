Algoritmo aumento_segun_sueldo
	definir sueldo,porcentaje, resultado Como Real //definimos el sueldo, el porcentaje, y el resultado como real
	
	escribir "digite su sueldo por favor:" //pedimos al usuario digitar el sueldo
	leer sueldo
	
	si sueldo < 1000 Entonces //usamos la condicion si para saber si sueldo es menor a 1000
		porcentaje<-15 //asignamos el valor de 15 al porcentaje como el ejercicio pide
		resultado<- (sueldo*porcentaje/100)+sueldo //y aplicamos la formula
	sino
		porcentaje<-12 //si es mayor a mil entonces el sporcentaje sera de 12
		resultado<- (sueldo*porcentaje/100)+sueldo
	FinSi
	
	mostrar "tu sueldo aumentado es de:",resultado //se mostrara el resultado segun si el sueldo cumple o no la condicion dada
FinAlgoritmo
