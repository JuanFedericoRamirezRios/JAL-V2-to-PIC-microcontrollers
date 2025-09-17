; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  C:\JALPack\compiler\jalv2.exe I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal -s C:\JALPack\lib -no-variable-reuse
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
v_on                           EQU 1
v_off                          EQU 0
v_enabled                      EQU 1
v_input                        EQU 1
v_output                       EQU 0
v__status                      EQU 0x0003  ; _status
v__z                           EQU 2
v__porta                       EQU 0x0005  ; _porta
v__porta_shadow                EQU 0x007d  ; _porta_shadow
v_pir1                         EQU 0x000c  ; pir1
v_pir1_rcif                    EQU 0x000c  ; pir1_rcif-->pir1:5
v_rcsta                        EQU 0x0018  ; rcsta
v_rcsta_spen                   EQU 0x0018  ; rcsta_spen-->rcsta:7
v_rcsta_cren                   EQU 0x0018  ; rcsta_cren-->rcsta:4
v_rcsta_oerr                   EQU 0x0018  ; rcsta_oerr-->rcsta:1
v_rcreg                        EQU 0x001a  ; rcreg
v_adcon0                       EQU 0x001f  ; adcon0
v_trisa                        EQU 0x0085  ; trisa
v_trisa_trisa0                 EQU 0x0085  ; trisa_trisa0-->trisa:0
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
v____temp_41                   EQU 0x0021  ; _temp
v___x_118                      EQU 0x007d  ; x-->_porta_shadow:0
v___x_119                      EQU 0x007d  ; x-->_porta_shadow:0
v___data_10                    EQU 0x0022  ; _serial_hw_data_get:data
v__btemp6                      EQU 0x0023  ; _serial_hw_data_get:_btemp6-->_bitbucket3:0
v____bitbucket_3               EQU 0x0023  ; _serial_hw_data_get:_bitbucket
v___data_3                     EQU 0       ; serial_hw_write_word(): data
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
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1028    adc_off()
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1021    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
;   19 enable_digital_io()
; C:\JALPack\lib/16f877a.jal
; 1029    comparator_off()
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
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
;  181 function serial_hw_data'get() return byte is
l__serial_hw_data_get
;  183    while !_serial_hw_read(data) loop  end loop
l__l223
                               btfss    v_pir1, 5 ; pir1_rcif
                               goto     l__l226
                               movf     v_rcreg,w
                               movwf    v___data_10
                               bcf      v_pir1, 5 ; pir1_rcif
                               goto     l__l227
l__l226
                               bcf      v____bitbucket_3, 0 ; _btemp6
                               goto     l__l230
l__l227
                               btfss    v_rcsta, 1 ; rcsta_oerr
                               goto     l__l228
                               bcf      v_rcsta, 4 ; rcsta_cren
                               bsf      v_rcsta, 4 ; rcsta_cren
l__l228
                               bsf      v____bitbucket_3, 0 ; _btemp6
l__l230
                               btfss    v____bitbucket_3, 0 ; _btemp6
                               goto     l__l223
l__l224
                               movf     v___data_10,w
                               return   
l__l233
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
;   23 serial_hw_init()
                               call     l_serial_hw_init
;   26 pin_A0_direction = output
                               datalo_set v_trisa ; trisa_trisa0
                               bcf      v_trisa, 0 ; trisa_trisa0
;   28 forever loop
l__l235
;   29         if serial_hw_data_available then
                               datalo_clr v_pir1 ; pir1_rcif
                               btfss    v_pir1, 5 ; pir1_rcif
                               goto     l__l235
;   31            if (serial_hw_data == 9) then  ;¿Sí llega TAB de ASCII?
                               call     l__serial_hw_data_get
                               datalo_clr v____temp_41
                               movwf    v____temp_41
                               movlw    9
                               subwf    v____temp_41,w
                               btfss    v__status, v__z
                               goto     l__l240
;   32               diodoLed = on
                               bsf      v__porta_shadow, 0 ; x118
; C:\JALPack\lib/16f877a.jal
;  177    _PORTA = _PORTA_shadow
                               movf     v__porta_shadow,w
                               movwf    v__porta
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
;   32               diodoLed = on
;   33            end if
l__l240
;   35            if (serial_hw_data == 27) then ;¿Sí llega ESC de ASCII?
                               call     l__serial_hw_data_get
                               datalo_clr v____temp_41
                               movwf    v____temp_41
                               movlw    27
                               subwf    v____temp_41,w
                               btfss    v__status, v__z
                               goto     l__l235
;   36               diodoLed = off
                               bcf      v__porta_shadow, 0 ; x119
; C:\JALPack\lib/16f877a.jal
;  177    _PORTA = _PORTA_shadow
                               movf     v__porta_shadow,w
                               movwf    v__porta
; I:\Proyectos electrónica\Programas JAL V2\E005_Comunicacion RS232 pic a pic\comunicacion_microReceptor.jal
;   36               diodoLed = off
;   37            end if
;   39         end if
                               goto     l__l235
;   40 end loop
                               end
