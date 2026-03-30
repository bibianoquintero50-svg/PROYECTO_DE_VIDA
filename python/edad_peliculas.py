# Listas de películas
peliculas_mayores = ["Deadpool", "Cine de terror"]
peliculas_menores = ["Películas animadas", "Comedia familiar"]

print("--- BIENVENIDO AL CINE ---")
print("(Escribe '0' en la edad para cerrar el programa)")

# Iniciamos una variable para entrar al bucle
edad = -1 

while edad != 0:  # != significa "diferente de"
    edad = int(input("\n¿Qué edad tienes? "))

    if edad == 0:
        print("Saliendo del sistema... ¡Adiós!")
    elif edad >= 18:
        print(f"Puedes ver: {', '.join(peliculas_mayores)}")
    elif edad > 0 and edad < 18:
        print(f"Puedes ver: {', '.join(peliculas_menores)}")