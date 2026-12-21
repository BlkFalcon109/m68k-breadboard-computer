*-----------------------------------------------------------
* Title      : Bouncing Ball Simulation w/o Gradient
* Written by :
* Date       :
* Description: physics simulation without external inputs
*-----------------------------------------------------------
    ORG    $01FC00
    
START:                  ; first instruction of program

    MOVEQ #0,D0         ; initialize registers
    MOVE.L #127,D1
    MOVE.L #$5A31,D2
    MOVEQ #1,D3
    
    MOVE.B D3,LED_REG   ; light starting LED
    
    
PHYSICS:
    
    SUB.L #GRAVITY,D1   ; update velocity and position
    ADD.L D1,D0
    
    TST.L D0            ; check for bounce
    BLT BOUNCE
    
    BRA UPD_DISPLAY     ; go to display process
     
     
BOUNCE:

    NEG.L D0            ; reflect ball
    NEG.L D1

    MOVE.L D1,D5        ; tax velocity by %25
    LSR.L #2,D5
    SUB.L D5,D1
    
    CMP.L #48,D1        ; check for resting velocity
    BLT RESTING
    
    BRA UPD_DISPLAY     ; go to display process
     
     
RESTING:

    MOVE.L #0,D0        ; reset velocity and position vectors
    MOVE.L #0,D1
    
    MOVE.B #1,LED_REG   ; light ground LED
    
    MOVEQ #7,D6         ; load counter for 8 reps (complete new byte)
STEP:
    LSR.W #1,D2         ; randomize
    BCC.B NOX
    EORI.W #$B400,D2
NOX:
    DBRA D6,STEP
    
    MOVE.L D2,D1        ; set velocity to random
    ANDI.L #63,D1       ; truncate to [0,63]
    ADDI.L #64,D1       ; set baseline of 64
    
    MOVE.L D2,D4        ; set rest delay to random
    LSL.L #4,D4         ; extend to max of 1048560
    ADDI.L #$90000,D4   ; set baseline of 589824
    
RESTING_DELAY:
    SUBQ.L #1,D4        ; execute random delay
    BNE RESTING_DELAY
    
    
UPD_DISPLAY:
    
    MOVE.L D0,D7        ; identify which LED is on
    LSR.L #8,D7
    
    MOVEQ #1,D3         ; set up pattern
    LSL.L D7,D3
    
    MOVE.B D3,LED_REG   ; display pattern
    
   
HANDLING:
    
    MOVE.L #$22B8,D7    ; program delay
PROGRAM_DELAY:
    SUBQ.L #1,D7
    BNE PROGRAM_DELAY
    
    BRA PHYSICS         ; restart loop
    
    
    
    
    SIMHALT             ; halt simulator


GRAVITY EQU 4

LED_REG EQU $200000


    END    START        ; last line of source




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
