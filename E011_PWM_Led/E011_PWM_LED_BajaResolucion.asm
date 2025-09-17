; compiler: jal jalv24q2 (compiled Jan 23 2014)

; command line:  /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/compiler/jalv2 -s /home/usuario/Escritorio/ProyectoJAL;/home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib -no-variable-reuse /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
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
v_output                       EQU 0
v__status                      EQU 0x0003  ; _status
v__c                           EQU 0
v__z                           EQU 2
v_t2con                        EQU 0x0012  ; t2con
v_t2con_tmr2on                 EQU 0x0012  ; t2con_tmr2on-->t2con:2
v_ccpr1l                       EQU 0x0015  ; ccpr1l
v_ccp1con                      EQU 0x0017  ; ccp1con
v_adcon0                       EQU 0x001f  ; adcon0
v_trisb                        EQU 0x0086  ; trisb
v_pin_b3_direction             EQU 0x0086  ; pin_b3_direction-->trisb:3
v_osccon                       EQU 0x008f  ; osccon
v_pr2                          EQU 0x0092  ; pr2
v_ansel                        EQU 0x009b  ; ansel
v_cmcon                        EQU 0x009c  ; cmcon
v_adcon1                       EQU 0x009f  ; adcon1
v__pr2_shadow_plus1            EQU 0x002a  ; _pr2_shadow_plus1
v__ccpr1l_shadow               EQU 0x002c  ; _ccpr1l_shadow
v__ccp1con_shadow              EQU 0x002d  ; _ccp1con_shadow
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_loop                    EQU 0x0028  ; _pic_loop
v__pic_multiplier              EQU 0x0020  ; _pic_multiplier-->_pic_state
v__pic_multiplicand            EQU 0x0022  ; _pic_multiplicand-->_pic_state+2
v__pic_mresult                 EQU 0x0024  ; _pic_mresult-->_pic_state+4
v__pic_divisor                 EQU 0x0024  ; _pic_divisor-->_pic_state+4
v__pic_dividend                EQU 0x0020  ; _pic_dividend-->_pic_state
v__pic_quotient                EQU 0x0026  ; _pic_quotient-->_pic_state+6
v__pic_remainder               EQU 0x0022  ; _pic_remainder-->_pic_state+2
v__pic_divaccum                EQU 0x0020  ; _pic_divaccum-->_pic_state
v__pic_state                   EQU 0x0020  ; _pic_state
v_n                            EQU 0x002e  ; n
v___percent_1                  EQU 0x002f  ; pwm1_set_dutycycle_percent:percent
v___steps_8                    EQU 0x0030  ; pwm1_set_dutycycle_percent:steps
v____temp_23                   EQU 0x0032  ; pwm1_set_dutycycle_percent:_temp
v___steps_1                    EQU 0x0038  ; _pwm1_set_dutycycle_highres:steps
v___prescaler_1                EQU 0x003a  ; pwm_max_resolution:prescaler
;   22 include 16f88    
                               org      0
                               branchhi_clr l__main
                               branchlo_clr l__main
                               goto     l__main
l__pic_multiply
                               movlw    16
                               movwf    v__pic_loop
l__l172
                               bcf      v__status, v__c
                               rlf      v__pic_mresult,f
                               rlf      v__pic_mresult+1,f
                               bcf      v__status, v__c
                               rlf      v__pic_multiplier,f
                               rlf      v__pic_multiplier+1,f
                               btfss    v__status, v__c
                               goto     l__l173
                               movf     v__pic_multiplicand+1,w
                               addwf    v__pic_mresult+1,f
                               movf     v__pic_multiplicand,w
                               addwf    v__pic_mresult,f
                               btfsc    v__status, v__c
                               incf     v__pic_mresult+1,f
l__l173
                               decfsz   v__pic_loop,f
                               goto     l__l172
                               return   
l__pic_divide
                               movlw    16
                               movwf    v__pic_loop
                               clrf     v__pic_remainder
                               clrf     v__pic_remainder+1
