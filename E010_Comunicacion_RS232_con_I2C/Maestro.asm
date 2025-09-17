; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/compiler/jalv2 -s /home/federico/Escritorio/E010;/usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib -no-variable-reuse /home/federico/Escritorio/E010/Maestro.jal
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
v_high                         EQU 1
v_low                          EQU 0
v_enabled                      EQU 1
v_input                        EQU 1
v__ind                         EQU 0x0000  ; _ind
v__status                      EQU 0x0003  ; _status
v__z                           EQU 2
v__c                           EQU 0
v__fsr                         EQU 0x0004  ; _fsr
v__portb                       EQU 0x0006  ; _portb
v__portb_shadow                EQU 0x007c  ; _portb_shadow
v_pin_b4                       EQU 0x0006  ; pin_b4-->_portb:4
v_pin_b1                       EQU 0x0006  ; pin_b1-->_portb:1
v_pir1                         EQU 0x000c  ; pir1
v_pir1_rcif                    EQU 0x000c  ; pir1_rcif-->pir1:5
v_pir1_txif                    EQU 0x000c  ; pir1_txif-->pir1:4
v_rcsta                        EQU 0x0018  ; rcsta
v_rcsta_spen                   EQU 0x0018  ; rcsta_spen-->rcsta:7
v_rcsta_cren                   EQU 0x0018  ; rcsta_cren-->rcsta:4
v_rcsta_oerr                   EQU 0x0018  ; rcsta_oerr-->rcsta:1
v_txreg                        EQU 0x0019  ; txreg
v_rcreg                        EQU 0x001a  ; rcreg
v_adcon0                       EQU 0x001f  ; adcon0
v_trisb                        EQU 0x0086  ; trisb
v_trisb_trisb5                 EQU 0x0086  ; trisb_trisb5-->trisb:5
v_trisb_trisb4                 EQU 0x0086  ; trisb_trisb4-->trisb:4
v_trisb_trisb2                 EQU 0x0086  ; trisb_trisb2-->trisb:2
v_trisb_trisb1                 EQU 0x0086  ; trisb_trisb1-->trisb:1
v_pie1                         EQU 0x008c  ; pie1
v_pie1_rcie                    EQU 0x008c  ; pie1_rcie-->pie1:5
v_pie1_txie                    EQU 0x008c  ; pie1_txie-->pie1:4
v_osccon                       EQU 0x008f  ; osccon
v_txsta                        EQU 0x0098  ; txsta
v_txsta_txen                   EQU 0x0098  ; txsta_txen-->txsta:5
v_txsta_brgh                   EQU 0x0098  ; txsta_brgh-->txsta:2
v_spbrg                        EQU 0x0099  ; spbrg
v_ansel                        EQU 0x009b  ; ansel
v_cmcon                        EQU 0x009c  ; cmcon
v_adcon1                       EQU 0x009f  ; adcon1
v_i2c_tx_buffer                EQU 0x0023  ; i2c_tx_buffer
v_i2c_rx_buffer                EQU 0x0024  ; i2c_rx_buffer
v_caracterrecibidoordenador    EQU 0x0025  ; caracterrecibidoordenador
v_caracterrecibidoi2c          EQU 0x0026  ; caracterrecibidoi2c
v_direccionesclavo             EQU 0x0027  ; direccionesclavo
v__bitbucket                   EQU 0x0028  ; _bitbucket
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_sign                    EQU 0x0022  ; _pic_sign
v__pic_state                   EQU 0x0020  ; _pic_state
v__btemp41                     EQU 0x0028  ; _btemp41-->_bitbucket:0
v___data_7                     EQU 0x0029  ; serial_hw_read:data
v__btemp38                     EQU 0x002a  ; serial_hw_read:_btemp38-->_bitbucket5:0
v____bitbucket_5               EQU 0x002a  ; serial_hw_read:_bitbucket
v___data_3                     EQU 0       ; serial_hw_write_word(): data
v___data_1                     EQU 0x002b  ; serial_hw_write:data
v_usart_div                    EQU 51      ; _calculate_and_set_baudrate(): usart_div
v___i2c_address_1              EQU 0x002d  ; i2c_send_receive:i2c_address
v___i2c_tx_count_1             EQU 0x002e  ; i2c_send_receive:i2c_tx_count
v___i2c_rx_count_1             EQU 0x002f  ; i2c_send_receive:i2c_rx_count
v_i                            EQU 0x0030  ; i2c_send_receive:i
v___r_1                        EQU 0x0032  ; i2c_send_receive:r-->_bitbucket14:0
v__btemp16                     EQU 0x0032  ; i2c_send_receive:_btemp16-->_bitbucket14:1
v__btemp17                     EQU 0x0032  ; i2c_send_receive:_btemp17-->_bitbucket14:2
v__btemp18                     EQU 0x0032  ; i2c_send_receive:_btemp18-->_bitbucket14:3
v____temp_20                   EQU 0x0031  ; i2c_send_receive:_temp
v____bitbucket_14              EQU 0x0032  ; i2c_send_receive:_bitbucket
v__floop12                     EQU 0x0035  ; i2c_send_receive:_floop12
v__btemp22                     EQU 0x0032  ; i2c_send_receive:_btemp22-->_bitbucket14:7
v__btemp28                     EQU 0x0032  ; i2c_send_receive:_btemp28-->_bitbucket14:13
v__floop13                     EQU 0x0036  ; i2c_send_receive:_floop13
v___ack_1                      EQU 0x0039  ; i2c_receive_byte:ack-->_bitbucket15:0
v_ret                          EQU 0x0037  ; i2c_receive_byte:ret
v___b_1                        EQU 0x0037  ; i2c_receive_byte:b-->ret:0
v__floop11                     EQU 0x0038  ; i2c_receive_byte:_floop11
v____bitbucket_15              EQU 0x0039  ; i2c_receive_byte:_bitbucket
v___x_59                       EQU 0x003a  ; i2c_transmit_byte:x
v_b                            EQU 0x003a  ; i2c_transmit_byte:b-->x59:7
v_r                            EQU 0x003c  ; i2c_transmit_byte:r-->_bitbucket16:0
v__floop10                     EQU 0x003b  ; i2c_transmit_byte:_floop10
v____bitbucket_16              EQU 0x003c  ; i2c_transmit_byte:_bitbucket
v__floop9                      EQU 0x003d  ; i2c_initialize:_floop9
v___x_56                       EQU 0x007c  ; i2c_initialize:x-->_portb_shadow:4
v___x_57                       EQU 0x007c  ; i2c_initialize:x-->_portb_shadow:1
v___x_61                       EQU 0x003e  ; _i2c_bit_out:x-->_bitbucket21:0
v____bitbucket_21              EQU 0x003e  ; _i2c_bit_out:_bitbucket
v___x_63                       EQU 0x003f  ; _i2c_bit_in:x-->_bitbucket22:0
v____bitbucket_22              EQU 0x003f  ; _i2c_bit_in:_bitbucket
;   20 include 16f88
                               org      0
