;Materia: Lenguajes de Interfaz
;Alumno: Noel Sebastian Rodriguez Sainz
;Horario: 9-10
;Docente: Dr. José Luis Medina Jiménez
;Practica #1: Colores
;Unidad: 4
;Descripción: Programa que practica el manejo de colores y la posicion del cursor en la
;             consola. 

INCLUDE Irvine32.inc

.data
aviso BYTE "Presiona una tecla para avanzar. ", 0   ; mensaje de instruccion para el usuario
textoInicial BYTE "ABCD", 0                         ; cadena que se imprime primero
reemplazo BYTE "XY", 0                              ; cadena que se imprime encima de la anterior

.code
main PROC

    ; Colores: texto azul (parte baja) y fondo rojo (parte alta, x16)
    mov eax, blue + (red*16)
    call SetTextColor
    call Clrscr                 ; limpiar para pintar toda la consola con el nuevo fondo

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

    ; Volver a la misma posicion (64, 2) para escribir encima del texto anterior
    mov dl, 64
    mov dh, 2
    call Gotoxy

    ; Escribir "XY": sustituye a "AB" y deja "CD" intactos (resultado: XYCD)
    mov edx, OFFSET reemplazo
    call WriteString
    call ReadChar

    exit                        ; terminar el programa

main ENDP
END main
