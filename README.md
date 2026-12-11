# RISC-V CPU in VHDL

An RV32I-subset processor designed from scratch in VHDL, built version by version: a single-cycle core (v0.1) first, then a 5-stage pipeline.

## v0.1 – Single-cycle core
- **ISA:** RV32I subset – add, sub, and, or, lw, sw, beq, jal
- **Formats:** R, I, S, B, J (standard RV32I encoding)
- **Registers:** 32 × 32-bit, x0 hardwired to zero
- **Memory:** Harvard, 256 words each, byte-addressed, little-endian, word-aligned
- **Reset:** asynchronous, active high, PC = 0x00000000
- **Tools:** Vivado (simulation and synthesis)

Full specification: [docs/RISC_New_specification.docx](docs/RISC_New_specification.docx)

Design notes (block-level worksheet): [docs/design_worksheet_v0.1.pdf](docs/design_worksheet_v0.1.pdf)

## Structure
| Folder | Contents |
|---|---|
| `rtl/` | fetch, regfile, immgen, main_control, alu_control, alu, instr_mem, data_mem, wr_back |
| `tb/` | one testbench per module, verified via waveform simulation in Vivado |
| `docs/` | specification, design worksheet |

## Status
- [x] v0.1 specification
- [x] Block-level design of all modules
- [x] All 9 modules implemented and verified individually
- [ ] Top-level block diagram
- [ ] Top-level integration
- [ ] Test programs on the full core
- [ ] v0.2: 5-stage pipeline
