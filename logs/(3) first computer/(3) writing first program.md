## Main Issue
With the computer being wired up and the power supply stabilized, I needed to decide what the first program would be and figure out how to write it.

## Process
The first decisions I made for the programming, including SSP and PC management, are documented in the following file: [Memory Map](</docs/memory map.md>).

For the first program, I wanted something that would be simple, and I thought of a simple LED pattern or small looping display. Consulting with Copilot, I settled on a program that wrote the pattern 10101010 to the 8 LEDs, and then stayed in a perpetual loop. Since the program was two lines of assembly, I originally wrote it by hand on paper, using the instruction details I found in the CPU's manual and Copilot to verify that the machine code seemed right.

After checking it over many times, since I can't easily erase the EPROM, I inputted the individual bytes of machine code into the T48 programmer I had and programmed the EPROM.

<image src="/media/(3) first computer/first program on paper.png" alt="First Program on Paper" width="300">

## Plan
At this point, I had wired up the computer, stabilized power, and programmed the EPROM, but the computer didn't work upon first turning it on. I pretty much expected this, since this was the first test of the new build, so I then just got to debugging.

## Hindsight
Looking back, this is what caused issues for the next month of debugging. The T48 programmer I had operated in little-endian, while the m68k worked in big-endian. This means that if I had byte 0 of the program as $FF and byte 1 as $00, then the m68k would expect to see $FF00, similar to how we read numbers. However the programmer actually wrote $00FF onto the EPROM, as that is how modern computers, including the laptop I was using to operate the programmer, work. As such, every instruction was byte swapped, and I didn't know, leading the CPU to jump to the wrong program location and read words that were all $FFFF, causing complete malfunction.

The top half shows what I programmed into the programmer in bytes, versus the bottom half, which is what it actually programmed into the EPROM.

<image src="/media/(4) second computer/endianness issue.png" alt="Endianness Issue" width="300">