;Materia: Lenguajes de Interfaz
;Alumno: Medina Pacheco Erik Vladimir
;Horario: 10 Am - 11 Am
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 1. Posicionamiento del cursor y cambio de colores en consola.
;Descripción: Esta practica tiene como objetivo demostrar el posicionamiento del cursor en la consola
;y el cambio de colores de texto y fondo utilizando las funciones proporcionadas por la biblioteca Irvine32.inc.

INCLUDE Irvine32.inc

   .data
   aviso           BYTE "Presione una tecla para continuar.", 0
   mensajeInicio   BYTE "ABCD", 0
   reemplazo       BYTE "XY", 0

   .code
   main PROC
       ; Configura el color del texto en verde y el fondo en amarillo (Green + Yellow*16)
       mov eax, green + (yellow * 16)
       call SetTextColor
       call Clrscr ; Limpia la pantalla aplicando los nuevos colores

       ; Muestra el aviso en la posición predeterminada (esquina superior izquierda)
       mov edx, OFFSET aviso
       call WriteString
       call ReadChar ; Pausa la ejecución hasta que el usuario presione una tecla

       ; Posiciona el cursor en la columna 60, fila 20
       mov dl, 60   ; Columna X = 60
       mov dh, 20   ; Fila Y = 20
       call Gotoxy

       ; Escribe el texto "ABCD" en la posición establecida
       mov edx, OFFSET mensajeInicio
       call WriteString
       call ReadChar

       ; Mueve el cursor un espacio a la derecha
       mov dl, 61                  
       mov dh, 20                  
       call Gotoxy
       call ReadChar    ; Pausa antes de realizar el cambio de color y texto

       ; Cambia la combinación de colores de la consola (Texto café/magenta [5] sobre fondo blanco)
       mov eax, 5 + (white * 16)
       call SetTextColor

       ; Imprime la cadena "XY" a partir de la posición actual del cursor (columna 61, fila 20)
       mov edx, OFFSET reemplazo
       call WriteString 

       ; Coloca el cursor justo debajo de la 'Y' para mantener la alineación visual
       mov dl, 61   ; Misma columna donde se dibujó la 'Y'
       mov dh, 21   ; Siguiente fila (abajo de la 20)
       call Gotoxy

       call ReadChar    ; Pausa final antes de salir del programa

       exit ; Finaliza la ejecución del programa

   main ENDP
   END main