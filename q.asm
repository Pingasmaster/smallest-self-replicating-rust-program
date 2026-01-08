bits 64
section .text
global _start

_start:
    push    1
    pop     rdi
    mov     eax, edi
    mov     esi, _start
    push    byte end - _start
    pop     rdx
    syscall

end:
