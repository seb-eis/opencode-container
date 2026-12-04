---
name: Performance
description: Profiling, benchmarking, and regression detection. Use when code is slow, a gate regresses, or a benchmark needs updating.
---

# Performance

## Measure first

- Establish a baseline with the repository's benchmark tooling (`cargo bench`, .NET benchmarks,
  pytest, or equivalent) before changing anything.
- Record baselines and thresholds in the project's benchmark reference location.

## Change and compare

- Make one change at a time and compare against the baseline.
- Keep the fast test loop fast; move slow or statistical checks to the appropriate tier.

## Regressions

- A performance regression is a failing gate. Treat it like a bug: reproduce, minimise, fix, add a guard.
- Document the root cause and the measurement in the project's record.

## Profiling tools

- Rust: `cargo bench`, `perf`, flamegraph.
- .NET: `dotnet trace`, BenchmarkDotNet.
- Python: `cProfile`, `py-spy`.