# spi_fifo_rx.v

## Overview

`spi_fifo_rx` stores received SPI RX data.

The module buffers incoming serial data converted into parallel format.

---

## Responsibilities

* RX data buffering
* FIFO storage management
* FIFO pointer control
* Full/empty detection

---

## Parameters

| Parameter  | Description     |
| ---------- | --------------- |
| DATA_WIDTH | FIFO data width |
| DEPTH      | FIFO depth      |

---

## Inputs

| Signal | Width      | Description       |
| ------ | ---------- | ----------------- |
| clk    | 1          | System clock      |
| rst_n  | 1          | Active-low reset  |
| wr_en  | 1          | FIFO write enable |
| rd_en  | 1          | FIFO read enable  |
| din    | DATA_WIDTH | Input data        |

---

## Outputs

| Signal | Width      | Description     |
| ------ | ---------- | --------------- |
| dout   | DATA_WIDTH | Output data     |
| full   | 1          | FIFO full flag  |
| empty  | 1          | FIFO empty flag |

---

## Working Principle

1. Receive parallel RX data.
2. Store received data into FIFO.
3. Update FIFO occupancy.
4. Maintain pointer synchronization.

---

## Verification Notes

Observed during simulation:

* RX FIFO writes
* FIFO occupancy updates
* Full/empty transitions
* Correct RX storage behavior
