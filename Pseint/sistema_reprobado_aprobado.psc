Algoritmo sistema_reprobado_aprobado
	definir calificacion como real //definimos solo la calificacion como variable debido a que solo diremos que si esta aprobada o no, solo con condiciones se logra
	
	escribir "digite su calificacion por favor:" //pedimos al usuario digitar su calificacion
	leer calificacion
	
	si calificacion >= 70 Entonces //hacemos una condicion de si, para que cuando la calificacion sea igual o mayor que 70 apruebe, en caso contrario repruebe
		mostrar "!felicidades has aprobado¡"
	sino
		mostrar "Que mal, has reprobado"
	FinSi
FinAlgoritmo
