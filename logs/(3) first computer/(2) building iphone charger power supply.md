## Main Issue
Following the planning of the first computer, I then needed to find a way to better power the breadboards, as my best supply at that time could not provide enough amperage or hold voltage steady across three breadboards.

## Process
I first looked at various batteries I could use, but decided a dedicated power supply would be better. However, I didn't have any tabletop power supplies and instead looked into how I could power it instead. Researching it brought up the idea of using a phone charger as a quick diy solution.

I then looked around my house and found an old iPhone charger, which was rated for 5V and 1A. This would be plenty for the breadboard computer. I cut off the end and separated the four wires inside. Testing the wires revealed the power and ground wire, and I then soldered 6 jumper wires onto either wire. This was done so that I could power each of my 6 breadboards if I needed to. The star wiring pattern ensured that each breadboard had 5V to itself, preventing large voltage drops across daisy-chains.

To hook it up to the breadboards, I screwed one power and one ground wire from the phone charger into each of the terminals I had and hooked it up to one rail of the breadboard, jumping power and ground to the other rail with jumper wires. 100 uF caps were placed right by the terminal entrance to serve as large decoupling capacitors for each breadboard.

<image src="/media/(3) first computer/breadboard with iphone power supply.png" alt="IPhone Power Supply" width="300">

## Plan
With power then stabilized, I could focus on actual wiring and the first program. I also did some testing to ensure that the charger was actually supplying what it claimed to, since the adapter and cord were likely at least a decade old.

## Hindsight
The supply actually ended up working rather well, despite being homemade rather than built for the task. When the computer gets more sophisticated, maybe on a perfboard or pcb, a dedicated power supply and possible battery for portable use would probably be better.