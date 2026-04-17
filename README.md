# SPPS — Signed Positional Prüfer Sequence (Linux Edition)

**A Bijective O(n) Encoding for Rooted Directed Ordered Trees**

> Submitted to **ESA 2026 Track E** (Engineering and Experiments)

---

## 🐧 Linux Hardware Emulation & Profiling Suite

**IMPORTANT:** This repository contains the completely adapted, bare-metal Linux benchmarking suite for the SPPS algorithm. This suite has been cleanly migrated from macOS / Apple Silicon to natively run on Linux with identical benchmarking rigor.

It is explicitly built and configured for **Ubuntu 22.04 LTS (x86_64)** arrays, taking full advantage of `g++` (`-march=native`) cross-compilation alongside Linux `perf stat` and `AMD uProf` pipeline profiling methodologies (acting as direct equivalents to Apple's `xctrace` profiling schema).

### Included Linux Migration Tooling:
* **Makefile**: Pre-configured for Linux `g++` compilation with `-lpthread` and standard library integrations.
* **RSS Tracking Engine**: Upgraded `<sys/resource.h>` bindings explicitly converting `ru_maxrss` fields securely into MBs using standard Linux kilobytes configurations, decoupling it from the old MacOS byte outputs.
* **Architecture Mappings**: Deep integration into microarchitectural pipeline bottleneck profiling (Frontend Bound / Backend Bound) via bundled shell scripts utilizing bare metal hardware performance counters.

---

## Overview

SPPS encodes rooted, directed, ordered trees into a single integer array of length *n*−1 in **O(n) time** and **O(n) space** under the word-RAM model. It resolves three fundamental gaps in classical Prüfer sequences:

| Gap | Classical Prüfer | SPPS |
|-----|-----------------|------|
| **Root identity** | ✗ Lost | ✓ Virtual root injection |
| **Edge direction** | ✗ Lost | ✓ Sign encoding (±1) |
| **Sibling ordering** | ✗ Lost | ✓ Mixed-radix packing |

### Key Results (Django AST, n = 2,325,575)

| Method | Roundtrip (ms) | B/node | Speedup |
|--------|---------------|--------|---------|
| **SPPS** | **65.82** | 8.00 | **1.00×** |
| LOUDS (O(1)) | 135.44 | 0.25 | 2.06× slower |
| FlatBuffers | 215.26 | 20.00 | 3.27× slower |
| Protobuf (Arena) | 195.79 | 6.13 | 2.97× slower |

---

## Repository Structure

```
├── block_a_correctness.cpp      # 12,006 encode-decode-verify tests
├── block_b_linearity.cpp        # O(n) linearity proof (4 topologies × 8 scales)
├── block_c_benchmarks.cpp       # 4 methods × 3 datasets × 30 trials
├── block_d_louds.cpp            # LOUDS head-to-head comparison
├── block_e_compression.cpp      # SPPS + zstd compression experiments
├── block_f_tail_latency.cpp     # Percentile latency analysis (P50–P99)
├── block_g_downstream.cpp       # Downstream macro-benchmark (mock compiler)
├── block_h_worked_examples.cpp  # Step-by-step encoding/decoding traces
├── profiler.cpp                 # Combined profiler (all methods × datasets)
├── profiler_isolated.cpp        # Per-method isolated profiler for perf/uProf
├── tree.proto                   # Protobuf schema
├── tree.fbs                     # FlatBuffers schema
├── Makefile                     # Build system (g++ / Linux x86-64)
├── datasets/                    # Standardized experimental payloads
└── scripts/
    ├── install_deps.sh          # Ubuntu 22.04 dependency installer
    ├── run_all_blocks.sh        # Executes entire compiled runtime suite
    ├── run_perf_profile.sh      # Native `perf` instructions/cycles traces
    └── run_uprof_profile.sh     # Native `AMD uProf` pipeline breakdown
```

---

## Quick Start (Ubuntu 22.04)

### 1. Install Dependencies

```bash
sudo ./scripts/install_deps.sh
```

### 2. Build via g++

```bash
make gen-proto   # Regenerate protobuf/flatbuffers C++ headers natively
make all         # Build all 10 benchmarking targets
```

### 3. Run Experiments

```bash
# Full sequence (all blocks natively evaluated)
./scripts/run_all_blocks.sh
```

### 4. Linux Microarchitectural Profiling

```bash
# Basic PMU counters: instructions, cycles, IPC, cache misses
sudo ./scripts/run_perf_profile.sh

# Full AMD Zen 3+ pipeline decomposition
sudo ./scripts/run_uprof_profile.sh
```

---

## Hardware Counters Platform Configuration

| Param | Configured Value |
|------|-------|
| Target CPU | AMD Ryzen 5 7235HS (4C/8T, Zen 3+, 3.2–4.2 GHz) |
| Minimum Linux Build | Ubuntu 22.04 LTS (x86_64) |
| Standard Runtime Engine | g++ 11.x, `-std=c++17 -O3 -march=native` |
| Profiling Targets | Native `perf stat` + `AMD uProf` pipeline profiling |

### Original Mac to Native Linux Analytics Matrix:
| Original macOS Trace | Native Linux / AMD Ryzen Execution Route |
|---|---|
| Instructions retired | `perf stat -e instructions:u` |
| CPU cycles | `perf stat -e cycles:u` |
| Delivery bottleneck | `Frontend Bound` (AMD uProf native extraction) |
| Processing bottleneck | `Backend Bound` (AMD uProf native extraction) |
| Discarded (speculation) | `Bad Speculation` (AMD uProf native extraction) |
| Useful Execution | `Retiring` (AMD uProf native extraction) |
| Peak memory RSS mapping | `/usr/bin/time -v` |

---

## Citation

```bibtex
@inproceedings{spps2026,
  title     = {Signed Positional Pr{\"u}fer Sequences: A Bijective O(n) Encoding for Rooted Directed Ordered Trees},
  author    = {[Author]},
  booktitle = {Proc. 34th European Symposium on Algorithms (ESA 2026)},
  year      = {2026},
  note      = {Track E: Engineering and Experiments}
}
```

---

## License

This codebase has been architected completely for academic research. Refer to the formal paper submission for expansive topological details.
