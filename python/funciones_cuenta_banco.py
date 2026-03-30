import random
def mostrarsaldo (saldo):
     print("VAMOS A VER MI QUEDIRISIMO AMIGO CUANTO TIENES AHORRADO")
     print("=" * 30)
     print(f"------------------------{saldo}-----------------------")
     print("VAYA QUE CONSIDERABLE CANTIDAD VERDAD?")
     print("=" * 30)
def sistemapin (pinsecreto, saldo, pinusuari):
    pin_secreto = pinsecreto
    saldodispo = saldo
    intentos = 3
    pin_usuario = pinusuari
    while True:
        if pin_usuario == pin_secreto:
            print("ACCEDIENDO...")
            print("=" * 30)
            print(f"tu saldo es de {saldodispo}")
            print("=" * 30)
            retirar =int(input("cuanto desea retirar?: "))
            print("=" * 30)
            if retirar > int(saldodispo):
                print("ERROR")
                print("=" * 30)
                print("no puedes retirar mas de lo que tienes")
                print("=" * 30)
            elif retirar < 0:
                print("ERROR")
                print("=" * 30)
                print("no puedes retirar 0 o numeros negativos")
                print("=" * 30)
                break
            saldodispo = int(saldodispo) - int(retirar)
            print (f"has retirado {retirar}...")
            print("=" * 30)
            print (f"tu saldo nuevo es de {saldodispo}")
            break
        elif pin_usuario != pin_secreto:
                intentos -= 1
                print("CONTRASEÑA ICNORRECTA")
                print("=" * 30)
                print(f"te quedan {intentos} intentos antes de que el programa se cierre")
                if intentos == 0:
                     print("el programa se cerrara por posible robo...")
                     break
    return saldodispo
                

pinsecreto = 1234
saldo = random.randint(1000, 3000)

while True:
    print("BIENVENIDO A TU CAJERO DE CONFIANZA")
    print("Mi nombre es ray, tu asistente, te ayudare en lo que necesite")
    print("1. retirar dinero")
    print("2. ver tu saldo")
    print("3. salir")
    
    opcion = int(input("elige una opcion mi quedirisimo cliente!: "))
    
    if opcion == 1:
         pin_usuario = int(input("por favor ingrese su pin: "))
         saldo = sistemapin(pinsecreto, saldo, pin_usuario)
    elif opcion == 2:
         mostrarsaldo(saldo)
    elif opcion == 3:
         print("BIEN MI APRECIADO CLIENTE FUE UN GUSTO HASTA LUEGO")
         print("SALIENDO....")
         break