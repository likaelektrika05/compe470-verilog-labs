# COMPE 470 Verilog Labs

**Class:** COMPE 470 – Digital Circuits, San Diego State University
**Semester:** Spring 2026

Verilog / SystemVerilog labs. Each design was tested in simulation (EDA Playground, Questa/ModelSim)
and then built in Quartus and run on the **DE0-Nano-SoC** FPGA board (50 MHz clock, push buttons, switches, LEDs).

| Lab | What it does | Main ideas |
|-----|--------------|------------|
| [Lab 5: Counter](lab05-counter) | 8-bit up/down counter with two buttons | edge detection, sequential logic |
| [Lab 6: Pin code checker](lab06-pin-code-checker) | LEDs turn on when the last 3 entered digits are 0, 1, 0 | shift register, active-low button, one pulse per press |
| [Lab 7: Pin code checker with FSM](lab07-pin-code-checker-fsm) | Same checker, redesigned as a Moore FSM | finite state machine, button synchronizer |
| [Lab 9: Serializer](lab09-serializer) | Shows a 12-bit number one bit at a time on one LED | counter-based timing, adjustable frequency |

---

## Lab 5: Counter

- **Up button:** count + 1
- **Down button:** count − 1
- **Both buttons:** reset to 0

The design remembers the button's previous value (`prev_up`, `prev_down`), so it only counts on the press itself.
Holding the button down doesn't keep counting.

Simulation (testbench): `0 → 1 → 2 → 1 → 0` (up, up, down, both).

## Lab 6: Pin code checker

You enter digits one at a time on `SW[3:0]` and press `KEY[0]`. A shift register keeps the last three digits:

```
d1 <= d2;  d2 <= d3;  d3 <= new digit
```

If `d1, d2, d3 = 0, 1, 0`, the four LEDs turn on.

There are two versions:
- `sim/`: first version, tested in EDA Playground with the testbench (input 2, 5, 0, 1, 0 → LEDs on).
- `board/`: final Quartus version. The board's button is **active-low**, so the input is inverted.
  A pulse detector makes one press equal exactly one shift, even though the 50 MHz clock sees the button
  held for millions of cycles.

## Lab 7: Pin code checker with FSM

The same pin checker as a **Moore FSM**. Instead of storing the digits, it tracks how much of the pattern it has seen so far:

| State | Meaning | LEDs |
|-------|---------|------|
| S0 | nothing matched yet | 0000 |
| S1 | saw 0 | 0000 |
| S2 | saw 0, 1 | 0000 |
| S3 | saw 0, 1, 0 (match) | **1111** |

- A wrong digit goes back to S0 (a 0 in S1 stays in S1).
- After S3, the next press starts over.
- The button goes through a 2-flip-flop synchronizer, and the state changes only on the press (1 → 0).

Simulation: two wrong inputs (3, 2) stay in S0. Then 0, 1, 0 goes S1 → S2 → S3, and the LEDs turn on.

## Lab 9: Serializer

Sends the 12-bit number `101101011001` out on **one LED**, one bit at a time (bit 0 first), and repeats.

- `bit_index` works as the state: it says which bit is being shown right now.
- A counter sets the speed. You change it with one line:

```verilog
localparam CLOCK_FREQ = 50_000_000;
localparam FREQ = 27;                    // bits per second
localparam DELAY = CLOCK_FREQ / FREQ;
```

- `KEY[0]` resets back to bit 0.

## Tools

SystemVerilog / Verilog · Intel Quartus · EDA Playground · Questa/ModelSim · DE0-Nano-SoC (Cyclone V)
