---
name: Performance
description: Profiling, benchmarking, and regression detection. Use when code is slow, a gate regresses, or a benchmark needs updating.
---

# Performance

## Define the measurement first

- State the metric (latency, throughput, memory, allocations, I/O, startup) and the user-visible workload it
  represents.
- Choose a representative dataset and environment; record hardware, OS, runtime, and commit.
- Establish a baseline before changing code; record the command and result, and do not trust intuition or a single
  run.
- Warm up caches and JIT where relevant, then repeat enough to report median and tail percentiles.
- Keep measurement conditions stable; do not compare results across different machines or noisy environments.

## Change and compare

- Make one change at a time and compare against the same baseline.
- Report the distribution, not just the mean; include variance and outliers.
- Separate CPU, allocation, I/O, lock contention, and network effects before optimizing.
- Profile before optimizing; a flame graph or trace should identify the bottleneck.
- Keep the fast test loop fast; move slow or statistical checks to the appropriate tier.

## Regressions

- A performance regression is a failing gate when the project has one. Treat it like a bug: reproduce, minimise,
  fix, add a guard.
- Define the threshold and comparison window up front; record waivers with an owner and expiry.
- Document the root cause and the measurement in the project's record or benchmark reference location when one
  exists.
- Guard the fix with a benchmark or regression test at a stable seam.

## Avoid microbenchmark traps

- Prevent dead-code elimination and constant folding from removing the work being measured.
- Use realistic data sizes and access patterns; include setup and teardown costs that matter.
- Do not benchmark debug builds or instrumented builds unless that is the target.
- Prefer end-to-end measurements for user-visible claims; use microbenchmarks to explain them.

## Profiling tools

- Rust: `cargo bench`, `perf`, flamegraph.
- .NET: `dotnet trace`, BenchmarkDotNet.
- Python: `cProfile`, `py-spy`, `memray`.
- Node.js: `--prof`, `--cpu-prof`, clinic.
- JVM: JFR, async-profiler.

When a regression appears, hand the reproduction to `diagnosing-bugs` rather than guessing.

## Output

Report metric, workload, environment, baseline and candidate results, variance, threshold, and the evidence that
the change is real.
