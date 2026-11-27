# Benchmarks & Zynq-7000 Lab Notes

## Day 3 — Timing, Pipelining & Multiplier Comparison

- **Pipelined FIR Filter (`xc7k70tfbv676-1`):**
  - Synthesis timing summary: `WNS = 1.137 ns`, `WHS = 0.074 ns`, `WPWS = 1.150 ns`, `0` failing endpoints across `176` setup/hold endpoints.
- **32-bit Multipliers:**
  - **Array Multiplier:**
    - Non-pipelined (`mul32_single`): `57` Slice LUTs, `65` Slice Registers, `4` DSPs, `132` Bonded IOBs (`WNS = inf` unconstrained).
    - Pipelined (`mul32_pipeline`): `114` Slice LUTs, `233` Slice Registers, `8` DSPs, `132` Bonded IOBs (`WNS = 7.313 ns`, `WHS = 0.138 ns`, `0` failing endpoints).
  - **Booth Multiplier:**
    - Non-pipelined (`booth_multiplier32`): `1,362` Slice LUTs, `369` Slices, `128` Bonded IOBs (`WNS = inf`).
    - Pipelined (`booth_multiplier32_pipe`): `1,528` Slice LUTs, `384` Slice Registers, `405` Slices, `130` Bonded IOBs (`WNS = 1.552 ns`, `WHS = 0.085 ns`, `0` failing endpoints).
  - **Vedic Multiplier (`xc7a200tsbg484-3`):**
    - Non-pipelined (`vedic32x32`): `2,119` Slice LUTs, `432` F7 Muxes, `64` F8 Muxes, `128` Bonded IOBs (`WNS = inf`).
    - Pipelined (`vedic32x32`): `2,119` Slice LUTs, `192` Slice Registers, `408` F7 Muxes, `60` F8 Muxes, `129` Bonded IOBs (`WNS = 1.711 ns`, `WHS = -0.772 ns` with `124` hold failing endpoints).

## Day 6 — Hardware Inference & Retiming (`xc7z010clg400-1`)

- **BRAM Inference:** `ram_lut` baseline consumed `276` Slice LUTs (`256` LUTRAM) and `16` Slice Registers; forcing `ram_style = "block"` mapped storage to `0.5` Block RAM Tile.
- **DSP Inference:** `mac_lut` (`use_dsp = "no"`) required `313` Slice LUTs and `81` Slice Registers; `mac_dsp` (`use_dsp = "yes"`) mapped to `1` `DSP48E1` primitive and `1` Slice Register.
- **Retiming:** Unbalanced adder-chain pipeline achieved `WNS = 0.003 ns`, `WHS = 0.145 ns` across `10` endpoints (`0` failing endpoints).

## Days 7–9 — Zynq-7000 SoC Integration

1. **Custom AXI Peripheral & BRAM (`Day 7`):**
   - Integrated `processing_system7_0`, `axi_smc` (AXI SmartConnect), `rst_ps7_0_100M`, custom `led_ip_0`, `axi_bram_ctrl_0` + `blk_mem_gen_0`, and dual `AXI GPIO` blocks for buttons (`btns_4bits`) and switches (`sws_4bits`).
2. **AXI-Stream DMA Loopback (`Day 8`):**
   - Connected custom `axis_fifo_0` (`axis_fifo_v1.0`) to `axi_dma_0` in scatter-gather mode (`DDR → MM2S → Stream FIFO → S2MM → DDR`), verified via Vitis (`Successfully ran AXI DMA SG interrupt Example` at `115200` baud).
3. **Gigabit Ethernet & lwIP Image Inversion (`Day 9`):**
   - Configured Zynq PS Gigabit Ethernet (`1000 Mbps` PHY autonegotiation), default IP `192.168.1.10`, netmask `255.255.255.0`, and `lwIP` TCP echo server inverting received `lena_gray.bmp` pixel bytes (`255 - imgBuffer[j]`) and streaming the processed image back to the host PC.
