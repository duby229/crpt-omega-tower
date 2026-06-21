# CRPT ω-Tower — Instance: The Full Shift (Σ, σ)

**Instance tag:** `Σ` · **Category:** physical (discrete dynamical system / symbolic dynamics) · **File:** `instances/physical/CRPT_INST_SHIFT.md`

This document realizes the one-sided full shift — the symbolic model of deterministic chaos — as a
CRPT instance, a **full ω-tower** in rank/label order, CRPT genuinely applied. Labels mirror the
universal coordinate (`Σ.r.s.kn` ↔ `Rr.s.kn`); every `Source` cites the universal construct
(hyperlinked into `../../CRPT_OMEGA_TOWER_R*.md`). "Model" only at R4. References: Lind & Marcus
[1995] *Symbolic Dynamics and Coding*; Kitchens [1998]; Walters [1982] (ergodic theory).

> **Headline structure (CRPT applied).** The carrier is `A^ω` (one-sided streams over a finite
> alphabet, |A| = k ≥ 2); the projection is the **shift** `σ(a₀a₁a₂…) = a₁a₂…`. CRPT reads:
> `Fix(σ)` = the **constant streams** `ā = a^ω` (the only points with `σ(s)=s`), and `NF = ∅` (σ
> always steps). So `Fix(σ) ⊋ NF`: the constant streams are **non-NF self-loops** — the shift's
> *self-reproducers*, exactly the Ω-phenomenon, but here with **no labelling escape** (σ is a fixed
> map on a fixed space). Hence the shift **naturally does not satisfy PA-FixNF**: it is the instance
> where the period-1 self-loop is unavoidable. Aspect-wise the shift is **persistent-dominant**:
> `Conv_Σ` is the thin (countable) set of eventually-constant streams, while `Pers_Σ` is the
> uncountable bulk. This is the instance that exercises the persistent ranks (R2.3, R5) in full —
> and its occupied NWF class is **C\*** (eventually-periodic, period ≥ 2), with **F\* empty**, the
> mirror image of untyped λ (where Ω was F\*).

---

## Σ.0 — Projection-System Layer

### Σ.0.1.D1 — The Shift Projection System
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.1.D1 | `Σ-ProjSys` | (𝒰_Σ, σ) | **Specialized** | ↪ |
**Synopsis:** The carrier is the space of one-sided infinite sequences over a finite alphabet and the projection is the shift map, which deletes the first symbol. Every orbit is infinite unless it reaches a constant; the system is the canonical totally-deterministic projection system.

**Source:** Specialized from [`ProjSys` (R0.1.D1)](../../CRPT_OMEGA_TOWER_R0.md); carrier 𝒰_Σ := A^ω, map σ.

```
A finite alphabet, |A| = k ≥ 2 ;   𝒰_Σ := A^ω = { (a_n)_{n∈ℕ} : a_n ∈ A }
σ(a₀a₁a₂…) := a₁a₂…              (the shift = the projection operator ρ_Σ, Σ.1.8.D1)
```
σ is total, continuous, surjective, and **k-to-1** (each stream has exactly k preimages `c·s`,
c ∈ A) — the source of the shift's ramification (Σ.2.1.T1).

### Σ.0.1.D2 — Fiber and Observable Equivalence (Tail Behaviour)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.1.D2 | `Σ-Fiber` | ≃_Σ, ≈_Σ | **Specialized** | ↪ |
**Synopsis:** On the convergent (eventually-constant) part, two streams are observably equivalent iff they share their eventual constant; on the persistent bulk, the operative equivalence is tail-equality of the coordinate-observation trace. The shift is separated by the first-coordinate observation, so bisimilarity is equality.

**Source:** Specialized from [`Fiber` (R0.1.D2)](../../CRPT_OMEGA_TOWER_R0.md) (PER scoped to Conv) + the observation trace [`Tail-Eq` (R5.3.D2)](../../CRPT_OMEGA_TOWER_R5.md).

```
π₀(s) := a₀                                          (coordinate observation)
s ≈_Σ t  :⟺  ∀n. π₀(σ^n s) = π₀(σ^n t)  ⟺  s = t    (the shift is observable / separated)
s ≃_Σ t  :⟺  s, t ∈ Conv_Σ ∧ CNF_Σ(s) = CNF_Σ(t)    (same eventual constant)
s ~tail t :⟺  ∃m. a_{m+i} = b_{m+i} ∀i               (eventual equality of traces — R5.3.D2)
```
Because ≈_Σ = equality, the persistent canonical datum is carried by the *tail-equivalence* of the
trace, ~tail (Σ.2.3.T1), not by bisimulation collapse.

