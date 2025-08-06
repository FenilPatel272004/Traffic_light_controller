# Traffic_light_controller

This project implements a traffic light controller for a highway and a farm road using a finite state machine (FSM) in Verilog. It controls the light signals based on traffic presence (`c`) and timing.

## Files

- `traffic_light.v` — Verilog RTL code for the traffic light controller FSM.
- `traffic_light_tb.v` — Testbench for simulating and verifying the controller behavior.
- `state_diagram.jpeg` — State diagram showing transitions and light outputs.

## State Description

| State | Highway Light  | Farm Road Light  | SET |
|-------|----------------|------------------|-----|
| s0    | Green          | Red              | 0   |
| s1    | Green          | Red              | 1   |
| s2    | Yellow         | Red              | -   |
| s3    | Red            | Green            | 0   |
| s4    | Red            | Green            | 1   |
| s5    | Red            | Yellow           | -   |

## Simulation

To simulate:
```sh
iverilog -o traffic_tb traffic_light.v traffic_light_tb.v
vvp traffic_tb
