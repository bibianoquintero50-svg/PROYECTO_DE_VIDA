import random

numero_secreto = random.randint(1, 50)

intentos = 5
while True:
    numero_usuario = int(input("Ingrese un numero del 1 al 50: "))

    if numero_usuario > 50 or numero_usuario < 0:
        print("QUE MAL, intentas romper mi programa? quizas la otra vez intenta algo mejor")
        print("CERRANDO...")
        break
    else:
        if numero_usuario == numero_secreto:
            print("GANASTES")
            print("=" * 30)
            print("tienes una intuision masiva")
            break
        elif numero_usuario != numero_secreto:
            intentos -= 1
            print("QUE MAL ESSTAS EQUIVOCADO!")
            print("=" * 30)
            print(f"Te quedan {intentos} intentos!")
            if numero_usuario > numero_secreto:
                print("te dare una pista, apunta mas abajo :D")
            elif numero_usuario < numero_secreto:
                print("te dare una pista, apunta mas arriba :D")
    if intentos == 0:
        print("que mal perdistes")
        print(f"TRABAJA tu intuision mi amigo, el numero secreto era {numero_secreto}")
        break