# Workstation System Profile

> Inspected on Windows 11 using Git Bash (`MINGW64_NT-10.0-26200`) and PowerShell CIM (`Get-CimInstance`) fallbacks where native GNU/Linux utilities (`lscpu`, `free`, `lsblk`) are not bundled in Git for Windows.

## Hardware & OS Specifications

| Component | Specification |
| --- | --- |
| **CPU Model & Cores** | 12th Gen Intel(R) Core(TM) i5-12450H (8 physical cores, 12 logical processors) |
| **Total / Available RAM** | 15.68 GiB (16,437,396 KB) total / ~2.47 GiB (2,593,336 KB) available at inspection |
| **Primary Storage** | SAMSUNG MZVL4512HBLU-00BH1 — 476.94 GiB (512 GB) SSD |
| **OS & Kernel Version** | Microsoft Windows 11 Home Single Language (10.0.26200) — Git Bash `MINGW64_NT-10.0-26200 3.6.10-710e5275.x86_64` |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

Divide `75` repeatedly by `2` and record each quotient and remainder:

- `75 ÷ 2 = 37` remainder **1** (LSB)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top gives: **`1001011₂`** (`64 + 8 + 2 + 1 = 75`).

### 2. Binary `110101` to Decimal (Positional Weights)

Multiply each bit by its corresponding power of `2` from left (`2⁵`) to right (`2⁰`):

- `1 × 2⁵ = 1 × 32 = 32`
- `1 × 2⁴ = 1 × 16 = 16`
- `0 × 2³ = 0 × 8 = 0`
- `1 × 2² = 1 × 4 = 4`
- `0 × 2¹ = 0 × 2 = 0`
- `1 × 2⁰ = 1 × 1 = 1`

Sum of positional values: `32 + 16 + 0 + 4 + 0 + 1 =` **`53₁₀`**.

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital transistors reliably represent and switch between two distinct voltage states (on/off, `1`/`0`), providing high noise immunity and simple, fast logic-gate circuits.
