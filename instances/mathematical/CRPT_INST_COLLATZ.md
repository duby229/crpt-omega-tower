# CRPT ω-Tower — Instance: The Collatz Map (Col, T)

**Instance tag:** `Col` · **Category:** mathematical (arithmetic dynamics) · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

A **model specification** for the CRPT ω-Tower: the Collatz (3n+1) system, described in CRPT's
language, abstract and engine-neutral. **§Col.0–Col.1 are the defining data**; **§Col.2–Col.10 are the
derived structure**. The single claim is a proved **faithful embedding** (§Col.10). Genesis = the
recursive-projection chain.

> **What Col is, in CRPT terms (derived below).** Carrier `ℕ⁺`; projection the Collatz map
> `T(n)=n/2` (even), `3n+1` (odd). CRPT reads: `Fix(T)=∅` (no `n=T(n)`) and `NF=∅` (T total) — so
> `Fix=NF=∅` and **PA-FixNF holds vacuously**; the convergent aspect is **empty** and every number is
> persistent. Col is a **Pure-NWF** instance with no fixpoints. The known cycle `1→4→2→1` is a
> **period-3 ≈-attractor**, not a fixpoint. The entire content lives in the persistent ranks, and CRPT
> pins the **Collatz conjecture** to a single statement: *every persistent element is Tier-2 (SC-4)
> with `CNF∞ = [1-2-4]`, CPD 3*. Unconditional vs conjecture-conditional facts are flagged
> **[uncond]** / **[conj]**; the spec is complete — it records exactly what is known and what is open.
> References: Lagarias [1985, 2010], Conway [1972, 1987].

---

## Col.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies: ℕ⁺, the Collatz map, the (empty) convergence datum,
the structural relation, the compactified topology, the local axioms.

### Collatz Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.0.D1 | `Col-U` | 𝒰_Col | **Specialized** | ↪ |
**Synopsis:** The universe is the positive integers.

**Source:** Lagarias [2010]; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

```
𝒰_Col := ℕ⁺ = {1,2,3,…}
```

### The One-Step Projection π_Col = T
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.0.D2 | `Col-π` | π_Col = T, NF | **Specialized** | ↪ |
**Synopsis:** The projection is the Collatz map: halve if even, 3n+1 if odd. It is total and deterministic, has no fixpoints, and no normal forms (every n steps).

**Source:** Lagarias [1985]; specialized from `ρ_M` (R1.8.D1) / `π` of `ProjSys` (R0.1.D1).

```
T(n) := n/2 (n even) ;  3n+1 (n odd)        obs(n) := n mod 2 (the parity bit)
NF(→_T) := ∅   (T total — every n has a successor)
```
**C1–C3.** C1: every `n` steps (`n →_T T(n)`); since `Fix(T)=∅` and `NF=∅`, the first disjunct always
applies (no rest). C2: T preserves the orbit-trace equivalence (deterministic). C3: vacuous (no
fixpoints). Single-valued.

### The Convergence Datum d_Col (empty)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.0.D3 | `Col-d` | d_Col, Fix(T) | **Specialized** | ↪ |
**Synopsis:** The Collatz map has no fixpoints, so the convergence datum is nowhere defined — every orbit is infinite. `Fix = NF = ∅`, and PA-FixNF holds vacuously.

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1), `d_M` (R1.10.D2).

```
Fix(T) := { n | T(n)=n } = ∅        (= NF = ∅; PA-FixNF vacuous — Col.1.T3)
d_Col(n) := min{ k | T^k(n) ∈ Fix } = undefined for all n   (Conv_Col = ∅)
```
**[uncond]** *Proof (Fix = ∅).* `T(n)=n`: even ⟹ `n/2=n` ⟹ `n=0∉ℕ⁺`; odd ⟹ `3n+1=n` ⟹ `n=−1/2∉ℕ⁺`.
So no fixpoints; `d_Col` is nowhere defined and Col is Pure-NWF (Col.1.T4). ∎

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.0.D4 | `Col-σT` | →_σ, 𝒯_∞ | **Specialized** | ↪ |
**Synopsis:** The structural relation is the Collatz step with the preimage/arithmetic adjacency; the topology is the one-point compactification `ℕ⁺ ∪ {∞}`, which supplies a limit (the point ∞) to any orbit that diverges to infinity.

