Algoritmo estado_civil
	definir opcion como entero
	
	mostrar "0 = soltero"
	mostrar "-------------------------------------"
	mostrar "1 = casado"
	mostrar "-------------------------------------"
	mostrar "2 = viudo"
	mostrar "-------------------------------------"
	mostrar "3 = divorciado"
	mostrar "-------------------------------------"
	escribir "por favor digite su estado civil:"
	leer opcion
	segun opcion hacer
		0:
			mostrar "tu estado civil es soltero"
		1:
			mostrar "tu estado civil es casado"
		2:
			mostrar "tu estado civil es viudo"
		3:
			mostrar "tu estado civil es divorciado"
		De Otro Modo:
			mostrar "digite un numero valido"
	FinSegun
FinAlgoritmo