l__main
;   27 OSCCON_IRCF = 7		-- Prescaler para el oscilador interno (8 MHz)
                               movlw    143
                               datalo_set v_osccon
                               andwf    v_osccon,w
                               iorlw    112
                               movwf    v_osccon
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  684    ANSEL  = 0b0000_0000       -- digital I/O
                               clrf     v_ansel
; /home/federico/Escritorio/E010/Maestro.jal
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  706    analog_off()
; /home/federico/Escritorio/E010/Maestro.jal
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  691    ADCON0 = 0b0000_0000         -- disable ADC
                               datalo_clr v_adcon0
                               clrf     v_adcon0
;  692    ADCON1 = 0b0000_0000
                               datalo_set v_adcon1
                               clrf     v_adcon1
; /home/federico/Escritorio/E010/Maestro.jal
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  707    adc_off()
; /home/federico/Escritorio/E010/Maestro.jal
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  699    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; /home/federico/Escritorio/E010/Maestro.jal
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  708    comparator_off()
; /home/federico/Escritorio/E010/Maestro.jal
;   29 enable_digital_io()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/delay.jal
;   26 procedure delay_1us() is
                               goto     l__l136
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;   42 procedure i2c_initialize() is
l_i2c_initialize
;   43    i2c_scl              = low
                               bcf      v__portb_shadow, 4 ; x56
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  271    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               datalo_clr v__portb
                               movwf    v__portb
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;   43    i2c_scl              = low
;   44    i2c_sda              = low
                               bcf      v__portb_shadow, 1 ; x57
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/16f88.jal
;  302    _PORTB = _PORTB_shadow
                               movf     v__portb_shadow,w
                               movwf    v__portb
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;   44    i2c_sda              = low
;   45    i2c_scl_direction    = high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;   46    i2c_sda_direction    = high
                               bsf      v_trisb, 1 ; trisb_trisb1
