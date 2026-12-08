# Guitar Effects in Haskell on FPGA!

This project implements guitar effects for DE1-SoC board, in Clash.

## Building the project

## Running the tests

To build verilator tests first build the verilog files with clash
and then use the following command in the `tests/` directory:

```bash
verilator --cc --exe --build --trace -Wall -Wno-UNUSEDSIGNAL --top-module \
idEffect -Mdir obj_dir ../verilog/IDEffect.topEntity/idEffect.v \
idEffect_testbench.cpp -o sim
```

which you can then run with: `./obj_dir/sim`. This will create a
`out.wav` file with the result of the simulation, you can listen to it
with any program that plays `.wav` files, e.g. `play` from the `sox` package.

```bash
play out.wav
```
