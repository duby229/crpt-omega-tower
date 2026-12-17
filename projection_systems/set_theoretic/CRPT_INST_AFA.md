> **Reification Fractal Port** | Projection System realization
>
> This file documents a domain-specific projection system realization.
> See RF_Conventions.md for the complete naming conventions.

---

# CRPT ω-Tower — Instance: Non-Well-Founded Sets (AFA, bisimulation collapse)

**Instance tag:** `AFA` · **Category:** set_theoretic · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

A **model specification** for the CRPT ω-Tower: Aczel's anti-foundation set theory, described in CRPT's
language, abstract and engine-neutral. **§AFA.0–AFA.1 are the defining data**; **§AFA.2–AFA.10 are the
derived structure**. The single claim is a proved **faithful embedding** (§AFA.10). Genesis = the
recursive-projection chain.

> **What AFA is, in CRPT terms (derived below).** A set is presented by an **accessible pointed graph**
> (apg) — a picture of its ∈-tree, possibly with cycles. The projection is **bisimulation collapse**:
> `π_AFA` merges bisimilar nodes toward the **minimal** apg. CRPT reads a **Pure-WF** instance (under
> collapse): `Fix = NF` = the minimal apgs = *the sets themselves*, `d_AFA` total and decidable
> (partition refinement). Two distinctive features make this the first instance where they are central:
> **PA-Bisim is the identity** — Aczel's anti-foundation axiom is exactly "bisimilar apgs denote equal
> sets," replacing extensionality — and **PA-CoInd is load-bearing** (the solution lemma = finality of
> the powerset coalgebra = existence of the canonical forms). The non-well-foundedness lives in the
> **objects** (cyclic minimal apgs like Ω = {Ω}), not the (terminating) dynamics. References:
> Aczel [1988], Barwise–Moss [1996], Rutten [2000].

---

## AFA.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies: the apgs, bisimulation collapse as the one-step
projection, the (total, decidable) convergence datum, the structural relation, the topology, the local
axioms (the anti-foundation identity condition).

### AFA Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.0.D1 | `AFA-U` | 𝒰_AFA | **Specialized** | ↪ |
**Synopsis:** The universe is the finite accessible pointed graphs (set-pictures): a graph with a distinguished root from which all nodes are reachable, edges read as ∈.

**Source:** Aczel [1988]; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

```
apg (G,v) : nodes = sets, edges n→m mean m∈n, root v reaches all     (finite apgs = HF* sets)
𝒰_AFA := { finite apgs } / iso        (large enough for Ω={Ω}, Quine atoms, finite ∈-cycles)
```

### The One-Step Projection π_AFA (bisimulation collapse)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.0.D2 | `AFA-π` | π_AFA, NF | **Specialized** | ↪ |
**Synopsis:** The projection merges the (canonically least) bisimilar pair of distinct nodes — one collapse step — and fixes bisimulation-minimal apgs. Iterating reaches the unique minimal apg, the canonical picture of the set.

**Source:** Aczel [1988]; partition-refinement minimization (Kanellakis–Smolka, Paige–Tarjan); specialized from `ρ_M` (R1.8.D1) / `π` of `ProjSys` (R0.1.D1).

```
(G,v) →_col (G',v') := merge one pair of distinct bisimilar nodes      π_AFA := the least such merge (or fix)
NF(→_col) := { bisimulation-minimal apgs : no two distinct bisimilar nodes }
π_AFA(G,v) := the least-pair collapse (non-minimal) ;  := (G,v) (minimal)
```
**C1–C3.** C1: a non-minimal apg steps (a collapse); a minimal apg is fixed/→_col-terminal. No non-NF
self-loop: collapse strictly lowers the node count, so `π_AFA(G)=G` only when minimal. C2: bisimilar
apgs collapse to isomorphic minimal apgs (partition refinement is bisimulation-canonical). C3: fixes
minimal apgs. Single-valued (least-pair choice).