;   53    i2c_start()
                               call     l_i2c_start
;   54    for 9 loop
                               datalo_clr v__floop9
                               clrf     v__floop9
l__l148
;   55       _i2c_bit_out(1);
                               bsf      v____bitbucket_21, 0 ; x61
                               call     l__i2c_bit_out
;   56    end loop
                               datalo_clr v__floop9
                               incf     v__floop9,f
                               movlw    9
                               subwf    v__floop9,w
                               btfss    v__status, v__z
                               goto     l__l148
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
l__l153
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;   86       end loop                     -- wait for slow slave
                               goto     l__l153
l__l154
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
l__l161
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  134       end loop                     -- wait for slow slave
                               goto     l__l161
l__l162
;  137    i2c_sda_direction   = high       -- data high    
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
;  138    _i2c_wait()
                               goto     l__i2c_wait
;  139 end procedure
;  146 function i2c_transmit_byte( byte in x ) return bit is
l_i2c_transmit_byte
                               movwf    v___x_59
;  155    for 8 loop
                               clrf     v__floop10
l__l167
;  156       _i2c_bit_out( b )
                               bcf      v____bitbucket_21, 0 ; x61
                               btfsc    v___x_59, 7 ; b
                               bsf      v____bitbucket_21, 0 ; x61
                               call     l__i2c_bit_out
;  157       x = x << 1   
                               bcf      v__status, v__c
                               datalo_clr v___x_59
                               rlf      v___x_59,f
;  158    end loop
                               incf     v__floop10,f
                               movlw    8
                               subwf    v__floop10,w
                               btfss    v__status, v__z
                               goto     l__l167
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
l__l171
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  178       end loop                     -- wait for slow slave
                               goto     l__l171
l__l172
;  182    r = ! i2c_sda
                               btfss    v__portb, 1 ; pin_b1
                               goto     l__l316
                               bcf      v____bitbucket_16, 0 ; r
                               goto     l__l315
l__l316
                               bsf      v____bitbucket_16, 0 ; r
l__l315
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
                               btfsc    v____bitbucket_16, 0 ; r
                               bsf      v__pic_temp, 0 ; _pic_temp
;  188 end function
                               return   
;  200 function i2c_receive_byte(bit in ack) return byte is
l_i2c_receive_byte
;  204    for 8 loop 
                               clrf     v__floop11
l__l176
;  205       ret = ret << 1
                               bcf      v__status, v__c
                               rlf      v_ret,f
;  206       _i2c_bit_in( b )
                               call     l__i2c_bit_in
                               datalo_clr v_ret ; b1
                               bcf      v_ret, 0 ; b1
                               btfsc    v____bitbucket_22, 0 ; x63
                               bsf      v_ret, 0 ; b1
;  207    end loop
                               incf     v__floop11,f
                               movlw    8
                               subwf    v__floop11,w
                               btfss    v__status, v__z
                               goto     l__l176
;  209    if (ack) then
                               btfss    v____bitbucket_15, 0 ; ack1
                               goto     l__l180
;  210       _i2c_bit_out( low ) -- ack
                               bcf      v____bitbucket_21, 0 ; x61
                               call     l__i2c_bit_out
;  211    else
                               goto     l__l179
l__l180
;  212       _i2c_bit_out( high ) -- nack
                               bsf      v____bitbucket_21, 0 ; x61
                               call     l__i2c_bit_out
;  213    end if
l__l179
;  220    return ret
                               datalo_clr v_ret
                               movf     v_ret,w
;  222 end function
                               return   
;  238 procedure  _i2c_wait() is
l__i2c_wait
;  246       delay_2us()
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/delay.jal
;   34   _usec_delay(2)
                               nop      
                               nop      
                               nop      
                               nop      
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_software.jal
;  246       delay_2us()
;  254 end procedure
                               return   
;  260 procedure _i2c_bit_out(bit in x) is
l__i2c_bit_out
;  262    i2c_sda_direction   = x          -- high data bit
                               btfsc    v____bitbucket_21, 0 ; x61
                               goto     l__l317
                               datalo_set v_trisb ; trisb_trisb1
                               bcf      v_trisb, 1 ; trisb_trisb1
                               goto     l__l318
l__l317
                               datalo_set v_trisb ; trisb_trisb1
                               bsf      v_trisb, 1 ; trisb_trisb1
l__l318
;  263    _i2c_wait()
                               call     l__i2c_wait
