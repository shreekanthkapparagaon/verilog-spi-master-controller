# spi_clk_gen.v

## Overview

`spi_clk_gen` generates the SPI serial clock (`sclk`) from the system clock.

The module supports configurable clock division and SPI clock polarity.

---

## Responsibilities

* SPI clock generation
* Clock division
* CPOL support
* Clock enable control

---

## Parameters

| Parameter | Description          |
| --------- | -------------------- |
| CLK_DIV   | Clock division ratio |
| CPOL      | SPI clock polarity   |

---

## Inputs

| Signal | Width | Description      |
| ------ | ----- | ---------------- |
| clk    | 1     | System clock     |
| rst_n  | 1     | Active-low reset |
| enable | 1     | SPI clock enable |

---

## Outputs

| Signal | Width | Description        |
| ------ | ----- | ------------------ |
| sclk   | 1     | SPI serial clock   |
| tick   | 1     | Clock toggle pulse |

---

## Internal Design

The module uses:

* clock counter
* clock divider logic
* clock polarity handling

Clock toggles after `CLK_DIV` cycles.

---

## Working Principle

1. Wait for enable signal.
2. Increment internal counter.
3. Toggle `sclk` after divider expires.
4. Maintain idle clock polarity.

---

## Verification Notes

Verified:

* SPI clock frequency
* CPOL behavior
* Enable gating
* Idle-state clock polarity

---
