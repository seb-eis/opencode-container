---
name: Codebase Design
description: Design deep modules with small interfaces at useful seams. Use when shaping a module interface, choosing a test boundary, or judging whether an abstraction earns its place.
---

# Codebase Design

Use these terms precisely, while preserving the project's established public names and vocabulary:

| Term | Meaning |
| --- | --- |
| Module | Anything with an interface and an implementation: a function, class, package, or subsystem. |
| Interface | Everything a caller must know: signature, invariants, ordering, errors, configuration, and relevant performance. |
| Implementation | The code behind the interface. |
| Depth | How much useful behaviour a caller gains per unit of interface learned. |
| Seam | Where behaviour can be changed or observed without editing callers. |
| Adapter | A concrete implementation that satisfies an interface at a seam. |
| Leverage | The capability callers gain from depth. |
| Locality | How closely change, bugs, and verification stay together. |

## Principles

- Aim for substantial behaviour behind a small interface.
- Apply the deletion test: if deleting the module makes complexity vanish, it was a pass-through; if complexity
  reappears at many callers, it was earning its place.
- Put tests at the same interface callers use. Tests that reach private helpers usually indicate the wrong seam or a
  shallow module.
- Do not create an abstraction for one hypothetical adapter. A seam becomes real when production and tests, or two
  real implementations, need it.
- Accept externally meaningful dependencies instead of constructing hidden global state.
- Prefer observable results over mutation that callers cannot see or test.
- Keep the surface small and deepen a module only when it is likely to survive.

## Design questions

Before freezing a structural design, answer:

1. What is the module, and what sits behind its interface?
2. Which behaviour should callers not need to know?
3. Where is the seam, and is it at the highest useful level?
4. Which dependencies are in-process, locally substitutable, remote but owned, or truly external?
5. What test crosses the interface and proves the behaviour?
6. Would deleting the module concentrate complexity or merely move it?
7. Is this a real seam or a speculative abstraction?

When the shape matters, sketch two or three meaningfully different interfaces: one minimal, one flexible, and one
optimized for the common caller. Compare depth, locality, and seam placement. Ask the owner to choose only when the
trade-off is a product decision rather than an engineering detail.

Finish with the chosen interface, hidden behaviour, seam and test surface, rejected alternatives, and remaining
risks.

## Attribution

Adapted for OpenCode V2 from Matt Pocock's upstream [codebase-design skill](https://github.com/mattpocock/skills/tree/main/skills/engineering/codebase-design).
Copyright (c) 2026 Matt Pocock. Licensed under MIT; see [LICENSE](./LICENSE).
