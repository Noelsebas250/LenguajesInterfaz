//Materia: Lenguajes de Interfaz
//Alumno: Noel Sebastian Rodriguez Sainz
//Horario: 9-10
//Docente: Dr. José Luis Medina Jiménez
//Practica #2: Programación Hibrida
//Unidad: 4
//Descripción: Programa en C que llama a la funcion Sumar, escrita en
//             ensamblador, con los numeros 20 y 13 y muestra el resultado
//             en pantalla. Es la parte en C de la practica de programacion
//             hibrida.

#include <stdio.h>              // para usar printf y getchar

// Funcion hecha en ensamblador (Sumar.asm), usa la convencion STDCALL
int __stdcall Sumar(int primero, int segundo);

int main(void)
{
    // Numeros que se van a sumar
    int primero = 20;
    int segundo = 13;

    // Llamar a la funcion en ensamblador y guardar lo que regresa
    int resultado = Sumar(primero, segundo);

    // Mostrar el resultado en pantalla
    printf("Resultado: %d\n", resultado);

    // Esperar un Enter para que la ventana no se cierre de inmediato
    printf("Presiona Enter para salir...");
    getchar();

    return 0;
}
