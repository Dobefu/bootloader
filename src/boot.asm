; vim:ft=nasm expandtab shiftwidth=2

  jmp main

main:
  ; The BIOS loads us at that address 0000:7c00 in real mode.
  ; We need to set DS to 0x07c0 so that DS:0 is 0x7c00.
  mov ax, 0x07c0
  mov ds, ax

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
