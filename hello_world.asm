; Hello World Program in Assembly Language (x86-64, NASM syntax)
; This program prints "Hello, World!" to the console

section .data
    ; Define the message to be printed
    message db 'Hello, World!', 0Ah  ; 0Ah is the newline character
    message_len equ $ - message       ; Calculate the length of the message

section .text
    global _start                    ; Entry point for the program

_start:
    ; System call to write to stdout
    mov rax, 1                       ; sys_write system call number
    mov rdi, 1                       ; file descriptor for stdout
    mov rsi, message                 ; pointer to the message
    mov rdx, message_len             ; length of the message
    syscall                          ; invoke the system call

    ; System call to exit the program
    mov rax, 60                      ; sys_exit system call number
    mov rdi, 0                       ; exit status (0 = success)
    syscall                          ; invoke the system call