l__l174
                               bcf      v__status, v__c
                               rlf      v__pic_quotient,f
                               rlf      v__pic_quotient+1,f
                               bcf      v__status, v__c
                               rlf      v__pic_divaccum,f
                               rlf      v__pic_divaccum+1,f
                               rlf      v__pic_divaccum+2,f
                               rlf      v__pic_divaccum+3,f
                               movf     v__pic_remainder+1,w
                               subwf    v__pic_divisor+1,w
                               btfss    v__status, v__z
                               goto     l__l177
                               movf     v__pic_remainder,w
                               subwf    v__pic_divisor,w
l__l177
                               btfsc    v__status, v__z
                               goto     l__l176
                               btfsc    v__status, v__c
                               goto     l__l175
l__l176
                               movf     v__pic_divisor+1,w
                               subwf    v__pic_remainder+1,f
                               movf     v__pic_divisor,w
                               subwf    v__pic_remainder,f
                               btfss    v__status, v__c
                               decf     v__pic_remainder+1,f
                               bsf      v__pic_quotient, 0
l__l175
                               decfsz   v__pic_loop,f
                               goto     l__l174
                               return   
l__main
;   27 OSCCON_IRCF = 7	-- cambiando prescaler a 1(8MHz).
                               movlw    143
                               datalo_set v_osccon
                               andwf    v_osccon,w
                               iorlw    112
                               movwf    v_osccon
;   40 enable_digital_io()
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/16f88.jal
;  765    ANSEL  = 0b0000_0000
                               clrf     v_ansel
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   40 enable_digital_io()
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/16f88.jal
;  787    analog_off()
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   40 enable_digital_io()
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/16f88.jal
;  772    ADCON0 = 0b0000_0000
                               datalo_clr v_adcon0
                               clrf     v_adcon0
;  773    ADCON1 = 0b0000_0000
                               datalo_set v_adcon1
                               clrf     v_adcon1
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   40 enable_digital_io()
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/16f88.jal
;  788    adc_off()
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   40 enable_digital_io()
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/16f88.jal
;  780    CMCON  = 0b0000_0111
                               movlw    7
                               movwf    v_cmcon
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   40 enable_digital_io()
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/16f88.jal
;  789    comparator_off()
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   40 enable_digital_io()
;   42 ccp1Direccion = output 	
                               bcf      v_trisb, 3 ; pin_b3_direction
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/pwm_common.jal
;   31 var volatile word _pr2_shadow_plus1 = 256          -- value(PR2) + 1
                               datalo_clr v__pr2_shadow_plus1
                               clrf     v__pr2_shadow_plus1
                               movlw    1
                               movwf    v__pr2_shadow_plus1+1
;   39 function pwm_get_resolution() return word  is
                               goto     l__l94
;   80 procedure pwm_max_resolution(byte in prescaler) is
l_pwm_max_resolution
                               movwf    v___prescaler_1
;   82    _pr2_shadow_plus1 = 256                         -- select lowest frequency
                               clrf     v__pr2_shadow_plus1
                               movlw    1
                               movwf    v__pr2_shadow_plus1+1
;   83    PR2 = byte(_pr2_shadow_plus1 - 1)               -- set PR2
                               decf     v__pr2_shadow_plus1,w
                               datalo_set v_pr2
                               movwf    v_pr2
;   86    if    (prescaler == 1)  then                    -- highest frequency
                               datalo_clr v___prescaler_1
                               decf     v___prescaler_1,w
                               btfss    v__status, v__z
                               goto     l__l91
;   87       T2CON_T2CKPS = 0b00                          -- 1:1
                               movlw    252
                               andwf    v_t2con,f
;   88       T2CON_TMR2ON = TRUE
                               bsf      v_t2con, 2 ; t2con_tmr2on
;   89    elsif (prescaler == 4)  then                    -- medium frequency
                               return   
l__l91
                               movlw    4
                               subwf    v___prescaler_1,w
                               btfss    v__status, v__z
                               goto     l__l92
