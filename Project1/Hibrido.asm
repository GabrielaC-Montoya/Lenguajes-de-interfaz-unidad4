
;Materia: Lenguajes de Interfaz
;Alumno: Montoya Roman Gabriela Concepcion
;Horario: 9:00- 10:00 A.M
;Docente: Dr. José Luis Medina Jiménez
;Practica: 2. Programación Hibrida
; Descripcion: Procedimiento en ensamblador que suma dos enteros y devuelve el resultado a C.

INCLUDE Irvine32.inc

option casemap:none             ; respetar mayusculas y minusculas para que C encuentre el nombre "Sumar"

.data                           

.code

Sumar PROC STDCALL PUBLIC primero:SDWORD, segundo:SDWORD

    mov eax, primero            
    add eax, segundo            

    ret                         ; volver al programa que llamo, el valor de retorno va en EAX

Sumar ENDP

END                        