*-----------------------------------------------------------
* Title      : One-Way Knight Rider
* Written by :
* Date       :
* Description: runs one LED from left to right and repeats
*-----------------------------------------------------------
    ORG    $01FE00
START:                  ; first instruction of program

    MOVEQ #1,D0         ; initialize pattern register

LOOP:

    MOVE.B D0,$200000   ; display register contents

    MOVE.L #200000,D1   ; load delay
    
DELAY:

    SUBQ.L #1,D1        ; execute delay
    BNE DELAY
    
    LSL.B #1,D0         ; shift pattern left
    BNE LOOP            ; check if pattern ran off
    
    MOVEQ #1,D0         ; restart pattern
    BRA LOOP

    SIMHALT             ; halt simulator

* Put variables and constants here

    END    START        ; last line of source




*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
