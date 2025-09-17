; compiler: jal 2.4p (compiled Sep  3 2012)

; command line:  C:\JALPack\compiler\jalv2.exe I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal -s C:\JALPack\lib -no-variable-reuse
                                list p=16f877, r=dec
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
v_trisa_trisa5                 EQU 0x0085  ; trisa_trisa5-->trisa:5
v_trisa_trisa3                 EQU 0x0085  ; trisa_trisa3-->trisa:3
v_trisa_trisa2                 EQU 0x0085  ; trisa_trisa2-->trisa:2
v_trisa_trisa1                 EQU 0x0085  ; trisa_trisa1-->trisa:1
v_trisa_trisa0                 EQU 0x0085  ; trisa_trisa0-->trisa:0
v_trisc                        EQU 0x0087  ; trisc
v_trisc_trisc7                 EQU 0x0087  ; trisc_trisc7-->trisc:7
v_trisc_trisc6                 EQU 0x0087  ; trisc_trisc6-->trisc:6
v_trise                        EQU 0x0089  ; trise
v_trise_trise0                 EQU 0x0089  ; trise_trise0-->trise:0
v_pie1                         EQU 0x008c  ; pie1
v_pie1_rcie                    EQU 0x008c  ; pie1_rcie-->pie1:5
v_pie1_txie                    EQU 0x008c  ; pie1_txie-->pie1:4
v_txsta                        EQU 0x0098  ; txsta
v_txsta_txen                   EQU 0x0098  ; txsta_txen-->txsta:5
v_txsta_brgh                   EQU 0x0098  ; txsta_brgh-->txsta:2
v_spbrg                        EQU 0x0099  ; spbrg
v_adresl                       EQU 0x009e  ; adresl
v_adcon1                       EQU 0x009f  ; adcon1
v_adcon1_adfm                  EQU 0x009f  ; adcon1_adfm-->adcon1:7
v_adc_min_tad                  EQU 16
v_tad_value                    EQU 0x0023  ; tad_value
v_adc_conversion_delay         EQU 0x0024  ; adc_conversion_delay
v__adc_justify_left            EQU 0
v_medida                       EQU 0x0025  ; medida
v____temp_45                   EQU 0
v__bitbucket                   EQU 0x0026  ; _bitbucket
v__pic_temp                    EQU 0x0020  ; _pic_temp-->_pic_state
v__pic_state                   EQU 0x0020  ; _pic_state
v___tad_word_2                 EQU 0x0027  ; tad_word
v___adc_word_1                 EQU 0       ; adc_read_bytes(): adc_word
v____temp_44                   EQU 0       ; adc_read_bytes(): _temp
v___adc_chan_3                 EQU 0x002d  ; adc_read_low_res:adc_chan
v____temp_41                   EQU 0x002e  ; adc_read_low_res:_temp
v___adc_chan_1                 EQU 0x0031  ; _adc_read:adc_chan
v___justify_1                  EQU 0x0034  ; _adc_read:justify-->_bitbucket7:0
v_adc_word                     EQU 0x0032  ; _adc_read:adc_word
v_adc_byte                     EQU 0x0032  ; _adc_read:adc_byte-->adc_word
v____bitbucket_7               EQU 0x0034  ; _adc_read:_bitbucket
v___data_3                     EQU 0       ; serial_hw_write_word(): data
v___data_1                     EQU 0x0035  ; serial_hw_write:data
v_usart_div                    EQU 64      ; _calculate_and_set_baudrate(): usart_div
v___n_3                        EQU 0x0036  ; delay_1ms:n
v__floop3                      EQU 0x0038  ; delay_1ms:_floop3
v__floop4                      EQU 0x003a  ; delay_1ms:_floop4
v___n_1                        EQU 0x003c  ; delay_10us:n
v__floop1                      EQU 0x003d  ; delay_10us:_floop1
v__floop2                      EQU 0x003e  ; delay_10us:_floop2
;   13 include 16f877
                               org      0
l__main
;   20 enable_digital_io()
; C:\JALPack\lib/16f877.jal
;  987    ADCON0 = 0b0000_0000         -- disable ADC
                               clrf     v_adcon0
;  988    ADCON1 = 0b0000_0111         -- digital I/O
                               movlw    7
                               datalo_set v_adcon1
                               movwf    v_adcon1
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/16f877.jal
;  995    adc_off()
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   20 enable_digital_io()
; C:\JALPack\lib/delay.jal
;   26 procedure delay_1us() is
                               goto     l__l277
;   83 procedure delay_10us(byte in n) is
l_delay_10us
                               movwf    v___n_1
;   84    if n==0 then
                               movf     v___n_1,w
                               btfsc    v__status, v__z
;   85       return
                               return   
;   86    elsif n==1 then
l__l185
                               movlw    1
                               subwf    v___n_1,w
                               btfss    v__status, v__z
                               goto     l__l186
