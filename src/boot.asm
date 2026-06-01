; vim:ft=nasm expandtab shiftwidth=2

; Tell NASM to set label offsets at 0x7c00, which is where the BIOS loads.
[org 0x7C00]
  jmp main

main:
  ; Set up the registers and stack pointer.
  xor ax, ax
  mov ds, ax
  mov ss, ax
  mov sp, 0x7c00

  ; Clear the screen.
  mov ah, 0x00
  mov al, 0x03
  int 0x10

  ; Disable cursor blinking.
  mov ch, 32
  mov ah, 1
  int 0x10

  ; Load `msg` as the string to print.
  mov si, msg
  cld

; Print `msg` to the screen.
ch_loop:
  lodsb
  or al, al
  jz hang
  mov ah, 0x0E
  mov bh, 0
  int 0x10
  jmp ch_loop

msg:
  db "Hello World", 13, 10, 0

; Infinite loop to prevent rubbish bytes from being executed.
hang:
  jmp hang

; Pad any remaining space with zeroes.
times 510-($-$$) db 0

; Write the boot signature.
db 0x55
db 0xAA
