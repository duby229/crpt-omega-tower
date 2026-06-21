# CRPT ω-Tower — Instance: Non-Well-Founded Sets (AFA, bisimulation collapse)

**Instance tag:** `AFA` · **Category:** set_theoretic · **File:** `instances/set_theoretic/CRPT_INST_AFA.md`

Aczel's anti-foundation set theory, realized as a CRPT instance — a **full ω-tower** in rank/label
order, CRPT genuinely applied. Labels `AFA.r.s.kn` ↔ `Rr.s.kn`; `Source` lines cite the universal
construct (hyperlinked into `../../CRPT_OMEGA_TOWER_R*.md`). "Model" only at R4. References:
Aczel [1988] *Non-Well-Founded Sets*; Barwise–Moss [1996] *Vicious Circles*; Rutten [2000]
(universal coalgebra).

> **Headline structure (CRPT applied).** A set is presented by an **accessible pointed graph** (apg) —
> a picture of its ∈-membership tree, possibly with cycles. CRPT reads the projection as
> **bisimulation collapse**: ρ_AFA merges bisimilar nodes, driving an apg toward its
> **bisimulation-minimal** form. The fixpoints/normal forms are the minimal apgs — *the sets
> themselves* — and **Aczel's anti-foundation axiom is exactly the statement that bisimulation is
> identity**: bisimilar apgs denote equal sets. So in AFA, **PA-Bisim is the identity criterion**
> (the strongest possible — it *replaces* extensionality), and **PA-CoInd is load-bearing** (the
> solution lemma = finality of the powerset coalgebra = existence of canonical forms), unlike the
> instances where it was vacuous. Canonical forms include genuinely **coinductive sets** such as
> Ω = {Ω} (one node, one ∈-self-loop). Under collapse the instance is **pure-WF** (collapse
> terminates), with the non-well-foundedness residing in the *objects* (cyclic ∈), not the dynamics.

---

## AFA.0 — Projection-System Layer

### AFA.0.1.D1 — The Collapse Projection System
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.0.1.D1 | `AFA-ProjSys` | (𝒰_AFA, ρ_AFA) | **Specialized** | ↪ |
**Synopsis:** The carrier is the accessible pointed graphs (set pictures); the projection is bisimulation collapse, merging indiscernible nodes. Each apg projects toward its unique minimal representative — the canonical picture of the set it denotes.

