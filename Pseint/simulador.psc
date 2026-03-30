Funcion  Nombre ( Argumentos )
	
Fin Funcion

Funcion  calculargeneracion ( demanda Por Referencia, energia Por Referencia, generacion_neta Por Referencia, baterias Por Referencia)
	definir sacado, falla, ganancias Como real
	definir temperatura Como Entero
	temperatura = 25 + azar(50)
	falla = 1 + azar(5)
	factor_perdida = (temperatura - 25) * 0.005
	eficiencia_ajustada = 0.85 - factor_perdida
	generacion_neta =  energia * eficiencia_ajustada
	mostrar "la temperatura parece algo elevada, eso afecta nuestros paneles!"
	mostrar "TEMPERATURA:", temperatura
	mostrar "Parece que nuestra eficiencia esta bajando a ", eficiencia_ajustada
	mostrar "================================================================"
	si falla == 1 Entonces
		mostrar "FALLA TECNICA EN EL GENERADOR"
		mostrar "============================"
		mostrar "ahora la perdida de energia sube a el 30%"
		generacion_neta = generacion_neta * 0.70
		mostrar "============================"
		mostrar "tu generacion de energia fue de ",generacion_neta
	sino
		si falla == 2 Entonces
			mostrar "tu generacion de energia fue de ",generacion_neta
		FinSi
	FinSi
	si generacion_neta < demanda Entonces
		sacado = demanda - generacion_neta
		mostrar "tus paneles no producieron lo demandado, lo cual se saco ", sacado " kWh de las baterias"
		baterias = baterias - (demanda - generacion_neta) * 0.95
		mostrar "tus baterias ahora tienen ",baterias
		mostrar "tu generacion de energia fue de ",generacion_neta
	SiNo
		si generacion_neta > demanda Entonces
			sacado = generacion_neta - demanda
			mostrar "producistes ", sacado " mas de lo demandado"
			ganancias = sacado * 0.10
			mostrar "por producir de mas vendimos el excedente a la compañia y nos dio ", ganancias "$ buen trabajo"
		FinSi
	finsi
Fin Funcion

Funcion  generarenergia_demanda ( clima_actual,demanda Por Referencia, energia por referencia )
	demanda = 1000 +azar(3000)
	si clima_actual == 1 Entonces
		energia = 2000 + azar(4000)
	sino 
		si clima_actual == 2 Entonces
			energia = 200 + azar(1000)
		SiNo
			energia = 0
		finsi
	FinSi
Fin Funcion

Funcion  clima_actual <- generarclima ( climas )
	definir i como entero
	Para i <- 1 Hasta 3 Hacer
        climas[i] <- i
    FinPara
	clima = 1 + azar(3)
	si clima == 1 Entonces
		mostrar "Hoy en este dia el clima fue soleado!"
		mostrar "================="
	SiNo
		si clima == 2 Entonces
			mostrar "Hoy en este dia el clima fue nublado!"
			mostrar "================="
		SiNo
			mostrar "Hoy en este dia el clima fue de tormenta!"
			mostrar "================="
		FinSi
	FinSi
	clima_actual <- clima
Fin Funcion

Funcion creardia ( nro, dia Por Referencia )
    Escribir "================="
    // Usamos nro+1 porque diaseguimiento empieza en 0
    Escribir "      DIA ", dia[nro+1] 
    Escribir "================="
Fin Funcion

Algoritmo simulador
    Definir diaseguimiento, dias, opciones, clima Como Entero
	definir demanda, energia, baterias como real
    // 1. La dimensión debe ser un número fijo o variable ya definida
    Dimension dias[7] 
	dimensionar clima[3]
    dimensionar energia[7]
	dimensionar demanda[7]
	Dimension generacion_neta[7]
    // Llenamos el vector con 1, 2, 3... 7
    Para i <- 1 Hasta 7 Hacer
        dias[i] <- i
    FinPara
    
	baterias = 2500
    diaseguimiento <- 0
    opciones <- 0
    
    Mientras opciones <> 3 y diaseguimiento < 7 Hacer
        Escribir "--- MENÚ PRINCIPAL ---"
        Escribir "1. Procesar Siguiente Día (Día ", diaseguimiento + 1, ")"
        Escribir "2. Ver Estadísticas Actuales"
        Escribir "3. Salir"
        Leer opciones
        
        Segun opciones hacer
            1:
                creardia(diaseguimiento, dias)
				clima_actual <- generarclima(clima)
				generarenergia_demanda(clima_actual, demanda[diaseguimiento+1], energia[diaseguimiento+1])
				calculargeneracion(demanda[diaseguimiento+1], energia[diaseguimiento+1],generacion_neta[diaseguimiento+1], baterias)
                diaseguimiento <- diaseguimiento + 1 // Avanzamos al siguiente día
            2: 
                Escribir "Días procesados: ", diaseguimiento
            3:
                Escribir "Saliendo..."
        FinSegun
    FinMientras
FinAlgoritmo
