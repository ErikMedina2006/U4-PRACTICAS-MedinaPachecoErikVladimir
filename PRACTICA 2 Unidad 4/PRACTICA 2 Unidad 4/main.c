/*
;Materia: Lenguajes de Interfaz
;Alumno: Medina Pacheco Erik Vladimir
;Horario: 10 Am - 11 Am
;Docente: Dr. José Luis Medina Jiménez
;Práctica: PRACTICA 2. Programación híbrida entre C y ensamblador.
;Descripción: Esta práctica consiste en realizar la suma de dos números enteros de 32 bits,
;utilizando un procedimiento en ensamblador que será llamado desde un programa en C.
*/

#include <stdio.h>

/*llamado del procedimiento de ensamblador*/

int _stdcall Sumar(int valor1, int valor2);

int main(void) {
	int valor1 = 40;
	int valor2 = 20;
	/* Invoca al procedimiento en ensamblador pasando los dos valores y guarda el resultado */
	int resultado = Sumar(valor1, valor2);

	printf("Resultado: %d\n", resultado);
	return 0;
}