### The Convergence Datum d_AFA (total and decidable)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.0.D3 | `AFA-d` | d_AFA, Fix(π_AFA) | **Specialized** | ↪ |
**Synopsis:** Collapse strictly reduces the (finite) node count, so the convergence datum is total and decidable; the fixpoints are the minimal apgs, which by anti-foundation are in bijection with the sets.

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1), `d_M` (R1.10.D2); partition refinement.

```
Fix(π_AFA) := { minimal apgs } ≅ { sets } (by anti-foundation, AFA.1.T3a)   (= NF — AFA.1.T3)
d_AFA(G,v) := |nodes(G)| − |nodes(minimal form)| ∈ ℕ      (TOTAL; decidable)
```
*Proof (totality + decidability).* Each →_col step merges two distinct nodes, strictly decreasing the
finite node count (a well-founded measure), so collapse terminates from **every** apg (`d_AFA` total);
partition refinement computes it (decidable). ∎

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.0.D4 | `AFA-σT` | →_∈, 𝒯_disc | **Specialized** | ↪ |
**Synopsis:** The structural relation is the ∈-edge relation (with cycles, e.g. Ω→Ω), containing the collapse step; the topology is discrete (no persistent orbits under collapse).

**Source:** specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1).

```
(G,v) →_∈ (G,m) := →_col ∨ m an ∈-child of a node of G      (∈-structure with cycles; →_col ⊆ →_∈)
𝒯_disc := discrete   (Pers_AFA = ∅ under collapse ⟹ PA-WN_top vacuous)
```

### Local Axioms — the Anti-Foundation Identity Condition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.0.D5 | `AFA-LA` | LA_AFA, IC_AFA | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the anti-foundation axiom (the universe is the final powerset coalgebra — every apg has a unique decoration) and bisimulation-as-identity (replacing ∈-extensionality + foundation). This is the analogue of IC_ZFC = extensionality, IC_HoTT = univalence.

**Source:** specialized from `LA_M` (R1.5.D2), `IC_M-LA_M` (R1.5.R4); Aczel [1988].

```
LA-AFA : every apg has a unique decoration (final powerset coalgebra)
IC_AFA : bisimilar ⟺ equal   (anti-foundation; the native ≈_AFA = ≃_AFA = bisimulation = identity)
```

> **Implementable core (summary of §AFA.0).** A model realizes AFA by `(apgs, π_AFA collapse, d_AFA, →_∈,
> 𝒯_disc, LA_AFA)`. On finite apgs all of these are exact computations (partition refinement); the full
> universe is the infinite extension.

---

## AFA.1 — Axiom Profile (what the defining data satisfies)

### AFA Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.T1 | `AFA-Profile` | Profile(AFA) | **Specialized** | ↪ |
**Synopsis:** Collapse satisfies the convergent axioms and PA-FixNF globally; the distinctive features are PA-Bisim = identity and PA-CoInd load-bearing. Persistent axioms vacuous under collapse.

**Source:** `Ax-Profile` (R1.5.D3), scopes `Ax-Scope` (R1.5.D1), `CRPT-Inst` (R1.5.D4).

| axiom | scope | the set-theory fact | proof |
|:---|:---|:---|:---|
| PA-WN | Global | collapse terminates (node count well-founded) | AFA.1.T2 |
| PA-Conf | Global | minimal apg unique up to iso (bisimulation quotient) | AFA.1.T2 |
| PA-FixNF | Global | Fix = minimal = NF | AFA.1.T3 |
| PA-Bisim | Global, = **IDENTITY** | anti-foundation: bisimilar ⟺ equal (strongest PA-Bisim) | AFA.1.T3a |
| PA-CoInd | Global, **LOAD-BEARING** | the solution lemma (finality of the powerset coalgebra) | AFA.1.T3b |
| PA-NWF | Scoped-vacuous | ∞_AFA = ∅ under collapse | AFA.1.T2 |
| PA-Prod | Global | each collapse step exposes the merged class | — |
| PA-Reach / PA-WN_top | vacuous | ∞ = ∅ | AFA.1.T2 |

