; vim:ft=nasm expandtab shiftwidth=2

; Tell NASM to set label offsets at 0x7c00, which is where the BIOS loads.
[org 0x7C00]
  xor ax, ax                             ; Set the AX register to 0.
  mov ds, ax                             ; Set the DS register to 0.
  mov ss, ax                             ; Set the SS register to 0.
  mov sp, 0x7c00                         ; Set the stack pointer to 0x7c00.

  jmp main

main:

  mov si, msg                          ; Load the msg offset into the Source Index register.
  cld                                  ; Clear the direction flag, so we're sure that operations go forward.

ch_loop:
  lodsb                                ; Load the current byte at DS:SI into AL and increment the SI.
  or al, al                            ; Check if AL is zero.
  jz hang                              ; If AL is zero, jump to the "hang" label.
  mov ah, 0x0E                         ; Load function code 14 (write character) into the register.
  mov bh, 0                            ; Set the video page to 0 for the BIOS interrupt.
  int 0x10                             ; Call the BIOS video interrupt.
  jmp ch_loop                          ; Jump to the next iteration of the loop.

msg:
  db "Hello World", 13, 10, 0          ; Define a message string.

hang:
  jmp hang                             ; Infinite loop to prevent rubbish bytes from being executed.

times 510-($-$$) db 0                  ; Pad any remaining space with zeroes.

; Write the boot signature.
db 0x55
db 0xAA