;   90       T2CON_T2CKPS = 0b01                          -- 1:4
                               movlw    252
                               andwf    v_t2con,w
                               iorlw    1
                               movwf    v_t2con
;   91       T2CON_TMR2ON = TRUE
                               bsf      v_t2con, 2 ; t2con_tmr2on
;   92    elsif (prescaler == 16) then                    -- lowest frequency
                               return   
l__l92
                               movlw    16
                               subwf    v___prescaler_1,w
                               btfss    v__status, v__z
                               goto     l__l93
;   93       T2CON_T2CKPS = 0b10                          -- 1:16
                               movlw    252
                               andwf    v_t2con,w
                               iorlw    2
                               movwf    v_t2con
;   94       T2CON_TMR2ON = TRUE
                               bsf      v_t2con, 2 ; t2con_tmr2on
;   95    else
                               return   
l__l93
;   96       T2CON_TMR2ON = FALSE                         -- disable Timer2 (= PWM off!)
                               bcf      v_t2con, 2 ; t2con_tmr2on
;   97    end if
l__l90
;   99 end procedure
                               return   
;  142 end procedure
l__l94
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/pwm_ccp1.jal
;   29 var byte   _ccpr1l_shadow  = 0                           -- 8 MSbits of duty cycle
                               clrf     v__ccpr1l_shadow
;   30 var byte   _ccp1con_shadow = 0b0000_0000                 -- shadow
                               clrf     v__ccp1con_shadow
;   41 procedure pwm1_on() is
                               goto     l__l101
l_pwm1_on
;   43    _ccp1con_shadow_ccp1m = 0b1100                  -- set CCP module in PWM mode
                               movlw    240
                               datalo_clr v__ccp1con_shadow
                               andwf    v__ccp1con_shadow,w
                               iorlw    12
                               movwf    v__ccp1con_shadow
;   44    CCPR1L                = _ccpr1l_shadow          -- restore duty cycle
                               movf     v__ccpr1l_shadow,w
                               movwf    v_ccpr1l
;   45    CCP1CON               = _ccp1con_shadow         -- activate CCP module
                               movf     v__ccp1con_shadow,w
                               movwf    v_ccp1con
;   47 end procedure
                               return   
;   54 procedure pwm1_off() is
l_pwm1_off
;   56    _ccp1con_shadow_ccp1m = 0b0000                  -- CCP/PWM off
                               movlw    240
                               andwf    v__ccp1con_shadow,f
;   57    CCP1CON               = _ccp1con_shadow         -- disable CCP module
                               movf     v__ccp1con_shadow,w
                               movwf    v_ccp1con
;   59 end procedure
                               return   
;   74 procedure _pwm1_set_dutycycle_highres(word in steps) is
l__pwm1_set_dutycycle_highres
;   76    if (steps > 1023) then                           -- exceeding upper limit
                               movlw    3
                               subwf    v___steps_1+1,w
                               btfss    v__status, v__z
                               goto     l__l178
                               movlw    255
                               subwf    v___steps_1,w
l__l178
                               btfsc    v__status, v__z
                               goto     l__l110
                               btfss    v__status, v__c
                               goto     l__l110
;   77       steps = 1023                                  -- set to maximum
                               movlw    255
                               movwf    v___steps_1
                               movlw    3
                               movwf    v___steps_1+1
;   78    end if
l__l110
;   79    _ccpr1l_shadow = byte(steps >> 2)
                               bcf      v__status, v__c
                               rrf      v___steps_1+1,w
                               movwf    v__pic_temp+1
                               rrf      v___steps_1,w
                               movwf    v__pic_temp
                               bcf      v__status, v__c
                               rrf      v__pic_temp+1,f
                               rrf      v__pic_temp,f
                               movf     v__pic_temp,w
                               movwf    v__ccpr1l_shadow
