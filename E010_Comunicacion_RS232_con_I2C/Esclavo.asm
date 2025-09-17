; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/compiler/jalv2 -s /home/federico/Escritorio/E010;/usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib -no-variable-reuse /home/federico/Escritorio/E010/Esclavo.jal
                                list p=16f88, r=dec
                                errorlevel -306 ; no page boundary warnings
                                errorlevel -302 ; no bank 0 warnings
                                errorlevel -202 ; no 'argument out of range' warnings

                             __config 0x2007, 0x2f78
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
v_sspbuf                       EQU 0x0013  ; sspbuf
v_sspcon                       EQU 0x0014  ; sspcon
v_sspcon_wcol                  EQU 0x0014  ; sspcon_wcol-->sspcon:7
v_sspcon_sspov                 EQU 0x0014  ; sspcon_sspov-->sspcon:6
v_sspcon_ckp                   EQU 0x0014  ; sspcon_ckp-->sspcon:4
v_trisb                        EQU 0x0086  ; trisb
v_trisb_trisb3                 EQU 0x0086  ; trisb_trisb3-->trisb:3
v_pie1                         EQU 0x008c  ; pie1
v_pie1_sspie                   EQU 0x008c  ; pie1_sspie-->pie1:3
v_osccon                       EQU 0x008f  ; osccon
v_sspadd                       EQU 0x0093  ; sspadd
v_sspstat                      EQU 0x0094  ; sspstat
v_sspstat_bf                   EQU 0x0094  ; sspstat_bf-->sspstat:0
v_tmpstat                      EQU 0x002f  ; tmpstat
v_direccionesclavo             EQU 79
v_datoenviari2c                EQU 0x0030  ; datoenviari2c
v_switchprimererror            EQU 0x0032  ; switchprimererror-->_bitbucket:0
v__floop1                      EQU 0x0031  ; _floop1
v__bitbucket                   EQU 0x0032  ; _bitbucket
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_isr_status              EQU 0x0026  ; _pic_isr_status
v__pic_isr_pclath              EQU 0x0027  ; _pic_isr_pclath
v__pic_state                   EQU 0x0020  ; _pic_state
v__pic_isr_state               EQU 0x0023  ; _pic_isr_state
v___x_62                       EQU 0x007c  ; x-->_portb_shadow:3
v___x_63                       EQU 0x007c  ; x-->_portb_shadow:3
v____temp_18                   EQU 0x0029  ; i2c_hw_slave_isr_handler:_temp
v_rcv                          EQU 0x002b  ; i2c_hw_slave_isr_handler:rcv
v___x_58                       EQU 0x007c  ; i2c_hw_slave_isr_handler:x-->_portb_shadow:3
v___x_59                       EQU 0x007c  ; i2c_hw_slave_isr_handler:x-->_portb_shadow:3
v___x_60                       EQU 0x007c  ; i2c_hw_slave_isr_handler:x-->_portb_shadow:3
v___x_61                       EQU 0x007c  ; i2c_hw_slave_isr_handler:x-->_portb_shadow:3
v___what_1                     EQU 0x002d  ; i2c_hw_slave_write_i2c:what
v_dosend                       EQU 0x002e  ; i2c_hw_slave_write_i2c:dosend-->_bitbucket8:0
v____bitbucket_8               EQU 0x002e  ; i2c_hw_slave_write_i2c:_bitbucket
v_tmpbuf                       EQU 0x002c  ; i2c_hw_slave_read_i2c:tmpbuf
v___height_bits_icaddress_1    EQU 0x0033  ; i2c_hw_slave_init:height_bits_icaddress
;   22 include 16f88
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
                               branchlo_clr l_i2c_hw_slave_isr_handler
                               goto     l_i2c_hw_slave_isr_handler
l__main
;   29 OSCCON_IRCF = 7		-- Prescaler para el oscilador interno de 8MHz
                               movlw    143
                               datalo_set v_osccon
                               andwf    v_osccon,w
                               iorlw    112
                               movwf    v_osccon
;   33 sentidoLed = output
                               bcf      v_trisb, 3 ; trisb_trisb3
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave.jal
;   24 procedure i2c_hw_slave_init(byte in height_bits_icaddress) is
                               goto     l__l88
