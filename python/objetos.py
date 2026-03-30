class animal:
    def __init__(self, name):
        # El __ lo hace privado. Ya no puedes hacer mi_perro.__name desde fuera.
        self.__name = name 

    def get_name(self):
        # Esta es la única forma "oficial" de ver el nombre
        return self.__name

    def set_name(self, nuevo_nombre):
        # ¡Aquí ponemos las reglas!
        if len(nuevo_nombre) > 2:
            self.__name = nuevo_nombre
        else:
            print("Error: El nombre es demasiado corto.")

    def presentarse(self):
        return f"Hola humano, soy {self.__name}"
class perro(animal):
    def sonido(self):
        return f"GUAU GUAU!"
    
    def comida(self):
        return f"{self.get_name()} esta comiendo croquetas"
    
mi_perro = perro("Beibi")

# Intentar cambiarlo directamente (esto creará una variable nueva, no tocará la real)
mi_perro.__name = "123" 

# Usar el método oficial con una regla fallida
mi_perro.set_name("A") # Resultado: Error: El nombre es demasiado corto.

# Usar el método oficial correctamente
mi_perro.set_name("Beibizote")

print(mi_perro.comida())