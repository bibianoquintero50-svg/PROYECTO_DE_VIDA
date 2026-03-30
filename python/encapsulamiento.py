class Animal:
    def __init__(self, name):
        # Usamos un "Setter" para validar desde el inicio
        self.set_name(name)

    def set_name(self, nuevo_nombre):
        # Forzamos a que el nombre sea un texto y no esté vacío
        if not isinstance(nuevo_nombre, str) or len(nuevo_nombre) < 2:
            # Lanzamos un error propio si no cumple la regla
            raise ValueError("¡Nombre inválido! Debe ser texto de al menos 2 letras.")
        self.__name = nuevo_nombre

    def get_name(self):
        return self.__name

# --- EL BLOQUE DE SEGURIDAD ---

try:
    # Intentamos crear un animal con un error (un número en vez de nombre)
    mi_perro = Animal(12345) 
    print("Animal creado con éxito")

except ValueError as e:
    # Si ocurre el error que previmos, saltamos aquí
    print(f"Error detectado: {e}")
    print("Tranquilo, el programa no se cerró. Podemos pedir el nombre otra vez.")

print("\nEl programa continúa ejecutándose normalmente...")