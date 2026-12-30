## Supervisor Stack Pointer (SSP)
* **$00100000**
This was set above any programs that I wrote in memory, but it has no purpose as there is currently no stack or RAM built.

## Program Counter (PC)
I designed the program counter so that I could write over 1 bit in the PC to select a different space in memory for a new program, without UV erasing the whole EPROM, since you can flip a 1 to a 0 through writing. For example, program 1 is stored at $01FF00, while program 2 is stored at $01FE00, which is achieved by changing one bit of the PC from a 1 to a 0.

## Program Locations
* **$01FF00:** Constant Alternating Pattern
* **$01FE00:** One-Way Knight Rider
* **$01FC00:** Bouncing Ball Physics Simulation

## External Devices
* **CPU Usage:** $000000-$0003FF
* **ROM Programs:** $000400-$1FFFFF
* **LEDs:** $200000
