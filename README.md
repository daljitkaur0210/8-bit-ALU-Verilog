# 8-Bit Arithmetic Logic Unit (ALU) in Verilog

A combinational 8-bit Arithmetic Logic Unit (ALU) designed in Verilog HDL supporting 16 arithmetic, shift, and bitwise logic operations with a 16-bit output bus, division remainder output, and status flags (`Carry`, `Overflow`, `Zero`, `Sign`, and `Divide-by-Zero`).

## Architecture Overview
- **Inputs:** Two 8-bit operands (`a[7:0]`, `b[7:0]`) and a 4-bit opcode selector (`sel[3:0]`).
- **Outputs:** A 16-bit primary output (`result[15:0]`), 16-bit division remainder (`remainder[15:0]`), and 1-bit status flags (`carry`, `overflow`, `zero`, `sign`, `div_zero`).
- **Modular Structure:** Separate combinational Arithmetic Unit (`sel[3] = 0`) and Logic Unit (`sel[3] = 1`) routed through an output multiplexer to prevent unintended signal toggling across modes.

## Operations & Opcode Table

| `sel[3:0]` | Unit | Operation | Description |
| :--- | :--- | :--- | :--- |
| `0000` | Arithmetic | Addition | `a + b` (sets `carry`, `overflow`) |
| `0001` | Arithmetic | Subtraction | `a - b` (sets `carry`/borrow, `overflow`) |
| `0010` | Arithmetic | Multiplication | `a * b` (16-bit unsigned product) |
| `0011` | Arithmetic | Division | `a / b` with `remainder` and `div_zero` flag |
| `0100` | Arithmetic | Shift Left | Logical shift left (`a << 1`, `carry = a[7]`) |
| `0101` | Arithmetic | Shift Right | Logical shift right (`a >> 1`, `carry = a[0]`) |
| `0110` | Arithmetic | Increment | `a + 1` (sets `carry`, `overflow`) |
| `0111` | Arithmetic | Decrement | `a - 1` (sets `carry`, `overflow`) |
| `1000` | Logic | AND | `a & b` |
| `1001` | Logic | OR | `a \| b` |
| `1010` | Logic | NAND | `~(a & b)` |
| `1011` | Logic | NOR | `~(a \| b)` |
| `1100` | Logic | NOT B | `~b` |
| `1101` | Logic | XOR | `a ^ b` |
| `1110` | Logic | XNOR | `~(a ^ b)` |
| `1111` | Logic | NOT A | `~a` |

## How to Simulate (Icarus Verilog + GTKWave)

```
iverilog  ALU_8bit.v alu_test.v
vvp a.out
gtkwave alu_output.vcd
```

## Simulation Waveform

![ALU Simulation Waveform](waveform.png)