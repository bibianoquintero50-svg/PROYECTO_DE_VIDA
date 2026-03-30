suma = 0
promedio = 0

cantidad_notas = int(input("digite la cantidad de notas a calculas:"))

for i in range(cantidad_notas):
    nota = float(input("digite la nota:"))
    suma = suma + nota

promedio = suma / cantidad_notas
promedio = round(promedio)

print("tu promedio fue de:", promedio)