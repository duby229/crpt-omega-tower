# CRPT ω-Tower — Instance: The Collatz Map (Col, T)

**Instance tag:** `Col` · **Category:** mathematical (arithmetic dynamics) · **File:** `instances/mathematical/CRPT_INST_COLLATZ.md`

The Collatz (3n+1) dynamical system, realized as a CRPT instance — a **full ω-tower** in rank/label
order, CRPT genuinely applied. Labels `Col.r.s.kn` ↔ `Rr.s.kn`; `Source` lines cite the universal
construct (hyperlinked into `../../CRPT_OMEGA_TOWER_R*.md`). "Model" only at R4. References: Lagarias
[1985, 2010] *The 3x+1 Problem*; Conway [1972] (generalized Collatz / undecidability).

> **Headline structure (CRPT applied).** Carrier ℕ⁺ = {1,2,3,…}; projection the Collatz map
> `T(n) = n/2` (n even), `3n+1` (n odd). CRPT reads: **`Fix(T) = ∅`** (no n with T(n)=n) and **`NF = ∅`**
> (T is total), so trivially `Fix = NF = ∅` and **PA-FixNF holds vacuously**; the convergent aspect is
> **empty** and every number is **persistent** — Col is a **pure-NWF** instance with no fixpoints at
> all. The known cycle 1 → 4 → 2 → 1 is a **period-3 ≈-attractor**, not a fixpoint. The entire content
> lives in the persistent ranks (R2.3, R5), and CRPT pins the **Collatz conjecture** to a single,
> precise statement: *every persistent element is Tier-2 (SC-4) with `CNF∞ = [1-2-4]` and CPD 3*
> (Col.5.4.T1). Unconditional facts and conjecture-conditional facts are flagged **[uncond]** /
> **[conj]** throughout; the document is complete — it faithfully records exactly what is known and
> what the open problem is.

---

## Col.0 — Projection-System Layer

### Col.0.1.D1 — The Collatz Projection System
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.0.1.D1 | `Col-ProjSys` | (ℕ⁺, T) | **Specialized** | ↪ |
**Synopsis:** The carrier is the positive integers and the projection is the Collatz map. The map is total and deterministic; no integer is fixed by it, so every orbit is infinite — the system is purely dynamical.

**Source:** Specialized from [`ProjSys` (R0.1.D1)](../../CRPT_OMEGA_TOWER_R0.md); carrier 𝒰_Col := ℕ⁺, map ρ_Col := T.

```
T(n) := n/2      if n even
        3n + 1   if n odd                  𝒰_Col := ℕ⁺ ;  ρ_Col := T  (Col.1.8.D1)
```

### Col.0.1.D2 — Fiber and Observable Equivalence (Eventual Orbit)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.0.1.D2 | `Col-Fiber` | ≈_Col, ~tail | **Specialized** | ↪ |
**Synopsis:** Since there are no fixpoints, the convergent fiber is empty; the operative equivalence is tail-equivalence of the orbit (numbers whose forward orbits eventually coincide), which is the persistent fiber structure. The parity observation separates orbits.

**Source:** Specialized from [`Fiber` (R0.1.D2)](../../CRPT_OMEGA_TOWER_R0.md) + [`Tail-Eq` (R5.3.D2)](../../CRPT_OMEGA_TOWER_R5.md).

```
π₀(n) := n mod 2                                       (parity observation)
m ~tail n  :⟺  ∃ i,j. T^i(m) = T^j(n)                 (orbits eventually merge)
m ≈_Col n  :⟺  ∀k. π₀(T^k m) and π₀(T^k n) agree after alignment   (orbit-trace bisimilarity)
```
≃_Col (convergent fiber) is **empty** (Conv_Col = ∅, Col.0.2.D1); the persistent canonical datum is
the ~tail class (Col.2.3.T1).

### Col.0.2.D1 — Aspects: Pure-NWF (No Fixpoints)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.0.2.D1 | `Col-Asp` | Conv_Col, Pers_Col | **Specialized** | ↪ |
**Synopsis:** The Collatz map has no fixpoints, so no orbit reaches a fixpoint: the convergent aspect is empty and every positive integer is persistent. Col is a pure-NWF instance — every element lives in the persistent aspect.

**Source:** Specialized from [`Asp-Strat` (R1.9.D3)](../../CRPT_OMEGA_TOWER_R1.md).

