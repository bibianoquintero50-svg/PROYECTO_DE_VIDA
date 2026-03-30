Algoritmo BuscadorEnMatriz
    Definir tabla, i, j, numeroBuscado Como Entero
    Definir encontrado Como Logico
    Dimensionar tabla[3, 3]
    
    // 1. Llenamos la matriz con datos rápidos (ejemplo)
    Para i <- 1 Hasta 3 Hacer
        Para j <- 1 Hasta 3 Hacer
            Escribir "Valor para [", i, ",", j, "]: " Sin Saltar
            Leer tabla[i, j]
        FinPara
    FinPara
    
    // 2. Pedir el número a buscar
    Escribir "----------------------------"
    Escribir "¿Qué número deseas buscar en la tabla?" Sin Saltar
    Leer numeroBuscado
    
    encontrado <- Falso // Usamos una 'bandera' para saber si apareció
    
    // 3. Proceso de búsqueda
    Para i <- 1 Hasta 3 Hacer
        Para j <- 1 Hasta 3 Hacer
            Si tabla[i, j] = numeroBuscado Entonces
                Escribir "¡Encontrado! El número ", numeroBuscado, " está en:"
                Escribir "-> Fila: ", i
                Escribir "-> Columna: ", j
                encontrado <- Verdadero
            FinSi
        FinPara
    FinPara
    
    // 4. Si recorrió todo y no lo halló
    Si encontrado = Falso Entonces
        Escribir "El número ", numeroBuscado, " no existe en la matriz."
    FinSi
    
FinAlgoritmo