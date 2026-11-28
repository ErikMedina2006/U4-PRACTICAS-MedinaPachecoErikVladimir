;Materia: Lenguajes de Interfaz
;Alumno: Medina Pacheco Erik Vladimir
;Horario: 10 Am - 11 Am
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 2. Programación híbrida entre C y ensamblador.
;Descripción: Esta práctica consiste en realizar la suma de dos números enteros de 32 bits, 
;utilizando un procedimiento en ensamblador que será llamado desde un programa en C.

INCLUDE Irvine32.inc
   
.data
option casemap:none

.code
; Procedimiento exportado (PUBLIC) que recibe dos enteros de 32 bits y realiza la suma
Sumar PROC PUBLIC valor1:SDWORD, valor2:SDWORD
    mov eax, valor1
    add eax, valor2

    ret

Sumar ENDP
END