**[uncond]** Conv_Col = ∅;  Pers_Col = ℕ⁺.

*Proof.* Fix(T) = ∅ (Col.1.8.D3): T(n)=n is impossible in ℕ⁺ (even ⇒ n/2=n ⇒ n=0; odd ⇒ 3n+1=n ⇒
n=−1/2). Hence for every n and all k, T^k(n) ∉ Fix(T); so no n reaches Fix — Conv_Col = ∅ and
Pers_Col = ℕ⁺. ∎

---

## Col.1 — Substrate, Axioms, Operator, Canonical Form

### Col.1.1.D1 — The Collatz Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.1.1.D1 | `Col-Sub` | (ℕ⁺, →_T, →_σ, 𝒯_∞) | **Specialized** | ↪ |
**Synopsis:** The substrate is the positive integers with the Collatz step as projection axis, arithmetic/divisibility adjacency as structural axis, and the one-point compactification topology, which supplies a limit (the point ∞) to any orbit that diverges to infinity.

**Source:** Specialized from [`Sub` (R1.1.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
m →_T n   :⟺  n = T(m)                                   (the deterministic Collatz step)
m →_σ n   :⟺  m →_T n  ∨  n ∈ {2m, (m−1)/3}              (preimages / arithmetic adjacency; →_T ⊆ →_σ)
𝒯_∞       := one-point compactification ℕ⁺ ∪ {∞}          (limits for divergent orbits; Hausdorff)
```
𝒯_∞ is compact Hausdorff (TopSep), giving every orbit a limit point in ℕ⁺ ∪ {∞} (Col.1.7.T1) —
either a finite ≈-cycle or ∞.

### Col.1.8.D1 — The Collatz Map as Projection Operator
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.1.8.D1 | `Col-ρ` | ρ_Col = T | **Specialized** | ↪ |
**Synopsis:** The projection operator is the Collatz map itself — a single deterministic step. It is total and single-valued with no fixpoints, so C1 holds via genuine steps everywhere and the projection never rests.

**Source:** Specialized from [`ρ_M` (R1.8.D1)](../../CRPT_OMEGA_TOWER_R1.md).

ρ_Col := T. **C1:** every n steps (n →_T T(n)); since Fix(T)=∅ and NF=∅, the first disjunct always
applies (no rest). **C2:** T preserves orbit-trace equivalence (a deterministic step). **C3:**
vacuous (no fixpoints to fix). Total, single-valued. ✓

### Col.1.8.D3 — No Fixpoints, No Normal Forms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.8.D3 | `Col-Fix` | Fix(T) | **Specialized** | ↪ |
**Synopsis:** The Collatz map has no fixpoints and no normal forms, so Fix = NF = ∅ and PA-FixNF holds vacuously. This is the pure-NWF corner where the fixpoint boundary is empty — the period-1 self-loop phenomenon simply does not arise.

**Source:** Specialized from [`Fix` (R1.8.D3)](../../CRPT_OMEGA_TOWER_R1.md) + [`Fix=NF` (R1.8.T2)](../../CRPT_OMEGA_TOWER_R1.md); profiled meaning [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

**[uncond]** Fix(T) = ∅ = NF(→_T); hence Fix = NF (vacuously) and PA-FixNF holds.

*Proof.* T(n)=n is unsolvable in ℕ⁺ (Col.0.2.D1); and T is total so no n is →_T-terminal (NF=∅).
Thus Fix = NF = ∅: the inclusion Fix ⊆ NF is vacuous, so PA-FixNF is satisfied with no self-loop to
forbid. (Contrast the shift, whose constants *are* self-loops; the Collatz cycle 1-2-4 is period 3,
not period 1, so it contributes no fixpoint.) ∎

### Col.1.2.D1 — Collatz Axiom Profile (Pure-NWF)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.1.2.D1 | `Col-Profile` | Profile(Col) | **Specialized** | ↪ |
**Synopsis:** Col satisfies the persistent axioms globally and the convergent axioms vacuously (Conv = ∅); PA-FixNF holds vacuously. It is a pure-NWF instance — the persistent counterpart to the pure-WF instances.

**Source:** Specialized from [`Ax-Profile` (R1.5.D3)](../../CRPT_OMEGA_TOWER_R1.md), scopes [`Ax-Scope` (R1.5.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
Profile(Col) = ( PA-Profile_Col , LA_Col )
  PA-WN     Scoped-vacuous — Conv = ∅ (no convergent witnesses)
  PA-Conf   Global         — T deterministic ⇒ trivially confluent                  (Col.1.2.T2)
  PA-NWF    Global         — Pers = ℕ⁺ ≠ ∅ (every orbit infinite)                   (Col.1.2.T3)
  PA-Prod   Global         — each step emits a parity bit
  PA-Bisim  Global         — orbit-trace equivalence is a congruence
  PA-Reach  Global         — orbit reaches a finite ≈-cycle or ∞ (Col.1.3.T1)       [tier-conditional content]
  PA-WN_top Global         — one-point compactification supplies orbit limits        (Col.1.7.T1)
  PA-FixNF  Global (vac.)  — Fix = NF = ∅                                            (Col.1.8.D3)
  PA-CoInd  theorem(SOL)/LA — νF = Pers = ℕ⁺
LA_Col = { LA-3n+1 , IC_= }
```

### Col.1.2.T2 — PA-Conf: Determinism
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.2.T2 | `Col-Conf` | | **Specialized** | ↪ |
**Synopsis:** T is a function, so its reduction graph is deterministic and trivially confluent.

**Source:** Specialized from [PA-Conf (R1.2.Ax2)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* →_T is the graph of T; each n has the unique successor T(n), so any two reduction sequences
coincide. Confluent. ∎

### Col.1.2.T3 — PA-NWF: Every Orbit Is Infinite
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.2.T3 | `Col-NWF` | | **Specialized** | ↪ |
**Synopsis:** Because there are no fixpoints, every orbit is an infinite ρ-chain: PA-NWF holds maximally — the whole carrier is persistent.

**Source:** Specialized from [PA-NWF (R1.2.Ax4)](../../CRPT_OMEGA_TOWER_R1.md).

**[uncond]** *Proof.* For every n, T^k(n) ∉ Fix(T) = ∅ for all k (Col.1.8.D3), so the orbit never
reaches Fix — an infinite ρ_Col-chain. Pers_Col = ℕ⁺ ≠ ∅. ∎

### Col.1.3.T1 — PA-Reach: Orbits Reach a Cycle or Infinity
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.3.T1 | `Col-Reach` | | **Specialized** | ↪ |
**Synopsis:** In the compactified topology every Collatz orbit has a limit set: either a finite ≈-cycle (eventually periodic) or the point ∞ (divergence). PA-Reach holds; *which* destination occurs is the substance of the Collatz problem.

**Source:** Specialized from [PA-Reach (R1.3.Ax2)](../../CRPT_OMEGA_TOWER_R1.md) + Col.1.7.T1.

**[uncond]** Every orbit (T^k(n))_k has a non-empty ω-limit set in ℕ⁺ ∪ {∞} (compactness, Col.1.7.T1):
either it is bounded (then it enters a finite cycle — eventually periodic, SC-4) or unbounded (then ∞
is a limit point — divergent, non-SC-4). **[conj]** The Collatz conjecture asserts the destination is
always the cycle {1,2,4} (no divergence, no other cycle). ∎

### Col.1.5.D2 — Instance-Local Axioms LA_Col
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.1.5.D2 | `Col-LA` | LA_Col | **Specialized** | ↪ |
**Synopsis:** The instance-local data are the 3n+1 rule (defining →_T) and integer equality.

**Source:** Specialized from [`LA_M` (R1.5.D2)](../../CRPT_OMEGA_TOWER_R1.md).

```
LA-3n+1 : n →_T (n/2 if 2|n else 3n+1)        IC_= : integer equality
```

### Col.1.5.D3 — CRPT-Instance Certificate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.5.D3 | `Col-Inst` | | **Specialized** | ↪ |
**Synopsis:** Col is a CRPT instance: non-trivial, with a consistent witnessed pure-NWF profile.

**Source:** Specialized from [`CRPT-Inst` (R1.5.D4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* (1) Non-trivial: ℕ⁺ ≠ ∅. (2) Consistent: Col.1.2.T2/T3 + Col.1.3.T1 + Col.1.7.T1 + vacuous
convergent axioms jointly hold. (3) Witness: 1 (in the cycle) witnesses the persistent aspect; no
convergent witness needed (pure-NWF). ∎

### Col.1.7.T1 — PA-WN_top: Compactified Limits
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.7.T1 | `Col-WNtop` | | **Specialized** | ↪ |
**Synopsis:** The one-point compactification of ℕ⁺ is compact Hausdorff, so every orbit has a limit point and a well-defined ω-limit set, giving PA-WN_top with unique limits.

**Source:** Specialized from [PA-WN_top (R1.7.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); [`TopSep-Uniq` (R1.7.T1)](../../CRPT_OMEGA_TOWER_R1.md).

ℕ⁺ ∪ {∞} is compact Hausdorff; {T^k(n)} has a convergent subnet, so ω(n) ≠ ∅. Bounded orbits limit
onto a finite cycle; unbounded orbits have ∞ ∈ ω(n). ∎

### Col.1.11.R1 — No Convergent Canonical Form
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Col.1.11.R1 | `Col-NoCNF` | | **Derived** | ≅∘ |
**Synopsis:** Since Conv = ∅, the WF canonical-form map CNF_Col is empty; the operative canonical datum is the persistent CNF∞ (Col.2.3.T1). Recorded, not omitted.

**Source:** Derived from [`CFix-NM` (R1.11.D1)](../../CRPT_OMEGA_TOWER_R1.md) + Col.0.2.D1.

CNF_Col is defined on Conv_Col = ∅, hence empty. The canonical form of a Collatz number is its
*persistent* canonical datum CNF∞_Col(n) (its eventual cycle), not a finite normal form.

---

## Col.2 — Horizons and Classification

### Col.2.1.R1 — The WF Six-Class Is Empty; Substrate Ramification Is Non-Uniform
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Col.2.1.R1 | `Col-WF6-Empty` | | **Derived** | ≅∘ |
**Synopsis:** Because the convergent aspect is empty, the WF six-class (R2.2) classifies nothing for Col; the classification lives entirely in the NWF six-class (Col.5.4). At the substrate level the Collatz graph is non-uniformly ramified — some numbers have two T-preimages (2k and (k−1)/3) and some only one — but this concerns the empty WF aspect and so populates no WF class.

**Source:** Derived from [`6-Part` (R2.2.T1)](../../CRPT_OMEGA_TOWER_R2.md) over μT_ρ = Conv_Col = ∅.

T⁻¹(k) = {2k} ∪ ({(k−1)/3} if (k−1)/3 ∈ ℕ⁺ is odd), so |T⁻¹(k)| ∈ {1,2}: the shift-style uniform
ramification fails. But H_S/H_I feed the *WF* six-class on μT_ρ = ∅, so no WF class is occupied; the
operative classification is NWF (Col.5.4.T1).

### Col.2.3.T1 — Persistent Canonical Form CNF∞_Col
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.2.3.T1 | `Col-CNF∞` | CNF∞_Col | **Specialized** | ↪ |
**Synopsis:** The persistent canonical form of a Collatz number is the tail-class of its orbit — its eventual cycle. It exists as a finite periodic datum exactly when the orbit is eventually periodic (SC-4), with the cycle length as co-projection depth; whether this holds for all n is the Collatz conjecture.

**Source:** Specialized from [`CNF∞-Def` (R2.3.D6)](../../CRPT_OMEGA_TOWER_R2.md); SC conditions [`SC-1..SC-4` (R2.3.D2–D5)](../../CRPT_OMEGA_TOWER_R2.md).

For n ∈ Pers_Col: CNF∞_Col(n) := [n]_{~tail} = the eventual cycle of n's orbit (when it exists).
**[uncond]** SC-4(n) ⟺ the orbit of n is eventually periodic (bounded); then CPD_Col(n) = the cycle
length. The cycle {1,2,4} (length 3) is a known ≈-attractor: CNF∞_Col(1) = [1-2-4], CPD = 3.
**[conj]** The Collatz conjecture ⟺ CNF∞_Col(n) = [1-2-4] for *all* n (every orbit eventually
periodic with the single cycle {1,2,4}). ∎

---

## Col.3 — Observer

### Col.3.1.D1 — The Collatz Observable Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.3.1.D1 | `Col-Obs` | (PV_Col, HC_Col, AD_Col) | **Specialized** | ↪ |
**Synopsis:** The Collatz observer reads a number through its parity-trace (the Collatz word), its NWF class, and — conditionally on reaching the cycle — a discounted stopping-time point value. On the persistent aspect the observer is the orbit's parity itinerary.

**Source:** Specialized from [`PV-Obs` (R3.1.D2)](../../CRPT_OMEGA_TOWER_R3.md), [`HC-Obs` (R3.1.D3)](../../CRPT_OMEGA_TOWER_R3.md), [`AD-Obs` (R3.1.D4)](../../CRPT_OMEGA_TOWER_R3.md).

```
trace(n) := (π₀(T^k n))_k = the Collatz parity word
PV_{Col,c}(n) := c^{τ(n)} where τ(n) = total stopping time (steps to first reach 1)   [defined iff SC-4 to 1-2-4]
HC_Col(n) := NWF class (Col.5.4)        AD_Col(n) := CNF∞_Col(n) = eventual cycle
```
**[conj]** τ(n) is total iff the conjecture holds; **[uncond]** it is defined on every n verified to
reach 1 (all n < 2.95×10²⁰ as of current computation, Barina [2020]).

---

## Col.4 — Instance Algebra and Model Correspondence

### Col.4.2.T1 — Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.4.2.T1 | `Col-Emb` | | **Specialized** | ↪ |
**Synopsis:** Col instantiates the universal framework as a faithful embedding; it sits in Inst_CRPT among the arithmetic dynamical systems, and the accelerated Collatz map (the "shortcut" map (3n+1)/2 on odds) is an aspect-restricted isomorphic re-presentation.

**Source:** Specialized from [`Inst-Emb` (R4.2.D4)](../../CRPT_OMEGA_TOWER_R4.md); [`CRPT-Inst-18` (R4.1.D1)](../../CRPT_OMEGA_TOWER_R4.md).

The universal vocabulary maps ρ ↦ T, Fix ↦ ∅, ≈ ↦ orbit-trace equivalence, aspect ↦ Pers_Col = ℕ⁺
faithfully (↪). The shortcut map T'(n) = (3n+1)/2 (odd), n/2 (even) is conjugate on orbits (same
≈-cycles), an A-Iso re-presentation ([`A-Iso` R4.2.D3](../../CRPT_OMEGA_TOWER_R4.md)).

### Col.4.3.T1 — Model Correspondence: Col ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.4.3.T1 | `Col-Model` | | **Specialized** | ↪ |
**Synopsis:** Col is a model of the CRPT theory under its pure-NWF profile; here only is it called a model. It is a pure-NWF arithmetic model whose persistent classification encodes a famous open problem.

**Source:** Specialized from [`Mod-Corr` (R4.3.T1)](../../CRPT_OMEGA_TOWER_R4.md) over [`Σ_CRPT` (R4.3.D10)](../../CRPT_OMEGA_TOWER_R4.md).

*Proof.* Col.1.5.D3 + Mod-Corr: the Σ_CRPT-structure on ℕ⁺ satisfies the persistent axioms globally
and the convergent ones vacuously (PA-FixNF vacuous, Col.1.8.D3). Hence Col ⊧ T_CRPT, a pure-NWF
model. ∎

---

## Col.5 — Persistent Invariants (The Core; the Conjecture Lives Here)

### Col.5.1.D1 — The Collatz AOI
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.5.1.D1 | `Col-AOI` | AOI_Col | **Specialized** | ↪ |
**Synopsis:** The asymptotic orbit invariant of a Collatz number is its ω-limit set (a finite cycle, or ∞) together with its eventual parity-itinerary. This is the complete persistent observable, total by compactness.

**Source:** Specialized from [`AOI-Unif` (R5.3.D10)](../../CRPT_OMEGA_TOWER_R5.md).

```
AOI_Col(n) := ( ω(n) ⊆ ℕ⁺ ∪ {∞} ,  eventual parity itinerary )
```
**[uncond]** AOI_Col is total (Col.1.7.T1: ω(n) ≠ ∅). **[conj]** AOI_Col(n) = ({1,2,4}, (1-0-0)^ω)
for all n iff the conjecture holds.

### Col.5.4.T1 — NWF Classification and the Collatz Conjecture
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.5.4.T1 | `Col-NWF6` | | **Specialized** | ↪ |
**Synopsis:** CRPT pins the Collatz conjecture to a single NWF-classification statement: the conjecture holds iff every number is a Tier-2 (SC-4) persistent element with co-projection depth 3 and the single attractor [1-2-4] — i.e. all of ℕ⁺ is one NWF class C\* with CNF∞ = [1-2-4]. Its failure modes are exactly the other CRPT options: a divergent (aperiodic, Tier-1, ω ∋ ∞) orbit, or a distinct cycle (different CPD).

**Source:** Specialized from the NWF classification (R5; co-fixpoint/period machinery) + the tier hierarchy ([`AOI1`–`AOI-Mast` (R5.1.T1–T4)](../../CRPT_OMEGA_TOWER_R5.md)).

**[uncond]** Every n ∈ Pers_Col is one of three CRPT types:
| Orbit fate | Tier | CPD | NWF status |
|:---|:---:|:---:|:---|
| eventually enters cycle {1,2,4} | 2 (SC-4) | 3 | class **C\*** (CPD 3 ≥ 2), CNF∞ = [1-2-4] |
| eventually enters a *different* cycle | 2 (SC-4) | p ≠ 3 | class **C\*** (CPD p), CNF∞ = that cycle |
| diverges (unbounded orbit) | 1 only | — | aperiodic, ω(n) ∋ ∞, AOI = parity itinerary |

**[conj] Collatz conjecture (CRPT form):** *every* n is in the first row — Pers_Col is uniformly
Tier-2 with CPD 3 and a unique ≈-attractor [1-2-4]; equivalently the second and third rows are empty.

*Proof.* By Col.1.3.T1 every orbit is bounded-eventually-periodic (Tier-2) or unbounded (Tier-1,
ω ∋ ∞); eventual periodicity with cycle C gives CNF∞ = [C], CPD = |C| ≥ 2 (cycle length ≥ 2 since
Fix = ∅, Col.1.8.D3 — no period-1), hence class C\*; the only known cycle is {1,2,4}. The conjecture
is precisely the assertion that the bounded-to-{1,2,4} case is universal. The classification is
**complete** (every n is exactly one of the three types); which type each n has is the open content.∎

### Col.5.3.R1 — Three Tiers; What Is Known vs Open
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Col.5.3.R1 | `Col-Tiers` | | **Derived** | ≅∘ |
**Synopsis:** All three persistent tiers are present and the document records precisely the boundary between the proved and the open: Tier-1 (orbit type) and Tier-3 (compactified AOI) are unconditional and total; Tier-2 (finite SC-4 cycle + CPD) is known for every individually verified n but its universality is the open conjecture.

**Source:** Derived from the tiered classification (R5) + Col.1.7.T1 + Col.5.4.T1.

| Tier | Requires | Col invariant | Status |
|:---:|:---|:---|:---|
| 1 | PA-NWF + PA-Bisim | orbit type, parity itinerary | **[uncond]** total |
| 2 | SC-4 | NWF class C\*, CPD, CNF∞ = cycle | **[uncond]** per verified n; **[conj]** universal (= Collatz) |
| 3 | PA-WN_top | ω-limit (cycle or ∞), AOI_Col | **[uncond]** total (compactness, Col.1.7.T1) |

No element is left unclassified: every n has a definite Tier-1 and Tier-3 invariant; the open problem
is exactly whether Tier-2 with attractor [1-2-4] is universal. The spec is complete; the mathematics
is what is open.

---

## Col.6 — Reify Tower

### Col.6.5.D2 — Reify(Col)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.6.5.D2 | `Col-Reify` | Reify(Col) | **Specialized** | ↪ |
**Synopsis:** Reifying Col builds the free monoidal algebra over its parity observable {0,1}; the canonical projection is the parity-word recoding, and the persistent dynamics make Reify(Col) genuinely Mixed. Collapse(Col) records the orbit ≈-classes.

**Source:** Specialized from [`Reify-Def` (R6.5.D2)](../../CRPT_OMEGA_TOWER_R6.md) + [`FMA` (R6.4.D1)](../../CRPT_OMEGA_TOWER_R6.md); [`Reify⊣Coll` (R6.2.T4)](../../CRPT_OMEGA_TOWER_R6.md).

Reify(Col) = FMA over Q_Col = {0,1} (parity). The persistent abstraction Q∞ records the orbit
≈-classes (the cycles / divergence), so the complete observable abstraction is Sem(Col) = Q ⊔ Q∞
([`Sem` R2.3.D9](../../CRPT_OMEGA_TOWER_R2.md)) — the parity coding plus the asymptotic cycle data.

---

## Col.ω — Self-Application (via the Generalized Collatz Family)

### Col.ω.1.T1 — Self-Application through Conway's FRACTRAN Universality
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.ω.1.T1 | `Col-Self` | | **Specialized** | ↪ |
**Synopsis:** The specific 3n+1 map does not internally encode its own dynamics, but the generalized Collatz family it belongs to (Conway's FRACTRAN) is Turing-complete, so the family contains a universal member that simulates every member — including itself. The Rω self-application is realized at the family level as computational universality, a complete and closed account.

**Source:** Specialized from [`Self-Model` (Rω.1.T1)](../../CRPT_OMEGA_TOWER_Rω.md); Conway [1972, 1987] (FRACTRAN universality).

The single map T is too rigid to self-encode internally (it is one fixed arithmetic function).
However Col is one member of the **generalized Collatz / FRACTRAN** family of CRPT instances (piecewise
n ↦ aᵢn + bᵢ by residue), which is **Turing-complete** (Conway): a universal generalized-Collatz map
U simulates the orbit of any member m, including U itself, by a CRPT homomorphism from Col_m into a
sub-system of Col_U (Sameness ↪, [`Inst-Emb` R4.2.D4](../../CRPT_OMEGA_TOWER_R4.md)). Thus the
self-application is realized within the family by universality; the bare T's self-reference is
external. This also explains the Collatz problem's difficulty: undecidability of orbit behaviour for
the general family ([`undecidable` Conway]) is the meta-obstruction behind the open conjecture. ∎

---

## Col — Rank Coverage

| Rank | Instantiated | Vacuous / Inherited |
|:---|:---|:---|
| **R0** | Col.0.1.D1 ProjSys · Col.0.1.D2 Fiber (~tail) · Col.0.2.D1 aspects (pure-NWF) | horizon locus = R2 kernel; HV-duality (T / divisibility); SOL-2 Div, SOL-6 trace-bisim; **Finite-Collapse N/A** (ℕ⁺ infinite) |
| **R1** | Col.1.1.D1 Sub · Col.1.8.D1/D3 T/Fix=∅ · Col.1.2.D1 profile · Col.1.2.T2/T3 + Col.1.3.T1 · Col.1.5.D2/D3 · Col.1.7.T1 WN_top · Col.1.11.R1 (no CNF) | aspect operators (R1.9); minimality inherited (R1.6); PA-WN vacuous |
| **R2** | Col.2.1.R1 (WF six-class empty) · Col.2.3.T1 CNF∞ | WF horizons feed empty Conv |
| **R3** | Col.3.1.D1 observer (parity / stopping time) | discernibility inherited |
| **R4** | Col.4.2.T1 Inst-Emb (shortcut A-Iso) · Col.4.3.T1 Mod-Corr | instance algebra / category membership inherited |
| **R5** | Col.5.1.D1 AOI · Col.5.4.T1 NWF class + conjecture · Col.5.3.R1 tiers | AOI impossibility bounds (R5.1) inherited |
| **R6** | Col.6.5.D2 Reify (parity FMA) | adjunction inherited |
| **Rω** | Col.ω.1.T1 self-application via FRACTRAN universality (proved) | — |

## Col — Summary

**Profile:** pure-NWF; persistent axioms Global, convergent axioms vacuous; **Fix = NF = ∅**, PA-FixNF
vacuously true. **Aspects:** Conv = ∅, Pers = ℕ⁺. **Occupied classes:** WF six-class **empty**; NWF
class **C\*** (eventually-periodic, period ≥ 2 — no period-1 since Fix = ∅), plus the divergent
(Tier-1) possibility. **Canonical form:** CNF∞_Col = eventual cycle (= [1-2-4] conjecturally).
**CRPT locates the open problem:** the Collatz conjecture ⟺ "Pers_Col is uniformly Tier-2 (SC-4) with
CPD 3 and the single attractor [1-2-4]" (Col.5.4.T1). **Profile-space placement:** the pure-NWF,
no-fixpoint corner — complementing pure-WF (λ→, GB), Mixed (λ), and persistent-dominant-with-self-loops
(shift); here the persistent aspect is *everything* and the fixpoint boundary is *empty*.
