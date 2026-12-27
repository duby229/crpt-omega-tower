# CRPT — Abstract Anchor: Omega Tower Specification Index

This is the canonical multi-file specification for the CRPT ω-indexed tower. Each rank is presented in its own file for clarity and modularity. All files in this index together constitute the sole source of truth for the CRPT abstract anchor.

## Structure

- [# R0 — Universal Projection Framework](CRPT_OMEGA_TOWER_R0.md)
  *Substrate-independent statement of all major CRPT theorems for an arbitrary projection system Π. CRPT is instantiated as one example. All R0 Instance theorems carry corrected cross-references into R1–R6.*

- [# R1 — CRPT Substrate, Axioms, Aspects, and Modes](CRPT_OMEGA_TOWER_R1.md)
  *The substrate definition (R1.1.D1), the nine PA-\* axioms (R1.2–R1.4), and the six axiom profiles (Pure-WF through NWF-Full). Includes WF-Canon (R1.7.T1) and Nat-CC (R1.4.T2).*

- [# R1 — Projection, Aspect, Depth, Canonical Form, and Fibers](CRPT_OMEGA_TOWER_R1.md)
  *The projection operator ρ_M (R1.8.D1), the two-aspect partition ↓_M / ∞_M (R1.9.D4–D2), derivation height d_M (R1.10.D2), the canonical form map CFix(ρ_M) (R1.11.D1), and NFC fibers (R1.12.D1). R1.9.T7's infinity duality remains under proof audit; Asp-Exh is R1.9.T8.*

- [# R2 — Horizon, Classification, and Persistent Canonical Invariants](CRPT_OMEGA_TOWER_R2.md)
  *Horizon predicates H_S, H_I, H_O (R2.1.D1–D4), orbit signature sig_M (R2.1.D5), H_I-WD kernel theorem (R2.1.T2), the six-class partition (R2.2.D2, R2.2.T1), the twelve-class native extension (R2.4), and CNF∞_M (R2.3.D6) with SC-1 through SC-4 (R2.3.D2–D5).*

- [# R3 — Observer, Gateway, Valuation, Duality, Self-Projection, and Perturbation](CRPT_OMEGA_TOWER_R3.md)
  *The Observable Triple 𝒪 (R3.1), Gateway / PA-Reach (R3.2), Projection Valuation (R3.3), the five Duality theorems (R3.4), Inversion Horizon / CPD / CIH (R3.5), Self-Projection (R3.6), and Coherent Perturbation (R3.7).*

- [# R4 — Instance Algebra, Model Theory, Homomorphisms, and Instance Order](CRPT_OMEGA_TOWER_R4.md)
  *Instance Algebra (R3.8/R4.1), Homomorphisms and Inst_CRPT (R4.2), the CRPT formal theory T_CRPT / Σ_CRPT (R4.2–R4.2) including Mod-Corr (R4.3.T1), Cat-Eq (R4.3.T3), Scope Boundaries (R4.2), and FOL-Fin (R4.3.T4). Instance Order (R4.3).*

- [# R5 — Persistent Orbit Invariants, NWF Horizons, Aspect-Type Determinacy, and Degeneracy](CRPT_OMEGA_TOWER_R5.md)
  *Asymptotic orbit invariants (R5.1), orbit-type three-tier framework (R5.2), full AOI proofs including SC-Imp (R5.3), NWF horizon partition A*–F* (R5.4), aspect-type determinacy (R5.5), and degeneracy (R5.6).*

- [# R6 — Categorical Collapse, Functoriality, and Instance-Theory Fibration](CRPT_OMEGA_TOWER_R6.md)
  *Abstraction as epimorphism / Galois insertion (R6.1), CRPT's own structure shown categorical by self-application (R6.2), and the CRPT functor (R6.3).*

- [# R6 — Reification Tower, Geometry, Fractality, and Category Proposals](CRPT_OMEGA_TOWER_R6.md)
  *The nonempty-word free semigroup and Reification construction (R6.4–6), tower and quotient-to-atom recurrence (R6.7), reification geometry and information-loss audit (R6.9), higher-category proposals under review (R6.10), validation scope (R6.11), and combinatorial fractal interpretation (R6.12).*

- [# Rω — Meta-CRPT: The Theory Applied to Itself](CRPT_OMEGA_TOWER_Rω.md)
  *Self-substrate definition 𝒰_CRPT (Rω.1), Self-Horizon classification (Rω.2), rank function m_CRPT (Rω.3), Tower-of-Towers (Rω.4), Self-FP fixed-point uniqueness theorem (Rω.5), Anchor-Fractal closure (Rω.6), and the Notation Index (LR.32).*

## Cross-File Reference Convention

All constructs are identified by their §-label (e.g., `R2.1.T2`) which is unique
across the entire anchor. L-level addresses (e.g., `R2.1.2a`) indicate the file and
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

- [# R6 — Tower Construction, Reification Geometry, and Fractality](CRPT_OMEGA_TOWER_R6.md)
  *The free semigroup `Q_M⁺` of nonempty words (R6.4), the Reification operator (R6.5), fixed atoms and quotient-class transfer, PA-* output profile (R6.6), quotient-to-atom recurrence and tower sequence (R6.7), NWF-extended Reify* (R6.8, under audit), reification geometry and information loss (R6.9), the established strict ω-category construction (R6.10), validation scope (R6.11), and tail self-similarity with the combinatorial CRPT-Fractal theorem (R6.12). Legacy FMA tags remain cross-reference identifiers, not the carrier's mathematical name.*

- [# Rω — Meta-CRPT: CRPT Applied to Itself](CRPT_OMEGA_TOWER_Rω.md)
  *Self-substrate 𝒰_CRPT (Rω.1), self-horizon classification (Rω.2), rank function m_CRPT (Rω.3), tower of towers (Rω.4), self-consistency fixed point (Rω.5), anchor fractality (Rω.6). **CRPT additions:** Rω.7 supplementary lemmas (`CRPT-Acyclic`, `Self-CRPT-Finite`, `CRPT-WF`, `Rω-FixedPt-Unique`).*

---

## CRPT Support Files

- [# Global Map](CRPT_OMEGA_TOWER_GLOBAL_MAP.md) — Tower dependency DAG, level summaries, cross-level notation glossary, theorem cross-reference
- [# Preface](CRPT_OMEGA_TOWER_PREFACE.md) — Conceptual introduction to CRPT, the tower, and the HOA
- [# Reading Guide](CRPT_OMEGA_TOWER_READING_GUIDE.md) — Four reading paths; prerequisite map; proof depth explanation
- [# Common Pitfalls](CRPT_OMEGA_TOWER_COMMON_PITFALLS.md) — 12 documented misconceptions with corrections
- [# Theorem Index](CRPT_OMEGA_TOWER_THEOREM_INDEX.md) — Complete index of all definitions, theorems, lemmas, and corollaries by rank and concept
- [# Definitions Index](CRPT_OMEGA_TOWER_DEFINITIONS_INDEX.md) — Alphabetical symbol reference, notation rules, dependency map, axiom profiles
- [# Release Notes](CRPT_OMEGA_TOWER_RELEASE_NOTES.md) — Document inventory, known limitations, and future work
