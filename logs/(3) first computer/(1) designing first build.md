## Main Issue
After confirming that the CPU seemed to be working, I then moved on to designing a minimal computer that would show functionality without unnecessary complexity.

## Process
At first, I decided to add the minimum amount of all compenents for a full computer: 1x 8-bit RAM chip, 1x ROM, an 8 LED display, and 8 DIP switches. However, after putting all the chips onto the breadboards and attempting to figure out how to wire the buffers up to all the chips so that only one of either the RAM, ROM, or switches had control of the bus at once, I decided to shrink the amount of components to start.

With that decision, I then shrunk the computer down to three breadboards and only kept the ROM and LEDs, just enough to prove the concept of the computer. Since the ROM was the only device which needed to write onto the data bus, I didn't need to be concerned about buffers.

For the LEDs, I used the 74HC573, as I needed to be able to latch values onto the LED register when it was written to, otherwise it would flicker as the data bus changed state many times per second or read values from ROM. For glue logic, I originally used just one 74HC00, with the glue logic below.

<image src="/media/(3) first computer/first computer glue logic.png" alt="First Computer Glue Logic" width="300">

## Plan
With the design in mind, my next step was to establish a reliable power supply and write the first program before wiring up all the components and testing the computer.

## Hindsight
Looking back, my plan for the computer was good, but my execution of the glue logic was really questionable. It was rather jerry-rigged, and not built to work consistently, although the idea worked well in my head. This most definitely was one of the major issues in my first build, but having it fixed would not have made the computer work as it another very major