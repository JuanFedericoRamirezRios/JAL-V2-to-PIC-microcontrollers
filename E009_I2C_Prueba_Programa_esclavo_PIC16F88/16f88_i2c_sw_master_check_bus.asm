; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  /jallib-pack-bee-2.4p-20130602/compiler/jalv2 -s /jallib-pack-bee-2.4p-20130602/lib -no-variable-reuse /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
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
v_high                         EQU 1
v_low                          EQU 0
v_on                           EQU 1
v_off                          EQU 0
v_output                       EQU 0
v__ind                         EQU 0x0000  ; _ind
v__status                      EQU 0x0003  ; _status
v__z                           EQU 2
v__c                           EQU 0
v__fsr                         EQU 0x0004  ; _fsr
v__portb                       EQU 0x0006  ; _portb
v__portb_shadow                EQU 0x007c  ; _portb_shadow
v_pin_b4                       EQU 0x0006  ; pin_b4-->_portb:4
v_pin_b1                       EQU 0x0006  ; pin_b1-->_portb:1
v_adcon0                       EQU 0x001f  ; adcon0
v_trisb                        EQU 0x0086  ; trisb
v_trisb_trisb4                 EQU 0x0086  ; trisb_trisb4-->trisb:4
v_trisb_trisb3                 EQU 0x0086  ; trisb_trisb3-->trisb:3
v_trisb_trisb1                 EQU 0x0086  ; trisb_trisb1-->trisb:1
v_ansel                        EQU 0x009b  ; ansel
v_cmcon                        EQU 0x009c  ; cmcon
v_adcon1                       EQU 0x009f  ; adcon1
v__floop1                      EQU 0x0025  ; _floop1
v_i2c_tx_buffer                EQU 0x0026  ; i2c_tx_buffer
v_i2c_rx_buffer                EQU 0x0028  ; i2c_rx_buffer
v_icaddress                    EQU 0x0029  ; icaddress
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_sign                    EQU 0x0024  ; _pic_sign
v__pic_state                   EQU 0x0020  ; _pic_state
v___x_54                       EQU 0x007c  ; x-->_portb_shadow:3
v___x_55                       EQU 0x007c  ; x-->_portb_shadow:3
v___i2c_address_1              EQU 0x002c  ; i2c_send_receive:i2c_address
v___i2c_tx_count_1             EQU 0x002d  ; i2c_send_receive:i2c_tx_count
v___i2c_rx_count_1             EQU 0x002e  ; i2c_send_receive:i2c_rx_count
v_i                            EQU 0x002f  ; i2c_send_receive:i
v___r_1                        EQU 0x0031  ; i2c_send_receive:r-->_bitbucket3:0
v__btemp17                     EQU 0x0031  ; i2c_send_receive:_btemp17-->_bitbucket3:1
v__btemp18                     EQU 0x0031  ; i2c_send_receive:_btemp18-->_bitbucket3:2
v__btemp19                     EQU 0x0031  ; i2c_send_receive:_btemp19-->_bitbucket3:3
v____temp_20                   EQU 0x0030  ; i2c_send_receive:_temp
v____bitbucket_3               EQU 0x0031  ; i2c_send_receive:_bitbucket
v__floop13                     EQU 0x0034  ; i2c_send_receive:_floop13
v__btemp23                     EQU 0x0031  ; i2c_send_receive:_btemp23-->_bitbucket3:7
v__btemp29                     EQU 0x0031  ; i2c_send_receive:_btemp29-->_bitbucket3:13
v__floop14                     EQU 0x0035  ; i2c_send_receive:_floop14
v___ack_1                      EQU 0x0038  ; i2c_receive_byte:ack-->_bitbucket4:0
v_ret                          EQU 0x0036  ; i2c_receive_byte:ret
v___b_1                        EQU 0x0036  ; i2c_receive_byte:b-->ret:0
v__floop12                     EQU 0x0037  ; i2c_receive_byte:_floop12
v____bitbucket_4               EQU 0x0038  ; i2c_receive_byte:_bitbucket
v___x_61                       EQU 0x0039  ; i2c_transmit_byte:x
v_b                            EQU 0x0039  ; i2c_transmit_byte:b-->x61:7
v_r                            EQU 0x003b  ; i2c_transmit_byte:r-->_bitbucket5:0
v__floop11                     EQU 0x003a  ; i2c_transmit_byte:_floop11
v____bitbucket_5               EQU 0x003b  ; i2c_transmit_byte:_bitbucket
v__floop10                     EQU 0x003c  ; i2c_initialize:_floop10
v___x_58                       EQU 0x007c  ; i2c_initialize:x-->_portb_shadow:4
v___x_59                       EQU 0x007c  ; i2c_initialize:x-->_portb_shadow:1
v___x_63                       EQU 0x003d  ; _i2c_bit_out:x-->_bitbucket10:0
v____bitbucket_10              EQU 0x003d  ; _i2c_bit_out:_bitbucket
v___x_65                       EQU 0x003e  ; _i2c_bit_in:x-->_bitbucket11:0
v____bitbucket_11              EQU 0x003e  ; _i2c_bit_in:_bitbucket
;   26 include 16f88
                               org      0
