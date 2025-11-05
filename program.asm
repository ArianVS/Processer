addi x1, x0, 8          # x1 = 8  (dirección base)
addi x2, x0, 5          # x2 = 5  (valor a almacenar)
lw x3, 0(x1)            # Cargar valor en x3 desde la dirección en x1 (inicialmente basura)
sw x2, 0(x1)            # Almacenar valor de x2 en la dirección apuntada por x1
lw x4, 0(x1)            # Cargar valor en x4 desde la dirección en x1 (debería ser 5)
addi x5, x0, 10         # x5 = 10 (nuevo valor a almacenar)
sw x5, 0(x1)            # Almacenar valor de x5 en la dirección apuntada por x1
lw x6, 0(x1)            # Cargar valor en x6 desde la dirección en x1 (debería ser 10)
add x7, x4, x6           # Sumar valores en x4 y x6, resultado en x7 (5 + 10 = 15)
