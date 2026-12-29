## Main Issue
After wiring everything up originally, the computer didn't work upon the first power-up. At this point, the main issue was debugging.

## Process
On the first few look-overs, I identified some small wiring errors, such as being one-off on breadboard holes or wires not quite being pushed in. However, this didn't quite fix it, and the LEDs didn't display what they were supposed to, despite the CPU appearing stable as its RESET and HALT pins were staying HIGH.

No matter what I tried, I couldn't get the computer to work, and sometimes the reset button didn't even do anything to the LED register, indicating that the CPU might not have been driving values onto the LEDs, but just that the LEDs were picking up noise.

![First Computer Issues](</media/first computer/first computer issue demo.gif>)
<image src="/media/first computer/first computer issue demo.gif" alt="First Computer Issues" width="300">

## Plan
Due to this completely irregular behavior, I ultimately decided to rewire the computer on different breadboards and check individual modules along the way.

## Hindsight
The rewiring was a good plan, which would solve my glue logic issue, but it wouldn't fix the issue immediately. The behavior of the LEDs definitely demonstrated the need for a complete rewire.