**Source:** specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1).

```
m →_σ n := T(m)=n ∨ n ∈ {2m, (m−1)/3}        (Collatz step + preimages; →_T ⊆ →_σ)
𝒯_∞ := one-point compactification ℕ⁺ ∪ {∞}   (compact Hausdorff / TopSep)
```

### Local Axioms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.0.D5 | `Col-LA` | LA_Col, IC_Col | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the 3n+1 rule and integer equality.

**Source:** specialized from `LA_M` (R1.5.D2), `IC_M-LA_M` (R1.5.R4).

```
3n+1 : n ↦ (n/2 if 2|n else 3n+1)        IC_Col : integer equality        native ≈_Col = orbit-trace equivalence
```

> **Implementable core (summary of §Col.0).** A model realizes Col by `(ℕ⁺, T, d_Col≡⊥, →_σ, 𝒯_∞, obs,
> LA_Col)`. T is trivially computable; orbit behaviour (which cycle / divergence) is the deep content
> (§Col.6) and is partly open (the Collatz conjecture).

---

## Col.1 — Axiom Profile (what the defining data satisfies)

### Collatz Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.T1 | `Col-Profile` | Profile(Col) | **Specialized** | ↪ |
**Synopsis:** Col satisfies the persistent axioms globally and the convergent axioms vacuously (Conv = ∅); PA-FixNF holds vacuously. It is the canonical Pure-NWF instance.

**Source:** `Ax-Profile` (R1.5.D3), scopes `Ax-Scope` (R1.5.D1), `CRPT-Inst` (R1.5.D4).

| axiom | scope | the fact it names | proof |
|:---|:---|:---|:---|
| PA-WN | Scoped-vacuous | Conv = ∅ | Col.1.T4 |
| PA-Conf | Global | T deterministic ⇒ trivially confluent | Col.1.T2 |
| PA-NWF | Global | Pers = ℕ⁺ ≠ ∅ (every orbit infinite) | Col.1.T2 |
| PA-Prod | Global | each step emits a parity bit | — |
| PA-Bisim | Global | orbit-trace equivalence is a congruence | — |
| PA-Reach | Global | every orbit reaches a finite ≈-cycle or ∞ | Col.6.T2 |
| PA-WN_top | Global | one-point compactification ⇒ orbit limits exist | Col.0.D4 |
| PA-FixNF | Global (vac.) | Fix = NF = ∅ | Col.0.D3 |
| PA-CoInd | SOL-thm / LA | νF = ∞_Col = ℕ⁺ | Col.1.T2 |

**Profile type = Pure-NWF.** **CRPT-Inst:** `ℕ⁺≠∅`; witnessed (`1∈∞_Col`); no convergent witness needed
(pure-NWF). ∎

### Confluence, PA-NWF, PA-CoInd, Pure-NWF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.T2 | `Col-NWF` | | **Specialized** | ↪ |
**Synopsis:** T is a function (trivially confluent); every orbit is infinite (no fixpoints), so the whole carrier is persistent and PA-NWF holds maximally; the persistent aspect is the greatest fixpoint νF.

**Source:** PA-Conf (R1.2.Ax2), PA-NWF (R1.2.Ax4), PA-CoInd (R1.2.Ax5).

**[uncond]** *Proof.* **PA-Conf:** →_T is the graph of `T`; unique successor ⟹ confluent. **PA-NWF:**
`T^k(n)∉Fix(T)=∅` for all `k`, so every orbit is an infinite ρ-chain; `∞_Col=ℕ⁺≠∅`. **PA-CoInd:**
`F(S)={n|T(n)∈S}∖Fix` monotone, `νF=∞_Col`. ∎

