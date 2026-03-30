pin_s = 1234 #creamos el pin secreto a averiguar
pin_usuario = 0
intentos = 3 #creamos una variable intentos para manejar las veces en las que se equivoca
saldo= 2000 #creamos una variable saldo para poder retirar dinero
retirar = 0 #creamos una variable retirar
while True:
    pin_usuario = int(input("por favor ingrese su pin: "))

    if pin_usuario == pin_s:
        print("ACCEDIENDO...")
        print("=" * 30)
        print(f"tu saldo es de {saldo}")
        print("=" * 30)
        retirar =int(input("cuanto desea retirar?: "))
        print("=" * 30)
        if retirar > int(saldo):
            print("ERROR")
            print("=" * 30)
            print("no puedes retirar mas de lo que tienes")
            print("=" * 30)
            retirar = input("cuanto desea retirar?: ")
        elif retirar < 0:
            print("ERROR")
            print("=" * 30)
            print("no puedes retirar 0 o numeros negativos")
            print("=" * 30)
            retirar = input("cuanto desea retirar?: ")
        saldo = int(saldo) - int(retirar)
        print (f"has retirado {retirar}...")
        print("=" * 30)
        print (f"tu saldo nuevo es de {saldo}")
    elif pin_usuario != pin_s:
        intentos -= 1
        print("CONTRASEÑA ICNORRECTA")
        print("=" * 30)
        print(f"te quedan {intentos} intentos antes de que el programa se cierre")
        if intentos == 0:
            print("el programa se cerrara por posible robo...")
            break