l_i2c_hw_slave_init
                               datalo_clr v___height_bits_icaddress_1
                               movwf    v___height_bits_icaddress_1
;   26    SSPCON1 = 0b_0011_0110
                               movlw    54
                               movwf    v_sspcon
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
;   66 function i2c_hw_slave_read_i2c() return byte is
l_i2c_hw_slave_read_i2c
;   68     tmpbuf = SSPBUF
                               datalo_clr v_sspbuf
                               movf     v_sspbuf,w
                               movwf    v_tmpbuf
;   69     return tmpbuf
                               movf     v_tmpbuf,w
;   70 end function
                               return   
;   74 procedure i2c_hw_slave_write_i2c(byte in what) is
l_i2c_hw_slave_write_i2c
                               movwf    v___what_1
;   76     while SSPSTAT_BF loop end loop
l__l90
                               datalo_set v_sspstat ; sspstat_bf
                               btfsc    v_sspstat, 0 ; sspstat_bf
                               goto     l__l90
l__l91
;   77     var bit dosend = true
                               datalo_clr v____bitbucket_8 ; dosend
                               bsf      v____bitbucket_8, 0 ; dosend
;   78     while dosend
l__l93
                               btfss    v____bitbucket_8, 0 ; dosend
                               goto     l__l94
;   80         SSPCON1_WCOL = false
                               bcf      v_sspcon, 7 ; sspcon_wcol
;   82         SSPBUF = what
                               movf     v___what_1,w
                               movwf    v_sspbuf
;   83         if ! SSPCON1_WCOL
                               btfsc    v_sspcon, 7 ; sspcon_wcol
                               goto     l__l93
;   86             dosend = false
                               bcf      v____bitbucket_8, 0 ; dosend
;   87         end if
;   89     end loop
                               goto     l__l93
l__l94
;   90     SSPCON1_CKP = 1
                               bsf      v_sspcon, 4 ; sspcon_ckp
;   91 end procedure
                               return   
l__l88
; /home/federico/Escritorio/E010/Esclavo.jal
;   37 i2c_hw_slave_init(direccionEsclavo)
                               movlw    79
                               call     l_i2c_hw_slave_init
;   40 var bit switchPrimerError = true
                               datalo_clr v__bitbucket ; switchprimererror
                               bsf      v__bitbucket, 0 ; switchprimererror
;   45 procedure i2c_hw_slave_on_error() is
                               goto     l__l124
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;   63 procedure i2c_hw_slave_isr_handler() is
l_i2c_hw_slave_isr_handler
;   65    if ! PIR1_SSPIF then
                               btfss    v_pir1, 3 ; pir1_sspif
;   66       return
                               goto     l__l125
;   67    end if
l__l127
;   75    PIR1_SSPIF = false
                               bcf      v_pir1, 3 ; pir1_sspif
;   76    tmpstat = SSPSTAT
                               datalo_set v_sspstat
                               movf     v_sspstat,w
                               datalo_clr v_tmpstat
                               movwf    v_tmpstat
;   86    if (SSPCON1_SSPOV) then
                               btfss    v_sspcon, 6 ; sspcon_sspov
                               goto     l__l131
;   87       var byte _trash = i2c_hw_slave_read_i2c()
                               call     l_i2c_hw_slave_read_i2c
;   88       _trash = i2c_hw_slave_read_i2c()
                               call     l_i2c_hw_slave_read_i2c
;   89       SSPCON1_SSPOV = false
                               datalo_clr v_sspcon ; sspcon_sspov
                               bcf      v_sspcon, 6 ; sspcon_sspov
;   90    end if
l__l131
;  109    tmpstat = tmpstat & 0b_0010_1101
                               movlw    45
                               andwf    v_tmpstat,f
;  191       if (tmpstat ^ 0b_0000_1001) == false
                               movlw    9
                               xorwf    v_tmpstat,w
                               movwf    v____temp_18
                               movf     v____temp_18,w
                               btfss    v__status, v__z
                               goto     l__l135
;  193           var byte _trash = i2c_hw_slave_read_i2c()
                               call     l_i2c_hw_slave_read_i2c
;  203       elsif ((tmpstat | 0b_0000_1000) ^ 0b_0010_1001) == false
                               goto     l__l134
