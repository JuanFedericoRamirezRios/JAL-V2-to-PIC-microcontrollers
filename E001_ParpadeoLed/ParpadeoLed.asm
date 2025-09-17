; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  C:\JALPack\compiler\jalv2.exe Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal -s C:\JALPack\lib -no-variable-reuse
                                list p=16f877a, r=dec
                                errorlevel -306 ; no page boundary warnings
                                errorlevel -302 ; no bank 0 warnings
                                errorlevel -202 ; no 'argument out of range' warnings

                             __config 0x3f7a
datahi_set macro val
  bsf 3, 6 ; STATUS<rp1>
  endm
datahi_clr macro val
  bcf 3, 6 ; STATUS<rp1>
  endm
datalo_set macro val
  bsf 3, 5 ; STATUS<rp0>
  endm
datalo_clr macro val
  bcf 3, 5 ; STATUS<rp0>
  endm
irp_clr macro
  bcf 3, 7 ; STATUS<irp>
  endm
irp_set macro
  bsf 3, 7 ; STATUS<irp>
  endm
branchhi_set macro lbl
    bsf 10, 4 ; PCLATH<4>
  endm
branchhi_clr macro lbl
    bcf 10, 4 ; PCLATH<4>
  endm
branchlo_set macro lbl
    bsf 10, 3 ; PCLATH<3>
  endm
branchlo_clr macro lbl
    bcf 10, 3 ; PCLATH<3>
  endm
v_on                           EQU 1
v_off                          EQU 0
v_output                       EQU 0
v__porta                       EQU 0x0005  ; _porta
v__porta_shadow                EQU 0x007d  ; _porta_shadow
v_adcon0                       EQU 0x001f  ; adcon0
v_trisa                        EQU 0x0085  ; trisa
v_trisa_trisa0                 EQU 0x0085  ; trisa_trisa0-->trisa:0
v_cmcon                        EQU 0x009c  ; cmcon
v_adcon1                       EQU 0x009f  ; adcon1
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_state                   EQU 0x0020  ; _pic_state
v___x_118                      EQU 0x007d  ; x-->_porta_shadow:0
v___x_119                      EQU 0x007d  ; x-->_porta_shadow:0
;   10 include 16f877a
                               org      0
l__main
;   18 enable_digital_io()	-- Se desactiva el modo analogo
; C:\JALPack\lib/16f877a.jal
; 1013    ADCON0 = 0b0000_0000         -- disable ADC
                               clrf     v_adcon0
; 1014    ADCON1 = 0b0000_0111         -- digital I/O
                               movlw    7
                               datalo_set v_adcon1
                               movwf    v_adcon1
; Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal
;   18 enable_digital_io()	-- Se desactiva el modo analogo
; C:\JALPack\lib/16f877a.jal
; 1028    adc_off()
; Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal
;   18 enable_digital_io()	-- Se desactiva el modo analogo
; C:\JALPack\lib/16f877a.jal
; 1021    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal
;   18 enable_digital_io()	-- Se desactiva el modo analogo
; C:\JALPack\lib/16f877a.jal
; 1029    comparator_off()
; Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal
;   18 enable_digital_io()	-- Se desactiva el modo analogo
;   21 pin_A0_direction = output	-- pin_A0 como salida
                               bcf      v_trisa, 0 ; trisa_trisa0
;   23 forever loop
l__l170
;   24   diodoLed = on
                               bsf      v__porta_shadow, 0 ; x118
; C:\JALPack\lib/16f877a.jal
;  177    _PORTA = _PORTA_shadow
                               movf     v__porta_shadow,w
                               datalo_clr v__porta
                               movwf    v__porta
; Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal
;   24   diodoLed = on
;   25   _usec_delay(250000)	--Espera 250ms
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    167
                               movwf    v__pic_temp
l__l180
                               movlw    9
                               movwf    v__pic_temp+1
l__l181
                               movlw    165
                               movwf    v__pic_temp+2
l__l182
                               branchhi_clr l__l182
                               branchlo_clr l__l182
                               decfsz   v__pic_temp+2,f
                               goto     l__l182
                               branchhi_clr l__l181
                               branchlo_clr l__l181
                               decfsz   v__pic_temp+1,f
                               goto     l__l181
                               branchhi_clr l__l180
                               branchlo_clr l__l180
                               decfsz   v__pic_temp,f
                               goto     l__l180
                               nop      
                               nop      
;   27   diodoLed = off
                               bcf      v__porta_shadow, 0 ; x119
; C:\JALPack\lib/16f877a.jal
;  177    _PORTA = _PORTA_shadow
                               movf     v__porta_shadow,w
                               movwf    v__porta
; Z:\media\Datos(no borrar)_\Proyectos electrónica\Programas JAL V2\E001_ParpadeoLed\ParpadeoLed.jal
;   27   diodoLed = off
;   28   _usec_delay(250000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    167
                               movwf    v__pic_temp
l__l183
                               movlw    9
                               movwf    v__pic_temp+1
l__l184
                               movlw    165
                               movwf    v__pic_temp+2
l__l185
                               branchhi_clr l__l185
                               branchlo_clr l__l185
                               decfsz   v__pic_temp+2,f
                               goto     l__l185
                               branchhi_clr l__l184
                               branchlo_clr l__l184
                               decfsz   v__pic_temp+1,f
                               goto     l__l184
                               branchhi_clr l__l183
                               branchlo_clr l__l183
                               decfsz   v__pic_temp,f
                               goto     l__l183
                               nop      
                               nop      
;   29 end loop
                               goto     l__l170
                               end
