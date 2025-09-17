; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  /jallib-pack-bee-2.4p-20130602/compiler/jalv2 -s /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88;/jallib-pack-bee-2.4p-20130602/lib -no-variable-reuse /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
                                list p=16f88, r=dec
                                errorlevel -306 ; no page boundary warnings
                                errorlevel -302 ; no bank 0 warnings
                                errorlevel -202 ; no 'argument out of range' warnings

                             __config 0x2007, 0x2f6a
                             __config 0x2008, 0x3fff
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
v_true                         EQU 1
v_false                        EQU 0
v_on                           EQU 1
v_off                          EQU 0
v_output                       EQU 0
v__pic_isr_w                   EQU 0x007e  ; _pic_isr_w
v__status                      EQU 0x0003  ; _status
v__z                           EQU 2
v__portb                       EQU 0x0006  ; _portb
v__portb_shadow                EQU 0x007c  ; _portb_shadow
v__pclath                      EQU 0x000a  ; _pclath
v_intcon                       EQU 0x000b  ; intcon
v_intcon_gie                   EQU 0x000b  ; intcon_gie-->intcon:7
v_intcon_peie                  EQU 0x000b  ; intcon_peie-->intcon:6
v_pir1                         EQU 0x000c  ; pir1
v_pir1_sspif                   EQU 0x000c  ; pir1_sspif-->pir1:3
v_sspcon                       EQU 0x0014  ; sspcon
v_sspcon_wcol                  EQU 0x0014  ; sspcon_wcol-->sspcon:7
v_sspcon_sspov                 EQU 0x0014  ; sspcon_sspov-->sspcon:6
v_adcon0                       EQU 0x001f  ; adcon0
v_trisb                        EQU 0x0086  ; trisb
v_trisb_trisb3                 EQU 0x0086  ; trisb_trisb3-->trisb:3
v_pie1                         EQU 0x008c  ; pie1
v_pie1_sspie                   EQU 0x008c  ; pie1_sspie-->pie1:3
v_sspadd                       EQU 0x0093  ; sspadd
v_sspstat                      EQU 0x0094  ; sspstat
v_sspstat_bf                   EQU 0x0094  ; sspstat_bf-->sspstat:0
v_ansel                        EQU 0x009b  ; ansel
v_cmcon                        EQU 0x009c  ; cmcon
v_adcon1                       EQU 0x009f  ; adcon1
v_esclavodireccion             EQU 169
v__floop1                      EQU 0x002a  ; _floop1
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_isr_status              EQU 0x0026  ; _pic_isr_status
v__pic_isr_pclath              EQU 0x0027  ; _pic_isr_pclath
v__pic_state                   EQU 0x0020  ; _pic_state
v__pic_isr_state               EQU 0x0023  ; _pic_isr_state
v___x_56                       EQU 0x007c  ; x-->_portb_shadow:3
v___x_57                       EQU 0x007c  ; x-->_portb_shadow:3
v_burbujasspstat               EQU 0x0029  ; interrupcioni2c:burbujasspstat
v___x_54                       EQU 0x007c  ; interrupcioni2c:x-->_portb_shadow:3
v___x_55                       EQU 0x007c  ; interrupcioni2c:x-->_portb_shadow:3
v___height_bits_icaddress_1    EQU 0x002b  ; i2c_hw_slave_init:height_bits_icaddress
;   21 include 16f88
                               org      0
                               branchhi_clr l__main
                               branchlo_clr l__main
                               goto     l__main
                               org      4
                               movwf    v__pic_isr_w
                               swapf    v__status,w
                               clrf     v__status
                               movwf    v__pic_isr_status
                               movf     v__pclath,w
                               movwf    v__pic_isr_pclath
                               clrf     v__pclath
                               movf     v__pic_state,w
                               movwf    v__pic_isr_state
                               movf     v__pic_state+1,w
                               movwf    v__pic_isr_state+1
                               movf     v__pic_state+2,w
                               movwf    v__pic_isr_state+2
                               branchlo_clr l_interrupcioni2c
                               goto     l_interrupcioni2c
