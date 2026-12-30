## Main Issue
The tact switch and DIP switch that I had previously tried to manage the reset process for the CPU sometimes fell out of the breadboard and could bounce the signal, causing potential issues with the CPU accidentally resetting.

## Process
I had a DS1813 power supervisor already, but just needed to implement it so that it would automatically handle the RESET and HALT signal of the CPU. I wired it up to the two pins, and added a button to manually reset the CPU.
The chip automatically sees when the power supply is stable and adds a delay before releasing the reset on the cpu.

In addition, I added two LEDs with diodes that would indicate whether the CPU was operating or in a halted state based on the external power supply conditions.

<image src="/media/(4) second computer/power supervisor module.png" alt="Power Supervisor Module" width="300">

## Plan
With the glue logic for the LED latch solidified and the power supervisor module built, I then moved on to finishing up the rewiring and attempting to boot up the computer.

## Hindsight
Moving from a pushbutton to the DS1813 was a great choice, as it was just much more stable and predictable to manage. It also still allows me to manually reset the CPU and lets me wire up LEDs for a clear visual indicator of CPU status.