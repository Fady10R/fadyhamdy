
_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Embedded.c,2 :: 		void interrupt(){
;Embedded.c,3 :: 		if (INTF_bit==1){
	BTFSS      INTF_bit+0, BitPos(INTF_bit+0)
	GOTO       L_interrupt0
;Embedded.c,4 :: 		INTF_bit=0;
	BCF        INTF_bit+0, BitPos(INTF_bit+0)
;Embedded.c,5 :: 		if(q==1){
	MOVLW      0
	XORWF      Embedded_q+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__interrupt46
	MOVLW      1
	XORWF      Embedded_q+0, 0
L__interrupt46:
	BTFSS      STATUS+0, 2
	GOTO       L_interrupt1
;Embedded.c,6 :: 		portd = 0b00000000;
	CLRF       PORTD+0
;Embedded.c,7 :: 		portd.b1=1;
	BSF        PORTD+0, 1
;Embedded.c,8 :: 		portd.b3=1;
	BSF        PORTD+0, 3
;Embedded.c,9 :: 		delay_ms(3000);
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_interrupt2:
	DECFSZ     R13+0, 1
	GOTO       L_interrupt2
	DECFSZ     R12+0, 1
	GOTO       L_interrupt2
	DECFSZ     R11+0, 1
	GOTO       L_interrupt2
	NOP
;Embedded.c,10 :: 		portd.b1=0;
	BCF        PORTD+0, 1
;Embedded.c,11 :: 		portd.b2=1;
	BSF        PORTD+0, 2
;Embedded.c,12 :: 		q=~q;
	COMF       Embedded_q+0, 1
	COMF       Embedded_q+1, 1
;Embedded.c,13 :: 		}
	GOTO       L_interrupt3
L_interrupt1:
;Embedded.c,15 :: 		portd = 0b00000000;
	CLRF       PORTD+0
;Embedded.c,16 :: 		portd.b4=1;
	BSF        PORTD+0, 4
;Embedded.c,17 :: 		portd.b0=1;
	BSF        PORTD+0, 0
;Embedded.c,18 :: 		delay_ms(3000);
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_interrupt4:
	DECFSZ     R13+0, 1
	GOTO       L_interrupt4
	DECFSZ     R12+0, 1
	GOTO       L_interrupt4
	DECFSZ     R11+0, 1
	GOTO       L_interrupt4
	NOP
;Embedded.c,19 :: 		portd.b4=0;
	BCF        PORTD+0, 4
;Embedded.c,20 :: 		portd.b5=1;
	BSF        PORTD+0, 5
;Embedded.c,21 :: 		q =~q;
	COMF       Embedded_q+0, 1
	COMF       Embedded_q+1, 1
;Embedded.c,22 :: 		}
L_interrupt3:
;Embedded.c,23 :: 		}
L_interrupt0:
;Embedded.c,24 :: 		}
L_end_interrupt:
L__interrupt45:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;Embedded.c,25 :: 		void main(){
;Embedded.c,28 :: 		0b00010010,0b00010001,0b000010000,0b00001001,0b00001000,0b00000111,0b00000110,0b00000101,0b00000100,0b00000011,0b00000010,0b00000001,0b00000000};
	MOVLW      ?ICSmain_numlis1_L0+0
	MOVWF      ___DoICPAddr+0
	MOVLW      hi_addr(?ICSmain_numlis1_L0+0)
	MOVWF      ___DoICPAddr+1
	MOVLW      main_numlis1_L0+0
	MOVWF      FSR
	MOVLW      44
	MOVWF      R0+0
	CALL       ___CC2DW+0
;Embedded.c,31 :: 		adcon1 =0b0111;
	MOVLW      7
	MOVWF      ADCON1+0
;Embedded.c,32 :: 		trisb = 0b00000000;
	CLRF       TRISB+0
;Embedded.c,33 :: 		trisc = 0b00000000;
	CLRF       TRISC+0
;Embedded.c,34 :: 		trisd = 0b00000000;
	CLRF       TRISD+0
;Embedded.c,35 :: 		trisa = 0b111111;
	MOVLW      63
	MOVWF      TRISA+0
;Embedded.c,36 :: 		portb = 0b00000000;
	CLRF       PORTB+0
;Embedded.c,37 :: 		portc = 0b00000000;
	CLRF       PORTC+0
;Embedded.c,38 :: 		portd = 0b00000000;
	CLRF       PORTD+0
