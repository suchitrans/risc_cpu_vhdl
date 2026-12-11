# RISC-V CPU in VHDL

An RV32I-subset processor designed from scratch in VHDL, built version by version: a single-cycle core (v0.1) first, then a 5-stage pipeline.

![Block diagram](docs/block_diagram.png)

## v0.1 – Single-cycle core
- **ISA:** RV32I subset – add, sub, and, or, lw, sw, beq, jal
- **Formats:** R, I, S, B, J (standard RV32I encoding)
- **Registers:** 32 × 32-bit, x0 hardwired to zero
- **Memory:** Harvard, 256 words each, byte-addressed, little-endian, word-aligned
- **Reset:** asynchronous, active high, PC = 0x00000000
- **Tools:** Vivado (simulation and synthesis)

Full specification: [docs/spec_v0.1.md](docs/spec_v0.1.md)

## Structure
| Folder | Contents |
|---|---|
| `rtl/` | fetch, regfile, immgen, main_control, alu_control, alu, instr_mem, data_mem, wr_back |
| `tb/` | one self-checking testbench per module |
| `docs/` | specification, block diagram |

## Status
- [x] v0.1 specification
- [x] Block-level architecture
- [x] All modules implemented and verified individually
- [ ] Top-level integration
- [ ] Test programs on the full core
- [ ] v0.2: 5-stage pipeline
