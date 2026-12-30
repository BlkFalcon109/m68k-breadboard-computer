## Main Isssue
At the start of the project, the main debate was whether or not the CPU I had, a TMP68HC000P-12, was even functional at all. I had originially purchased it in 2023 with the idea of creating a computer at some time, but it had been sitting in a non-ESD-safe container for years. Due to the complexity of the microprocessor, it was difficult to assess if it was working considering I only had a multimeter at the time.

## Process
In order to test, I researched the values that pins should be ouputting and which ones would hold steady HIGH or LOW. I already had the 8 MHz can running, so I hooked up the necessary power, ground, and clock signals to the CPU, and attempted to build a basic RESET circuit with a pushbutton.

During research, I found that the RESET pin of the CPU needed to be asserted LOW for a minimum time before being held high, so I built a pull-up pushbutton to reset the pin. However, the pin continually pulled itself into a LOW or floating state despite an outside HIGH signal, indicating internal faults or bus errors. As such, I started to doubt whether the CPU was still functional.

<image src="/media/(1) first cpu test/original cpu test.png" alt="First CPU Test" width="300">

## Plan
I continued to test, but started searching for online replacements, as the original website I purchased the CPU from did not stock it anymore. Also, I decided to rewire power for better supply to the CPU, as voltage levels were dropping through resistance in breadboard clips and jumper wires across the two breadboards I was then using.

## Hindsight
Looking back, I was failing to account for many factors, including that the HALT pin on the CPU should be tied to the same circuit as the RESET pin. Additionally, I was failing to address several pins that needed to have an externally asserted signal for normal operation. Furthermore, even if the CPU was turning on, it would encounter a bus error as there were no values pushed onto the data bus, and the CPU expects to address and read the SSP and PC vectors upon startup.