; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  C:\JALPack\compiler\jalv2.exe I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal -s C:\JALPack\lib -no-variable-reuse
                                list p=16f88, r=dec
                                errorlevel -306 ; no page boundary warnings
                                errorlevel -302 ; no bank 0 warnings
                                errorlevel -202 ; no 'argument out of range' warnings

                             __config 0x2007, 0x3ff8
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
v_enabled                      EQU 1
v_input                        EQU 1
v__status                      EQU 0x0003  ; _status
v__z                           EQU 2
v__c                           EQU 0
v_pir1                         EQU 0x000c  ; pir1
v_pir1_txif                    EQU 0x000c  ; pir1_txif-->pir1:4
v_rcsta                        EQU 0x0018  ; rcsta
v_rcsta_spen                   EQU 0x0018  ; rcsta_spen-->rcsta:7
v_rcsta_cren                   EQU 0x0018  ; rcsta_cren-->rcsta:4
v_txreg                        EQU 0x0019  ; txreg
v_adresh                       EQU 0x001e  ; adresh
v_adcon0                       EQU 0x001f  ; adcon0
v_adcon0_go                    EQU 0x001f  ; adcon0_go-->adcon0:2
v_adcon0_adon                  EQU 0x001f  ; adcon0_adon-->adcon0:0
v_trisa                        EQU 0x0085  ; trisa
v_trisa_trisa4                 EQU 0x0085  ; trisa_trisa4-->trisa:4
v_trisa_trisa3                 EQU 0x0085  ; trisa_trisa3-->trisa:3
v_trisa_trisa2                 EQU 0x0085  ; trisa_trisa2-->trisa:2
v_trisa_trisa1                 EQU 0x0085  ; trisa_trisa1-->trisa:1
v_trisa_trisa0                 EQU 0x0085  ; trisa_trisa0-->trisa:0
v_trisb                        EQU 0x0086  ; trisb
v_trisb_trisb7                 EQU 0x0086  ; trisb_trisb7-->trisb:7
v_trisb_trisb6                 EQU 0x0086  ; trisb_trisb6-->trisb:6
v_trisb_trisb5                 EQU 0x0086  ; trisb_trisb5-->trisb:5
v_trisb_trisb2                 EQU 0x0086  ; trisb_trisb2-->trisb:2
v_pie1                         EQU 0x008c  ; pie1
v_pie1_rcie                    EQU 0x008c  ; pie1_rcie-->pie1:5
v_pie1_txie                    EQU 0x008c  ; pie1_txie-->pie1:4
v_osccon                       EQU 0x008f  ; osccon
v_txsta                        EQU 0x0098  ; txsta
v_txsta_txen                   EQU 0x0098  ; txsta_txen-->txsta:5
v_txsta_brgh                   EQU 0x0098  ; txsta_brgh-->txsta:2
v_spbrg                        EQU 0x0099  ; spbrg
v_ansel                        EQU 0x009b  ; ansel
v_ansel_ans6                   EQU 0x009b  ; ansel_ans6-->ansel:6
v_ansel_ans5                   EQU 0x009b  ; ansel_ans5-->ansel:5
v_ansel_ans4                   EQU 0x009b  ; ansel_ans4-->ansel:4
v_ansel_ans3                   EQU 0x009b  ; ansel_ans3-->ansel:3
v_ansel_ans2                   EQU 0x009b  ; ansel_ans2-->ansel:2
v_ansel_ans1                   EQU 0x009b  ; ansel_ans1-->ansel:1
v_ansel_ans0                   EQU 0x009b  ; ansel_ans0-->ansel:0
v_cmcon                        EQU 0x009c  ; cmcon
v_adresl                       EQU 0x009e  ; adresl
v_adcon1                       EQU 0x009f  ; adcon1
v_adcon1_adfm                  EQU 0x009f  ; adcon1_adfm-->adcon1:7
v_adcon1_adcs2                 EQU 0x009f  ; adcon1_adcs2-->adcon1:6
v_adc_nvref                    EQU 0
v_adc_min_tad                  EQU 16
v_tad_value                    EQU 0x0024  ; tad_value
v_adc_conversion_delay         EQU 0x0025  ; adc_conversion_delay
v__adc_justify_left            EQU 0
v_medida                       EQU 0x0026  ; medida
v____temp_22                   EQU 0
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_state                   EQU 0x0020  ; _pic_state
v___vcfg_shadow_2              EQU 0x0027  ; vcfg_shadow
v___tad_word_2                 EQU 0x0028  ; tad_word
v___adc_word_1                 EQU 0       ; adc_read_bytes(): adc_word
v____temp_21                   EQU 0       ; adc_read_bytes(): _temp
v___adc_chan_3                 EQU 0x002e  ; adc_read_low_res:adc_chan
v____temp_18                   EQU 0x002f  ; adc_read_low_res:_temp
v___adc_chan_1                 EQU 0x0032  ; _adc_read:adc_chan
v___justify_1                  EQU 0x0035  ; _adc_read:justify-->_bitbucket7:0
v_adc_word                     EQU 0x0033  ; _adc_read:adc_word
v_adc_byte                     EQU 0x0033  ; _adc_read:adc_byte-->adc_word
v____bitbucket_7               EQU 0x0035  ; _adc_read:_bitbucket
v___an_pin_num_1               EQU 0x0036  ; set_analog_pin:an_pin_num
v___n_1                        EQU 0x0037  ; delay_10us:n
v__floop1                      EQU 0x0038  ; delay_10us:_floop1
v__floop2                      EQU 0x0039  ; delay_10us:_floop2
v___data_3                     EQU 0       ; serial_hw_write_word(): data
v___data_1                     EQU 0x003a  ; serial_hw_write:data
v_usart_div                    EQU 25      ; _calculate_and_set_baudrate(): usart_div
v___x_53                       EQU 0x003b  ; _adcon0_adcs_put:x
;   14 include 16f88
                               org      0
