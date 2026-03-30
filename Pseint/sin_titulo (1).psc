Algoritmo sin_titulo
	definir numero, positivo, negativo, par,impar como entero
	definir promedio,suma como real
	Mientras opcion <> 3 hacer
		mostrar "bienvenido a el sistema de estadisticas pseint."
		mostrar "_______________________________________________"
		mostrar ("")
		mostrar "MENU:"
		mostrar "1.resultados,promedio"
		mostrar "2. ver suma de positivos y negativos"
		mostrar "3. salir"
		escribir ""
		leer opcion
		Segun opcion Hacer
			1:
				suma<-0
				par<-0
				impar<-0
				numero<-0
				suma1<-0
				suma2<-0
				cantidad<-0
				Repetir
					escribir "digite el numero:"
					leer numero
					si numero<>0 entonces
						suma<- suma+numero
						cantidad<-cantidad + 1
						numeros<-numeros + 1
						si numero<0 Entonces
							suma1<-suma1+numero
						sino
							suma2<-suma2+numero
						FinSi
					FinSi
					si numero <>0 Entonces
						si numero mod 2=0 Entonces
							par<- par + 1
						SiNo
							impar<- impar +1
						FinSi
					FinSi
				Hasta Que numero=0
				promedio<-suma/cantidad
				mostrar "resultados:"
				mostrar "___________________"
				mostrar "este fue tu total de numeros registrados:",cantidad
				mostrar "___________________"
				mostrar "este es el promedio de todos tus numeros:",promedio
				mostrar "___________________"
				mostrar "total de numeros pares:",par,(","),"y total de numeros impares:",impar
			2:
				mostrar "esta es la suma de tus numeros positivos:",suma2
				mostrar  "esta es la suma de tus numeros negativas:",suma1
			3:
				mostrar "saliendo..."
			De Otro Modo:
				escribir "opcion invalida"
				leer opcion
		Fin Segun
	FinMientras
FinAlgoritmo
