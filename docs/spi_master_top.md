
# spi_master_top.v

## Overview

`spi_master_top` is the top-level integration module of the SPI Master Controller project.

This module connects:

* SPI controller FSM
* SPI clock generator
* Shift register block
* TX FIFO
* RX FIFO

It acts as the central integration layer between control logic and datapath logic.

---

## Responsibilities

* Integrates all RTL submodules
* Routes TX/RX data paths
* Connects SPI interface signals
* Handles FIFO interfacing
* Connects clock generation logic
* Connects FSM control signals

---

## Parameters

| Parameter  | Description        |
| ---------- | ------------------ |
| DATA_WIDTH | SPI transfer width |
| FIFO_DEPTH | FIFO memory depth  |
| CLK_DIV    | SPI clock divider  |
| CPOL       | SPI clock polarity |
| CPHA       | SPI clock phase    |

---

## Inputs

| Signal   | Width      | Description          |
| -------- | ---------- | -------------------- |
| clk      | 1          | System clock         |
| rst_n    | 1          | Active-low reset     |
| start    | 1          | SPI start control    |
| tx_data  | DATA_WIDTH | TX input data        |
| tx_valid | 1          | TX FIFO write enable |
| miso     | 1          | SPI slave input      |

---

## Outputs

| Signal  | Width      | Description            |
| ------- | ---------- | ---------------------- |
| mosi    | 1          | SPI master output      |
| sclk    | 1          | SPI serial clock       |
| cs_n    | 1          | Active-low chip select |
| busy    | 1          | Transfer active flag   |
| done    | 1          | Transfer complete flag |
| rx_data | DATA_WIDTH | Received SPI data      |

---

## Internal Design

The module instantiates:

* `spi_controller`
* `spi_clk_gen`
* `spi_shift_reg`
* `spi_fifo_tx`
* `spi_fifo_rx`

All SPI control and datapath signals are interconnected internally.

---

## Working Principle

1. TX data is written into TX FIFO.
2. Controller FSM initiates SPI transfer.
3. Clock generator creates serial SPI clock.
4. Shift register performs serial transmission.
5. Received data is stored into RX FIFO.
6. Transfer completion updates `done` signal.

---

## Verification Notes

Verified using:

* Directed test cases
* Randomized transactions
* GTKWave waveform analysis

Observed signals:

* sclk
* cs_n
* mosi
* miso
* state
* bit_cnt

---