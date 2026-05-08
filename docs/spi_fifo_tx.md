# spi_fifo_tx.v

## Overview

`spi_fifo_tx` stores outgoing SPI TX data before serial transmission.

It provides buffered multi-byte SPI transfers.

---

## Responsibilities

* TX data buffering
* FIFO write operations
* FIFO read operations
* Full/empty detection
* Pointer management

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

## Internal Signals

| Signal | Description            |
| ------ | ---------------------- |
| mem    | FIFO storage array     |
| wr_ptr | Write pointer          |
| rd_ptr | Read pointer           |
| count  | FIFO occupancy counter |

---

## Working Principle

1. Write incoming TX data into FIFO.
2. Increment write pointer.
3. Read data during SPI transfer.
4. Maintain occupancy count.
5. Update full/empty flags.

---

## Verification Notes

Verified:

* FIFO writes
* FIFO reads
* Full condition
* Empty condition
* Pointer rollover

---
