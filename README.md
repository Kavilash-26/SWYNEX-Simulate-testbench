# SWYNEX Task 3 — Simulate Testbench (Digital Controller, Simulated)

Self-checking testbench and comparative simulation evidence for the simulated **Digital Controller** (**Task 3: Simulate testbench**), building on Task 1 and Task 2.  
All supplied and added inputs are **synthetic practice data only** (no PII or credentials).

## Waveform (12-Cycle Testbench Trace)

![Testbench Simulation Trace](outputs/waveform.svg)

## Quick Summary

- **Self-checking testbench:** [`tb/tb_digital_controller.v`](tb/tb_digital_controller.v) tests power-up reset, all 16 exhaustive truth-table rows (`T01`–`T16`), active-high reset override, `enable=0` synchronous clear (no hold), and back-to-back toggles — **24 vectors**, comparing `output_q` (registered) and `output_y` (combinational) against expected values.
- **Validation results:** `12/12 PASS` (including `T01`–`T03` required cases, `T04`–`T09` extra edge cases, `T10` 24-vector sweep, `T11` 12-cycle trace/VCD, and `T12` honest simulator availability check).

## Key Files

| Path | Description |
| :--- | :--- |
| `tb/tb_digital_controller.v` | Self-checking Verilog-2001 testbench (`apply_and_check` task, VCD dump) |
| `rtl/digital_controller.v` / `rtl/digital_controller_comb.v` | Synthesizable RTL modules carried forward from Task 2 |
| `scripts/simulate_testbench.py` | Python stdlib harness (runs `iverilog`/`vvp` when installed, else behavioral mirror) |
| `data/original/` | Unmodified supplied CSVs |
| `data/synthetic/validation-cases-synthetic.csv` | Clearly labeled synthetic edge-case inputs |
| `outputs/simulation-results.csv` | All 24 simulated vectors (expected vs observed `seq_q` & `comb_y`) |
| `outputs/validation-results.csv` | Validation table matching `validation-template.csv` schema |
| `outputs/testbench-trace.csv` / `outputs/waveform.svg` | 12-cycle `posedge clk` trace & timing diagram |
| `outputs/digital_controller_behavioral.vcd` | Behavioral VCD waveform (GTKWave-readable) |
| `outputs/simulation-log.txt` | Complete execution transcript + honest simulator status |

## Reproduce

```bash
# Python behavioral harness + lint/checks (stdlib only)
python scripts/simulate_testbench.py

# Native Verilog simulation (Icarus Verilog, when installed)
iverilog -g2001 -Wall -o outputs/sim.out rtl/digital_controller.v rtl/digital_controller_comb.v tb/tb_digital_controller.v
vvp outputs/sim.out
```

## Limitations

- `iverilog`/`vvp` was **not installed** in the local run environment, so native HDL simulation is honestly reported as `NOT_INSTALLED` in `outputs/simulation-log.txt` rather than falsely claimed as executed.
- All timing/electrical specs (clock frequency, voltage, setup/hold, gate delays) belong to **Task 4 (`Document timing and results`)**.
