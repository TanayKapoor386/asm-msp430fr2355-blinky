;-------------------------------------------------------------------------------
; MSP430 Assembler Code Template for use with TI Code Composer Studio
;
;
;-------------------------------------------------------------------------------
            .cdecls C,LIST,"msp430.h"       ; Include device header file
            
;-------------------------------------------------------------------------------
            .def    RESET                   ; Export program entry-point to
                                            ; make it known to linker.
;-------------------------------------------------------------------------------
            .text                           ; Assemble into program memory.
            .retain                         ; Override ELF conditional linking
                                            ; and retain current section.
            .retainrefs                     ; And retain any sections that have
                                            ; references to current section.

;-------------------------------------------------------------------------------
RESET       mov.w   #__STACK_END,SP         ; Initialize stackpointer
StopWDT     mov.w   #WDTPW|WDTHOLD,&WDTCTL  ; Stop watchdog timer


;-------------------------------------------------------------------------------
; Main loop here
;-------------------------------------------------------------------------------

init:
            bic.w   #0001h, &PM5CTL0        ; bit clear operation on bit 1 in that register, disables GPIO power-on HighZ (since all ports initialized at high impedance to be inputs, but digital I/O needs to be on)
            bis.b   #01h,   &P1DIR          ; bit set P1.0 (port 1 bit 0) as output (P1.0==LED1 on board)

main:
            xor.b   #01h,   &P1OUT          ; toggle P1.0 (LED1) using mask 0x01

            mov.w   #0FFFFh, R4             ; puts large hex number (check for 2s comp or unsigned) into R4 for loop condition countdown (MUST use 0 in front of alpha hex values)

delay_loop:
            dec.w   R4                      ; decrement R4
            jnz     delay_loop              ; loop back to delay_loop if not equal to zero as it decrements

            jmp     main                    ; repeats main loop forever
            nop


;-------------------------------------------------------------------------------
; Stack Pointer definition
;-------------------------------------------------------------------------------
            .global __STACK_END             ; other files can see this label
            .sect   .stack                  ; stack area
            
;-------------------------------------------------------------------------------
; Interrupt Vectors
;-------------------------------------------------------------------------------
            .sect   ".reset"                ; MSP430 RESET Vector
            .short  RESET
            