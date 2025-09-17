; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  C:\JALPack\compiler\jalv2.exe D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal -s C:\JALPack\lib -no-variable-reuse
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
v__pcl                         EQU 0x0002  ; _pcl
v__status                      EQU 0x0003  ; _status
v__z                           EQU 2
v__c                           EQU 0
v__pclath                      EQU 0x000a  ; _pclath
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
v___char_4                     EQU 0x0026  ; char
v___counter_1                  EQU 0x0027  ; counter
v__bitbucket                   EQU 0x0029  ; _bitbucket
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_pointer                 EQU 0x0022  ; _pic_pointer
v__pic_state                   EQU 0x0020  ; _pic_state
v__btemp43                     EQU 0x0029  ; _btemp43-->_bitbucket:0
v___data_56                    EQU 0       ; print_dword_hex(): data
v___data_52                    EQU 0       ; print_word_hex(): data
v___data_42                    EQU 0       ; print_dword_bin(): data
v___data_36                    EQU 0       ; print_word_bin(): data
v____device_put_2              EQU 0x002a  ; print_string:_device_put
v__str_count                   EQU 0x002c  ; print_string:_str_count
v___str_1                      EQU 0x002e  ; print_string:str
v_len                          EQU 0x0030  ; print_string:len
v_i                            EQU 0x0032  ; print_string:i
v__floop9                      EQU 0x0033  ; print_string:_floop9
v___data_9                     EQU 0x0024  ; _serial_hw_data_put:data
v___data_7                     EQU 0x0035  ; serial_hw_read:data
v__btemp11                     EQU 0x0036  ; serial_hw_read:_btemp11-->_bitbucket43:0
v____bitbucket_43              EQU 0x0036  ; serial_hw_read:_bitbucket
v___data_3                     EQU 0       ; serial_hw_write_word(): data
v___data_1                     EQU 0x0025  ; serial_hw_write:data
v_usart_div                    EQU 10      ; _calculate_and_set_baudrate(): usart_div
;   33 include 16f877a
                               org      0
                               branchhi_clr l__main
                               branchlo_clr l__main
                               goto     l__main
                               addwf    v__pcl,f
l__data_str1_2
                               retlw    72
                               retlw    101
                               retlw    108
                               retlw    108
                               retlw    111
                               retlw    32
                               retlw    115
                               retlw    101
                               retlw    114
                               retlw    105
                               retlw    97
                               retlw    108
                               retlw    32
                               retlw    119
                               retlw    111
                               retlw    114
                               retlw    108
                               retlw    100
l__pic_indirect
                               movwf    v__pclath
                               movf     v__pic_pointer,w
                               movwf    v__pcl
l__main
;   43 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1013    ADCON0 = 0b0000_0000         -- disable ADC
                               clrf     v_adcon0
; 1014    ADCON1 = 0b0000_0111         -- digital I/O
                               movlw    7
                               datalo_set v_adcon1
                               movwf    v_adcon1
; D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal
;   43 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1028    adc_off()
; D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal
;   43 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1021    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal
;   43 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1029    comparator_off()
; D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal
;   43 enable_digital_io()
; C:\JALPack\lib/usart_common.jal
;   21 end if
                               goto     l__l282
;   58 procedure _calculate_and_set_baudrate() is
l__calculate_and_set_baudrate
;  112                SPBRGL = byte(usart_div)
                               movlw    10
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
                               datalo_clr v___data_1
                               movwf    v___data_1
;   97    while !PIR1_TXIF loop  end loop                 -- wait while transmission pending
l__l244
                               btfss    v_pir1, 4 ; pir1_txif
                               goto     l__l244
l__l245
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
                               goto     l__l263
                               movf     v_rcreg,w
                               movwf    v___data_7
                               bcf      v_pir1, 5 ; pir1_rcif
                               goto     l__l264
l__l263
                               bcf      v____bitbucket_43, 0 ; _btemp11
                               goto     l__l267
l__l264
                               btfss    v_rcsta, 1 ; rcsta_oerr
                               goto     l__l265
                               bcf      v_rcsta, 4 ; rcsta_cren
                               bsf      v_rcsta, 4 ; rcsta_cren
l__l265
                               bsf      v____bitbucket_43, 0 ; _btemp11
l__l267
                               bcf      v__pic_temp, 0 ; _pic_temp
                               btfsc    v____bitbucket_43, 0 ; _btemp11
                               bsf      v__pic_temp, 0 ; _pic_temp
                               movf     v___data_7,w
                               return   
