# Week 2 FPGA & SoC Design Activities — Design to Deploy

Hands-on RTL design exercises, Vivado synthesis/timing studies, and Zynq-7000 SoC integration labs completed during **Week 2 (FPGA SoC Design)** of the **Two-Week Short-Term Training Program on ASIC & FPGA SoC Design** (*Department of Electronics, Cochin University of Science and Technology (CUSAT), Kochi — June 1–12, 2026*).

---

## Overview

Rather than a single standalone product, this repository documents the **daily lab activities, core hardware concepts, RTL source code, and key experimental results** from Week 2 of the training—progressing from RTL pipelining and hardware block inference to full Zynq PS–PL AXI-DMA and Gigabit Ethernet systems.

**Activity Demo Videos:** [Google Drive Folder](https://drive.google.com/drive/folders/1vI4SIn3kdKOjiJ6eDqbLf3VCtz6Y9qf0?usp=drive_link)

---

## Week 2 Activity Log

### 1. Day 3 — Timing, Pipelining & Parallelism
- **What we did:** Implemented a pipelined FIR filter (`fir_filter.v` with `ILA`/`VIO` debug cores) and compared **32-bit Array, Booth, and Vedic multipliers** in both non-pipelined and pipelined architectures on Xilinx Kintex-7 (`xc7k70tfbv676-1`) / Artix-7 (`xc7a200tsbg484-3`).
- **Core concept:** Breaking long combinational datapaths with pipeline registers increases clock frequency and throughput at the cost of extra Flip-Flops and a one-cycle latency penalty—while exposing setup/hold timing trade-offs under tight constraints.
- **Key results:**

| Architecture | Version | Slice LUTs | Slice Registers | WNS (ns) | Observation |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Array Multiplier** | Non-Pipelined / Pipelined | 57 / 114 | 65 / 233 | `inf` / `7.313` | Clean timing closure (`0` failing endpoints) |
| **Booth Multiplier** | Non-Pipelined / Pipelined | 1,362 / 1,528 | 0 / 384 | `inf` / `1.552` | 3-stage adder tree; `0` failing endpoints |
| **Vedic Multiplier** | Non-Pipelined / Pipelined | 2,119 / 2,119 | 0 / 192 | `inf` / `1.711` | `124` hold violations (`WHS = -0.772 ns`) needing hold buffers |
| **Pipelined FIR Filter** | Pipelined | — | — | `1.137` | All timing constraints met (`176` endpoints) |

![Pipelined FIR Filter Simulation](docs/images/fir-simulation.png)

---

### 2. Day 6 — FPGA Design Flow, Hardware Inference & Retiming
- **What we did:**
  - **Activities 1–2 (Zybo Board I/O):** Blinking LED (`led_blinking.v`) and debounced switch-controlled 4-bit/16-bit counter (`counter-1.v`, `debouncer.v`) using XDC pin constraints.
  - **Activity 3 (BRAM Inference):** Compared LUT-based RAM (`ram_lut.v`: `276` LUTs, `256` LUTRAM) against `ram_style = "block"` (`0.5` Block RAM Tile).
  - **Activity 4 (DSP Inference):** Synthesized a `16×16 → 32-bit` MAC with `use_dsp = "no"` vs. `use_dsp = "yes"`.
  - **Activity 5 (Register Retiming):** Applied synthesis retiming on an unbalanced multi-stage adder chain (`WNS = 0.003 ns`, `0` failing endpoints).
- **Core concept:** Coding style and synthesis attributes (`ram_style`, `use_dsp`) steer Vivado to infer dedicated hardened silicon (**BRAM** and **DSP48E1** slices) instead of wasting general-purpose LUT fabric.
- **Key result:** Enabling `use_dsp = "yes"` reduced the MAC from **`313` Slice LUTs & `81` Registers** down to **`1` DSP48E1 primitive & `1` Register**.

![Dedicated DSP48E1 Mapping](docs/images/dsp48e1-mapping.jpg)

---

### 3. Day 7 — Zynq-7000 Embedded Systems & Custom IP Integration
- **What we did:** Built hardware–software co-designs in Vivado IP Integrator + Vitis IDE connecting the **ZYNQ7 Processing System (PS)** with **Programmable Logic (PL)** peripherals over AXI (`AXI GPIO` for buttons/switches, custom `led_ip`, `AXI BRAM Controller` + `blk_mem_gen_0`) and verified execution over UART.
- **Core concept:** Packaging custom RTL as AXI4-Lite slave IP and memory-mapping PL peripherals into the ARM Cortex-A9 address space.

---

### 4. Day 8 — AXI-Streaming Interface & Scatter-Gather DMA
- **What we did:** Integrated a custom AXI-Stream FIFO (`axis_fifo_0`) with Xilinx `axi_dma_0` and verified a `DDR → Stream FIFO → DDR` loopback using scatter-gather interrupts in Vitis (`Successfully ran AXI DMA SG interrupt Example` at `115200` baud).
- **Core concept:** High-throughput, CPU-offloaded bulk data movement between DDR memory and streaming PL accelerators via AXI4-Stream and DMA interrupts.

![AXI-Stream FIFO and DMA Block Design](docs/images/axi-stream-dma-block-design.jpg)

---

### 5. Day 9 — Gigabit Ethernet & lwIP Image Processing
- **What we did:** Enabled the Zynq PS Gigabit Ethernet controller (`1 Gbps` PHY autonegotiation) running an `lwIP` TCP echo server (`192.168.1.10`) that receives a grayscale image (`lena_gray.bmp`), inverts every pixel (`255 - pixel`), and streams the processed image back to the host PC.
- **Core concept:** End-to-end embedded networking and real-time host–FPGA data transfer over TCP/IP using the Zynq PS EMAC and `lwIP`.

![Ethernet Grayscale Image Inversion Verification](docs/images/ethernet-image-inversion.jpg)

---

## Repository Structure

```text
design-to-deploy-fpga-soc/
├── day3-timing-pipelining-multipliers/
│   ├── array-multiplier-32bit/       # nopipeline.v, pipeline.v, tb.v
│   ├── booth-multiplier-32bit/       # booth_encoder.v, non-pipelined & pipelined RTL, testbench
│   └── fir-filter/                   # fir_filter.v (with ILA/VIO), cns.xdc
├── day6-fpga-flow-inference-retiming/
│   ├── led-blink/                    # led_blinking.v, constraint XDC
│   ├── switch-counter-debounced/     # counter-1.v, debouncer.v, XDC
│   ├── bram-inference/               # ram_lut.v, ram_2.v, ram_3.v, constraint.xdc
│   ├── dsp-inference/                # dsp_1.v, dsp-1.v, lut_3.v
│   └── register-retiming/            # unsynthesised.v, pipelined.v, const.xdc
├── docs/
│   ├── images/                       # 4 representative Vivado/Vitis result visuals
│   └── benchmarks-and-zynq-labs.md   # Detailed metrics and Zynq lab notes
├── .gitignore
└── README.md
```

---

## Author

**Padmapriya C J**  
B.Tech Electronics and Communication Engineering, NSS College of Engineering, Palakkad
