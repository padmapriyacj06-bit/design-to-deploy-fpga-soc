# Design to Deploy — ASIC & FPGA SoC Design

Hardware RTL designs, Xilinx Vivado synthesis/timing benchmarks, and Zynq-7000 SoC integration labs completed during the **Two-Week Short-Term Training Program on ASIC & FPGA SoC Design** (*Department of Electronics, Cochin University of Science and Technology (CUSAT), Kochi — June 1–12, 2026*).

---

## Program Scope & Modules Covered

| Day / Module | Topics & Hardware Implementations |
| :--- | :--- |
| **Day 3 — Timing, Pipelining & Parallelism** | Pipelined FIR Filter (`ila_0` / `vio_0`); 32-bit **Array**, **Booth**, and **Vedic** Multipliers (Pipelined vs. Non-Pipelined) on Kintex-7 / Artix-7 |
| **Day 6 — FPGA Design Flow & Inference** | Zybo LED blink & debounced switch counter; **BRAM inference** (`ram_style` vs. LUTRAM); **DSP48E1 inference** (`use_dsp="yes"` vs. LUT MAC); **Register Retiming** |
| **Day 7 — Zynq Embedded Systems & Custom IP** | Vivado IP Integrator + Vitis IDE: `ZYNQ7 Processing System`, `AXI GPIO`, custom `led_ip`, `AXI BRAM Controller` + `blk_mem_gen_0` |
| **Day 8 — AXI-Streaming & DMA** | Custom `axis_fifo_0` + `axi_dma_0` (`DDR → AXI-Stream FIFO → DDR`) with Vitis scatter-gather interrupt loopback |
| **Day 9 — Gigabit Ethernet & lwIP Image Processing** | Zynq PS Gigabit Ethernet (`1 Gbps` PHY autonegotiation) + `lwIP` TCP echo server (`192.168.1.10`) performing real-time grayscale image inversion |

**Activity Demo Videos:** [Google Drive Folder](https://drive.google.com/drive/folders/1vI4SIn3kdKOjiJ6eDqbLf3VCtz6Y9qf0?usp=drive_link)

---

## Day 3: 32-bit Multiplier Architecture Benchmarks (`xc7k70tfbv676-1`)

| Architecture | Version | Slice LUTs | Slice Registers | WNS (ns) | Notes |
| :--- | :--- | :---: | :---: | :---: | :--- |
| **Array Multiplier** | Non-Pipelined | 57 | 65 | `inf` *(unconstrained)* | Minimal baseline |
| **Array Multiplier** | Pipelined | 114 | 233 | `7.313` | 0 failing endpoints |
| **Booth Multiplier** | Non-Pipelined | 1,362 | 0 | `inf` *(unconstrained)* | Shift-and-add reduction |
| **Booth Multiplier** | Pipelined | 1,528 | 384 | `1.552` | 3-stage adder tree; 0 failing endpoints |
| **Vedic Multiplier** | Non-Pipelined | 2,119 | 0 | `inf` | Hierarchical `vedic16x16 × 4` |
| **Vedic Multiplier** | Pipelined | 2,119 | 192 | `1.711` *(hold viol.)* | Setup met; 124 hold failing endpoints (`WHS = -0.772 ns`) |

### Pipelined FIR Filter Simulation (Vivado)

![Pipelined FIR Filter Simulation](docs/images/fir-simulation.png)

---

## Day 6: Hardware Inference (BRAM & DSP48E1)

- **BRAM Inference:** Replacing LUT-based memory (`276` Slice LUTs, `256` LUTRAM) with `ram_style = "block"` synthesized into **`0.5` Block RAM Tile**.
- **DSP Inference (`16×16 → 32-bit` MAC):**
  - `use_dsp = "no"` → **`313` Slice LUTs**, **`81` Slice Registers**
  - `use_dsp = "yes"` → **`1` DSP48E1**, **`1` Slice Register**

| LUT-Based MAC Netlist (`use_dsp="no"`) | Dedicated `DSP48E1` Mapping (`use_dsp="yes"`) |
| :---: | :---: |
| ![LUT MAC Netlist](docs/images/dsp-mac-netlist.jpg) | ![DSP48E1 Netlist](docs/images/dsp48e1-mapping.jpg) |

---

## Days 7–9: Zynq-7000 SoC, AXI-Stream DMA & Gigabit Ethernet

| Custom `led_ip` + AXI BRAM Block Design | AXI-Stream FIFO + Scatter-Gather DMA |
| :---: | :---: |
| ![Zynq AXI BRAM Design](docs/images/zynq-axi-bram-block-design.jpg) | ![AXI Stream DMA Design](docs/images/axi-stream-dma-block-design.jpg) |

| Vitis AXI DMA SG Loopback Console | lwIP TCP Echo Server & Image Inversion (`1 Gbps`) |
| :---: | :---: |
| ![Vitis DMA Console](docs/images/vitis-dma-sg-console.png) | ![lwIP TCP Echo Console](docs/images/lwip-tcp-echo-vitis.png) |

<p align="center">
  <img src="docs/images/ethernet-image-inversion.jpg" alt="Ethernet Grayscale Image Inversion Verification" width="640" />
  <br />
  <em>Host PC vs. Zynq PS Ethernet loopback output verifying real-time pixel inversion (<code>255 - pixel</code>) over lwIP TCP</em>
</p>

See [docs/benchmarks-and-zynq-labs.md](docs/benchmarks-and-zynq-labs.md) for full resource counts, timing figures, and lab summaries across all five days.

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
│   ├── images/                       # Vivado synthesis, waveform, block design & Vitis captures
│   └── benchmarks-and-zynq-labs.md   # Complete metrics and Zynq IP/DMA/Ethernet notes
├── .gitignore
└── README.md
```

---

## Author

**Padmapriya C J**  
B.Tech Electronics and Communication Engineering, NSS College of Engineering, Palakkad