**Profile type = Pure-WF (with PA-Bisim = identity, PA-CoInd central).** **CRPT-Inst:** `∅, Ω={Ω} ∈ 𝒰`;
witnessed (any minimal apg, e.g. Ω). ∎

### Collapse Terminates; Minimal apg Unique; Pure-WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.T2 | `AFA-WN` | | **Specialized** | ↪ |
**Synopsis:** Bisimulation collapse of a finite apg terminates (node count strictly decreases); the bisimulation-minimal apg is unique up to iso (so collapse is confluent); the persistent aspect is empty.

**Source:** PA-WN (R1.2.Ax1), PA-Conf (R1.2.Ax2), PA-NWF (R1.2.Ax4); bisimulation quotient canonicity.

*Proof.* **PA-WN:** each →_col merges two nodes, `|nodes|` strictly decreases in ℕ ⟹ termination ⟹
`d_AFA` total; `↓_AFA = 𝒰_AFA`, `∞_AFA = ∅` (pure-WF under collapse). **PA-Conf:** bisimilarity `≈` on
an apg is the largest bisimulation (an equivalence); the quotient `G/≈` is the unique minimal apg
bisimilar to `G` (partition refinement is confluent), so the minimal form is unique up to iso. ∎

#### AFA.1.T3a — PA-Bisim Is the Identity (anti-foundation)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.T3a | `AFA-BisimId` | ≈_AFA = (=) | **Specialized** | ↪ |
**Synopsis:** Bisimilarity coincides with set equality — the anti-foundation axiom. This is the maximal form of PA-Bisim: the bisimulation does not merely refine observable equivalence, it *is* the identity, replacing extensionality.

**Source:** PA-Bisim (R1.3.Ax1); Aczel [1988] AFA.

*Proof.* `(G,v) ≈_AFA (H,w) :⟺ v,w` bisimilar. AFA states the powerset functor's final coalgebra is the
universe of sets, so the unique decoration identifies bisimilar nodes: bisimilar apgs have equal
decorations, and equal sets have bisimilar pictures. Hence `≈_AFA = ` set equality `= ≃_AFA`: PA-Bisim
(`≈ ⟹ ≃`) holds maximally (≈ = ≃ = identity). ∎

#### AFA.1.T3b — PA-CoInd Is Load-Bearing (the solution lemma)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.T3b | `AFA-Solution` | | **Specialized** | ↪ |
**Synopsis:** Every apg (every system of set equations) has a unique decoration (solution) — the solution lemma. This guarantees the canonical forms exist at all, so PA-CoInd is non-vacuous and load-bearing here, unlike in the well-founded instances where it was empty.

**Source:** PA-CoInd (R1.3.Ax1); the Solution Lemma (Aczel [1988] §1.8, Barwise–Moss §6); finality Rutten [2000].

*Proof.* AFA states the powerset coalgebra is **final**: there is a unique coalgebra homomorphism
(decoration) from any apg (a P-coalgebra) into the universe (the final P-coalgebra). That homomorphism
is the canonical form (AFA.6.T1), unique by finality — the coinduction/corecursion principle. So
PA-CoInd is the engine producing the canonical sets: load-bearing, non-vacuous. ∎

### PA-FixNF Holds
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.T3 | `AFA-FixNF` | Fix = NF | **Specialized** | ↪ |
**Synopsis:** The fixpoints are exactly the minimal apgs, which are the normal forms; collapse terminates, so there are no non-NF self-loops and PA-FixNF holds. The non-well-founded sets (Ω = {Ω}) are among the fixpoints — cyclic minimal apgs.

**Source:** PA-FixNF (R1.2.Ax3); via AFA.1.T2.

