## Main Issue
After debugging of the second computer build wasn't successful at first, I then moved on to investigating individual parts, starting with the contents of the EPROM.

## Process
The build for this was simple, and only consisted of the EPROM, some DIP switches with pull-down resistors, and LEDs. After building it, I then went through word addresses, comparing the values on the LEDs to the ones I programmed.

This revealed the main fault of the computer here, in that individual words had their first and last bytes swapped from what I programmed to what was in the EPROM. More on this is detailed in a previous log: [First Computer Debugging](</logs/(3) first computer/(4) debugging first computer build.md>).

<image src="/media/(4) second computer/separate ROM test.png" alt="EPROM Testing" width="300">

## Plan
In light of this, I immediately erased the EPROM and swapped every two bytes in the programmer. Plugging in the reprogrammed EPROM into the computer automatically worked, displaying 10101010 on the LED register.

<image src="/media/(4) second computer/constant alternating pattern image.png" alt="First Program Success" width="300"><image src="/programs/(1) Constant Alternating Pattern/constant alternating pattern demo gif.gif" alt="Constant Alternating Pattern" width="300">

## Hindsight
This really was the key breakthrough in the whole project, allowing me to move on from debugging to writing new programs and advancing the hardware of the computer. Moving on from this, I utilized the word programming mode of the EPROM, in comparison to the byte programming I was doing before. This allowed me to enter words with every two bytes in the correct order compared to every two bytes being swapped in byte programming mode.