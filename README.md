# Configurable SPI Master Controller
![Verilog](https://img.shields.io/badge/Language-Verilog-blue)
![Simulator](https://img.shields.io/badge/Simulator-Icarus_Verilog-orange)
![Waveform](https://img.shields.io/badge/Waveform-GTKWave-green)
![Protocol](https://img.shields.io/badge/Protocol-SPI-red)
![License](https://img.shields.io/badge/License-MIT-yellow)
![CI](https://github.com/shreekanthkapparagaon/verilog-spi-master-controller/actions/workflows/sim.yml/badge.svg)

FSM-Based SPI Master Controller in Verilog HDL with configurable SPI modes, FIFO buffering, multi-byte transfer support, and GTKWave verification.

![SPI Waveform](images/waveform.png)

---

# Project Highlights

- FSM-based SPI controller
- SPI Modes 0–3 support
- Configurable `DATA_WIDTH`
- Configurable SPI clock divider
- TX/RX shift register architecture
- TX FIFO and RX FIFO buffering
- Multi-byte transfer capability
- Busy and done status signaling
- Self-checking verification testbench
- GTKWave waveform analysis
- Modular RTL design

---

# SPI FSM Architecture

The controller uses a finite state machine with the following states:

```text
IDLE → LOAD → START → TRANSFER → STOP → DONE
```

![SPI FSM](images/spi_fsm.png)

---

# SPI Modes Supported

| Mode | CPOL | CPHA |
|---|---|---|
| 0 | 0 | 0 |
| 1 | 0 | 1 |
| 2 | 1 | 0 |
| 3 | 1 | 1 |

---

# Block Diagram

![SPI Block Diagram](images/spi_block_diagram.png)

---
# RTL Architecture

| Module | Function | Documentation |
|---|---|---|
| `spi_master_top.v` | Top-level integration | [`spi_master_top.md`](docs/spi_master_top.md) |
| `spi_controller.v` | FSM control logic | [`spi_controller.md`](docs/spi_controller.md) |
| `spi_clk_gen.v` | SPI serial clock generation | [`spi_clk_gen.md`](docs/spi_clk_gen.md) |
| `spi_shift_reg.v` | Serial TX/RX shifting | [`spi_shift_reg.md`](docs/spi_shift_reg.md) |
| `spi_fifo_tx.v` | TX buffering FIFO | [`spi_fifo_tx.md`](docs/spi_fifo_tx.md) |
| `spi_fifo_rx.v` | RX buffering FIFO | [`spi_fifo_rx.md`](docs/spi_fifo_rx.md) |

---

# Project Structure

```text
spi-master-controller/
│
├── rtl/      # RTL source files
├── tb/       # Testbench
├── docs/     # Module documentation
├── wave/     # GTKWave configuration
├── images/   # README assets
│
├── .gitignore
└── README.md
```

---

# Simulation

## Verification Testbench

Compile:

```bash
iverilog -o spi_test rtl/*.v tb/spi_master_tb.v
```

Run:

```bash
vvp spi_test
```

Open GTKWave with preloaded signals:

```bash
gtkwave spi_master.vcd wave/spi_master.gtkw
```

---

# Demo Output

```text
======================================
 SPI MASTER VERIFICATION START
======================================

[215000] TX FIFO WRITE : A5
[420000] SPI TRANSFER STARTED
[860000] SHIFT BIT = 3
[1260000] RX DATA = 3C
[1280000] TEST PASSED

======================================
 SIMULATION COMPLETED SUCCESSFULLY
======================================
```
---

# Verification Features

- Directed test cases
- Randomized transactions
- FIFO verification
- FSM verification
- Timestamped debug logs
- Automatic PASS/FAIL reporting
- VCD waveform dumping

---


# Waveform Analysis

The generated waveform demonstrates:

- SPI clock generation (`sclk`)
- Active-low chip select (`cs_n`)
- MOSI/MISO serial communication
- FSM state transitions
- Bit counter progression
- Busy/done signaling

Signals observed in GTKWave:

```text
clk
rst_n
start
sclk
cs_n
mosi
miso
busy
done
state
bit_cnt
tx_data
rx_data
```

---

# Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Git Bash (Windows)

---

# Future Improvements

- AXI/APB interface support
- DMA-based transfers
- Interrupt handling
- Dual/Quad SPI support
- SystemVerilog assertions
- FPGA synthesis deployment

---

# Author

Intermediate-level RTL/VLSI project developed in Verilog HDL using Icarus Verilog and GTKWave.