# CRPT ω-Tower — Global Architecture & Navigation

**Status:** CRPT ω-Tower  
**Date:** 

---

## Overview: What Is This Document?

This document provides a **unified map** of the entire ω-tower specification (R0–Rω). It shows:
- **What each rank does** (purpose, scope, dependencies)
- **How levels depend on each other** (formal dependency graph)
- **What symbols recur across ranks** (cross-level glossary)
- **Where key theorems appear** (theorem cross-reference by topic)

This is **not** a substitute for reading the tower itself—it's a **navigation aid** for finding concepts and understanding the architecture.

---

## R1.1. The Eight Ranks: One-Line Descriptions

| Rank | Purpose | Dependence |
|-------|---------|-----------|
| **R0** | Universal projection framework (π-systems, fibers, observability) | None |
| **R1** | CRPT substrate instantiation + aspect partition (convergent/persistent) | R0 |
| **R2–R3** | Horizon predicates (H_S, H_I, H_O) + observer architecture (six-class partition) | R1 |
| **R4–R5** | Instance algebra and homomorphism theory | R1–R3 |
| **R6** | Categorical collapse operator and functoriality | R4–R5 |
| **R6** | Tower construction (Reification operator) and horizontal-vertical duality | R1–R6 |
| **Rω** | Meta-application: CRPT applied to itself as an instance | R0–R6 |

---

## R1.2–R1.5. Dependency Graph (DAG Structure)

```
                    R0 (Universal Framework)
                    |
        ____________|_____________
        |                         |
        R1                       [Instance]
        |
    ____|____
    |       |
    R1      R2-R3
    |       |
    |_______|
        |
    ____|____
    |       |
    R4     [Horizons]
    |
    R5
    |
    R6
    |
    R6 (Tower)
    |
    Rω (Meta-CRPT)
```

**Legend:**
- Solid line: logical dependency (must define before use)
- Vertical: sequential (need L_n to understand L_{n+1})
- [Instance]: CRPT is an instance of R0 framework; both are presented at R1

---

## R1.8. Cross-Level Glossary of Recurring Symbols

### Universal & Instance-Independent Symbols

| Symbol | Meaning | First Defined | Levels Used |
|--------|---------|---------------|-------------|
| 𝒰 | Universe of elements | R0 | R0–Rω |
| π | Projection map (universal) | R0 | R0–R6 |
| CNF_π | Canonical form under π | R0 | R0–R6 |
| L_π(x) | Fiber of x under π | R0 | R0–R2 |
| ≃_π | Observable equivalence (universal) | R0 | R0–R6 |
| Fix(π) | Fixed-point set | R0 | R0–Rω |

### CRPT Instance-Specific Symbols

| Symbol | Meaning | First Defined | Levels Used |
|--------|---------|---------------|-------------|
| →_ρ | Reduction relation | R1 | R1–Rω |
| →_σ | Structural relation | R1 | R1–Rω |
| ρ_M | Projection operator of instance M | R1 | R1–Rω |
| CNF_M | Canonical normal form in M | R1 | R1–Rω |
| CFix(ρ_M) | Canonical fixpoint | R1 | R1–Rω |
| NFC_M(f) | Normal-form fiber | R1 | R1–Rω |
| ≃_M | Observable equivalence in M | R1 | R1–Rω |
| ↓_M | Convergent aspect | R1 | R1–Rω |
| ∞_M | Persistent aspect | R1 | R1–Rω |
| d_M(x) | Derivation height | R1 | R1–Rω |

### Horizon Predicates & Observer

| Symbol | Meaning | First Defined | Levels Used |
|--------|---------|---------------|-------------|
| H_S(x) | Structural horizon | R2 | R2–Rω |
| H_I(x) | Invariant horizon | R2 | R2–Rω |
| H_O(x) | Depth horizon (boundary) | R2 | R2–R6 |
| sig_M(x) | Signature (H_I classifier) | R2 | R2–Rω |
| O_M | observable triple | R3 | R3–Rω |
| Gate_M | Gateway (O_M component) | R3 | R3–R6 |

### Instance Algebra & Categories

| Symbol | Meaning | First Defined | Levels Used |
|--------|---------|---------------|-------------|
| Inst_CRPT | Category of CRPT instances | R4 | R4–Rω |
| Φ | Instance homomorphism | R4 | R4–Rω |
| Collapse(M) | Quotient by observable equivalence | R6 | R6–Rω |
| κ_M | Collapse map to fixpoints | R6 | R6–Rω |

### Tower & Reification

| Symbol | Meaning | First Defined | Levels Used |
|--------|---------|---------------|-------------|
| Reify(M) | Reification to the free semigroup `Q_M⁺` | R6 | R6–Rω |
| Q_M⁺ | Free semigroup of nonempty words on Q_M | R6.4.D1 | R6–Rω |
| A⁺ | Deprecated legacy alias for A⁺; retained in old theorem tags | R6.4.D1 | R6–Rω |
| Q_M | Abstraction quotient (queries) | R6 | R6–Rω |
| M_n | Tower level n = Reify^n(M_0) | R6 | R6–Rω |
| ρ_Lift | Projection operator on Reify(M) | R6 | R6–Rω |

