> **Reification Fractal Port** | Projection System realization
>
> This file documents a domain-specific projection system realization.
> See RF_Conventions.md for the complete naming conventions.

---

# CRPT ω-Tower — Instance: The Full One-Sided Shift (Σ, σ)

**Instance tag:** `Σ` · **Category:** physical (symbolic dynamics) · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

A **model specification** for the CRPT ω-Tower: the full one-sided shift — the canonical symbolic
dynamical system — described in CRPT's language, abstract and engine-neutral. **§Σ.0–Σ.1 are the
defining data**; **§Σ.2–Σ.10 are the derived structure**. The single claim is a proved **faithful
embedding** (§Σ.10), not a foundation. Genesis = the recursive-projection chain.

> **What the shift is, in CRPT terms (derived below).** Carrier `A^ω` (one-sided sequences,
> |A| = k ≥ 2); projection the shift `σ` (drop the head). `Fix(σ)` = the **constant sequences** (the
> only points with `σ(s)=s`), and `NF = ∅` (σ always steps) — so `Fix ⊋ NF`: the constants are
> **non-NF self-loops**, and since σ is a *fixed* map there is **no labelling escape**, so the shift
> **intrinsically lacks PA-FixNF** (the third PA-FixNF modality, contrasting untyped λ's *choice* and
> λ→'s *forced-true*). Aspect-wise it is **Mixed, persistent-dominant**: `Conv` is the thin (countable)
> eventually-constant set, `Pers` the uncountable bulk. The persistent dynamics is the orbit revealing
> the sequence coordinate-by-coordinate; `SC-4 ⟺ eventually periodic`, and the occupied NWF class is
> **C\*** (F\* empty) — the *mirror* of λ. References: Lind–Marcus [1995], Kitchens [1998],
> Walters [1982].

---

## Σ.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies: the sequence space, the shift, the (partial)
convergence datum, the structural relation, the topology, the local axioms.

### Shift Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.D1 | `Σ-U` | 𝒰_Σ | **Specialized** | ↪ |
**Synopsis:** The universe is the set of one-sided infinite sequences over a finite alphabet.

**Source:** Lind–Marcus [1995] §1; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

*Specialization Note.* **Basis:** the universe slot of `Sub` (R1.1.D1). **Instantiation:** `𝒰 ↦ A^ω`, `|A| = k ≥ 2`. **Faithful:** this is exactly the full one-sided shift space.

```
A finite, |A| = k ≥ 2 ;   𝒰_Σ := A^ω = { (a_n)_{n∈ℕ} : a_n ∈ A }
```

### The One-Step Projection π_Σ = σ
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.D2 | `Σ-π` | π_Σ = σ, NF | **Specialized** | ↪ |
**Synopsis:** The projection is the shift: drop the first symbol. It is total, continuous, surjective, and exactly k-to-1; it has no normal forms (every sequence steps) and its fixpoints are the constant sequences.

**Source:** Lind–Marcus [1995] §1.2; specialized from `ρ_M` (R1.8.D1) / `π` of `ProjSys` (R0.1.D1).

```
σ(a₀a₁a₂…) := a₁a₂…           obs(s) := a₀  (the emitted symbol)
NF(→_σ-shift) := ∅            (σ total — every sequence has a successor)
```
**C1–C3.** C1: every `s` steps (`s →_σ-shift σ(s)`); a constant `a^ω` steps to itself via a *genuine*
self-edge (so C1 holds via the first disjunct, never the NF disjunct — there are no NFs). C2: σ
preserves `≈_Σ` (= equality, Σ.3.T2), trivially. C3: σ fixes the constants. Single-valued.

### The Convergence Datum d_Σ (partial)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.D3 | `Σ-d` | d_Σ, Fix(σ) | **Specialized** | ↪ |
**Synopsis:** The convergence datum is the least number of shifts to reach a constant; it is defined exactly on the eventually-constant sequences. The fixpoints are the constants — non-normal-form self-loops.

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1), `d_M` (R1.10.D2).