### Pure-NWF Aspect Partition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.T4 | `Col-Asp` | ↓_Col, ∞_Col | **Specialized** | ↪ |
**[uncond]** `Conv_Col = {n | ∃k. T^k(n)∈Fix} = ∅`; `Pers_Col = ℕ⁺`. Col is **Pure-NWF** — every number
is persistent. **Source:** `Asp-Strat` (R1.9.D3). ∎

### PA-FixNF Vacuous (no fixpoints)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.1.T3 | `Col-FixNF` | Fix = NF = ∅ | **Specialized** | ↪ |
**Synopsis:** Fix = NF = ∅, so PA-FixNF holds vacuously — the pure-NWF corner where the fixpoint boundary is empty and the period-1 self-loop phenomenon does not arise. (Contrast the shift, whose constants *are* self-loops; the Collatz cycle 1-2-4 is period 3, contributing no fixpoint.)

**Source:** `Fix-Profiled` (R1.8.R7), PA-FixNF (R1.2.Ax3); via Col.0.D3.

**[uncond]** `Fix(T)=∅=NF` (Col.0.D3): the inclusion `Fix ⊆ NF` is vacuous, PA-FixNF satisfied with no
self-loop to forbid. ∎

---

## Col.2 — Aspect × Mode (derived)

### Aspects and Modes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.2.T1 | `Col-AspMode` | | **Specialized** | ↪ |
**Synopsis:** Every number is persistent (Conv = ∅). The reach mode on ∞ is recurrence where the orbit is eventually periodic (enters a cycle) and convergence to ∞ where it diverges (in the compactified topology). The convergent aspect and its recurrence-at-a-fixpoint mode are empty.

**Source:** `Asp-Strat` (R1.9.D3), `Mode` (R1.4.D1), `Mode-Comp` (R1.4.T1).

`∞_Col = ℕ⁺`; modes: recurrence (eventual ≈-cycle, SC-4) or convergence to `∞` (divergent orbits),
Col.6.T2. ∎

---

## Col.3 — Fibers (derived)

### Orbit-Trace Fibers
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.3.T1 | `Col-Fiber` | ≈_Col, ~tail | **Specialized** | ↪ |
**Synopsis:** Since there are no fixpoints, the convergent fiber is empty; the persistent fiber datum is tail-equivalence of the orbit (numbers whose forward orbits eventually merge). The parity observation drives the orbit trace.

**Source:** `Fiber` (R0.1.D2), `Tail-Eq` (R5.3.D2).

```
m ~tail n :⟺ ∃ i,j. T^i(m)=T^j(n)   (orbits eventually merge)
```
≃_Col (convergent fiber) is empty (Conv=∅); the persistent canonical datum is `[n]_~tail` (Col.6.T1). ∎

### PA-Bisim
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.3.T2 | `Col-Bisim` | ≈_Col | **Specialized** | ↪ |
**Synopsis:** Orbit-trace (parity itinerary) equivalence is a congruence preserved by T, refining the persistent canonical datum; PA-Bisim holds.

**Source:** PA-Bisim (R1.3.Ax1).

`m ≈_Col n :⟺` same parity itinerary after alignment; preserved by `T`; refines `~tail`. ∎

---

## Col.4 — Horizons (derived)

### Substrate Ramification Is Non-Uniform; Co-Horizons
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Col.4.R1 | `Col-Horiz` | H_S*, H_I*, H_O* | **Derived** | ≅∘ |
**Synopsis:** The WF horizons feed the empty convergent aspect, so classify nothing; the operative classification is the NWF co-horizons. At the substrate level the Collatz graph is non-uniformly ramified — `T⁻¹(k) = {2k} ∪ ({(k−1)/3} if it is an odd integer)`, so `|T⁻¹(k)| ∈ {1,2}` — but this concerns the empty WF aspect.

**Source:** `H_S` (R2.1.D1), `H_I` (R2.1.D2) over `μT_ρ = Conv_Col = ∅`; co-horizons R5.

`T⁻¹(k) = {2k} ∪ ({(k−1)/3} if (k−1)/3 ∈ ℕ⁺ odd)`: non-uniform ramification, but it feeds the empty
WF six-class; the operative co-horizons (`H_O*(n)=⊤ ⟺ CPD(n)=1`) live on ∞_Col (Col.5). ∎