;  264    i2c_scl_direction  = high        -- clock high
                               datalo_set v_trisb ; trisb_trisb4
                               bsf      v_trisb, 4 ; trisb_trisb4
;  275       while i2c_scl == low loop 
l__l186
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  276       end loop                     -- wait for slow slave
                               goto     l__l186
l__l187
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
l__l190
                               datalo_clr v__portb ; pin_b4
                               btfss    v__portb, 4 ; pin_b4
;  305       end loop                     -- wait for slow slave
                               goto     l__l190
l__l191
;  308    _i2c_wait()
                               call     l__i2c_wait
;  309    x = i2c_sda                -- sample data
                               datalo_clr v____bitbucket_22 ; x63
                               bcf      v____bitbucket_22, 0 ; x63
                               btfsc    v__portb, 1 ; pin_b1
                               bsf      v____bitbucket_22, 0 ; x63
;  310    _i2c_wait()
                               call     l__i2c_wait
;  311    i2c_scl_direction  = low   -- clock low
                               datalo_set v_trisb ; trisb_trisb4
                               bcf      v_trisb, 4 ; trisb_trisb4
;  312    _i2c_wait()
                               goto     l__i2c_wait
;  313 end procedure
l__l136
; /home/federico/Escritorio/E010/Maestro.jal
;   38 i2c_initialize() 
                               call     l_i2c_initialize
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/i2c_level1.jal
;   36 function i2c_send_receive(byte in i2c_address, byte in i2c_tx_count, byte in i2c_rx_count) return bit is
                               goto     l__l285
l_i2c_send_receive
                               movwf    v___i2c_address_1
;   38    var bit r = true -- okay
                               bsf      v____bitbucket_14, 0 ; r1
;   40    if ((i2c_tx_count == 0) & (i2c_rx_count == 0)) then return false end if   
                               movf     v___i2c_tx_count_1,w
                               bsf      v____bitbucket_14, 1 ; _btemp16
                               btfss    v__status, v__z
                               bcf      v____bitbucket_14, 1 ; _btemp16
                               movf     v___i2c_rx_count_1,w
                               bsf      v____bitbucket_14, 2 ; _btemp17
                               btfss    v__status, v__z
                               bcf      v____bitbucket_14, 2 ; _btemp17
                               bsf      v____bitbucket_14, 3 ; _btemp18
                               btfsc    v____bitbucket_14, 1 ; _btemp16
                               btfss    v____bitbucket_14, 2 ; _btemp17
                               bcf      v____bitbucket_14, 3 ; _btemp18
                               btfss    v____bitbucket_14, 3 ; _btemp18
                               goto     l__l197
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l197
;   42    i2c_start()
                               call     l_i2c_start
;   44    if (i2c_tx_count > 0) then
                               datalo_clr v___i2c_tx_count_1
                               movf     v___i2c_tx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l199
;   45       r = i2c_transmit_byte(i2c_address & 0xFE) 
                               movlw    254
                               andwf    v___i2c_address_1,w
                               movwf    v____temp_20
                               movf     v____temp_20,w
                               call     l_i2c_transmit_byte
                               datalo_clr v____bitbucket_14 ; r1
                               bcf      v____bitbucket_14, 0 ; r1
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v____bitbucket_14, 0 ; r1
;   46       if (r == false) then i2c_stop() return false end if     
                               btfsc    v____bitbucket_14, 0 ; r1
                               goto     l__l201
                               call     l_i2c_stop
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l201
;   49       for i2c_tx_count using i loop
                               movf     v___i2c_tx_count_1,w
                               movwf    v__floop12
                               clrf     v_i
                               goto     l__l203
l__l202
;   50          r = r & i2c_transmit_byte(i2c_tx_buffer[i]) 
                               movlw    v_i2c_tx_buffer
                               addwf    v_i,w
                               movwf    v__fsr
                               irp_clr  
                               movf     v__ind,w
                               call     l_i2c_transmit_byte
                               datalo_clr v____bitbucket_14 ; _btemp22
                               bcf      v____bitbucket_14, 7 ; _btemp22
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v____bitbucket_14, 7 ; _btemp22
                               btfss    v____bitbucket_14, 7 ; _btemp22
                               bcf      v____bitbucket_14, 0 ; r1
;   51          if (r == false) then i2c_stop() return false end if
                               btfsc    v____bitbucket_14, 0 ; r1
                               goto     l__l206
                               call     l_i2c_stop
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l206
;   52       end loop 
                               incf     v_i,f
