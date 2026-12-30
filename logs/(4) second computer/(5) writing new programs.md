## Main Issue
At this point, the computer was fully functional and capable of executing code, so I now focused on writing new programs for the current hardware.

## Process
Writing the programs by hand and converting them into machine code on paper was too slow for larger program development, so I looked online for tools and eventually settled on EASy68K Assembler. From here, I learned some assembly for the m68k, utilizing Copilot to understand the basic instruction including MOVE, ADD, SUB, and their variants.

My first program was a simple LED driver which shifted a lit LED left and then looped it when it got to the far end of the 8 LEDs.

After that, I wrote a more complicated program which simulated the physics of a bouncing ball and drove the LEDs to display the ball's position. Upon reaching resting state, the ball would wait for a random amount of time before starting again with a random upward velocity.

<image src="/programs/(2) One-Way Knight Rider/one-way knight rider demo gif.gif" alt="One-Way Knight Rider" width="300"><image src="/programs/(3) Bouncing Ball Physics Simulation/bouncing ball physics simulation demo gif.gif" alt="Bouncing Ball Physics Simulation" width="300">

## Plan
Moving on from here, I intend to upgrade the hardware of the computer, introducing DIP switches and several push buttons to introduce user inputs into the programs. I believe this will let me add much more complexity to the computer, and shouldn't be too hard an addition considering my experience with the latch and glue logic of the LEDs, and m68k assembly programming.

## Hindsight
The programs were good demonstrations of functionality, but moving on, I intend to find a way other than by hand to input machine code from the assembler into the EPROM programmer. This could get tedious when programs get much larger or I start using C to program potentially.