Algoritmo juego
	dia = 1
	baterias = 2500
	ganancias = 0
	para i <- 1 hasta 7 Hacer
		eficiencia = 0.85
		clima = 1 + AZAR(3)
		demanda = 1000 +azar(3000)
		falla = 1 + azar (2)
		mostrar "================="
		mostrar "     DIA ", dia "   "
		mostrar "================="
		si clima == 1 Entonces
			generacion_energia = 2000 + azar(4000)
			mostrar "Hoy en este dia el clima fue soleado!"
			mostrar "================="
			mostrar "la demanda que necesita la ciudad es de ", demanda " kWh veamos si tus paneles generaron lo necesario"
			mostrar "================="
			generacion = generacion_energia * eficiencia
			dia = dia + 1
		SiNo
			si clima == 2 Entonces
				generacion_energia = 200 + azar(1000)
				mostrar "Hoy en este dia el clima fue nublado!"
				mostrar "================="
				mostrar "la demanda que necesita la ciudad es de ", demanda " kWh veamos si tus paneles generaron lo necesario"
				mostrar "================="
				generacion = generacion_energia * eficiencia
				dia = dia + 1
			sino
				si clima == 3 Entonces
					mostrar "Hoy en este dia el clima fue de tormenta!"
					mostrar "================="
					mostrar "la demanda que necesita la ciudad es de ", demanda " kWh veamos si tus paneles generaron lo necesario"
					mostrar "================="
					escribir "La ciudad apago los paneles solares por causas de seguridad"
					generacion = 0
					dia = dia + 1
				FinSi
			FinSi
		FinSi
		si falla == 1 Entonces
			mostrar "FALLA TECNICA EN EL GENERADOR"
			mostrar "============================"
			mostrar "ahora la perdida de energia sube a el 30%"
			generacion = generacion * 0.30
			mostrar "============================"
			mostrar "tu generacion de energia fue de ",generacion 
		SiNo
			mostrar "tu generacion de energia fue de ",generacion 
		FinSi
		
		si generacion < demanda Entonces
			sacado = demanda - generacion
			mostrar "tus paneles no producieron lo demandado, lo cual se saco ", sacado " kWh de las baterias"
			baterias = baterias - (demanda - generacion) * 0.02
			mostrar "tus baterias ahora tienen ",baterias
		SiNo
			mostrar "tus paneles producieron lo suficiente"
			si generacion > demanda Entonces
				sacado = generacion - demanda
				mostrar "producistes ", sacado " mas de lo demandado"
				ganancias = sacado * 0.50
				mostrar "por producir de mas vendimos el excedente a la compañia y nos dio ", ganancias "$ buen trabajo"
			FinSi
		finsi
	finpara
FinAlgoritmo
