# Original-to-Output Workflow (Task 3: Simulate testbench)

```text
Task 2 RTL (rtl/digital_controller.v & rtl/digital_controller_comb.v)
  + data/original/ (unmodified practice-data.csv, data-dictionary.csv, validation-template.csv)
  + data/synthetic/validation-cases-synthetic.csv (labeled edge cases T01-T09)
          │
          ▼
tb/tb_digital_controller.v  (self-checking Verilog-2001 testbench, 24 vectors)
scripts/simulate_testbench.py  (Python stdlib mirror; runs iverilog/vvp if installed)
          │
          ▼
outputs/
  ├── simulation-results.csv             (24 vectors: expected vs seq_q vs comb_y)
  ├── validation-results.csv             (T01-T03 required + T04-T12 extended)
  ├── testbench-trace.csv                (12-cycle posedge clk trace)
  ├── digital_controller_behavioral.vcd  (behavioral VCD for GTKWave)
  ├── waveform.svg                       (vector timing diagram)
  └── simulation-log.txt                 (transcript + honest HDL sim status)
```