### Σ.0.2.D1 — Aspects: Persistent-Dominant
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.0.2.D1 | `Σ-Asp` | Conv_Σ, Pers_Σ | **Specialized** | ↪ |
**Synopsis:** A stream is convergent iff it is eventually constant (its shift-orbit reaches a constant fixpoint); otherwise it is persistent. The convergent part is countable, the persistent part uncountable — the shift is overwhelmingly persistent.

**Source:** Specialized from [`Asp-Strat` (R1.9.D3)](../../CRPT_OMEGA_TOWER_R1.md).

```
Conv_Σ = { s | ∃n. σ^n(s) = ā for some a } = { w a^ω : w ∈ A*, a ∈ A }     (eventually constant)
Pers_Σ = 𝒰_Σ ∖ Conv_Σ                                                       (not eventually constant)
```
*Proof.* σ^n(s) ∈ Fix(σ) = {constants} (Σ.1.8.D3) iff the tail a_n a_{n+1}… is constant, i.e. s is
eventually constant; the complement never reaches a fixpoint. Conv_Σ is countable (finite prefix ×
finite alphabet); Pers_Σ is uncountable (e.g. all non-eventually-constant sequences). ∎

---

## Σ.1 — Substrate, Axioms, Operator, Canonical Form

### Σ.1.1.D1 — The Shift Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.1.1.D1 | `Σ-Sub` | (𝒰_Σ, →_σ-shift, →_str, 𝒯_C) | **Specialized** | ↪ |
**Synopsis:** The shift substrate is the Cantor space of streams with the shift as reduction axis, cylinder adjacency as structural axis, and the (compact, metrizable) product topology — which makes every orbit's asymptotics available as genuine topological limits.

