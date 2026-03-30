año_nacimiento = 0
año_actual = 2026

año_nacimiento = int(input("digite su año de nacimiento:"))

operacion = año_actual - año_nacimiento
faltante_100 = 100 - operacion

if operacion > 100:
    print("!Ya pasaste los 100, eres una leyenda!")
elif operacion < 0:
     print("¡Aún no has nacido, viajero del tiempo!")
elif operacion > 0 and operacion <= 100:
    print(f"tienes {operacion} y te faltan {faltante_100} para los 100 años ")