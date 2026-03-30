Algoritmo calificaciones_habilitacion
	definir primer_previo, segundo_previo, tercer_previo, examen_final, definitiva Como Real
	
	mostrar "por favor digite la calificacion de el primer previo:"
	leer primer_previo
	mostrar "------------------------------------------------------"
	mostrar "por favor digite la calificacion de el segundo previo:"
	leer segundo_previo
	mostrar "por favor digite la calificacion de el tercer previo:"
	leer tercer_previo
	mostrar "------------------------------------------------------"
	mostrar "por favor digite la calificacion de el examen final:"
	leer examen_final
	mostrar "------------------------------------------------------"
	
	definitiva = (primer_previo + segundo_previo + tercer_previo) / 3 * 0.7 + (examen_final * 0.3)
	
	si definitiva >= 3 y definitiva <= 5 Entonces
		mostrar "APROBASTES"
	SiNo
		si definitiva < 3 y definitiva > 2.2 Entonces
			mostrar "REPROBASTES PERO ERES CANDIDATO PARA HABILITACION"
		SiNo
			mostrar "REPROBASTES NO ERES CANDIDATO PARA HABILITACION"
		FinSi
	FinSi
FinAlgoritmo