l__main
; C:\JALPack\lib/16f88.jal
;  101 procedure PORTA'put(byte in x at _PORTA_shadow) is
                               goto     l__l77
;  637 procedure  ADCON0_ADCS'put(byte in x) is
l__adcon0_adcs_put
                               movwf    v___x_53
;  638    ADCON0_ADCS10 = (x & 0x03)      -- low order bits
                               movlw    3
                               andwf    v___x_53,w
                               movwf    v__pic_temp
                               rrf      v__pic_temp,w
                               movwf    v__pic_temp+1
                               rrf      v__pic_temp+1,f
                               rrf      v__pic_temp+1,w
                               movwf    v__pic_temp+1
                               movlw    192
                               andwf    v__pic_temp+1,f
                               movlw    63
                               andwf    v_adcon0,w
                               iorwf    v__pic_temp+1,w
                               movwf    v_adcon0
;  639    ADCON1_ADCS2  = (x & 0x04)      -- high order bit
                               movlw    4
                               andwf    v___x_53,w
                               movwf    v__pic_temp
                               movf     v__pic_temp,w
                               btfsc    v__status, v__z
                               goto     l__l426
                               datalo_set v_adcon1 ; adcon1_adcs2
                               bsf      v_adcon1, 6 ; adcon1_adcs2
                               return   
l__l426
                               datalo_set v_adcon1 ; adcon1_adcs2
                               bcf      v_adcon1, 6 ; adcon1_adcs2
l__l427
;  640 end procedure
                               return   
;  709 end procedure
l__l77
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   18 OSCCON_IRCF = 0b_111
                               movlw    143
                               datalo_set v_osccon
                               andwf    v_osccon,w
                               iorlw    112
                               movwf    v_osccon
;   20 enable_digital_io()
; C:\JALPack\lib/16f88.jal
;  684    ANSEL  = 0b0000_0000       -- digital I/O
                               clrf     v_ansel
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/16f88.jal
;  706    analog_off()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/16f88.jal
;  691    ADCON0 = 0b0000_0000         -- disable ADC
                               datalo_clr v_adcon0
                               clrf     v_adcon0
;  692    ADCON1 = 0b0000_0000
                               datalo_set v_adcon1
                               clrf     v_adcon1
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/16f88.jal
;  707    adc_off()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/16f88.jal
;  699    CMCON  = 0b0000_0111        -- disable comparator
                               movlw    7
                               movwf    v_cmcon
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/16f88.jal
;  708    comparator_off()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/usart_common.jal
;   21 end if
                               goto     l__l150
;   58 procedure _calculate_and_set_baudrate() is
l__calculate_and_set_baudrate
;  112                SPBRGL = byte(usart_div)
                               movlw    25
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
l__l112
                               btfss    v_pir1, 4 ; pir1_txif
                               goto     l__l112
l__l113
;   98    TXREG = data                                    -- transfer data
                               movf     v___data_1,w
                               movwf    v_txreg
;   99 end procedure
                               return   
;  207 end function
l__l150
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   24 serial_hw_init()
                               call     l_serial_hw_init
