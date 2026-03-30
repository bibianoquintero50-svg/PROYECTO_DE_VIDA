Algoritmo monto_segun
	definir cargo como caracter
	definir tiempo_servicio como entero
	
	escribir "por favor digite su cargo en la empresa(empleado, contador o administrador)"
	leer cargo
	
	escribir "por favor digite los años de servicios aportados:"
	leer tiempo_servicio
	
	segun cargo hacer
		"empleado":
			si tiempo_servicio >= 0 Y tiempo_servicio <= 2 Entonces
				mostrar "tu monto es de 10000"
			SiNo
				si tiempo_servicio >= 3 Y tiempo_servicio <= 5 Entonces
					mostrar "tu monto es de 15000"
				SiNo
					si tiempo_servicio >= 6 Y tiempo_servicio <= 8 Entonces
						mostrar "tu monto es de 20000"
					sino
						si tiempo_servicio > 8 Entonces
							mostrar "tu monto es de 15000"
						FinSi
					FinSi
				FinSi
			FinSi
		"contador":
			si tiempo_servicio >= 0 Y tiempo_servicio <= 2 Entonces
				mostrar "tu monto es de 15000"
			SiNo
				si tiempo_servicio >= 3 Y tiempo_servicio <= 5 Entonces
					mostrar "tu monto es de 20000"
				SiNo
					si tiempo_servicio >= 6 Y tiempo_servicio <= 8 Entonces
						mostrar "tu monto es de 25000"
					sino
						si tiempo_servicio > 8 Entonces
							mostrar "tu monto es de 35000"
						FinSi
					FinSi
				FinSi
			FinSi
		"administrador":
			si tiempo_servicio >= 0 Y tiempo_servicio <= 2 Entonces
				mostrar "tu monto es de 20000"
			SiNo
				si tiempo_servicio >= 3 Y tiempo_servicio <= 5 Entonces
					mostrar "tu monto es de 25000"
				SiNo
					si tiempo_servicio >= 6 Y tiempo_servicio <= 8 Entonces
						mostrar "tu monto es de 30000"
					sino
						si tiempo_servicio > 8 Entonces
							mostrar "tu monto es de 40000"
						FinSi
					FinSi
				FinSi
			FinSi
		De Otro Modo:
			mostrar "eliga un cargo correcto"
	FinSegun
FinAlgoritmo
