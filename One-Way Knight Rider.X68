*-----------------------------------------------------------
* Title      : One-Way Knight Rider
* Written by :
* Date       :
* Description: runs one LED from left to right and repeats
*-----------------------------------------------------------
    ORG    $1000
START:                  ; first instruction of program

    MOVEQ #1,D0

LOOP:

    MOVE.B D0,$200000

    MOVE.L #200000,D1
    
DELAY:

    SUBQ.L #1,D1
    BNE DELAY
    
    LSL.B #1,D0
    BNE LOOP
    
    MOVEQ #1,D0
    BRA LOOP

    SIMHALT             ; halt simulator

* Put variables and constants here

    END    START        ; last line of source



*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