; C:\JALPack\lib/delay.jal
;   26 procedure delay_1us() is
                               goto     l__l392
;   83 procedure delay_10us(byte in n) is
l_delay_10us
                               movwf    v___n_1
;   84    if n==0 then
                               movf     v___n_1,w
                               btfsc    v__status, v__z
;   85       return
                               return   
;   86    elsif n==1 then
l__l173
                               movlw    1
                               subwf    v___n_1,w
                               btfss    v__status, v__z
                               goto     l__l174
;   89        _usec_delay(_ten_us_delay1)
                               nop      
                               nop      
                               nop      
                               nop      
;   90      end if
                               return   
;   91    else     
l__l174
;   92       n = n - 1;
                               decf     v___n_1,f
;   97          _usec_delay(1)   
                               nop      
                               nop      
;  101       for n loop
                               movf     v___n_1,w
                               movwf    v__floop1
                               clrf     v__floop2
                               goto     l__l179
l__l178
;  103             _usec_delay(_ten_us_delay3)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    3
                               movwf    v__pic_temp
                               branchhi_clr l__l428
                               branchlo_clr l__l428
l__l428
                               decfsz   v__pic_temp,f
                               goto     l__l428
;  107       end loop
                               incf     v__floop2,f
l__l179
                               movf     v__floop2,w
                               subwf    v__floop1,w
                               btfss    v__status, v__z
                               goto     l__l178
;  108    end if
l__l172
;  110 end procedure
l__l171
                               return   
; C:\JALPack\lib/adc_channels.jal
;  176 end procedure
l__l209
; 3091    _debug "ADC channels config: independent pins, via ANS bits"
; 3123    procedure _adc_setup_pins() is
l__adc_setup_pins
; 3124    end procedure
                               return   
; 3133    procedure set_analog_pin(byte in an_pin_num) is
l_set_analog_pin
                               datalo_clr v___an_pin_num_1
                               movwf    v___an_pin_num_1
; 3135          if an_pin_num == 0 then
                               movf     v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l217
; 3136             JANSEL_ANS0 = true
                               datalo_set v_ansel ; ansel_ans0
                               bsf      v_ansel, 0 ; ansel_ans0
; 3137             pin_AN0_direction = input
                               bsf      v_trisa, 0 ; trisa_trisa0
; 3138          end if
; 3139       end if
l__l217
; 3141          if an_pin_num == 1 then
                               movlw    1
                               datalo_clr v___an_pin_num_1
                               subwf    v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l221
; 3142             JANSEL_ANS1 = true
                               datalo_set v_ansel ; ansel_ans1
                               bsf      v_ansel, 1 ; ansel_ans1
; 3143             pin_AN1_direction = input
                               bsf      v_trisa, 1 ; trisa_trisa1
; 3144          end if
; 3145       end if
l__l221
; 3147          if an_pin_num == 2 then
                               movlw    2
                               datalo_clr v___an_pin_num_1
                               subwf    v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l225
; 3148             JANSEL_ANS2 = true
                               datalo_set v_ansel ; ansel_ans2
                               bsf      v_ansel, 2 ; ansel_ans2
; 3149             pin_AN2_direction = input
                               bsf      v_trisa, 2 ; trisa_trisa2
; 3150          end if
; 3151       end if
l__l225
; 3153          if an_pin_num == 3 then
                               movlw    3
                               datalo_clr v___an_pin_num_1
                               subwf    v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l229
; 3154             JANSEL_ANS3 = true
                               datalo_set v_ansel ; ansel_ans3
                               bsf      v_ansel, 3 ; ansel_ans3
; 3155             pin_AN3_direction = input
                               bsf      v_trisa, 3 ; trisa_trisa3
; 3156          end if
; 3157       end if
l__l229
; 3159          if an_pin_num == 4 then
                               movlw    4
                               datalo_clr v___an_pin_num_1
                               subwf    v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l233
; 3160             JANSEL_ANS4 = true
                               datalo_set v_ansel ; ansel_ans4
                               bsf      v_ansel, 4 ; ansel_ans4
; 3161             pin_AN4_direction = input
                               bsf      v_trisa, 4 ; trisa_trisa4
; 3162          end if
; 3163       end if
l__l233
; 3165          if an_pin_num == 5 then
                               movlw    5
                               datalo_clr v___an_pin_num_1
                               subwf    v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l237
; 3166             JANSEL_ANS5 = true
                               datalo_set v_ansel ; ansel_ans5
                               bsf      v_ansel, 5 ; ansel_ans5
