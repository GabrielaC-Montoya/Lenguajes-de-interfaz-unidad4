

;Materia: Lenguajes de Interfaz
;Alumno: Montoya Roman Gabriela Concepcion
;Horario: 9:00- 10:00 A.M
;Docente: Dr. Jose Luis Medina Jimenez
;Practica : 1. Posicionamiento del cursor y cambio de colores en consola
; Descripción: Programa que utiliza colores y posiciona el cursor en consola.

INCLUDE Irvine32.inc

.data
aviso BYTE "Presiona una tecla para avanzar. ", 0   ; mensaje de instruccion para el usuario
textoInicial BYTE "ABCD", 0                         ; cadena que se imprime primero
reemplazo BYTE "XY", 0                              

.code
main PROC

    
    mov eax, blue + (red*16)
    call SetTextColor
    call Clrscr                      ; limpiar para pintar toda la consola con el nuevo fondo

    ; Imprimir el aviso y esperar a que el usuario presione una tecla
    mov edx, OFFSET aviso
    call WriteString
    call ReadChar

    ; Colocar el cursor en columna 64 (DL), fila 2 (DH)
    mov dl, 64
    mov dh, 2
    call Gotoxy

    ; Escribir "ABCD" en esa posicion y esperar una tecla
    mov edx, OFFSET textoInicial
    call WriteString
    call ReadChar

    
    mov dl, 64
    mov dh, 2
    call Gotoxy

    ; Escribir "XY": sustituye a "AB" y deja "CD" intactos 
    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    exit                        

main ENDP
END main