**Source:** Specialized from [`ProjSys` (R0.1.D1)](../../CRPT_OMEGA_TOWER_R0.md); carrier 𝒰_AFA := finite apgs, map ρ_AFA ([AFA.1.8.D1](#afa18d1--bisimulation-collapse-as-projection-operator-ρ_afa)).

```
apg = (G, v) : a graph G with a distinguished node v from which all nodes are reachable
              (nodes = sets, edges n → m mean "m ∈ n"; the apg pictures the set = decoration of v)
𝒰_AFA := { finite apgs } / iso ;  ρ_AFA := one bisimulation-collapse step  (AFA.1.8.D1)
```
*(Finite apgs = the hereditarily-finite non-well-founded sets HF\* — closed under the anti-foundation
construction, and large enough to contain Ω = {Ω}, the Quine atoms, and all finite ∈-cycles.)*

### AFA.0.1.D2 — Fiber, Bisimulation, and the Anti-Foundation Identity
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.0.1.D2 | `AFA-Bisim` | ≈_AFA = ≃_AFA | **Specialized** | ↪ |
**Synopsis:** Two apgs are bisimilar iff they have the same unfolding tree; the anti-foundation axiom states that bisimilar apgs denote the same set. So here bisimulation, observable equivalence, and set identity all coincide — AFA is the instance where PA-Bisim is the identity.

**Source:** Specialized from [`Fiber` (R0.1.D2)](../../CRPT_OMEGA_TOWER_R0.md) + [PA-Bisim (R1.3.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); Aczel's AFA = "the powerset functor's final coalgebra" (Aczel [1988] Thm 6.x; Rutten [2000]).

```
(G,v) ≈_AFA (H,w)  :⟺  v and w are bisimilar (the largest bisimulation on G ⊔ H relates them)
AFA (anti-foundation):  (G,v) ≈_AFA (H,w)  ⟺  decoration(v) = decoration(w)   (bisimulation = identity)
```
Thus ≈_AFA = ≃_AFA = set equality: **the bisimulation IS the identity condition** (IC_AFA, AFA.1.5.D2).
This is the defining structural feature, replacing extensionality with finality.

### AFA.0.2.D1 — Aspects: Pure-WF (Collapse Terminates)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.0.2.D1 | `AFA-Asp` | Conv_AFA, Pers_AFA | **Specialized** | ↪ |
**Synopsis:** Collapse strictly reduces the node count of a finite apg, so every apg reaches its minimal form in finitely many steps: the convergent aspect is everything and the persistent aspect is empty. The non-well-foundedness lives in the cyclic objects, not in the (terminating) collapse dynamics.

**Source:** Specialized from [`Asp-Strat` (R1.9.D3)](../../CRPT_OMEGA_TOWER_R1.md).

Conv_AFA = 𝒰_AFA (every finite apg collapses to its minimal form, AFA.1.2.T1); Pers_AFA = ∅.

*Proof.* A collapse step merges two distinct bisimilar nodes, strictly decreasing the (finite) node
count; the count is a well-founded measure, so collapse terminates at a minimal apg (no two distinct
bisimilar nodes). ∎

*Alternative projection (noted, not pursued).* Taking ρ to be **∈-unfolding** (expand one level) instead
of collapse gives a *Mixed* reading where cyclic sets (Ω) are persistent; both are valid CRPT instances
on the AFA substrate. We take **collapse** as primary — it is the genuine "erase indiscernible structure"
projection, and it makes PA-Bisim's identity role the centerpiece. (This is the AFA analogue of the
λ_lab/λ_raw choice, settled here in favour of collapse.)

---

## AFA.1 — Substrate, Axioms, Operator, Canonical Form

### AFA.1.1.D1 — The AFA Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.1.1.D1 | `AFA-Sub` | (𝒰_AFA, →_col, →_∈, 𝒯_disc) | **Specialized** | ↪ |
**Synopsis:** The substrate is the apgs with bisimulation-collapse as projection axis, the ∈-edge relation as structural axis, and the discrete topology (no persistent orbits under collapse).

**Source:** Specialized from [`Sub` (R1.1.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
(G,v) →_col (G',v')  :⟺  G' = G with one bisimilar pair of nodes merged   (one collapse step)
(G,v) →_∈ (G,m)      :⟺  →_col  ∨  m is an ∈-child of a node of G          (∈-structure; →_col ⊆ →_∈)
𝒯_disc               := discrete (Pers = ∅, PA-WN_top vacuous)
```
The structural axis →_∈ carries the membership graph (with cycles, e.g. Ω → Ω); the projection axis
→_col is the collapse. →_col ⊆ →_∈.

### AFA.1.8.D1 — Bisimulation Collapse as Projection Operator ρ_AFA
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.1.8.D1 | `AFA-ρ` | ρ_AFA | **Specialized** | ↪ |
**Synopsis:** ρ_AFA performs one deterministic collapse step — merge the (canonically-chosen) least bisimilar pair — and fixes minimal apgs. Iterating reaches the unique bisimulation-minimal apg, the canonical picture of the set.

**Source:** Specialized from [`ρ_M` (R1.8.D1)](../../CRPT_OMEGA_TOWER_R1.md); the partition-refinement / bisimulation-minimization algorithm (Kanellakis–Smolka, Paige–Tarjan).

```
ρ_AFA(G,v) := merge the least (in a fixed node order) bisimilar pair of distinct nodes, if any
ρ_AFA(G,v) := (G,v)  if (G,v) is bisimulation-minimal (no two distinct bisimilar nodes)
```
**C1–C3.** C1: a non-minimal apg steps (a collapse); a minimal apg is fixed (and →_col-terminal). No
non-NF self-loop: collapse strictly lowers node count, so ρ(G)=G only when minimal. C2: bisimilar
apgs collapse to isomorphic minimal apgs — ρ respects ≈_AFA (the partition refinement is
bisimulation-canonical). C3: fixes minimal apgs. Single-valued (least-pair choice). ✓

### AFA.1.8.D3 — Fixpoints = Minimal apgs = Sets
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.8.D3 | `AFA-Fix` | Fix(ρ_AFA) | **Specialized** | ↪ |
**Synopsis:** The fixpoints are exactly the bisimulation-minimal apgs, which are the normal forms — and by anti-foundation these are in bijection with the sets. PA-FixNF holds (collapse terminates). The non-well-founded sets (e.g. Ω = {Ω}) are among the fixpoints.

**Source:** Specialized from [`Fix` (R1.8.D3)](../../CRPT_OMEGA_TOWER_R1.md) + [`Fix=NF` (R1.8.T2)](../../CRPT_OMEGA_TOWER_R1.md); profiled meaning [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

Fix(ρ_AFA) = NF(→_col) = { bisimulation-minimal apgs } ≅ { sets } (anti-foundation).

*Proof.* Minimal apg ⟹ no bisimilar pair ⟹ ρ fixes it ⟹ →_col-terminal (NF). Conversely a fixpoint has
no bisimilar pair (else collapse steps), so is minimal. By AFA the minimal apgs biject with sets
(unique decoration). PA-FixNF: no self-loop, since collapse strictly reduces nodes. The Quine atom
Ω = {Ω} is the single-node ∈-self-loop apg — already minimal, hence a **fixpoint / canonical set**
(its non-well-foundedness is in the ∈-edge, not in the collapse). ∎

### AFA.1.2.D1 — AFA Axiom Profile (Pure-WF; PA-Bisim = Identity; PA-CoInd Central)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.1.2.D1 | `AFA-Profile` | Profile(AFA) | **Specialized** | ↪ |
**Synopsis:** Collapse satisfies the convergent axioms and PA-FixNF globally; the distinctive features are that PA-Bisim is the identity and PA-CoInd is non-vacuous and load-bearing (it guarantees canonical forms exist). Persistent axioms are vacuous under collapse.

**Source:** Specialized from [`Ax-Profile` (R1.5.D3)](../../CRPT_OMEGA_TOWER_R1.md), scopes [`Ax-Scope` (R1.5.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
Profile(AFA) = ( PA-Profile_AFA , LA_AFA )
  PA-WN     Global          — collapse terminates (node count well-founded)            (AFA.1.2.T1)
  PA-Conf   Global          — minimal apg unique up to iso (Church–Rosser of collapse) (AFA.1.2.T2)
  PA-FixNF  Global          — Fix = minimal = NF                                         (AFA.1.8.D3)
  PA-Bisim  Global, = IDENTITY — anti-foundation: bisimilar ⟺ equal (strongest PA-Bisim)(AFA.1.3.T1)
  PA-CoInd  Global, LOAD-BEARING — solution lemma: every apg has a (unique) decoration  (AFA.1.3.T2)
  PA-NWF    Scoped-vacuous  — Pers = ∅ under collapse (NWF is in the objects)
  PA-Prod   Global          — each collapse step exposes the merged node's class
  PA-Reach  Scoped-vacuous  — ∞ = ∅
  PA-WN_top Vacuous         — ∞ = ∅
LA_AFA = { LA-AFA (anti-foundation) , IC_AFA = bisimulation }
```

### AFA.1.2.T1 — PA-WN: Collapse Terminates
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.2.T1 | `AFA-WN` | | **Specialized** | ↪ |
**Synopsis:** Bisimulation collapse of a finite apg terminates, since each step strictly reduces the node count; the derivation height is the number of redundant (bisimilar-duplicate) nodes.

**Source:** Specialized from [PA-WN (R1.2.Ax1)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* Each →_col step merges two distinct nodes into one, strictly decreasing |nodes| ∈ ℕ; ℕ is
well-founded, so collapse terminates. d_AFA(G,v) = |nodes(G)| − |nodes(minimal form)|. PA-WN Global. ∎

### AFA.1.2.T2 — PA-Conf: Uniqueness of the Minimal apg
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.2.T2 | `AFA-Conf` | | **Specialized** | ↪ |
**Synopsis:** The bisimulation-minimal apg is unique up to isomorphism, so collapse is confluent: any two collapse sequences from an apg reach the same minimal form.

**Source:** Specialized from [PA-Conf (R1.2.Ax2)](../../CRPT_OMEGA_TOWER_R1.md); uniqueness of the bisimulation quotient (the largest bisimulation is an equivalence; quotient is canonical).

*Proof.* Bisimilarity ≈ on an apg is the largest bisimulation, an equivalence; the quotient G/≈ is the
unique minimal apg bisimilar to G (any collapse order computes this quotient — partition refinement is
confluent). Hence the minimal form is unique up to iso; →_col is confluent. ∎

### AFA.1.3.T1 — PA-Bisim Is the Identity (Anti-Foundation)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.3.T1 | `AFA-BisimId` | | **Specialized** | ↪ |
**Synopsis:** In AFA, bisimilarity coincides with set equality — the anti-foundation axiom. This is the maximal form of PA-Bisim: the bisimulation does not merely refine observable equivalence, it *is* the identity. It is the structural heart distinguishing AFA from well-founded set theory.

**Source:** Specialized from [PA-Bisim (R1.3.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); Aczel [1988] AFA.

≈_AFA = (=) on sets: bisimilar apgs decorate to the same set, and equal sets have bisimilar pictures.

*Proof.* (⇐) equal sets have the same canonical apg, trivially bisimilar. (⇒) the anti-foundation
axiom: the powerset functor's final coalgebra exists and is the universe of sets, so the unique
homomorphism (decoration) identifies bisimilar nodes — bisimilar apgs have equal decorations.
Hence ≈_AFA = set equality. PA-Bisim (≈ ⟹ ≃) holds maximally: ≈ = ≃ = identity. ∎

### AFA.1.3.T2 — PA-CoInd Is Load-Bearing (The Solution Lemma)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.3.T2 | `AFA-Solution` | | **Specialized** | ↪ |
**Synopsis:** The coinduction principle here is the solution lemma: every system of set equations (every apg) has a unique solution (decoration). This is what guarantees the canonical forms exist at all — so PA-CoInd is non-vacuous and load-bearing in AFA, unlike in the well-founded instances where it was empty.

**Source:** Specialized from [PA-CoInd (R1.3.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); the Solution Lemma (Aczel [1988] §1.8, Barwise–Moss §6).

Every apg (G, v) has a unique decoration d: nodes(G) → sets with d(n) = { d(m) : n → m }; in
particular every "system of equations" x_i = { x_j : j ∈ E_i } has a unique solution.

*Proof.* AFA states the powerset coalgebra is **final**: there is a unique coalgebra homomorphism from
any apg (a P-coalgebra) into the universe (the final P-coalgebra). That homomorphism is the decoration,
unique by finality — this is the coinduction/corecursion principle. So PA-CoInd (greatest-fixpoint /
finality reasoning) is exactly the engine producing canonical sets: load-bearing, non-vacuous. ∎

### AFA.1.5.D2 — Instance-Local Axioms LA_AFA
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.1.5.D2 | `AFA-LA` | LA_AFA | **Specialized** | ↪ |
**Synopsis:** The local data are the anti-foundation axiom (defining the substrate as the final powerset coalgebra) and bisimulation-as-identity — the AFA analogue of extensionality (the IC of well-founded ZFC).

**Source:** Specialized from [`LA_M` (R1.5.D2)](../../CRPT_OMEGA_TOWER_R1.md); IC analogue [`IC_M-LA_M` (R1.5.R4)](../../CRPT_OMEGA_TOWER_R1.md) (cf. IC_ZFC = extensionality, IC_HoTT = univalence; here IC_AFA = bisimulation).

```
LA-AFA : every apg has a unique decoration (final powerset coalgebra)
IC_AFA : bisimilar ⟺ equal (anti-foundation; replaces ∈-extensionality + foundation)
```

### AFA.1.5.D3 — CRPT-Instance Certificate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.5.D3 | `AFA-Inst` | | **Specialized** | ↪ |
**Synopsis:** AFA is a CRPT instance: non-trivial, with a consistent witnessed pure-WF profile (PA-Bisim = identity, PA-CoInd load-bearing).

**Source:** Specialized from [`CRPT-Inst` (R1.5.D4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* (1) Non-trivial: ∅, Ω = {Ω} ∈ 𝒰_AFA. (2) Consistent: AFA.1.2.T1/T2 + AFA.1.3.T1/T2 + PA-FixNF
jointly hold; persistent axioms vacuous. (3) Witness: any minimal apg (e.g. Ω) is a fixpoint witnessing
the WF aspect; non-minimal apgs witness positive depth. ∎

### AFA.1.11.T1 — CNF_AFA: The Set Denoted
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.1.11.T1 | `AFA-CNF` | CNF_AFA | **Specialized** | ↪ |
**Synopsis:** The canonical form of an apg is its bisimulation-minimal form — the set it denotes. The canonical-form map is total, and its image is the universe of (possibly non-well-founded) sets.

**Source:** Specialized from [`CFix-NM` (R1.11.D1)](../../CRPT_OMEGA_TOWER_R1.md) + [`CNF-Uniq` (R1.11.T2)](../../CRPT_OMEGA_TOWER_R1.md).

CNF_AFA(G,v) := ρ_AFA^{d_AFA}(G,v) = the minimal apg = decoration(v), total (AFA.1.2.T1), unique
(AFA.1.2.T2). The image is the universe of sets; CNF_AFA is the decoration map (the final-coalgebra
morphism, AFA.1.3.T2). ∎

---

## AFA.2 — Horizons and the Six-Class Partition

### AFA.2.1.T1 — Horizons (Kernel d-Uniformity)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.2.1.T1 | `AFA-Horiz` | | **Specialized** | ↪ |
**Synopsis:** Many apgs collapse to the same minimal form (any redundant expansion of a set), so H_S = ⊤; and H_I follows the universal kernel d-uniformity law, giving H_I = ⊤ at collapse-depth ≥ 2.

**Source:** Specialized from [`H_S` (R2.1.D1)](../../CRPT_OMEGA_TOWER_R2.md) + [`H_I` (R2.1.D2)](../../CRPT_OMEGA_TOWER_R2.md), decided by [`H_I-Dec` (R2.1.C1)](../../CRPT_OMEGA_TOWER_R2.md).

Every minimal apg has many non-minimal pre-images (duplicate a node, add a bisimilar copy), so
**H_S = ⊤** off the trivial cases; and **H_I = ⊤ ⟺ d_AFA ≥ 2** by the kernel argument of
[`Λ.2.1.T2`](../computational/CRPT_INST_LAMBDA.md): the kernel of a minimal image contains the depth-0
minimal apg alongside depth-1 pre-images (mixed ⇒ H_I = ⊥ at depth ≤ 1); a non-minimal image has
uniform-depth pre-images (H_I = ⊤ at depth ≥ 2). ∎

### AFA.2.2.T1 — Six-Class Partition (E/B/C)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.2.2.T1 | `AFA-6Part` | | **Specialized** | ↪ |
**Synopsis:** Minimal apgs (the sets, including the non-well-founded ones) are class E; collapse-depth-1 apgs are B; depth-≥2 are C. A, D, F empty. Class E is canonically the universe of sets.

**Source:** Specialized from [`6-Part` (R2.2.T1)](../../CRPT_OMEGA_TOWER_R2.md); F empty by [`F=∅` (R2.2.T2)](../../CRPT_OMEGA_TOWER_R2.md).

| apg | d_AFA | Q1 (Fix) | H_S | H_I | Class |
|:---|:---:|:---:|:---:|:---:|:---:|
| minimal (= a set, incl. Ω) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| collapse-depth 1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| collapse-depth ≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

*Proof.* As AFA.2.1.T1 + the universal six-class; H_S = ⊤ empties A, D; F empty by F=∅. **Class E = the
minimal apgs = the universe of sets** — the canonical-form stratum *is* the set-theoretic universe, and
notably contains the non-well-founded sets (Ω, Quine atoms, ∈-cycles) on equal footing with the
well-founded ones. NWF six-class (R5) empty (Pers = ∅ under collapse). ∎

---

## AFA.3 — Observer

### AFA.3.1.D1 — The AFA Observable Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.3.1.D1 | `AFA-Obs` | (PV_AFA, HC_AFA, AD_AFA) | **Specialized** | ↪ |
**Synopsis:** The observer reads an apg via a discounted collapse-length value, its six-class, and its denoted set (minimal apg / unfolding tree). The observer is complete for set identity: two apgs are indistinguishable iff bisimilar iff equal as sets.

**Source:** Specialized from [`PV-Obs` (R3.1.D2)](../../CRPT_OMEGA_TOWER_R3.md), [`HC-Obs` (R3.1.D3)](../../CRPT_OMEGA_TOWER_R3.md), [`AD-Obs` (R3.1.D4)](../../CRPT_OMEGA_TOWER_R3.md).

```
PV_{AFA,c}(G) := c^{d_AFA(G)}    HC_AFA(G) := class ∈ {E,B,C}    AD_AFA(G) := decoration(v) (the set)
```
Discernibility ([`Disc-Obs` R3.1.R3](../../CRPT_OMEGA_TOWER_R3.md)) = ≈_AFA = set equality: the observer
computes set identity, and by AFA.1.3.T1 this is bisimulation — the maximal-discernibility coincidence.

---

## AFA.4 — Instance Algebra and Model Correspondence

### AFA.4.2.T1 — Faithful Embedding; the Final Coalgebra
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.4.2.T1 | `AFA-Emb` | | **Specialized** | ↪ |
**Synopsis:** AFA instantiates the universal framework as a faithful embedding, and well-founded ZFC sets embed into it as the sub-instance of acyclic apgs — so AFA is the coinductive completion of the well-founded set instance.

**Source:** Specialized from [`Inst-Emb` (R4.2.D4)](../../CRPT_OMEGA_TOWER_R4.md); [`CRPT-Inst-18` (R4.1.D1)](../../CRPT_OMEGA_TOWER_R4.md).

The vocabulary maps ρ ↦ collapse, Fix ↦ minimal apgs, ≈ ↦ bisimulation = identity faithfully (↪). The
well-founded sets (acyclic apgs) form a sub-instance (closed under collapse); AFA adjoins the cyclic
canonical forms (the final P-coalgebra extends the initial/least-fixpoint well-founded universe). AFA is
the coinductive companion of the well-founded ZFC instance in `Inst_CRPT`.

### AFA.4.3.T1 — Model Correspondence: AFA ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.4.3.T1 | `AFA-Model` | | **Specialized** | ↪ |
**Synopsis:** AFA is a model of the CRPT theory under its pure-WF profile (with PA-Bisim = identity, PA-CoInd load-bearing); here only is it called a model. It is the set-theoretic model whose identity criterion is bisimulation.

**Source:** Specialized from [`Mod-Corr` (R4.3.T1)](../../CRPT_OMEGA_TOWER_R4.md) over [`Σ_CRPT` (R4.3.D10)](../../CRPT_OMEGA_TOWER_R4.md).

*Proof.* AFA.1.5.D3 + Mod-Corr: the Σ_CRPT-structure on apgs satisfies the convergent axioms globally
(PA-Conf via quotient uniqueness, PA-Bisim as identity, PA-CoInd as the solution lemma) and the
persistent ones vacuously. Hence AFA ⊧ T_CRPT, a pure-WF model with bisimulation identity. ∎

---

## AFA.5 — Persistent Invariants (Empty under Collapse; Coinduction in the Objects)

### AFA.5.1.R1 — Persistent Rank Empty; the Coinductive Content Is in the Fixpoints
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | AFA.5.1.R1 | `AFA-NoPers` | | **Derived** | ≅∘ |
**Synopsis:** Under the collapse projection the persistent aspect is empty, so the R5 layer (AOI, NWF classes, CPD, tiers) is vacuous — yet the coinductive content that R5 usually carries lives here in the *fixpoints*: the non-well-founded sets are canonical forms whose existence is guaranteed by PA-CoInd (the solution lemma). The instance relocates "persistence" from the dynamics to the objects.

**Source:** Derived from AFA.0.2.D1 (Pers = ∅) + AFA.1.3.T2 (PA-CoInd load-bearing) + R5.

AOI_AFA, CNF∞_AFA, CPD_AFA, and the NWF classes are defined over Pers_AFA = ∅, hence empty. But the
non-well-foundedness CRPT usually finds in the persistent aspect is, in AFA, present in the **convergent
fixpoints** (cyclic minimal apgs like Ω) — produced by the coinductive solution lemma (AFA.1.3.T2). This
is the instance's signature: coinduction is real and central, but it builds the *canonical forms*, not a
persistent dynamics. (The ∈-unfold variant of AFA.0.2.D1 would instead place these in Pers.)

---

## AFA.6 — Reify Tower

### AFA.6.5.D2 — Reify(AFA)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | AFA.6.5.D2 | `AFA-Reify` | Reify(AFA) | **Specialized** | ↪ |
**Synopsis:** Reifying AFA builds the free monoidal algebra over the canonical sets (minimal apgs); Collapse(AFA) is the discrete instance on the universe of sets, with the collapse map = the decoration. As a pure-WF instance, AFA sits at the reflector base, its Collapse being literally bisimulation collapse.

**Source:** Specialized from [`Reify-Def` (R6.5.D2)](../../CRPT_OMEGA_TOWER_R6.md) + [`FMA` (R6.4.D1)](../../CRPT_OMEGA_TOWER_R6.md); [`Reify⊣Coll` (R6.2.T4)](../../CRPT_OMEGA_TOWER_R6.md).

Reify(AFA) = FMA over Q_AFA = the universe of sets (= ≈-classes). Collapse(AFA) is discrete on the sets,
and its collapse map κ **is the bisimulation-collapse decoration** — the tower's Collapse coincides with
the instance's projection, as for localization (Loc.6). AFA is at the pure-WF base. ∎

---

## AFA.ω — Self-Application (The Universe as Final Coalgebra)

### AFA.ω.1.T1 — Set Theory Models Its Own Membership Coalgebra
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | AFA.ω.1.T1 | `AFA-Self` | | **Specialized** | ↪ |
**Synopsis:** The universe of AFA sets is itself the final coalgebra of the powerset functor — a single self-membership structure that contains a picture of itself. Set theory applies to itself: the universe is a set-picture whose decoration is the universe, the maximal self-application, and it is closed (the finality is the self-model).

**Source:** Specialized from [`Self-Model` (Rω.1.T1)](../../CRPT_OMEGA_TOWER_Rω.md); finality of the powerset coalgebra (Aczel [1988], Rutten [2000]).

The universe (V_AFA, ∈) is the **final coalgebra** of P: any apg maps uniquely into it (AFA.1.3.T2), and
in particular V_AFA's own membership structure is an apg mapping into V_AFA — a self-embedding of the AFA
instance into itself via the universal decoration (Sameness ↪, [`Inst-Emb` R4.2.D4](../../CRPT_OMEGA_TOWER_R4.md)).
The non-well-founded sets are precisely what makes this self-application *internal* (the universe can name
its own circularity, e.g. Ω = {Ω}), where well-founded ZFC's self-model is necessarily external. The Rω
layer is thus realized as the finality/self-decoration of the universe — closed and complete. ∎

---

## AFA — Rank Coverage

| Rank | Instantiated | Vacuous / Inherited |
|:---|:---|:---|
| **R0** | AFA.0.1.D1 ProjSys · AFA.0.1.D2 Bisim/Fiber · AFA.0.2.D1 aspects (pure-WF) | horizon locus = R2 kernel; HV-duality (collapse / ∈); SOL-6 (bisimulation = greatest, central); **Finite-Collapse** N/A for the full universe (finite for HF\* apgs) |
| **R1** | AFA.1.1.D1 Sub · AFA.1.8.D1/D3 ρ/Fix · AFA.1.2.D1 profile · AFA.1.2.T1/T2 + AFA.1.3.T1/T2 · AFA.1.5.D2/D3 · AFA.1.11.T1 CNF | d_AFA inline (R1.10); aspect operators degenerate (R1.9.R2); minimality inherited (R1.6) |
| **R2** | AFA.2.1.T1 horizons · AFA.2.2.T1 six-class (E = the sets) | persistent CNF∞ (R2.3) **empty** under collapse |
| **R3** | AFA.3.1.D1 observer (= set identity) | discernibility = bisimulation (maximal) |
| **R4** | AFA.4.2.T1 Inst-Emb (WF ZFC sub-instance) · AFA.4.3.T1 Mod-Corr | algebra/category membership inherited |
| **R5** | AFA.5.1.R1 (rank empty; coinduction in the fixpoints) | AOI / NWF / tiers empty under collapse |
| **R6** | AFA.6.5.D2 Reify/Collapse — Collapse = decoration | FMA + adjunction inherited |
| **Rω** | AFA.ω.1.T1 self-application (universe = final coalgebra, proved) | — |

## AFA — Summary

**Profile:** pure-WF (under collapse); convergent axioms + PA-FixNF Global; persistent axioms vacuous.
**Distinctive CRPT content:** **PA-Bisim is the identity** (anti-foundation — the strongest PA-Bisim, it
replaces extensionality) and **PA-CoInd is load-bearing** (the solution lemma / finality of the powerset
coalgebra produces the canonical forms) — the first instance where these two axioms are central rather
than peripheral. **Aspects:** Conv = all apgs, Pers = ∅. **Occupied classes:** E (= the universe of sets,
including non-well-founded ones like Ω = {Ω}), B, C. **Canonical form:** CNF_AFA = the decoration (minimal
apg). **Self-application:** the universe is the final coalgebra — set theory internally models its own
membership circularity. **Contrast:** where Col/shift put non-termination in the *dynamics* (persistent
aspect), AFA puts non-well-foundedness in the *objects* (cyclic canonical forms), with terminating
(collapse) dynamics — a genuinely different way the tower hosts circularity.
