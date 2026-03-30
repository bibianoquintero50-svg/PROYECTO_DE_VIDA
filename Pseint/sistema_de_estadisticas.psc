Algoritmo sistema_de_estadisticas
	definir cantidad,i,pares,impares,menu como enteros
	definir numeros, promedio, mayor, menor Como Real
	suma<-0
	pares<- 0
	impares<- 0
	Mientras opcion<>3 Hacer
		
		mostrar "bienvenido a el sistema de estadisticas pseint."
		mostrar "_______________________________________________"
		mostrar ("")
		mostrar "MENU:"
		mostrar "1.Calcular Promedio"
		mostrar "2. ver numero mayor y menor"
		mostrar "3. salir"
		escribir ""
		leer opcion
		segun opcion hacer
			1:
				escribir "por favor digite la cantidad:"
				leer cantidad
				mientras cantidad<=0 Hacer
					escribir "por favor digitar un numero valido:"
					leer cantidad
				FinMientras
				
				Para i<-1 Hasta cantidad Con Paso 1 Hacer
					escribir "escriba el numero:"
					leer numeros
					
					si numeros mod 2=0 entonces
						pares<- pares + 1
					sino
						impares<- impares + 1
					FinSi
					
					si i= 1 Entonces
						mayor <- numeros
						menor <- numeros
					FinSi
					
					suma<- suma+numeros
					
					si numeros > mayor Entonces
						mayor<-numeros
					FinSi
					si numeros < menor Entonces
						menor<-numeros
					FinSi
				Fin Para
				
				promedio<- suma/cantidad
				mostrar "tus resultados fueron:"
				mostrar "tu suma total fue:",suma
				mostrar ("___________________________")
				mostrar "tu promedio fue de:",promedio
			2:
				mostrar "el numero mayor fue:",mayor,(","),"y el menor fue:",menor
				mostrar ("___________________________")
				mostrar "la cantidad de pares fueron:",pares,(","),"y la cantidad de impares fue:",impares
			3:
				mostrar "gracias por usarnos"
			de otro modo:
				Escribir "opcion invalida"
		FinSegun
FinMientras
FinAlgoritmo