;   89        _usec_delay(_ten_us_delay1)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    10
                               movwf    v__pic_temp
                               branchhi_clr l__l511
                               branchlo_clr l__l511
l__l511
                               decfsz   v__pic_temp,f
                               goto     l__l511
;   90      end if
                               return   
;   91    else     
l__l186
;   92       n = n - 1;
                               decf     v___n_1,f
;   95          _usec_delay(_ten_us_delay2)   
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    6
                               movwf    v__pic_temp
                               branchhi_clr l__l512
                               branchlo_clr l__l512
l__l512
                               decfsz   v__pic_temp,f
                               goto     l__l512
                               nop      
                               nop      
;  101       for n loop
                               movf     v___n_1,w
                               movwf    v__floop1
                               clrf     v__floop2
                               goto     l__l192
l__l191
;  103             _usec_delay(_ten_us_delay3)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    13
                               movwf    v__pic_temp
                               branchhi_clr l__l513
                               branchlo_clr l__l513
l__l513
                               decfsz   v__pic_temp,f
                               goto     l__l513
                               nop      
;  107       end loop
                               incf     v__floop2,f
l__l192
                               movf     v__floop2,w
                               subwf    v__floop1,w
                               btfss    v__status, v__z
                               goto     l__l191
;  108    end if
l__l184
;  110 end procedure
l__l183
                               return   
;  113 procedure delay_1ms(word in n) is
l_delay_1ms
;  115    for n loop
                               movf     v___n_3,w
                               movwf    v__floop3
                               movf     v___n_3+1,w
                               movwf    v__floop3+1
                               clrf     v__floop4
                               clrf     v__floop4+1
                               goto     l__l199
l__l198
;  117          _usec_delay(_one_ms_delay)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    6
                               movwf    v__pic_temp
l__l514
                               movlw    165
                               movwf    v__pic_temp+1
l__l515
                               branchhi_clr l__l515
                               branchlo_clr l__l515
                               decfsz   v__pic_temp+1,f
                               goto     l__l515
                               branchhi_clr l__l514
                               branchlo_clr l__l514
                               decfsz   v__pic_temp,f
                               goto     l__l514
                               nop      
;  121    end loop
                               incf     v__floop4,f
                               btfsc    v__status, v__z
                               incf     v__floop4+1,f
l__l199
                               movf     v__floop4,w
                               subwf    v__floop3,w
                               movwf    v__pic_temp
                               movf     v__floop4+1,w
                               subwf    v__floop3+1,w
                               iorwf    v__pic_temp,w
                               btfss    v__status, v__z
                               goto     l__l198
;  122 end procedure
                               return   
; C:\JALPack\lib/usart_common.jal
;   58 procedure _calculate_and_set_baudrate() is
l__calculate_and_set_baudrate
;  112                SPBRGL = byte(usart_div)
                               movlw    64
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
l__l239
                               btfss    v_pir1, 4 ; pir1_txif
                               goto     l__l239
l__l240
;   98    TXREG = data                                    -- transfer data
                               movf     v___data_1,w
                               movwf    v_txreg
;   99 end procedure
                               return   
;  207 end function
l__l277
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   26 serial_hw_init()
                               call     l_serial_hw_init
; C:\JALPack\lib/adc_channels.jal
;  188    _debug "ADC channels config: dependent pins, via PCFG bits"
; 2814       _debug "Vref config is included in PCFG bits selection"
; 2815       procedure _adc_vref() is
                               goto     l__l442
l__adc_vref
; 2816       end procedure
                               return   
; C:\JALPack\lib/adc.jal
;   93 function _adc_read(byte in adc_chan, bit in justify) return word is
l__adc_read
                               movwf    v___adc_chan_1
;  101       ADCON1_ADFM = justify                        -- ) of the ADCONx registers,
                               btfsc    v____bitbucket_7, 0 ; justify1
                               goto     l__l516
                               datalo_set v_adcon1 ; adcon1_adfm
                               bcf      v_adcon1, 7 ; adcon1_adfm
                               goto     l__l517
l__l516
                               datalo_set v_adcon1 ; adcon1_adfm
                               bsf      v_adcon1, 7 ; adcon1_adfm
l__l517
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
l__l364
                               btfsc    v_adcon0, 2 ; adcon0_go
;  111    end loop
                               goto     l__l364
l__l365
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
                               goto     l__l519
                               btfss    v__status, v__c
                               goto     l__l370
l__l519
;  130       _usec_delay(2 * ADC_MAX_TAD)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    198
                               movwf    v__pic_temp
                               branchhi_clr l__l520
                               branchlo_clr l__l520
l__l520
                               decfsz   v__pic_temp,f
                               goto     l__l520
                               nop      
;  131    else
                               goto     l__l369
l__l370
;  132       _usec_delay(2 * ADC_MIN_TAD)
                               datalo_clr v__pic_temp
                               datahi_clr v__pic_temp
                               movlw    51
                               movwf    v__pic_temp
                               branchhi_clr l__l521
                               branchlo_clr l__l521