;   80    _ccp1con_shadow_dc1b = byte(steps) & 0b11
                               movlw    3
                               andwf    v___steps_1,w
                               movwf    v__pic_temp
                               swapf    v__pic_temp,w
                               movwf    v__pic_temp+1
                               movlw    48
                               andwf    v__pic_temp+1,f
                               movlw    207
                               andwf    v__ccp1con_shadow,w
                               iorwf    v__pic_temp+1,w
                               movwf    v__ccp1con_shadow
;   82    pwm1_on()                                        -- activate PWM
                               goto     l_pwm1_on
;   84 end procedure
;  142 procedure pwm1_set_dutycycle_percent(byte in percent) is
l_pwm1_set_dutycycle_percent
                               movwf    v___percent_1
;  145    if (percent == 0) then                          -- effectively PWM off (output low)
                               movf     v___percent_1,w
                               btfss    v__status, v__z
                               goto     l__l120
;  146      steps = 0
                               clrf     v___steps_8
                               clrf     v___steps_8+1
;  147    elsif (percent >= 100) then                     -- effectively PWM off (output high)
                               goto     l__l119
l__l120
                               movlw    100
                               subwf    v___percent_1,w
                               btfsc    v__status, v__z
                               goto     l__l181
                               btfss    v__status, v__c
                               goto     l__l121
l__l181
;  148      steps = _pr2_shadow_plus1 - 1
                               movf     v__pr2_shadow_plus1+1,w
                               movwf    v___steps_8+1
                               decf     v__pr2_shadow_plus1,w
                               movwf    v___steps_8
                               incf     v___steps_8,w
                               btfsc    v__status, v__z
                               decf     v___steps_8+1,f
;  149    else                                            --
                               goto     l__l119
l__l121
;  150      steps = word(percent) * (_pr2_shadow_plus1 / 4) / 25      -- (factor PR2/100)
                               movf     v___percent_1,w
                               movwf    v____temp_23
                               clrf     v____temp_23+1
                               bcf      v__status, v__c
                               rrf      v__pr2_shadow_plus1+1,w
                               movwf    v____temp_23+3
                               rrf      v__pr2_shadow_plus1,w
                               movwf    v____temp_23+2
                               bcf      v__status, v__c
                               rrf      v____temp_23+3,f
                               rrf      v____temp_23+2,f
                               movf     v____temp_23,w
                               movwf    v__pic_multiplier
                               movf     v____temp_23+1,w
                               movwf    v__pic_multiplier+1
                               movf     v____temp_23+2,w
                               movwf    v__pic_multiplicand
                               movf     v____temp_23+3,w
                               movwf    v__pic_multiplicand+1
                               call     l__pic_multiply
                               datalo_clr v__pic_mresult
                               movf     v__pic_mresult,w
                               movwf    v____temp_23+4
                               movf     v__pic_mresult+1,w
                               movwf    v____temp_23+5
                               movlw    25
                               movwf    v__pic_divisor
                               clrf     v__pic_divisor+1
                               movf     v____temp_23+4,w
                               movwf    v__pic_dividend
                               movf     v____temp_23+5,w
                               movwf    v__pic_dividend+1
                               call     l__pic_divide
                               datalo_clr v__pic_quotient
                               movf     v__pic_quotient,w
                               movwf    v___steps_8
                               movf     v__pic_quotient+1,w
                               movwf    v___steps_8+1
;  151    end if
l__l119
;  152    _pwm1_set_dutycycle_highres(steps << 2)
                               bcf      v__status, v__c
                               rlf      v___steps_8,w
                               movwf    v____temp_23
                               rlf      v___steps_8+1,w
                               movwf    v____temp_23+1
                               bcf      v__status, v__c
                               rlf      v____temp_23,f
                               rlf      v____temp_23+1,f
                               movf     v____temp_23,w
                               movwf    v___steps_1
                               movf     v____temp_23+1,w
                               movwf    v___steps_1+1
                               goto     l__pwm1_set_dutycycle_highres
;  154 end procedure
; /home/usuario/Escritorio/jallib-pack-bee-jalv24q2-20140713/lib/pwm_hardware.jal
;   56 end if
l__l101
; /home/usuario/Escritorio/ProyectoJAL/E011_PWM_LED_BajaResolucion.jal
;   44 pwm_max_resolution(1) ;Resolucion del canal, es decir una sola frecuencia. (creo)
                               movlw    1
                               call     l_pwm_max_resolution