### Meta-Level (Rω)

| Symbol | Meaning | First Defined | Levels Used |
|--------|---------|---------------|-------------|
| 𝒰_CRPT | Self-substrate (all constructs) | Rω | Rω |
| →_ρ_CRPT | Logical dependency in CRPT | Rω | Rω |
| ρ_CRPT | Immediate dependency operator | Rω | Rω |
| Self_CRPT | CRPT as its own instance | Rω | Rω |

---

## R1.9. Theorem Index by Topic

### Projection & Observability (R0)

- **R0.1.T1 [Fiber-Compl]:** Fiber completeness—fiber is complete cert of observability boundary
- **R0.1.T2 [Reify-Mono]:** Reification monotonicity—finer projections yield smaller reifies
- **R0.1.T3 [Univ-Ind]:** H_S, H_I, H_O as universal indicators (R0 framework applies everywhere)

### CRPT Substrate & Aspects (R1)

- **R1.1.T1 [Sub-Axiom]:** Substrate axioms (PA-WN, PA-Conf, PA-FixNF)
- **R1.9.T1 [Aspect-Part]:** ↓_M ∪ ∞_M = 𝒰_M (partition into aspects)
- **R1.9.T2 [Aspect-Prop]:** Aspect properties (disjointness, exhaustiveness)
- **R1.10.T2 [Depth-Dec]:** Derivation height decreases under ρ_M iteration

### Horizons & Observability (R2)

- **R2.1.T1 [H_S-Ramif]:** H_S defines ramification locus of ρ_M
- **R2.1.T2 [H_I-Kernel-Local]:** H_I is kernel-local (respects observable equivalence)
- **R2.1.T3 [H_O-Boundary]:** H_O marks boundary layer (depth = 1)

### Six-Class Partition (R3)

- **R3.1.T1 [Six-Class]:** Six-class partition {A,B,C,D,E,F} (Boolean lattice structure)
- **R3.2.T1 [No-F]:** Class F is empty in deterministic instances
- **R3.3.T1 [Observer-Preserv]:** observable triple preserves partition under homomorphisms

### Instance Algebra (R4)

- **R4.2.T1 [Inst-Cat]:** Inst_CRPT forms a category (objects=instances, morphisms=homomorphisms)
- **R4.2.T5 [Iso-Hor]:** Aspect-restricted isomorphisms preserve horizons
- **R4.4.T1 [Hom-Compose]:** Homomorphism composition is associative

### Collapse & Functoriality (R6)

- **R6.1.T4 [Collapse-Instance]:** Collapse(M) remains a CRPT instance
- **R6.2.T3 [Reify-Endo]:** Reify is an endofunctor on `Inst_CRPT^WF`
- **R6.2.T4 [Reify⊣Coll]:** Reify–Collapse adjunction retained as a required categorical construction; its relationship to the typed core adjunction in R6.4.T2 is under integration audit
- **R6.3.T1 [F-Func]:** the iterated Reify assignment is a functor into the product category of ω-indexed instance families

### Tower & Reification (R6)

- **R6.4.T1 [FMA-UP]:** free-semigroup universal property on `Set ↔ Sgp`
- **R6.4.T2 [Reify-Collapse-Core]:** `FreeTrunc ⊣ Fix` on nonempty sets and well-founded truncation semigroups; its unit and counit use atoms and word evaluation
- **R6.4.T3 [Strip-Dual]:** left and right free-truncation adjunctions are conjugate under word reversal (anti-isomorphic semigroup orientations)
- **R6.5.D2 [Reify-Def]:** semantic quotient classes become atoms in nonempty-word syntax
- **R6.6.T4 [Reify-Compat]:** fixed CRPT output profile and instance validity
- **R6.7.T2 [NFC-TInv]:** semantic quotient invariant under iteration
- **R6.7.T3 [Sem-Syn]:** injective semantic-quotient-to-next-level-atom map
- **R6.7.T4 [Twr-Growth]:** proper generator inclusion and eventual output-type stabilization
- **R6.10.T1 [Twr-ωCat-T]:** established strict ω-category construction for the reification tower, with the stated realizable horizontal fragment

### Meta-Application (Rω)

- **Rω.1.T1 [Self-Model]:** Self_CRPT is a CRPT instance
- **Rω.1.D2 / T2 [Self-Inf / Self-Mixed]:** the self-model is **Mixed** (the WF–NWF dual) — pure-WF on the dependency reading ρ_CRPT, non-well-founded (∞_CRPT^σ ≠ ∅) on the structural reading →_σ_CRPT
- **Rω.7.L1 [CRPT-Acyclic]:** →_ρ_CRPT is acyclic (no circular dependencies)
- **Rω.7.T1 [CRPT-WF]:** the dependency reading is pure well-founded (∞_CRPT^ρ = ∅)
- **Rω.4.T1 [Tower-of-Towers]:** the meta-tower (Reification ascent) structure
- **Rω.5.T1 [Self-FP]:** Rω is the self-consistency fixed point of self-application
- **Rω.7.T2 [Rω-FixedPt-Unique]:** R1.1.D1 is the unique projective fixed point

