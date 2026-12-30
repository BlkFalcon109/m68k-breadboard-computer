## Main Issue
Moving into the rewire of the computer, I first needed to improve the glue logic on the LED latch as it appeared to be a little finicky.

## Process
Before wiring up the address and data buses, I first tested the glue logic for the LED latch separately, using DIP switches to mimic AS, UDS, R/W, and A21-23 hooked up to the 138.

This testing revealed that the LEDs would occasionally unlatch when the 138 selected the LEDs, even if the other signals were supposed to be keeping the latch closed.

Due to this, I rewired the glue logic cleanly, adding a 74HC32 to keep the logic sound, as shown below in logic gates and actual wiring.

<image src="/media/(4) second computer/second computer boolean glue logic.png" alt="LED Boolean Logic" width="400"><image src="/media/(4) second computer/second computer glue logic.png" alt="LED Glue Logic" width="300">

## Plan
With the glue logic now completely sound, I moved on to finishing up the rest of the computer rewire and checking on other modules before booting the computer back up.

## Hindsight
In retrospect, this version of glue logic was a large improvement that was theoretically and functionally sound, compared to the gimmicky glue logic of the first computer build. Using the additional chip did make the LEDs take up nearly a whole breadboard on their own, but the tradeoff was worth it.