; 3167             pin_AN5_direction = input
                               bsf      v_trisb, 6 ; trisb_trisb6
; 3168          end if
; 3169       end if
l__l237
; 3171          if an_pin_num == 6 then
                               movlw    6
                               datalo_clr v___an_pin_num_1
                               subwf    v___an_pin_num_1,w
                               btfss    v__status, v__z
                               goto     l__l241
; 3172             JANSEL_ANS6 = true
                               datalo_set v_ansel ; ansel_ans6
                               bsf      v_ansel, 6 ; ansel_ans6
; 3173             pin_AN6_direction = input
                               bsf      v_trisb, 7 ; trisb_trisb7
; 3174          end if
; 3175       end if
l__l241
; 3317    end procedure
                               return   
; C:\JALPack\lib/adc.jal
;   93 function _adc_read(byte in adc_chan, bit in justify) return word is
l__adc_read
                               movwf    v___adc_chan_1
;  101       ADCON1_ADFM = justify                        -- ) of the ADCONx registers,
                               btfsc    v____bitbucket_7, 0 ; justify1
                               goto     l__l429
                               datalo_set v_adcon1 ; adcon1_adfm
                               bcf      v_adcon1, 7 ; adcon1_adfm
                               goto     l__l430
l__l429
                               datalo_set v_adcon1 ; adcon1_adfm
                               bsf      v_adcon1, 7 ; adcon1_adfm
l__l430
;  106    ADCON0_CHS = adc_chan                           -- select channel
                               datalo_clr v___adc_chan_1
                               rlf      v___adc_chan_1,w
                               movwf    v__pic_temp
                               rlf      v__pic_temp,f
                               rlf      v__pic_temp,f
                               movlw    56
                               andwf    v__pic_temp,f
                               movlw    199
                               andwf    v_adcon0,w
                               iorwf    v__pic_temp,w
                               movwf    v_adcon0
;  107    ADCON0_ADON = TRUE                              -- turn on ADC module
                               bsf      v_adcon0, 0 ; adcon0_adon
;  108    delay_10us(adc_conversion_delay)                -- wait acquisition time
                               movf     v_adc_conversion_delay,w
                               call     l_delay_10us
;  109    ADCON0_GO = TRUE                                -- start conversion
                               datalo_clr v_adcon0 ; adcon0_go
                               bsf      v_adcon0, 2 ; adcon0_go
;  110    while ADCON0_GO == TRUE loop                    -- wait until conversion completed
l__l350
                               btfsc    v_adcon0, 2 ; adcon0_go
;  111    end loop
                               goto     l__l350
l__l351
;  116       adc_byte[1] = ADRESH                         -- copy high order bits
                               movf     v_adresh,w
                               movwf    v_adc_byte+1
;  117       adc_byte[0] = ADRESL                         -- copy low order bits
                               datalo_set v_adresl
                               movf     v_adresl,w
                               datalo_clr v_adc_byte
                               movwf    v_adc_byte
;  129    if tad_value >= (ADC_MAX_TAD + ADC_MIN_TAD) / 2 then
                               movlw    38
                               subwf    v_tad_value,w
                               btfsc    v__status, v__z
                               goto     l__l432
                               btfss    v__status, v__c
                               goto     l__l356
l__l432
;  130       _usec_delay(2 * ADC_MAX_TAD)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    78
                               movwf    v__pic_temp
                               branchhi_clr l__l433
                               branchlo_clr l__l433
l__l433
                               decfsz   v__pic_temp,f
                               goto     l__l433
                               nop      
;  131    else
                               goto     l__l355
l__l356
;  132       _usec_delay(2 * ADC_MIN_TAD)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    19
                               movwf    v__pic_temp
                               branchhi_clr l__l434
                               branchlo_clr l__l434
l__l434
                               decfsz   v__pic_temp,f
                               goto     l__l434
                               nop      
                               nop      
;  133    end if
l__l355
;  134    ADCON0_ADON = false                             -- turn off ADC module
                               bcf      v_adcon0, 0 ; adcon0_adon
;  135    return adc_word                                 -- back to caller
                               movf     v_adc_word,w
                               movwf    v__pic_temp
                               movf     v_adc_word+1,w
                               movwf    v__pic_temp+1
;  136 end function
                               return   
;  146 function adc_read_low_res(byte in adc_chan) return byte is
l_adc_read_low_res
                               datalo_clr v___adc_chan_3
                               movwf    v___adc_chan_3