l__serial_hw_data_put
                               datalo_clr v__pic_temp
                               movf     v__pic_temp,w
                               movwf    v___data_9
                               movf     v___data_9,w
                               goto     l_serial_hw_write
l__l282
; D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal
;   48 serial_hw_init()
                               call     l_serial_hw_init
; C:\JALPack\lib/print.jal
;   91 procedure print_crlf(volatile byte out device) is
                               goto     l__l425
;  118 procedure print_string(volatile byte out device, byte in str[]) is
l_print_string
;  119    var word len = count(str)
                               movf     v__str_count,w
                               movwf    v_len
                               movf     v__str_count+1,w
                               movwf    v_len+1
;  121    for len using i loop
                               movf     v_len,w
                               movwf    v__floop9
                               movf     v_len+1,w
                               movwf    v__floop9+1
                               clrf     v_i
                               goto     l__l301
l__l300
;  127       device = str[i]
                               movf     v___str_1+1,w
                               movwf    v__pic_pointer+1
                               movf     v_i,w
                               addwf    v___str_1,w
                               movwf    v__pic_pointer
                               btfsc    v__status, v__c
                               incf     v__pic_pointer+1,f
                               bcf      v__pic_pointer+1, 6
                               movf     v__pic_pointer+1,w
                               call     l__pic_indirect
                               datalo_clr v__pic_temp
                               movwf    v__pic_temp
                               movf     v____device_put_2,w
                               movwf    v__pic_pointer
                               movf     v____device_put_2+1,w
                               call     l__pic_indirect
;  128    end loop
                               datalo_clr v_i
                               incf     v_i,f
l__l301
                               movf     v_i,w
                               subwf    v__floop9,w
                               movwf    v__pic_temp
                               movf     v__floop9+1,w
                               iorwf    v__pic_temp,w
                               btfss    v__status, v__z
                               goto     l__l300
;  129 end procedure
                               return   
;  610 end if     -- (PRINT_MAX_VAR_SIZE > 0)
l__l425
; D:\Prueba comunicacion RS232\16f877a_serial_hardware.jal
;   53 print_string(serial_hw_data, str1)  -- output string to serial
                               movlw    l__serial_hw_data_put
                               datalo_clr v____device_put_2
                               movwf    v____device_put_2
                               movlw    HIGH l__serial_hw_data_put
                               movwf    v____device_put_2+1
                               movlw    18
                               movwf    v__str_count
                               clrf     v__str_count+1
                               movlw    l__data_str1_2
                               movwf    v___str_1
                               movlw    HIGH l__data_str1_2
                               iorlw    64
                               movwf    v___str_1+1
                               call     l_print_string
;   56 serial_hw_write("!")
                               movlw    33
                               call     l_serial_hw_write
;   60 var word counter = 10
                               movlw    10
                               datalo_clr v___counter_1
                               movwf    v___counter_1
                               clrf     v___counter_1+1
;   61 forever loop                                                       
l__l431
;   64 	if (serial_hw_read(char))	then
                               call     l_serial_hw_read
                               datalo_clr v___char_4
                               movwf    v___char_4
                               bcf      v__bitbucket, 0 ; _btemp43
                               btfsc    v__pic_temp, 0 ; _pic_temp
                               bsf      v__bitbucket, 0 ; _btemp43
                               btfss    v__bitbucket, 0 ; _btemp43
                               goto     l__l434
;   65 		serial_hw_write(char)	-- that's the echo...
                               movf     v___char_4,w
                               call     l_serial_hw_write
;   66 	end if
l__l434
;   70 	counter = counter - 1      ; count down
                               datalo_clr v___counter_1
                               decf     v___counter_1,f
                               incf     v___counter_1,w
                               btfsc    v__status, v__z
                               decf     v___counter_1+1,f
;   71 	if (counter == 0) then     ; until zero  
                               movf     v___counter_1,w
                               iorwf    v___counter_1+1,w
                               btfss    v__status, v__z
                               goto     l__l431
;   72 	   counter = 50000         ; then start over counting from 50000
                               movlw    80
                               movwf    v___counter_1
                               movlw    195
                               movwf    v___counter_1+1
;   73       serial_hw_data = "."	   ; and output a dot to the serial port
                               movlw    46
                               movwf    v__pic_temp
                               call     l__serial_hw_data_put
;   74    end if
;   75 end loop
                               goto     l__l431
                               end
