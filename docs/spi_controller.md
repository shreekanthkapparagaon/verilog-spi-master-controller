# spi_controller.v

## Overview

`spi_controller` implements the FSM-based control logic for the SPI Master Controller.

It manages the complete SPI transaction flow.

---

## Responsibilities

* FSM state transitions
* SPI transaction control
* Chip select generation
* Shift control logic
* FIFO control signaling
* Busy/done generation

---

## FSM States

| State    | Function                  |
| -------- | ------------------------- |
| IDLE     | Wait for transfer request |
| LOAD     | Load TX data              |
| START    | Assert chip select        |
| TRANSFER | Shift SPI data            |
| STOP     | End SPI transfer          |
| DONE     | Transfer complete         |

---

## Inputs

| Signal     | Width | Description           |
| ---------- | ----- | --------------------- |
| clk        | 1     | System clock          |
| rst_n      | 1     | Active-low reset      |
| start      | 1     | Transfer request      |
| shift_done | 1     | Shift completion flag |
| tx_empty   | 1     | TX FIFO empty flag    |
| rx_full    | 1     | RX FIFO full flag     |

---

## Outputs

| Signal     | Width | Description            |
| ---------- | ----- | ---------------------- |
| tx_rd_en   | 1     | TX FIFO read enable    |
| rx_wr_en   | 1     | RX FIFO write enable   |
| load       | 1     | Shift register load    |
| shift_en   | 1     | Shift operation enable |
| clk_enable | 1     | SPI clock enable       |
| busy       | 1     | Transfer active        |
| done       | 1     | Transfer complete      |
| cs_n       | 1     | Active-low chip select |

---

## Internal Logic

The FSM is implemented using:

* state register
* next-state combinational logic
* output decode logic

Sequential logic uses positive-edge clocking.

---

## Working Principle

1. Wait in IDLE state.
2. Detect `start` request.
3. Load TX data.
4. Assert chip select.
5. Enable SPI clock.
6. Perform serial transfer.
7. Wait for `shift_done`.
8. Complete transaction.

---

## Example Simulation Logs

```text
[215000] SPI LOAD STATE
[420000] SPI START
[860000] SPI STOP
[920000] SPI DONE
```

---