;   45 pwm1_on() ;Activacion del canal 1 de pwm.
                               call     l_pwm1_on
;   47 forever loop
l__l142
;   49 	n = 0
                               datalo_clr v_n
                               clrf     v_n
;   51 	while n < 100 loop
l__l144
                               movlw    100
                               subwf    v_n,w
                               btfsc    v__status, v__z
                               goto     l__l145
                               btfsc    v__status, v__c
                               goto     l__l145
;   52 		pwm1_set_dutycycle_percent(n) ;cambiando el ciclo util.
                               movf     v_n,w
                               call     l_pwm1_set_dutycycle_percent
;   53 		_usec_delay(10_000) ;10ms.
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    147
                               movwf    v__pic_temp
l__l184
                               movlw    26
                               movwf    v__pic_temp+1
l__l185
                               branchhi_clr l__l185
                               branchlo_clr l__l185
                               decfsz   v__pic_temp+1,f
                               goto     l__l185
                               branchhi_clr l__l184
                               branchlo_clr l__l184
                               decfsz   v__pic_temp,f
                               goto     l__l184
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
;   54 		n = n + 1
                               incf     v_n,f
;   55 	end loop
                               goto     l__l144
l__l145
;   57 	while n > 0 loop
l__l147
                               movf     v_n,w
                               btfsc    v__status, v__z
                               goto     l__l148
;   58 		pwm1_set_dutycycle_percent(n)
                               movf     v_n,w
                               call     l_pwm1_set_dutycycle_percent
;   59 		_usec_delay(10_000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    147
                               movwf    v__pic_temp
l__l186
                               movlw    26
                               movwf    v__pic_temp+1
l__l187
                               branchhi_clr l__l187
                               branchlo_clr l__l187
                               decfsz   v__pic_temp+1,f
                               goto     l__l187
                               branchhi_clr l__l186
                               branchlo_clr l__l186
                               decfsz   v__pic_temp,f
                               goto     l__l186
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
;   60 		n = n - 1
                               decf     v_n,f
;   61 	end loop
                               goto     l__l147
l__l148
;   63 	_usec_delay(500_000) ;Dura apagado durante 500ms.
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    23
                               movwf    v__pic_temp
l__l188
                               movlw    247
                               movwf    v__pic_temp+1
l__l189
                               movlw    34
                               movwf    v__pic_temp+2
l__l190
                               branchhi_clr l__l190
                               branchlo_clr l__l190
                               decfsz   v__pic_temp+2,f
                               goto     l__l190
                               branchhi_clr l__l189
                               branchlo_clr l__l189
                               decfsz   v__pic_temp+1,f
                               goto     l__l189
                               branchhi_clr l__l188
                               branchlo_clr l__l188
                               decfsz   v__pic_temp,f
                               goto     l__l188
                               nop      
                               nop      
                               nop      
;   64 	pwm1_off() ;Al parecer, cuando se desactiva el pwm, el led se enciende totalmente.
                               call     l_pwm1_off
;   65 	_usec_delay(500_000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    23
                               movwf    v__pic_temp
l__l191
                               movlw    247
                               movwf    v__pic_temp+1
l__l192
                               movlw    34
                               movwf    v__pic_temp+2
l__l193
                               branchhi_clr l__l193
                               branchlo_clr l__l193
                               decfsz   v__pic_temp+2,f
                               goto     l__l193
                               branchhi_clr l__l192
                               branchlo_clr l__l192
                               decfsz   v__pic_temp+1,f
                               goto     l__l192
                               branchhi_clr l__l191
                               branchlo_clr l__l191
                               decfsz   v__pic_temp,f
                               goto     l__l191
                               nop      
                               nop      
                               nop      
;   66 	pwm1_on()
                               call     l_pwm1_on
;   67 end loop
                               goto     l__l142
                               end
