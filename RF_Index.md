# CRPT — Abstract Anchor: Reification Fractal Specification Index

This is the canonical multi-file specification for the CRPT ω-indexed tower. Each rank is presented in its own file for clarity and modularity. All files in this index together constitute the sole source of truth for the CRPT abstract anchor.

## Structure

- [# Substrate — Motivating Preamble Universal Projection Framework](RF_Substrate.md)
  *Substrate-independent statement of all major CRPT theorems for an arbitrary projection system Π. CRPT is instantiated as one example. All R0 Instance theorems carry corrected cross-references into R1–R6.*

- [# Kernel / Substrate Layer CRPT Substrate, Axioms, Aspects, and Modes](RF_Kernel.md)
  *The substrate definition (Sub.1.D1), the nine PA-\* axioms (Ker.2–Sub.4), and the six axiom profiles (Pure-WF through NWF-Full). Includes WF-Canon (Sub.7.T1) and Nat-CC (Sub.4.T2).*

- [# Kernel / Substrate Layer Projection, Aspect, Depth, Canonical Form, and Fibers](RF_Kernel.md)
  *The projection operator ρ_M (Sub.8.D1), the two-aspect partition ↓_M / ∞_M (Sub.9.D4–D2), derivation height d_M (Sub.10.D2), the canonical form map CFix(ρ_M) (Ker.11.D1), and NFC fibers (Ker.12.D1). Includes Inf-Dual (Sub.9.T7) and Asp-Exh (Sub.9.T8).*

- [# Horizon Layer Horizon, Classification, and Persistent Canonical Invariants](RF_Horizon.md)
  *Horizon predicates H_S, H_I, H_O (Hor.1.D1–D4), orbit signature sig_M (Hor.1.D5), H_I-WD kernel theorem (Hor.1.T2), the six-class partition (Hor.2.D2, Hor.2.T1), the twelve-class native extension (Hor.4), and CNF∞_M (Hor.3.D6) with SC-1 through SC-4 (Hor.3.D2–D5).*

- [# Observer Layer Observer, Gateway, Valuation, Duality, Self-Projection, and Perturbation](RF_Observer.md)
  *The Observable Triple 𝒪 (Obs.1), Gateway / PA-Reach (Obs.2), Projection Valuation (Obs.3), the five Duality theorems (Obs.4), Inversion Horizon / CPD / CIH (Obs.5), Self-Projection (Obs.6), and Coherent Perturbation (Obs.7).*

- [# Algebra Layer Projection Algebra, Model Theory, Homomorphisms, and Instance Order](RF_Algebra.md)
  *Projection Algebra (Obs.8/Alg.1), Homomorphisms and ProjSys (Alg.2), the CRPT formal theory T_CRPT / Σ_CRPT (Alg.2–Alg.2) including Mod-Corr (Alg.3.T1), Cat-Eq (Alg.3.T3), Scope Boundaries (Alg.2), and FOL-Fin (Alg.3.T4). Instance Order (Alg.3).*

- [# Persistence Layer Persistent Orbit Invariants, NWF Horizons, Aspect-Type Determinacy, and Degeneracy](RF_Persistence.md)
  *Asymptotic orbit invariants (Pers.1), orbit-type three-tier framework (Pers.2), full AOI proofs including SC-Imp (Pers.3), NWF horizon partition A*–F* (Pers.4), aspect-type determinacy (Pers.5), and degeneracy (Pers.6).*

- [# Geometry Layer Categorical Collapse, Functoriality, and Instance-Theory Fibration](RF_Geometry.md)
  *Abstraction as epimorphism / Galois insertion (Geo.1), CRPT's own structure shown categorical by self-application (Geo.2), and the CRPT functor (Geo.3).*

- [# Geometry Layer Tower, Horizontal-Vertical Duality, Fractality, and Strict Omega-Categories](RF_Geometry.md)
  *The Tower construction (Geo.4), HV-Duality (Geo.9), Strict ω-Category structure (Geo.10), CRPT-Fractal definition and Twr-Fractal theorem (Geo.8), and Native Framework Validation (Geo.11).*

- [# Loop Layer Self-Application of CRPT: The Theory Applied to Itself](RF_Loop.md)
  *Self-substrate definition 𝒰_CRPT (Loop.1), Self-Horizon classification (Loop.2), rank function m_CRPT (Loop.3), Tower-of-Towers (Loop.4), Self-FP fixed-point uniqueness theorem (Loop.5), Anchor-Fractal closure (Loop.6), and the Notation Index (LR.32).*

## Cross-File Reference Convention

All constructs are identified by their §-label (e.g., `Hor.1.T2`) which is unique
across the entire anchor. L-level addresses (e.g., `Hor.1.2a`) indicate the file and
section. Cross-file references use the form: `TheoremName (§x.y.Tz, Lfile.section)`.

## Dependency Order

```
R0          ← standalone (no CRPT-specific dependencies)
R1          ← R0
R1          ← R0, R1
R2          ← R0, R1
R3          ← R0, R1, R2
R4          ← R0, R1, R2, R3
R5          ← R0, R1, R2, R3, R4
R6          ← R0–R5
R6          ← R0–R6
Rω          ← R0–R6 (all prior levels)
```

See each file for the full details of that rank.

- [# Geometry Layer Tower Construction, Horizontal-Vertical Duality, and Fractality](RF_Geometry.md)
  *The Free Monoidal Algebra FMA(Q_M) (Geo.4), the Reification operator (Geo.5), Fixpoints-to-Basics (Geo.5), horizon inheritance (Geo.5), PA-* preservation (Geo.6), the reification fractal sequence (Geo.7), faithful embedding (Geo.7), NWF-extended Reify* (Geo.8), Horizontal-Vertical Duality (Geo.9), discriminability (Geo.9), tower ω-category (Geo.10), axiom consistency (Geo.11), tail self-similarity and CRPT-Fractal theorem (Geo.8). **CRPT additions:** Geo.9 supplementary lemmas (`Prop-σ-Reify`, `Reify-Red-Struc`, `Reify-Pure-WF`, `Tower-Inf`, `Q_M-Card`).*

- [# Loop Layer Self-Application of CRPT: CRPT Applied to Itself](RF_Loop.md)
  *Self-substrate 𝒰_CRPT (Loop.1), self-horizon classification (Loop.2), rank function m_CRPT (Loop.3), tower of towers (Loop.4), self-consistency fixed point (Loop.5), anchor fractality (Loop.6). **CRPT additions:** Loop.7 supplementary lemmas (`CRPT-Acyclic`, `Self-CRPT-Finite`, `CRPT-WF`, `Rω-FixedPt-Unique`).*

---

## CRPT Support Files

- [# Global Map](RF_GLOBAL_MAP.md) — Tower dependency DAG, level summaries, cross-level notation glossary, theorem cross-reference
- [# Preface](RF_PREFACE.md) — Conceptual introduction to CRPT, the reification fractal, and the HOA
- [# Reading Guide](RF_READING_GUIDE.md) — Four reading paths; prerequisite map; proof depth explanation
- [# Common Pitfalls](RF_COMMON_PITFALLS.md) — 12 documented misconceptions with corrections
- [# Theorem Index](RF_THEOREM_INDEX.md) — Complete index of all definitions, theorems, lemmas, and corollaries by rank and concept
- [# Definitions Index](RF_DEFINITIONS_INDEX.md) — Alphabetical symbol reference, notation rules, dependency map, axiom profiles
- [# Release Notes](RF_RELEASE_NOTES.md) — Document inventory, known limitations, and future work