l__main
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  684    ANSEL  = 0b0000_0000       -- digital I/O
                               datalo_set v_ansel
                               clrf     v_ansel
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  706    analog_off()
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  691    ADCON0 = 0b0000_0000         -- disable ADC
                               datalo_clr v_adcon0
                               clrf     v_adcon0
;  692    ADCON1 = 0b0000_0000
                               datalo_set v_adcon1
                               clrf     v_adcon1
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  707    adc_off()
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  699    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  708    comparator_off()
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   29 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave.jal
;   24 procedure i2c_hw_slave_init(byte in height_bits_icaddress) is
                               goto     l__l95
l_i2c_hw_slave_init
                               datalo_clr v___height_bits_icaddress_1
                               movwf    v___height_bits_icaddress_1
;   26    SSPCON1 = 0b_0011_0110
                               movlw    54
                               movwf    v_sspcon
;   31            SSPCON1 = SSPCON1 | 0b_0000_1000   -- enable start/stop interrupts
                               bsf      v_sspcon, 3
;   39     SSPADD = height_bits_icaddress
                               movf     v___height_bits_icaddress_1,w
                               datalo_set v_sspadd
                               movwf    v_sspadd
;   43     SSPSTAT_BF = false
                               bcf      v_sspstat, 0 ; sspstat_bf
;   44     SSPCON1_WCOL = false
                               datalo_clr v_sspcon ; sspcon_wcol
                               bcf      v_sspcon, 7 ; sspcon_wcol
;   45     SSPCON1_SSPOV = false
                               bcf      v_sspcon, 6 ; sspcon_sspov
;   46     PIR1_SSPIF = false
                               bcf      v_pir1, 3 ; pir1_sspif
;   48     PIE1_SSPIE = true
                               datalo_set v_pie1 ; pie1_sspie
                               bsf      v_pie1, 3 ; pie1_sspie
;   49     INTCON_GIE = true
                               bsf      v_intcon, 7 ; intcon_gie
;   50     INTCON_PEIE = true
                               bsf      v_intcon, 6 ; intcon_peie
;   62 end procedure
                               return   
;   91 end procedure
l__l95
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   40 i2c_hw_slave_init(esclavoDireccion)
                               movlw    169
                               call     l_i2c_hw_slave_init
;   43 procedure InterrupcionI2C() is
                               goto     l__l105
l_interrupcioni2c
;   45 	if !PIR1_SSPIF then
                               btfss    v_pir1, 3 ; pir1_sspif
;   46 		return
                               goto     l__l106
;   47 	end if
l__l108
;   49 	PIR1_SSPIF = false -- Se resetea este flag para una proxima interrupcion.
                               bcf      v_pir1, 3 ; pir1_sspif
;   52 	burbujaSSPSTAT = SSPSTAT
                               datalo_set v_sspstat
                               movf     v_sspstat,w
                               datalo_clr v_burbujasspstat
                               movwf    v_burbujasspstat
;   54 	if(burbujaSSPSTAT == 0b_1000) then --Si es un start:
                               movlw    8
                               subwf    v_burbujasspstat,w
                               btfss    v__status, v__z
                               goto     l__l110
