# spi_shift_reg.v

## Overview

`spi_shift_reg` performs serial transmission and reception for SPI communication.

It implements both TX and RX shift registers.

---

## Responsibilities

* MOSI serial transmission
* MISO serial reception
* Shift operations
* Bit counting
* Transfer completion detection

---

## Parameters

| Parameter  | Description        |
| ---------- | ------------------ |
| DATA_WIDTH | SPI transfer width |
| CPHA       | SPI clock phase    |

---

## Inputs

| Signal   | Width      | Description        |
| -------- | ---------- | ------------------ |
| clk      | 1          | SPI clock          |
| rst_n    | 1          | Active-low reset   |
| load     | 1          | Load TX data       |
| shift_en | 1          | Enable shifting    |
| tx_data  | DATA_WIDTH | Parallel TX data   |
| miso     | 1          | Serial slave input |

---

## Outputs

| Signal  | Width      | Description         |
| ------- | ---------- | ------------------- |
| mosi    | 1          | Serial TX output    |
| rx_data | DATA_WIDTH | Parallel RX output  |
| done    | 1          | Transfer completion |

---

## Internal Signals

| Signal   | Description       |
| -------- | ----------------- |
| tx_shift | TX shift register |
| rx_shift | RX shift register |
| bit_cnt  | Bit counter       |

---

## Working Principle

1. Load parallel TX data.
2. Shift MOSI bits serially.
3. Sample MISO bits.
4. Increment bit counter.
5. Generate done pulse after full transfer.

---

## Example Logs

```text
[215000] SHIFT REGISTER LOAD : A5
[420000] SPI SHIFT BIT = 3
[860000] BYTE TRANSFER DONE RX=3C
```

---
