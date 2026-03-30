import json

# --- FUNCIONES ---
def guardar_datos(lista):
    with open("inventario.json", "w") as archivo:
        json.dump(lista, archivo, indent=4)
    print("\n✅ Datos guardados en inventario.json")

def cargar_datos():
    try:
        with open("inventario.json", "r") as archivo:
            return json.load(archivo)
    except FileNotFoundError:
        return []

def mostrar_inventario(lista):
    if not lista:
        print("\n📭 El inventario está vacío.")
        return

    print("\n" + "="*30)
    print("      INVENTARIO ACTUAL")
    print("="*30)
    total = 0
    max_p = 0
    pro_caro = ""

    for item in lista:
        total += item['precio']
        if item['precio'] > max_p:
            max_p = item['precio']
            pro_caro = item['nombre']
        print(f"🔹 {item['nombre'].capitalize()}: ${item['precio']:.2f}")

    print("-" * 30)
    print(f"💰 Total: ${total:.2f}")
    if pro_caro:
        print(f"🔥 Más caro: {pro_caro.capitalize()} (${max_p:.2f})")
    print("-" * 30)

# --- PROGRAMA PRINCIPAL ---

# Cargamos al inicio UNA SOLA VEZ
inventario = cargar_datos()

while True:
    print("\n--- MENÚ PRINCIPAL ---")
    print("1. Agregar productos")
    print("2. Ver inventario")
    print("3. Guardar y Salir")
    
    opcion = input("\nSeleccione una opción: ")

    if opcion == "1":
        while True:
            nombre = input("\nNombre del producto (o 'volver' para el menú): ").lower()
            if nombre == "volver":
                break
            
            try:
                precio = float(input(f"Precio de {nombre}: "))
                inventario.append({"nombre": nombre, "precio": precio})
                print(f"✔️ {nombre} añadido.")
            except ValueError:
                print("❌ Error: Precio inválido. Intenta de nuevo.")

    elif opcion == "2":
        mostrar_inventario(inventario)

    elif opcion == "3":
        guardar_datos(inventario)
        print("¡Adiós, bro!")
        break
    else:
        print("⚠️ Opción no válida.")