l__main
;   46 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  684    ANSEL  = 0b0000_0000       -- digital I/O
                               datalo_set v_ansel
                               clrf     v_ansel
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   46 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  706    analog_off()
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   46 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  691    ADCON0 = 0b0000_0000         -- disable ADC
                               datalo_clr v_adcon0
                               clrf     v_adcon0
;  692    ADCON1 = 0b0000_0000
                               datalo_set v_adcon1
                               clrf     v_adcon1
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   46 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  707    adc_off()
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   46 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  699    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   46 enable_digital_io()
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  708    comparator_off()
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   46 enable_digital_io()
;   55 led_direction = output
                               bcf      v_trisb, 3 ; trisb_trisb3
;   56 for 8 loop
                               datalo_clr v__floop1
                               clrf     v__floop1
l__l86
;   57    led = on
                               bsf      v__portb_shadow, 3 ; x54
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   57    led = on
;   58    _usec_delay(250000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    167
                               movwf    v__pic_temp
l__l260
                               movlw    9
                               movwf    v__pic_temp+1
l__l261
                               movlw    165
                               movwf    v__pic_temp+2
l__l262
                               branchhi_clr l__l262
                               branchlo_clr l__l262
                               decfsz   v__pic_temp+2,f
                               goto     l__l262
                               branchhi_clr l__l261
                               branchlo_clr l__l261
                               decfsz   v__pic_temp+1,f
                               goto     l__l261
                               branchhi_clr l__l260
                               branchlo_clr l__l260
                               decfsz   v__pic_temp,f
                               goto     l__l260
                               nop      
                               nop      
;   59    led = off
                               bcf      v__portb_shadow, 3 ; x55
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  281    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   59    led = off
;   60    _usec_delay(250000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    167
                               movwf    v__pic_temp
l__l263
                               movlw    9
                               movwf    v__pic_temp+1
l__l264
                               movlw    165
                               movwf    v__pic_temp+2
l__l265
                               branchhi_clr l__l265
                               branchlo_clr l__l265
                               decfsz   v__pic_temp+2,f
                               goto     l__l265
                               branchhi_clr l__l264
                               branchlo_clr l__l264
                               decfsz   v__pic_temp+1,f
                               goto     l__l264
                               branchhi_clr l__l263
                               branchlo_clr l__l263
                               decfsz   v__pic_temp,f
                               goto     l__l263
                               nop      
                               nop      
;   61 end loop
                               incf     v__floop1,f
                               movlw    8
                               subwf    v__floop1,w
                               btfss    v__status, v__z
                               goto     l__l86
; /jallib-pack-bee-2.4p-20130602/lib/delay.jal
;   26 procedure delay_1us() is
                               goto     l__l142
; /jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;   42 procedure i2c_initialize() is
l_i2c_initialize
;   43    i2c_scl              = low
                               bcf      v__portb_shadow, 4 ; x58
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  271    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;   43    i2c_scl              = low
;   44    i2c_sda              = low
                               bcf      v__portb_shadow, 1 ; x59
; /jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  302    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;   44    i2c_sda              = low
;   45    i2c_scl_direction    = high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;   46    i2c_sda_direction    = high
                               bsf      v_trisb, 1 ; trisb_trisb1
;   53    i2c_start()
                               call     l_i2c_start
;   54    for 9 loop
                               datalo_clr v__floop10
                               clrf     v__floop10
l__l154
;   55       _i2c_bit_out(1);
                               bsf      v____bitbucket_10, 0 ; x63
                               call     l__i2c_bit_out
;   56    end loop
                               datalo_clr v__floop10
                               incf     v__floop10,f
                               movlw    9
                               subwf    v__floop10,w
                               btfss    v__status, v__z
                               goto     l__l154
;   57    i2c_start()
                               call     l_i2c_start
;   58    i2c_stop()
                               goto     l_i2c_stop
;   60 end procedure
;   66 procedure i2c_start() is   
l_i2c_start
;   70    _i2c_wait()
                               call     l__i2c_wait
;   71    i2c_sda_direction = high       -- data high
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
;   72    _i2c_wait() 
                               call     l__i2c_wait
;   73    i2c_scl_direction = high       -- clock high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;   74    _i2c_wait()
                               call     l__i2c_wait
;   85       while i2c_scl == low loop 
l__l159
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;   86       end loop                     -- wait for slow slave
                               goto     l__l159
l__l160
;   89    i2c_sda_direction = low        -- data low
                               datalo_set v_trisb ; trisb_trisb1
                               bcf      v_trisb, 1 ; trisb_trisb1
;   90    _i2c_wait()
                               call     l__i2c_wait
;   91    i2c_scl_direction = low        -- clock low
                               datalo_set v_trisb ; trisb_trisb4
                               bcf      v_trisb, 4 ; trisb_trisb4
;   92    _i2c_wait()
                               goto     l__i2c_wait
;   93 end procedure
;  102 procedure i2c_restart() is       
l_i2c_restart
;  105    i2c_start()
                               goto     l_i2c_start
;  106 end procedure
;  112 procedure i2c_stop() is
l_i2c_stop
;  116    _i2c_wait()
                               call     l__i2c_wait
;  117    i2c_sda_direction   = low        -- data low
                               datalo_set v_trisb ; trisb_trisb1
                               bcf      v_trisb, 1 ; trisb_trisb1
;  118    _i2c_wait()
                               call     l__i2c_wait
;  119    i2c_scl_direction   = low        -- clock low
                               datalo_set v_trisb ; trisb_trisb4
                               bcf      v_trisb, 4 ; trisb_trisb4
;  120    _i2c_wait()
                               call     l__i2c_wait
;  121    i2c_scl_direction   = high       -- clock high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;  122    _i2c_wait()       
                               call     l__i2c_wait
;  133       while i2c_scl == low loop 
l__l167
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  134       end loop                     -- wait for slow slave
                               goto     l__l167
l__l168
;  137    i2c_sda_direction   = high       -- data high    
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
;  138    _i2c_wait()
                               goto     l__i2c_wait
;  139 end procedure
;  146 function i2c_transmit_byte( byte in x ) return bit is
l_i2c_transmit_byte
                               movwf    v___x_61
;  155    for 8 loop
                               clrf     v__floop11
l__l173
;  156       _i2c_bit_out( b )
                               bcf      v____bitbucket_10, 0 ; x63
                               btfsc    v___x_61, 7 ; b
                               bsf      v____bitbucket_10, 0 ; x63
                               call     l__i2c_bit_out
;  157       x = x << 1   
                               bcf      v__status, v__c
                               datalo_clr v___x_61
                               rlf      v___x_61,f
;  158    end loop
                               incf     v__floop11,f
                               movlw    8
                               subwf    v__floop11,w
                               btfss    v__status, v__z
                               goto     l__l173
;  162    _i2c_wait()
                               call     l__i2c_wait
;  163    i2c_sda_direction    = high       -- data open
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
;  164    _i2c_wait()
                               call     l__i2c_wait
;  165    i2c_scl_direction    = high       -- clock high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;  166    _i2c_wait()               
                               call     l__i2c_wait
;  177       while i2c_scl == low loop 
l__l177
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  178       end loop                     -- wait for slow slave
                               goto     l__l177
l__l178
;  182    r = ! i2c_sda
                               btfss    v__portb, 1 ; pin_b1
                               goto     l__l267
                               bcf      v____bitbucket_5, 0 ; r
                               goto     l__l266
l__l267
                               bsf      v____bitbucket_5, 0 ; r
l__l266
;  183    _i2c_wait() 
                               call     l__i2c_wait
;  184    i2c_scl_direction    = low        -- clock low
                               datalo_set v_trisb ; trisb_trisb4
                               bcf      v_trisb, 4 ; trisb_trisb4
;  185    _i2c_wait()
                               call     l__i2c_wait
;  187    return r -- true = okay, false = no ack received
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               btfsc    v____bitbucket_5, 0 ; r
                               bsf      v__pic_temp, 0 ; _pic_temp
;  188 end function
                               return   
;  200 function i2c_receive_byte(bit in ack) return byte is
l_i2c_receive_byte
;  204    for 8 loop 
                               clrf     v__floop12
l__l182
;  205       ret = ret << 1
                               bcf      v__status, v__c
                               rlf      v_ret,f
;  206       _i2c_bit_in( b )
                               call     l__i2c_bit_in
                               datalo_clr v_ret ; b1
                               bcf      v_ret, 0 ; b1
                               btfsc    v____bitbucket_11, 0 ; x65
                               bsf      v_ret, 0 ; b1
;  207    end loop
                               incf     v__floop12,f
                               movlw    8
                               subwf    v__floop12,w
                               btfss    v__status, v__z
                               goto     l__l182
;  209    if (ack) then
                               btfss    v____bitbucket_4, 0 ; ack1
                               goto     l__l186
;  210       _i2c_bit_out( low ) -- ack
                               bcf      v____bitbucket_10, 0 ; x63
                               call     l__i2c_bit_out
;  211    else
                               goto     l__l185
l__l186
;  212       _i2c_bit_out( high ) -- nack
                               bsf      v____bitbucket_10, 0 ; x63
                               call     l__i2c_bit_out
;  213    end if
l__l185
;  220    return ret
                               datalo_clr v_ret
                               movf     v_ret,w
;  222 end function
                               return   
;  238 procedure  _i2c_wait() is
l__i2c_wait
;  246       delay_2us()
; /jallib-pack-bee-2.4p-20130602/lib/delay.jal
;   34   _usec_delay(2)
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
; /jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;  246       delay_2us()
;  254 end procedure
                               return   
;  260 procedure _i2c_bit_out(bit in x) is
l__i2c_bit_out
;  262    i2c_sda_direction   = x          -- high data bit
                               btfsc    v____bitbucket_10, 0 ; x63
                               goto     l__l268
                               datalo_set v_trisb ; trisb_trisb1
                               bcf      v_trisb, 1 ; trisb_trisb1
                               goto     l__l269
l__l268
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
l__l269
;  263    _i2c_wait()
                               call     l__i2c_wait
;  264    i2c_scl_direction  = high        -- clock high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;  275       while i2c_scl == low loop 
l__l192
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  276       end loop                     -- wait for slow slave
                               goto     l__l192
l__l193
;  279    _i2c_wait()
                               call     l__i2c_wait
;  280    i2c_scl_direction  = low         -- clock low
                               datalo_set v_trisb ; trisb_trisb4
                               bcf      v_trisb, 4 ; trisb_trisb4
;  281    _i2c_wait()
                               goto     l__i2c_wait
;  283 end procedure
;  289 procedure _i2c_bit_in(bit out x) is
l__i2c_bit_in
;  291    i2c_sda_direction   = high -- data open
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
;  292    _i2c_wait()
                               call     l__i2c_wait
;  293    i2c_scl_direction  = high  -- clock high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;  304       while i2c_scl == low loop 
l__l196
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  305       end loop                     -- wait for slow slave
                               goto     l__l196
l__l197
;  308    _i2c_wait()
                               call     l__i2c_wait
;  309    x = i2c_sda                -- sample data
                               datalo_clr v____bitbucket_11 ; x65
                               bcf      v____bitbucket_11, 0 ; x65
                               btfsc    v__portb, 1 ; pin_b1
                               bsf      v____bitbucket_11, 0 ; x65
;  310    _i2c_wait()
                               call     l__i2c_wait
;  311    i2c_scl_direction  = low   -- clock low
                               datalo_set v_trisb ; trisb_trisb4
                               bcf      v_trisb, 4 ; trisb_trisb4
;  312    _i2c_wait()
                               goto     l__i2c_wait
;  313 end procedure
l__l142
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   77 i2c_initialize()
                               call     l_i2c_initialize
; /jallib-pack-bee-2.4p-20130602/lib/i2c_level1.jal
;   26 end if
                               goto     l__l228
;   36 function i2c_send_receive(byte in i2c_address, byte in i2c_tx_count, byte in i2c_rx_count) return bit is
l_i2c_send_receive
                               movwf    v___i2c_address_1
;   38    var bit r = true -- okay
                               bsf      v____bitbucket_3, 0 ; r1
;   40    if ((i2c_tx_count == 0) & (i2c_rx_count == 0)) then return false end if   
                               movf     v___i2c_tx_count_1,w
                               bsf      v____bitbucket_3, 1 ; _btemp17
                               btfss    v__status, v__z
                               bcf      v____bitbucket_3, 1 ; _btemp17
                               movf     v___i2c_rx_count_1,w
                               bsf      v____bitbucket_3, 2 ; _btemp18
                               btfss    v__status, v__z
                               bcf      v____bitbucket_3, 2 ; _btemp18
                               bsf      v____bitbucket_3, 3 ; _btemp19
                               btfsc    v____bitbucket_3, 1 ; _btemp17
                               btfss    v____bitbucket_3, 2 ; _btemp18
                               bcf      v____bitbucket_3, 3 ; _btemp19
                               btfss    v____bitbucket_3, 3 ; _btemp19
                               goto     l__l205
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l205
;   42    i2c_start()
                               call     l_i2c_start
;   44    if (i2c_tx_count > 0) then
                               datalo_clr v___i2c_tx_count_1
                               movf     v___i2c_tx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l207
;   45       r = i2c_transmit_byte(i2c_address & 0xFE) 
                               movlw    254
                               andwf    v___i2c_address_1,w
                               movwf    v____temp_20
                               movf     v____temp_20,w
                               call     l_i2c_transmit_byte
                               datalo_clr v____bitbucket_3 ; r1
                               bcf      v____bitbucket_3, 0 ; r1
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v____bitbucket_3, 0 ; r1
;   46       if (r == false) then i2c_stop() return false end if     
                               btfsc    v____bitbucket_3, 0 ; r1
                               goto     l__l209
                               call     l_i2c_stop
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l209
;   49       for i2c_tx_count using i loop
                               movf     v___i2c_tx_count_1,w
                               movwf    v__floop13
                               clrf     v_i
                               goto     l__l211
l__l210
;   50          r = r & i2c_transmit_byte(i2c_tx_buffer[i]) 
                               movlw    v_i2c_tx_buffer
                               addwf    v_i,w
                               movwf    v__fsr
                               irp_clr  
                               movf     v__ind,w
                               call     l_i2c_transmit_byte
                               datalo_clr v____bitbucket_3 ; _btemp23
                               bcf      v____bitbucket_3, 7 ; _btemp23
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v____bitbucket_3, 7 ; _btemp23
                               btfss    v____bitbucket_3, 7 ; _btemp23
                               bcf      v____bitbucket_3, 0 ; r1
;   51          if (r == false) then i2c_stop() return false end if
                               btfsc    v____bitbucket_3, 0 ; r1
                               goto     l__l214
                               call     l_i2c_stop
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l214
;   52       end loop 
                               incf     v_i,f
l__l211
                               movf     v_i,w
                               subwf    v__floop13,w
                               btfss    v__status, v__z
                               goto     l__l210
;   55       if (i2c_rx_count > 0) then
                               movf     v___i2c_rx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l206
;   58          i2c_restart()
                               call     l_i2c_start
;   59       end if
;   60    end if
l__l207
l__l206
;   62    if (i2c_rx_count > 0) then
                               datalo_clr v___i2c_rx_count_1
                               movf     v___i2c_rx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l218
;   63       r = r & i2c_transmit_byte(i2c_address | 0x01) 
                               movlw    1
                               iorwf    v___i2c_address_1,w
                               movwf    v____temp_20
                               movf     v____temp_20,w
                               call     l_i2c_transmit_byte
                               datalo_clr v____bitbucket_3+1 ; _btemp29
                               bcf      v____bitbucket_3+1, 5 ; _btemp29
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v____bitbucket_3+1, 5 ; _btemp29
                               btfss    v____bitbucket_3+1, 5 ; _btemp29
                               bcf      v____bitbucket_3, 0 ; r1
;   64       if (r == false) then i2c_stop() return false end if
                               btfsc    v____bitbucket_3, 0 ; r1
                               goto     l__l220
                               call     l_i2c_stop
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l220
;   66       if (i2c_rx_count > 1) then
                               movlw    1
                               subwf    v___i2c_rx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l222
                               btfss    v__status, v__c
                               goto     l__l222
;   67          for (i2c_rx_count-1) using i loop
                               decf     v___i2c_rx_count_1,w
                               movwf    v__floop14
                               clrf     v_i
                               goto     l__l224
l__l223
;   68             i2c_rx_buffer[i] = i2c_receive_byte(true)
                               bsf      v____bitbucket_4, 0 ; ack1
                               call     l_i2c_receive_byte
                               datalo_clr v__pic_sign
                               movwf    v__pic_sign
                               movlw    v_i2c_rx_buffer
                               addwf    v_i,w
                               movwf    v__fsr
                               irp_clr  
                               movf     v__pic_sign,w
                               movwf    v__ind
;   69          end loop
                               incf     v_i,f
l__l224
                               movf     v_i,w
                               subwf    v__floop14,w
                               btfss    v__status, v__z
                               goto     l__l223
;   70       end if
l__l222
;   73       i2c_rx_buffer[i2c_rx_count-1] = i2c_receive_byte(false)
                               decf     v___i2c_rx_count_1,w
                               movwf    v____temp_20
                               bcf      v____bitbucket_4, 0 ; ack1
                               call     l_i2c_receive_byte
                               datalo_clr v__pic_sign
                               movwf    v__pic_sign
                               movlw    v_i2c_rx_buffer
                               addwf    v____temp_20,w
                               movwf    v__fsr
                               irp_clr  
                               movf     v__pic_sign,w
                               movwf    v__ind
;   74    end if
l__l218
;   77    i2c_stop()
                               call     l_i2c_stop
;   79    return true;   // signal succes
                               datalo_clr v__pic_temp ; _pic_temp
                               bsf      v__pic_temp, 0 ; _pic_temp
;   81 end function
l__l203
                               return   
;  107 end if -- conditional compile 
l__l228
; /home/usuario/Escritorio/E009_I2C_Prueba_Programa_esclavo_PIC16F88/16f88_i2c_sw_master_check_bus.jal
;   82 var byte icaddress = 0x1F	-- slave address, can be anything
                               movlw    31
                               datalo_clr v_icaddress
                               movwf    v_icaddress
;   87 i2c_tx_buffer[0] = "."
                               movlw    46
                               movwf    v_i2c_tx_buffer
;   88 var bit _trash = i2c_send_receive(icaddress, 1, 1)
                               movlw    1
                               movwf    v___i2c_tx_count_1
                               movlw    1
                               movwf    v___i2c_rx_count_1
                               movf     v_icaddress,w
                               call     l_i2c_send_receive
;   90 forever loop
l__l232
;   92 end loop
                               goto     l__l232
                               end
