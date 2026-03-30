import json
class Libro:
    def guardar_biblioteca(datos):
        try:
            with open("biblioteca.json", "w") as archivo:
                json.dump(datos, archivo, indent=4) # indent=4 lo hace legible para humanos
                print("✅ ¡Biblioteca guardada con éxito!")
        except Exception as e:
            print(f"❌ Error al guardar: {e}")
    
    def __init__(self, titulo):
        if len(titulo) < 3:
            raise ValueError("El título es muy corto")
        self.__titulo = titulo

    def get_titulo(self):
        return self.__titulo

    def descripcion(self):
        return f"Libro: {self.__titulo}"

# --- AQUÍ TE TOCA A TI ESCRIBIR LAS CLASES HIJAS ---
class LibroFisico(Libro):
    def __init__(self,titulo,ubicacion):
        super().__init__(titulo)
        self.ubicacion = ubicacion

    def descripcion(self):
        return f"Libro fisico: {self.get_titulo()}, Ubicacion: {self.ubicacion}"
    
class LibroDigital(Libro):
    def __init__(self,titulo,enlace):
        super().__init__(titulo)
        self.enlace = enlace

    def descripcion(self):
        return f"Libro Digital: {self.get_titulo()}, Enlace: {self.enlace}"
# --- BLOQUE DE PRUEBA ---
try:
    libro1 = LibroFisico("Cien años de soledad", "Pasillo B-5")
    libro2 = LibroDigital("Python para Pro", "www.python.com/book")

    print(libro1.descripcion())
    print(libro2.descripcion())

except ValueError as e:
    print(f"⚠️ Error al registrar libro: {e}")