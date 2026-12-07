# CODESYS Structured Text Course

Course material for PLC programming with CODESYS V3.5 and IEC 61131-3 Structured Text (ST). The repository holds 20 short examples, one topic each, and 10 projects that grow from a single conveyor to a complete machine with state machines, reusable function blocks, alarms and an operator screen. Every project runs in the CODESYS simulation, so no controller is needed.

> **Not a real machine.** This is course and training material. The machines, their I/O, timings and alarms are invented scenarios for teaching. None of them was commissioned or run on a real machine.

> **Not a safety design.** Emergency stop buttons and interlocks in these projects only show how a program reacts to them. A real emergency stop belongs in a hardwired safety chain (safety relay or safety PLC). This code is not a safety design and does not replace a risk assessment.

## Requirements

- CODESYS V3.5 SP21 (the projects are saved with this version; open them with SP21 or newer)
- No hardware: start the simulation with **Online > Simulation**, then log in and start the application

> **Windows with Turkish regional format (tr-TR):** CODESYS 3.5.21.0 then reports C138 "No matching 'FB_Init' method found" for the visualization objects. Start CODESYS with the en-US culture, for example with a startup script (`--runscript`) that sets `CultureInfo.DefaultThreadCurrentCulture` to en-US, or set the Windows format to English.

## Repository Layout

```
examples/ex_NN_<topic>/       one language feature per project
projects/project_NN_<name>/   complete machine programs
    <name>.project            the CODESYS project (open this one)
    st/                       the code as plain .st text, one file per object
    xml/                      the same project as PLCopenXML
```

`st/` and `xml/` are generated from the `.project` file and are meant for reading and reviewing changes on GitHub. Change code only in CODESYS; the text files are written again on every export.

## Examples

| No. | Topic |
| --- | --- |
| 01 | Button and motor |
| 02 | Exclusive OR (XOR) |
| 03 | On-delay timer (TON) |
| 04 | Up counter (CTU) |
| 05 | Set and reset |
| 06 | Self-holding (sealing) circuit |
| 07 | FOR loop |
| 08 | Struct (DUT) and arrays |
| 09 | Visualization |
| 10 | CASE OF |
| 11 | WHILE DO |
| 12 | Action |
| 13 | Function |
| 14 | Function block |
| 15 | Edge detection (R_TRIG, F_TRIG) |
| 16 | IF ELSIF counter |
| 17 | Global variables |
| 18 | Star-delta motor starter (ladder) |
| 19 | Two-motor sequence control (ladder) |
| 20 | Hysteresis |

## Projects

| No. | Project | What It Shows |
| --- | --- | --- |
| 01 | Conveyor system | Three conveyors with product counters and a piston, in ST, ladder and CFC |
| 02 | Car entry and exit control | Sensor sequence, edge detection and red / green lights |
| 03 | Machine velocity | The same machine logic written four times: ST, ladder, FBD and CFC |
| 04 | Simplified elevator | Floor buttons, elevator commands and a simulated elevator |
| 05 | Processing and sorting machine (FSM) | One state machine for a whole machine, with hold and stop handling |
| 06 | Processing and sorting machine (modular) | The machine split into station programs with a common station state |
| 07 | Generic device | One function block for every two-position actuator, with feedback and fault detection |
| 08 | Processing and sorting machine (generic) | Project 06 built on the generic device block |
| 09 | Processing and sorting machine | Project 08 with signal monitoring, alarm handling and an alarm list |
| 10 | Bottle filling and capping machine | Filling and capping stations as function blocks, line state machine, fault handling and an operator screen |

Each machine project contains a `PRG_Simulation` program that moves the actuators and sets the sensors, so the logic can be tested in the CODESYS simulation without a machine.

## Coding Standard

All code follows one Structured Text standard:

- A header box on every object (name, project, brief, version, date, author, copyright)
- Prefixes for objects (`PRG_`, `FB_`, `FN_`, `ST_`, `EN_`, `GVL_`) and variables (`i_`, `o_`, `l_`, `g_`, `c_` scope; `x`, `i`, `r`, `t`, `e`, `st`, `fb` type)
- English Title Case comments on every declaration
- TAB indentation and TAB alignment, one parameter per line in calls
- Enumerations with explicit values, arrays indexed by enumeration values
- Every `CASE` has an `ELSE` that returns to a safe state

## License

[MIT](LICENSE) © 2026 Ridvan Kahraman
