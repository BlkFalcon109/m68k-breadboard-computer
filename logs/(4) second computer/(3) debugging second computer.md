## Main Issue
Upon fixing the LED latch logic, the power supervisor module, and completely rewiring the computer, the second build did not work right away.

## Process
In response, I started debuggin, but found nothign wrong when looking over the computer. The power appeared to be stable as the DS1813 was driving RESET and HALT high, and the CPU wasn't driving them low, indicating normal operations.

The LEDs were exhibiting even more erratic behavior than the last build though, flashing randomly and stopping at times only to restart several seconds later. Even stranger, pushing down on the wires of the breadboard caused the LEDs to hold steady and stop flickering.

One thing I tried was taking my old build of the computer, which was still intact on other breadboards, and jumping over power and a clock signal to the CPU board on that first build. In doing this, I was attempting to see if the CPU on the first build would show normal operations with RESET and HALT high in comparison to the second build, indicating incorrect wiring of the second build's CPU board. However, this didn't help.

Further investigation only revealed even more disturbing effects, using a logic analyzer which I had just gotten. Testing the LEDs revealed that they were indeed oscillating HIGH and LOW thousands of time a second, which shouldn't have been happening. However, the logic analyzer also showed that the ground rails of the LED breadboard were also oscillating HIGH and LOW, which was extremely out of place. In the image below, the first row is a probe hooked up to one of the LEDs and the second is a probe hooked up to the ground wire on the phone charger.

<image src="/media/(4) second computer/dual computer test.png" alt="Dual Computer Test" width="300"><image src="/media/(4) second computer/second computer logic analyzer probing.png" alt="Logic Analyzer Testing" width="300">
<image src="/media/(4) second computer/second computer logic analyzer sample.png" alt="Logic Analyzer Sample" width="750">

## Plan
At this point, I started to doubt my breadboards, and whether or not the clips were producing too much noise for a computer running at 8 MHz. Before investing in high quality breadboards however, I first decided to use the logic analyzer and test individual parts of the computer, such as the clock, CPU, ROM, 74HC 138. My first step was to test the contents of the ROM with DIP switches to verify that the CPU was receiving valid instructions.

## Hindsight
This plan was the best I could've made, and ultimately led to me discovering the fault in the computer. However, my dual computer test was not a good idea as a CPU hooked up to nothing would not work, so the test wouldn't help at all.