l__l203
                               movf     v_i,w
                               subwf    v__floop12,w
                               btfss    v__status, v__z
                               goto     l__l202
;   55       if (i2c_rx_count > 0) then
                               movf     v___i2c_rx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l198
;   58          i2c_restart()
                               call     l_i2c_start
;   59       end if
;   60    end if
l__l199
l__l198
;   62    if (i2c_rx_count > 0) then
                               datalo_clr v___i2c_rx_count_1
                               movf     v___i2c_rx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l210
;   63       r = r & i2c_transmit_byte(i2c_address | 0x01) 
                               movlw    1
                               iorwf    v___i2c_address_1,w
                               movwf    v____temp_20
                               movf     v____temp_20,w
                               call     l_i2c_transmit_byte
                               datalo_clr v____bitbucket_14+1 ; _btemp28
                               bcf      v____bitbucket_14+1, 5 ; _btemp28
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v____bitbucket_14+1, 5 ; _btemp28
                               btfss    v____bitbucket_14+1, 5 ; _btemp28
                               bcf      v____bitbucket_14, 0 ; r1
;   64       if (r == false) then i2c_stop() return false end if
                               btfsc    v____bitbucket_14, 0 ; r1
                               goto     l__l212
                               call     l_i2c_stop
                               datalo_clr v__pic_temp ; _pic_temp
                               bcf      v__pic_temp, 0 ; _pic_temp
                               return   
l__l212
;   66       if (i2c_rx_count > 1) then
                               movlw    1
                               subwf    v___i2c_rx_count_1,w
                               btfsc    v__status, v__z
                               goto     l__l214
                               btfss    v__status, v__c
                               goto     l__l214
;   67          for (i2c_rx_count-1) using i loop
                               decf     v___i2c_rx_count_1,w
                               movwf    v__floop13
                               clrf     v_i
                               goto     l__l216
l__l215
;   68             i2c_rx_buffer[i] = i2c_receive_byte(true)
                               bsf      v____bitbucket_15, 0 ; ack1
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
l__l216
                               movf     v_i,w
                               subwf    v__floop13,w
                               btfss    v__status, v__z
                               goto     l__l215
;   70       end if
l__l214
;   73       i2c_rx_buffer[i2c_rx_count-1] = i2c_receive_byte(false)
                               decf     v___i2c_rx_count_1,w
                               movwf    v____temp_20
                               bcf      v____bitbucket_15, 0 ; ack1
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
l__l210
;   77    i2c_stop()
                               call     l_i2c_stop
;   79    return true;   // signal succes
                               datalo_clr v__pic_temp ; _pic_temp
                               bsf      v__pic_temp, 0 ; _pic_temp
;   81 end function
l__l195
                               return   
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/usart_common.jal
;   58 procedure _calculate_and_set_baudrate() is
l__calculate_and_set_baudrate
;  112                SPBRGL = byte(usart_div)
                               movlw    51
                               datalo_set v_spbrg
                               movwf    v_spbrg
;  116             TXSTA_BRGH = TRUE
                               bsf      v_txsta, 2 ; txsta_brgh
;  167 end procedure
                               return   
; /usr/JAL_y_tutorial/jallib-pack-bee-2.4p-20130602/lib/serial_hardware.jal
;   42 procedure serial_hw_init() is
l_serial_hw_init
;   44    TXSTA = 0b0000_0000                             -- reset (8 databits, async)
                               datalo_set v_txsta
                               clrf     v_txsta
;   45    RCSTA = 0b0000_0000                             -- reset (8 databits, async)
                               datalo_clr v_rcsta
                               clrf     v_rcsta
;   47    _calculate_and_set_baudrate()                   -- transmit and receive speed
                               call     l__calculate_and_set_baudrate
;   49    PIE1_RCIE = FALSE                               -- disable receive interrupts
                               datalo_set v_pie1 ; pie1_rcie
                               bcf      v_pie1, 5 ; pie1_rcie
;   50    PIE1_TXIE = FALSE                               -- disable transmit interrupts
                               bcf      v_pie1, 4 ; pie1_txie
;   52    pin_RX_direction = INPUT                        -- make receive pin input
                               bsf      v_trisb, 2 ; trisb_trisb2
;   53    pin_TX_direction = INPUT                        -- make transmit pin input!
                               bsf      v_trisb, 5 ; trisb_trisb5
