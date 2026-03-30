import pygame

pygame.init()
pantalla = pygame.display.set_mode((800, 600))
reloj = pygame.time.Clock()

# --- Variables de Física ---
pos_x, pos_y = 400, 300
velocidad_y = 0 
velocidad_x = 5     # Qué tan rápido sube o baja (0 al empezar)
gravedad = 0.8       # La fuerza que tira hacia abajo constantemente
fuerza_salto = -15   # Impulso inicial (negativo porque sube)
suelo_y = 550        # El límite donde se detiene
en_el_suelo = False  # Para saber si podemos saltar

corriendo = True
while corriendo:
    for evento in pygame.event.get():
        if evento.type == pygame.QUIT:
            corriendo = False
        
        # Saltar: Solo si estamos tocando el suelo
        if evento.type == pygame.KEYDOWN:
            if evento.key == pygame.K_SPACE and en_el_suelo:
                velocidad_y = fuerza_salto
                en_el_suelo = False
    
    teclas = pygame.key.get_pressed()

    if teclas[pygame.K_LEFT]:
        pos_x -= velocidad_x
    if teclas[pygame.K_RIGHT]:
        pos_x += velocidad_x

    # --- LÓGICA DE GRAVEDAD ---
    
    # 1. La gravedad siempre aumenta la velocidad hacia abajo
    velocidad_y += gravedad
    
    # 2. La posición cambia según la velocidad actual
    pos_y += velocidad_y

    # 3. COLISIÓN CON EL SUELO
    if pos_y >= suelo_y:
        pos_y = suelo_y      # Lo ponemos justo encima del suelo
        velocidad_y = 0      # Se detiene la caída
        en_el_suelo = True   # ¡Ya puede saltar de nuevo!


    # --- DIBUJO ---
    pantalla.fill((30, 30, 30))
    
    # Dibujar el suelo
    pygame.draw.line(pantalla, "white", (0, suelo_y + 25), (800, suelo_y + 25), 5)
    
    # Dibujar al personaje (el radio es 25, por eso el ajuste en el suelo)
    pygame.draw.circle(pantalla, "cyan", (int(pos_x), int(pos_y)), 25)

    pygame.draw.rect(pantalla, "black", (40,400, 80, 80))

    pygame.display.flip()
    reloj.tick(60)

pygame.quit()