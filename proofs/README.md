# CRPT ω-Tower — Formalization Proofs

Three parallel **machine-checked formalizations** of the CRPT ω-Tower
specification, in Lean 4, Rocq (Coq), and Agda. Each is a single monolithic
document that realizes the spec's labelled constructs **exactly** — no
approximations, no shortcuts.

- **Source of truth:** `../CRPT_OMEGA_TOWER_` (the specification, v1.0.0-rc9).
- **Conventions reference:** `../CRPT_RUST` (the engine). The proof files mirror
  its discipline: organized by the spec's eight genuine ranks (R0–R6, Rω); each
  section corresponds to a spec section; every formal item cites its R-label.

## The rigor contract

Definitions become structures/records/types; **theorems, lemmas, and
corollaries become theorems with actual machine-checked proofs.** Unlike the
Rust engine (which *checks* theorems on finite instances), the proof assistants
*prove* the universally-quantified statements. There is **no `sorry`, `admit`,
`Admitted`, `Axiom`, `postulate`, `{-# TERMINATING #-}`, `believe_me`, or
`--type-in-type`.** This is enforced:

| File | Assistant | No-axiom certificate |
|---|---|---|
| `CRPT_OMEGA_TOWER.lean` | Lean 4.29 | `#print axioms` blocks (R0.1: **0 axioms**) |
| `CRPT_OMEGA_TOWER.v`    | Rocq 9.2.1 | `Print Assumptions` → *Closed under the global context* |
| `CRPT_OMEGA_TOWER.agda` | Agda 2.6.4.3 | checked under `{-# OPTIONS --safe #-}` |

When the spec states something a faithful formalization cannot prove as written,
it is **flagged** (a `SPEC-FLAG` comment) and resolved in the spec — not stubbed.

## Verify

```sh
lean  CRPT_OMEGA_TOWER.lean      # Lean: prints the axiom audit, no errors
rocq compile CRPT_OMEGA_TOWER.v  # Rocq: prints "Closed under the global context"
agda  CRPT_OMEGA_TOWER.agda      # Agda: type-checks under --safe
```

## Status

Built rank by rank, each compiling green in all three before advancing.

- **R0.1 — Projection Systems and Fibers:** the RC9 proof set formalizes
  (`ProjSys`, `Fix`, `CNF_π` with single-valuedness, `≃_π`/`L_π`, `Obs_π`,
  `Fiber-Compl` T1(a–c) as local fiber results, `Global-Quot-Fact` T4 for
  global factorization through canonical-form representatives, and `Reify-Mono`
  T2). In this RF2 revision, T1(c) and T4 were updated together. Lean, Agda,
  and Rocq 9.2.1 successfully checked the updated monoliths.
  `Fiber-InfoComp` (remark) and `CRPT-Fiber` (the `π:=ρ_M` instance bridge)
  remain authored in the R1 block, as the engine defers them.

Inconsistencies found during formalization are resolved in the spec; see the
spec's rc9 history (e.g. the R0.1 `≃_π`/`Fiber-Compl` scoping to `Conv(π)`).