;   57    TXSTA_TXEN = TRUE                               -- Enable transmitter
                               bsf      v_txsta, 5 ; txsta_txen
;   60    RCSTA_SPEN = enabled                            -- activate serial port
                               datalo_clr v_rcsta ; rcsta_spen
                               bsf      v_rcsta, 7 ; rcsta_spen
;   61    RCSTA_CREN = enabled                            -- continuous receive
                               bsf      v_rcsta, 4 ; rcsta_cren
;   63 end procedure
                               return   
;   96 procedure serial_hw_write(byte in data) is
l_serial_hw_write
                               datalo_clr v___data_1
                               movwf    v___data_1
;   97    while !PIR1_TXIF loop  end loop                 -- wait while transmission pending
l__l247
                               btfss    v_pir1, 4 ; pir1_txif
                               goto     l__l247
l__l248
;   98    TXREG = data                                    -- transfer data
                               movf     v___data_1,w
                               movwf    v_txreg
;   99 end procedure
                               return   
;  155 function serial_hw_read(byte out data) return bit is
l_serial_hw_read
;  156    return _serial_hw_read(data)
                               datalo_clr v_pir1 ; pir1_rcif
                               btfss    v_pir1, 5 ; pir1_rcif
                               goto     l__l266
                               movf     v_rcreg,w
                               movwf    v___data_7
                               bcf      v_pir1, 5 ; pir1_rcif
                               goto     l__l267
l__l266
                               bcf      v____bitbucket_5, 0 ; _btemp38
                               goto     l__l270
l__l267
                               btfss    v_rcsta, 1 ; rcsta_oerr
                               goto     l__l268
                               bcf      v_rcsta, 4 ; rcsta_cren
                               bsf      v_rcsta, 4 ; rcsta_cren
l__l268
                               bsf      v____bitbucket_5, 0 ; _btemp38
l__l270
                               bcf      v__pic_temp, 0 ; _pic_temp
                               btfsc    v____bitbucket_5, 0 ; _btemp38
                               bsf      v__pic_temp, 0 ; _pic_temp
                               movf     v___data_7,w
                               return   
l__l285
; /home/federico/Escritorio/E010/Maestro.jal
;   47 serial_hw_init() 
                               call     l_serial_hw_init
;   49 serial_hw_write("%") -- Se envia al computador % para confirmar la correcta comunicacion.
                               movlw    37
                               call     l_serial_hw_write
;   54 var byte direccionEsclavo = 0x4F	-- Direccion del esclavo
                               movlw    79
                               datalo_clr v_direccionesclavo
                               movwf    v_direccionesclavo
;   56 forever loop
l__l287
;   57 	if serial_hw_read(caracterRecibidoOrdenador) then
                               call     l_serial_hw_read
                               datalo_clr v_caracterrecibidoordenador
                               movwf    v_caracterrecibidoordenador
                               bcf      v__bitbucket, 0 ; _btemp41
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v__bitbucket, 0 ; _btemp41
                               btfss    v__bitbucket, 0 ; _btemp41
                               goto     l__l287
;   58 		serial_hw_write(caracterRecibidoOrdenador) -- Retorna el caracter al ordenador para poder
                               movf     v_caracterrecibidoordenador,w
                               call     l_serial_hw_write
;   59 		i2c_tx_buffer[0] = caracterRecibidoOrdenador -- ver el eco, lo que se envio.
                               datalo_clr v_caracterrecibidoordenador
                               movf     v_caracterrecibidoordenador,w
                               movwf    v_i2c_tx_buffer
;   60 		var bit basura = i2c_send_receive(direccionEsclavo, 1, 1) -- Como esta es una funcion 
                               movlw    1
                               movwf    v___i2c_tx_count_1
                               movlw    1
                               movwf    v___i2c_rx_count_1
                               movf     v_direccionesclavo,w
                               call     l_i2c_send_receive
;   63 		caracterRecibidoI2C = i2c_rx_buffer[0]
                               datalo_clr v_i2c_rx_buffer
                               movf     v_i2c_rx_buffer,w
                               movwf    v_caracterrecibidoi2c
;   64 		serial_hw_write(":")
                               movlw    58
                               call     l_serial_hw_write
;   65 		serial_hw_write(caracterRecibidoI2C)
                               datalo_clr v_caracterrecibidoi2c
                               movf     v_caracterrecibidoi2c,w
                               call     l_serial_hw_write
;   66 	end if
;   67 end loop
                               goto     l__l287
                               end
