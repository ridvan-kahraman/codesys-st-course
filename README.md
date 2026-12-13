# CODESYS Structured Text Course

Course material for PLC programming with CODESYS V3.5 and IEC 61131-3 Structured Text (ST). The repository holds 20 short examples, one topic each, and 10 projects that grow from a single conveyor to a complete machine with state machines, reusable function blocks, alarms and an operator screen. Every project runs in the CODESYS simulation, so no controller is needed.

> **Not a Real Machine.** This is course and training material. The machines, their I/O, timings and alarms are invented scenarios for teaching. None of them was commissioned or run on a real machine.

> [!NOTE]
> GitHub has no IEC 61131-3 Structured Text highlighting, so `.st` files are mapped to Pascal, its closest relative. **The "Pascal" label on each repo means Structured Text.**

> **Not a Safety Design.** Emergency stop buttons and interlocks in these projects only show how a program reacts to them. A real emergency stop belongs in a hardwired safety chain (safety relay or safety PLC). This code is not a safety design and does not replace a risk assessment.

## Requirements

- CODESYS V3.5 SP21 (the projects are saved with this version; open them with SP21 or newer)
- No hardware: start the simulation with **Online > Simulation**, then log in and start the application

> **Windows with Turkish Regional Format (tr-TR):** CODESYS 3.5.21.0 then reports C138 "No matching 'FB_Init' method found" for the visualization objects. Start CODESYS with the en-US culture, for example with a startup script (`--runscript`) that sets `CultureInfo.DefaultThreadCurrentCulture` to en-US, or set the Windows format to English.

## Repository Layout

```
examples/ex_NN_<topic>/       One Language Feature Per Project
projects/project_NN_<name>/   Complete Machine Programs
    src/                      The CODESYS Project: Open <name>.project
    st/                       The Code as Plain .st Text, One File Per Object
    xml/                      The Same Project as PLCopenXML
```

`st/` and `xml/` are generated from the `.project` file and are meant for reading and reviewing changes on GitHub. Change code only in CODESYS; the text files are written again on every export.

## Examples

| No. | Topic |
| --- | --- |
| 01 | Button and Motor |
| 02 | Exclusive OR (XOR) |
| 03 | On-Delay Timer (TON) |
| 04 | Up Counter (CTU) |
| 05 | Set and Reset |
| 06 | Self-Holding (Sealing) Circuit |
| 07 | FOR Loop |
| 08 | Struct (DUT) and Arrays |
| 09 | Visualization |
| 10 | CASE OF |
| 11 | WHILE DO |
| 12 | Action |
| 13 | Function |
| 14 | Function Block |
| 15 | Edge Detection (R_TRIG, F_TRIG) |
| 16 | IF ELSIF Counter |
| 17 | Global Variables |
| 18 | Star-Delta Motor Starter (Ladder) |
| 19 | Two-Motor Sequence Control (Ladder) |
| 20 | Hysteresis |

## Projects

| No. | Project | What It Shows |
| --- | --- | --- |
| 01 | Conveyor System | Three Conveyors with Product Counters and a Piston, in ST, Ladder and CFC |
| 02 | Car Entry and Exit Control | Sensor Sequence, Edge Detection and Red / Green Lights |
| 03 | Machine Velocity | The Same Machine Logic Written Four Times: ST, Ladder, FBD and CFC |
| 04 | Simplified Elevator | Floor Buttons, Elevator Commands and a Simulated Elevator |
| 05 | Processing and Sorting Machine (FSM) | One State Machine for a Whole Machine, with Hold and Stop Handling |
| 06 | Processing and Sorting Machine (Modular) | The Machine Split Into Station Programs with a Common Station State |
| 07 | Generic Device | One Function Block for Every Two-Position Actuator, with Feedback and Fault Detection |
| 08 | Processing and Sorting Machine (Generic) | Project 06 Built on the Generic Device Block |
| 09 | Processing and Sorting Machine | Project 08 with Signal Monitoring, Alarm Handling and an Alarm List |
| 10 | Bottle Filling and Capping Machine | Filling and Capping Stations as Function Blocks, Line State Machine, Fault Handling and an Operator Screen |

Each machine project contains a `PRG_Simulation` program that moves the actuators and sets the sensors, so the logic can be tested in the CODESYS simulation without a machine.

## Coding Standard

All code follows one Structured Text standard:

- A Header Box on Every Object (Name, Project, Brief, Version, Date, Author, Copyright)
- Prefixes for Objects (`PRG_`, `FB_`, `FN_`, `ST_`, `EN_`, `GVL_`) and Variables (`i_`, `o_`, `l_`, `g_`, `c_` Scope; `x`, `i`, `r`, `t`, `e`, `st`, `fb` Type)
- English Title Case Comments on Every Declaration
- TAB Indentation and TAB Alignment, One Parameter Per Line in Calls
- Enumerations with Explicit Values, Arrays Indexed by Enumeration Values
- Every `CASE` Has an `ELSE` That Returns to a Safe State

## License

[MIT](LICENSE) © 2026 Ridvan Kahraman

CODESYS and its libraries, device descriptions and runtime components are not covered by this license. See [NOTICE](NOTICE).
