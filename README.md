# Traffic Light Controller Using Verilog

## Project Objective
Design and simulate a traffic light controller using a finite state machine (FSM).

## Tools Used
- Icarus Verilog
- GTKWave
- Yosys
- Visual Studio Code

## Project Files
- `traffic_light_controller.v` - Controller design
- `tb_traffic_light.v` - Testbench
- `traffic.vcd` - Simulation waveform data
- `synthesis.txt` - Yosys synthesis results

## State Sequence

| State | North-South | East-West |
|---|---|---|
| 00 | Green | Red |
| 01 | Yellow | Red |
| 10 | Red | Green |
| 11 | Red | Yellow |

## Simulation

```bash
iverilog -o traffic_sim.vvp traffic_light_controller.v tb_traffic_light.v
vvp traffic_sim.vvp
gtkwave traffic.vcd
```

## Synthesis

```bash
yosys -p "read_verilog traffic_light_controller.v; synth -top traffic_light_controller; stat"
```

## Results
- Simulation produced the expected light sequence.
- GTKWave displayed the clock, reset and light outputs.
- Yosys reported 0 problems.
- Synthesis produced 8 cells.

## Conclusion
The controller cycles through four states on successive clock edges. Reset returns the controller to its initial state.