;   55 		while true loop
l__l111
;   56 			led = on
                               bsf      v__portb_shadow, 3 ; x54
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   56 			led = on
;   57 			_usec_delay(100000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    23
                               movwf    v__pic_temp
l__l135
                               movlw    103
                               movwf    v__pic_temp+1
l__l136
                               movlw    41
                               movwf    v__pic_temp+2
l__l137
                               branchhi_clr l__l137
                               branchlo_clr l__l137
                               decfsz   v__pic_temp+2,f
                               goto     l__l137
                               branchhi_clr l__l136
                               branchlo_clr l__l136
                               decfsz   v__pic_temp+1,f
                               goto     l__l136
                               branchhi_clr l__l135
                               branchlo_clr l__l135
                               decfsz   v__pic_temp,f
                               goto     l__l135
;   58 			led = off
                               bcf      v__portb_shadow, 3 ; x55
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   58 			led = off
;   59 			_usec_delay(100000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    23
                               movwf    v__pic_temp
l__l138
                               movlw    103
                               movwf    v__pic_temp+1
l__l139
                               movlw    41
                               movwf    v__pic_temp+2
l__l140
                               branchhi_clr l__l140
                               branchlo_clr l__l140
                               decfsz   v__pic_temp+2,f
                               goto     l__l140
                               branchhi_clr l__l139
                               branchlo_clr l__l139
                               decfsz   v__pic_temp+1,f
                               goto     l__l139
                               branchhi_clr l__l138
                               branchlo_clr l__l138
                               decfsz   v__pic_temp,f
                               goto     l__l138
;   60 		end loop
                               goto     l__l111
;   61 	end if
l__l110
;   62 end procedure
l__l106
                               movf     v__pic_isr_state,w
                               movwf    v__pic_state
                               movf     v__pic_isr_state+1,w
                               movwf    v__pic_state+1
                               movf     v__pic_isr_state+2,w
                               movwf    v__pic_state+2
                               movf     v__pic_isr_pclath,w
                               movwf    v__pclath
                               swapf    v__pic_isr_status,w
                               movwf    v__status
                               swapf    v__pic_isr_w,f
                               swapf    v__pic_isr_w,w
                               retfie   
l__l105
;   64 sentidoLed = output
                               datalo_set v_trisb ; trisb_trisb3
                               bcf      v_trisb, 3 ; trisb_trisb3
;   65 for 4 loop
                               datalo_clr v__floop1
                               clrf     v__floop1
l__l116
;   66 	led = on
                               bsf      v__portb_shadow, 3 ; x56
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   66 	led = on
;   67 	_usec_delay(250000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    167
                               movwf    v__pic_temp
l__l141
                               movlw    9
                               movwf    v__pic_temp+1
l__l142
                               movlw    165
                               movwf    v__pic_temp+2
l__l143
                               branchhi_clr l__l143
                               branchlo_clr l__l143
                               decfsz   v__pic_temp+2,f
                               goto     l__l143
                               branchhi_clr l__l142
                               branchlo_clr l__l142
                               decfsz   v__pic_temp+1,f
                               goto     l__l142
                               branchhi_clr l__l141
                               branchlo_clr l__l141
                               decfsz   v__pic_temp,f
                               goto     l__l141
                               nop      
                               nop      
;   68 	led = off
                               bcf      v__portb_shadow, 3 ; x57
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/E009_I2C_Prueba_Programa_esclavo_PIC16F88.jal
;   68 	led = off
;   69 	_usec_delay(250000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    167
                               movwf    v__pic_temp
l__l144
                               movlw    9
                               movwf    v__pic_temp+1
l__l145
                               movlw    165
                               movwf    v__pic_temp+2
l__l146
                               branchhi_clr l__l146
                               branchlo_clr l__l146
                               decfsz   v__pic_temp+2,f
                               goto     l__l146
                               branchhi_clr l__l145
                               branchlo_clr l__l145
                               decfsz   v__pic_temp+1,f
                               goto     l__l145
                               branchhi_clr l__l144
                               branchlo_clr l__l144
                               decfsz   v__pic_temp,f
                               goto     l__l144
                               nop      
                               nop      
;   70 end loop
                               incf     v__floop1,f
                               movlw    4
                               subwf    v__floop1,w
                               btfss    v__status, v__z
                               goto     l__l116
;   72 forever loop -- Se queda esperando una interrupcion
l__l121
;   73 end loop
                               goto     l__l121
                               end