---

## Col.5 — Classifications (derived)

### NWF Classification (C\* only; F\*/D\*/E\* empty)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.5.T1 | `Col-Class` | | **Specialized** | ↪ |
**Synopsis:** The WF six-class is empty (Conv = ∅). The NWF classification: eventually-cyclic numbers (period p ≥ 2) are class C\*; the period-1 classes D\*/E\*/F\* are empty (no fixpoints — Col.1.T3); divergent (aperiodic) numbers carry only the Tier-1 orbit type.

**Source:** `6-Part` (R2.2.T1) over `μT_ρ=∅`; NWF six-class R5.

**[uncond]** WF six-class **empty** (Conv=∅). **NWF:** every cycle has period ≥ 2 (no fixpoints, so no
period-1; the known {1,2,4} cycle has period 3), so eventually-cyclic ⟹ CPD ≥ 2 ⟹ **C\***; the CPD-1
classes (D\*/E\*/F\*) are **empty**; A\*/B\* empty (co-siblings exist via preimages, share CPD);
divergent ⟹ Tier-1 only. ∎

---

## Col.6 — Abstractions (derived; the conjecture lives here)

### Persistent Canonical Form CNF∞_Col
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.6.T1 | `Col-Abs` | CNF∞_Col, n_Col | **Specialized** | ↪ |
**Synopsis:** The persistent canonical form of a number is the tail class of its orbit — its eventual cycle (when bounded) or the divergence datum ∞ (when unbounded). The WF canonical form CNF is empty (Conv = ∅).

**Source:** `CNF∞-Def` (R2.3.D6), `n-Reach` (R2.3.D10); WF `CFix-NM` (R1.11.D1) (empty here).

```
CNF∞_Col(n) := [n]_~tail = the eventual cycle of n (or ∞ if the orbit diverges)
n_Col(n)    := depth to the recurrent cycle (when bounded)
```
**[uncond]** the known cycle `{1,2,4}` gives `CNF∞_Col(1) = [1-2-4]`, CPD 3. ∎

### Reach (PA-Reach), Scope Conditions, Orbit Types — and the Conjecture
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.6.T2 | `Col-SC` | SC-4; P-AP; Collatz | **Specialized** | ↪ |
**Synopsis:** In the compactified topology every orbit has a limit set: a finite cycle (eventually periodic, SC-4) or the point ∞ (divergent, non-SC-4). CRPT pins the Collatz conjecture to a single classification statement.

**Source:** PA-Reach (R1.3.Ax2); `SC-1..4` (R2.3.D2–D5); orbit types `OTC` (R5.2.D1); Col.0.D4.

**[uncond]** every orbit `(T^k(n))_k` has a non-empty ω-limit set in `ℕ⁺∪{∞}` (compactness): **bounded**
(enters a finite cycle, eventually periodic, SC-4, CPD = cycle length ≥ 2) or **unbounded** (`∞∈ω(n)`,
divergent, non-SC-4, Type AP).

**[conj] Collatz conjecture (CRPT form).** *Every* `n` is the bounded case with eventual cycle
`{1,2,4}` — i.e. Pers_Col is **uniformly Tier-2 (SC-4)** with **CPD 3** and the **single attractor**
`[1-2-4]`. Its failure modes are exactly the other CRPT options: a divergent (Type AP) orbit, or a
distinct cycle (different CPD). The classification is **complete** (every `n` is bounded-cyclic or
divergent); *which* holds for each `n` is the open content. ∎

---

## Col.7 — Observer & Analysis Layer (derived)

### Observer Triple; AOI = Arithmetic Symbolic Dynamics
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.7.D1 | `Col-Obs` | (PV_Col,HC_Col,AD_Col); OT,OS,OC | **Specialized** | ↪ |
**Synopsis:** The observer reads a number by its parity itinerary (the Collatz word), its NWF class, and — conditionally on reaching the cycle — a discounted stopping-time value. The AOI hierarchy is the symbolic dynamics of the Collatz orbit.

