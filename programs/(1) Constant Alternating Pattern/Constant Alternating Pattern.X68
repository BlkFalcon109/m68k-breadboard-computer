*-----------------------------------------------------------
* Title      : Constant Alternating Pattern
* Written by :
* Date       :
* Description: displays pattern 10101010 for hardware debugging purposes
*-----------------------------------------------------------
    ORG    $01FF00
START:                  ; first instruction of program

    MOVE.B #$AA,$200000
forever: BRA FOREVER

    SIMHALT             ; halt simulator

* Put variables and constants here

    END    START        ; last line of source

*~Font name~Courier New~
*~Font size~10~
*~Tab type~1~
*~Tab size~4~
