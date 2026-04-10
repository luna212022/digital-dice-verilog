# 🎲 Digital Dice using Verilog

##  Description
This project simulates a 6-faced digital dice using Verilog HDL.  
A button press triggers the dice roll, and the result is displayed using a 7-segment LED pattern.

##  Tools Used
- Icarus Verilog
- GTKWave

##  How to Run

```bash
iverilog -o dice.vvp digital_dice.v tb_digital_dice.v
vvp dice.vvp
gtkwave dice_wave.vcd