l__l135
                               movlw    8
                               iorwf    v_tmpstat,w
                               movwf    v____temp_18
                               movlw    41
                               xorwf    v____temp_18,w
                               movwf    v____temp_18+1
                               movf     v____temp_18+1,w
                               btfss    v__status, v__z
                               goto     l__l137
;  205         var byte rcv = i2c_hw_slave_read_i2c()
                               call     l_i2c_hw_slave_read_i2c
                               datalo_clr v_rcv
                               movwf    v_rcv
;  206         i2c_hw_slave_on_state_2(rcv)
; /home/federico/Escritorio/E010/Esclavo.jal
;   69 	datoEnviarI2C = datoRecibidoI2C + 1
                               incf     v_rcv,w
                               movwf    v_datoenviari2c
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  206         i2c_hw_slave_on_state_2(rcv)
;  213       elsif ((tmpstat & 0b_1111_1110) ^ 0b_0000_1100) == false
                               goto     l__l134
l__l137
                               movlw    254
                               andwf    v_tmpstat,w
                               movwf    v____temp_18
                               movlw    12
                               xorwf    v____temp_18,w
                               movwf    v____temp_18+1
                               movf     v____temp_18+1,w
                               btfss    v__status, v__z
                               goto     l__l139
;  217          var byte _trash = i2c_hw_slave_read_i2c()
                               call     l_i2c_hw_slave_read_i2c
;  219          i2c_hw_slave_on_state_3()
; /home/federico/Escritorio/E010/Esclavo.jal
;   75 	i2c_hw_slave_write_i2c(datoEnviarI2C)
                               datalo_clr v_datoenviari2c
                               movf     v_datoenviari2c,w
                               call     l_i2c_hw_slave_write_i2c
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  219          i2c_hw_slave_on_state_3()
;  222       elsif ((tmpstat & 0b_1111_1011) ^ 0b_0010_1000) == false
                               goto     l__l134
l__l139
                               movlw    251
                               andwf    v_tmpstat,w
                               movwf    v____temp_18
                               movlw    40
                               xorwf    v____temp_18,w
                               movwf    v____temp_18+1
                               movf     v____temp_18+1,w
                               btfss    v__status, v__z
                               goto     l__l141
;  226          if ( SSPCON1_CKP == 0 ) then
                               btfsc    v_sspcon, 4 ; sspcon_ckp
                               goto     l__l143
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   48 	if (switchPrimerError == false) then -- Siempre sucede un primer error,
                               btfsc    v__bitbucket, 0 ; switchprimererror
                               goto     l__l148
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   49 		forever loop	-- por eso entra a la señal de error despues de
l__l144
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   50 			led = on	-- ocurrido ese primer error. 
                               bsf      v__portb_shadow, 3 ; x58
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   50 			led = on	-- ocurrido ese primer error. 
;   51 			_usec_delay(200000) -- 200ms
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    29
                               movwf    v__pic_temp
l__l183
                               movlw    17
                               movwf    v__pic_temp+1
