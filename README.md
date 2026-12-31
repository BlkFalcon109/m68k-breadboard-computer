# Homebrew Motorola 68000 Breadboard Computer
## Created by John Koble
[Working Program Demonstration](https://youtu.be/FI4YeVwKUb4)

A custom-built 16-bit/32-bit breadboard computer powered by a Motorola 68000 CPU, programmed directly in 68k assembly. Built to explore computer architecture, address decoding, and bare-metal software development from the ground up.

<img src="/media/(4) second computer/second computer.png" alt="Current Computer Version" width="500">

## Notice
While I dreamed up this build in 2023, in my freshman year of high school, and bought the parts within a few months, I did not start seriously building it until September 2026, in my senior year of high school. In 2024, I did experiment with the RAM I had, writing to and reading from it using shift registers and an Arduino, and I also planned out the basic architecture within those early years of thinking up the computer.

As such, the timeline of this project occurs from September 2026 to December 2026, with development continuing into the future. Furthermore, I only started developing this repository upon the initial success of the project, in late December, causing the large amount of commits in just a few days. In the future, I will regularly update this repository as new progress is made on the computer.

## Hardware Architecture
* **CPU:** Motorola MC68HC000P-10 at 8 MHz
* **Memory:** M27C4002-12 EPROM (512KB) + *unimplemented* 4x HM62256LP-70 SRAM (4x 32KB)
* **Address Decoding:** 74HC138 placed on A21-23
* **I/O Interfaces:** 74HC573 d-latches on high data byte for 8 LEDs with 74HC00 and 74HC32 for glue logic

## Programs

### 1. Constant Alternating Pattern
A two-line program which ouputted a constant value to the LED register to allow for hardware testing
* **Key Concepts:** Address decoding, latching, basic value outputting, and loops. 

### 2. One-Way Knight Rider
A bare-metal assembly routine that sweeps an LED pattern left across the the output port and loops.
* **Key Concepts:** Memory-mapped I/O, bit-shifting, calibrated delay loops, and basic data register manipulation.

### 3. Bouncing Ball Physics Simulation
A kinematics simulation calculating position, velocity, gravity effects, ground collisions, and resting conditions.
* **Key Concepts:** Fixed-point arithmetic, conditions testing, calibrated delays to conserve perceived ball weight, psuedo-randomization, and display calculation.

## Builds
This is the order of the current computer builds, so it doesn't get confusing when going through logs or media.
1. First CPU Test
2. Second CPU Test
3. First Computer
4. Second Computer

## Toolchain and Building
* **Assembler:** EASy68K
* **ROM Programmer:** XGecu T48
* **Logic Analyzer:** LONELY BINARY 8-Channel 24-MHz

## Engineering Logs
All major issues and design changes are included in the logs folder, organized by build and issue, not date. This provides an idea of the evolution of the computer throughout its build history.
