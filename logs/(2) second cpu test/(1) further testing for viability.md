## Main Issue
At this point, I was still not sure if the CPU I had was functional, but I had received two replacement CPUs, both MC68HC000P-10 models completely identical in pinout and internal structure to my prior CPU, a TMP68HC000P-12. As indicated by the suffix, the new CPUs had a slower maximum clock rating, but both fit my 8 MHz can.

## Process
Despite previous testing, RESET was still not holding a steady HIGH, and after plugging in a Motorola CPU in place of the Toshiba CPU, it displayed the same behaviors. This led me to question my testing methods, and look further into what the CPU required to function.

At this point, I used Copilot to brainstorm what signals could be missing, and it identified several pins I needed to tie HIGH, including BR, BGACK, VPA, BERR, and IPL 0-2. It further identified that leaving the data bus floating would produce a bus error, and suggested hard coding a NOP (no operation) instruction onto the data bus with resistors. This would mean that the CPU would see a valid SSP and PC, and then continually step up the PC while reading NOP instructions.

When this didn't work at first, I looked for startup requirements in manuals for the m68k. I discovered that HALT also needed to be asserted in an initial bootup of the CPU, contrary to Copilot's research. Upon rewiring the reset circuit to handle both pins, they both held a steady HIGH upon bootup, indicating that the CPU wasn't experiencing critical faults. Additionally, various pins including AS (address strobe), R/W (read/write indicator), and A1 (address pin 1) showed voltages around 1.5-3 V, indicating that they were cycling HIGH to LOW rapidly.

<image src="/media/(2) second cpu test/second cpu test.png" alt="Second CPU Test" width="300">

## Plan
After seeing what were likely signs of functionality, I started to plan to add on to the CPU and start developing a minimal computer. I also realized the necessity for an improved power supply, as I only had one breadboard power supply with a max of around 350-500 mA and an inability to hold a steady voltage across several daisy-chained breadboards with serious logic on them.

## Hindsight
In hindisght, I should've used the DS1813 power manager I had to manage RESET and HALT, instead of a pushbutton. Starting with a pushbutton set me up for issues in the future as the legs often have inadequte connection with the breadboard clips and can produce bounces which will cause a failure in the CPU. Also, a pushbutton doesn't protect against brown-outs, when voltage dips below a certain level and the CPU starts to act up.