Algoritmo sueldo_trabajador
	definir sueldo, sueldo_final, sueldo_aumento Como Real

	escribir "por favor digite su sueldo:"
	leer sueldo
	
	si sueldo <= 1000 Entonces
		sueldo_aumento<- sueldo * 15 /100
		sueldo_final<- sueldo_aumento + sueldo
		
		mostrar "------------------------------------"
		mostrar "el sueldo viejo es de:",sueldo
		mostrar "------------------------------------"
		mostrar "el aumento del sueldo es de:",sueldo_aumento
		mostrar "-------------------------------------"
		mostrar "tu sueldo final es de:",sueldo_final
	SiNo
		mostrar "su sueldo es suficientemente alto para el aumento, lo sentimos."
	FinSi
	
FinAlgoritmo