```
Fix(σ) := { s | σ(s)=s } = { a^ω : a ∈ A }   (k constants; ⊋ NF = ∅)
d_Σ(s) := min{ n | σ^n(s) ∈ Fix(σ) }          (defined iff s eventually constant; partial)
```
*Note.* `Fix(σ) ⊋ NF = ∅`: the constants are non-NF fixpoints, so **PA-FixNF fails intrinsically**
(Σ.1.T3). `d_Σ` is partial (defined on the eventually-constant sequences) and, on prescribed
computable sequences, eventual-constancy is undecidable in general; the model supplies `d_Σ` as the
characterization (computable on finite/periodic data).

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.D4 | `Σ-σT` | →_str, 𝒯_C | **Specialized** | ↪ |
**Synopsis:** The structural relation is the shift together with the preimage (cylinder) adjacency; the topology is the Cantor (product) topology — compact, metrizable, Hausdorff — so every orbit has limit points.

**Source:** Lind–Marcus [1995] §6 (the shift topology); specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1).

```
s →_str t := σ(s)=t ∨ t = c·s (c∈A)            (shift + preimages; the shift edge ⊆ →_str)
𝒯_C := product topology, d(s,t)=2^{−min{n:s_n≠t_n}}   (compact, Hausdorff / TopSep)
```

### Local Axioms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.0.D5 | `Σ-LA` | LA_Σ, IC_Σ | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the shift rule and sequence equality as the identity condition; the native bisimilarity is equality (the shift is separated by the coordinate observation).

**Source:** specialized from `LA_M` (R1.5.D2), `IC_M-LA_M` (R1.5.R4).

```
shift : s ↦ σ(s)        IC_Σ : s = t ⟺ ∀n. a_n=b_n        native ≈_Σ = equality (separated, Σ.3.T2)
```

> **Implementable core (summary of §Σ.0).** A model realizes Σ by `(𝒰_Σ=A^ω, σ, d_Σ, →_str, 𝒯_C, obs,
> LA_Σ)`. On finite/periodic data these are exact computations; the topological tier (full d_Σ,
> Cantor limits) is the infinite extension.

---

## Σ.1 — Axiom Profile (what the defining data satisfies)

### Shift Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.T1 | `Σ-Profile` | Profile(Σ) | **Specialized** | ↪ |
**Synopsis:** The shift is a Mixed, persistent-dominant instance: convergent axioms on the thin eventually-constant aspect, persistent axioms on the bulk, PA-FixNF intrinsically absent.

**Source:** `Ax-Profile` (R1.5.D3), scopes `Ax-Scope` (R1.5.D1), `CRPT-Inst` (R1.5.D4).

| axiom | scope | the fact it names | proof |
|:---|:---|:---|:---|
| PA-WN | Scoped(↓_Σ) | eventually-constant sequences reach a constant | Σ.1.T2 |
| PA-Conf | Global | σ deterministic ⇒ trivially confluent | Σ.1.T2 |
| PA-NWF | Global | Pers_Σ uncountable ≠ ∅ | Σ.1.T2 |
| PA-Prod | Global | each shift emits a symbol | — |
| PA-Bisim | Global | ≈_Σ = equality is a congruence (separated) | Σ.3.T2 |
| PA-Reach | Global | the orbit trace converges in 𝒯_C; tail class stabilises (SC-4) | Σ.6.T2 |
| PA-WN_top | Global | 𝒯_C compact Hausdorff ⇒ unique orbit limits | Σ.0.D4 |
| PA-FixNF | **ABSENT** | constants are non-NF self-loops; no labelling escape | Σ.1.T3 |
| PA-CoInd | SOL-thm / LA | νF = ∞_Σ (Knaster–Tarski on 𝒫(A^ω)) | Σ.1.T2 |

**Profile type = Native-Stratified (Mixed), persistent-dominant.** **CRPT-Inst:** `|A^ω|=2^{ℵ₀}`;
witnessed (`a^ω∈↓_Σ`, any normal sequence `∈∞_Σ`). ∎

