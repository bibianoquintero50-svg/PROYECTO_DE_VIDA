Algoritmo area_volumen_cilindro
	definir altura, area_total, volumen, radio Como Real
	
	escribir "por favor digite el radio"
	leer radio
	
	escribir "por favor digite la altura"
	leer altura
	
	volumen <- PI * radio^2 * altura
	area_total <- (2 * PI * radio^2)+(2 * PI * radio * altura)
	
	mostrar "tu area total es de:",area_total
	mostrar "tu volumen es de:",volumen
FinAlgoritmo
