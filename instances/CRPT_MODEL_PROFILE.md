# The CRPT Model Profile — What Fully Specifies an Instance

This is the **model-profiling system**: the complete, spec-sourced schema of *everything that
characterizes a CRPT instance/model*. It is the result of a deep-dive audit of the specification at
all levels (R0–Rω). Every instance document (`CRPT_INST_*`) must address **every** dimension below —
that is what makes an instance a faithful, full description of its subject in CRPT language, and what
keeps it honest about how much of a rich subject (λ-calculus, ZFC, …) it actually captures.

The dimensions are organized along the recursive-projection chain — *projection → fibers → horizons →
classifications → abstractions → objects → higher substrate* — with the orthogonal profiling axes
(axiom profile, aspect × mode, scope conditions, profile type) attached where they act. Each
dimension cites the universal construct it instantiates. **A dimension is never omitted**: if it is
trivial/empty/vacuous for an instance, that is *recorded and proved*, not skipped.

---

## 0. Substrate — the ground (R1.1)

| field | what it is | spec |
|:---|:---|:---|
| `𝒰_M` | the universe of elements | [`Sub` R1.1.D1](../CRPT_OMEGA_TOWER_R1.md) |
| `→_ρ` | the reduction relation (projection axis) | R1.1.D1 |
| `→_σ` | the structural relation (observation axis), `→_ρ ⊆ →_σ` | R1.1.D1 |
| `𝒯` | the topology (limit structure; TopSep where PA-WN_top) | R1.1.D1, R1.7 |
| `NF(→_ρ)` | normal forms (→_ρ-terminal elements) | `NF` R1.1.D2 |
| `≈` | bisimilarity (largest bisimulation; the labelled-LTS reading) | `Bisim~` R1.1.D7 |
| `obs` / `Observable` | observation labelling (the emitted content) | `Obs-Lab` R1.1.D8 |
| `LA_M` | instance-local axioms: the defining rule(s) **and** the identity condition `IC_M` | `LA_M` R1.5.D2, `IC_M` R1.5.R4 |

*The substrate is the minimum. State exactly these; everything below is derived from them by the
chain.* The **identity condition** `IC_M` is a first-class field (extensionality for ZFC, univalence
for HoTT, α-equivalence for λ, bisimulation for AFA).

---

## 1. Projection — the operator and its axiom profile (R1.8, R1.2–R1.5)

