respuesta = ""
suma = 0
cantidad = 0
numeros = 0
negativo = 0
positivo = 0
par = 0
impar = 0
promedio = 0
while True:
    print("bienvenido a el sistema de estadisticas python")
    print("-" * 30)
    print("MENU")
    print("-" * 30)
    print("1.Resultados y promedio")
    print("-" * 30)
    print("2.Suma de positivos y negativos")
    print("-" * 30)
    print("3. Salir")
    opcion = input("")

    if opcion == "1":
        while True:
            respuesta = int(input("digite el numero que quiera(escriba 0 para finalizar):"))
            suma = suma + respuesta
            cantidad += 1
            numeros += 1
            if respuesta < 0:
                negativo = negativo + respuesta
            elif respuesta > 0:
                positivo = positivo + respuesta

            if respuesta %2 == 0:
                par += 1
            else:
                impar += 1
            if respuesta == 0:
               break

        if cantidad > 0:
            promedio = suma / cantidad
            print("\n" + "*"*10 + " RESULTADOS " + "*"*10)
            print(f"Total de números registrados: {cantidad}")
            print(f"Promedio general:            {promedio:.2f}")
            print(f"Números pares:               {par}")
            print(f"Números impares:             {impar}")
        else:
            print("\nNo se ingresaron números válidos.")

    if opcion == "2":
        print(f"esta es la suma de tus numeros positivos: {positivo}")
        print(f"esta es la suma de tus numeros negativos: {negativo}")
    
    if opcion == "3":
        print("saliendo...")
        break