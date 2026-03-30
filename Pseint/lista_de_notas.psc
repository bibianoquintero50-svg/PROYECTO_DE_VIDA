Algoritmo lista_de_notas
	definir cantidad, i, aprobadas, reprobadas Como Entero
	definir notas,promedio,aprueba, mayor, menor Como Real
	
	suma <- 0
	aprobadas <- 0
	reprobadas <- 0
	
	escribir "¿cuantas notas sera?:"
	leer cantidad
	
	mientras cantidad<=0 Hacer
		escribir "por favor digite un numero valido:"
		leer cantidad
	FinMientras
	
	Para i<-1 Hasta cantidad Con Paso 1 Hacer 
		escribir "ingrese la nota:", i
		leer notas
		si notas >= 3 Entonces
			aprobadas<- aprobadas + 1
		SiNo
			reprobadas<- reprobadas + 1
		FinSi
		si i= 1 Entonces
			mayor <- notas
			menor <- notas
		FinSi
		
		suma <- suma+notas
		si notas > mayor Entonces
			mayor<-notas
		FinSi
		si notas < menor Entonces
			menor<-notas
		FinSi
	Fin Para
	
	promedio <- suma/cantidad
	
	probabilidad<- aprobadas/cantidad
	porcentaje<- probabilidad * 100
	
	probabiliad2<- reprobadas/cantidad
	porcentaje2<- probabiliad2*100
	
	si promedio>=3.0 Entonces
		mostrar "!pasastes con:",promedio,"¡"
	sino
		mostrar "Reprobastes con:",promedio,"..."
	FinSi
	
	mostrar "tu nota mas alta es:",mayor
	
	mostrar "tu nota mas baja es:",menor
	
	mostrar "tus notas mas altas fueron:",aprobadas
	
	mostrar "tus notas mas bajas fueron:",reprobadas
	
	mostrar "tu porcentaje de ganadas fue:",porcentaje
	
	mostrar "tu porcentaje de ganadas fue:",porcentaje2
	
FinAlgoritmo
