lista_compra = []

cantidad = int(input("digite la cantidad de productos a llevar: "))

for i in range(cantidad):
    nombre = input("digite el nombre del producto: ")
    precio = int(input(f"digite el precio para {nombre}: "))
    lista_compra.append({"nombre": nombre,"precio": precio})

# ... (tu código anterior igual)

print("\n" + "="*30)
print("      INVENTARIO ACTUAL")
print("="*30)

# Recorremos la lista para mostrar producto por producto
for producto in lista_compra:
    # producto es cada diccionario: {"nombre": "...", "precio": ...}
    print(f"- {producto['nombre']}: ${producto['precio']}")

# Bonus: ¿Quieres saber el total?
total = sum(item['precio'] for item in lista_compra)
print("="*30)
print(f"TOTAL A PAGAR: ${total}")
print("="*30)