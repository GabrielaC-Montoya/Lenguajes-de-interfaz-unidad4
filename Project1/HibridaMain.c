
//Materia: Lenguajes de Interfaz
//Alumno: Montoya Roman Gabriela Concepcion
//Horario:  9:00- 10:00 A.M
//Docente: Dr. José Luis Medina Jiménez
//Practica: 2. Programación Hibrida
// Descripcion: Programa en C que llama a una funcion en ensamblador para sumar dos numeros.


#include <stdio.h>              // para usar printf y getchar

// Funcion hecha en ensamblador (Practica_3.asm), usa la convencion STDCALL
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