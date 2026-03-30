Algoritmo aumento_con_porcentaje
	definir sueldo,porcentaje,resultado Como Real//definimos las variables a usar
	
	escribir "digite su sueldo:" //pedimos al usuario digitar un sueldo
	leer sueldo
	
	porcentaje <- 10 //como el ejercicio dice el valor fijo del porcentaje no se lo pedimos al usuario
	
	resultado<- (sueldo*porcentaje/100)+sueldo //aplicamos la formula para aumentar por porcentaje, se multiplica el sueldo por el porcentaje dado y luego se divide por 100 (por el 100%) y despues se suma al sueldo inicial
	
	mostrar "su nuevo sueldo es de:",resultado //y por ultimo mostramos el resultado final
	
FinAlgoritmo