*Proof.* A minimal apg has no bisimilar pair ⟹ `π_AFA` fixes it ⟹ →_col-terminal (NF); conversely a
fixpoint has no bisimilar pair, so is minimal. By AFA the minimal apgs biject with sets (AFA.1.T3a).
No non-NF self-loop (collapse strictly reduces nodes). The Quine atom `Ω={Ω}` is the single-node
∈-self-loop apg — already minimal, a **fixpoint/canonical set** whose non-well-foundedness lives in the
∈-edge, not the collapse. So `Fix=NF`. ∎

### Aspect Partition; the ∈-Unfold Alternative
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.T4 | `AFA-Asp` | ↓_AFA, ∞_AFA | **Specialized** | ↪ |
**Synopsis:** Under collapse the convergent aspect is everything and the persistent aspect is empty — the non-well-foundedness sits in the objects, not the dynamics. (An alternative projection — ∈-unfolding — would put cyclic sets in the persistent aspect; collapse is taken as primary, as it makes PA-Bisim's identity role central.)

**Source:** `Asp-Strat` (R1.9.D3).

`↓_AFA = 𝒰_AFA` (every apg collapses to its minimal form), `∞_AFA = ∅`. **Alternative (noted, not
pursued):** taking `π` = ∈-unfold gives a Mixed reading where cyclic sets (Ω) are persistent; both are
valid projection systems on the AFA substrate, the AFA analogue of the λ_lab/λ_raw choice — settled here in
favour of **collapse** (it makes the bisimulation-as-identity the centerpiece). ∎

---

## AFA.2 — Aspect × Mode (derived)

### Aspects and Modes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.2.T1 | `AFA-AspMode` | | **Specialized** | ↪ |
**Synopsis:** Convergent = everything (collapse terminates); persistent = empty; the only mode is recurrence (collapse reaches the minimal apg). The coinductive content lives in the *objects* (AFA.5.R1), not a persistent dynamics.

**Source:** `Asp-Strat` (R1.9.D3), `Mode` (R1.4.D1). ∎

---

## AFA.3 — Fibers (derived)

### Fibers = Bisimulation Classes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.3.T1 | `AFA-Fiber` | ≈_AFA = ≃_AFA | **Specialized** | ↪ |
**Synopsis:** The fibers are the bisimulation classes — and by anti-foundation these are exactly the sets. Bisimilarity, observable equivalence, and set identity all coincide, so the fiber structure is the universe of sets.

**Source:** `Fiber` (R0.1.D2) (total — collapse terminates); AFA.1.T3a.

`(G,v) ≃_AFA (H,w) :⟺ ` same minimal apg `:⟺ ` same set `:⟺ ` bisimilar `= ≈_AFA`. The fiber of an apg is
its bisimulation class = the set it denotes; ≃-classes ↔ the universe of sets. ∎

---

## AFA.4 — Horizons (derived)

### H_S, H_I, H_O
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.4.T1 | `AFA-Horiz` | H_S, H_I, H_O | **Specialized** | ↪ |
**Synopsis:** Many apgs collapse to the same minimal form (any redundant expansion of a set), so H_S = ⊤; H_I follows kernel d-uniformity (H_I = ⊤ ⟺ collapse-depth ≥ 2). Co-horizons empty (∞ = ∅).

**Source:** `H_S` (Hor.1.D1), `H_I` (Hor.1.D2), `H_O` (Hor.1.D4); `H_I-Dec` (Hor.1.C1).

*Proof.* Every minimal apg has non-minimal preimages (duplicate a node, add a bisimilar copy) ⟹ **H_S=⊤**
off trivial cases. **H_I:** `d≤1` ⟹ image minimal, kernel mixes depth 0 (the minimal apg) and 1 ⟹
H_I=⊥; `d=k≥2` ⟹ image non-minimal, uniform-depth preimages ⟹ H_I=⊤. **H_O:** `d=1`. ∎

---

## AFA.5 — Classifications (derived)

### Six-Class (E = the universe of sets, B, C); coinduction in the fixpoints
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.5.T1 | `AFA-6Class` | | **Specialized** | ↪ |
**Synopsis:** Minimal apgs (the sets, including the non-well-founded ones) are class E; collapse-depth-1 apgs B; depth-≥2 C. A, D, F empty; NWF six-class empty (∞ = ∅ under collapse). Class E *is* the universe of sets.

**Source:** `6-Part` (Hor.2.T1), `F=∅` (Hor.2.T2); NWF six-class R5 (empty).

| apg | d_AFA | Fix | H_S | H_I | class |
|:---|:---:|:---:|:---:|:---:|:---:|
| minimal (= a set, incl. Ω) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| collapse-depth 1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| collapse-depth ≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

H_S=⊤ empties A,D; F=∅; H_I by AFA.4.T1. **Class E = minimal apgs = the universe of sets** — the
canonical-form stratum *is* the set-theoretic universe, containing the non-well-founded sets (Ω, Quine
atoms, ∈-cycles) on equal footing with the well-founded ones. NWF six-class empty (collapse pure-WF). ∎

### AFA.5.R1 — Coinduction in the Objects, Not the Dynamics
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | AFA.5.R1 | `AFA-CoindObj` | | **Derived** | ≅∘ |
**Synopsis:** The coinductive content CRPT usually finds in the persistent aspect lives here in the convergent *fixpoints*: the non-well-founded sets are canonical forms produced by the solution lemma (PA-CoInd, AFA.1.T3b). The instance relocates "circularity" from the dynamics to the objects.

**Source:** AFA.1.T3b + AFA.1.T4 + R5 (persistent empty).

AOI/CNF∞/NWF classes are over `∞_AFA=∅`, hence empty; but the non-well-foundedness CRPT usually finds in
∞ is, in AFA, present in the **convergent fixpoints** (cyclic minimal apgs like Ω) — produced by the
coinductive solution lemma. The instance's signature: coinduction is central, but it builds the
*canonical forms*, not a persistent dynamics. ∎

---

## AFA.6 — Abstractions (derived)

### Canonical Form = the Decoration (the set)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.6.T1 | `AFA-Abs` | CNF_AFA | **Specialized** | ↪ |
**Synopsis:** The canonical form of an apg is its bisimulation-minimal form — the set it denotes (the decoration / final-coalgebra morphism). Total and unique. No persistent abstraction (∞ = ∅).

**Source:** `CFix-NM` (R1.11.D1), `CNF-Uniq` (R1.11.T2); the decoration AFA.1.T3b.

`CNF_AFA(G,v) := π_AFA^{d_AFA}(G,v) = ` the minimal apg `= decoration(v)`, total (AFA.1.T2), unique
(AFA.1.T2); the image is the universe of sets. CNF∞, SC-1..4, orbit types are over `∞_AFA=∅`, empty. ∎

---

## AFA.7 — Observer & Analysis Layer (derived)

### Observer Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.7.D1 | `AFA-Obs` | (PV_AFA, HC_AFA, AD_AFA) | **Specialized** | ↪ |
**Synopsis:** The observer reads an apg by a discounted collapse-length value, its six-class, and its denoted set (minimal apg); discernibility is bisimulation = set identity (the maximal coincidence). AOI empty (∞ = ∅).

**Source:** `PV/HC/AD-Obs` (Obs.1.D2–4), `Disc-Obs` (Obs.1.R3).

```
PV_{AFA,c}(G):=c^{d_AFA(G)}   HC_AFA(G):=class∈{E,B,C}   AD_AFA(G):=decoration(v) (the set)
discernibility = ≈_AFA = set identity (= bisimulation, AFA.1.T3a)   AOI: empty
```
The observer **computes set identity** — and by AFA.1.T3a this is bisimulation, the maximal-discernibility
coincidence. ∎

---

## AFA.8 — Objects (derived)

### The Universe of Sets
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.8.D1 | `AFA-Obj` | Q_AFA, Sem(AFA) | **Specialized** | ↪ |
**Synopsis:** The minimal apgs become the objects — the universe of (possibly non-well-founded) sets, the final powerset coalgebra. No persistent object layer.

**Source:** `Ab-Quot-28` (Geo.5.D1), `Sem` (Hor.3.D9); finality Aczel [1988], Rutten [2000].

`Q_AFA := 𝒰_AFA/≈_AFA = ` the universe of sets `V_AFA`; `Sem(AFA) = Q_AFA` (`Q∞=∅`). The objects are the
sets, the final coalgebra of the powerset functor — including the non-well-founded ones. ∎

---

## AFA.9 — Higher Substrate (derived)

### Reify(AFA): Collapse = the Decoration
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.9.T1 | `AFA-Reify` | Reify(AFA), Collapse(AFA) | **Specialized** | ↪ |
**Synopsis:** Reifying AFA builds the free monoidal algebra over the canonical sets; Collapse(AFA) is the discrete instance of the universe of sets, with collapse map = the decoration (bisimulation collapse). As pure-WF, AFA sits at the reflector base, its Collapse being literally the set-theoretic collapse.

**Source:** `Reify-Def` (Geo.5.D2), `FMA-WF` (Geo.4.L1), `Reify⊣Coll` (Geo.2.T4), `Collapse` (Geo.1).

`Reify(AFA)=FMA(Q_AFA)` over the sets; `Collapse(AFA)` discrete on `V_AFA`, with `κ = ` the
bisimulation-collapse decoration — the tower's Collapse coincides with the instance's projection (as for
localization, Loc.9). AFA is at the pure-WF base. ∎

---

## AFA.10 — Closure (derived)

### AFA ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.10.T1 | `AFA-Model` | | **Specialized** | ↪ |
By AFA.1.T1, AFA is a projection system with a consistent witnessed Pure-WF profile (PA-Bisim = identity,
PA-CoInd load-bearing); by Mod-Corr it is a scope-aware model of `T_CRPT`. Hence **AFA ⊧ T_CRPT**, the
set-theoretic model whose identity criterion is bisimulation. **Source:** `Mod-Corr` (Alg.3.T1),
`Σ_CRPT` (Alg.3.D10). ∎

### AFA as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.10.T2 | `AFA-Faithful` | Φ_AFA | **Novel** | ∅ |
**Synopsis:** The CRPT embedding of AFA is faithful: Φ_AFA is injective, structure-preserving, and structure-reflecting — the CRPT-derived constructs coincide with the set-theoretic notions (minimal apg, decoration, bisimulation = equality), and reflect exactly set identity. CRPT founds nothing about AFA; it embeds it faithfully.

**Source:** `Inst-Emb` (Alg.2.D4), `Iso-Sat` (Alg.2.T7), Sameness `Fiber-Unif` (Rω.8.T3); facts AFA.1–AFA.6.

*Novelty Note.* **Basis (credited):** `Inst-Emb` (Alg.2.D4) + AFA.1–AFA.6. **New:** the faithful-embedding theorem for AFA, with PA-Bisim = identity and PA-CoInd load-bearing. **Why it does not follow:** `Inst-Emb` is abstract; faithfulness here is proved from anti-foundation and the solution lemma.

*Proof.* Φ_AFA is identity on `𝒰_AFA` (injective on apgs). **Preserving (dictionary):** π = collapse;
`Fix`=minimal=NF; `CNF`=decoration; `≈`=`≃`=bisimulation=set identity (AFA.1.T3a); `↓`=𝒰, `∞`=∅;
fibers = bisimulation classes = sets — definitional/cited, and AFA⊧T_CRPT (AFA.10.T1). **Reflecting:**
distinct sets ⟹ distinct minimal apgs ⟹ distinct fibers; bisimulation *is* set identity by definition —
no structure lost. Hence Φ_AFA faithful (Sameness ↪); since `↓_AFA=𝒰`, a **saturated isomorphism** onto
the (whole) structure (`Iso-Sat`). *Relativity:* faithful relative to the collapse projection; the
∈-unfold projection gives a different (Mixed) faithful embedding (AFA.1.T4). ∎

### Instance Algebra and Self-Application (universe = final coalgebra)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.10.T3 | `AFA-Self` | | **Specialized** | ↪ |
**Synopsis:** Well-founded ZFC sets embed as the sub-instance of acyclic apgs, so AFA is the coinductive companion of the well-founded set instance; and the universe is itself the final coalgebra of the powerset functor — a set-picture whose decoration is the universe, the maximal self-application, internal precisely because non-well-foundedness lets the universe name its own circularity.

**Source:** algebra Alg.1/Alg.2; `Inst-Emb` (Alg.2.D4); self-application `Self-Model` (Rω.1.T1); finality Aczel [1988], Rutten [2000].

**Algebra:** the well-founded sets (acyclic apgs) form a sub-instance (closed under collapse) — AFA is
the coinductive companion of well-founded ZFC, adjoining the cyclic canonical forms (the final
P-coalgebra extends the least-fixpoint well-founded universe). **Self-application:** the universe
`(V_AFA, ∈)` is the **final coalgebra** of `P`; any apg maps uniquely into it (AFA.1.T3b), and in
particular `V_AFA`'s own membership structure maps into `V_AFA` — a faithful self-embedding (Sameness ↪).
The non-well-founded sets make this self-application **internal** (the universe names its own
circularity, Ω={Ω}), where well-founded ZFC's self-model is external. ∎

---

## AFA — Model-Profile Coverage (audit map)

| § | dimension | D/d | AFA realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_AFA, →_∈, 𝒯, LA | **D** | apgs; **π = bisimulation collapse**; d_AFA total & decidable; **IC = anti-foundation (bisim = identity)** |
| 1 | axiom profile | **D** | **Pure-WF**; **PA-Bisim = identity**; **PA-CoInd load-bearing** (solution lemma) |
| 2 | aspect × mode | d | ↓ = all, ∞ = ∅ (NWF in the objects, not the dynamics); recurrence |
| 3 | fibers | d | bisimulation classes = the sets |
| 4 | horizons | d | H_S=⊤; H_I=⊤⟺depth≥2 |
| 5 | classifications | d | WF **E = universe of sets** (incl. Ω={Ω}), B, C; NWF empty; coinduction in the fixpoints (AFA.5.R1) |
| 6 | abstractions | d | CNF = decoration (the set); SC/types empty |
| 7 | observer + AOI | d | computes set identity (= bisimulation); AOI empty |
| 8 | objects | d | the universe of sets V_AFA (final P-coalgebra) |
| 9 | higher substrate | d | Reify(AFA); Collapse = the decoration |
| 10 | closure | d | AFA ⊧ T_CRPT; **faithful embedding Φ_AFA (iso/saturated)**; WF-ZFC sub-instance; universe = final coalgebra |

**Summary.** The defining data `(apgs, π_AFA = bisimulation collapse, d_AFA total+decidable, →_∈,
𝒯_disc, LA_AFA = anti-foundation)` makes AFA a **Pure-WF** projection system (under collapse); the universal
machinery yields its faithful structure — class **E = the universe of sets** (including the
non-well-founded ones), the persistent half empty, CNF = the decoration. The load-bearing result is the
**faithful embedding** Φ_AFA (AFA.10.T2), a saturated isomorphism. The distinctive CRPT content:
**PA-Bisim is the identity** (anti-foundation, replacing extensionality) and **PA-CoInd is load-bearing**
(the solution lemma) — the first instance where both are central — and non-well-foundedness lives in the
**objects** (cyclic canonical forms), not the dynamics. CRPT makes no foundational claim — only this
faithful embedding.