l__l184
                               movlw    161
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
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   52 			led = off
                               bcf      v__portb_shadow, 3 ; x59
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   52 			led = off
;   53 			_usec_delay(200000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    29
                               movwf    v__pic_temp
l__l186
                               movlw    17
                               movwf    v__pic_temp+1
l__l187
                               movlw    161
                               movwf    v__pic_temp+2
l__l188
                               branchhi_clr l__l188
                               branchlo_clr l__l188
                               decfsz   v__pic_temp+2,f
                               goto     l__l188
                               branchhi_clr l__l187
                               branchlo_clr l__l187
                               decfsz   v__pic_temp+1,f
                               goto     l__l187
                               branchhi_clr l__l186
                               branchlo_clr l__l186
                               decfsz   v__pic_temp,f
                               goto     l__l186
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   54 		end loop
                               goto     l__l144
;   55 	end if
l__l148
;   56 	switchPrimerError = false
                               bcf      v__bitbucket, 0 ; switchprimererror
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
; /home/federico/Escritorio/E010/Esclavo.jal
;   82 	i2c_hw_slave_on_error()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  233            i2c_hw_slave_on_state_4()
;  235          else
                               goto     l__l134
l__l143
;  244             i2c_hw_slave_on_state_5()
; /home/federico/Escritorio/E010/Esclavo.jal
;   88 	datoEnviarI2C = 0
                               clrf     v_datoenviari2c
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  244             i2c_hw_slave_on_state_5()
;  245          end if
;  248       else
                               goto     l__l134
l__l141
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   48 	if (switchPrimerError == false) then -- Siempre sucede un primer error,
                               btfsc    v__bitbucket, 0 ; switchprimererror
                               goto     l__l157
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   49 		forever loop	-- por eso entra a la señal de error despues de
l__l153
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   50 			led = on	-- ocurrido ese primer error. 
                               bsf      v__portb_shadow, 3 ; x60
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   50 			led = on	-- ocurrido ese primer error. 
;   51 			_usec_delay(200000) -- 200ms
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    29
                               movwf    v__pic_temp
l__l189
                               movlw    17
                               movwf    v__pic_temp+1
l__l190
                               movlw    161
                               movwf    v__pic_temp+2
l__l191
                               branchhi_clr l__l191
                               branchlo_clr l__l191
                               decfsz   v__pic_temp+2,f
                               goto     l__l191
                               branchhi_clr l__l190
                               branchlo_clr l__l190
                               decfsz   v__pic_temp+1,f
                               goto     l__l190
                               branchhi_clr l__l189
                               branchlo_clr l__l189
                               decfsz   v__pic_temp,f
                               goto     l__l189
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   52 			led = off
                               bcf      v__portb_shadow, 3 ; x61
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   52 			led = off
;   53 			_usec_delay(200000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    29
                               movwf    v__pic_temp
l__l192
                               movlw    17
                               movwf    v__pic_temp+1
l__l193
                               movlw    161
                               movwf    v__pic_temp+2
l__l194
                               branchhi_clr l__l194
                               branchlo_clr l__l194
                               decfsz   v__pic_temp+2,f
                               goto     l__l194
                               branchhi_clr l__l193
                               branchlo_clr l__l193
                               decfsz   v__pic_temp+1,f
                               goto     l__l193
                               branchhi_clr l__l192
                               branchlo_clr l__l192
                               decfsz   v__pic_temp,f
                               goto     l__l192
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
; /home/federico/Escritorio/E010/Esclavo.jal
;   54 		end loop
                               goto     l__l153
;   55 	end if
l__l157
;   56 	switchPrimerError = false
                               bcf      v__bitbucket, 0 ; switchprimererror
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_hw_slave_isr.jal
;  251         i2c_hw_slave_on_error()
;  252       end if
l__l134
;  256       SSPCON1_CKP = 1
                               datalo_clr v_sspcon ; sspcon_ckp
                               bsf      v_sspcon, 4 ; sspcon_ckp
;  259 end procedure
l__l125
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
l__l124
; /home/federico/Escritorio/E010/Esclavo.jal
;   96 for 4 loop		-- Inicialmente parpadea el led.
                               clrf     v__floop1
l__l160
;   97 	led = on
                               bsf      v__portb_shadow, 3 ; x62
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/federico/Escritorio/E010/Esclavo.jal
;   97 	led = on
;   98 	_usec_delay(100000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    173
                               movwf    v__pic_temp
l__l195
                               movlw    230
                               movwf    v__pic_temp+1
l__l196
                               branchhi_clr l__l196
                               branchlo_clr l__l196
                               decfsz   v__pic_temp+1,f
                               goto     l__l196
                               branchhi_clr l__l195
                               branchlo_clr l__l195
                               decfsz   v__pic_temp,f
                               goto     l__l195
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
;   99 	led = off
                               bcf      v__portb_shadow, 3 ; x63
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/federico/Escritorio/E010/Esclavo.jal
;   99 	led = off
;  100 	_usec_delay(100000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    173
                               movwf    v__pic_temp
l__l197
                               movlw    230
                               movwf    v__pic_temp+1
l__l198
                               branchhi_clr l__l198
                               branchlo_clr l__l198
                               decfsz   v__pic_temp+1,f
                               goto     l__l198
                               branchhi_clr l__l197
                               branchlo_clr l__l197
                               decfsz   v__pic_temp,f
                               goto     l__l197
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
;  101 end loop
                               incf     v__floop1,f
                               movlw    4
                               subwf    v__floop1,w
                               btfss    v__status, v__z
                               goto     l__l160
;  103 forever loop -- Espera la interrupcion PIR1_SSPIF
l__l165
;  104 end loop
                               goto     l__l165
                               end
