;Materia: Lenguajes de Interfaz
;Alumno: Medina Pacheco Erik Vladimir
;Horario: 10 Am - 11 Am
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 3. Consulta de unidades de almacenamiento y detección de una nueva unidad.
;Descripción: Esta práctica consiste en crear un programa que muestre las unidades
;de almacenamiento activas en el sistema y permita al usuario actualizar la lista de unidades 
;conectadas o desconectadas, como una memoria USB. El programa utiliza la función GetLogicalDrives
;para obtener la máscara de unidades lógicas activas y muestra las letras correspondientes a cada unidad disponible.
;Además, permite al usuario presionar una tecla para actualizar la lista o presionar ESC para salir del programa.

INCLUDE Irvine32.inc
   
GetLogicalDrives PROTO STDCALL

.data
titulo BYTE "UNIDADES DISPONIBLES", 0
aviso BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0
salida BYTE "PRESIONE ESC PARA TERMINAR", 0
   
; Definimos la cadena como "A:\" para que WriteString imprima la letra seguida de ":\"
unidad BYTE "A:\", 0
mascara DWORD ?
   
msgError BYTE "Error al leer las unidades del sistema.", 0

.code
main PROC
Actualizar:
    call Clrscr
       
    ; Mostrar título
    mov edx, OFFSET titulo
    call WriteString
    call Crlf
    call Crlf

    ; Obtener las unidades lógicas activas (retorna máscara en EAX)
    INVOKE GetLogicalDrives
    cmp eax, 0
    je ErrorLectura

    mov mascara, eax
    mov unidad, 'A'          ; Reiniciar la letra a 'A' al actualizar

Revisar:
    ; Verificar si el bit menos significativo de la máscara está activo (1 = unidad existe)
    test mascara, 1
    jz Siguiente             ; Si es 0 (no existe), saltar a Siguiente

    ; Mostrar la unidad actual (ej. "A:\")
    mov edx, OFFSET unidad
    call WriteString
    call Crlf

Siguiente:
    shr mascara, 1           ; Desplazar la máscara a la derecha para evaluar la siguiente letra
    inc unidad               ; Pasar a la siguiente letra del alfabeto (B, C, D...)

    cmp unidad, 'Z'          ; Verificar si ya pasamos de la 'Z'
    jbe Revisar              ; Si es menor o igual a 'Z', continuar el ciclo

    call Crlf
    mov edx, OFFSET aviso
    call WriteString
    call Crlf
    mov edx, OFFSET salida
    call WriteString
    call Crlf

Esperar:
    ; Esperar que se presione una tecla (queda guardada en AL)
    call readChar
       
    ; Comprobar si la tecla presionada es ESC (código ASCII 27 / 1Bh)
    cmp al, 27
    je Salir                 ; Si es ESC, terminamos el programa
       
    ; Si es cualquier otra tecla diferente a ESC, volvemos a actualizar
    jmp Actualizar

ErrorLectura:
    mov edx, OFFSET msgError
    call WriteString
    call Crlf

Salir:
    exit

main ENDP
END main