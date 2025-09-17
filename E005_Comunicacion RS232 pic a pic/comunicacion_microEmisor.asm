; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  C:\JALPack\compiler\jalv2.exe I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microEmisor.jal -s C:\JALPack\lib -no-variable-reuse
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
v_true                         EQU 1
v_false                        EQU 0
v_enabled                      EQU 1
v_input                        EQU 1
v_pir1                         EQU 0x000c  ; pir1
v_pir1_txif                    EQU 0x000c  ; pir1_txif-->pir1:4
v_rcsta                        EQU 0x0018  ; rcsta
v_rcsta_spen                   EQU 0x0018  ; rcsta_spen-->rcsta:7
v_rcsta_cren                   EQU 0x0018  ; rcsta_cren-->rcsta:4
v_txreg                        EQU 0x0019  ; txreg
v_adcon0                       EQU 0x001f  ; adcon0
v_trisc                        EQU 0x0087  ; trisc
v_trisc_trisc7                 EQU 0x0087  ; trisc_trisc7-->trisc:7
v_trisc_trisc6                 EQU 0x0087  ; trisc_trisc6-->trisc:6
v_pie1                         EQU 0x008c  ; pie1
v_pie1_rcie                    EQU 0x008c  ; pie1_rcie-->pie1:5
v_pie1_txie                    EQU 0x008c  ; pie1_txie-->pie1:4
v_txsta                        EQU 0x0098  ; txsta
v_txsta_txen                   EQU 0x0098  ; txsta_txen-->txsta:5
v_txsta_brgh                   EQU 0x0098  ; txsta_brgh-->txsta:2
v_spbrg                        EQU 0x0099  ; spbrg
v_cmcon                        EQU 0x009c  ; cmcon
v_adcon1                       EQU 0x009f  ; adcon1
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_state                   EQU 0x0020  ; _pic_state
v___data_9                     EQU 0x0024  ; _serial_hw_data_put:data
v___data_3                     EQU 0       ; serial_hw_write_word(): data
v___data_1                     EQU 0x0025  ; serial_hw_write:data
v_usart_div                    EQU 21      ; _calculate_and_set_baudrate(): usart_div
;   11 include 16f877a
                               org      0
l__main
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1013    ADCON0 = 0b0000_0000         -- disable ADC
                               clrf     v_adcon0
; 1014    ADCON1 = 0b0000_0111         -- digital I/O
                               movlw    7
                               datalo_set v_adcon1
                               movwf    v_adcon1
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microEmisor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1028    adc_off()
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microEmisor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1021    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microEmisor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1029    comparator_off()
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microEmisor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/usart_common.jal
;   21 end if
                               goto     l__l233
;   58 procedure _calculate_and_set_baudrate() is
l__calculate_and_set_baudrate
;  112                SPBRGL = byte(usart_div)
                               movlw    21
                               datalo_set v_spbrg
                               movwf    v_spbrg
;  116             TXSTA_BRGH = TRUE
                               bsf      v_txsta, 2 ; txsta_brgh
;  167 end procedure
                               return   
; C:\JALPack\lib/serial_hardware.jal
;   42 procedure serial_hw_init() is
l_serial_hw_init
;   44    TXSTA = 0b0000_0000                             -- reset (8 databits, async)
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
                               bsf      v_trisc, 7 ; trisc_trisc7
;   53    pin_TX_direction = INPUT                        -- make transmit pin input!
                               bsf      v_trisc, 6 ; trisc_trisc6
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
                               movwf    v___data_1
;   97    while !PIR1_TXIF loop  end loop                 -- wait while transmission pending
l__l195
                               btfss    v_pir1, 4 ; pir1_txif
                               goto     l__l195
l__l196
;   98    TXREG = data                                    -- transfer data
                               movf     v___data_1,w
                               movwf    v_txreg
;   99 end procedure
                               return   
;  168 procedure serial_hw_data'put(byte in data) is
l__serial_hw_data_put
                               datalo_clr v___data_9
                               movwf    v___data_9
;  169    serial_hw_write(data)
                               movf     v___data_9,w
                               goto     l_serial_hw_write
;  170 end procedure
;  207 end function
l__l233
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microEmisor.jal
;   23 serial_hw_init()
                               call     l_serial_hw_init
;   25 forever loop
l__l235
;   26         serial_hw_data = 9       ;Orden TAB de ASCII para prender el led
                               movlw    9
                               call     l__serial_hw_data_put
;   27         _usec_delay(2000000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    110
                               movwf    v__pic_temp
l__l243
                               movlw    193
                               movwf    v__pic_temp+1
l__l244
                               movlw    93
                               movwf    v__pic_temp+2
l__l245
                               branchhi_clr l__l245
                               branchlo_clr l__l245
                               decfsz   v__pic_temp+2,f
                               goto     l__l245
                               branchhi_clr l__l244
                               branchlo_clr l__l244
                               decfsz   v__pic_temp+1,f
                               goto     l__l244
                               branchhi_clr l__l243
                               branchlo_clr l__l243
                               decfsz   v__pic_temp,f
                               goto     l__l243
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
                               nop      
;   29         serial_hw_data = 27      ;Orden ESC de ASCII para apagar el led
                               movlw    27
                               call     l__serial_hw_data_put
;   30         _usec_delay(200000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    23
                               movwf    v__pic_temp
l__l246
                               movlw    247
                               movwf    v__pic_temp+1
l__l247
                               movlw    34
                               movwf    v__pic_temp+2
l__l248
                               branchhi_clr l__l248
                               branchlo_clr l__l248
                               decfsz   v__pic_temp+2,f
                               goto     l__l248
                               branchhi_clr l__l247
                               branchlo_clr l__l247
                               decfsz   v__pic_temp+1,f
                               goto     l__l247
                               branchhi_clr l__l246
                               branchlo_clr l__l246
                               decfsz   v__pic_temp,f
                               goto     l__l246
                               nop      
                               nop      
                               nop      
;   31 end loop
                               goto     l__l235
                               end
