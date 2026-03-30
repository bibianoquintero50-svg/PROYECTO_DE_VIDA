# 1. Pedimos los datos
nombre = input("¿Cuál es tu nombre? ")
color = input("¿Cuál es tu color favorito? ")
numero = input("Dime un número de la suerte: ")

# 2. Limpiamos y unimos los textos
# .lower() convierte todo a minúsculas
# .strip() elimina espacios accidentales al principio o final
usuario = nombre.lower().strip() + "_" + color.lower().strip() + numero

# 3. Mostramos el resultado
print("---")
print(f"¡Listo! Tu nuevo nombre de usuario es: @{usuario}")