**Source:** `PV/HC/AD-Obs` (R3.1.D2–4); `CPD` (R3.5.D2); AOI `OT/OS/OC` (R5.1.D1–3).

```
OT(n) = parity word (T^k(n) mod 2)_k    OS(n) = asymptotic class frequencies (SC-4)   OC(n) = Borel rank of {OT(n)}
PV_{Col,c}(n) := c^{τ(n)}, τ(n)=total stopping time   [defined iff n reaches {1,2,4}]
AD_Col(n) := CNF∞_Col(n) (eventual cycle / ∞)
```
**[uncond]** `τ(n)` is defined on every `n` verified to reach 1 (all `n < 2.95×10²⁰`, Barina [2020]);
**[conj]** total iff the conjecture holds. ∎

---

## Col.8 — Objects (derived)

### Orbit Objects
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Col.8.D1 | `Col-Obj` | Q∞_Col, Sem(Col) | **Specialized** | ↪ |
**Synopsis:** The orbit tail-classes become the persistent objects — the cycles (and the divergence point ∞). The convergent object layer is empty (Conv = ∅).

**Source:** `Q∞` (R2.3.D8), `Sem` (R2.3.D9).

```
Q∞_Col := ℕ⁺/~tail   (eventual-cycle classes ∪ {divergence})    Sem(Col) = Q∞_Col   (Q=∅)
```
**[conj]** if the conjecture holds, `Q∞_Col` is the single class `[1-2-4]`. ∎

---

## Col.9 — Higher Substrate (derived)

### Reify(Col)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.9.T1 | `Col-Reify` | Reify(Col) | **Under review** | ↪ |
**Synopsis:** If the convergent quotient is the parity class set `Q_Col={0,1}`, the proposed core carrier is `Q_Col⁺`, the free semigroup of finite nonempty words. Core Reify has a well-founded word projection and fixed output profile; it does not inherit the base persistent dynamics or encode orbit cycles without a separate typed extension.

**Source:** `Reify-Def` (R6.5.D2), `Free-Sgp` (R6.4.D1), `Sem` (R2.3.D9). The parity quotient identification and any cycle-recording extension remain under review.

`Reify(Col) = Q_Col⁺` is the proposed finite-word carrier. `Q∞` and `Sem(Col)` are separate persistent-observer structures; they are not silently included in core Reify. ∎

---

## Col.10 — Closure (derived)

### Col ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.10.T1 | `Col-Model` | | **Specialized** | ↪ |
By Col.1.T1, Col is a CRPT instance with a consistent witnessed Pure-NWF profile; by Mod-Corr it is a
scope-aware model of `T_CRPT`. Hence **Col ⊧ T_CRPT**, a pure-NWF arithmetic model whose persistent
classification encodes a famous open problem. **Source:** `Mod-Corr` (R4.3.T1), `Σ_CRPT` (R4.3.D10). ∎

### Col as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.10.T2 | `Col-Faithful` | Φ_Col | **Novel** | ∅ |
**Synopsis:** The CRPT embedding of Col is faithful: Φ_Col (identity on ℕ⁺) is injective, structure-preserving, and structure-reflecting — the CRPT-derived constructs coincide with the classical Collatz-dynamics notions (orbit, eventual cycle, stopping time), and reflect exactly the orbit structure. CRPT founds nothing about Collatz; it embeds it faithfully and *locates* the open problem precisely.

**Source:** `Inst-Emb` (R4.2.D4), Sameness `Fiber-Unif` (Rω.8.T3); facts Col.1–Col.6.

*Novelty Note.* **Basis (credited):** `Inst-Emb` (R4.2.D4) + Col.1–Col.6. **New:** the faithful-embedding theorem for Col, with the conjecture located as a Tier-2/SC-4 universality statement. **Why it does not follow:** `Inst-Emb` is abstract; faithfulness here is proved from arithmetic dynamics.