### Convergent/Persistent/Determinism Theorems
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.T2 | `Σ-WN-NWF` | | **Specialized** | ↪ |
**Synopsis:** Eventually-constant sequences reach a constant (PA-WN, scoped); σ is deterministic so confluence is trivial; the bulk of A^ω is non-eventually-constant, so the persistent aspect is uncountable; PA-CoInd characterizes it as νF.

**Source:** PA-WN (R1.2.Ax1), PA-Conf (R1.2.Ax2), PA-NWF (R1.2.Ax4), PA-CoInd (R1.2.Ax5).

*Proof.* **PA-WN:** for `s = w·a^ω` with `|w|=ℓ` minimal, `σ^ℓ(s)=a^ω∈Fix`, so `d_Σ(s)=ℓ`. **PA-Conf:**
`→_σ-shift` is the graph of the function σ — each `s` has the unique successor `σ(s)`, so confluence is
immediate. **PA-NWF:** any non-eventually-constant sequence (e.g. a Champernowne sequence, or any
normal number's digits) is in `∞_Σ`; these are uncountable. **PA-CoInd:** `F(S)={s|σ(s)∈S}∖Fix` is
monotone on `(𝒫(A^ω),⊆)`, `νF=∞_Σ`. ∎

### PA-FixNF Is Intrinsically Absent
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.T3 | `Σ-NoFixNF` | | **Novel** | ∅ |
**Synopsis:** The shift cannot satisfy PA-FixNF: its period-1 points (constants) are genuine self-loops of a fixed continuous map, with no representational device to make the projection strictly progress. This is the canonical "PA-FixNF absent" instance, contrasting untyped λ (where the fork is a choice) and λ→ (forced true). Consequence: the period-1 points are convergent, so the persistent aspect has no period-1 — F\* is empty.

**Source:** `Fix-Profiled` (R1.8.R7) + PA-FixNF (R1.2.Ax3) + Σ.0.D3.

*Novelty Note.* **Basis (credited):** `Fix-Profiled` (R1.8.R7); the constant sequences as σ-fixpoints. **New:** the shift as the unconditional `PA-FixNF ∉ Profile` realization (no labelling escape). **Why it does not follow:** `Fix-Profiled` admits self-loops abstractly; that the shift *must* host them, and the F\*-emptiness consequence, is the contribution.

The constants `a^ω` satisfy `σ(a^ω)=a^ω` with `a^ω ∉ NF (=∅)`, so `ρ(x)=x ∧ ¬NF(x)`: PA-FixNF fails,
and no relabelling can repair it (σ is a fixed self-map of A^ω). The period-1 points are *convergent*
(∈ Conv_Σ, d=0), so Pers_Σ has **no** period-1 point — F\* is empty (Σ.5.T1). ∎

### Aspect Partition (Persistent-Dominant)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.1.T4 | `Σ-Asp` | ↓_Σ, ∞_Σ | **Specialized** | ↪ |
`Conv_Σ = {s | s eventually constant}` (countable); `Pers_Σ = A^ω ∖ Conv_Σ` (uncountable). The shift is
Mixed, persistent-dominant. **Source:** `Asp-Strat` (R1.9.D3). *Proof.* `σ^n(s)∈Fix(σ)` ⟺ the tail from
`n` is constant ⟺ `s` eventually constant; the complement is the bulk. ∎

---

## Σ.2 — Aspect × Mode (derived)

### Aspects and Modes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.2.T1 | `Σ-AspMode` | | **Specialized** | ↪ |
**Synopsis:** Convergent = eventually-constant (countable); persistent = the uncountable bulk. On ↓ the mode is recurrence (reach a constant); on ∞ it is convergence always (the orbit limit in 𝒯_C) and recurrence where the sequence is eventually periodic. Mode is orthogonal to aspect.

**Source:** `Asp-Strat` (R1.9.D3), `Mode` (R1.4.D1), `Mode-Comp` (R1.4.T1).

- **↓_Σ:** recurrence (reach a constant fixpoint). - **∞_Σ:** convergence everywhere (Cantor limit,
  Σ.6.T2); recurrence on eventually-periodic sequences (SC-4); composite otherwise. ∎

---

## Σ.3 — Fibers (derived)

### Convergent Fibers; Bisimilarity = Equality (separated)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.3.T1 | `Σ-Fiber` | ≃_Σ, persistent germ | **Specialized** | ↪ |
**Synopsis:** On ↓_Σ the fibers are the eventual-constant classes (countably many, one per symbol-plus-prefix). On ∞_Σ the persistent canonical datum is the germ-at-infinity (the tail-equivalence class of the orbit). Because the coordinate observation separates points, the substrate bisimilarity ≈_Σ is *equality* (Σ.3.T2).

**Source:** `Fiber` (R0.1.D2) (PER, reflexive on Conv); `Tail-Eq` (Pers.3.D2).

`s ≃_Σ t :⟺ s,t∈Conv_Σ ∧ same eventual constant`. The persistent fiber datum is `[s]_{~tail}` (germ at
infinity), the tail-equivalence class of the orbit trace. ∎

### PA-Bisim: the Shift Is Observable (≈ = equality)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.3.T2 | `Σ-Bisim` | ≈_Σ | **Specialized** | ↪ |
**Synopsis:** Two sequences are bisimilar iff equal — the coordinate observation `obs(σ^n s)=s_n` separates every pair — so the shift is the maximally-discernible persistent instance, and PA-Bisim (≈ ⊆ ≃) holds trivially.

**Source:** PA-Bisim (R1.3.Ax1).

`s ≈_Σ t :⟺ ∀n. obs(σ^n s)=obs(σ^n t) ⟺ ∀n. s_n=t_n ⟺ s=t`. So `≈_Σ` = equality, a congruence,
preserved by σ (C2); `≈_Σ ⊆ ≃_Σ` trivially — PA-Bisim holds. The persistent canonical CNF∞ is therefore
carried by tail-equivalence of the trace (Σ.6), not by a ≈-collapse. ∎

---

## Σ.4 — Horizons (derived)

### H_S (uniform k-to-1), H_I, co-horizons
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.4.T1 | `Σ-Horiz` | H_S,H_I,H_O; H_S*,H_I*,H_O* | **Specialized** | ↪ |
**Synopsis:** Every sequence has exactly k preimages, so H_S = ⊤ uniformly — the shift's branch locus is the whole space. On ↓ the invariant horizon follows kernel d-uniformity (H_I=⊤ ⟺ d ≥ 2); on ∞ the co-horizons track the eventual period (CPD).

**Source:** `H_S` (Hor.1.D1), `H_I` (Hor.1.D2), `H_O` (Hor.1.D4); `H_I-Dec` (Hor.1.C1).

*Proof.* `σ⁻¹(σ(s)) = {c·σ(s):c∈A}` has k ≥ 2 elements ⟹ **H_S(s)=⊤** for all `s`. On ↓_Σ: `d≤1` ⟹ image
a constant whose kernel mixes depth 0 (the constant) and 1 ⟹ H_I=⊥; `d=k≥2` ⟹ uniform depth ⟹ H_I=⊤;
`H_O`: `d=1`. Co-horizons: `H_O*(s)=⊤ ⟺ CPD(s)=1` — empty on ∞_Σ (Σ.5.T1). ∎

---

## Σ.5 — Classifications (derived)

### Twelve-Class Occupancy: WF E/B/C; NWF C\* only (F\* empty) — the mirror of λ
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.5.T1 | `Σ-12Class` | | **Specialized** | ↪ |
**Synopsis:** WF: E (constants, the period-1 self-loops), B (depth 1), C (depth ≥ 2); A, D, F empty. NWF: eventually-periodic (period ≥ 2) ⟹ **C\***; **F\*/D\*/E\* empty** (no period-1 in Pers — period-1 is convergent, Σ.1.T3); A\*/B\* empty (uniform k-to-1 ramification, co-siblings share CPD); aperiodic ⟹ Tier-1 only. This is the exact mirror of untyped λ (whose self-reproducer was F\*).

**Source:** `6-Part` (Hor.2.T1), `F=∅` (Hor.2.T2); NWF six-class Pers.

| Conv stream | d_Σ | Fix | H_S | H_I | class |
|:---|:---:|:---:|:---:|:---:|:---:|
| constant a^ω (self-loop) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth 1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth ≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

*Proof.* H_S=⊤ (Σ.4.T1) empties A,D; F=∅; H_I as tabulated; constants are fixpoints ⟹ E. **NWF:**
period-1 ⟹ Conv (not Pers), so D\*/E\*/F\* (the CPD-1 classes) are empty; period-p (p≥2) ⟹ C\*; uniform
ramification empties A\*/B\*; aperiodic ⟹ Tier-1. ∎

---

## Σ.6 — Abstractions (derived)

### Canonical Forms; SC ⟺ Eventual Periodicity; Orbit Types
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.6.T1 | `Σ-Abs` | CNF_Σ, CNF∞_Σ | **Specialized** | ↪ |
**Synopsis:** The convergent abstraction is the eventual constant; the persistent abstraction is the germ-at-infinity (the tail-equivalence class of the orbit), the 𝒯_C-limit datum.

**Source:** `CFix-NM` (R1.11.D1), `CNF-Uniq` (R1.11.T2); `CNF∞-Def` (Hor.3.D6); `n-Reach` (Hor.3.D10).

```
CNF_Σ(s)  := σ^{d_Σ(s)}(s) = the eventual constant  (s∈Conv_Σ)
CNF∞_Σ(s) := [s]_{~tail} (the germ at infinity)      (s∈Pers_Σ; the ω-limit datum, PA-WN_top)
```

### Böhm-Style Approximation (PA-Reach), Scope Conditions, Orbit Types
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.6.T2 | `Σ-SC` | SC-1..4; EP/AP | **Specialized** | ↪ |
**Synopsis:** The orbit reveals the sequence coordinate-by-coordinate; its tail class is the canonical datum (PA-Reach). SC-4 holds for s iff s is eventually periodic (finite orbit ω-limit). The persistent orbit types are EP (eventually periodic, period ≥ 2) and AP (aperiodic); there is no Type P in ∞ (period-1 is convergent).

**Source:** PA-Reach (R1.3.Ax2); `SC-1..4` (Hor.3.D2–D5); orbit types `OTC` (Pers.2.D1).

*Proof / classification.* `OT(s) = (obs(σ^n s))_n = (s_n)_n = s`; the ω-limit set `ω(s)=⋂_N cl{σ^n s:n≥N}`
exists (Cantor compactness, Σ.0.D4). **SC-4(s) ⟺ s eventually periodic** (finite ω-limit ⟺ ultimately
periodic). **Orbit types:** **EP** (eventually periodic, period ≥ 2, CPD = period ⟹ C\*); **AP**
(aperiodic, non-SC-4 ⟹ Tier-1). No Type P in ∞ (period-1 = eventually constant = Conv). ∎

---

## Σ.7 — Observer & Analysis Layer (derived)

### Observer Triple; AOI = Symbolic Dynamics
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.7.D1 | `Σ-Obs` | (PV_Σ,HC_Σ,AD_Σ); OT,OS,OC | **Specialized** | ↪ |
**Synopsis:** The observer reads a sequence by a discounted convergence value (on the eventually-constant part), its class, and its aspect datum (eventual constant / germ at infinity). Since ≈_Σ = equality, the observer is fully faithful on Pers_Σ. The AOI hierarchy is literally the symbolic dynamics of the sequence — trace = the sequence, spectrum = symbol frequencies, complexity = the subshift's structural complexity.

**Source:** `PV/HC/AD-Obs` (Obs.1.D2–4), `Disc-Obs` (Obs.1.R3); `CPD` (Obs.5.D2); AOI `OT/OS/OC` (Pers.1.D1–3), `AOI-Mast` (Pers.1.T4).

```
PV_{Σ,c}(s):=c^{d_Σ(s)} (↓)   HC_Σ(s):=class   AD_Σ(s):= eventual constant (↓) / [s]_~tail (∞)
OT(s)=s   OS(s)=asymptotic symbol/word frequencies (SC-4)   OC(s)=Borel rank of {s} = its complexity
```
The shift is the canonical home of CRPT's AOI layer: the orbit trace *is* the sequence; OS is the
shift-invariant measure data; OC is the descriptive complexity of the (non-regular) sequence. ∎

---

## Σ.8 — Objects (derived)

### Germ-at-Infinity Objects
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Σ.8.D1 | `Σ-Obj` | Q_Σ, Q∞_Σ, Sem(Σ) | **Specialized** | ↪ |
**Synopsis:** The eventual-constant classes become the convergent objects; the germ-at-infinity (tail-equivalence) classes become the persistent objects — the "boundary at infinity" of the shift. Together they are the shift's semantic domain.

**Source:** `Ab-Quot-28` (Geo.5.D1), `Q∞` (Hor.3.D8), `Sem` (Hor.3.D9).

```
Q_Σ  := Conv_Σ/≃_Σ  (eventual-constant classes)     Q∞_Σ := A^ω/~tail  (germs at infinity)
Sem(Σ) := Q_Σ ⊔ Q∞_Σ
```

---

## Σ.9 — Higher Substrate (derived)

### Reify(Σ) and the Higher Block Shifts
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.9.T1 | `Σ-Reify` | Reify(Σ), Collapse(Σ) | **Specialized** | ↪ |
**Synopsis:** Reifying the shift builds the free monoidal algebra over its symbols, whose length-reducing projection is realized by the **higher block presentations** of the shift (recoding A^ω to (A^N)^ω); the chain recurses, and the persistent dynamics make Reify(Σ) genuinely Mixed.

**Source:** `Reify-Def` (Geo.5.D2), `FMA-WF` (Geo.4.L1), `Reify⊣Coll` (Geo.2.T4), `Tower-of-Towers` (Rω.4.T1), `Inf-Dual` (R1.9.T7).

`Reify(Σ) = FMA(A)` (words over the alphabet), the N-block recoding `A^ω → (A^N)^ω` realizing the
length-reduction; `Collapse(Σ)` discrete on the symbols. By Inf-Dual the shift's σ-horizontal infinity
(the unbounded tail structure) becomes the next level's vertical infinity. Unlike pure-WF instances,
Reify(Σ) carries genuine persistent dynamics. ∎

---

## Σ.10 — Closure (derived)

### Σ ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.10.T1 | `Σ-Model` | | **Specialized** | ↪ |
By Σ.1.T1, Σ is a projection system with a consistent witnessed Mixed profile (PA-FixNF relativized out);
by Mod-Corr it is a scope-aware model of `T_CRPT`. Hence **Σ ⊧ T_CRPT**, the canonical
persistent-dominant model. **Source:** `Mod-Corr` (Alg.3.T1), `Σ_CRPT` (Alg.3.D10). ∎

### The Shift as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.10.T2 | `Σ-Faithful` | Φ_Σ | **Novel** | ∅ |
**Synopsis:** The CRPT embedding of the shift is faithful: Φ_Σ (identity on A^ω) is injective, structure-preserving, and structure-reflecting — the CRPT-derived constructs coincide with the classical symbolic-dynamics notions, and (since ≈_Σ = equality) the embedding reflects every distinction. CRPT founds nothing about the shift; it embeds it faithfully.

**Source:** `Inst-Emb` (Alg.2.D4), `Iso-Sat` (Alg.2.T7), Sameness `Fiber-Unif` (Rω.8.T3); facts Σ.1–Σ.6.

*Novelty Note.* **Basis (credited):** `Inst-Emb` (Alg.2.D4) + Σ.1–Σ.6. **New:** the faithful-embedding theorem for the shift. **Why it does not follow:** `Inst-Emb` is abstract; that *this* embedding is faithful is proved from symbolic-dynamics facts.

*Proof.* Φ_Σ is identity on `A^ω` (injective). **Preserving (dictionary):** π = σ; `Fix` = constants;
`CNF` = eventual constant; `≈` = equality; `↓` = eventually-constant, `∞` = bulk; `CNF∞` = germ at
infinity; fibers as above — each a definitional identity, and Σ ⊧ T_CRPT (Σ.10.T1). **Reflecting:**
`≈_Σ` = equality (Σ.3.T2), so *no* distinction is lost — Φ_Σ reflects the full structure (the shift is
the maximally faithful case). Hence Φ_Σ is a faithful embedding (Sameness ↪). *Relativity:* the
faithfulness is relative to the coordinate observation (`obs = a₀`) and the Cantor topology; alternative
observations (block codes, sliding-block factors) give other faithful embeddings — exactly the
sliding-block-code morphisms of symbolic dynamics. ∎

### Instance Algebra and Self-Similarity
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Σ.10.T3 | `Σ-Self` | | **Specialized** | ↪ |
**Synopsis:** Every subshift (closed σ-invariant subset) is a sub-instance, so the full shift is universal for symbolic-dynamics instances; and the shift is self-similar — each cylinder is conjugate to the whole space, and the higher block shifts are conjugacies — so its Rω self-application is geometric (self-similarity), not syntactic.

**Source:** algebra Alg.1/Alg.2; `Inst-Emb` (Alg.2.D4); self-application `Self-Model` (Rω.1.T1); self-conjugacy Lind–Marcus §1.4.

**Algebra:** any subshift `X ⊆ A^ω` (closed, σ-invariant) is a CRPT sub-instance `σ|_X` — the full shift
is a universal object for symbolic systems. **Self-similarity:** `h_a:A^ω→[a]`, `h_a(s)=a·s`, is a
homeomorphism onto the cylinder `[a]` with `σ∘h_a=id`, and the N-block recoding `β_N` is a conjugacy —
both carry the Σ-tower onto an internal copy (Sameness ↪). Unlike λ's *syntactic* self-encoding, the
shift's self-application is **geometric** (self-similar), and unlike λ→ it is **not obstructed**. ∎

---

## Σ — Model-Profile Coverage (audit map)

| § | dimension | D/d | shift realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_Σ, →_str, 𝒯, LA | **D** | A^ω; σ; d_Σ partial; 𝒯_C Cantor; ≈=equality |
| 1 | axiom profile | **D** | Mixed, persistent-dominant; **PA-FixNF intrinsically absent** |
| 2 | aspect × mode | d | ↓ eventually-constant (countable) / ∞ bulk; recurrence + Cantor-limit |
| 3 | fibers | d | eventual-constant classes / germ-at-infinity; **≈ = equality (separated)** |
| 4 | horizons | d | H_S=⊤ (k-to-1); H_I=⊤⟺d≥2 |
| 5 | classifications | d | WF E/B/C; **NWF C\* only, F\* empty (mirror of λ)** |
| 6 | abstractions + SC + types | d | eventual constant / germ; **SC-4 ⟺ eventually periodic**; EP/AP |
| 7 | observer + AOI | d | (PV,HC,AD); AOI = symbolic dynamics (trace = the sequence) |
| 8 | objects | d | eventual-constant classes / germs at infinity |
| 9 | higher substrate | d | Reify(Σ) = block shifts; Mixed ascent |
| 10 | closure | d | Σ ⊧ T_CRPT; **faithful embedding Φ_Σ**; universal for subshifts; geometric self-similarity |

**Summary.** The defining data `(A^ω, σ, d_Σ partial, 𝒯_C, LA_Σ)` makes the shift a **Mixed,
persistent-dominant** projection system; the universal machinery yields its faithful structure — the
eventually-constant convergent aspect, the uncountable persistent bulk, `≈ = equality` (maximally
discernible), WF E/B/C and NWF **C\*** (F\* empty — the mirror of λ), `SC-4 ⟺ eventually periodic`, the
germ-at-infinity persistent canonical form, and the block-shift Reify ascent. The load-bearing result
is the **faithful embedding** Φ_Σ (Σ.10.T2). The distinctive structural fact is that **PA-FixNF is
intrinsically absent** (constants are unavoidable self-loops — the third PA-FixNF modality). Self-
application is geometric (self-similarity); the shift is universal for subshifts. CRPT makes no
foundational claim — only this faithful embedding.
