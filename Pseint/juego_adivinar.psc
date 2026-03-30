Algoritmo sin_titulo
    Definir numSecreto, numIngresado, intentos Como Entero
    // Genera número aleatorio entre 1 y 100 [1]
    numSecreto <- Aleatorio(1, 20) 
    intentos <- 0
    
    Escribir "¡Adivina el número secreto (1-20)!"
    
    Repetir
        Escribir "Ingresa un número:"
        Leer numIngresado
        intentos <- intentos + 1
        
        Si numIngresado < numSecreto Entonces
            Escribir "El número es mayor."
        Sino
            Si numIngresado > numSecreto Entonces
                Escribir "El número es menor."
            FinSi
        FinSi
        
    Hasta Que numIngresado = numSecreto
    
    Escribir "¡Felicidades! Adivinaste en ", intentos, " intentos."
FinAlgoritmo