| field | what it is | spec |
|:---|:---|:---|
| `ρ_M` | the recursive-projection operator (the substrate's own canonicalizing step) | `ρ_M` R1.8.D1 |
| C1–C3 | step-or-fix / bisimulation-equivariance / idempotence-on-Fix — verified | R1.8.D1 |
| `Fix(ρ_M)` | the fixpoint set; relation to `NF` (= iff PA-FixNF) | `Fix` R1.8.D3 |
| `CFix(ρ_M)` | the recursive projection (iterate to canonical form) | `Rec-Proj` R1.8.D4 |

### 1a. Axiom profile `Profile(M) = (PA-Profile_M, LA_M)` (R1.5.D3)
For **each of the nine PA-\*** record the **scope** — Global / Scoped(S) / **absent** — via
[`Ax-Scope` R1.5.D1](../CRPT_OMEGA_TOWER_R1.md), each with its proof or witness:

| axiom | governs | spec |
|:---|:---|:---|
| **PA-WN** | weak normalisation on ↓_M | R1.2.Ax1 |
| **PA-Conf** | confluence (or `SC-Orb` scoped confluence, R1.5.D5) | R1.2.Ax2 |
| **PA-FixNF** | `Fix = NF` (the self-loop fork) | R1.2.Ax3 |
| **PA-NWF** | `∞_M ≠ ∅` (divergence exists) | R1.2.Ax4 |
| **PA-CoInd** | coinductive characterization of ∞_M | R1.2.Ax5 |
| **PA-Prod** | productivity / observable steps | R1.2.Ax6 |
| **PA-Bisim** | `≈ ⊆ ≃_M` (bisimilar ⟹ orbit-equivalent) | R1.3.Ax1 |
| **PA-Reach** | orbit-signature stabilization on ∞_M | R1.3.Ax2 |
| **PA-WN_top** | topological convergence of persistent orbits | R1.7.Ax1 |

### 1b. Profile **type** and lattice position
| field | values | spec |
|:---|:---|:---|
| profile type | **Pure-WF** / **Native-Stratified (Mixed)** / **Pure-NWF** / **NWF-Prod** | Profiles table, [DEFINITIONS_INDEX Part IV](../CRPT_OMEGA_TOWER_DEFINITIONS_INDEX.md) |
| lattice position | place under refinement `⊑` (R4.4.D1), expressiveness `⪯` (R4.4.D2), profile lattice `Ax-Lat` (R4.4.T3) | R4.4 |
| instance-hood | non-trivial + profile-consistent + witnessed | `CRPT-Inst` R1.5.D4 |

---

## 2. Aspect × Mode — the two orthogonal axes (R1.9, R1.4)

These are **two distinct two-valued axes** (R1.4.D1 — never conflate them):

| axis | values | what it classifies | spec |
|:---|:---|:---|:---|
| **aspect** | `↓_M` convergent (WF) / `∞_M` persistent (NWF) | *elements*, by orbit-fate | `Asp-Strat` R1.9.D3 |
| **mode** | **recurrence** (finitary) / **convergence** (topological) | the *mechanism* of canonical reach | `Mode` R1.4.D1 |

Record, with proof: which aspects are inhabited (`↓_M`? `∞_M`? = profile type); **on each aspect,
which mode(s) realize the canonical reach** (recurrence always on ↓; on ∞: recurrence / convergence
where PA-WN_top / their composite, `Mode-Comp` R1.4.T1). Aspect coexistence + mode coverage.

---

## 3. Fibers — what projection creates (R0.1, R1.12)

| field | what it is | spec |
|:---|:---|:---|
| `≃_M` | observable equivalence (the Church–Rosser / NFC quotient); a PER reflexive on Conv | `≃_M` R1.12.D2, `Fiber` R0.1.D2 |
| `L_M(x)` / NFC | the canonical fibers and their structure (trivial? countable? rich?) | `NFC-NM` R1.12.D1 |
| `CNF=CR` | fiber = Church–Rosser class | `CNF=CR` R1.12.T2 |

---

## 4. Horizons — what fibers create (R2.1)

| field | what it is | spec |
|:---|:---|:---|
| `H_S` | structural horizon (ramification: ρ-siblings exist) | `H_S` R2.1.D1 |
| `H_I` | invariant horizon (kernel `d_M`-uniformity) | `H_I` R2.1.D2, decided by `H_I-Dec` R2.1.C1 |
| `H_O` | depth horizon (`d_M = 1`) | `H_O` R2.1.D4 |
| `sig_M` | orbit signature (aspect-stratified) | `sig_M-NM` R2.1.D5 |
| co-horizons | `H_S*`, `H_I*`, `H_O*` for ∞_M | R5 |

---

## 5. Classifications — what horizons create (R2.2, R5)

| field | what it is | spec |
|:---|:---|:---|
| WF six-class | which of **A,B,C,D,E,F** are occupied (F = ∅ always) | `6-Part` R2.2.T1, `F=∅` R2.2.T2 |
| NWF six-class | which of **A\*,B\*,C\*,D\*,E\*,F\*** occupied | R5 |
| twelve-class | the WF ⊔ NWF total occupancy | R2.2 + R5 |
| occupancy proof | each occupied class witnessed; each empty class proved empty | — |

---

## 6. Abstractions — what classifications create (R1.10, R1.11, R2.3)

| field | what it is | spec |
|:---|:---|:---|
| `d_M` | derivation height (the native rank on ↓_M); strict decrease | `d_M` R1.10.D2 |
| `n_M` | reachability depth (the dual rank on ∞_M) | `n-Reach` R2.3.D10 |
| `CNF_M` / `CFix` | convergent canonical form (β-NF analogue): total? unique? rich? | `CFix-NM` R1.11.D1, `CNF-Uniq` R1.11.T2 |
| `CNF∞_M` | persistent canonical form (ω-limit / tail class) — where SC holds | `CNF∞-Def` R2.3.D6 |
| `CPer` | total NWF canonical form (recurrence mode) | `CPer-Ex/Uniq/Stab` R2.3.T6–8 |
| `WF-NWF-Dual` | the duality of the two canonical forms | `WF-NWF-Dual` R2.3.T9 |

### 6a. Scope conditions on ∞_M (R2.3.D2–D5) — which hold, for which elements
`SC-1` (ω-limit class-constant) · `SC-2` (signature eventually periodic) · `SC-3` (valuation
eventually periodic, effective) · `SC-4` (finite symbolic orbit). These gate CNF∞, the spectrum, and
effective analysis.

### 6b. Orbit-type partition of ∞_M (unconditional, R5.2)
`Type AP` (asymptotically periodic) / `Type EP` (eventually periodic) / `Type P` (properly
persistent) — `OTC` R5.2.D1. Which types are realized.

---

## 7. Observer & analysis layer (R3.1, R3.5, R5.1)

| field | what it is | spec |
|:---|:---|:---|
| observer triple | `Behav-F`, `PV-Obs` (point value), `HC-Obs` (horizon class), `AD-Obs` (aspect mode) | R3.1.D1–D4 |
| discernibility | what the observer can/can't distinguish (`Disc-Obs`) | R3.1.R3 |
| `CPD` | co-projection depth (period on ∞_M) | `CPD` R3.5.D2 |
| AOI hierarchy | **OT** (orbit trace) ⊂ **OS** (orbit spectrum) ⊂ **OC** (orbit complexity); three tiers | `OT/OS/OC` R5.1.D1–3, `AOI-Mast` R5.1.T4 |
| tier status | Tier 1 (PA-NWF+PA-Bisim, always) / Tier 2 (SC-4) / Tier 3 (PA-WN_top) | R5.1, R1.4 |

---

## 8. Objects — abstractions become entities (R2.3, R6.5)

| field | what it is | spec |
|:---|:---|:---|
| `Q_M` | the convergent objects (= 𝒰/≃, the term-model values) | `Ab-Quot-28` R6.5.D1 |
| `Q∞_M` | the persistent objects (Böhm-tree-analogue classes) | `Q∞` R2.3.D8 |
| `Sem(M)` | the unified semantic domain `Q_M ⊔ Q∞_M` | `Sem` R2.3.D9 |

---

## 9. Higher substrate — objects become the next level (R6); the chain recurses

| field | what it is | spec |
|:---|:---|:---|
| `Reify(M)` | reified substrate over the free semigroup `Q_M⁺` of nonempty words — fixed output profile | `Reify-Def` R6.5.D2, `Free-Sgp` R6.4.D1 |
| `Collapse(M)` | the maximal abstraction (discrete object instance) | `Collapse` R6.1 |
| adjunction | `FreeTrunc ⊣ Fix` is the typed semantic-to-syntax core; full CRPT integration is recorded at R6.2.T4 | `Reify-Collapse-Core` R6.4.T2, `Reify⊣Coll` R6.2.T4 |
| tower of towers | the ω-indexed iterate with the established ω-category structure | `Tower` R6.7.D1, `Twr-ωCat-T` R6.10.T1; R1.9.T7 remains under proof audit |
| fractality | tail self-similar to whole | `Twr-Fractal` R6.12.T2 |

---

## 10. Closure — model, self-application, sameness (R4.3, Rω)

| field | what it is | spec |
|:---|:---|:---|
| `Mod-Corr` | the instance **is a model** of `T_CRPT` (the only place "model" is used) | `Mod-Corr` R4.3.T1 |
| instance algebra | place in `Inst_CRPT`; homomorphisms; ∩/×/∕∼/∪ relations | R4.1, R4.2 |
| self-application | the instance's own Rω self-model (where the subject supports it) | `Self-Model` Rω.1.T1 |
| **Sameness** | relation to the universal framework: bisimilar / isomorphic / **faithful embedding** | `Fiber-Unif` Rω.8.T3, schema Rω.8.D4 |

---

## How to use this schema (per instance)

1. Walk the chain — §0 substrate → §1 projection+profile → §2 aspect×mode → §3 fibers → §4 horizons
   → §5 classifications → §6 abstractions(+SC, orbit types) → §7 observer/AOI → §8 objects → §9 higher
   substrate → §10 closure.
2. For **every** field: give the instance's concrete realization (the *subject's own* mathematics),
   *proved*, then named in CRPT language. Trivial/empty fields are recorded and proved trivial — never
   dropped.
3. The instance is as deep as its subject: a subject with rich fibers (λ: countably-many β-NF classes,
   Böhm/Lévy-Longo/Berarducci trees, the λ-theories, solvability, separability) fills §3–§7 with that
   real depth. **A thin instance signals omitted dimensions, not a simple subject.**

*This schema is the audit's output; it is the checklist against which `CRPT_INST_*` documents are
written and reviewed.*