l__l521
                               decfsz   v__pic_temp,f
                               goto     l__l521
                               nop      
                               nop      
;  133    end if
l__l369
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
                               movwf    v____temp_41
                               movf     v__pic_temp+1,w
                               movwf    v____temp_41+1
                               movf     v____temp_41+1,w
                               movwf    v__pic_temp
                               clrf     v__pic_temp+1
                               movf     v__pic_temp,w
                               movwf    v____temp_41+2
                               movf     v____temp_41+2,w
;  148 end function
                               return   
;  261    end if
l__l442
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
; C:\JALPack\lib/adc_channels.jal
; 2429          var bit*4 one_vref = 0
                               movlw    240
                               datalo_clr v__bitbucket
                               andwf    v__bitbucket,f
; 2454             pin_AN5_direction = input
                               datalo_set v_trise ; trise_trise0
                               bsf      v_trise, 0 ; trise_trise0
; 2455             pin_AN4_direction = input
                               bsf      v_trisa, 5 ; trisa_trisa5
; 2456             pin_AN2_direction = input
                               bsf      v_trisa, 2 ; trisa_trisa2
; 2457             pin_AN3_direction = input
                               bsf      v_trisa, 3 ; trisa_trisa3
; 2458             pin_AN0_direction = input
                               bsf      v_trisa, 0 ; trisa_trisa0
; 2459             pin_AN1_direction = input
                               bsf      v_trisa, 1 ; trisa_trisa1
; 2793          one_vref = ADC_PCFG_MAP[idx + ONE_VREF_SHIFT]
                               movlw    240
                               datalo_clr v__bitbucket
                               andwf    v__bitbucket,w
                               iorlw    10
                               movwf    v__bitbucket
; 2794          ADCON1_PCFG = one_vref
                               movlw    15
                               andwf    v__bitbucket,w
                               movwf    v__pic_temp
                               movlw    15
                               andwf    v__pic_temp,w
                               movwf    v__pic_temp+1
                               movlw    240
                               datalo_set v_adcon1
                               andwf    v_adcon1,w
                               datalo_clr v__pic_temp+1
                               iorwf    v__pic_temp+1,w
                               datalo_set v_adcon1
                               movwf    v_adcon1
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
; C:\JALPack\lib/adc.jal
;  262    _adc_setup_pins()
;  263    _adc_vref()
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
; C:\JALPack\lib/adc_clock.jal
;   86    var word tad_word = ADC_MIN_TAD              -- local value
                               movlw    16
                               datalo_clr v___tad_word_2
                               movwf    v___tad_word_2
                               clrf     v___tad_word_2+1
;  147          tad_word  = 32 * 10_000_000 / target_clock
                               movlw    16
                               movwf    v___tad_word_2
                               clrf     v___tad_word_2+1
;  148          jallib_adcs = 0b_10
                               movlw    63
                               andwf    v_adcon0,w
                               iorlw    128
                               movwf    v_adcon0
;  160    tad_value = byte(tad_word)                   -- set global (byte) value
                               movf     v___tad_word_2,w
                               movwf    v_tad_value
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
; C:\JALPack\lib/adc.jal
;  264    _adc_init_clock()
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
; C:\JALPack\lib/adc.jal
;  242    adc_conversion_delay = 2 + adc_tc + adc_tcoff   -- Tamp seems to be a constant: 2usecs
                               movlw    21
                               movwf    v_adc_conversion_delay
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
; C:\JALPack\lib/adc.jal
;  265    _adc_init_acquisition_delay()
; I:\Proyectos electrónica\Programas JAL V2\E007_ADC_PIC16F877_5_In_1_Vref\adc_pic16f877_5_in_1_Vref.jal
;   32 adc_init()
;   36 forever loop
l__l498
;   37         medida = adc_read_low_res(0) -- Entrada 1: AN0
                               movlw    0
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   38         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   40         medida = adc_read_low_res(1) -- Entrada 2: AN1
                               movlw    1
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   41         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   43         medida = adc_read_low_res(2) -- Entrada 3: AN2
                               movlw    2
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   44         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   46         medida = adc_read_low_res(4) -- Entrada 4: AN4
                               movlw    4
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   47         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   49         medida = adc_read_low_res(5) -- Entrada 5: AN5
                               movlw    5
                               call     l_adc_read_low_res
                               datalo_clr v_medida
                               movwf    v_medida
;   50         serial_hw_write(medida)
                               movf     v_medida,w
                               call     l_serial_hw_write
;   52         serial_hw_write(0)     -- Envio de h'00' para separar el valor de las
                               movlw    0
                               call     l_serial_hw_write
;   54         delay_1ms(200)
                               movlw    200
                               datalo_clr v___n_3
                               movwf    v___n_3
                               clrf     v___n_3+1
                               call     l_delay_1ms
;   55 end loop
                               goto     l__l498
                               end