**Source:** Specialized from [`Sub` (R1.1.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
→_ρ : s →_ρ σ(s)                              (the deterministic shift step)
→_str : s →_str t  if  s →_ρ t  ∨  t = c·s  (c∈A, the preimage/cylinder neighbours)   (→_ρ ⊆ →_str)
𝒯_C : product (Cantor) topology, basic opens = cylinders [w] = { s : s starts with w }
```
𝒯_C is compact metrizable (metric d(s,t) = 2^{−min{n : a_n≠b_n}}), hence Hausdorff (TopSep), so
limits are unique (Σ.1.7.T1). →_str ⊇ →_ρ as required; it is strictly larger (preimage edges
c·s →_str s are not shift steps).

### Σ.1.8.D1 — The Shift as Projection Operator
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.1.8.D1 | `Σ-ρ` | ρ_Σ = σ | **Specialized** | ↪ |
**Synopsis:** The projection operator is the shift itself: a single deterministic step deletes one symbol. It is total and single-valued, so C1–C3 hold; the only fixpoints are the constants, and these are genuine self-loops.

**Source:** Specialized from [`ρ_M` (R1.8.D1)](../../CRPT_OMEGA_TOWER_R1.md).

ρ_Σ := σ. **C1:** every s steps (s →_ρ σ(s)); when σ(s) = s the step is a genuine self-edge (s
constant), so the first disjunct of C1 holds — **never** the NF disjunct (no stream is →_ρ-terminal).
**C2:** σ preserves ≈_Σ (= equality), trivially. **C3:** σ fixes its fixpoints (constants). Total,
single-valued. ✓

### Σ.1.8.D3 — Fixpoints of σ Are the Constant Streams
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.8.D3 | `Σ-Fix` | Fix(σ) | **Specialized** | ↪ |
**Synopsis:** The shift fixpoints are exactly the constant streams; there are no normal forms (every stream steps). So Fix(σ) strictly contains NF (= ∅): the constants are non-NF self-loops, and PA-FixNF fails — with no device to remove the self-loops.

**Source:** Specialized from [`Fix` (R1.8.D3)](../../CRPT_OMEGA_TOWER_R1.md); the profiled meaning [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

Fix(σ) = { a^ω : a ∈ A } (k constants);  NF(→_ρ) = ∅;  hence Fix(σ) ⊋ NF.

*Proof.* σ(s) = s ⟺ a_{n+1} = a_n for all n ⟺ s constant. No s is →_ρ-terminal (σ total), so NF = ∅.
Thus the k constants are non-NF fixpoints (self-loops): PA-FixNF is **absent** (Σ.1.2.R1). Unlike
untyped λ — where labelling can remove Ω's self-loop — σ is a fixed map, so there is **no
PA-FixNF-satisfying reading**; the shift is intrinsically a `PA-FixNF ∉ Profile` instance, with the
constants as convergent period-1 self-fixpoints (Σ.0.2.D1: ā ∈ Conv_Σ, d_Σ(ā) = 0). ∎

### Σ.1.2.D1 — Shift Axiom Profile (Mixed, PA-FixNF Absent)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.1.2.D1 | `Σ-Profile` | Profile(Σ) | **Specialized** | ↪ |
**Synopsis:** The shift satisfies the convergent axioms on its thin eventually-constant aspect and the persistent axioms strongly on the bulk; PA-FixNF is absent (intrinsic self-loops). It is a Mixed instance dominated by its persistent aspect.

**Source:** Specialized from [`Ax-Profile` (R1.5.D3)](../../CRPT_OMEGA_TOWER_R1.md), scopes via [`Ax-Scope` (R1.5.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
Profile(Σ) = ( PA-Profile_Σ , LA_Σ )
  PA-WN     Scoped(↓_Σ)   — eventually-constant streams reach a constant in d_Σ steps  (Σ.1.2.T1)
  PA-Conf   Global        — σ deterministic ⇒ trivially confluent                       (Σ.1.2.T2)
  PA-NWF    Global        — Pers_Σ uncountable ≠ ∅                                       (Σ.1.2.T3)
  PA-Prod   Global        — π₀ emits a symbol at every step                              (Σ.1.2.T4)
  PA-Bisim  Global        — ≈_Σ = equality is a congruence (shift is observable)
  PA-Reach  Global        — trace tail stabilises in the Cantor topology                 (Σ.1.3.T1)
  PA-WN_top Global        — Cantor compactness gives orbit limits                        (Σ.1.7.T1)
  PA-FixNF  ABSENT        — constants are non-NF self-loops; no labelling escape         (Σ.1.8.D3)
  PA-CoInd  theorem(SOL)/LA — Knaster–Tarski on 𝒫(A^ω); νF = Pers_Σ
LA_Σ = { LA-shift , IC_= }   (the shift rule; equality of sequences as identity)
```

### Σ.1.2.T1 — PA-WN on the Convergent Aspect
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.2.T1 | `Σ-WN` | | **Specialized** | ↪ |
**Synopsis:** Every eventually-constant stream reaches its constant fixpoint in finitely many shifts; the derivation height is the length of its non-constant prefix.

**Source:** Specialized from [PA-WN (R1.2.Ax1)](../../CRPT_OMEGA_TOWER_R1.md).

For s = w a^ω ∈ Conv_Σ with w of minimal length ℓ (last symbol ≠ a), d_Σ(s) = ℓ and σ^ℓ(s) = a^ω.

*Proof.* σ^n(s) = (drop first n symbols) = a^ω iff n ≥ ℓ; the least such n is ℓ = d_Σ(s). PA-WN
holds, scoped to ↓_Σ = Conv_Σ. ∎

### Σ.1.2.T2 — PA-Conf: Determinism ⇒ Confluence
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.2.T2 | `Σ-Conf` | | **Specialized** | ↪ |
**Synopsis:** Since the shift is a deterministic single-valued map, there is never any branching to reconcile: confluence is immediate.

**Source:** Specialized from [PA-Conf (R1.2.Ax2)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* →_ρ is the graph of the function σ, so each s has the unique successor σ(s); any two
reduction sequences from s coincide stepwise. Confluence is trivial. ∎

### Σ.1.2.T3 — PA-NWF: The Persistent Bulk
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.2.T3 | `Σ-NWF` | | **Specialized** | ↪ |
**Synopsis:** The persistent aspect is non-empty — in fact uncountable — so the shift strongly satisfies PA-NWF and is the persistent-dominant counterpart to the WF instances.

**Source:** Specialized from [PA-NWF (R1.2.Ax4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* Any non-eventually-constant stream (e.g. the Champernowne sequence 0 1 00 01 10 11 000…,
or any normal number's digits) lies in Pers_Σ (Σ.0.2.D1); these are uncountable. ∎

### Σ.1.2.T4 — PA-Prod: Coordinate Productivity
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.2.T4 | `Σ-Prod` | | **Specialized** | ↪ |
**Synopsis:** Each shift step exposes one symbol via the coordinate observation, so every non-fixpoint emits non-zero observable content and PA-Prod holds.

**Source:** Specialized from [PA-Prod (R1.2.Ax6)](../../CRPT_OMEGA_TOWER_R1.md); Observable = π₀.

For s ∉ Fix(σ): Observable(σ(s)) = π₀(σ(s)) = a₁ ∈ A ≠ 0 (OC-1), with non-zero step weight (OC-2).
Even on the constants the trace is the emitted symbol, so the productivity is global. ∎

### Σ.1.2.R1 — PA-FixNF Is Intrinsically Absent
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Σ.1.2.R1 | `Σ-NoFixNF` | | **Derived** | ≅∘ |
**Synopsis:** The shift cannot satisfy PA-FixNF: its period-1 points (constants) are genuine self-loops of a fixed map, with no representational device to make the projection strictly progress. This is the natural "PA-FixNF absent" instance, contrasting untyped λ (where the fork is a choice) and λ→ (where PA-FixNF is forced).

**Source:** Derived from [PA-FixNF (R1.2.Ax3)](../../CRPT_OMEGA_TOWER_R1.md) + Σ.1.8.D3; cf. [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

The constants a^ω satisfy σ(a^ω) = a^ω with a^ω ∉ NF (= ∅), so `ρ(x)=x ∧ ¬NF(x)` holds: PA-FixNF
fails, and no relabelling can repair it because σ is a fixed continuous self-map of A^ω. The shift
is therefore the canonical instance realizing the **`PA-FixNF ∉ Profile`** branch unconditionally.
Consequence: the period-1 points are *convergent* fixpoints (∈ Conv_Σ), so the persistent aspect
has **no period-1 points** (Σ.5.4.T1) — F\* is empty.

### Σ.1.3.T1 — PA-Reach: Trace Tail Stabilisation
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.3.T1 | `Σ-Reach` | | **Specialized** | ↪ |
**Synopsis:** Every persistent stream has an asymptotically representable destination: its orbit's coordinate trace is the stream itself, whose tail-equivalence class is the persistent canonical datum, and whose orbit closure is reached in the Cantor topology.

**Source:** Specialized from [PA-Reach (R1.3.Ax2)](../../CRPT_OMEGA_TOWER_R1.md).

For s ∈ Pers_Σ the observation trace (π₀(σ^n s))_n = (a_n)_n = s; its ~tail class
(Σ.0.1.D2) is the stabilised destination, and the ω-limit set ω(s) = ⋂_N cl{σ^n s : n ≥ N} (the
orbit closure) exists by Cantor compactness (Σ.1.7.T1). ∎

### Σ.1.5.D2 — Instance-Local Axioms LA_Σ
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.1.5.D2 | `Σ-LA` | LA_Σ | **Specialized** | ↪ |
**Synopsis:** The instance-local data are the shift rule (defining →_ρ) and equality of sequences as the identity condition.

**Source:** Specialized from [`LA_M` (R1.5.D2)](../../CRPT_OMEGA_TOWER_R1.md); IC analogue [`IC_M-LA_M` (R1.5.R4)](../../CRPT_OMEGA_TOWER_R1.md).

```
LA-shift : s →_ρ σ(s) = (a_{n+1})_n           IC_= : s = t ⟺ ∀n. a_n = b_n
```

### Σ.1.5.D3 — CRPT-Instance Certificate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.5.D3 | `Σ-Inst` | | **Specialized** | ↪ |
**Synopsis:** The shift is a CRPT instance: non-trivial, with a consistent witnessed Mixed profile (PA-FixNF absent).

**Source:** Specialized from [`CRPT-Inst` (R1.5.D4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* (1) Non-trivial: |A^ω| = 2^{ℵ₀}. (2) Consistent: Σ.1.2.T1–T4 + Σ.1.3.T1 + Σ.1.7.T1 jointly
hold; PA-FixNF is omitted (Σ.1.2.R1). (3) Witnesses: a^ω witnesses the convergent aspect (and the
self-loop), any normal sequence witnesses the persistent aspect. ∎

### Σ.1.7.T1 — PA-WN_top: Cantor Limits
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.7.T1 | `Σ-WNtop` | | **Specialized** | ↪ |
**Synopsis:** The Cantor topology is compact and Hausdorff, so every persistent orbit has limit points and the ω-limit set is a non-empty closed σ-invariant set — the topological destination required by PA-WN_top.

**Source:** Specialized from [PA-WN_top (R1.7.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); [`TopSep-Uniq` (R1.7.T1)](../../CRPT_OMEGA_TOWER_R1.md).

A^ω is compact metrizable, so {σ^n s} has convergent subnets; ω(s) ≠ ∅ is closed and σ-invariant.
TopSep (Hausdorff) gives uniqueness of any convergent orbit's limit. ∎

### Σ.1.11.T1 — CNF_Σ on the Convergent Aspect
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.11.T1 | `Σ-CNF` | CNF_Σ | **Specialized** | ↪ |
**Synopsis:** The canonical form of an eventually-constant stream is its eventual constant; this is the only WF canonical content, since the bulk is persistent.

**Source:** Specialized from [`CFix-NM` (R1.11.D1)](../../CRPT_OMEGA_TOWER_R1.md) + [`CNF-Uniq` (R1.11.T2)](../../CRPT_OMEGA_TOWER_R1.md).

For s = w a^ω ∈ Conv_Σ: CNF_Σ(s) = σ^{d_Σ(s)}(s) = a^ω ∈ Fix(σ). Unique by determinism (Σ.1.2.T2).
Note CNF_Σ lands on a self-loop constant (not a normal form, since NF = ∅) — PA-FixNF being absent.

---

## Σ.2 — Horizons and Classification

### Σ.2.1.T1 — H_S: Universal Ramification (k-to-1)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.2.1.T1 | `Σ-HS` | | **Specialized** | ↪ |
**Synopsis:** Every stream has k shift-preimages, so every point has k−1 ≥ 1 distinct siblings: H_S = ⊤ everywhere. The shift is uniformly ramified — its branch locus is the whole space.

**Source:** Specialized from [`H_S` (R2.1.D1)](../../CRPT_OMEGA_TOWER_R2.md).

For all s, σ⁻¹(σ(s)) = { c·σ(s) : c ∈ A } has k ≥ 2 elements, so H_S(s) = ⊤. ∎

### Σ.2.1.T2 — H_I via Kernel d-Uniformity (Convergent Aspect)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.2.1.T2 | `Σ-HI` | | **Specialized** | ↪ |
**Synopsis:** On the convergent aspect the invariant horizon follows the same kernel-uniformity law as λ: H_I = ⊤ exactly at derivation depth ≥ 2; constants (depth 0) and depth-1 eventually-constants have H_I = ⊥ because the kernel of a constant image contains the depth-0 constant alongside depth-1 preimages.

**Source:** Specialized from [`H_I` (R2.1.D2)](../../CRPT_OMEGA_TOWER_R2.md) (kernel locus), decided by [`H_I-Dec` (R2.1.C1)](../../CRPT_OMEGA_TOWER_R2.md).

For s ∈ Conv_Σ: H_I(s) = ⊤ ⟺ d_Σ(s) ≥ 2.

*Proof.* H_S = ⊤ (Σ.2.1.T1). If d_Σ(s) ≤ 1 then σ(s) is a constant ā ∈ Fix; the kernel σ⁻¹(ā) ∋ ā
(d = 0, since σ(ā)=ā) and ∋ c·ā with c ≠ a (d = 1) — non-uniform ⇒ H_I = ⊥. If d_Σ(s) = m ≥ 2 then
σ(s) is eventually-constant but non-constant (d = m−1 ≥ 1), so σ(s) ∉ Fix, σ(s) ∉ σ⁻¹(σ(s)); every
preimage c·σ(s) has d = m — uniform ⇒ H_I = ⊤. ∎

### Σ.2.2.T1 — Convergent Six-Class (E/B/C)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.2.2.T1 | `Σ-6Part` | | **Specialized** | ↪ |
**Synopsis:** The convergent (eventually-constant) aspect occupies E (constants, period-1 self-loops), B (depth-1), C (depth-≥2); A, D, F empty. The constants sit in E exactly as untyped λ's Ω does under the raw reading — convergent fixpoints with distinguishable predecessors.

**Source:** Specialized from [`6-Part` (R2.2.T1)](../../CRPT_OMEGA_TOWER_R2.md); F empty by [`F=∅` (R2.2.T2)](../../CRPT_OMEGA_TOWER_R2.md).

| Conv stream | d_Σ | Q1 (Fix) | H_S | H_I | Class |
|:---|:---:|:---:|:---:|:---:|:---:|
| constant a^ω (self-loop) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth-1 (e.g. c a^ω, c≠a) | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth-≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

*Proof.* H_S = ⊤ (Σ.2.1.T1) ⇒ A, D empty; H_I by Σ.2.1.T2; constants are fixpoints (Q1=⊤,H_I=⊥ ⇒ E);
F empty (F=∅). The persistent bulk is classified by the NWF scheme (Σ.5). ∎

### Σ.2.3.T1 — Persistent Canonical Form CNF∞_Σ
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.2.3.T1 | `Σ-CNF∞` | CNF∞_Σ | **Specialized** | ↪ |
**Synopsis:** A persistent stream's canonical datum is the tail-equivalence class of its coordinate trace — equivalently, its eventual itinerary. It exists as a periodic class exactly for eventually-periodic streams (SC-4), with the eventual period as co-projection depth.

**Source:** Specialized from [`CNF∞-Def` (R2.3.D6)](../../CRPT_OMEGA_TOWER_R2.md); SC conditions [`SC-1..SC-4` (R2.3.D2–D5)](../../CRPT_OMEGA_TOWER_R2.md).

For s ∈ Pers_Σ: CNF∞_Σ(s) := [s]_{~tail}. SC-4(s) ⟺ s is **eventually periodic** (the orbit visits
finitely many ~tail-relevant classes). Then CPD_Σ(s) = the eventual period p ≥ 2 (Σ.3.5.D1) — p = 1
is excluded from Pers_Σ since eventual period 1 means eventually constant, i.e. Conv_Σ. Aperiodic
streams (e.g. Champernowne, Sturmian) are non-SC-4. ∎

---

## Σ.3 — Observer

### Σ.3.1.D1 — The Shift Observable Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.3.1.D1 | `Σ-Obs` | (PV_Σ, HC_Σ, AD_Σ) | **Specialized** | ↪ |
**Synopsis:** The shift observer reads a stream through a discounted convergence value (on the eventually-constant part), its class (six-class on Conv, NWF class on Pers), and its aspect canonical datum (eventual constant, or tail-itinerary). On the persistent bulk, the observer is exactly the stream's itinerary.

**Source:** Specialized from [`PV-Obs` (R3.1.D2)](../../CRPT_OMEGA_TOWER_R3.md), [`HC-Obs` (R3.1.D3)](../../CRPT_OMEGA_TOWER_R3.md), [`AD-Obs` (R3.1.D4)](../../CRPT_OMEGA_TOWER_R3.md).

```
PV_{Σ,c}(s) := c^{d_Σ(s)} on Conv_Σ        HC_Σ(s) := class (E/B/C on Conv; C*/aperiodic on Pers)
AD_Σ(s) := CNF_Σ(s)=a^ω (Conv) / CNF∞_Σ(s)=[s]_~tail (Pers)
```
Since ≈_Σ = equality (Σ.0.1.D2), the observer is **fully faithful on Pers_Σ**: distinct streams are
observationally distinct — the shift is the maximally-discernible persistent instance.

### Σ.3.5.D1 — Co-Projection Depth = Eventual Period
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.3.5.D1 | `Σ-CPD` | CPD_Σ | **Specialized** | ↪ |
**Synopsis:** The co-projection depth of an eventually-periodic stream is its eventual period; for the shift this is ≥ 2 on the persistent aspect (period 1 is convergent).

**Source:** Specialized from [`CPD` (R3.5.D2)](../../CRPT_OMEGA_TOWER_R3.md).

For s ∈ Pers_Σ eventually periodic: CPD_Σ(s) = min{ p ≥ 1 : σ^{N+p}(s) ~tail σ^N(s) } = eventual
period ≥ 2.

---

## Σ.4 — Instance Algebra and Model Correspondence

### Σ.4.2.T1 — The Shift as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.4.2.T1 | `Σ-Emb` | | **Specialized** | ↪ |
**Synopsis:** The shift instantiates the universal framework as a faithful embedding; moreover it is universal among symbolic systems — every subshift embeds into it as a sub-instance (closed σ-invariant subset).

**Source:** Specialized from [`Inst-Emb` (R4.2.D4)](../../CRPT_OMEGA_TOWER_R4.md); [`CRPT-Inst-18` (R4.1.D1)](../../CRPT_OMEGA_TOWER_R4.md).

The universal vocabulary maps ρ ↦ σ, Fix ↦ constants, ≈ ↦ equality, aspects ↦ Conv_Σ/Pers_Σ
injectively and structure-preservingly (Sameness ↪). Every subshift X ⊆ A^ω (closed, σ-invariant)
is a CRPT sub-instance (σ|_X), so the shift is a universal object for symbolic-dynamics instances.

### Σ.4.3.T1 — Model Correspondence: Σ ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.4.3.T1 | `Σ-Model` | | **Specialized** | ↪ |
**Synopsis:** The shift is a model of the CRPT theory under its Mixed, PA-FixNF-absent profile; here and only here it is called a model of CRPT. It is the canonical persistent-dominant model.

**Source:** Specialized from [`Mod-Corr` (R4.3.T1)](../../CRPT_OMEGA_TOWER_R4.md) over [`Σ_CRPT` (R4.3.D10)](../../CRPT_OMEGA_TOWER_R4.md).

*Proof.* By Σ.1.5.D3 the shift is a CRPT instance with consistent witnessed profile; by Mod-Corr the
instances are exactly the scope-aware models of T_CRPT. The Σ_CRPT-structure on A^ω satisfies each
profile axiom (Σ.1.2.T1–T4, Σ.1.3.T1, Σ.1.7.T1), with PA-FixNF relativized out (Σ.1.2.R1). Hence
Σ ⊧ T_CRPT. ∎

---

## Σ.5 — Persistent Invariants (The Core)

### Σ.5.1.D1 — The Shift AOI: Orbit Closure / Itinerary
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.5.1.D1 | `Σ-AOI` | AOI_Σ | **Specialized** | ↪ |
**Synopsis:** The asymptotic orbit invariant of a persistent stream is its ω-limit set (orbit closure) together with its tail-itinerary class — the complete persistent observable. For the shift this is the maximal AOI: it determines the stream up to a finite prefix.

**Source:** Specialized from [`AOI-Unif` (R5.3.D10)](../../CRPT_OMEGA_TOWER_R5.md).

```
AOI_Σ(s) := ( ω(s) = ⋂_N cl{ σ^n s : n ≥ N } ,  [s]_{~tail} )       for s ∈ Pers_Σ
```
AOI_Σ refines to the eventual itinerary; since ≈_Σ = equality, two persistent streams have the same
AOI iff they are tail-equal — the shift's persistent invariant is maximally fine.

### Σ.5.4.T1 — NWF Six-Class of the Shift: C\* Only (F\* Empty)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.5.4.T1 | `Σ-NWF6` | | **Specialized** | ↪ |
**Synopsis:** On the persistent aspect, eventually-periodic streams (period ≥ 2) occupy NWF class C\*; the period-1 co-fixpoint classes D\*/E\*/F\* are empty because every period-1 point is convergent (a constant self-loop), and A\*/B\* are empty because the shift is uniformly co-ramified. Aperiodic streams carry only the Tier-1 orbit type. This is the exact mirror of untyped λ, whose persistent self-reproducer was F\* (CPD 1).

**Source:** Specialized from the NWF six-class (R5; co-fixpoint H_O\* at CPD = 1, [R5 NWF table](../../CRPT_OMEGA_TOWER_R5.md)).

| Pers stream | CPD | H_O\* | H_S\* | H_I\* | NWF class |
|:---|:---:|:---:|:---:|:---:|:---:|
| eventually periodic, period p ≥ 2 | p | ⊥ | ⊤ | ⊤ | **C\*** |
| aperiodic (non-SC-4) | — | — | — | — | Tier-1 only |

*Proof.* **D\*/E\*/F\* empty:** these require CPD = 1 (period-1 co-fixpoint, H_O\* = ⊤); but a Pers
stream with eventual period 1 is eventually constant, hence in Conv_Σ, contradiction. So Pers_Σ has
no CPD-1 points. **A\*/B\* empty:** every stream is k-to-1 co-ramified, so H_S\* = ⊤ (each tail class
has multiple period-realizing preimages), and the co-siblings share CPD (same eventual period), so
H_I\* = ⊤ — eliminating the H_S\*=⊥ (A\*) and H_I\*=⊥ (B\*) classes. **C\*:** eventually-periodic
period-p (p ≥ 2) streams have CPD = p ≥ 2 (H_O\* = ⊥), H_S\* = H_I\* = ⊤ ⇒ C\*. **Aperiodic:** SC-4
fails (Σ.5.3.T1), so only the unconditional Tier-1 orbit type (and AOI_Σ, available by PA-WN_top)
classifies them. ∎

### Σ.5.3.T1 — Aperiodic Streams and the Three Tiers
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.5.3.T1 | `Σ-Tiers` | | **Specialized** | ↪ |
**Synopsis:** The shift exhibits all three persistent tiers: the unconditional orbit type for every stream; the NWF class C\* and CPD for eventually-periodic streams (SC-4); and the full topological AOI for every stream (Cantor compactness gives PA-WN_top). No persistent stream is left unclassified.

**Source:** Specialized from the tiered classification (R5; [`AOI1`–`AOI-Mast` (R5.1.T1–T4)](../../CRPT_OMEGA_TOWER_R5.md)) + Σ.1.7.T1.

| Tier | Requires | Σ invariant | Scope in Pers_Σ |
|:---:|:---|:---|:---|
| 1 | PA-NWF + PA-Bisim | orbit type (EP / AP), itinerary | **all** persistent streams |
| 2 | SC-4 | NWF class C\*, CPD = eventual period | eventually-periodic streams |
| 3 | PA-WN_top | ω-limit set ω(s), AOI_Σ | **all** (Cantor compact, Σ.1.7.T1) |

*Proof.* Tier 1: PA-NWF (Σ.1.2.T3) + PA-Bisim give the orbit type — eventually-periodic (EP) vs
aperiodic (AP) — for every s. Tier 2: SC-4 holds iff eventually periodic, yielding C\* and CPD
(Σ.5.4.T1). Tier 3: A^ω compact ⇒ ω(s) ≠ ∅ exists for all s (Σ.1.7.T1), so AOI_Σ is total on Pers_Σ;
aperiodic streams (Champernowne, Sturmian) are fully captured at Tier 3 though they fail SC-4. ∎

---

## Σ.6 — Reify Tower

### Σ.6.5.D2 — Reify(Σ) and the Higher Block Shifts
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.6.5.D2 | `Σ-Reify` | Reify(Σ) | **Specialized** | ↪ |
**Synopsis:** Reifying the shift builds the free monoidal algebra over its canonical observables (symbols), whose canonical projection is word-length reduction — naturally realized by the higher block presentations of the shift. Collapse(Σ) is the discrete instance on the symbol set, the maximal abstraction.

**Source:** Specialized from [`Reify-Def` (R6.5.D2)](../../CRPT_OMEGA_TOWER_R6.md) + [`FMA` (R6.4.D1)](../../CRPT_OMEGA_TOWER_R6.md); adjunction [`Reify⊣Coll` (R6.2.T4)](../../CRPT_OMEGA_TOWER_R6.md).

Reify(Σ) = FMA over the observable set Q_Σ = A (the symbols/blocks). The length-reducing projection
mirrors the block-recoding that sends A^ω to (A^N)^ω (the N-block shift) — the standard tower of
higher block presentations. Collapse(Σ) is discrete on A (each symbol a normal form): the maximal
abstraction discarding all dynamics, with the persistent content relocated to the AOI hierarchy
(Σ.5). The persistent dynamics make Reify(Σ) genuinely Mixed, unlike the pure-WF Reify(λ→).

---

## Σ.ω — Self-Application (Self-Similarity)

### Σ.ω.1.T1 — The Shift Is Self-Similar
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.ω.1.T1 | `Σ-Self` | | **Specialized** | ↪ |
**Synopsis:** The full shift contains conjugate copies of itself: each cylinder is mapped by the shift onto the whole space, and the higher block shifts are conjugate to it. So the shift genuinely applies to itself via self-similarity — the Rω self-application is realized as topological self-conjugacy, with no open construction remaining.

**Source:** Specialized from [`Self-Model` (Rω.1.T1)](../../CRPT_OMEGA_TOWER_Rω.md); self-conjugacy Lind & Marcus [1995] §1.4.

The map h_a : A^ω → [a], h_a(s) = a·s is a homeomorphism onto the cylinder [a] with σ ∘ h_a = id,
and the N-block recoding β_N : A^ω → (A^N)^ω is a conjugacy (β_N ∘ σ = σ_{block} ∘ β_N). Both carry
the entire Σ-tower onto an internal copy: the shift is a **self-instance** via these self-conjugacies
(Sameness ↪, [`Inst-Emb` R4.2.D4](../../CRPT_OMEGA_TOWER_R4.md)). Unlike λ's syntactic self-encoding,
the shift's self-application is *geometric* (self-similar), and unlike λ→ it is **not** obstructed —
self-similarity is intrinsic to the shift. The internal copy inherits the Mixed, persistent-dominant
profile.

---

## Σ — Rank Coverage

| Rank | Instantiated | Vacuous / Inherited |
|:---|:---|:---|
| **R0** | Σ.0.1.D1 ProjSys · Σ.0.1.D2 Fiber/≈ · Σ.0.2.D1 aspects (persistent-dominant) | horizon locus = R2 kernel; HV-duality (σ vertical / cylinder horizontal); SOL: SOL-2 Div, SOL-6 (≈=equality, separated) exercised; **Finite-Collapse N/A** (uncountable) |
| **R1** | Σ.1.1.D1 Sub · Σ.1.8.D1/D3 σ/Fix · Σ.1.2.D1 profile · Σ.1.2.T1–T4 + R1 · Σ.1.3.T1 Reach · Σ.1.5.D2/D3 · Σ.1.7.T1 WN_top · Σ.1.11.T1 CNF | d_Σ inline (R1.10); aspect operators (R1.9); minimality basis inherited (R1.6 — constants are the PA-FixNF self-loop witnesses) |
| **R2** | Σ.2.1.T1 H_S · Σ.2.1.T2 H_I · Σ.2.2.T1 six-class (E/B/C) · Σ.2.3.T1 CNF∞ | — (rank fully instantiated) |
| **R3** | Σ.3.1.D1 observer · Σ.3.5.D1 CPD | discernibility (R3.1.R3) inherited; ≈=equality ⇒ maximal |
| **R4** | Σ.4.2.T1 Inst-Emb (universal for subshifts) · Σ.4.3.T1 Mod-Corr | instance algebra / category membership inherited |
| **R5** | Σ.5.1.D1 AOI · Σ.5.4.T1 NWF six-class (C\*) · Σ.5.3.T1 tiers | AOI impossibility bounds (R5.1.T1–T4) inherited |
| **R6** | Σ.6.5.D2 Reify (block shifts) / Collapse | FMA + adjunction inherited |
| **Rω** | Σ.ω.1.T1 self-similarity (proved) | — (rank fully resolved) |

## Σ — Summary

**Profile:** Mixed, persistent-dominant; convergent axioms (scoped) + persistent axioms (Global);
**PA-FixNF intrinsically ABSENT** (constants are unavoidable self-loops). **Aspects:** Conv_Σ =
eventually-constant (countable), Pers_Σ = the uncountable bulk. **Occupied classes:** WF: E
(constants), B, C; NWF: **C\*** (eventually-periodic, period ≥ 2) + aperiodic (Tier-1); **F\*/D\*/E\*/
A\*/B\* empty**. **Canonical forms:** CNF_Σ = eventual constant (Conv); CNF∞_Σ = tail-itinerary class
(Pers). **Self-application:** self-similar (geometric). **Contrast triad:** λ→ pure-WF (PA-FixNF
forced); untyped λ Mixed (PA-FixNF a choice; Ω → F\*); shift Mixed persistent-dominant (PA-FixNF
forced absent; period-1 → Conv, so C\* not F\*). Together they span the WF / Mixed / persistent
profile space and all three PA-FixNF modalities.