;  147    return byte(_adc_read(adc_chan, _ADC_JUSTIFY_LEFT) >> 8)    -- do conversion, return MSB
                               bcf      v____bitbucket_7, 0 ; justify1
                               movf     v___adc_chan_3,w
                               call     l__adc_read
                               datalo_clr v__pic_temp
                               movf     v__pic_temp,w
                               movwf    v____temp_18
                               movf     v__pic_temp+1,w
                               movwf    v____temp_18+1
                               movf     v____temp_18+1,w
                               movwf    v__pic_temp
                               clrf     v__pic_temp+1
                               movf     v__pic_temp,w
                               movwf    v____temp_18+2
                               movf     v____temp_18+2,w
;  148 end function
                               return   
;  261    end if
l__l392
;  262    _adc_setup_pins()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
; C:\JALPack\lib/adc_channels.jal
;   44    var byte vcfg_shadow = ADC_NVREF
                               datalo_clr v___vcfg_shadow_2
                               clrf     v___vcfg_shadow_2
;   56       ADCON1_VCFG = vcfg_shadow
                               swapf    v___vcfg_shadow_2,w
                               movwf    v__pic_temp
                               movlw    48
                               andwf    v__pic_temp,f
                               movlw    207
                               datalo_set v_adcon1
                               andwf    v_adcon1,w
                               datalo_clr v__pic_temp
                               iorwf    v__pic_temp,w
                               datalo_set v_adcon1
                               movwf    v_adcon1
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
; C:\JALPack\lib/adc.jal
;  263    _adc_vref()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
; C:\JALPack\lib/adc_clock.jal
;   86    var word tad_word = ADC_MIN_TAD              -- local value
                               movlw    16
                               datalo_clr v___tad_word_2
                               movwf    v___tad_word_2
                               clrf     v___tad_word_2+1
;  125          tad_word  = 16 * 10_000_000 / target_clock
                               movlw    20
                               movwf    v___tad_word_2
                               clrf     v___tad_word_2+1
;  126          jallib_adcs = 0b_101                   -- 16 Tosc
                               movlw    5
                               call     l__adcon0_adcs_put
;  160    tad_value = byte(tad_word)                   -- set global (byte) value
                               datalo_clr v___tad_word_2
                               movf     v___tad_word_2,w
                               movwf    v_tad_value
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
; C:\JALPack\lib/adc.jal
;  264    _adc_init_clock()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
; C:\JALPack\lib/adc.jal
;  242    adc_conversion_delay = 2 + adc_tc + adc_tcoff   -- Tamp seems to be a constant: 2usecs
                               movlw    21
                               movwf    v_adc_conversion_delay
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
; C:\JALPack\lib/adc.jal
;  265    _adc_init_acquisition_delay()
; I:\Proyectos electrónica\Programas JAL V2\E008_ADC_PIC16F88_3_in_No_Vref\adc_pic16f88_3_in_no_vref.jal
;   29 adc_init()
;   31 set_analog_pin(0) -- RA0/AN0 trabaja como análogo
                               movlw    0
                               call     l_set_analog_pin
;   33 set_analog_pin(4) -- RA4/AN4 trabaja como análogo
                               movlw    4
                               call     l_set_analog_pin
;   34 set_analog_pin(5) -- RB6/AN5 trabaja como análogo
                               movlw    5
                               call     l_set_analog_pin
;   40 forever loop
l__l412
;   41         medida = adc_read_low_res(0)
                               movlw    0
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   42         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   44         medida = adc_read_low_res(4)
                               movlw    4
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   45         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   47         medida = adc_read_low_res(5)
                               movlw    5
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   48         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   50         serial_hw_write(0)
                               movlw    0
                               call     l_serial_hw_write
;   52        _usec_delay(1000000)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    254
                               movwf    v__pic_temp
l__l435
                               movlw    28
                               movwf    v__pic_temp+1
l__l436
                               movlw    55
                               movwf    v__pic_temp+2
l__l437
                               branchhi_clr l__l437
                               branchlo_clr l__l437
                               decfsz   v__pic_temp+2,f
                               goto     l__l437
                               branchhi_clr l__l436
                               branchlo_clr l__l436
                               decfsz   v__pic_temp+1,f
                               goto     l__l436
                               branchhi_clr l__l435
                               branchlo_clr l__l435
                               decfsz   v__pic_temp,f
                               goto     l__l435
                               nop      
;   53 end loop
                               goto     l__l412
                               end