---

## R1.10. Definitions Index by Topic

### Universal Framework (R0)

| Definition | Notation | First Use |
|-----------|----------|-----------|
| Projection system | Π | R0.1.D1 |
| Fiber | L_π(x) | R0.1.D2 |
| Observable equivalence | ≃_π | R0.1.D2 |
| Observability | Obs_π(I,x) | R0.1.D3 |
| Convergent aspect | Conv(π) | R0.2.D1 |
| Persistent aspect | Pers(π) | R0.2.D2 |

### CRPT Instantiation (R1)

| Definition | Notation | First Use |
|-----------|----------|-----------|
| CRPT instance | M | R1.1.D1 |
| Reduction relation | →_ρ | R1.1.D1 |
| Structural relation | →_σ | R1.1.D1 |
| Projection operator | ρ_M | R1.8.D1 |
| Aspect partition | ↓_M, ∞_M | R1.9.D1, R1.9.D2 |
| Derivation height | d_M(x) | R1.10.D1 |
| Canonical normal form | CNF_M(x) | R1.8.D1 |
| Canonical fixpoint | CFix(ρ_M)(x) | R1.8.D1 |
| Normal-form fiber | NFC_M(f) | R1.9.D2 |

### Horizons & Observer (R2–R3)

| Definition | Notation | First Use |
|-----------|----------|-----------|
| Structural horizon | H_S(x) | R2.1.D1 |
| Invariant horizon | H_I(x) | R2.1.D2 |
| Depth horizon | H_O(x) | R2.1.D3 |
| Signature | sig_M(x) | R2.1.D5 |
| observable triple | O_M | R3.1.D1 |
| Gateway | Gate_M | R3.2.D1 |

### Collapse & Functoriality (R4–R6)

| Definition | Notation | First Use |
|-----------|----------|-----------|
| Instance category | Inst_CRPT | R4.1.D1 |
| Instance homomorphism | Φ: M₁→M₂ | R4.2.D1 |
| Instance isomorphism | M₁ ≅ M₂ | R4.4.D1 |
| Collapse operator | Collapse(M) | R6.1.D4 |
| Collapse quotient map | κ_M | R6.1.D4 |

### Tower & Reification (R6)

| Definition | Notation | First Use |
|-----------|----------|-----------|
| Free semigroup of nonempty words | A⁺ | R6.4.D1 |
| Abstraction quotient | Q_M | R6.4.D2 |
| Reification operator | Reify(M) | R6.5.D1 |
| Tower sequence | M_n, T(M_0) | R6.4.D3 |
| Tower level | M_n = Reify^n(M_0) | R6.4.D3 |

### Meta-Application (Rω)

| Definition | Notation | First Use |
|-----------|----------|-----------|
| Self-substrate | 𝒰_CRPT | Rω.1.D1 |
| Logical dependency | →_ρ_CRPT | Rω.1.D1 |
| Dependency operator | ρ_CRPT | Rω.1.D2 |
| CRPT as instance | Self_CRPT | Rω.1.D3 |

---

## R1.11. How to Navigate This Tower

**Starting Points:**

- **I want to understand what CRPT is:** Read PREFACE (conceptual), then R0–R1 (formal foundation)
- **I need to find a specific theorem:** See Theorem Index (R1.9 above) by topic
- **I need to find a definition:** See Definitions Index (R1.10 above)
- **I am lost on dependencies:** See Dependency Graph (R1.2–R1.5 above)
- **I need to know what symbols mean:** See Glossary (R1.8 above)

**Reading Paths:**

- **Path A (Pure Mathematician):** R0 → R1 → R2–R3 → R4–R6 → R6 → Rω (complete formal tower)
- **Path B (Type Theorist):** R0, R4, R6, Rω (category-theoretic view)
- **Path C (Computer Scientist):** R0, R1–R3, R5–R6 (fixpoint/orbit/algorithm view)
- **Path D (Logician):** R0–R1, Rω (foundation + self-application)

---

## R1.12. Citation Guide for Academic Use

**For the ω-tower specification, cite:**

```bibtex
@techreport{CRPT2026,
  title={CRPT $\omega$-Tower Specification (CRPT ω-Tower)},
  author={[Author]},
  type={Formal Theory Documentation},
  institution={CRPT Project},
  year={2026},
  month={May},
  note={Levels R0--L$\omega$ with formal proofs}
}
```

**For specific ranks, cite the rank and theorem:**

```
Example: "By Theorem R3.2.T1 [No-F] (CRPT2026), Class F is empty..."
```

**For imported results, cite the original:**

```
Example: "By Park [1981] Theorem 2.3 (bisimulation determinism), 
as applied in Theorem R1.8.T2..."
```

---

**End of Global Map**