;Embedded.c,39 :: 		for(;;){
L_main5:
;Embedded.c,40 :: 		while(porta.b0==0){
L_main8:
	BTFSC      PORTA+0, 0
	GOTO       L_main9
;Embedded.c,41 :: 		while(porta.b1==1){
L_main10:
	BTFSS      PORTA+0, 1
	GOTO       L_main11
;Embedded.c,42 :: 		for (i=0;i<=23;i++){
	CLRF       R1+0
L_main12:
	MOVF       R1+0, 0
	SUBLW      23
	BTFSS      STATUS+0, 0
	GOTO       L_main13
;Embedded.c,43 :: 		delay_ms(100);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main15:
	DECFSZ     R13+0, 1
	GOTO       L_main15
	DECFSZ     R12+0, 1
	GOTO       L_main15
	DECFSZ     R11+0, 1
	GOTO       L_main15
	NOP
;Embedded.c,44 :: 		if(porta.b0==1||porta.b1==0){
	BTFSC      PORTA+0, 0
	GOTO       L__main43
	BTFSS      PORTA+0, 1
	GOTO       L__main43
	GOTO       L_main18
L__main43:
;Embedded.c,45 :: 		portc = 0b11111111;
	MOVLW      255
	MOVWF      PORTC+0
;Embedded.c,46 :: 		portd = 0b00000000;
	CLRF       PORTD+0
;Embedded.c,47 :: 		break;}
	GOTO       L_main13
L_main18:
;Embedded.c,48 :: 		portc = 0b00000000;
	CLRF       PORTC+0
;Embedded.c,49 :: 		portb = numlis1[i];
	MOVF       R1+0, 0
	ADDLW      main_numlis1_L0+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;Embedded.c,50 :: 		delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main19:
	DECFSZ     R13+0, 1
	GOTO       L_main19
	DECFSZ     R12+0, 1
	GOTO       L_main19
	DECFSZ     R11+0, 1
	GOTO       L_main19
	NOP
	NOP
;Embedded.c,51 :: 		portd.b4=0;
	BCF        PORTD+0, 4
;Embedded.c,52 :: 		portd.b1=0;
	BCF        PORTD+0, 1
;Embedded.c,53 :: 		portd.b2=0;
	BCF        PORTD+0, 2
;Embedded.c,54 :: 		portd.b0=1;
	BSF        PORTD+0, 0
;Embedded.c,55 :: 		if(i<20){
	MOVLW      20
	SUBWF      R1+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_main20
;Embedded.c,56 :: 		portd.b3=0;
	BCF        PORTD+0, 3
;Embedded.c,57 :: 		portd.b5=1;
	BSF        PORTD+0, 5
;Embedded.c,58 :: 		}
	GOTO       L_main21
L_main20:
;Embedded.c,60 :: 		portd.b5=0;
	BCF        PORTD+0, 5
;Embedded.c,61 :: 		portd.b4=1;
	BSF        PORTD+0, 4
;Embedded.c,62 :: 		}
L_main21:
;Embedded.c,42 :: 		for (i=0;i<=23;i++){
	INCF       R1+0, 1
;Embedded.c,63 :: 		}
	GOTO       L_main12
L_main13:
;Embedded.c,64 :: 		for (j=0;j<=15;j++){
	CLRF       R2+0
L_main22:
	MOVF       R2+0, 0
	SUBLW      15
	BTFSS      STATUS+0, 0
	GOTO       L_main23
;Embedded.c,65 :: 		delay_ms(100);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main25:
	DECFSZ     R13+0, 1
	GOTO       L_main25
	DECFSZ     R12+0, 1
	GOTO       L_main25
	DECFSZ     R11+0, 1
	GOTO       L_main25
	NOP
;Embedded.c,66 :: 		if(porta.b0==1||porta.b1==0){
	BTFSC      PORTA+0, 0
	GOTO       L__main42
	BTFSS      PORTA+0, 1
	GOTO       L__main42
	GOTO       L_main28
L__main42:
;Embedded.c,67 :: 		portc = 0b11111111;
	MOVLW      255
	MOVWF      PORTC+0
;Embedded.c,68 :: 		portd = 0b00000000;
	CLRF       PORTD+0
;Embedded.c,69 :: 		break;}
	GOTO       L_main23
L_main28:
;Embedded.c,70 :: 		portb = numlis2[j];
	MOVF       R2+0, 0
	ADDLW      main_numlis2_L0+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;Embedded.c,71 :: 		delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main29:
	DECFSZ     R13+0, 1
	GOTO       L_main29
	DECFSZ     R12+0, 1
	GOTO       L_main29
	DECFSZ     R11+0, 1
	GOTO       L_main29
	NOP
	NOP
;Embedded.c,72 :: 		portd.b4=0;
	BCF        PORTD+0, 4
;Embedded.c,73 :: 		portd.b3=1;
	BSF        PORTD+0, 3
;Embedded.c,74 :: 		if(j<3){
	MOVLW      3
	SUBWF      R2+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_main30
;Embedded.c,75 :: 		portd.b0=0;
	BCF        PORTD+0, 0
;Embedded.c,76 :: 		portd.b1=1;
	BSF        PORTD+0, 1
;Embedded.c,77 :: 		}
	GOTO       L_main31
L_main30:
;Embedded.c,79 :: 		portd.b0=0;
	BCF        PORTD+0, 0
;Embedded.c,80 :: 		portd.b1=0;
	BCF        PORTD+0, 1
;Embedded.c,81 :: 		portd.b2=1;
	BSF        PORTD+0, 2
;Embedded.c,82 :: 		}
L_main31:
;Embedded.c,64 :: 		for (j=0;j<=15;j++){
	INCF       R2+0, 1
;Embedded.c,83 :: 		}
	GOTO       L_main22
L_main23:
;Embedded.c,84 :: 		for (x=0;x<=3;x++){
	CLRF       R3+0
L_main32:
	MOVF       R3+0, 0
	SUBLW      3
	BTFSS      STATUS+0, 0
	GOTO       L_main33
;Embedded.c,85 :: 		delay_ms(100);
	MOVLW      2
	MOVWF      R11+0
	MOVLW      4
	MOVWF      R12+0
	MOVLW      186
	MOVWF      R13+0
L_main35:
	DECFSZ     R13+0, 1
	GOTO       L_main35
	DECFSZ     R12+0, 1
	GOTO       L_main35
	DECFSZ     R11+0, 1
	GOTO       L_main35
	NOP
;Embedded.c,86 :: 		if(porta.b0==1||porta.b1==0){
	BTFSC      PORTA+0, 0
	GOTO       L__main41
	BTFSS      PORTA+0, 1
	GOTO       L__main41
	GOTO       L_main38
L__main41:
;Embedded.c,87 :: 		portc = 0b11111111;
	MOVLW      255
	MOVWF      PORTC+0
;Embedded.c,88 :: 		portd = 0b00000000;
	CLRF       PORTD+0
;Embedded.c,89 :: 		break;}
	GOTO       L_main33
L_main38:
;Embedded.c,90 :: 		portb = numlis3[x];
	MOVF       R3+0, 0
	ADDLW      main_numlis3_L0+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;Embedded.c,91 :: 		delay_ms(500);
	MOVLW      6
	MOVWF      R11+0
	MOVLW      19
	MOVWF      R12+0
	MOVLW      173
	MOVWF      R13+0
L_main39:
	DECFSZ     R13+0, 1
	GOTO       L_main39
	DECFSZ     R12+0, 1
	GOTO       L_main39
	DECFSZ     R11+0, 1
	GOTO       L_main39
	NOP
	NOP
;Embedded.c,92 :: 		portd.b3=0;
	BCF        PORTD+0, 3
;Embedded.c,93 :: 		portd.b2=0;
	BCF        PORTD+0, 2
;Embedded.c,94 :: 		portd.b4=1;
	BSF        PORTD+0, 4
;Embedded.c,95 :: 		portd.b1=1;
	BSF        PORTD+0, 1
;Embedded.c,84 :: 		for (x=0;x<=3;x++){
	INCF       R3+0, 1
;Embedded.c,96 :: 		}
	GOTO       L_main32
L_main33:
;Embedded.c,97 :: 		}
	GOTO       L_main10
L_main11:
;Embedded.c,99 :: 		if (porta.b1==0){
	BTFSC      PORTA+0, 1
	GOTO       L_main40
;Embedded.c,100 :: 		portb = 0b00000000;
	CLRF       PORTB+0
;Embedded.c,101 :: 		trisb.b0=1;
	BSF        TRISB+0, 0
;Embedded.c,102 :: 		gie_bit=1;
	BSF        GIE_bit+0, BitPos(GIE_bit+0)
;Embedded.c,103 :: 		inte_bit=1;
	BSF        INTE_bit+0, BitPos(INTE_bit+0)
;Embedded.c,104 :: 		intedg_bit=1;
	BSF        INTEDG_bit+0, BitPos(INTEDG_bit+0)
;Embedded.c,106 :: 		}
L_main40:
;Embedded.c,108 :: 		}
	GOTO       L_main8
L_main9:
;Embedded.c,110 :: 		}
	GOTO       L_main5
;Embedded.c,111 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
