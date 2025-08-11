# 🔍 1010 Sequence Detector (Non-Overlapping Mealy FSM)

This project implements a **non-overlapping Mealy finite state machine (FSM)** in **Verilog** to detect the binary pattern `1010` in a **serial input stream**. When the pattern is detected, the output `z` goes high (`1`) for one clock cycle.

---

## 📁 Files

| File                       | Description                                                   |
|---------------------------|---------------------------------------------------------------|
| `seq_detector_1010.v`     | FSM module for detecting the `1010` pattern (Mealy, RTL)      |
| `tb_seq_detector_1010.v`  | Testbench with console output for each input and output bit    |
| `dump.vcd` (optional)     | VCD waveform file (created on simulation if enabled)          |

---

## ⚙️ How It Works

- The FSM checks a 1-bit serial input `x` at each clock cycle.
- If the last 4 bits form the pattern `1010`, the output `z` becomes `1` for one clock cycle.
- **Non-overlapping** means that once the pattern is detected, the FSM resets and waits for a new pattern start.

---

## 🧪 Example Input and Output

Given input stream: `1010101101011000`  
The output `z` will be `1` at positions where `1010` occurs without overlap.

Example console output:

| Time(ns) | Input(x) | Output(z)|
| 20       |  1       |  0       |
| 30       |  0       |  0       |
| 40       |  1       |  0       |
| 50       |  0       |  1       |<-- 1010 detected


## 🧠 FSM Design (States)

This FSM uses **four states** to track progress:

| State | Meaning  |
|-------|----------|
| A     | Idle     |
| B     | Got `1`  |
| C     | Got `10` |
| D     | Got `101`|

From **state D**, if the next input is `0`:
- Output `z` goes **high** for one cycle
- FSM resets to **A** (non-overlapping detection)

---

## ✅ Features

✔️ Simple **Mealy FSM** with non-overlapping pattern detection  
✔️ Testbench prints result directly to **console**  
✔️ **100% Verilog-2001 compliant**  
✔️ Compatible with **Icarus Verilog**, **ModelSim**, **Vivado XSim**

---

## 🧰 Tools You Can Use

- **Icarus Verilog** – Compilation & simulation  
- **GTKWave** – Waveform visualization  
- **Vivado (XSim)** – FPGA simulation & synthesis  
- **ModelSim / QuestaSim** – Professional HDL simulation

---

## 📂 File Structure
├── seq_detector_1010.v # FSM design
├── tb_seq_detector_1010.v # Testbench with console printing
└── README.md # Project documentation

## How It Works
1. The input sequence is read **bit by bit** with each clock cycle.
2. The FSM changes states based on the incoming bit and the previously matched bits.
3. When the full sequence is detected, the output is set **high (1)** for one clock cycle.

## Applications
- Data stream pattern recognition.
- Communication protocol monitoring.
- Embedded systems and FPGA design.

