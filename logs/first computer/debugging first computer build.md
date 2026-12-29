## Main Issue
After wiring everything up originally, the computer didn't work upon the first power-up. At this point, the main issue was debugging.

## Process
On the first few look-overs, I identified some small wiring errors, such as being one-off on breadboard holes or wires not quite being pushed in. However, this didn't quite fix it, and the LEDs continued to display erratic behavior, despite the CPU appearing stable as its RESET and HALT pins were staying HIGH, indicating functionality of the CPU.

Even more questionable behaviors were showing, such as the LEDs holding a steady value if I pushed down on all of the wires, and then continuing to act up if I released pressure on the wires. This indicated something extremely wrong with the whole computer, and I found no other major problems over more than a week of debugging.

## Plan
Due to this completely irregular behavior, I ultimately decided to rewire the computer on different breadboards and check individual modules along the way.

## Hindsight
The rewiring was a good plan, which would solve my glue logic issue, but it wouldn't fix the issue immediately. The behavior of the LEDs definitely demonstrated the need for a complete rewire.