*Proof.* Φ_Col is identity on `ℕ⁺` (injective). **Preserving (dictionary):** π = T; `Fix` = ∅;
`∞` = ℕ⁺; `CNF∞` = eventual cycle; orbit type = bounded/divergent — definitional, and Col ⊧ T_CRPT
(Col.10.T1). **Reflecting:** the orbit-trace equivalence is exactly ≈_Col; distinct eventual cycles ⟹
distinct CNF∞-classes — no orbit structure lost. Hence Φ_Col faithful (Sameness ↪). The accelerated
"shortcut" map `T'(n)=(3n+1)/2` (odd), `n/2` (even) is an aspect-restricted iso re-presentation (same
≈-cycles, `A-Iso` R4.2.D3). *Relativity:* faithful relative to the chosen map T and parity observation;
the shortcut/2-adic presentations give other faithful embeddings. ∎

### Self-Application via FRACTRAN Universality
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Col.10.T3 | `Col-Self` | | **Specialized** | ↪ |
**Synopsis:** The specific 3n+1 map does not internally encode its own dynamics, but the generalized-Collatz family it belongs to (Conway's FRACTRAN) is Turing-complete, so the family contains a universal member simulating every member — including itself. This also explains the conjecture's difficulty (orbit behaviour is undecidable for the general family).

**Source:** `Self-Model` (Rω.1.T1); Conway [1972, 1987] (FRACTRAN universality / undecidability).

The single map `T` is too rigid to self-encode internally. But Col is one member of the **generalized
Collatz / FRACTRAN** family (piecewise `n ↦ aᵢn + bᵢ` by residue), which is **Turing-complete**
(Conway): a universal member `U` simulates the orbit of any member `m` by a CRPT homomorphism
`Col_m ↪ Col_U` (Sameness ↪). The undecidability of orbit behaviour for the general family is the
meta-obstruction behind the open conjecture. ∎

---

## Col — Model-Profile Coverage (audit map)

| § | dimension | D/d | Collatz realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_Col, →_σ, 𝒯, LA | **D** | ℕ⁺; T; **Fix=NF=∅, d_Col≡⊥**; 𝒯_∞ compactified; ≈ orbit-trace |
| 1 | axiom profile | **D** | **Pure-NWF**; PA-FixNF vacuous; PA-NWF maximal |
| 2 | aspect × mode | d | Conv=∅, ∞=ℕ⁺; recurrence (cycle) / convergence (→∞) |
| 3 | fibers | d | orbit tail-classes; ≈ = orbit-trace |
| 4 | horizons | d | WF empty (Conv=∅); non-uniform substrate ramification; co-horizons by CPD |
| 5 | classifications | d | WF empty; NWF **C\*** (period≥2); F\*/D\*/E\* empty (no fixpoints) |
| 6 | abstractions + SC + types | d | CNF∞ = eventual cycle; **SC-4 ⟺ bounded orbit**; **Collatz ⟺ uniform Tier-2 CPD-3** |
| 7 | observer + AOI | d | parity word / stopping time; AOI = Collatz symbolic dynamics |
| 8 | objects | d | cycle classes (∪ divergence); Q empty |
| 9 | higher substrate | d | Reify(Col) = Q_Col⁺ proposed; fixed WF output profile (under audit) |
| 10 | closure | d | Col ⊧ T_CRPT; **faithful embedding Φ_Col**; shortcut A-Iso; FRACTRAN self-application |

**Summary.** The defining data `(ℕ⁺, T, Fix=NF=∅, 𝒯_∞, LA_Col)` makes Col a **Pure-NWF** CRPT instance;
the universal machinery yields its faithful structure — the empty convergent aspect, the all-persistent
bulk, the NWF class **C\*** (no fixpoints ⟹ no period-1 ⟹ F\*/D\*/E\* empty), and the eventual-cycle
canonical form. The load-bearing result is the **faithful embedding** Φ_Col (Col.10.T2). The
distinctive content: CRPT **locates the open Collatz conjecture** as "Pers is uniformly Tier-2 (SC-4)
with CPD 3 and attractor [1-2-4]" (Col.6.T2) — the spec complete, the mathematics open. CRPT makes no
foundational claim — only this faithful embedding.
