;Materia: Lenguajes de Interfaz
;Alumno: Noel Sebastian Rodriguez Sainz
;Horario: 9-10
;Docente: Dr. José Luis Medina Jiménez
;Practica #2: Programación Hibrida
;Unidad: 4
;Descripción: Modulo en ensamblador para la practica de programacion hibrida.
;             Define el procedimiento Sumar, que recibe dos enteros con signo
;             y regresa su suma, para poder llamarlo desde un programa en C.

INCLUDE Irvine32.inc

option casemap:none             ; respetar mayusculas y minusculas para que C encuentre el nombre "Sumar"

.data                           ; este modulo no necesita variables

.code
; Sumar(primero, segundo): regresa primero + segundo en EAX
Sumar PROC STDCALL PUBLIC primero:SDWORD, segundo:SDWORD

    mov eax, primero            ; cargar el primer numero en EAX
    add eax, segundo            ; sumarle el segundo, el resultado queda en EAX

    ret                         ; volver al programa que llamo, el valor de retorno va en EAX

Sumar ENDP

END                             ; fin del modulo, no tiene main porque se enlaza con el programa en C
