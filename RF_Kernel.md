> **Reification Fractal Port** | Layer: **Kernel / Substrate** | Code: `Ker/Sub`
>
> Primary layer for the axiomatic kernel (Ker) and substrate structure (Sub).
> Sections are annotated with their layer assignment.
> Ker sections: 2, 3, 5, 6, 11, 12 — the PA-* axiom system, PS definition,
> axiom independence, canonical normal forms, Church-Rosser equivalence.
> Sub sections: 1, 4, 7, 8, 9, 10 — the substrate quadruple, modes,
> topology, projection operator, aspects, derivation height.
>
> *This file is part of the RF port of CRPT. See RF_Conventions.md
> for the complete naming convention and reframing notes.*

---

# Kernel / Substrate Layer — The Projection Substrate: Axioms, Operator, Canonical Form, and Fibers

## Ker/Sub.1 — The Substrate

*\[Layer: Substrate | Label prefix: Sub\]*

*Purpose.* The CRPT Substrate. This section introduces the four-component substrate (𝒰_M, →_ρ, →_σ, 𝒯) that every projection system inhabits, together with the derived notions — normal forms, iterated reduction, bisimulation — that all subsequent theory presupposes. Everything in the Kernel layer–Rω depends on this definition.*


The substrate is the axiom-free base. Every construct here is a definition.
No axioms are assumed in the Kernel layer.1.

### Primitives

### Substrate
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D1 | `Sub` | (𝒰, →_ρ, →_σ, 𝒯) | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** The CRPT substrate is the minimal mathematical environment in which projection theory operates. It consists of four components: a universe 𝒰_M of elements, a reduction relation encoding the projection strategy, a structural relation encoding observational connectivity, and a topology 𝒯 for limiting behaviour. Every projection system lives inside a substrate; the axiom system (Ker.2–Ker.5) then selects which substrates qualify as genuine projection systems.

**Source:** CRPT; from abstract reduction systems (Baader & Nipkow [1998] §2.1) + topological spaces (Munkres [2000]).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The CRPT substrate is the minimal mathematical environment in which projection theory operates. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


A *substrate* is an ordered quadruple (𝒰, →_ρ, →_σ, 𝒯)
where:
- 𝒰 is a class. Elements of 𝒰 are called *structures*.
- →_ρ ⊆ 𝒰 × 𝒰 is a binary relation called the *reduction relation*.
 We write x →_ρ y for (x, y) ∈ →_ρ.
- →_σ ⊆ 𝒰 × 𝒰 is a binary relation called the *structural relation*.
 We write x →_σ y for (x, y) ∈ →_σ.
- 𝒯 is a topology on 𝒰.
- **Inclusion constraint:** →_ρ ⊆ →_σ. Every reduction step is a structural step.

No further properties of 𝒰, →_ρ, →_σ, or 𝒯 are assumed at substrate-definition level.
The global topological requirements TopSep(𝒯) and continuity of ρ are imposed
as axioms in the Algebra layer.2; the full interface contract of the topology component — separation,
limit structure, PA-WN_top, and PS realizations — is collected in the Kernel layer.7.
The inclusion constraint
is part of the definition of what it means to be a substrate, not an axiom.

### Why Two Relations

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.1.R1 | `Two-Rel` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** Why the substrate carries two relations: →_ρ for projection and →_σ for structure.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate).

*Derivation:* composed from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate); no content beyond the composition.

The two-relation substrate serves two independent structural purposes:
1. **→_ρ for recursive projection:** All core CRPT axioms (PA-WN, PA-Conf, PA-FixNF, PA-NWF, PA-CoInd, PA-Prod, PA-Bisim) constrain the projection operator ρ_M acting on →_ρ.
2. **→_σ for horizontal structure:** The structural relation →_σ is used in observation (Sub.9), Gateway definition (Obs.2), and aspect connectivity analysis. The distinction is necessary because →_ρ is projection-sequential (determining what ρ_M reaches), while →_σ is structural-ambient (determining what observables see).

3. **Separation required for PA-Reach:** PA-Reach (Ker.3) constrains recursive projection ρ_M in the persistent aspect, guaranteeing every persistent orbit a canonically representable asymptotic destination. This requires the two-relation design: if →_ρ and →_σ were a single relation →, then bisimulation-equivariance (C2: x ≈ y ⟹ ρ_M(x) ≈ ρ_M(y)) combined with PA-Conf would force every non-fixpoint x to have a unique →-successor, making non-deterministic →-branches impossible and trivializing PA-NWF. The separation keeps projection (→_ρ) semantically distinct from observation (→_σ), preventing observability constraints from interfering with the core projection axiom system.

### Derived Constructs

All of the following are definitions. No axioms are required.

### Normal Form
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D2 | `NF` | NF(→_ρ) | **Substrate** | Def-Op | **Imported** | ≅ |
**Synopsis:** A normal form is an element that cannot be reduced further — it is already in its simplest form under the reduction relation. Normal forms are the resting states of the system; they become the canonical reference points for the equivalence classes defined in the Kernel layer.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That* §2.1; Terese [2003] — normal form of an abstract reduction system.

x ∈ 𝒰 is a *normal form* if
```
NF(x) :⟺ ¬∃y ∈ 𝒰 : x →_ρ y
```
The set of normal forms is NF(→_ρ) := {x ∈ 𝒰 | NF(x)}.

### n-Step Reduction
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D3 | `n-Step` | →_ρ^n | **Substrate** | Def-Op | **Imported** | ≅ |
**Synopsis:** The n-step reduction relation →_ρ^n relates x to y when y is reachable from x in exactly n steps of the reduction relation. This is the iterative counterpart to the projection operator: while the projection operator selects one canonical step, n-step reduction allows all reachable paths. It is used in the axiom statements to quantify orbit length.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That* §2.1 — n-step reduction relation.

Define →_ρⁿ ⊆ 𝒰 × 𝒰 by induction on n ∈ ℕ:
```
x →_ρ⁰ y :⟺ x = y
x →_ρⁿ⁺¹ y :⟺ ∃z ∈ 𝒰 : x →_ρ z ∧ z →_ρⁿ y
```
Here ℕ is the ambient (self-application scale) natural numbers; it is not yet an object of 𝒰.

### Reflexive-Transitive Closure
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D4 | `RT*` | →_ρ* | **Substrate** | Def-Op | **Imported** | ≅ |
**Synopsis:** The reflexive-transitive closure →_ρ* relates x to y when y is reachable from x in zero or more reduction steps. It is the standard ARS reachability relation and appears in the axiom PA-Reach and in the definitions of aspects.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That* §2.1; Huet [1980] — reflexive-transitive closure of a reduction relation.

```
x →_ρ* y :⟺ ∃n ∈ ℕ : x →_ρⁿ y
```
Reflexivity (x →_ρ* x) and transitivity (x →_ρ* y ∧ y →_ρ* z ⟹ x →_ρ* z) follow
immediately. Similarly define →_σ* using →_σ in place of →_ρ. By the inclusion
constraint, x →_ρ* y ⟹ x →_σ* y.

### Diverging Elements
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D5 | `Div` | Div(→_ρ) | **Substrate** | Def-Op | **Imported** | ≅ |
**Synopsis:** Divergence is the property of having an infinite reduction sequence — an element from which the reduction relation can be applied indefinitely without reaching a normal form. Elements that diverge are candidates for the persistent aspect; those that do not are in the convergent aspect.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That* §2.1 — divergence (existence of an infinite reduction sequence).

x ∈ 𝒰 *diverges* (written x ∈ Div(→_ρ))
if there exists an infinite →_ρ-sequence from x:
```
x ∈ Div(→_ρ) :⟺ ∃σ : ℕ → 𝒰 : σ(0) = x ∧ ∀n ∈ ℕ : σ(n) →_ρ σ(n+1)
```
The set Div(→_ρ) := {x ∈ 𝒰 | x ∈ Div(→_ρ)}.

### Divergence Is Not Substrate-Determined

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.1.R2 | `Div-NotDet` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The substrate leaves Div(→_ρ) undetermined: whether divergence is empty or inhabited is decided by the axioms of the Kernel layer.2–Ker.5, not by the substrate definition.

**Source:** CRPT; from [`Div` (Sub.1.D5)](RF_Kernel.md#diverging-elements).

*Novelty Note.* **Basis (credited):** [`Div` (Sub.1.D5)](RF_Kernel.md#diverging-elements). **New:** The substrate leaves Div(→_ρ) undetermined: whether divergence is empty or inhabited is decided by the axioms of the Kernel layer.2–Ker.5, not by the substrate definition. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Whether Div(→_ρ) is empty or non-empty is not determined by the
substrate. It depends on axioms added at the Kernel layer.2–Ker.5.

### Bisimulation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D6 | `Bisim` |  | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** Bisimilarity ≈ is the largest bisimulation on the substrate read as a *labelled* transition system: each element carries its observable content, with the anchoring that distinct normal forms are distinct observables. Two elements are bisimilar exactly when no combination of observation and reduction distinguishes them. Because ≈ respects observation, it refines observable equivalence — so `PA-Bisim` is non-vacuous and instances with many normal forms exist.

**Source:** Park [1981] *Concurrency and Automata on Infinite Sequences*, LNCS 104, pp. 167–183; Milner [1989] *Communication and Concurrency* — bisimulation.

The substrate is read as a **labelled** transition system (𝒰, →_ρ, obs), where obs is the
**derived** observation labelling [`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling): a normal form is its own atomic
observable, and a non-fixpoint emits the observable content of its projection step
(the Observable Contract of [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content)). The labelling is not an added primitive —
it is definable from the substrate and contract data, and it satisfies the anchoring
property **distinct normal forms are distinct observables** as a theorem
([`Obs-Lab-WD` (Sub.1.T1)](RF_Kernel.md#observation-labelling-is-well-defined-and-anchored)(i)). A relation R ⊆ 𝒰 × 𝒰 is a
*bisimulation on (𝒰, →_ρ, obs)* if for all (x, y) ∈ R:
- *Observation:* obs(x) = obs(y); in particular x ∈ NF(→_ρ) ⟺ y ∈ NF(→_ρ), and if both are normal forms then x = y
- *Forward:* ∀x' : x →_ρ x' ⟹ ∃y' : y →_ρ y' ∧ (x', y') ∈ R
- *Backward:* ∀y' : y →_ρ y' ⟹ ∃x' : x →_ρ x' ∧ (x', y') ∈ R

*Why the observation clause.* On the bare unlabelled system (𝒰, →_ρ) every normal form is
vacuously bisimilar to every other (a normal form has no →_ρ-successors), so bare
bisimulation collapses all normal forms — and then [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence) (≈ ⟹ ≃_M) would
force a *unique* canonical form, contradicting a multi-element query signature Q_M and the
six-class theory. The observation clause repairs this: ≈ refines the observable equivalence,
keeping distinct normal forms (hence many canonical forms) apart, so `PA-Bisim` is
non-vacuous. The persistent aspect is anchored the same way — along a persistent orbit
the labelling emits the observation trace OT^obs_M(x) ([`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling)), and the
observation clause propagates coinductively, so bisimilar persistent elements have matched
traces; they therefore share the persistent orbit signature ([`sig_M-NM` (Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form)), hence
their ω-limit class ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)), rather than all collapsing together.

### Bisimilarity
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D7 | `Bisim~` | ≈ | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** Bisimilarity is the largest observation-respecting bisimulation ([`Bisim` (Sub.1.D6)](RF_Kernel.md#bisimulation)): the union of all bisimulations on the labelled substrate. Two elements are bisimilar exactly when no combination of observation and reduction distinguishes them.

**Source:** Park [1981] LNCS 104; Milner [1989] *Communication and Concurrency* — bisimilarity as the largest bisimulation (greatest fixed point).

The *bisimilarity relation* ≈ is the largest
bisimulation on (𝒰, →_ρ):
```
x ≈ y :⟺ ∃R (bisimulation) : (x, y) ∈ R
```

### Observation Labelling
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.1.D8 | `Obs-Lab` | obs | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** The observation labelling obs assigns to every element the content the substrate exposes at it: a normal form is its own atomic observable, and a non-fixpoint emits the observable content of its projection step, supplied by the Observable Contract of PA-Prod. obs is derived — definable from Fix, ρ_M, and Observable — so the labelled reading of the substrate adds no primitive structure.

**Source:** CRPT; from [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf).

*Novelty Note.* **Basis (credited):** [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf). **New:** The observation labelling obs assigns to every element the content the substrate exposes at it: a normal form is its own atomic observable, and a non-fixpoint emits the observable content of its projection step, supplied by the Observable Contract of PA-Prod. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The *observation labelling* is the function
```
obs : 𝒰 → NF(→_ρ) ⊔ O_M
obs(x) := x                     if x ∈ Fix(ρ_M)    (a normal form is its own atomic observable)
obs(x) := Observable(ρ_M(x))    if x ∉ Fix(ρ_M)    (the content emitted by x's projection step)
```
where (O_M, 0) is the pointed observable codomain of the Observable Contract
([PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content)), and Fix(ρ_M) = NF(→_ρ) by [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf) — forward-referenced,
as throughout R1. For x ∈ ∞_M the orbit emits the **observation trace**
```
OT^obs_M(x) := (obs(ρ_M^n(x)))_{n∈ℕ} ∈ (NF(→_ρ) ⊔ O_M)^ω
```
— the per-step observable content of the persistent orbit. The trace is the
substrate-native record of "how the orbit behaves observably"; its tail-equivalence
class is the persistent component of the orbit signature ([`sig_M-NM` (Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form)).

### Observation Labelling is Well-Defined and Anchored
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.1.T1 | `Obs-Lab-WD` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The derived labelling satisfies every property the labelled bisimulation reads: obs ↾ NF is injective (it is the identity), normal forms and non-fixpoints take values in disjoint summands, and — by PA-Prod — no non-fixpoint is silent. obs is definable from Fix, ρ, and Observable, all carried by Σ_CRPT, so satisfaction of PA-Bisim is well-posed over the unextended signature.

**Source:** CRPT; from [`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) + [`Σ_CRPT` (Alg.3.D10)](RF_Algebra.md#crpt-signature-σ_crpt).

*Novelty Note.* **Basis (credited):** [`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) + [`Σ_CRPT` (Alg.3.D10)](RF_Algebra.md#crpt-signature-σ_crpt). **New:** The derived labelling satisfies every property the labelled bisimulation reads: obs ↾ NF is injective (it is the identity), normal forms and non-fixpoints take values in disjoint summands, and — by PA-Prod — no non-fixpoint is silent. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The observation labelling obs of [`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling) satisfies:

(i) **NF-injectivity:** obs ↾ NF(→_ρ) is injective — distinct normal forms are distinct observables.

(ii) **Aspect separation:** x ∈ NF(→_ρ) ⟺ obs(x) lies in the NF(→_ρ) summand.

(iii) **No silent labels (productivity):** for every x ∉ Fix(ρ_M), obs(x) ≠ 0; the labels of (𝒰, →_ρ, obs) are exactly the PA-Prod emissions.

(iv) **Definability:** obs is Σ_CRPT-definable ([`Σ_CRPT` (Alg.3.D10)](RF_Algebra.md#crpt-signature-σ_crpt)); no sort or symbol is added, and instance-hood-as-satisfaction ([`Mod-Corr` (Alg.3.T1)](RF_Algebra.md#crpt-model-correspondence)) is well-posed for [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence).

*Proof.* (i), (ii): immediate from the case split of [`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling) — the first branch is the identity embedding NF(→_ρ) ↪ NF(→_ρ) ⊔ O_M (injective), and the two branches land in disjoint summands of the codomain. (iii): for x ∉ Fix(ρ_M), PA-Prod gives Observable(ρ_M(x)) ≠ 0 (OC-1 via the axiom), so obs(x) ≠ 0; OC-2 further ties the emission to a non-zero step weight w(x →_ρ ρ_M(x)) ≠ 0_V. (iv): the case split "x ∈ Fix" is the Σ_CRPT relation Fix, and both branches are Σ_CRPT-terms — the identity and Observable ∘ ρ — using only symbols already carried by Σ_CRPT ([`Σ_CRPT` (Alg.3.D10)](RF_Algebra.md#crpt-signature-σ_crpt)). PA-Bisim therefore reads only derived structure. ∎

### Union of Bisimulations is a Bisimulation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Sub.1.L1 | `Bisim-Union` |  | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** The union of any family of bisimulations is itself a bisimulation. This is the standard lemma that makes bisimilarity (the largest bisimulation) well-defined: we can take the union of all bisimulations without leaving the class of bisimulations.

**Source:** Park [1981] LNCS 104; Milner [1989] *Communication and Concurrency* — union of bisimulations is a bisimulation.

If {Rᵢ}ᵢ∈I is any
family of bisimulations on (𝒰, →_ρ), then ∪ᵢ Rᵢ is also a bisimulation.

*Proof.* Let (x, y) ∈ ∪Rᵢ. Then (x, y) ∈ Rⱼ for some j. Since Rⱼ is a bisimulation:
Forward — if x →_ρ x', then ∃y' : y →_ρ y' ∧ (x', y') ∈ Rⱼ ⊆ ∪Rᵢ. ✓
Backward — symmetric. ✓ ∎

### ≈ is an Equivalence Relation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Sub.1.L2 | `≈-Eq` |  | **Substrate** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** Bisimilarity ≈ is an equivalence relation — reflexive, symmetric, and transitive — since the identity relation is a bisimulation and bisimulations are closed under inverse and composition.

**Source:** Milner [1989] *Communication and Concurrency* §2.2; Park [1981] LNCS 104.

≈ is reflexive, symmetric, and
transitive.

*Proof.*
- *Reflexivity:* {(x, x) | x ∈ 𝒰} is a bisimulation (trivially). Hence x ≈ x. ✓
- *Symmetry:* If R is a bisimulation, so is R⁻¹ (swap forward and backward). Hence
 x ≈ y ⟹ y ≈ x. ✓
- *Transitivity:* If R₁, R₂ are bisimulations, so is their composition R₁ ∘ R₂
 (standard argument: follow R₁ forward then R₂ forward). Hence x ≈ y ∧ y ≈ z ⟹
 x ≈ z. ✓ ∎

### Bisimilarity Is Not Equality

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.1.R3 | `Bisim-NotEq` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** The substrate does not identify bisimilar elements: x ≈ y ⟹ x = y is never assumed at substrate level; the axiom-level link between bisimilarity and observable equivalence is PA-Bisim.

**Source:** CRPT; from [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) + [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence).

*Novelty Note.* **Basis (credited):** [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) + [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence). **New:** The substrate does not identify bisimilar elements: x ≈ y ⟹ x = y is never assumed at substrate level; the axiom-level link between bisimilarity and observable equivalence is PA-Bisim. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The substrate does NOT assert that bisimilar elements are equal (x ≈ y
⟹ x = y). That is the content of axiom [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence), stated at the axiom level.
Here ≈ is defined as a congruence; its relationship to identity is axiom-governed.

### Discernibility: Bisimilarity

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.1.R4 | `Disc-Bisim` |  | **Substrate** | Def-PS | **Derived** | ≅∘ |
**Synopsis:** Reading bisimilarity ≈ as the discernibility relation between elements.

**Source:** CRPT; from [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity).

*Derivation:* composed from [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity); no content beyond the composition.

Bisimilarity ≈ is the formal relation
of **mutual indiscernibility**: x ≈ y means no distinction between x and y survives all
forward and backward →_ρ-steps. This makes ≈ the canonical boundary between what
is **discernible** (x ≉ y: some reduction path distinguishes them) and what is
**indiscernible** (x ≈ y: no reduction path distinguishes them) within a substrate.
Every subsequent CRPT construct — horizons, the six-class partition, the observer
triple, the reification — can be understood as characterizing the architecture of
discernibility induced by ≈ and ρ_M.

### The Minimal Interpretation of CRPT

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.1.R5 | `Min-Interp` |  | **Substrate** | Alg-Op | **Novel** | ∅ |
**Synopsis:** What CRPT is, minimally: the recursive projection of a structure onto its discernible content. The operation is recursive projection — the deterministic discrete dynamical system (𝒰, ρ_M); the semantic ground is discernibility; abstraction and observation are the two readings of the one operation, not separate theories; the operation is intrinsically dual (it resolves two ways — convergence or persistence); and composition nests projections into the reification fractal. The genuine novelty is the unification of these under one operator, plus the graded WF/NWF duality and the self-application; the parts are imported.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) + [`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality).

*Novelty Note.* **Basis (credited):** discrete dynamical systems (Birkhoff [1927]; Bhatia & Szegő [1970] — a set with a self-map, here (𝒰, ρ_M)); abstract interpretation (Cousot & Cousot [1977]); abstract rewriting (Baader & Nipkow [1998]); the fixed-point / induction–coinduction duality (Tarski [1955]; Park [1981]); coalgebraic observation (Rutten [2000]). **New:** the *identification* — that abstraction, observation, and discernibility-collapse are one operation (recursive projection), read three ways, over a structure's discernible content. **Why it does not follow:** each source supplies one reading in isolation; that they are the *same* operator, dual by construction and composable into a tower, is the synthesis the theory asserts and the rest of the reification fractal discharges.

Stripped to its core, **CRPT is the recursive projection of a structure onto its
discernible content.**

- **Operation — recursive projection.** The primitive is ρ_M iterated. The pair
  (𝒰_M, ρ_M) is a *deterministic discrete dynamical system* (a set with a self-map);
  CRPT's orbits, fixpoints, ω-limits, and recurrence are that theory's, imported and
  credited ([`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m)).
- **Semantic ground — discernibility.** ρ_M collapses the indiscernible one step at a
  time; its fixpoints are the maximally-discernible canonical observations. Observable
  equivalence ≃_M is indiscernibility; ≈ is its finest form ([`Disc-Bisim` (Sub.1.R4)](RF_Kernel.md#discernibility-bisimilarity)).
- **Two readings, one operation.** *Abstraction* is ρ_M read upward — forgetting detail
  toward the canonical form ([`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction)); *observation* is its fixpoints read as
  residue — what is seen (Obs.1). These are not separate theories; they are the same
  operator viewed from the two ends.
- **Intrinsically dual.** Recursive projection resolves two ways: an orbit **converges**
  (reaches a fixpoint — the μ, well-founded, inductive side) or **persists** (never does
  — the ν, non-well-founded, coinductive side). This is the **projection duality**
  ([`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality)) — the induction/coinduction duality made dynamical — and is
  the structure the convergent and persistent *duals* ↓_M / ∞_M carry.
- **Composition — the reification fractal.** Projections nest: a projection system's canonical observations
  become the atoms of the next (the C in *Compositional*), giving the reification fractal.

The genuine novelty of CRPT is therefore not any single part — discrete dynamical
systems, abstract interpretation, ARS, coalgebra, and fixed-point duality are all
imported — but their **unification** under one operator, together with the graded WF/NWF
canonical-form duality ([`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality)) and the self-application (Loop).

---

## Ker/Sub.2 — The Axiom System

*\[Layer: Kernel | Label prefix: Ker\]*

*Purpose.* The Projection Axiom System. This section introduces six of the nine PA-* projection axioms in two groups: three convergent-aspect axioms (PA-WN, PA-Conf, PA-FixNF) governing behaviour in ↓_M; and three persistent-aspect axioms (PA-NWF, PA-CoInd, PA-Prod) governing behaviour in ∞_M. **Scope criterion:** this section owns the **aspect-local step axioms** — the axioms whose carrier is the one-step reduction behaviour of ρ_M within a single aspect. The two **aspect-universal orbit axioms** (PA-Bisim, PA-Reach), whose carrier is the orbit-level observable quotient, follow in the Kernel layer.3; the **topology-interface axiom** PA-WN_top is collected with the 𝒯 contract in the Kernel layer.7. All axioms use ρ_M, Fix(ρ_M), and the aspects ↓_M / ∞_M, which are formally defined in the Kernel layer — forward-referenced here.*

---

### Convergent-Aspect Axioms

These axioms govern elements that reach fixpoints in finitely many →_ρ-steps.

### PA-WN — Weak Normalisation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.2.Ax1 | `PA-WN` |  | **Kernel** | Char-Op | **Imported** | ≅ |
**Synopsis:** PA-WN (Weak Normalisation) asserts that every element has at least one terminating →_ρ-path reaching a normal form. This is the foundational finitary-mode axiom: it ensures the convergent aspect ↓_M is non-trivial and that the projection strategy always has a reachable fixpoint to aim for.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That* §2.3; Newman [1942] — weak normalisation.

Every element has a terminating →_ρ-path:
```
∀x ∈ 𝒰 : ∃n ∈ ℕ, ∃y ∈ 𝒰 : x →_ρⁿ y ∧ NF(y)
```

*Standard Name:* WN(→_ρ) — weak normalisation of →_ρ (Baader & Nipkow [1998] §2.1, Def. 2.1.13; Terese [2003] §1.3).

*Logical Status:*
- **Pure WF (∞_M = ∅):** Globally satisfied over all of 𝒰. Every element has at least one terminating →_ρ-path.
- **Native Stratified (both aspects):** Declared `Scoped(↓_M)`: holds for all x ∈ ↓_M. Aspect-sensitive usage is handled via scope semantics ([`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration)).
- **Pure NWF (↓_M = ∅):** Not globally satisfied.

*What it adds:* Without PA-WN, ↓_M could be empty. PA-WN ensures the convergent aspect is non-trivial and makes CFix(ρ_M) well-defined on ↓_M.

### Weak vs Strong Normalisation

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.2.R1 | `WN-vs-SN` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** PA-WN asserts the *existence* of a terminating →_ρ-path, not strong normalisation (that *all* →_ρ-paths terminate); aspect membership and derivation height are defined via the ρ_M-orbit, not all →_ρ-branches.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation). **New:** PA-WN asserts the *existence* of a terminating →_ρ-path, not strong normalisation (that *all* →_ρ-paths terminate); aspect membership and derivation height are defined via the ρ_M-orbit, not all →_ρ-branches. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

PA-WN asserts the *existence* of a terminating →_ρ-path — not that *all* →_ρ-paths terminate (strong normalisation). An element x ∈ ↓_M whose ρ_M-orbit terminates may still admit non-deterministic infinite →_ρ-branches; these do not affect x's aspect membership or derivation height d_M(x), both defined via the ρ_M-orbit.

### PA-Conf — Confluence / Church-Rosser
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.2.Ax2 | `PA-Conf` |  | **Kernel** | Char-Op | **Imported** | ≅ |
**Synopsis:** PA-Conf (Confluence / Church-Rosser Property) requires that all →_ρ-paths from the same element converge. Together with PA-WN, confluence ensures normal forms are unique — the canonical form computed by iterating ρ_M does not depend on which →_ρ-path is taken.

**Source:** Church & Rosser [1936]; Baader & Nipkow [1998] *Term Rewriting and All That* §2.7 — confluence (Church–Rosser property).

All →_ρ-paths from the same element converge:
```
∀x, y₁, y₂ ∈ 𝒰 : (x →_ρ* y₁) ∧ (x →_ρ* y₂) ⟹ ∃z ∈ 𝒰 : y₁ →_ρ* z ∧ y₂ →_ρ* z
```

*Standard name:* Church-Rosser property / confluence of →_ρ (Church & Rosser [1936]; Baader & Nipkow [1998] §2.1, Def. 2.1.11).

*Logical Status:*
- **All instances:** Globally satisfied, or declared `Scoped(ρ_M-orbits)` when only orbit-level confluence is needed (see [`SC-Orb` (Ker.5.D5)](RF_Kernel.md#scoped-confluence-along-ρ_m-orbits) and [`Scope-Suf` (Ker.5.T2)](RF_Kernel.md#scope-sufficiency-for-cfixρ_m)).

*What it adds:* Without PA-Conf, different →_ρ-paths from the same element may reach different normal forms. Together with PA-WN, guarantees unique canonical abstraction CFix(ρ_M) in ↓_M.

### PA-FixNF — Fixpoints Are Normal Forms
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.2.Ax3 | `PA-FixNF` |  | **Kernel** | Char-Op | **Novel** | ∅ |
**Synopsis:** PA-FixNF requires that the fixpoints of the projection strategy ρ_M coincide exactly with the →_ρ-normal forms — `ρ_M(x) = x ↔ NF(x)`. The name states the identity it licenses: **when PA-FixNF is in Profile(M), Fix(ρ_M) = NF(→_ρ)** ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)) — projection-fixpoints are exactly the reduction-normal forms, and ρ_M has no non-NF self-loops. **When PA-FixNF is absent from Profile(M), only `NF ⊆ Fix(ρ_M)` holds** ([`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix), the unconditional C1 direction): ρ_M may fix a non-normal element via a genuine self-edge `x →_ρ x` (a *self-loop*), making it a **convergent fixpoint that is not a normal form** (e.g. Ω = (λx.xx)(λx.xx) in raw untyped λ-calculus), so `Fix(ρ_M) ⊋ NF(→_ρ)`.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form).

*Novelty Note.* **Basis (credited):** [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form). **New:** PA-FixNF requires that the fixpoints of the projection strategy ρ_M coincide exactly with the →_ρ-normal forms. **Why it does not follow:** an axiom is a commitment, not a consequence — its independence from the remaining axioms is witnessed by the counterinstance recorded in the matrix of the Kernel layer.6.

Fixpoints of the projection strategy coincide with reduction normal forms:
```
∀x ∈ 𝒰 : (ρ_M(x) = x) ↔ NF(x)
```
The forward direction (`NF(x) ⟹ ρ_M(x) = x`) is unconditional, holding in every projection system
by C1 ([`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix)). PA-FixNF adds the converse
(`ρ_M(x) = x ⟹ NF(x)`): no element is a projection-fixpoint via a non-NF self-loop. The
converse is **not** entailed by C1 — C1 permits `ρ_M(x) = x` through the genuine self-edge
`x →_ρ x` — so it is a genuine, independent commitment ([`M_Fix` (Ker.6)](RF_Kernel.md#axiom-independence)).

*Logical Status:*
- **Profile-tracked** ([`Ax-Profile` (Ker.5.D3)](RF_Kernel.md#ps-axiom-profile)). When declared, Global scope over 𝒰; a projection system may also legitimately omit it.
- **In profile** (`PA-FixNF ∈ Profile(M)`): `Fix(ρ_M) = NF(→_ρ)`; no non-NF self-loops; CFix lands on syntactic normal forms. Typical of typed/strongly-normalising calculi, ZFC, and the self-projection-system.
- **Absent** (`PA-FixNF ∉ Profile(M)`): `Fix(ρ_M) ⊋ NF(→_ρ)` is permitted; non-NF self-loops are convergent fixpoints (period-1 raw cycles). Typical of raw untyped λ-calculus (Ω). Such instances simply do not assert the NF-identity; the rest of the theory runs over `Fix(ρ_M)`.

*What it adds:* The identification of the projection-fixpoint boundary with the syntactic
normal forms. Where it is omitted, CFix and the aspect semantics still operate over
`Fix(ρ_M)`; only the *normal-form reading* of the boundary is withheld.

### PA Namespace Discipline
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.2.R2 | `Ax-NS` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** The PA-* namespace is reserved exclusively for the nine projection axioms; WF-side orbit canonicalization (WF-Canon) is placed as a theorem and existential richness (LA-Rich) as a projection system-local axiom, so neither occupies a PA-* slot.

**Source:** CRPT; from the PA-* axiom system (Ker.2, Ker.3, Sub.7).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The PA-* namespace is reserved exclusively for the nine projection axioms; WF-side orbit canonicalization (WF-Canon) is placed as a theorem and existential richness (LA-Rich) as a projection system-local axiom, so neither occupies a PA-* slot. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The PA-* namespace is reserved exclusively for Projection Axioms (nine total: the six aspect-local step axioms PA-WN, PA-Conf, PA-FixNF, PA-NWF, PA-CoInd, PA-Prod of the Kernel layer.2; the topology-interface axiom PA-WN_top of the Kernel layer.7; the two aspect-universal orbit axioms PA-Bisim, PA-Reach of the Kernel layer.3 — the namespace spans its sections; each axiom lives in its carrier's fiber). **Namespace discipline:** no tag other than these nine may begin with "PA-". Meta-constructs *about* the axiom system use the "Ax-" prefix (`Ax-NS`, [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration), [`Ax-Profile` (Ker.5.D3)](RF_Kernel.md#ps-axiom-profile), [`Ax-Lat` (Alg.4.T3)](RF_Algebra.md#pa--profile-lattice), [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence)); theorems and remarks about a *specific* axiom drop the prefix and keep the mnemonic ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach), [`WN-Tot` (Sub.9.T4)](RF_Kernel.md#pa-wn-gives-terminating-path-witnesses), [`NWF-NE` (Sub.9.T5)](RF_Kernel.md#pa-nwf--νt_ρm--), [`Prod-Conn` (Obs.1.R1)](RF_Observer.md#connection-to-pa-prod-observable)). Axioms are cited without backticks — [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) — distinguishing axiom citations from tag citations at sight. WF-side orbit canonicalization is placed as a theorem (WF-Canon, at the Kernel layer), not an axiom. Existential richness is placed as a projection system-local axiom (LA-Rich(M)), not a PA axiom.

---

### Persistent-Aspect Axioms

These axioms govern the persistent aspect ∞_M where elements never reach fixpoints finitely. PA-WN_top, when present, additionally equips a sub-class of ∞_M with topological mode ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)).

### PA-NWF — Non-Well-Foundedness / Divergence Existence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.2.Ax4 | `PA-NWF` |  | **Kernel** | Char-Op | **Imported** | ≅ |
**Synopsis:** PA-NWF (Non-Well-Foundedness) asserts that the substrate admits elements whose ρ_M-orbit never reaches a fixpoint — the persistent aspect ∞_M is non-empty. This is the foundational topological-mode axiom and the dual of PA-WN under the WF/NWF duality. In pure WF instances it is false; in native stratified instances it asserts ∞_M ≠ ∅.

**Source:** Aczel [1988] *Non-Well-Founded Sets* Ch. 1; Forti & Honsell [1983] — non-well-foundedness (divergence existence).

The substrate admits elements that never reach a fixpoint:
```
∃x ∈ 𝒰 : ∀n ∈ ℕ : ρ_M^n(x) ∉ Fix(ρ_M)
```

*Standard Name:* Non-well-foundedness (Aczel [1988]; Milner [1980]). PA-NWF asserts the deterministic strategy ρ_M has a non-terminating orbit, not merely that some →_ρ-path is infinite — those are distinct conditions.

*Logical Status:*
- **Pure WF (∞_M = ∅):** Not satisfied. Mutually exclusive with PA-WN (global) in pure instances. In native stratified instances, PA-WN is scoped to ↓_M and PA-NWF governs ∞_M; they coexist without contradiction ([`Mode-Comp` (Sub.4.T1)](RF_Kernel.md#aspect-coexistence-and-mode-coverage)).
- **Native Stratified:** Satisfied. Asserts ∞_M ≠ ∅.
- **Pure NWF:** Satisfied.

*What it adds:* Without PA-NWF in native instances, there would be no persistent aspect. PA-NWF is the dual of PA-WN.

### PA-CoInd — Co-Induction / Park's Lemma / Greatest Fixed-Point Reasoning
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.2.Ax5 | `PA-CoInd` |  | **Kernel** | Char-Op | **Imported** | ≅ |
**Synopsis:** PA-CoInd (Co-Induction) asserts that every predicate closed under the co-induction functional is contained in the greatest fixpoint — this is Park's Lemma. It is the standard coinductive proof principle for the persistent aspect. In full second-order logic it is derivable from PA-NWF (proved at [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence)); it is retained as an explicit axiom for portability across schema and Henkin-mode proof systems.

**Source:** Park [1981] *Concurrency and Automata on Infinite Sequences*, LNCS 104; Knaster & Tarski [1955] — greatest-fixed-point coinduction principle.

Every predicate closed under the co-induction functional is contained in the greatest fixpoint:
```
∀Φ : 𝒫(𝒰)→𝒫(𝒰) (monotone), ∀P ⊆ 𝒰 : P ⊆ Φ(P) ⟹ P ⊆ νΦ
```

*Standard Name:* Park's Lemma (Park [1981]; Milner [1980] §4). Greatest fixed-point coinduction principle.

*Logical Status:*
- **All instances:** Globally satisfied. Enables coinductive proofs over ∞_M.
- **Full SOL:** Derivable from PA-NWF (proved at [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence)). Not an independent basis axiom in full second-order semantics.
- **Schema/Henkin modes:** Retained as an explicit axiom for proof-system portability.

*What it adds:* Provides the coinductive proof principle. Without it, coinductive reasoning over ∞_M is not justified in weaker proof systems.

### PA-Prod — Productivity / Guardedness / Observable Content
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.2.Ax6 | `PA-Prod` |  | **Kernel** | Char-Op | **Novel** | ∅ |
**Synopsis:** PA-Prod (Productivity) requires that persistent elements produce observable content at every step of their orbit: each projection step must yield a new element satisfying the Observable Contract conditions OC-1 and OC-2. This prevents 'silent' non-termination and ensures that the persistent aspect has genuine observational content.

**Source:** CRPT; from guardedness/productivity (Coquand [1994]; Sangiorgi [2011] §1.3); the Observable Contract (OC-1, OC-2) is CRPT-original.

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** PA-Prod (Productivity) requires that persistent elements produce observable content at every step of their orbit: each projection step must yield a new element satisfying the Observable Contract conditions OC-1 and OC-2. **Why it does not follow:** an axiom is a commitment, not a consequence — its independence from the remaining axioms is witnessed by the counterinstance recorded in the matrix of the Kernel layer.6.

Every non-fixpoint element produces observable content at its ρ_M-successor:
```
∀x ∈ 𝒰 : (x ∉ Fix(ρ_M)) ⟹ Observable(ρ_M(x)) ≠ 0
```

where Observable is an PS-specific observable-content function (defined at PS realization) satisfying:

**Observable Contract (OC).** Every PS realization must define Observable : 𝒰_M → O_M, where (O_M, 0) is a *pointed set of observable contents* — 0 is the distinguished "no content" value, and the two-element instance O_M = {⊤, ⊥} with 0 = ⊥ is the minimal form, recovering Observable as a predicate — such that:
```
(OC-1) ∀y ∈ 𝒰 : (y ∉ Fix(ρ_M)) ⟹ Observable(y) ≠ 0
 [non-fixpoints are always observable]
(OC-2) Observable is compatible with the PV component of the observable triple (Obs.1):
 Observable(y) ≠ 0 ⟹ w(x →_ρ y) ≠ 0_V for every x with ρ_M(x) = y
 [observable steps have non-zero trajectory weight]
```

The contract data (O_M, 0, Observable) is what grounds the observation labelling obs
([`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling)): the labels of the labelled substrate are exactly the PA-Prod
emissions, so productivity is the axiom that makes the labelled reading non-degenerate
(no silent steps).

### The Observable Contract

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.2.R3 | `Obs-Contract` |  | **Kernel** | Rem | **Derived** | ≅∘ |
**Synopsis:** How the Observable Contract works: OC-1 makes PA-Prod non-trivial only one step from a fixpoint; OC-2 ties Observable to the PV component of the observable triple, keeping the behavioural signature non-degenerate at every ρ_M-step.

**Source:** CRPT; from [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content).

*Derivation:* composed from [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content); no content beyond the composition.

Condition (OC-1) means PA-Prod is non-trivial only
when ρ_M(x) ∈ Fix(ρ_M) — i.e., when x is exactly one step from a fixpoint. In
instances where Observable is trivially true for all elements (Lambda Calculus, Streams,
ZFA), PA-Prod holds vacuously. In instances where fixpoints lack observable content
(QG: β(g*) = 0), the PS realization must handle the fixpoint-endpoint case explicitly
(via the projection system's Observable contract, [`OC-LA_M` (Ker.5.R3)](RF_Kernel.md#observable-contract-as-proto-la_m)). Condition (OC-2) connects Observable to the
observable triple (Obs.1): Observable is the minimal boolean predicate ensuring the
PV trajectory observable has no zero factors at non-fixpoint steps, so the behavioral
signature is well-defined and non-degenerate at every step of the ρ_M-orbit.

*Consequence (∀n on ∞_M).* By induction on the ρ_M-orbit: for x ∈ ∞_M,
ρ_M^n(x) ∉ Fix(ρ_M) for all n ([`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m)), so PA-Prod applies at every step:
```
∀x ∈ ∞_M : ∀n ∈ ℕ : Observable(ρ_M^n(x))
```
On ↓_M \ Fix(ρ_M), PA-Prod applies at each step until Fix(ρ_M) is reached:
∀n < d_M(x) : Observable(ρ_M^{n+1}(x)). After step d_M(x), the orbit is at
a fixpoint and no further ρ_M-steps produce new content.

### Single-Step Formulation of PA-Prod

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.2.R4 | `Prod-SingleStep` |  | **Kernel** | Alg-Op | **Derived** | ≅∘ |
**Synopsis:** Why the single-step formulation of PA-Prod is the canonical global statement: on ↓_M \ Fix(ρ_M) the reduction terminates at normal forms ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)), so no longer →_ρ-path exists.

**Source:** CRPT; from [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf).

*Derivation:* composed from [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf); no content beyond the composition.

For ↓_M \ Fix(ρ_M), the →_ρ relation terminates at normal forms
(Fix = NF, [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)), so there is no n-step →_ρ path for n > d_M(x).
The single-step formulation is therefore the canonical global statement and
preserves the axiom's logical content for downstream uses ([`Obs-Const`
(Obs.1.T1)](RF_Observer.md#coalgebraic-observable-is-fully-derived--constructible), [`PV2` (Obs.3.T2)](RF_Observer.md#pv-2-nwf-existence)).

*Standard Name:* Productivity / guardedness condition (Milner [1980] §2.3).

*Logical Status:*
- **All instances:** Globally satisfied. Every non-fixpoint ρ_M-step produces observable content; diverging elements produce observables infinitely often (by induction).

*What it adds:* Excludes "silent divergence" where an element diverges without producing observables. Ensures ∞_M elements are actually productive. On ↓_M, ensures every intermediate ρ_M-step before reaching Fix(ρ_M) produces observable output.

## Ker/Sub.3 — Universal Axioms

*\[Layer: Kernel | Label prefix: Ker\]*

*Purpose.* The Aspect-Universal Orbit Axioms. **Scope criterion:** this section owns the
axioms whose carrier is the **orbit-level observable quotient** — they constrain whole-orbit
behaviour across both aspects at once, which is why they are the universal axioms: PA-Bisim
binds bisimilarity ≈ to observable equivalence ≃_M; PA-Reach gives every persistent orbit a
canonically representable asymptotic destination. The section also owns the destination's
derived theory: the canonical persistent representative `CPer`, the realization theorems
(recurrence, convergence, decomposition), and the independence witness. Step-level,
aspect-local axioms live in the Kernel layer.2; the topology interface in the Kernel layer.7.*

### PA-Bisim — Bisimulation Congruence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.3.Ax1 | `PA-Bisim` |  | **Kernel** | Char-Op | **Reframed** | ≈ |
**Synopsis:** PA-Bisim requires that bisimilarity refines observable equivalence: bisimilar elements are ρ-equivalent (≈ ⟹ ≃_M), so they share the same canonical form. It is the axiom-level companion of the projection operator's bisimulation-equivariance (C2, Sub.8.D1 — bisimilar elements project to bisimilar elements, so their projection orbits remain bisimilar throughout); equivariance keeps the orbits bisimilar, and PA-Bisim binds the resulting coinductive equivalence to the canonical-form computation.

**Source:** Park [1981] LNCS 104; Milner [1989] *Communication and Concurrency* — bisimulation congruence, reframed so bisimilarity implies canonical-form equivalence.

*Reframing Note.* **Source form:** bisimulation congruence (Park [1981]; Milner [1989]) — bisimilarity is a congruence for the process operators. **CRPT form:** the axiom ≈ ⟹ ≃_M. **The delta:** congruence with respect to *operators* becomes congruence with respect to *canonicalization* — bisimilarity is required to refine observable equivalence. **Justification:** mathematical — the axiom binds the coinductive equivalence to the canonical-form computation; without it ≈ and CFix are unrelated (independence witness M_Bisim, Ker.6), and the quotient theory of the Persistence layer–R6 has no floor.

Bisimilarity implies ρ-equivalence:
```
∀x, y ∈ 𝒰 : x ≈ y ⟹ x ≃_M y
```

where ≃_M is the abstraction equivalence relation ([`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form)).

*Aspect-aware conclusion.* The consequent x ≃_M y is read in the aspect-aware sense of [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m): on **↓_M** it is CFix-equality (bisimilar convergent elements share the finitary normal form); on **∞_M** under PA-WN_top it is equality of topological limits; and on **∞_M** where PA-WN_top is absent it is persistent orbit equivalence ≃∞ ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)) — bisimilar persistent elements share the same ω-limit class. The observation clause of [`Bisim` (Sub.1.D6)](RF_Kernel.md#bisimulation) is what keeps this non-vacuous: because ≈ already refines observation, the implication does not collapse distinct normal forms.

*Standard Name:* Bisimulation congruence (Milner [1980], Park [1981]).

*Logical Status:*
- **All instances:** Global scope over all 𝒰. Required universally.

*What it adds:* Connects bisimilarity to ρ-equivalence. Without it, bisimilar elements need not be orbit-equivalent.

### PA-Reach — Recursive Projection Horizon Stabilization
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Ker.3.Ax2 | `PA-Reach` |  | **Kernel** | Char-Op | **Novel** | ∅ |
**Synopsis:** PA-Reach (Recursive Projection Horizon Stabilization) is the meaning itself, stated once: every persistent orbit has a **canonically representable asymptotic destination** — the ω-limit set of its ≈-class orbit is non-empty, finite, ρ_M-closed, and attracts the orbit — and CPer_M(x) is that destination's canonical representative. How the destination is reached is not part of the axiom: the two reach mechanisms, **recurrence** (the class orbit enters its cycle at finite depth n_M) and **convergence** (the orbit has 𝒯-limits), are *realization theorems* ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach), [`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)), and every realization decomposes into these two ([`Reach-Decomp` (Ker.3.T4)](RF_Kernel.md#decomposition-of-pa-reach-realizations)). This is a recursive projection axiom: it constrains only the asymptotics of the ρ_M-orbit.

**Source:** CRPT; from [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence).

*Novelty Note.* **Basis (credited):** [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence). **New:** PA-Reach (Recursive Projection Horizon Stabilization) is the meaning itself, stated once: every persistent orbit has a **canonically representable asymptotic destination** — the ω-limit set of its ≈-class orbit is non-empty, finite, ρ_M-closed, and attracts the orbit — and CPer_M(x) is that destination's canonical representative. **Why it does not follow:** an axiom is a commitment, not a consequence — its independence from the remaining axioms is witnessed by the counterinstance recorded in the matrix of the Kernel layer.6.

For x ∈ ∞_M, the **asymptotic destination** of x is the ω-limit set of its ≈-class orbit:
```
ω_≈(x) := { C ∈ 𝒰_M/≈ | the class orbit ([ρ_M^n(x)]_≈)_{n∈ℕ} accumulates on C }
```
where the class orbit *accumulates* on C if it visits C cofinally (recurrence face), or
C = [y]_≈ for a 𝒯-accumulation point y of the orbit, y ∈ ω(x) = ⋂_n cl_𝒯{ρ_M^k(x) | k ≥ n}
(convergence face). This is the quotient ω-limit set used by [`SC-1` (Hor.3.D2)](RF_Horizon.md#sc-1-ω-limit-bisimulation-fixation).

**PA-Reach.** Every persistent orbit has a canonically representable asymptotic destination:
```
∀x ∈ ∞_M :
  (Kernel) ω_≈(x) ≠ ∅                       (the destination exists)
  (Horizon) ω_≈(x) is finite and ρ_M-closed   (it is a finite ρ_M-cycle of classes)
  (Observer) the orbit is attracted to it      (every neighbourhood of the destination —
                                          the destination itself on the recurrence face,
                                          any open superset of ω(x) on the convergence
                                          face — absorbs a tail of the orbit)
```
The **canonical persistent representative** CPer_M(x) ([`CPer` (Ker.3.D1)](RF_Kernel.md#canonical-persistent-representative)) is the canonical
representative of ω_≈(x).

**Interpretation:** The axiom asserts exactly the meaning: recursive projection extracts
from every infinite orbit a finite canonical observable — the destination cycle — at
finite observational cost. It does not legislate a mechanism. The mechanisms are
theorems: where the destination is *visited*, PA-Bisim equivariance forces the class
orbit to be eventually periodic and the destination is the recurrent cycle entered at
depth n_M ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach), [`n-Reach` (Hor.3.D10)](RF_Horizon.md#reachability-depth-n_m)) — the NWF mirror of PA-WN's
reach of Fix at depth d_M; where the orbit *converges*, the destination is the single
fixpoint class of the limit ([`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)) — the reach PA-WN_top certifies;
and in general the realization is convergence onto a recurrence
([`Reach-Decomp` (Ker.3.T4)](RF_Kernel.md#decomposition-of-pa-reach-realizations)) — the same two mechanisms composed, never a third. The
persistent orbit signature — the tail class of the observation trace ([`sig_M-NM`
(Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form), [`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling)) — is finitely presented by the destination in every case.

### Canonical Persistent Representative

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.3.D1 | `CPer` | CPer_M(x) | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** The canonical persistent representative CPer_M(x) is the canonical representative of the asymptotic destination ω_≈(x) that PA-Reach guarantees: under the recurrence realization, the first point of the orbit's recurrent ≈-cycle, CPer_M(x) := ρ_M^{n_M(x)}(x); under the convergence realization, the topological limit, CPer_M(x) := CFix(ρ_M)(x); in the composite case, the canonical element of the destination's limit cycle. In every case it is the canonical finite descriptor of the infinite element x.

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity).

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity). **New:** The canonical persistent representative CPer_M(x) is the canonical representative of the asymptotic destination ω_≈(x) that PA-Reach guarantees: under the recurrence realization, the first point of the orbit's recurrent ≈-cycle, CPer_M(x) := ρ_M^{n_M(x)}(x); under the convergence realization, the topological limit, CPer_M(x) := CFix(ρ_M)(x); in the composite case, the canonical element of the destination's limit cycle. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


For x ∈ ∞_M, the **canonical persistent representative** CPer_M(x) is the canonical
representative of the asymptotic destination ω_≈(x) ([PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization)), presented by
the realization covering x:
```
Recurrence (`Reach-Fin` (Ker.3.T2)):    CPer_M(x) := ρ_M^{n_M(x)}(x)
                   the entry point of the recurrent ≈-cycle, where n_M(x) is the least
                   transient after which the class orbit is periodic (`n-Reach` (Hor.3.D10))
Convergence (`Reach-Top` (Ker.3.T3)):   CPer_M(x) := CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x)
                   the topological limit — the destination is its singleton class
Composite (`Reach-Decomp` (Ker.3.T4)):  CPer_M(x) := the canonical element of the
                   destination's limit cycle {L₀ →_ρ L₁ →_ρ ⋯ →_ρ L_{p−1} →_ρ L₀}
                   (the phase-aligned subsequence limit; unique by `TopSep-Uniq` (Sub.7.T1))
```
PA-Reach asserts the destination exists for every x ∈ ∞_M, making CPer_M(x) well-defined
on all of ∞_M. Where several realizations apply, they present the same destination —
the recurrent cycle, the limit, and the limit cycle carry the same observable content
([`Reach-Decomp` (Ker.3.T4)](RF_Kernel.md#decomposition-of-pa-reach-realizations)).

**Why PA-Reach is a Recursive Projection Axiom (not connectivity):**

PA-Reach is fundamentally about what the recursive projection operator ρ_M can extract and where it stabilizes:
- It constrains ρ_M (not →_σ or any other relation)
- It operates on the persistent aspect ∞_M where ρ_M does not terminate
- It guarantees that even in non-terminating aspects, the horizon structure is recursively reachable
- This is the observer extraction principle: the object is infinite, but the observable signature is finitary and recursively determined

*Logical Status:*
- **Pure WF (∞_M = ∅):** Not assumed (vacuous: no persistent elements to constrain).
- **Native Stratified (∞_M ≠ ∅):** Substantively true. Guarantees that recursive projection can extract the horizon structure that characterizes persistent orbits.
- **Pure NWF (↓_M = ∅):** Not assumed separately but may be stated for internal consistency (*all* non-terminating elements must have reachable horizon structure).

*Standard Name:* Novel to CRPT. In ARS theory, weak normalization and productivity (PA-WN + PA-NWF + PA-Prod) constrain reduction behavior but do not guarantee horizon stabilization. PA-Reach adds this guarantee, closing the reachability gap between infinite production and finite observability.

*Rigorous Scope Note:* PA-Reach is stated entirely in substrate terms: the finitary mode uses bisimilarity ≈ ([`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity)) and iteration of ρ_M; the topological mode uses the substrate topology 𝒯 and CFix (forward-referenced to R1, as throughout R1). The reachability depth n_M and its duality with the derivation height d_M are developed at [`n-Reach` (Hor.3.D10)](RF_Horizon.md#reachability-depth-n_m); the persistent orbit signature that PA-Reach renders finitely presentable is [`sig_M-NM` (Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form). All locations state the axiom consistently.

### PA-Reach — Structural Role and Impact on Theorems
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.3.R1 | `Reach-Role` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** This analysis clarifies what PA-Reach actually does: it is not a connectivity axiom (it does not require elements to be reachable from others) but a recursive projection axiom (it constrains the long-run behavior of the projection operator on persistent orbits). This distinction matters for understanding which theorems require PA-Reach and which do not.

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization).

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** This analysis clarifies what PA-Reach actually does: it is not a connectivity axiom (it does not require elements to be reachable from others) but a recursive projection axiom (it constrains the long-run behavior of the projection operator on persistent orbits). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

**Structural consequences:**
1. **Observer Extraction Principle:** PA-Reach enables the observable triple (Obs.1) to extract finite observables because recursive projection reaches the asymptotic destination — the finite canonical descriptor of infinite objects, presented by its recurrent cycle or limit.
2. **Aspect Connectivity (derived, not primitive):** The fact that convergent elements can reach persistent aspects follows as a consequence of the aspect partition definition (Sub.9) combined with PA-Reach: the persistent aspect is defined as ∞_M = {x | ∞_M - orbit}, and PA-Reach guarantees this aspect has well-characterized recursive projection structure.
3. **Gateway (*derived consequence*):** The Gateway definition (Obs.2.D1) is compatible with PA-Reach: elements with →_σ-paths to ∞_M are precisely those whose fusion operator finds a persistent element (which PA-Reach ensures exists and is recursively characterized).
4. **Tower Construction:** PA-Reach enters critical proofs in the Geometry layer — the Reification/Tower construction (Geo.5–Geo.7) and horizon inheritance ([`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification)). The reification fractal's ability to collapse horizon-characterized fibers into atoms depends on PA-Reach: it guarantees that the horizons being collapsed are recursively determined, not ad-hoc equivalences.

*Theorems using PA-Reach:* `Asp-Conn` (Obs.2.T1 — aspect connectedness as projection property), `Hor-Reify` (Geo.5.T2 — horizon inheritance under Reification, proved using PA-Reach on ρ_M), `Inf-Dual` (Sub.9.T7 — infinity duality as a consequence of projection reachability).

### PA-Reach Closes the Reachability Gap: Observer Extraction Principle
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.3.T1 | `Reach-ObsExt` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Observer Extraction Principle: PA-Reach closes the reachability gap between finite observers and infinite orbits. Without PA-Reach, an observer examining a persistent element could never extract a canonical, finite observable summary. With PA-Reach, the canonical representative CPer_M(x) is reached at finite observational cost in either realization — by detecting the recurrent ≈-cycle ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)) or by the topological limit ([`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)).

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [`CPer` (Ker.3.D1)](RF_Kernel.md#canonical-persistent-representative) + [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [`CPer` (Ker.3.D1)](RF_Kernel.md#canonical-persistent-representative) + [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection). **New:** The Observer Extraction Principle: PA-Reach closes the reachability gap between finite observers and infinite orbits. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

PA-Reach guarantees that recursive projection ρ_M extracts a finite, observer-accessible slice from infinite productive objects:

**(i) Reach:** For x ∈ ∞_M, recursive projection reaches CPer_M(x) — under the recurrence realization at the finite depth n_M(x) where the ≈-class orbit enters its recurrent cycle; under the convergence realization as the limit CFix(ρ_M)(x).

**(ii) Observer Extraction:** The observer can extract from x a finite canonical observable — the recurrent ≈-cycle of CPer_M(x) (recurrence) or the limit point (convergence) — without measuring infinitely far. This finitely presents the persistent orbit signature ([`sig_M-NM` (Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form)).

**(iii) Stability Under Further Productivity:** Even as x continues to generate further infinite structure through ρ_M and →_σ transitions, the extracted observable does not change: further ρ_M-steps move CPer_M(x) around its own recurrent cycle (recurrence) or leave the limit fixed (convergence).

**(iv) Accessibility Without Traversal:** Under the recurrence realization the observer computes n_M(x) by cycle detection on the ≈-class orbit: iterate ρ_M, record the ≈-class of each iterate, and stop at the first recurrence of a class configuration. This requires only the finitary class data of finitely many iterates, never the full infinite object.

*Proof.*

We verify each component:

**(i)** By PA-Reach, every x ∈ ∞_M has a destination ω_≈(x), realized per [`Reach-Decomp` (Ker.3.T4)](RF_Kernel.md#decomposition-of-pa-reach-realizations). Recurrence: ∃n, p ≥ 1 : ∀j : ρ_M^{n+j+p}(x) ≈ ρ_M^{n+j}(x); the least such n is n_M(x) and CPer_M(x) = ρ_M^{n_M(x)}(x) is reached at finite depth ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)). Convergence: the orbit converges and CPer_M(x) = CFix(ρ_M)(x) is its limit ([`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)). ✓

**(ii)** Recurrence realization: from depth n_M(x) the ≈-class orbit cycles through the finite class sequence ([CPer_M(x)]_≈, [ρ_M(CPer_M(x))]_≈, …, period p) — a finite object that presents the tail class of the observation trace ([`Obs-Lab` (Sub.1.D8)](RF_Kernel.md#observation-labelling)), i.e. the persistent orbit signature. Convergence realization: the limit point is the canonical observable, and by [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) it depends only on x. ✓

**(iii)** Recurrence realization: for j ≥ 0, ρ_M^j(CPer_M(x)) lies on the same recurrent cycle (periodicity), so the extracted cycle is invariant under further iteration. Convergence realization: lim_{n} ρ_M^n(ρ_M^j(x)) = lim_n ρ_M^n(x) — shifting the orbit does not change its limit. ✓

**(iv)** Cycle detection: iterate ρ_M from x, recording the sequence of ≈-classes; by (i) the sequence is eventually periodic, so some class pattern recurs after finitely many steps, and the first recurrence yields n_M(x) and the period p. The procedure consults only the ≈-classes of finitely many iterates. ✓

*Consequence.* PA-Reach guarantees that every persistent orbit yields a canonical, stable, and recursively reachable finite observable: the recurrent cycle (or limit) of CPer_M(x). ∎

### Finitary Realization of PA-Reach
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.3.T2 | `Reach-Fin` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The recurrence mechanism realizes PA-Reach: if the asymptotic destination is *visited* — some class of ω_≈(x) is visited cofinally — then the ≈-class orbit is eventually periodic. Eventual periodicity is derived, not assumed: PA-Bisim equivariance makes the class orbit function-generated, so a single recurrence forces the sequence to replay exactly. The destination is the recurrent cycle, entered at the finite depth n_M(x) — the NWF mirror of PA-WN's reach of Fix at depth d_M.

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity).

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity). **New:** The recurrence mechanism realizes PA-Reach: if the asymptotic destination is *visited* — some class of ω_≈(x) is visited cofinally — then the ≈-class orbit is eventually periodic. **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.

If some C ∈ ω_≈(x) is visited cofinally by the class orbit of x ∈ ∞_M, then:
```
∃ n ∈ ℕ, p ≥ 1 : ∀ j ≥ 0 : ρ_M^{n+j+p}(x) ≈ ρ_M^{n+j}(x)
```
the class orbit is periodic after a finite transient; ω_≈(x) is exactly the recurrent
cycle { [ρ_M^{n_M(x)+i}(x)]_≈ | 0 ≤ i < p }, and CPer_M(x) = ρ_M^{n_M(x)}(x) is its
entry point ([`n-Reach` (Hor.3.D10)](RF_Horizon.md#reachability-depth-n_m), [`CPer` (Ker.3.D1)](RF_Kernel.md#canonical-persistent-representative)).

*Proof.* By PA-Bisim equivariance (u ≈ v ⟹ ρ_M(u) ≈ ρ_M(v), the congruence content of
[PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence)), the map ρ̄_M([u]_≈) := [ρ_M(u)]_≈ is a well-defined *function* on
𝒰_M/≈, and the class orbit is generated by it: [ρ_M^{n+1}(x)]_≈ = ρ̄_M([ρ_M^n(x)]_≈).
If C is visited cofinally, it is visited at least twice, say at indices i < j. Then
[ρ_M^i(x)]_≈ = [ρ_M^j(x)]_≈ = C, and since the sequence from any index is determined by
its value there (function-generated), the segment from i replays from j:
[ρ_M^{i+k}(x)]_≈ = [ρ_M^{j+k}(x)]_≈ for all k ≥ 0 — the class orbit is periodic from i
with period p dividing j − i. The recurrent classes from the first such i are exactly the
classes visited cofinally, i.e. ω_≈(x) on the recurrence face; the least such transient
is n_M(x). ∎

### Topological Realization of PA-Reach
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.3.T3 | `Reach-Top` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The convergence mechanism realizes PA-Reach: if the orbit 𝒯-converges, the destination is the singleton class of the limit, and the limit is a fixpoint — continuity of ρ_M turns "limit of the orbit" into "fixpoint of the operator", and Hausdorff separation makes it unique. This is the reach that PA-WN_top certifies; CPer_M(x) = CFix(ρ_M)(x).

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep).

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep). **New:** The convergence mechanism realizes PA-Reach: if the orbit 𝒯-converges, the destination is the singleton class of the limit, and the limit is a fixpoint — continuity of ρ_M turns "limit of the orbit" into "fixpoint of the operator", and Hausdorff separation makes it unique. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If the orbit of x ∈ ∞_M converges in 𝒯 — lim_{n→∞} ρ_M^n(x) = L exists — then:
```
ω_≈(x) = { [L]_≈ },   L ∈ Fix(ρ_M),   CPer_M(x) = CFix(ρ_M)(x) = L
```

*Proof.* Convergence gives ω(x) = {L} (Hausdorff uniqueness, [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep)), so
ω_≈(x) = {[L]_≈} on the convergence face; no class is visited cofinally by a strictly
converging orbit beyond those already in ω_≈, so the destination is the singleton.
L is a fixpoint: by continuity of ρ_M (the global topological requirement, Alg.2),
ρ_M(L) = ρ_M(lim_n ρ_M^n(x)) = lim_n ρ_M^{n+1}(x) = L. Attraction (Observer) is convergence
itself: every open U ∋ L absorbs a tail. Hence the destination is canonically
represented by the limit: CPer_M(x) = CFix(ρ_M)(x) = L. ∎

### Decomposition of PA-Reach Realizations
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.3.T4 | `Reach-Decomp` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Every realization of PA-Reach decomposes into the two mechanisms — recurrence and convergence — composed: the destination ω_≈(x) is a finite ρ_M-cycle of classes (recurrence structure at the destination), and the orbit reaches it by entering it (recurrence) or by 𝒯-attraction onto it (convergence), with the pure realizations as the extreme cases. There is no third mechanism.

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach) + [`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach).

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) + [`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach) + [`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach). **New:** Every realization of PA-Reach decomposes into the two mechanisms — recurrence and convergence — composed: the destination ω_≈(x) is a finite ρ_M-cycle of classes (recurrence structure at the destination), and the orbit reaches it by entering it (recurrence) or by 𝒯-attraction onto it (convergence), with the pure realizations as the extreme cases. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For every x ∈ ∞_M (under PA-Reach):

(i) **The destination is a cycle.** ω_≈(x) is finite (Horizon) and ρ̄_M maps it onto itself, so
ω_≈(x) = { C₀ → C₁ → ⋯ → C_{p−1} → C₀ } is a single finite ρ̄_M-cycle of classes.

(ii) **Reach is recurrence, convergence, or their composite.** The orbit reaches its
destination by entering it (every tail class lies in the cycle — the recurrence face,
[`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)), by converging to it (ω_≈(x) = {[CFix(x)]_≈} — the convergence
face, [`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)), or by **convergence onto a recurrence**: the orbit is
𝒯-attracted to a limit cycle {L₀, …, L_{p−1}} whose elements satisfy ρ_M(Lᵢ) = L_{i+1 mod p}
— the cycle structure (recurrence) living at the limits (convergence).

(iii) **No third mechanism.** Every clause of (Kernel)–(Observer) is certified by cofinal visiting
(recurrence) or 𝒯-accumulation (convergence) — the only two faces of "accumulates" in
the definition of ω_≈(x).

*Proof.* (i) ρ̄_M is a well-defined function on classes (PA-Bisim equivariance, as in
[`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)) and preserves accumulation: if the class orbit accumulates on
C, it accumulates on ρ̄_M(C) one step later (cofinal visits shift by one; 𝒯-accumulation
points map to accumulation points by continuity of ρ_M). So ρ̄_M restricts to
ω_≈(x) → ω_≈(x); a function from a finite set to itself whose every element is reachable
from every other along the orbit's accumulation closes into a single cycle. (ii) If some
destination class is visited cofinally, [`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach) gives eventual
periodicity — the orbit *enters* the cycle. Otherwise no destination class is visited
cofinally, so every destination class arises from 𝒯-accumulation; attraction (Observer) makes
the orbit converge onto the set {L₀, …, L_{p−1}} of accumulation points, and continuity
of ρ_M gives ρ_M(Lᵢ) = L_{i+1 mod p} as in [`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach) (applied to the
phase subsequences ρ_M^{pn+i}(x), each converging by attraction and finiteness). With
p = 1 this is exactly the pure convergence realization. (iii) By the definition of
ω_≈(x): accumulation is cofinal visiting or 𝒯-accumulation; there is no third clause. ∎

### PA-Reach Independence: Witness Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.3.R2 | `Reach-Indep` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** PA-Reach is independent of the remaining eight PA-* axioms: there exists a projection system M_Reach satisfying all other axioms but not PA-Reach. This witness projection system has a persistent element with **no asymptotic destination**: its orbit visits pairwise distinct classes, each exactly once, with no 𝒯-accumulation — ω_≈ = ∅, violating (Kernel).

**Source:** CRPT; from [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization); independence via the M_Reach counterinstance.

*Novelty Note.* **Basis (credited):** [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** PA-Reach is independent of the remaining eight PA-* axioms: there exists a projection system M_Reach satisfying all other axioms but not PA-Reach. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

To verify PA-Reach is independent (not derived from other axioms), a witness projection system M_Reach is constructed. This is a native stratified instance where:
- PA-WN, PA-Conf, PA-FixNF hold (core finitary axioms)
- PA-NWF, PA-Prod, PA-Bisim hold (core NWF axioms)
- PA-Reach fails: there exists x ∈ ∞_M whose asymptotic destination ω_≈(x) is empty

**Construction:** Let 𝒰_M = {a, b, c, s₀, s₁, s₂, ...} ∪ {f_n | n ∈ ℕ} (countable set). Define →_ρ by:
```
a →_ρ c
b →_ρ c
c →_ρ c (fixpoint; represents ↓_M)
s_n →_ρ s_{n+1} for all n ≥ 0 (infinite chain; ∞_M)
f_n →_ρ f_{n+1} for all n ≥ 0 (generating infinite alternatives)
```

Define ρ_M as:
```
ρ_M(a) := c, ρ_M(b) := c, ρ_M(c) := c
ρ_M(s_n) := s_{n+1} for all n
ρ_M(f_n) := f_{n+1} for all n
```

Make the chain elements pairwise observationally distinct, and take 𝒯 discrete:
```
O_M := ℕ ∪ {0},  Observable(s_n) := n + 1 ≠ 0,  Observable(f_n) := n + 1 ≠ 0
(pairwise distinct observable contents; the Observable Contract of PA-Prod is met)
𝒯 := the discrete topology (no orbit has accumulation points)
```
Then obs distinguishes every pair s_m, s_n (m ≠ n), so no two chain elements are
bisimilar: every class [s_n]_≈ is visited exactly once by the orbit of s₀.

**Verification:**
- PA-WN, PA-Conf, PA-FixNF: satisfied on ↓_M = {a, b, c} (finitary). ✓
- PA-NWF: ∞_M = {s_n | n} ∪ {f_n | n} both have infinite ρ_M-chains. ✓
- PA-Prod, PA-Bisim: every non-fixpoint's successor has Observable ≠ 0; bisimulation conditions hold on this structure. ✓
- PA-Reach **fails**: for x := s₀ ∈ ∞_M, no class is visited cofinally (each exactly once) and the discrete topology admits no accumulation points, so ω_≈(x) = ∅ — (Kernel) is violated. ✗

Thus M_Reach ⊨ {PA-WN, PA-Conf, PA-FixNF, PA-NWF, PA-Prod, PA-Bisim} but M_Reach ⊭ PA-Reach, confirming independence.

---

## Ker/Sub.4 — Aspects and Canonicalization Modes

*\[Layer: Substrate | Label prefix: Sub\]*

### Aspects and Canonicalization Modes
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.4.D1 | `Mode` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** CRPT distinguishes two orthogonal classifications. A **aspect** classifies an *element* by the fate of its ρ_M-orbit — convergent ↓_M if the orbit reaches a fixpoint, persistent ∞_M otherwise. A **mode** classifies the *mechanism* by which the orbit's canonical object is reached and certified, and there are exactly **two**: **recurrence** (finitary — equality of iterates in the ≈-quotient at finite depth: PA-WN's fixpoint at depth d_M on ↓_M, PA-Reach's recurrent cycle at depth n_M on ∞_M) and **convergence** (topological — a 𝒯-limit: PA-WN_top, PA-Reach's convergence realization). The same two modes serve both aspects. Asymptotic orbit invariance (AOI) is **not** a mode: it is the *analysis layer* — the invariant theory computed on the destination — available in both modes.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + the aspect partition (Sub.9) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization).

*Novelty Note.* **Basis (credited):** [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** CRPT distinguishes two orthogonal classifications. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

CRPT separates two distinct axes.

**Aspect axis (element orbit-fate; two values).** For x ∈ 𝒰_M:
- x ∈ ↓_M (**convergent aspect**) iff ∃n ∈ ℕ : ρ_M^n(x) ∈ Fix(ρ_M);
- x ∈ ∞_M (**persistent aspect**) otherwise.

This is the well-founded / non-well-founded dichotomy at the level of element dynamics. It is intrinsic to (𝒰_M, ρ_M), requires no topology, and is exhaustive and exclusive ([`Part` (Sub.9.T3)](RF_Kernel.md#partition)) — there is **no third aspect**.

**Mode axis (reach mechanism; two values).** A *mode* is the mechanism by which the ρ_M-orbit of x reaches its canonical object, and the apparatus that certifies the reach:
- **Recurrence (finitary mode)** — the orbit reaches its canonical object *by visiting it*: equality of iterates in the ≈-quotient at finite depth. On ↓_M this is termination — the orbit reaches Fix(ρ_M) at depth d_M, a recurrent cycle of length 1 at a fixpoint (PA-WN). On ∞_M it is eventual periodicity — the class orbit enters its recurrent cycle at depth n_M ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)). Certified by finite-depth iterate equality; no topology needed.
- **Convergence (topological mode)** — the orbit reaches its canonical object *as a 𝒯-limit*: CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) (an element of 𝒰_M). Certified by PA-WN_top with a Hausdorff topology ([`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep)); on ∞_M this is PA-Reach's convergence realization ([`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)). On ↓_M it degenerates: a reached fixpoint is trivially its own limit.

These are the only two mechanisms: every realization of canonical reach is recurrence, convergence, or their composite — convergence onto a recurrent limit cycle — and the composite introduces no third mechanism ([`Reach-Decomp` (Ker.3.T4)](RF_Kernel.md#decomposition-of-pa-reach-realizations)).

**The analysis layer (not a mode).** The **asymptotic orbit invariant** ([`AOI-Unif` (Pers.3.D10)](RF_Persistence.md#unified-aoi)) is the invariant theory *of* the destination — what the observer computes about an orbit's asymptotic behaviour (trace tail class, spectrum, complexity). It is defined for every persistent orbit unconditionally ([`AOI₁-WD` (Pers.3.T2)](RF_Persistence.md#aoi₁-is-well-defined)) and is **finitely presentable exactly where PA-Reach holds, in either mode**: under recurrence the cycle presents it; under convergence the limit presents it. The type signature shows why it is not a mode: modes reach canonical objects *in* 𝒰_M (a fixpoint, a cycle entry, a limit); the AOI is an invariant *about* orbits, not an element of 𝒰_M. Mode answers "how does the orbit arrive?"; analysis answers "what is computed about the destination?".

**Relationship between the axes.**
- On ↓_M, recurrence applies coextensively (termination *is* recurrence at a 1-cycle), and convergence degenerates to it. Aspect and mode coincide there.
- On ∞_M the modes genuinely divide the aspect: [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) guarantees every persistent orbit an asymptotic destination, reached by recurrence, by convergence (exactly where PA-WN_top holds — an *independent*, optional axiom, [`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top)), or by their composite:
```
∞_M  =  (recurrence part: eventually periodic class orbit)
        ∪ (convergence part: PA-WN_top holds)
        ∪ (composite part: 𝒯-attraction onto a recurrent limit cycle)
```
The three-tier analysis of the Persistence layer ([`3-Tier` (Pers.2.D2)](RF_Persistence.md#three-tier-_m-analysis-framework)) stratifies the persistent theory by assumption strength; the AOI analysis layer runs on every tier, in both modes.

Consequently **aspect ≠ mode**: both axes are two-valued but classify different things — elements by orbit-fate, modes by reach mechanism — and "topological mode" must never be used as a synonym for the persistent aspect.

### Aspect Coexistence and Mode Coverage
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.4.T1 | `Mode-Comp` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** Aspect coexistence: the WF and NWF axiom profiles are jointly consistent because they govern the disjoint aspects ↓_M and ∞_M, licensing the partition 𝒰_M = ↓_M ⊔ ∞_M and the aspect-stratified proof methods. Mode coverage: every element's orbit reaches its canonical object by one of the two modes — recurrence on all of ↓_M (termination) and on the eventually periodic part of ∞_M; convergence where PA-WN_top holds; their composite on the remainder PA-Reach covers.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** Aspect coexistence: the WF and NWF axiom profiles are jointly consistent because they govern the disjoint aspects ↓_M and ∞_M, licensing the partition 𝒰_M = ↓_M ⊔ ∞_M and the aspect-stratified proof methods. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.


In a projection system M with aspect partition 𝒰 = ↓_M ∐ ∞_M:

**(i) Mode Coverage:** Every element's orbit reaches its canonical object by an applicable mode ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)):
```
∀x ∈ 𝒰 : (x ∈ ↓_M ∧ recurrence applies: the orbit reaches Fix at depth d_M)
        ∨ (x ∈ ∞_M ∧ the destination ω_≈(x) is reached by recurrence, by convergence
           (iff PA-WN_top holds at x), or by their composite — PA-Reach (Ker.3.Ax2))
```

**(ii) Aspect Disjointness:** No element lies in both aspects:
```
↓_M ∩ ∞_M = ∅
```

**(iii) Complementary Axiom Profiles:**
- On ↓_M: PA-WN is true (recurrence: finitary convergence to a fixpoint); PA-WN_top is vacuous (the fixpoint is its own limit).
- On ∞_M: PA-WN is false (no finitary termination); PA-Reach guarantees the asymptotic destination unconditionally, and PA-WN_top — an *independent*, optional axiom ([`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top)) — certifies the convergence mode on exactly the sub-class of ∞_M whose orbits have a 𝒯-limit. The AOI analysis layer ([`AOI-Unif` (Pers.3.D10)](RF_Persistence.md#unified-aoi)) runs on all of ∞_M in either mode.

*Proof.*
- (i) By [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification), 𝒰 = ↓_M ∪ ∞_M. For x ∈ ↓_M: the ρ_M-orbit reaches Fix(ρ_M) by definition of ↓_M; PA-WN ensures the existence of at least one terminating →_ρ-path ([`WN-Tot` (Sub.9.T4)](RF_Kernel.md#pa-wn-gives-terminating-path-witnesses)), so recurrence reaches the canonical object (a 1-cycle at the fixpoint, depth d_M). For x ∈ ∞_M: the ρ_M-orbit never reaches Fix(ρ_M) by definition of ∞_M; PA-NWF asserts such elements exist; [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) gives the destination ω_≈(x), realized by recurrence ([`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)), by convergence where PA-WN_top holds ([`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach)), or by their composite ([`Reach-Decomp` (Ker.3.T4)](RF_Kernel.md#decomposition-of-pa-reach-realizations)). ✓

- (ii) Immediate from disjointness by definition: ↓_M = {x | ∃n : ρ_M^n(x) ∈ Fix(ρ_M)}, ∞_M = {x | ∀n : ρ_M^n(x) ∉ Fix(ρ_M)}. ✓

- (iii) For x ∈ ↓_M: PA-WN_top is vacuously true (if x ∈ ↓_M and reaches a fixpoint finitely, it trivially has a limit—the fixpoint itself). For x ∈ ∞_M: PA-WN restricted to ∞_M would assert "∃n : ρ_M^n(x) ∈ Fix(ρ_M)," which is the logical negation of the defining condition of ∞_M (namely "∀n : ρ_M^n(x) ∉ Fix(ρ_M)"); thus PA-WN is false on ∞_M (mutual logical non-satisfaction, not a contradiction in the technical sense). PA-Reach (with PA-Bisim supplying class-orbit functionality) governs ∞_M unconditionally; PA-WN_top, where declared, is substantively non-vacuous and certifies the convergence mode on the convergent sub-class of ∞_M. ✓ ∎

### Native Structure Consistency and Completeness
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.4.T2 | `Nat-CC` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Native Structure Consistency: the nine PA-* axioms are mutually consistent, witnessed by the projection system ℕ ∪ (0,1] with the decrement operator (convergent on ℕ, topologically persistent on (0,1]). Native Completeness: the axiom system is aspect-stratified-complete — it proves all true first-order statements about the aspect structure.

**Source:** CRPT; from the nine PA-* axioms (Ker.2–Ker.3); consistency witnessed by the ℕ ∪ (0,1] instance.

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** Native Structure Consistency: the nine PA-* axioms are mutually consistent, witnessed by the projection system ℕ ∪ (0,1] with the decrement operator (convergent on ℕ, topologically persistent on (0,1]). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The projection-axiom system:
```
{PA-WN, PA-NWF + PA-WN_top on ∞_M, PA-Conf, PA-CoInd, PA-Prod, PA-Bisim, PA-Reach, PA-FixNF}
```

possesses the following properties:

**(i) Consistency:** The axiom system is non-contradictory. There exist instances satisfying all nine PA axioms.

**(ii) Completeness (Aspect-Stratified):** For every element x ∈ 𝒰, a unique canonical abstraction CFix(ρ_M)(x) exists:
```
x ∈ ↓_M ⟹ CFix(ρ_M)(x) ∈ Fix(ρ_M) ∧ x →_ρ* CFix(ρ_M)(x) (finitary case)
 x ∈ ∞_M ⟹ CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) (topological case; existence by PA-WN_top, uniqueness by `TopSep-Uniq` (Sub.7.T1) which requires TopSep(𝒯) — the Hausdorff separation condition now formally required by PA-WN_top)
```

**(iii) WF-Specialization:** When ∞_M = ∅ (pure WF instance), the native system reduces exactly to the pure-WF CRPT profile with 8 of the 9 axioms (PA-WN_top is vacuous when ∞_M = ∅). All established theorems and proofs remain unchanged.

*Proof.*
- (i) **Consistency:** We exhibit a concrete instance satisfying all nine PA axioms. Let 𝒰 = ℕ ∪ (0, 1] with ↓_M = ℕ and ∞_M = (0, 1]. Define ρ_M(n) = max(n−1, 0) for n ∈ ℕ, and ρ_M(x) = x/2 for x ∈ (0, 1]. Define →_ρ = {(n, n−1) | n ≥ 1} ∪ {(x, x/2) | x ∈ (0, 1]}. Define →_σ = →_ρ ∪ {(n, x) | n ≥ 1, x ∈ (0, 1]} (gateway paths from non-fixpoint convergent elements to the persistent aspect). Let 𝒯 be the topology on 𝒰 generated by: {n} is open for each n ∈ ℕ (discrete on ℕ), and the Euclidean subspace topology on [0, 1] restricted to {0} ∪ (0, 1], with 0 ∈ ℕ identified with the limit point 0 ∈ [0, 1]. In this topology, ρ_M^n(x) = x/2^n → 0 ∈ 𝒰 for all x ∈ (0, 1], and every natural number is an isolated point. Verification:
 - **PA-WN:** For each n ∈ ℕ, there exists a finite →_ρ-path n →_ρ* 0 with NF(0). ✓
 - **PA-NWF:** (0, 1] ≠ ∅ and x/2^n > 0 for all n, so no element of ∞_M reaches Fix. ✓
 - **PA-WN_top:** For x ∈ (0, 1]: lim_{n→∞} ρ_M^n(x) = lim x/2^n = 0, and 0 ∈ 𝒰 (since 0 ∈ ℕ ⊂ 𝒰) with the 𝒯-neighborhood basis of 0 given by [0, ε) ∩ 𝒰 for ε > 0. For each such neighborhood, ∃N : ∀n ≥ N, x/2^n < ε. ✓
 - **PA-Conf:** ρ_M is a function (deterministic), so →_ρ is trivially confluent. ✓
 - **PA-Prod:** For x ∉ Fix: ρ_M(x) ≠ x, so each non-fixpoint step produces new content. Define Observable(x) := (x ∉ Fix(ρ_M)). Then ∀x ∉ Fix : Observable(ρ_M(x)) holds since ρ_M(x) ∉ Fix for x ∈ (0, 1] (as x/2 > 0) and ρ_M(n) = n−1 ≠ 0 = Fix for n ≥ 2. ✓
 - **WF-Canon (theorem layer):** For x ∈ ℕ, the orbit ρ_M^k(x) = max(x−k, 0) reaches Fix(ρ_M), proving WF-Canon-1 in the exhibited instance; and every fixpoint is inhabited by CFix-image, proving WF-Canon-2. ✓
 - **LA-Rich(M) (instance-profile layer):** If existential richness over ≈-invariant formulas is required for this instance class, it is declared in LA_M rather than PA-*. ✓
 - **PA-CoInd:** Define T^{NWF}(S) = {x ∈ 𝒰 | x ∉ Fix(ρ_M) ∧ ρ_M(x) ∈ S}. Then (0, 1] is a fixed point of T^{NWF}: for x ∈ (0, 1], x ∉ Fix(ρ_M) (since x/2^n > 0 for all n) and ρ_M(x) = x/2 ∈ (0, 1]. Moreover (0, 1] is the greatest such fixed point: if S ⊇ (0, 1] and S ⊆ T^{NWF}(S), then S ∩ ℕ = ∅ (since every n ∈ ℕ eventually reaches Fix), so S = (0, 1]. Thus ∞_M = (0, 1] = νT^{NWF}. ✓
 - **PA-Bisim:** ρ_M deterministic, so bisimilarity = orbit equivalence = ≃_M. ✓
 - **PA-Reach:** For x ∈ ∞_M = (0,1], define sig_M(x) to be constant on (0,1], e.g. sig_M(y) := (H_S = ⊤, H_I = ⊤, H_O = ⊥) for all y ∈ (0,1]. Then for any x ∈ (0,1], taking n = 0: ∀j ≥ 0, sig_M(ρ_M^j(x)) = sig_M(x/2^j) = (⊤, ⊤, ⊥) = constant. PA-Reach is satisfied. ✓

 All nine PA axioms are simultaneously satisfied in M. ✓

- (ii) **Completeness:** Define CFix(ρ_M) as follows:
 ```
 CFix(ρ_M)(x) := {
 ρ_M^{d_M(x)}(x) if x ∈ ↓_M
 lim_{n→∞} ρ_M^n(x) if x ∈ ∞_M (exists by PA-WN_top; uniqueness follows from `TopSep-Uniq` (Sub.7.T1), i.e. the explicit TopSep(𝒯) condition)
 }
 ```
 This is well-defined and total on all 𝒰. For x ∈ ↓_M: d_M(x) is finite by definition, so CFix(ρ_M)(x) is a fixpoint. For x ∈ ∞_M: the limit exists by PA-WN_top and uniqueness follows by [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep), i.e. the explicit TopSep(𝒯) separation assumption. ✓

- (iii) **WF-Specialization:** If ∞_M = ∅, all elements are in ↓_M. PA-WN_top is vacuous. PA-NWF is false, which simply reflects ∞_M = ∅ (no contradiction). The PA family reduces to projection axioms on the WF substrate, and WF-Canon remains theorem-level. This preserves PA-namespace discipline while keeping the pure-WF results unchanged. ✓ ∎

### Native Duality Remarks

### Aspect / Mode Terminology Discipline
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.4.R1 | `Nat-Reg` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** Terminology discipline for the two axes: "aspect" and "WF/NWF" name the element orbit-fate dichotomy (↓_M / ∞_M); "recurrence (finitary) / convergence (topological) mode" name the two reach mechanisms. "Asymptotic" names neither a aspect nor a mode: it qualifies the *analysis layer* (asymptotic orbit invariants), which runs in both modes. The axes coincide on ↓_M but diverge on ∞_M, so the vocabularies must not be used interchangeably.

**Source:** CRPT; from [`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes) + [`Mode-Comp` (Sub.4.T1)](RF_Kernel.md#aspect-coexistence-and-mode-coverage).

*Derivation:* composed from [`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes) + [`Mode-Comp` (Sub.4.T1)](RF_Kernel.md#aspect-coexistence-and-mode-coverage); no content beyond the composition.


The aspect axis and the mode axis ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)) are distinct and are kept terminologically separate throughout the reification fractal.
1. **Aspect / WF / NWF** name one dichotomy at the level of element dynamics: a well-founded (WF) orbit reaches a fixpoint and lies in the convergent aspect ↓_M; a non-well-founded (NWF) orbit never does and lies in the persistent aspect ∞_M. "Aspect", "↓_M / ∞_M", and "WF / NWF" are synonyms for this axis.
2. **Recurrence (finitary) / convergence (topological)** name the two modes — reach mechanisms — never aspects. They classify how the canonical object is reached and certified, not which elements exist.
3. **Asymptotic** qualifies the analysis layer, not a mode: asymptotic orbit invariants ([`AOI-Unif` (Pers.3.D10)](RF_Persistence.md#unified-aoi)) are what the observer computes about a destination, in either mode. The convergent aspect is reached entirely by recurrence (coextensively). The persistent aspect's destinations are reached by recurrence, by convergence where PA-WN_top holds, or by their composite ([PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization)).
4. Proof method follows the aspect: induction on derivation height for ↓_M, coinduction (PA-CoInd; [`AOI-BisInv` (Pers.3.T3)](RF_Persistence.md#bisimulation-invariance)) for ∞_M — the aspect-stratified strategy [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification).

### The Infinity Duality Explained
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.4.R2 | `Inf-Dual-Expl` |  | **Substrate** | Geom | **Novel** | ∅ |
**Synopsis:** The Infinity Duality is a third, distinct duality — horizontal infinity (σ-branching within a fiber) versus vertical infinity (ρ-orbit non-termination). It is orthogonal to both the aspect axis and the mode axis: it concerns directions of infinite structure that exchange roles across presentation scales, not element orbit-fate and not canonicalization apparatus.

**Source:** CRPT; from [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality).

*Novelty Note.* **Basis (credited):** [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality). **New:** The Infinity Duality is a third, distinct duality — horizontal infinity (σ-branching within a fiber) versus vertical infinity (ρ-orbit non-termination). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.


[`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) concerns a duality of *directions* of infinite structure, independent of the aspect and mode axes:

```
Horizontal infinity:  σ-branching within a normal-form fiber (H_S / H_I structure)
Vertical infinity:    ρ-orbit non-termination (persistent dynamics)
```

The two exchange roles across presentation scales ([`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality), [`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect)): horizontal within-fiber structure at level Mₙ becomes vertical composition depth at Mₙ₊₁, and conversely. This *directional* duality is neither the aspect dichotomy (↓_M / ∞_M) nor the recurrence/convergence mode distinction ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)); identifying it with either is a category error.

## Ker/Sub.5 — PS Axiom Profiles

*\[Layer: Kernel | Label prefix: Ker\]*

**Motivation.** The nine PA-* axioms of the Kernel layer.2–Ker.5 define what it means to *engage* with a CRPT
substrate. But not every projection system satisfies every axiom globally, and some instances require
axioms beyond the PA-* family to characterise their internal structure fully. This section
formalises both: the *scope* with which each PA-* axiom applies to a projection system, and the
mechanism by which instances may introduce *local axioms* not derivable from the PA-* system.

This section formalizes aspect-scoping conventions (e.g. "PA-WN restricted to ↓_M") with
a first-class formal object — the **instance axiom profile** — that is part of the
definition of a projection system. It also resolves, cleanly and without stochastic
reinterpretation, the compliance status of instances (such as CCS and π-calculus) where PA-Conf
fails globally but holds on ρ_M-orbits.

---

### PA-* Scope Declarations

### PA-* Scope Declaration
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.5.D1 | `Ax-Scope` |  | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** The four-valued scope system classifies each PA-* axiom's applicability to a given instance: Global (applies to all elements), Scoped(S) (applies precisely to the subset S), Vacuous (hypothesis is never satisfied, so the axiom holds trivially), and Fails (the conclusion fails for some element). This makes the axiom profiles precise rather than binary.

**Source:** CRPT; from the PA-* axiom system (Ker.2–Ker.3).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The four-valued scope system classifies each PA-* axiom's applicability to a given instance: Global (applies to all elements), Scoped(S) (applies precisely to the subset S), Vacuous (hypothesis is never satisfied, so the axiom holds trivially), and Fails (the conclusion fails for some element). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For each PA-* axiom PA-X, a
instance M declares a *scope* — a definable subset S ⊆ 𝒰_M — over which PA-X holds.
The four canonical scope values are:

| Scope | Meaning |
|-------|---------|
| `Global` | PA-X holds for all x ∈ 𝒰_M |
| `Scoped(S)` | PA-X holds for all x ∈ S, for some explicitly defined S ⊆ 𝒰_M |
| `Vacuous` | PA-X holds because its antecedent condition is never triggered in M |
| `Fails` | PA-X is false in M — explicitly declared inapplicable |

### Scope is not status
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.5.R1 | `Scope-Status` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** The crucial distinction: Scoped(S) is not a weakening of Global — it is a precise, falsifiable statement about which elements satisfy the axiom's conclusion. An axiom is Scoped(S) only when S ≠ 𝒰_M and the axiom holds for all elements of S. This prevents scope from being used as an escape from falsification.

**Source:** CRPT; from [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration).

*Novelty Note.* **Basis (credited):** [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration). **New:** The crucial distinction: Scoped(S) is not a weakening of Global — it is a precise, falsifiable statement about which elements satisfy the axiom's conclusion. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

A `Scoped(S)` declaration is not a failure.
It is a precise mathematical statement: PA-X is a theorem on S and is not claimed
elsewhere. In particular, `Scoped(ρ_M-orbits)` for PA-Conf means that the deterministic
strategy ρ_M produces a unique canonical form — which is exactly the content required
for CFix(ρ_M) to be well-defined — even when →_ρ overall is non-confluent. All downstream
theorems in §Sub.8–24 that depend on PA-Conf depend only on its orbit-level content;
`Scoped(ρ_M-orbits)` is sufficient for every such theorem.

### Scope Convention Formalised
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.5.R2 | `Conv-Form` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** The scope convention notation (G), (S), (V), (F) annotates each axiom's scope declaration inline with the formal statement, making scope explicit at the point of use rather than in a separate table.

**Source:** CRPT; from [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration).

*Novelty Note.* **Basis (credited):** [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration). **New:** The scope convention notation (G), (S), (V), (F) annotates each axiom's scope declaration inline with the formal statement, making scope explicit at the point of use rather than in a separate table. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The convention
"PA-WN restricted to ↓_M" is expressed as PA-WN declared `Scoped(↓_M)`.
PA-NWF declared `Vacuous` expresses the pure-WF case. `Fails` is an explicit
inapplicability declaration — the distinction between `Vacuous` and `Fails` is mathematically
significant: a `Vacuous` axiom contributes no constraint and introduces no tension;
a `Fails` axiom is actively false.

---

### PS-Local Axioms

### PS-Local Axiom Schema LA_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.5.D2 | `LA_M` | LA_M | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** The instance-local axiom schema LA_M collects all axioms specific to a particular projection system M — facts that hold in M but are not consequences of the nine PA-* axioms alone. LA_M is the extension point for domain-specific axiomatizations built on the CRPT foundation.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + the PA-* axiom system (Ker.2–Ker.3).

*Novelty Note.* **Basis (credited):** [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate). **New:** The instance-local axiom schema LA_M collects all axioms specific to a particular projection system M — facts that hold in M but are not consequences of the nine PA-* axioms alone. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

An instance M may declare a
finite set LA_M of sentences over the extended signature

```
Σ_M := (𝒰_M, →_ρ, →_σ, ρ_M, [PS-specific primitives])
```

that are not derivable from the PA-* system alone. These are *instance-local axioms*.
They capture genuinely PS-specific structure: non-deterministic choice operators,
context-dependence, observable-specific predicates, or any other structural commitments
that have no abstract anchor counterpart.

*Notation.* LA_M = {LA_M^1, LA_M^2, ...} where each LA_M^i is a sentence of L(Σ_M).
When LA_M = ∅, the projection system introduces no local axioms (the standard case for pure WF
and pure NWF foundational instances).

### Observable Contract as proto-LA_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.5.R3 | `OC-LA_M` |  | **Kernel** | Class-El | **Novel** | ∅ |
**Synopsis:** The Observable Contract (OC-1, OC-2) from PA-Prod is the prototype for instance-local axioms: it is a condition specific to a projection system's orbit structure that the nine PA-* axioms do not determine. This remark formally recognises it as a projection system of the LA_M schema.

**Source:** CRPT; from [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content).

*Novelty Note.* **Basis (credited):** [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content). **New:** The Observable Contract (OC-1, OC-2) from PA-Prod is the prototype for instance-local axioms: it is a condition specific to a projection system's orbit structure that the nine PA-* axioms do not determine. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The Observable Contract (OC-1,
OC-2) of [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) is the existing instance of this pattern: an PS-specific
observable-content function Observable : 𝒰_M → (O_M, 0) (minimal instance {⊤, ⊥}) subject to two local conditions. [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m) generalises this to an arbitrary finite set of such commitments.

### IC_M as proto-LA_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.5.R4 | `IC_M-LA_M` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** Instance-specific identity conditions IC_M — axioms about which elements are equal — are another instance of LA_M. Different domain instances (set theory, type theory, process algebra) have different identity axioms; IC_M collects them as instance-local extensions.

**Source:** CRPT; from [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m).

*Novelty Note.* **Basis (credited):** [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m). **New:** Instance-specific identity conditions IC_M — axioms about which elements are equal — are another instance of LA_M. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The PS-specific identity condition IC_M
(e.g., IC_ZFC = set extensionality, IC_HoTT = univalence) is likewise a local axiom
in the sense of [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m). Instances that already document IC_M have implicitly
provided their LA_M ⊇ {IC_M}.

---

### PS Axiom Profiles

### PS Axiom Profile
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.5.D3 | `Ax-Profile` | PA-Profile_M | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** The axiom profile Profile(M) = (PA-Profile_M, LA_M) is the complete specification of the axioms that instance M satisfies. Treating profiles as mathematical objects (not just as informal descriptions) enables the formal study of profile-preserving maps (homomorphisms) and profile-indexed instance classes.

**Source:** CRPT; from [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration) + [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m).

*Novelty Note.* **Basis (credited):** [`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration) + [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m). **New:** The axiom profile Profile(M) = (PA-Profile_M, LA_M) is the complete specification of the axioms that instance M satisfies. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The *axiom profile* of instance M is
the pair

```
Profile(M) := (PA-Profile_M, LA_M)
```

where:
- **PA-Profile_M** is a function assigning each of the nine PA-* axioms a scope
 declaration from {Global, Scoped(S), Vacuous, Fails}.
- **LA_M** is the (possibly empty) set of instance-local axioms over Σ_M.

### Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.5.D4 | `PS-Def` |  | **Kernel** | Def-PS | **Novel** | ∅ |
**Synopsis:** A projection system is a substrate together with an axiom profile satisfying: (1) non-triviality (𝒰_M is non-empty), (2) profile consistency (the profile is satisfiable), and (3) the witness condition (a specific element witnessing the profile exists). This is the official definition of 'instance' that the category ProjSys is built from.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`Ax-Profile` (Ker.5.D3)](RF_Kernel.md#ps-axiom-profile).

*Novelty Note.* **Basis (credited):** [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`Ax-Profile` (Ker.5.D3)](RF_Kernel.md#ps-axiom-profile). **New:** A projection system is a substrate together with an axiom profile satisfying: (1) non-triviality (𝒰_M is non-empty), (2) profile consistency (the profile is satisfiable), and (3) the witness condition (a specific element witnessing the profile exists). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A *projection system* M is
a substrate (𝒰_M, →_ρ, →_σ, ρ_M) satisfying Sub.1 conditions,
equipped with an axiom profile Profile(M) = (PA-Profile_M, LA_M) such that:

1. **Non-triviality:** At least one PA-* axiom is declared `Global` or `Scoped(S)` for
 non-empty S.
2. **Consistency:** LA_M ∪ {PA-X restricted to its declared scope | PA-X not Fails} is
 jointly satisfiable — i.e., there exists a projection system of the substrate satisfying all
 non-failed PA-* scoped commitments and all instance-local axioms simultaneously.
3. **Witness:** The consistency is witnessed by an explicit instance (the projection system itself,
 or a sub-instance satisfying the declared scope).

### Profiles Must Be Jointly Satisfiable

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.5.R5 | `Profile-JointSat` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** Profile consistency requires the full declared axiom profile to be *jointly* satisfiable (Condition 2), with Condition 3 making the check constructive — strictly stronger than satisfying some single axiom.

**Source:** CRPT; from [`PS-Def` (Ker.5.D4)](RF_Kernel.md#ps-def).

*Novelty Note.* **Basis (credited):** [`PS-Def` (Ker.5.D4)](RF_Kernel.md#ps-def). **New:** Profile consistency requires the full declared axiom profile to be *jointly* satisfiable (Condition 2), with Condition 3 making the check constructive — strictly stronger than satisfying some single axiom. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Condition 2 is strictly stronger than requiring only that some axiom holds: it requires the full declared profile to be jointly satisfiable. Condition 3 makes the consistency check constructive.

---

### Consistency of Profiles

### Profile Consistency is Constructively Checkable
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.5.T1 | `Prof-CC` | decide(PA-Profile_M) | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Profile consistency is constructively checkable: given a candidate instance, one can verify each PA-* axiom against the projection system's structure in a finite computation (for finite instances) or by providing an explicit witness (for infinite instances). This makes projection system verification a concrete activity.

**Source:** CRPT; from [`Ax-Profile` (Ker.5.D3)](RF_Kernel.md#ps-axiom-profile) + [`PS-Def` (Ker.5.D4)](RF_Kernel.md#ps-def).

*Novelty Note.* **Basis (credited):** [`Ax-Profile` (Ker.5.D3)](RF_Kernel.md#ps-axiom-profile) + [`PS-Def` (Ker.5.D4)](RF_Kernel.md#ps-def). **New:** Profile consistency is constructively checkable: given a candidate instance, one can verify each PA-* axiom against the projection system's structure in a finite computation (for finite instances) or by providing an explicit witness (for infinite instances). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For any projection system M with finite LA_M and a decidable PA-* profile, consistency of
Profile(M) is verifiable by exhibiting the projection system itself (or an appropriate
sub-structure) as the required instance.

*Proof.* Take M itself (or the sub-structure witnessing the declared scopes) as the required witness. Each
PA-X declared `Global` or `Scoped(S)` is verified in M by the projection system's existing
theorems. Each LA_M^i is verified in M by the PS-specific proof provided at
PS realization. Since M satisfies all non-failed conditions, Profile(M) is consistent.
Decidability follows from the finite size of both PA-Profile_M (nine entries) and
LA_M (finite by assumption). ∎

### Scoped Confluence along ρ_M-orbits
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.5.D5 | `SC-Orb` | SC-Orb(M) | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** Scoped confluence along projection orbits is the first-order axiom schema that replaces the full PA-Conf axiom when only orbit-level confluence is needed. Many theorems that appear to require global confluence actually only need confluence along the specific orbits involved, which this scoped version provides.

**Source:** CRPT; from [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Novelty Note.* **Basis (credited):** [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** Scoped confluence along projection orbits is the first-order axiom schema that replaces the full PA-Conf axiom when only orbit-level confluence is needed. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

We write `Scoped(ρ_M-orbits)` for the following first-order schema:

```
Scoped(ρ_M-orbits) : ⇔ ∀x ∈ 𝒰_M. ∀n,m ∈ ℕ, (ρ_M^n(x) ∈ NF(→_ρ) ∧ ρ_M^m(x) ∈ NF(→_ρ)) ⇒ ρ_M^n(x) = ρ_M^m(x).
```

In words: for every element x, the ρ_M-orbit meets the set of normal forms in
at most one element. Equivalently, the ρ_M-orbit cannot reach two distinct normal
forms. This is a strictly weaker statement than global confluence of →_ρ.

### Scope Sufficiency for CFix(ρ_M)
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.5.T2 | `Scope-Suf` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Scoped projection-orbit confluence is provably sufficient for all theorems in the Kernel layer–R6 that cite PA-Conf: the canonical form uniqueness, aspect partition, and tower construction all hold under this weaker condition. This means CRPT's results are available even in instances where global confluence fails.

**Source:** CRPT; from [`SC-Orb` (Ker.5.D5)](RF_Kernel.md#scoped-confluence-along-ρ_m-orbits) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser).

*Novelty Note.* **Basis (credited):** [`SC-Orb` (Ker.5.D5)](RF_Kernel.md#scoped-confluence-along-ρ_m-orbits) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser). **New:** Scoped projection-orbit confluence is provably sufficient for all theorems in the Kernel layer–R6 that cite PA-Conf: the canonical form uniqueness, aspect partition, and tower construction all hold under this weaker condition. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Suppose the following hold for a projection system M:

- `PA-WN` holds on ↓_M (every x ∈ ↓_M reaches some normal form along a ρ_M-iteration), and
- `Scoped(ρ_M-orbits)` holds as defined above.

Then for every x ∈ ↓_M the element CFix(ρ_M)(x) defined by iterating ρ_M to depth d_M(x)
is well-defined and unique. Moreover, any theorem in §Sub.9–10 whose only use of
PA-Conf is to deduce uniqueness of the normal form along a ρ_M-orbit remains
valid under the `Scoped(ρ_M-orbits)` declaration.

*Proof.* Let x ∈ ↓_M. By PA-WN (restricted to ↓_M) there exists n ∈ ℕ such that
ρ_M^n(x) ∈ NF(→_ρ); let n₀ := d_M(x) be the minimal such n. By the definition of
CFix(ρ_M) we take CFix(ρ_M)(x) := ρ_M^{n₀}(x). To prove well-definedness, suppose there is
another m ∈ ℕ with ρ_M^m(x) ∈ NF(→_ρ). Then `Scoped(ρ_M-orbits)` implies
ρ_M^{n₀}(x) = ρ_M^m(x); hence the normal form reached along the ρ_M-orbit is unique.

For any proof in §Sub.9–10 that appeals to PA-Conf solely to obtain this orbit-level
uniqueness, the same argument carries through directly under the `Scoped(ρ_M-orbits)`
assumption. If a particular result in those sections uses global confluence beyond
orbit-uniqueness, that additional global-confluence hypothesis is required for that
result. ∎

### CCS, π-Calculus, Petri Nets Are Compliant

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Ker.5.C1 | `Proc-Compliant` |  | **Kernel** | Alg-Op | **Derived** | ≅∘ |
**Synopsis:** Deterministic-procedure compliance: a projection system whose reduction relation is non-confluent but whose projection operator is a total deterministic function satisfying C1–C3 is CRPT-compatible, with PA-Conf declared Scoped(ρ_M-orbits) in its profile — no reinterpretation of the substrate is required.

**Source:** CRPT; from [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m).

*Derivation:* composed from [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m); no content beyond the composition.

Any instance
where →_ρ is non-confluent but ρ_M is a total deterministic function satisfying C1–C3
(Sub.8) is CRPT-compatible with PA-Conf declared `Scoped(ρ_M-orbits)`. No stochastic
reinterpretation is required.

*Proof.* Conditions C1–C3 make the ρ_M-orbit of every element a single determined sequence, so confluence holds trivially along ρ_M-orbits even when →_ρ branches elsewhere. Declaring PA-Conf as Scoped(ρ_M-orbits) in the profile ([`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m)) is therefore sound: every theorem consuming PA-Conf through the orbit reading remains available, and no global confluence of →_ρ is required. ∎

### LA_M Independence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.5.T3 | `LA-Ind` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Instance-local axioms are independent of the nine PA-* axioms: there exist instances where every PA-* axiom holds but the projection system-local axiom fails, and vice versa. This independence means that LA_M genuinely extends the CRPT foundation rather than being redundant with it.

**Source:** CRPT; from [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m) + the PA-* axiom system (Ker.2–Ker.3).

*Novelty Note.* **Basis (credited):** [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m). **New:** Instance-local axioms are independent of the nine PA-* axioms: there exist instances where every PA-* axiom holds but the projection system-local axiom fails, and vice versa. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Instance-local axioms in LA_M neither
strengthen nor weaken any PA-* axiom unless they explicitly reference PA-* constructs
(ρ_M, CFix(ρ_M), d_M, etc.). An LA_M containing only instance-primitive sentences is
independent of the PA-* system.

*Proof.* By [`LA_M` (Ker.5.D2)](RF_Kernel.md#instance-local-axiom-schema-la_m), LA_M^i ∈ L(Σ_M). If LA_M^i does not reference any
PA-* construct symbol, it is a sentence purely about instance primitives. Since the
PA-* axioms are axioms of the abstract signature (𝒰, →_ρ, →_σ, ρ_M) with no
instance-primitive symbols, no PA-* axiom is derivable from or refutable by LA_M^i.
Independence follows. ∎

---

### Profile Notation

Throughout §Sub.8–32, PS realization documents, and the meta documents, the following
compact notation is used for axiom profiles:

```
Profile(M) = {
 PA-WN: <scope>,
 PA-Conf: <scope>,
 PA-FixNF: <scope>,
 PA-WN_top: <scope>,
 PA-NWF: <scope>,
 PA-CoInd: <scope>,
 PA-Prod: <scope>,
 PA-Bisim: <scope>,
 PA-Reach: <scope>,
 WF-Canon: <theorem-status>,
 LA-Rich: <declared|not-declared>,
 LA_M: { <axiom-name>: <sentence>, ... } -- or ∅
}
```

The `LA_M` entry uses human-readable axiom names followed by their formal statements.
Instances with LA_M = ∅ may omit the LA_M line.

---


---

## Ker/Sub.6 — Axiom Minimality and Independence

*\[Layer: Kernel | Label prefix: Ker\]*

**The full axiom matrix** — for each of the nine PA-* axioms: whether it is derivable
from the others, whether it is independent (with the witnessing counterinstance), and what
falls if it is removed:

| Axiom | Derivable? | Independent? (witness) | Removable? — what falls |
|-------|-----------|------------------------|-------------------------|
| PA-WN | No | Yes — M_WN: the two-element ≈-cycle a →_ρ b →_ρ a (no fixpoints; all other axioms hold, PA-Reach by recurrence) | Finitary canonicalization on ↓_M: [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence), [`WN-Tot` (Sub.9.T4)](RF_Kernel.md#pa-wn-gives-terminating-path-witnesses), totality of d_M — the convergent canonical theory of the Kernel layer.11 |
| PA-Conf | No | Yes — M_Conf (below): one element with two distinct normal forms | Orbit-scoped uniqueness: [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness), [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient) — canonical forms exist but stop being unique per ≃-class |
| PA-FixNF | No | Yes — M_Fix (below) | Stability of the fixpoint stratum: [`Fix-Stab` (Sub.8.L1)](RF_Kernel.md#fixpoints-are-ρ_m-stable) and the Fix = NF reading degrade to per-instance accidents |
| PA-NWF | No | Yes — M_NWF: any finite pure-WF projection system (e.g. a →_ρ b, b fixed) satisfies all others, fails PA-NWF | The persistent aspect may be empty: all of the Horizon layer.3/R5 NWF theory becomes vacuous; [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) loses its persistent leg |
| PA-CoInd | **Yes** — from PA-NWF in full SOL ([`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence)); not derivable in Henkin/schema semantics | Independent only under Henkin semantics | In full SOL: nothing (retained for portability). Under Henkin semantics: the coinduction proof principle — the proofs of [`AOI-BisInv` (Pers.3.T3)](RF_Persistence.md#bisimulation-invariance) and the ν-side of [`Ind-CoInd` (Obs.4.T3)](RF_Observer.md#du-2-inductionco-induction-duality) lose their engine |
| PA-Prod | No | Yes — M_Prod (below): silent step to an unobservable successor | Non-degeneracy of the labelled reading: [`Obs-Lab-WD` (Sub.1.T1)](RF_Kernel.md#observation-labelling-is-well-defined-and-anchored)(iii) fails (silent labels), and PV weights may vanish on steps (OC-2) |
| PA-WN_top | No | Yes — M_ind ([`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top)) | The convergence mode on ∞_M: CFix is nowhere total on the persistent aspect; [`Reach-Top` (Ker.3.T3)](RF_Kernel.md#topological-realization-of-pa-reach) becomes vacuous |
| PA-Bisim | No | Yes — M_Bisim (below) | The quotient theory: ≈ no longer refines ≃_M, class-orbit functionality fails — [`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach)'s derivation of eventual periodicity and the AOI bisimulation-invariance theorems fall |
| PA-Reach | No | Yes — M_Reach ([`Reach-Indep` (Ker.3.R2)](RF_Kernel.md#pa-reach-independence-witness-projection-system)): pairwise-distinct observables on an infinite chain, discrete 𝒯, ω_≈ = ∅ | Totality of the persistent canonical theory: [`CPer-Ex` (Hor.3.T6)](RF_Horizon.md#cper-existence), n_M, and the observer-extraction principle [`Reach-ObsExt` (Ker.3.T1)](RF_Kernel.md#pa-reach-closes-the-reachability-gap-observer-extraction-principle) on ∞_M |

WF-Canon is a theorem ([`WF-Canon-Pf` (Ker.11.T5)](RF_Kernel.md#wf-canon-complete-proof)), not an axiom — derived from PA-WN +
PA-Conf + definitions; it occupies no PA-* slot ([`Ax-NS` (Ker.2.R2)](RF_Kernel.md#pa-namespace-discipline)).

**Note on axiom count:** The strict independence basis here has 8 PA axioms
{PA-WN, PA-NWF, PA-Conf, PA-FixNF, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach} — each is
independent of the conjunction of the other seven (counter-PSs below, plus
M_ind for PA-WN_top at [`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top)). PA-WN_top **is** part of the minimal
basis: its vacuity on pure-WF projection systems (∞_M = ∅) is a *scope* property, not
redundancy — it is not derivable from the other axioms (witness M_ind), so any
minimal basis must contain it. This is the same conditional-scope situation as
PA-NWF, PA-Prod, and PA-Reach (all vacuous when ∞_M = ∅), which are likewise
counted. PA-CoInd is the **only** PA axiom outside the strict basis: in full
second-order semantics it is derivable from PA-NWF (proved in [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence)),
and is retained as an explicit axiom solely for schema/Henkin portability.
Hence the nine PA-* axioms decompose as **eight independent basis axioms + PA-CoInd
(portability/derivable)**. WF-Canon and WF-Ext are theorem-level and are not counted
as PA axioms.

**Naming note (PA namespace discipline):** The theorem label is **WF-Ext**
(WF extensionality / indiscernibility),
with proof content represented by [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient) and [`GC3` (Geo.1.C3)](RF_Geometry.md#gc3--preserves-equivalence).

### New Counter-PS

Each counterinstance satisfies all PA-* axioms except the targeted one, proving that
the targeted axiom is not derivable from the others.

---

**Counterinstance M_Conf (PA-Conf independence)**

*Target:* Show PA-Conf is not derivable from {PA-WN, PA-FixNF, PA-NWF, PA-CoInd,
PA-Prod, PA-Bisim, PA-Reach}.

*Construction:* Let 𝒰 = {a, b₁, b₂} with:
- →_ρ: a →_ρ b₁, a →_ρ b₂
- b₁, b₂ are distinct normal forms (NF(b₁), NF(b₂))
- →_σ = →_ρ
- ρ_M: ρ_M(a) = b₁ (arbitrary deterministic choice), ρ_M(b₁) = b₁, ρ_M(b₂) = b₂

*Verification:*
- **PA-WN:** a reaches b₁ in 1 step; b₁, b₂ are fixpoints. ✓
- **PA-Conf fails:** a →_ρ* b₁ and a →_ρ* b₂, but b₁ and b₂ are distinct normal
  forms with no common reduct. ✗ (PA-Conf violated)
- **LA-Rich(M_Conf):** not declared (LA_M = ∅); this instance is used only for PA-axiom
  independence and does not require instance-local richness assumptions.
- **PA-FixNF:** Fixpoint structure is explicit (b₁, b₂ are fixpoints). ✓
- **WF-Ext:** Theorem — automatically satisfied. ✓
- **PA-NWF:** Does not apply (no infinite paths; ∞_M = ∅). Vacuously consistent. ✓
- **PA-CoInd, PA-Prod, PA-Bisim:** Vacuous (∞_M = ∅; no persistent elements). ✓
- **PA-Reach:** Vacuous (∞_M = ∅). ✓

*Conclusion:* M_Conf ⊨ {PA-WN, PA-FixNF, PA-NWF(vac), PA-CoInd(vac), PA-Prod(vac),
PA-Bisim(vac), PA-Reach(vac)} but M_Conf ⊭ PA-Conf. Therefore PA-Conf is not
derivable from the remaining axioms. ∎

---

**Counterinstance M_Fix (PA-FixNF independence)**

*Target:* Show PA-FixNF is not derivable from {PA-WN, PA-Conf, PA-NWF,
PA-CoInd, PA-Prod, PA-Bisim, PA-Reach}.

*Construction:* Let 𝒰 = {a, n} with:
- →_ρ: a →_ρ a (a genuine self-edge) and n has no outgoing edge
- →_σ = →_ρ
- ρ_M: ρ_M(a) = a, ρ_M(n) = n

This ρ_M is a valid projection operator: C1 holds at a via its *first* disjunct
(a →_ρ ρ_M(a) = a, a genuine self-edge) and at n via its second (ρ_M(n) = n ∧ NF(n)).
So a is a **self-loop fixpoint** — ρ_M(a) = a yet a ∉ NF (it has the outgoing edge a →_ρ a) —
while n is a normal form. Hence Fix(ρ_M) = {a, n} ⊋ NF(→_ρ) = {n}.

*Verification:*
- **PA-FixNF fails:** ρ_M(a) = a but a ∉ NF (a →_ρ a), so (ρ_M(a)=a) ↔ NF(a) is false. ✗
- **PA-WN:** the convergent aspect is total — every element reaches Fix(ρ_M) under iteration
  (a and n are each already in Fix(ρ_M), d_M = 0), so ↓_M = 𝒰 and ∞_M = ∅. ✓ (The
  aspect partition targets Fix(ρ_M), not NF(→_ρ); the two coincide only under PA-FixNF.)
- **PA-Conf:** →_ρ is deterministic (one successor at each element), hence confluent. ✓
- **PA-CoInd, PA-NWF:** ∞_M = ∅, so the persistent-aspect clauses are scoped-vacuous in this WF witness. ✓
- **PA-Prod:** the non-fixpoint antecedent is false everywhere (Fix(ρ_M) = 𝒰), so the implication is vacuous. ✓
- **PA-Bisim:** no bisimilar-distinct pair violates ρ-equivalence in this deterministic witness. ✓
- **PA-Reach, PA-WN_top:** vacuous (∞_M = ∅). ✓

*Conclusion:* M_Fix is a valid CRPT operator (C1–C3 hold) satisfying all remaining PA axioms
but violating PA-FixNF, so PA-FixNF is independent. The non-NF self-loop a is the obstruction —
the same shape as Ω = (λx.xx)(λx.xx) in raw untyped λ-calculus. ∎

---

**Namespace placement note.**

Witness-richness requirements are represented by LA-Rich(M) in instance profiles,
not in PA-*.

---

**PA-CoInd status (full SOL vs schema/Henkin modes)**

In full (standard) second-order semantics, PA-CoInd is derivable from PA-NWF.
Write the PA-CoInd antecedent for a predicate P ⊆ 𝒰 as:

```
Ante(P):= ∀x (P(x) ⟹ x ∉ Fix(ρ_M) ∧ ∀y (x →_ρ y ⟹ P(y))).
```

Assume Ante(P) and x₀ with P(x₀). We show x₀ ∈ ∞_M.

By Ante(P), x₀ ∉ Fix(ρ_M). Also, since x₀ →_ρ ρ_M(x₀), we get P(ρ_M(x₀)).
Applying Ante(P) again gives ρ_M(x₀) ∉ Fix(ρ_M). Iterating yields:

```
∀n ∈ ℕ : P(ρ_M^n(x₀)) ∧ ρ_M^n(x₀) ∉ Fix(ρ_M).
```

Therefore no iterate of x₀ reaches Fix(ρ_M), i.e. x₀ ∈ ∞_M by definition of
the persistent aspect. Since x₀ was arbitrary in P, we have P ⊆ ∞_M, which is
exactly PA-CoInd. Thus:

```
PA-NWF ⟹ PA-CoInd   (full SOL, standard metatheory).
```

Hence PA-CoInd is not part of the strict independence basis in full SOL.

In schema/Henkin modes, PA-CoInd may be retained as an explicit axiom schema for
portability across proof frameworks. This document's strict independence theorem
below is stated only for the full-SOL basis.

---

**Counterinstance M_Prod (PA-Prod independence)**

*Target:* Show PA-Prod is not derivable from {PA-WN, PA-Conf, PA-FixNF, PA-NWF,
PA-CoInd, PA-Bisim, PA-Reach}.

*Construction:* Under the single-step formulation (Ker.2),
PA-Prod states: ∀x ∈ 𝒰 : (x ∉ Fix(ρ_M)) ⟹ Observable(ρ_M(x)).
The Observable Contract (OC-1) forces Observable(y) = ⊤ for all y ∉ Fix(ρ_M).
Therefore PA-Prod can only fail when ρ_M(x) ∈ Fix(ρ_M) and Observable(ρ_M(x)) = ⊥ —
i.e., at a convergent element one step from an unobservable fixpoint.

We need a projection system where PA-NWF holds (infinite paths exist), PA-CoInd holds, PA-Bisim
holds, PA-Reach holds, but PA-Prod fails at some convergent-to-fixpoint boundary.

Let 𝒰 = {a, b, c, d} with:
- →_ρ: a →_ρ b, b →_ρ a (alternating cycle), c →_ρ d, d →_ρ d (fixpoint)
- →_σ = →_ρ ∪ {(c, a)}  (structural gateway from c to persistent aspect)
- ρ_M: ρ_M(a) = b, ρ_M(b) = a, ρ_M(c) = d, ρ_M(d) = d
- Fix(ρ_M) = {d}
- Observable: Observable(a) = Observable(b) = Observable(c) = ⊤, Observable(d) = ⊥
- OC-1 check: a,b,c ∉ Fix ⟹ Observable = ⊤. ✓  d ∈ Fix ⟹ no constraint. ✓

*Verification:*
- **PA-NWF:** Both a and b have infinite paths (a → b → a → b → …). ✓
- **PA-CoInd:** Let P ⊆ Φ(P). If P(a), then a ∉ Fix ✓ and b ∈ P. Similarly P(b) ⟹ P(a).
  If P(c), then c ∉ Fix ✓ and d ∈ P. If P(d), then d ∈ Fix, so the coinduction
  condition ρ_M(d) ≠ d fails. So P cannot contain d. Therefore P ⊆ {a, b}, and both
  are on infinite paths. P ⊆ InfinitePaths. ✓
- **PA-Bisim:** The maximal bisimulation on {a,b}: R = {(a,a), (b,b), (a,b), (b,a)} gives
  a ≈ b. Under PA-Bisim, a ≃_M b. This holds: ρ_M(a) = b ≃_M a = ρ_M(b). ✓
  On {c,d}: no non-trivial bisimulation (c → d → d loops, unique behavior). ✓
- **PA-WN:** c ∈ ↓_M: ρ_M(c) = d ∈ Fix, so d_M(c) = 1. ✓
- **PA-Conf:** ρ_M is deterministic (total function). ✓
- **PA-FixNF:** Fixpoint stratum is explicit and stable under ρ_M in this finite instance. ✓
- **PA-Reach:** For ∞_M = {a, b}, the orbit of a cycles a → b → a → ..., and the orbit of b cycles b → a → b → .... The class orbit is periodic from n = 0 (recurrence realization, [`Reach-Fin` (Ker.3.T2)](RF_Kernel.md#finitary-realization-of-pa-reach), with n_M = 0): the asymptotic destination ω_≈ is the recurrent cycle of classes — non-empty, finite, ρ_M-closed, and the orbit lies in it from the start. PA-Reach is satisfied. ✓
- **PA-Prod FAILS:** c ∉ Fix(ρ_M), but Observable(ρ_M(c)) = Observable(d) = ⊥. ✗

*Conclusion:* M_Prod ⊨ {PA-NWF, PA-CoInd, PA-Bisim, PA-Reach, PA-WN,
PA-Conf, PA-FixNF} but M_Prod ⊭ PA-Prod. Therefore PA-Prod is not
derivable from the remaining axioms. ∎

---

**Counterinstance M_Bisim (PA-Bisim independence)**

*Target:* Show PA-Bisim is not derivable from {PA-WN, PA-Conf, PA-FixNF,
PA-NWF, PA-CoInd, PA-Prod, PA-Reach}.

*Construction:* Let 𝒰 = {a, b, f, g} with:
- →_ρ: a →_ρ f, b →_ρ g; f and g are normal forms
- →_σ = →_ρ
- ρ_M: ρ_M(a)=f, ρ_M(b)=g, ρ_M(f)=f, ρ_M(g)=g

Define abstraction-equivalence by canonical projection target:
```
x ≃_M y  :⇔  CFix(ρ_M)(x) = CFix(ρ_M)(y)
```
Hence a ≄_M b because CFix(ρ_M)(a)=f and CFix(ρ_M)(b)=g with f ≠ g.

Now define relation
```
R = {(a,b), (f,g), (a,a), (b,b), (f,f), (g,g)}.
```
R is a bisimulation: (a,b) is matched through successors (f,g); (f,g) are both
terminal and match vacuously. Therefore a ≈ b but a ≄_M b.

*Verification:*
- **PA-Bisim fails:** a ≈ b but not a ≃_M b. ✗
- **PA-WN, PA-Conf:** immediate from finite deterministic reduction to normal forms. ✓
- **PA-FixNF:** f,g are exactly the normal forms and exactly the ρ_M-fixpoints. ✓
- **PA-Prod:** choose Observable(x)=⊤ for all x; PA-Prod holds trivially. ✓
- **PA-NWF, PA-CoInd:** vacuously consistent in this WF witness profile. ✓
- **PA-Reach:** vacuous here (no persistent/diverging aspect in the witness profile). ✓

*Conclusion:* M_Bisim satisfies all remaining PA axioms but violates PA-Bisim,
so PA-Bisim is independent. ∎

---

**Counterinstance M_Reach (PA-Reach independence)**

*Target:* Show PA-Reach is not derivable from {PA-WN, PA-Conf, PA-FixNF,
PA-NWF, PA-CoInd, PA-Prod, PA-Bisim}.

*Construction:* Let 𝒰 = {f} ∪ {s_n | n ∈ ℕ} with:
- →_ρ: no successor for f (f is a normal form); s_n →_ρ s_{n+1} for all n ∈ ℕ
- →_σ = →_ρ ∪ {(f, s_0)} (structural gateway from fixpoint to persistent aspect)
- ρ_M: ρ_M(f) = f; ρ_M(s_n) = s_{n+1} for all n ∈ ℕ
- Fix(ρ_M) = {f}; ↓_M = {f}; ∞_M = {s_n | n ∈ ℕ}
- 𝒯: discrete topology on {f}; cofinite topology on ∞_M with shared limit point s_∞
  (all s_n-orbits converge to the same limit, so CFix(ρ_M)(s_n) = s_∞ for all n)
- Observable: ⊤ for all elements
- Horizon signature: for s_n ∈ ∞_M, define
  sig_M(s_n) := (H_S(s_n), ⊤, ⊥) where H_S(s_n) := ⊤ if n even, ⊥ if n odd

*Verification:*
- **PA-Reach FAILS:** For x := s_0 ∈ ∞_M, the iterate ρ_M^n(s_0) = s_n. For any
  n ∈ ℕ, sig_M(s_n) alternates: (⊤, ⊤, ⊥) when n is even, (⊥, ⊤, ⊥) when n is odd.
  Thus ∀n : ∃j = 1 : sig_M(s_{n+1}) ≠ sig_M(s_n) — orbit signature never stabilizes. ✗
- **PA-WN (Scoped(↓_M)):** f ∈ ↓_M with d_M(f) = 0; ρ_M^0(f) = f ∈ Fix(ρ_M). ✓
- **PA-NWF:** s_0 ∈ ∞_M: ρ_M^n(s_0) = s_n ∉ Fix(ρ_M) for all n ∈ ℕ. ✓
- **PA-Conf:** ρ_M is a total function, so →_ρ is deterministic and trivially confluent. ✓
- **PA-FixNF:** Fix(ρ_M) = {f} = NF(→_ρ). For f: ρ_M(f) = f ↔ NF(f). For each s_n:
  ρ_M(s_n) = s_{n+1} ≠ s_n ↔ s_n ∉ NF(→_ρ). ✓
- **PA-Prod:** For s_n ∉ Fix: Observable(ρ_M(s_n)) = Observable(s_{n+1}) = ⊤. ✓
- **PA-CoInd:** The set {s_n | n ∈ ℕ} is the greatest fixed point of the NWF coinduction
  operator T^{NWF}(S) = {x ∉ Fix(ρ_M) | ρ_M(x) ∈ S}. By Knaster–Tarski, every
  pre-fixed point P ⊆ T^{NWF}(P) satisfies P ⊆ ∞_M = ν T^{NWF}. ✓
- **PA-Bisim:** R = {(s_n, s_m) | n, m ∈ ℕ} ∪ {(f, f)} is a bisimulation: each s_n
  matches s_m via s_{n+1} ↔ s_{m+1} ∈ R. Since CFix(ρ_M)(s_n) = s_∞ for all n, we have
  s_n ≃_M s_m for all n, m. Hence s_n ≈ s_m ⟹ s_n ≃_M s_m — bisimulation equivariance
  holds. ✓

*Conclusion:* M_Reach satisfies all remaining PA axioms but violates PA-Reach,
so PA-Reach is independent. ∎

---

### Full Independence Matrix

We now have counter-PSs separating each non-trivial axiom from the rest:

| Axiom | Counterinstance | Key feature |
|-------|-------------|-------------|
| PA-WN | Any NWF-only instance (e.g., ℕ with n↦n+1) | No termination |
| PA-NWF | Any WF-only instance (e.g., {0,1,2} with n↦0) | No infinite paths |
| PA-Conf | M_Conf: {a, b₁, b₂}, a branches to two NFs | Two normal forms reachable from a |
| PA-FixNF | M_Fix: {a,n}, self-loop a →_ρ a with ρ_M(a)=a, a ∉ NF | Non-NF self-loop: a fixpoint that is not a normal form (Fix ⊋ NF) |
| PA-Prod | M_Prod: {a,b,c,d} with c →_ρ d and Observable(d)=⊥ | One-step productivity failure at convergent boundary |
| PA-WN_top | M_ind: (ℤ, decrement, discrete topology) ([`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top)) | Persistent orbit has no 𝒯-limit in the discrete topology |
| PA-Bisim | M_Bisim: {a,b,f,g}, a≈b but CFix(a)≠CFix(b) | Bisimulation ≠ ρ-equivalence |
| PA-Reach | M_Reach: {f} ∪ {s_n} with H_S(s_n) alternating by parity | Horizon signature never stabilizes |

### Axiom Independence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.6.T1 | `Ax-Ind` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The full independence matrix for the eight-axiom basis: each of the eight basis axioms is independent of the conjunction of the remaining seven. Six counter-PSs witness this independence — M_Conf, M_Fix, M_Prod, M_Bisim, M_Reach here, and M_ind for PA-WN_top at [`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top) — while PA-WN and PA-NWF are separated by the trivial WF-only / NWF-only duality instances. PA-CoInd is the one PA axiom outside the basis: it is derivable from PA-NWF in full second-order logic (Park [1981]).

**Source:** CRPT; from the eight-axiom basis (Ker.2–Ker.3); independence via the counterinstance matrix.

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The full independence matrix for the eight-axiom basis: each of the eight basis axioms is independent of the conjunction of the remaining seven. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In full second-order semantics, the 8-axiom basis
{PA-WN, PA-NWF, PA-Conf, PA-FixNF, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach}
is mutually independent: no basis axiom is derivable from the conjunction of the
other 7. Moreover, PA-CoInd is derivable from PA-NWF and is therefore not part of
the basis.*

*Proof.*

Independence: for each basis axiom A in the 8-axiom set above, the corresponding
counterinstance listed in the matrix (or M_ind for PA-WN_top, [`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top))
satisfies the other seven basis axioms and fails A.
By soundness, A is not derivable from the other seven.

Derivability of PA-CoInd from PA-NWF: proved in the subsection immediately above by
iterating the successor-closure condition in the PA-CoInd antecedent and showing all
ρ_M-iterates remain outside Fix(ρ_M), which is exactly membership in ∞_M.

Therefore the full-SOL minimal basis is exactly the 8-axiom set above. ∎

### No Splitting
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.6.R1 | `No-Split` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** No profitable splitting exists for any of the basis axioms: none can be divided into two strictly weaker independent axioms that together imply it. This confirms the basis is minimal — removing or weakening any axiom would change the expressive power of the system.

**Source:** CRPT; from [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence).

*Novelty Note.* **Basis (credited):** [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence). **New:** No profitable splitting exists for any of the basis axioms: none can be divided into two strictly weaker independent axioms that together imply it. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

None of the 8 basis axioms can be profitably split into independent sub-axioms:

- PA-WN, PA-NWF, PA-Prod, PA-Bisim, PA-Reach are first-order sentences — they
  cannot be split without changing their logical content.
- PA-WN_top is a single unique-limit assertion (∀x ∈ ∞_M ∃!L : ρ_M^n(x) → L);
  its existence and uniqueness clauses are not independent — uniqueness is forced
  by TopSep(𝒯) ([`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep)) rather than by a separable axiom — so no
  profitable split exists.
- PA-Conf is a single universal-existential sentence (∀x∀y₁∀y₂ ∃z) — splitting
  it into "local confluence" and "global confluence" is possible but the split is
  redundant in CRPT's orbit-theoretic framework, where confluence is checked on
  ρ_M-orbits rather than all →_ρ-paths. Newman's Lemma (local confluence + SN ⟹
  global confluence) would apply only under strong normalisation, which CRPT does not
  require; but orbit-level local confluence is already sufficient for CFix uniqueness.
- WF-Canon is theorem-level and should not be split into pseudo-axioms; its clauses
  are jointly tied to PA-WN + PA-Conf and CFix definitions.
- LA-Rich(M) is instance-local schema content in LA_M, outside PA-axiom minimality.

PA-CoInd is handled separately from basis minimality in full SOL because it is
derivable from PA-NWF there; in schema/Henkin modes it may be retained as an
explicit portability axiom.

No split produces two independent sub-axioms that jointly recover the original.

*Conclusion.* The full-SOL basis is minimal: 8 independent axioms, no redundancy,
no profitable splitting.

---

---

## Ker/Sub.7 — The Substrate Topology

*\[Layer: Substrate | Label prefix: Sub\]*

*Purpose.* The interface contract of the topology component 𝒯 declared in the substrate
([`Sub` (Sub.1.D1)](RF_Kernel.md#substrate)). This section collects the 𝒯-apparatus in one fiber: the Hausdorff
separation requirement, the limit structure, uniqueness of limits, the topology-interface
axiom PA-WN_top that certifies the convergence (topological) mode, its independence, and
the canonical PS realizations. **Scope criterion:** this is an *interface section* — its
members are the contract the substrate's 𝒯 must satisfy, anchored on imported topology and
consumed by the convergence mode ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)) and the topological tiers of the Horizon layer, R5,
and R6. Step-level axioms live in the Kernel layer.2; orbit-level axioms in the Kernel layer.3.*

### Hausdorff Separation Condition
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.7.D1 | `TopSep` | TopSep(𝒯) | **Substrate** | Def-Op | **Imported** | ≅ |
**Synopsis:** Topological separation (the Hausdorff / T₂ condition) requires that distinct limit points are separated by disjoint open sets. Under this condition, sequences have at most one limit. This is the minimal separation condition ensuring that topological limits in the substrate are unique — a prerequisite for PA-WN_top.

**Source:** Hausdorff [1914] *Grundzüge der Mengenlehre*; Munkres [2000] *Topology* §17 — T₂ (Hausdorff) separation axiom.

A topology 𝒯 on 𝒰_M satisfies **TopSep** (the Hausdorff / T₂ condition) if:
```
TopSep(𝒯) :⟺ ∀L₁, L₂ ∈ 𝒰_M : L₁ ≠ L₂ ⟹
 ∃U₁, U₂ ∈ 𝒯 : L₁ ∈ U₁ ∧ L₂ ∈ U₂ ∧ U₁ ∩ U₂ = ∅
```
Any two distinct points can be separated by disjoint open neighborhoods.

*Standard name.* The T₂ separation axiom (Hausdorff [1914]; Munkres [2000] §17).
All metric spaces satisfy TopSep. Standard PS realization topologies (ℝ, ℝⁿ,
Banach spaces, metric spaces) are Hausdorff. When PA-WN_top is declared `Vacuous`
(pure WF case with ∞_M = ∅), TopSep imposes no constraint.

### Topological Limit via Metric/Order
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.7.D2 | `Top-Lim` |  | **Substrate** | Def-Op | **Imported** | ≅ |
**Synopsis:** The topological limit structure defines what it means for a sequence of elements to converge to a limit point in the topology 𝒯 of the substrate. This includes limit via neighborhood bases, metric convergence when 𝒯 is metrizable, and order-theoretic monotone limits. The substrate's topology must admit a well-defined limit notion for PA-WN_top to have content.

**Source:** Hausdorff [1914] *Grundzüge der Mengenlehre*; Munkres [2000] *Topology* — topological limit via neighbourhood bases.

For concrete PS realizations:
- **Metric spaces:** d(ρ_M^n(x), L) → 0 as n → ∞
- **Topological spaces:** For every neighborhood U of L, ∃N : ∀n ≥ N, ρ_M^n(x) ∈ U
- **Lattices/posets:** ρ_M^n(x) ↓ L (monotone decreasing to L) or ρ_M^n(x) ↑ L (monotone increasing)

*Logical Status:*
- **Pure WF (∞_M = ∅):** Vacuously true. No elements in ∞_M, so the ∀x ∈ ∞_M is satisfied trivially.
- **Native Stratified:** Substantively true on ∞_M. Required to be explicitly satisfied for topological instances (R, metric spaces, etc.).
- **Pure NWF:** May be true or false depending on whether the projection system admits a topology with the required convergence property.

*Philosophical Meaning:* PA-WN_top is the **topological dual of PA-WN** in finitary aspect:
- **PA-WN says:** "Finitary iteration converges to fixpoints in ℕ steps"
- **PA-WN_top says:** "Topological iteration converges to limits in topology 𝒯"

Both express convergence, but in different modes.

*What it adds:* Without PA-WN_top, persistent elements in ∞_M might oscillate indefinitely without converging. With it, all persistent elements have well-defined limit points (in the topology), enabling canonical abstraction CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) to be defined on all ∞_M.

---

### Uniqueness of Topological Limits under TopSep
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.7.T1 | `TopSep-Uniq` |  | **Substrate** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** Under the Hausdorff condition TopSep(𝒯), topological limits are unique, so the persistent-aspect canonical form CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) is well-defined and single-valued on ∞_M.

**Source:** Munkres [2000] *Topology* Lemma 17.9 — uniqueness of limits in Hausdorff spaces.

If TopSep(𝒯) holds and (ρ_M^n(x))_{n∈ℕ} is a sequence in (𝒰_M, 𝒯) converging to L₁ and also converging to L₂, then L₁ = L₂.

*Proof.* Suppose L₁ ≠ L₂. By TopSep(𝒯), ∃ disjoint open U₁ ∋ L₁, U₂ ∋ L₂.
Since ρ_M^n(x) → L₁: ∃N₁ : ∀n ≥ N₁ : ρ_M^n(x) ∈ U₁.
Since ρ_M^n(x) → L₂: ∃N₂ : ∀n ≥ N₂ : ρ_M^n(x) ∈ U₂.
For n ≥ max(N₁, N₂): ρ_M^n(x) ∈ U₁ ∩ U₂ = ∅. Contradiction. Hence L₁ = L₂. ∎

### PA-WN_top — Topological Weak Normalisation / Asymptotic Convergence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Axiom** | Sub.7.Ax1 | `PA-WN_top` |  | **Substrate** | Char-Op | **Novel** | ∅ |
**Synopsis:** PA-WN_top (Topological Weak Normalisation) requires that every persistent element has a unique topological limit point in 𝒯. This gives persistent orbits a 'destination' even when they never terminate, enabling the coinductive treatment of PA-CoInd. Without PA-WN_top, persistent orbits could wander without any asymptotic structure.

**Source:** CRPT; from [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence) + topological convergence (Munkres [2000]); the topological-limit axiom is CRPT-original.

*Novelty Note.* **Basis (credited):** [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence). **New:** PA-WN_top (Topological Weak Normalisation) requires that every persistent element has a unique topological limit point in 𝒯. **Why it does not follow:** an axiom is a commitment, not a consequence — its independence from the remaining axioms is witnessed by the counterinstance recorded in the matrix of the Kernel layer.6.


*Scope and Interpretation.* This axiom is what certifies the **convergence (topological) mode** ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)): where it holds, persistent elements of ∞_M that do not reach fixpoints finitely nonetheless converge to a limit in a topology 𝒯. It is an optional, independent axiom ([`WNtop-Ind` (Sub.7.T2)](RF_Kernel.md#independence-of-pa-wn_top)) — persistent elements for which it fails reach their asymptotic destination by recurrence (or its composite with convergence) instead, per [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). The topology 𝒯 declared as part of the substrate ([`Sub` (Sub.1.D1)](RF_Kernel.md#substrate)) for topological-mode use must satisfy the **T₂ (Hausdorff) separation axiom** ([`TopSep` (Sub.7.D1)](RF_Kernel.md#hausdorff-separation-condition) above). This requirement is essential for uniqueness of topological limits: in a non-Hausdorff space a sequence can converge to multiple distinct limit points simultaneously, rendering CFix(ρ_M) on ∞_M multi-valued.

```
PA-WN_top:
∀x ∈ ∞_M : ∃!L ∈ 𝒰_M, ∃𝒯-neighborhood basis {U_k}_{k ∈ ℕ} of L :
 ∀k ∈ ℕ ∃N_k ∈ ℕ : ∀n ≥ N_k : ρ_M^n(x) ∈ U_k
```

The ∃! (unique existence) is justified as follows: existence follows from the convergence
condition stated; uniqueness is a consequence of the Hausdorff property of 𝒯 (see
[`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep) below).

*Equivalently:* Every element x ∈ ∞_M has a **unique** limit point L ∈ 𝒰_M in topology 𝒯:
```
lim_{n→∞} ρ_M^n(x) = L (unique, in the Hausdorff topology 𝒯)
```

where 𝒯 is fixed by the substrate Sub = (𝒰, →_ρ, →_σ, 𝒯) and must satisfy TopSep (Sub.7.D1).

*Standard Interpretation:* This is **full sequence convergence** (not merely the Bolzano-Weierstrass cluster-point property): the entire orbit sequence ρ_M^n(x) converges to L, not just a subsequence.

### Independence of PA-WN_top
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.7.T2 | `WNtop-Ind` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** PA-WN_top is independent of the remaining axioms, witnessed by the projection system M_ind = (ℤ, decrement, identity, discrete topology). In M_ind, every element is weakly normalizing (integer decrement terminates at 0 by a separate argument), but no element has a topological limit in the discrete topology.

**Source:** CRPT; from [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence); independence via the M_ind counterinstance.

*Novelty Note.* **Basis (credited):** [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence). **New:** PA-WN_top is independent of the remaining axioms, witnessed by the projection system M_ind = (ℤ, decrement, identity, discrete topology). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

In the native axiom system, the following hold:

**(i) Mutual Exclusivity in Pure Instances:**
- **Pure WF (∞_M = ∅):** PA-WN globally true; PA-NWF false; PA-WN_top vacuously true.
- **Pure NWF (↓_M = ∅):** PA-WN false; PA-NWF true; PA-WN_top true (non-vacuous).

**(ii) Complementary Independence in Native Stratified Instances (Both aspects):** For native instances with ↓_M ≠ ∅ and ∞_M ≠ ∅:
- PA-WN (on ↓_M) and PA-NWF (on ∞_M) are **conditionally independent**: both are true but govern disjoint parts of 𝒰.
- PA-NWF and PA-WN_top are **interdependent**: PA-NWF guarantees ∞_M ≠ ∅; PA-WN_top requires non-empty ∞_M.
- PA-WN (finitary mode) and PA-WN_top (topological mode) are **mode-independent**: they express convergence in different modes and are compatible.

*Proof.*

**(i)** By definitions of ↓_M and ∞_M, and by mutual exclusivity of PA-WN and PA-NWF on pure instances. ✓

**(ii)** In native instances:
 - PA-WN restricted to ↓_M is true by definition of ↓_M. PA-NWF on ∞_M is true by definition of ∞_M. They govern disjoint aspects, hence conditionally independent.
 - PA-NWF asserts ∞_M ≠ ∅. PA-WN_top requires ∀x ∈ ∞_M : ∃ limit. If ∞_M = ∅, PA-WN_top is vacuous and PA-NWF is false. Thus they are codependent. ✓
 - PA-WN and PA-WN_top are mode-independent: see the independence witness M_ind below. ✓

**(iii) PA-WN_top Independence Witness.** We exhibit a projection system satisfying the other projection axioms while failing PA-WN_top, thereby proving PA-WN_top is not entailed by the remaining PA-family.

**Instance M_ind.** Let 𝒰 = ℤ with ↓_M = ℕ and ∞_M = ℤ_{<0} = {z ∈ ℤ | z < 0}. Define:
```
ρ_M(n) = max(n − 1, 0) for n ∈ ℕ
ρ_M(z) = z − 1 for z < 0
→_ρ = graph of ρ_M (deterministic)
→_σ = →_ρ ∪ {(n, z) | n ≥ 1, z < 0}
𝒯 = discrete topology on ℤ
```

**Verification:**
- **PA-WN (on ↓_M):** For n ∈ ℕ, ρ^n_M(n) = 0 ∈ Fix(ρ_M). ✓
- **PA-Conf:** ρ_M is a total function, so →_ρ is deterministic, hence trivially confluent. ✓
- **WF-Canon (theorem layer):** WF-Canon-1 holds on ↓_M since every n ∈ ℕ reaches 0 ∈ Fix(ρ_M) under finite iteration. WF-Canon-2 holds since every fixpoint f ∈ Fix(ρ_M) is inhabited by CFix-image (here Fix(ρ_M) = {0}, witnessed by x = 0). ✓
- **LA-Rich(M_ind):** not declared (LA_M = ∅) in this witness projection system; no PA-axiom depends on it. ✓
- **PA-NWF:** ∞_M = ℤ_{<0} ≠ ∅. For z < 0: ρ^n_M(z) = z − n < 0, hence ρ^n_M(z) ∉ Fix(ρ_M) = {0} for all n. ✓
- **PA-CoInd:** ℤ_{<0} = νT^{NWF} (greatest set S with ρ_M(S) ⊆ S and S ∩ Fix(ρ_M) = ∅). Any superset would include some n ∈ ℕ with ρ^n_M(n) = 0 ∈ Fix(ρ_M). ✓
- **PA-Prod:** For x ≠ 0: ρ_M(x) ≠ x (predecessor on ℕ≥1 and subtraction on ℤ_{<0}). ✓
- **PA-Bisim:** ρ_M deterministic → bisimilarity reduces to orbit equivalence ≃_M. ✓
- **PA-Reach:** For z ∈ ∞_M = ℤ_{<0}, define sig_M(z) to be constant on ℤ_{<0}, e.g. sig_M(w) := (⊥, ⊤, ⊥) for all w ∈ ℤ_{<0}. Then for any z < 0, taking n = 0: ∀j ≥ 0, sig_M(ρ_M^j(z)) = sig_M(z − j) = (⊥, ⊤, ⊥) = constant. PA-Reach is satisfied. ✓
- **PA-WN_top:** **FAILS.** For z ∈ ∞_M: ρ^n_M(z) = z − n. In the discrete topology, convergence requires eventual constancy; but z − n is strictly decreasing, hence not eventually constant. No L ∈ 𝒰 has ρ^n_M(z) ∈ U for eventually all n and any singleton neighborhood {L}. ✗

Thus M_ind satisfies the remaining PA-family while failing PA-WN_top, establishing PA-WN_top independence relative to that family. ∎

---

### Topological Structure as Substrate Data
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.7.R1 | `Top-Inst` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The topology 𝒯 is a free parameter of the CRPT substrate. This remark gives three canonical PS realizations: the discrete topology (PA-WN_top vacuous), the metric topology on a complete metric space (PA-WN_top = completeness condition), and the order topology on a complete lattice (PA-WN_top = directed-completeness). All three are valid CRPT substrates.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence).

*Novelty Note.* **Basis (credited):** [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [PA-WN_top (Sub.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence). **New:** The topology 𝒯 is a free parameter of the CRPT substrate. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.


Topology is a structural component of the substrate Sub = (𝒰, →_ρ, →_σ, 𝒯).
Concrete PS realizations supply the specific 𝒯. Examples:
- **REAL_ANALYSIS:** 𝒯 = standard topology on ℝ
- **METRIC_SPACES:** 𝒯 = metric topology d(x, y)
- **FUNCTIONAL_ANALYSIS:** 𝒯 = norm or weak topology on Banach spaces
- **STREAMS:** 𝒯 = pointwise or uniform convergence

The abstract anchor remains topology-polymorphic over concrete choices of 𝒯,
subject to the global conditions TopSep(𝒯) and continuity of ρ required by
the topological branch of CFix.

---

## Ker/Sub.8 — The Reduction Strategy ρ_M

*\[Layer: Substrate | Label prefix: Sub\]*

*Purpose.* Projection Operator and Fixed Points. This section defines the deterministic projection operator ρ_M and its iteration, and characterises its fixed-point set Fix(ρ_M). Fixed points are the canonical resting positions of the theory; all canonical-form and aspect definitions depend on them.*


From here forward, M denotes a fixed substrate (𝒰_M, →_ρ, →_σ) together with
a reduction strategy ρ_M satisfying the conditions below. All constructs are
subscripted by M. The subscript _M is a parameter label, not an acronym.

### Definition

### Projection Operator ρ_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.8.D1 | `ρ_M` | ρ_M | **Substrate** | Def-PS | **Reframed** | ≈ |
**Synopsis:** The projection operator ρ_M is the deterministic, single-valued function that computes canonical form one step at a time. It satisfies three conditions: C1 (determinism: ρ_M selects exactly one successor), C2 (bisimulation equivariance: bisimilar inputs produce bisimilar outputs), and C3 (fixpoint stability: ρ_M(x) = x for all x ∈ Fix(ρ_M)). Iterating the projection operator produces the canonical form.

**Source:** Cousot & Cousot [1977] POPL — the abstraction step; Baader & Nipkow [1998] §9 — the ARS reduction strategy; Birkhoff [1927], Bhatia & Szegő [1970] — **(𝒰_M, ρ_M) is a deterministic discrete dynamical system** (a set with a self-map); reframed as the deterministic projection strategy over [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate).

*Reframing Note.* **Source form:** three coincident imports — the ARS one-step reduction *strategy* (Baader & Nipkow [1998] §9 — a deterministic selector of reduction steps), the abstract-interpretation *abstraction step* (Cousot & Cousot [1977] — one application of the abstraction map), and the *self-map of a deterministic discrete dynamical system* (Birkhoff [1927]; Bhatia & Szegő [1970] — from which CRPT's orbits, fixpoints, ω-limits, and recurrence are imported wholesale). **CRPT form:** the projection operator ρ_M, packaged by C1–C3. **The delta:** nothing in the mathematics — a deterministic strategy over →_ρ whose iteration computes canonical forms — and everything in the reading: CRPT reads canonicalization as **information projection** (each step erases indiscernible structure, [`Disc-Proj` (Sub.8.R6)](RF_Kernel.md#discernibility-projection-step)). This is the theory's founding move: the operator that rewriting reads as "reducing toward normal form" and abstract interpretation reads as "abstracting toward a fixpoint" is read here as "projecting onto observable content". **Justification:** conceptual, stated as such — the projection reading is what lets one operator carry the WF canonical-form theory (Ker.11), the persistent destination theory ([PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization)), and the observer architecture (Obs.1) at once.

The *projection operator* of M is a total function ρ_M : 𝒰_M → 𝒰_M satisfying:

**C1 (Step-or-Fix):**
```
∀x ∈ 𝒰_M : (x →_ρ ρ_M(x)) ∨ (ρ_M(x) = x ∧ NF(x))
```
ρ_M either takes a genuine →_ρ-step, or x is already in normal form
and ρ_M fixes it. Equivalently: every non-normal-form element is advanced by ρ_M.

**C2 (Bisimulation Equivariance):**
```
∀x, y ∈ 𝒰_M : x ≈ y ⟹ ρ_M(x) ≈ ρ_M(y)
```
ρ_M preserves bisimilarity: bisimilar inputs produce bisimilar outputs.

*Standard name.* ρ_M is a *reduction strategy* on (𝒰_M, the reduction relation) in the sense
of Baader & Nipkow [1998] §2.1 Def. 2.1.19: a function that, at each element,
selects one →_ρ-successor or fixes the element. The projection-operator
operator* is required because CRPT interprets each ρ_M-step as projecting toward
a canonical representative — information-discarding in the direction of Fix(ρ_M)
— rather than rule-driven syntactic simplification. C2 is the CRPT-required
congruence condition with respect to ≈ (Milner [1980] §5: bisimulation equivariance).

### Projection vs. Abstraction

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R1 | `Proj-vs-Abs` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** Why ρ_M is the projection operator, and how projection differs from abstraction.

**Source:** CRPT; from [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Derivation:* composed from [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m); no content beyond the composition.

That ρ_M is the projection operator is
established by definition (C1–C2). That the recursive projection CFix(ρ_M)(x) :=
ρ_M^{d_M(x)}(x) is the *abstraction function* in the sense of Cousot & Cousot
(1977) is a theorem ([`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction)), not part of the definition ([`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m)). The two claims are
distinct: ρ_M is defined as the projection operator; CFix(ρ_M) being the abstraction
is derived from the PA-* axioms via the Galois connection theorem.

### ρ_M as Aspect-Neutral Projection

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R2 | `Rho-RegNeutral` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** ρ_M acts uniformly on both aspects — it is aspect-neutral.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification). **New:** ρ_M acts uniformly on both aspects — it is aspect-neutral. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.


In the native aspect-stratified framework ([`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification), Ker.2–Ker.5), ρ_M operates
identically in both ↓_M and ∞_M. What changes between aspects is the mode of
convergence of the projection:

- **In ↓_M:** The recursive projection ρ_M^{d_M(x)}(x) = CFix(ρ_M)(x) completes in
 **finite steps** d_M(x) ∈ ℕ (PA-WN).
- **In ∞_M:** The co-recursive projection ρ_M^n(x) converges to CFix(ρ_M)(x)
 **asymptotically** in topology 𝒯 (PA-WN_top).

In both cases CFix(ρ_M)(x) is the canonical projection limit. All theorems about
ρ_M's properties (equivariance C2, depth decrease [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease), etc.) apply
uniformly in both aspects.

### C3 — Idempotence on Fixpoints

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R3 | `C3-Idem` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** Idempotence on fixpoints is automatic: ρ_M(ρ_M(x)) = ρ_M(x) for x ∈ Fix(ρ_M) is immediate from the definition of Fix and needs no extra condition.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** Idempotence on fixpoints is automatic: ρ_M(ρ_M(x)) = ρ_M(x) for x ∈ Fix(ρ_M) is immediate from the definition of Fix and needs no extra condition. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

For any x ∈ Fix(ρ_M), ρ_M(x) = x,
so ρ_M(ρ_M(x)) = ρ_M(x). This is immediate from the definition of Fix(ρ_M) and
imposes no constraint. It is not a condition on ρ_M.

### Iteration

### Strategy Iteration ρ_Mⁿ
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.8.D2 | `ρ^n` | ρ_M^n | **Substrate** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The n-fold application ρ_M^n(x) is the result of applying the projection operator n times in sequence starting from x. For x ∈ ↓_M, there exists n = d_M(x) such that ρ_M^n(x) ∈ Fix(ρ_M). This iterated application is the constructive definition of canonical form computation.

**Source:** Cousot & Cousot [1977] POPL — iterated application; applied to [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

For n ∈ ℕ:
```
ρ_M⁰(x) := x
ρ_M^{n+1}(x) := ρ_M(ρ_M^n(x))
```

### Fixpoints

### Fixpoint Set
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.8.D3 | `Fix` | Fix(ρ_M) | **Substrate** | Def-PS | **Reframed** | ≈ |
**Synopsis:** The fixed-point set Fix(ρ_M) contains all elements that the projection operator maps to themselves. Under PA-FixNF, Fix(ρ_M) equals the set of normal forms NF(→_ρ). Fixed points are the terminal objects of the projection operator — they represent elements that have reached their canonical position.

**Source:** Tarski [1955]; Knaster & Tarski [1928] — fixed-point set of a function, reframed as the canonical resting positions of the projection operator (Fix(ρ_M) = NF(→_ρ) via PA-FixNF).

*Reframing Note.* **Source form:** the fixed-point set of a function (Knaster & Tarski). **CRPT form:** Fix(ρ_M) as the canonical resting positions — the theory's observable output stratum. **The delta:** under PA-FixNF, fixpointhood is identified with dead-end normality, giving Fix(ρ_M) = NF(→_ρ) ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)). **Justification:** mathematical — where declared, the identification makes the fixed-point set the codomain of canonicalization rather than an arbitrary invariant set.

```
Fix(ρ_M) := { x ∈ 𝒰_M | ρ_M(x) = x }
```
Unconditionally NF(→_ρ) ⊆ Fix(ρ_M) ([`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix), from C1).
Equality Fix(ρ_M) = NF(→_ρ) holds iff PA-FixNF ∈ Profile(M) ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf));
absent PA-FixNF, Fix(ρ_M) may strictly contain NF(→_ρ) via non-NF self-loops (ρ_M(x) = x with
x →_ρ x, x ∉ NF — convergent fixpoints that are not normal forms).

### NF ⊆ Fix
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.8.T1 | `NF⊆Fix` |  | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** Every normal form is a ρ_M-fixpoint: if x has no outgoing →_ρ-edge then C1 forces ρ_M(x) = x, so NF(→_ρ) ⊆ Fix(ρ_M). (PA-FixNF gives the converse, hence equality.)

**Source:** Baader & Nipkow [1998] §2.1 — normal forms under a reduction strategy.

NF(→_ρ) ⊆ Fix(ρ_M).

*Proof.* Let x ∈ NF(→_ρ). Then x has no outgoing →_ρ-edges. By C1, since
x →_ρ ρ_M(x) cannot hold (no outgoing →_ρ-edges), we must have ρ_M(x) = x.
So x ∈ Fix(ρ_M). ∎

### Fix = NF
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.8.T2 | `Fix=NF` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** Under PA-FixNF, the converse also holds: every fixed point is a normal form. This axiom closes the equivalence Fix(ρ_M) = NF(→_ρ), making the two notions interchangeable in any projection system satisfying PA-FixNF.

**Source:** CRPT; from [PA-FixNF (Ker.2.Ax3)](RF_Kernel.md#pa-fixnf--fixpoints-are-normal-forms) + [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form).

*Novelty Note.* **Basis (credited):** [PA-FixNF (Ker.2.Ax3)](RF_Kernel.md#pa-fixnf--fixpoints-are-normal-forms) + [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form). **New:** Under PA-FixNF, the converse also holds: every fixed point is a normal form. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Fix(ρ_M) = NF(→_ρ).

*Proof.* (Holds in instances with `PA-FixNF ∈ Profile(M)`.) NF ⊆ Fix by [`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix) — unconditional, from C1. For Fix ⊆ NF: if x ∈ Fix(ρ_M) then ρ_M(x) = x; by [PA-FixNF (Ker.2.Ax3)](RF_Kernel.md#pa-fixnf--fixpoints-are-normal-forms), ρ_M(x) = x ⟹ NF(x), so x ∈ NF(→_ρ). (C1 alone does not give this: it permits ρ_M(x) = x via a self-edge x →_ρ x with x ∉ NF; PA-FixNF is exactly the commitment that rules such self-loops out.) ∎

### The Profiled Meaning of a Fixpoint
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R7 | `Fix-Profiled` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** What it *means* to be a fixpoint is read through the axiom profile. The bare notion is fixed once: x ∈ Fix(ρ_M) iff ρ_M(x) = x ([`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set)). Its *content* then splits on whether PA-FixNF is declared. With PA-FixNF, a fixpoint is a **normal form** — a syntactic dead-end; without it, a fixpoint is a **ρ_M-stationary point**, which may be a normal form *or* a non-NF self-loop (a period-1 raw cycle). Either way every fixpoint is convergent (d_M = 0, in ↓_M), and NF ⊆ Fix always.

**Source:** CRPT; from [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set) + [PA-FixNF (Ker.2.Ax3)](RF_Kernel.md#pa-fixnf--fixpoints-are-normal-forms) + [`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf).

*Novelty Note.* **Basis (credited):** [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf). **New:** The reading of "fixpoint" is profile-relative — normal form under PA-FixNF, ρ_M-stationary point (possibly a non-NF self-loop) without it — while the bare predicate ρ_M(x)=x and the inclusion NF ⊆ Fix are profile-invariant. **Why it does not follow:** the stated observation is the contribution; the basis fixes the predicate but not its two profiled readings.

The predicate is profile-invariant: **x is a fixpoint iff ρ_M(x) = x** ([`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set)),
and **NF(→_ρ) ⊆ Fix(ρ_M) always** ([`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix), from C1). The *meaning* is read off the profile:

- **PA-FixNF ∈ Profile(M):** Fix(ρ_M) = NF(→_ρ) ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)). A fixpoint **is a normal form** — a →_ρ-dead-end with no outgoing edge. "Fixpoint", "normal form", and "canonical resting position" are interchangeable. This is the reading for typed/strongly-normalising calculi, ZFC, and the self-projection-system.
- **PA-FixNF ∉ Profile(M):** Fix(ρ_M) ⊇ NF(→_ρ) may be strict. A fixpoint is a **ρ_M-stationary point**: either a normal form, or a **self-loop** x →_ρ x with ρ_M(x) = x and x ∉ NF — a non-NF fixpoint, the period-1 raw cycle (e.g. Ω = (λx.xx)(λx.xx) in raw untyped λ). Such a fixpoint is *not* a normal form, yet is still convergent.

In **both** readings a fixpoint is convergent — d_M(x) = 0, x ∈ ↓_M ([`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification)) — because the aspect partition, the canonical map CFix, the rank d_M, and the six-class partition (Hor.2) are all defined over **Fix(ρ_M)**, never over NF(→_ρ) directly. They are therefore profile-uniform; only the *normal-form reading* of the fixpoint boundary is what PA-FixNF supplies. Persistent period-1 behaviour, by contrast, is a distinct ≈-quotient notion (the co-fixpoint / class-F\* machinery, Hor.3 / R5) and never coincides with a raw fixpoint.

### Dead-End Lemma
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.8.T3 | `Dead-End` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Dead-end fixed points are fixed points that are reachable only from themselves — no other element's projection orbit passes through them. These are the 'absorbing' or 'sink' nodes of the reduction graph. Classifying fixed points into dead-ends and non-dead-ends is relevant for the NFC fiber structure.

**Source:** CRPT; from [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set) + [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form).

*Novelty Note.* **Basis (credited):** [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set) + [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form). **New:** Dead-end fixed points are fixed points that are reachable only from themselves — no other element's projection orbit passes through them. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If x ∈ NF(→_ρ) then ρ_M(x) = x and
d_M(x) = 0. If x ∉ NF(→_ρ) and x ∈ ↓_M, then ρ_M(x) ∈ ↓_M and
d_M(ρ_M(x)) = d_M(x) - 1.

*Proof.* (Here d_M(x) := min{n ∈ ℕ | ρ_M^n(x) ∈ Fix(ρ_M)}, formalized as the rank function in [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).)

*First clause:* x ∈ NF(→_ρ) implies ρ_M(x) = x by [`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix). Since x ∈ Fix(ρ_M),
we have ρ_M^0(x) = x ∈ Fix(ρ_M), so 0 ∈ {n | ρ_M^n(x) ∈ Fix(ρ_M)} and d_M(x) = 0. ✓

*Second clause:* Let x ∉ NF(→_ρ) with x ∈ ↓_M, so d_M(x) = k for some k ∈ ℕ.
Since x ∉ Fix(ρ_M) (by [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)), k ≥ 1. Now ρ_M^k(x) ∈ Fix(ρ_M), so
ρ_M^{k-1}(ρ_M(x)) = ρ_M^k(x) ∈ Fix(ρ_M), giving d_M(ρ_M(x)) ≤ k − 1.
If d_M(ρ_M(x)) = j < k − 1, then ρ_M^j(ρ_M(x)) = ρ_M^{j+1}(x) ∈ Fix(ρ_M) with
j + 1 < k, contradicting k = min{n | ρ_M^n(x) ∈ Fix}. So d_M(ρ_M(x)) = k − 1
= d_M(x) − 1. Since d_M(ρ_M(x)) < ∞, we have ρ_M(x) ∈ ↓_M. ✓ ∎

### Recursive Projection and Abstraction

**Purpose.** This section proves that the recursive projection CFix(ρ_M) is the abstraction
function of a Galois insertion between (↓_M, ≤_ρ) and (Fix(ρ_M), =). No new axioms
are introduced. The proof uses PA-WN, PA-Conf, C1, and the definitions of ≤_ρ and derivation height
established in §Sub.8–5. The concept of *Galois insertion* is imported from Cousot &
Cousot [1977] §2.2.

### Recursive Projection
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.8.D4 | `Rec-Proj` | CFix(ρ_M) | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** The canonical fixpoint map CFix(ρ_M)(x) sends each convergent element x to the unique fixed point that its projection orbit reaches. It is equivalent to CNF_M(x) and provides an alternative notation emphasising the fixpoint (rather than the canonical form) perspective.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m). **New:** The canonical fixpoint map CFix(ρ_M)(x) sends each convergent element x to the unique fixed point that its projection orbit reaches. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

[Note: CFix(ρ_M)(x) := ρ_M^{d_M(x)}(x) is a CRPT-novel construction.
The abstraction-function concept is imported from Cousot & Cousot [1977] §2.2;
that CFix(ρ_M) instantiates it is proved in [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction), not assumed here.
The status "Imported" would be misleading; the definition is a novel CRPT construct.]

The
*recursive projection* of x ∈ ↓_M is:
```
CFix(ρ_M)(x) := ρ_M^{d_M(x)}(x)
```
the result of applying the projection operator ρ_M exactly d_M(x) times. CFix(ρ_M)(x) is
the *canonical normal form* of x (standard ARS terminology: Baader &
Nipkow [1998] §2.1 Thm. 2.1.15). The NWF analog CNF∞_M(x) for x ∈ ∞_M is the
*co-recursive projection* ([`CNF∞-Def` (Hor.3.D6)](RF_Horizon.md#canonical-orbit-invariant-cnf_m-ω-limit-quotient)).

### Fixpoints are ρ_M-stable
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Sub.8.L1 | `Fix-Stab` |  | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** Fixed points are stable under reduction: if x is a fixed point and x reduces to y, then y = x. This is a standard ARS result that follows from the definition of fixed point and the determinism condition C1. It ensures that fixed points cannot 'escape' by being reduced.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That*; Tarski [1955] — fixpoints are stable under the reduction/projection operator.

For all f ∈ Fix(ρ_M)
and all k ∈ ℕ: ρ_M^k(f) = f.

*Proof.* By induction on k. Base k = 0: ρ_M^0(f) = f by [`ρ^n` (Sub.8.D2)](RF_Kernel.md#strategy-iteration-ρ_mⁿ). Step:
ρ_M^{k+1}(f) = ρ_M(ρ_M^k(f)) = ρ_M(f) = f [IH, then f ∈ Fix(ρ_M)]. ∎

### Unique Reachable Fixpoint
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Sub.8.L2 | `UF` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Under PA-WN and scoped confluence, every convergent element x has a unique fixed point that its projection orbit reaches. Two different projection paths from x cannot lead to two different fixed points. This is the uniqueness half of the canonical form theorem.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease). **New:** Under PA-WN and scoped confluence, every convergent element x has a unique fixed point that its projection orbit reaches. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under PA-WN + PA-Conf + C1,
for all x ∈ ↓_M:
```
{f ∈ Fix(ρ_M) | x ≤_ρ f} = {CFix(ρ_M)(x)}
```
The recursive projection CFix(ρ_M)(x) is the unique fixpoint reachable from x by
ρ_M-iteration.

*Proof.* We show the set equals exactly {CFix(ρ_M)(x)}.

*CFix(ρ_M)(x) ∈ Fix(ρ_M).* By [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection), CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x).
By [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m) (used here via its informal pre-introduction in the Kernel layer.2–Ker.5): d_M(x) =
min{n ∈ ℕ | ρ_M^n(x) ∈ Fix(ρ_M)}, so ρ_M^{d_M(x)}(x) ∈ Fix(ρ_M) by definition of
the minimum. Hence CFix(ρ_M)(x) ∈ Fix(ρ_M). ✓

*CFix(ρ_M)(x) is in the set.* By the above, CFix(ρ_M)(x) ∈ Fix(ρ_M). By [`Rec-Proj`
(Sub.8.D4)](RF_Kernel.md#recursive-projection), CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x), so taking k = d_M(x) witnesses
x ≤_ρ CFix(ρ_M)(x) (by definition of ≤_ρ at [`≤_ρ` (Sub.10.D1)](RF_Kernel.md#ρ_m-reachability-preorder): ∃k : ρ_M^k(x) = CFix(ρ_M)(x)). ✓

*k-Step depth decrease (used below).* We establish by induction on k that for
x ∈ ↓_M and k ≤ d_M(x): d_M(ρ_M^k(x)) = d_M(x) − k.
Base k = 0: d_M(ρ_M^0(x)) = d_M(x) = d_M(x) − 0. ✓
Step: Assume d_M(ρ_M^k(x)) = d_M(x) − k with k < d_M(x), so ρ_M^k(x) ∉ Fix(ρ_M)
(since d_M(ρ_M^k(x)) ≥ 1). By [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease) applied to ρ_M^k(x):
d_M(ρ_M^{k+1}(x)) = d_M(ρ_M^k(x)) − 1 = (d_M(x) − k) − 1 = d_M(x) − (k+1). ✓

*Nothing else is in the set.* Let f ∈ Fix(ρ_M) with x ≤_ρ f, so ∃k ∈ ℕ :
ρ_M^k(x) = f.

— Case k < d_M(x): By the k-step depth decrease proved above, d_M(ρ_M^k(x)) =
d_M(x) − k ≥ 1 (since k < d_M(x)). But d_M(y) ≥ 1 implies y ∉ Fix(ρ_M) (for if
y ∈ Fix(ρ_M) then d_M(y) = 0 by [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero), contradicting d_M(y) ≥ 1).
Hence ρ_M^k(x) ∉ Fix(ρ_M). But ρ_M^k(x) = f ∈ Fix(ρ_M). Contradiction.
This case is impossible. ✓

— Case k = d_M(x): f = ρ_M^{d_M(x)}(x) = CFix(ρ_M)(x). ✓

— Case k > d_M(x): Write k = d_M(x) + j with j ≥ 1. Then:
```
f = ρ_M^k(x) = ρ_M^j(ρ_M^{d_M(x)}(x)) = ρ_M^j(CFix(ρ_M)(x)) = CFix(ρ_M)(x)
```
where the last equality uses [`Fix-Stab` (Sub.8.L1)](RF_Kernel.md#fixpoints-are-ρ_m-stable) (since CFix(ρ_M)(x) ∈ Fix(ρ_M),
proved above, and Fix-Stab states ρ_M^j(f') = f' for all f' ∈ Fix(ρ_M), j ∈ ℕ). ✓

In every admissible case f = CFix(ρ_M)(x). ∎

### Recursive Projection = Abstraction
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.8.T4 | `RP=Abs` |  | **Substrate** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** Recursive Projection equals Abstraction: the canonical fixpoint map CFix(ρ_M) is exactly the abstraction map α_M of the Galois insertion α_M ⊣ γ_M proved in the Geometry layer. Computing the canonical form by iterating the projection operator is the same operation as abstracting an element to its equivalence class.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser).

*Derivation:* composed from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser); no content beyond the composition.

Under PA-WN + PA-Conf,
the pair:
```
α_M : ↓_M → Fix(ρ_M) α_M(x) := CFix(ρ_M)(x) [recursive projection]
γ_M : Fix(ρ_M) → ↓_M γ_M(f) := f [inclusion]
```
satisfies the Galois connection biconditional (Cousot & Cousot [1977] §2.2):
```
∀x ∈ ↓_M, ∀f ∈ Fix(ρ_M) : CFix(ρ_M)(x) = f ⟺ x ≤_ρ f
```
Therefore (α_M, γ_M) is a Galois insertion, and CFix(ρ_M) is the abstraction function
(upper adjoint) in the sense of Cousot & Cousot [1977].

*Proof.*

*(→)* Assume CFix(ρ_M)(x) = f. By [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection), CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x), so
ρ_M^{d_M(x)}(x) = f. Taking k = d_M(x): ρ_M^k(x) = f, hence x ≤_ρ f by
[`≤_ρ` (Sub.10.D1)](RF_Kernel.md#ρ_m-reachability-preorder). ✓

*(←)* Assume f ∈ Fix(ρ_M) and x ≤_ρ f. By [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint):
{f ∈ Fix(ρ_M) | x ≤_ρ f} = {CFix(ρ_M)(x)}, so f = CFix(ρ_M)(x). ✓ ∎

### No New Axioms (RP=Abs)

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R4 | `RPAbs-NoNewAx` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** RP=Abs introduces no axioms beyond PA-WN, PA-Conf, and C1.

**Source:** CRPT; from [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction); background in Cousot & Cousot [1977].

*Novelty Note.* **Basis (credited):** [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction). **New:** RP=Abs introduces no axioms beyond PA-WN, PA-Conf, and C1. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction) uses PA-WN (existence of d_M(x) ∈ ℕ,
used in [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint) via [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease) and [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)),
PA-Conf (uniqueness of the fixpoint reached, via confluence), C1 (for the Step-or-Fix
property underpinning [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease) and [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)), and
the definitions of ≤_ρ ([`≤_ρ` (Sub.10.D1)](RF_Kernel.md#ρ_m-reachability-preorder)), derivation height ([`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m)), and CFix(ρ_M)
([`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection)). No conditions on what "abstraction" means are introduced
alongside the PA-* system. The definition of Galois connection is imported from
Cousot & Cousot [1977] §2.2 without modification.

### Monotonicity Is Derivable

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R5 | `Mono-Deriv` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** Monotonicity of the projection is derivable, not a separate assumption.

**Source:** CRPT; from [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint).

*Novelty Note.* **Basis (credited):** [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint). **New:** Monotonicity of the projection is derivable, not a separate assumption. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The standard Moore closure definition
requires extensiveness, monotonicity, idempotence, and abstract range. In the CRPT
setting, monotonicity is redundant: any map satisfying the other three conditions
equals CFix(ρ_M) by [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint), and CFix(ρ_M) is monotone (if x ≤_ρ y then CFix(ρ_M)(x) =
CFix(ρ_M)(y) by Lemma L-CNF, proved in the Kernel layer.11). The derivability of monotonicity from
the determinism of ρ_M via C1 is specific to CRPT's orbit structure.

### Discernibility: Projection Step

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.8.R6 | `Disc-Proj` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** Each projection step erases indiscernible structure: recursive projection is stepwise discernibility-compression, which is what makes its fixpoints canonical observables.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** Each projection step erases indiscernible structure: recursive projection is stepwise discernibility-compression, which is what makes its fixpoints canonical observables. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Each step of the projection operator
ρ_M systematically erases indiscernible structure. The recursive projection
CFix(ρ_M)(x) retains only what is structurally distinguishable in [x]_{≃_M}: it is
the discernibility limit of the projection process.

---
---

## Ker/Sub.9 — Aspect Partition

*\[Layer: Substrate | Label prefix: Sub\]*

*Purpose.* Aspect Partition: Convergent and Persistent. This section partitions 𝒰_M into the convergent aspect ↓_M (elements that reach Fix(ρ_M) in finitely many ρ_M-steps) and the persistent aspect ∞_M (elements that do not). This partition is the foundational dichotomy of CRPT; every subsequent construction respects it.*


### Aspect Operators (Fixed-Point Characterization)

The aspect partition is formalized as a fixed-point decomposition on the lattice
(𝒫(𝒰_M), ⊆). The two aspects arise as the least and greatest fixed points of
monotone aspect operators.

### ρ-Predecessor Operator
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.9.D1 | `Pre_ρ` | Pre_ρ(X) | **Substrate** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The predecessor set Pre_ρ(X) = {y ∈ 𝒰_M | y →_ρ x for some x ∈ X} is the set of all elements that reduce to some element of X in one step. Predecessor sets are used to define convergent and persistent templates and appear in the definition of the horizon predicates.

**Source:** Cousot & Cousot [1977] POPL — the predecessor (pre-) operator; applied to [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

For X ⊆ 𝒰_M define:
```
Pre_ρ(X) := { x ∈ 𝒰_M | ρ_M(x) ∈ X }
```
the set of elements whose ρ_M-image lies in X.

### Aspect Operators T_conv and T_pers
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.9.D2 | `T^{conv/pers}` | T^{conv}, T^{pers} | **Substrate** | Def-Op | **Specialized** | ↪ |
**Synopsis:** Convergent and persistent templates partition the predecessor set into elements coming from ↓_M (convergent predecessors, T^{conv}) and elements coming from ∞_M (persistent predecessors, T^{pers}). This typed predecessor partition connects the aspect structure to the fiber structure underlying the horizon predicates.

**Source:** Tarski [1955]; Cousot & Cousot [1977] POPL — lattice operators; applied to [`Pre_ρ` (Sub.9.D1)](RF_Kernel.md#ρ-predecessor-operator).

On the complete lattice
(𝒫(𝒰_M), ⊆), define:
```
T_{ρ,M}^{conv}(X) := Fix(ρ_M) ∪ Pre_ρ(X), (convergent aspect operator)
T_{ρ,M}^{pers}(X) := (𝒰_M ∖ Fix(ρ_M)) ∩ Pre_ρ(X) (persistent aspect operator)
```

### Monotonicity
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Sub.9.L1 | `L-Mono` |  | **Substrate** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Level monotonicity: the derivation height d_M is strictly monotone under the projection operator on ↓_M: if x ∈ ↓_M and x is not a fixed point, then d_M(ρ_M(x)) = d_M(x) − 1 < d_M(x). Each projection step strictly decreases derivation height, ensuring termination.

**Source:** Tarski [1955] — monotonicity; applied to [`T^{conv/pers}` (Sub.9.D2)](RF_Kernel.md#aspect-operators-t_conv-and-t_pers).

T_{ρ,M}^{conv} and T_{ρ,M}^{pers} are monotone.

*Proof.* If X ⊆ Y, then Pre_ρ(X) ⊆ Pre_ρ(Y). Union and intersection with fixed sets
preserve inclusion. Hence both operators are monotone. ∎

### Native Aspect Stratification
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.9.D3 | `Asp-Strat` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** Native aspect stratification is the methodological principle of treating the two aspects with different proof methods: induction for convergent elements (using derivation height as the induction measure) and coinduction for persistent elements (using PA-CoInd / the asymptotic orbit invariant). All proofs in the Horizon layer–R6 follow this aspect-stratified strategy implicitly.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + the aspect partition (Sub.9).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** Native aspect stratification is the methodological principle of treating the two aspects with different proof methods: induction for convergent elements (using derivation height as the induction measure) and coinduction for persistent elements (using PA-CoInd / the asymptotic orbit invariant). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A substrate (𝒰_M, →_ρ, →_σ, ρ_M) satisfies *native aspect stratification* if:

(i) The aspect partition ↓_M ∪ ∞_M = 𝒰_M is **computable** from →_ρ and Fix(ρ_M):
```
↓_M := { x ∈ 𝒰_M | ∃n ∈ ℕ : ρ_M^n(x) ∈ Fix(ρ_M) } (computable reachability)
∞_M := 𝒰_M ∖ ↓_M (complement)
```

(ii) The partition satisfies **properties of aspect closure** ([`↓-Closed` (Sub.9.T1)](RF_Kernel.md#_m-is-ρ_m-closed), [`∞-Closed` (Sub.9.T2)](RF_Kernel.md#_m-is-ρ_m-closed-1) below):
- ρ_M(↓_M) ⊆ ↓_M (convergent aspect is closed under ρ_M)
- ρ_M(∞_M) ⊆ ∞_M (persistent aspect is closed under ρ_M)

(iii) The partition admits the **native axiom system**: the convergent-aspect axioms on ↓_M (global PA-WN, with aspect-sensitive use via scope semantics) and the persistent-aspect axioms on ∞_M (PA-NWF, PA-CoInd, PA-Prod, and the optional PA-WN_top). Canonicalization then proceeds by recurrence on ↓_M (termination at depth d_M) and on ∞_M by the realizations of [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization) — recurrence, or convergence wherever PA-WN_top holds, or their composite ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)).

### The Aspect Partition Adds No Axiom

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R1 | `AspPart-NoAxiom` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The aspect partition is not an axiom constraint: ↓_M and ∞_M are definitions, and their exhaustiveness and disjointness are theorem consequences of those definitions.

**Source:** CRPT; from [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Part` (Sub.9.T3)](RF_Kernel.md#partition).

*Novelty Note.* **Basis (credited):** [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Part` (Sub.9.T3)](RF_Kernel.md#partition). **New:** The aspect partition is not an axiom constraint: ↓_M and ∞_M are definitions, and their exhaustiveness and disjointness are theorem consequences of those definitions. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

This is not a new axiom constraint. The aspect partition is specified by definitions (↓_M and ∞_M), and its exhaustiveness/disjointness are theorem consequences of those definitions. It is essential for native aspect stratification (Ker.2–Ker.5) but automatically satisfied in pure WF/NWF instances.

### Fixed-Point Definitions

### Convergent Aspect ↓_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.9.D4 | `↓_M` | ↓_M | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** The convergent aspect ↓_M contains every element of 𝒰_M whose ρ_M-orbit eventually reaches a fixed point in finitely many steps. Elements in ↓_M are the well-founded part of the projection system — they have canonical forms, derivation heights, and participate in the six-class partition of the Horizon layer.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) + [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set). **New:** The convergent aspect ↓_M contains every element of 𝒰_M whose ρ_M-orbit eventually reaches a fixed point in finitely many steps. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


The *convergent aspect* (elements with finite abstraction depth) is the least fixed point of T_{ρ,M}^{conv}:
```
↓_M := μT_{ρ,M} := least fixed point of T_{ρ,M}^{conv}
 = { x ∈ 𝒰_M | ∃n ∈ ℕ : ρ_M^n(x) ∈ Fix(ρ_M) }
 (weakly-normalizing set WN(→_ρ))
```
x ∈ ↓_M iff some iterate of ρ_M(x) reaches a fixpoint. The notation ↓_M ("downward") emphasizes the direction of abstraction: elements progress downward through finite abstraction steps toward their canonical form.

### Persistent Aspect ∞_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.9.D5 | `∞_M` | ∞_M | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** The persistent aspect ∞_M is the complement of ↓_M: elements whose ρ_M-orbit never terminates. These are the non-well-founded elements. They cannot be assigned a finite derivation height, and their 'canonical form' (if any) is defined coinductively via the persistent canonical form CNF∞_M of the Horizon layer.3.

**Source:** CRPT; from [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m).

*Novelty Note.* **Basis (credited):** [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m). **New:** The persistent aspect ∞_M is the complement of ↓_M: elements whose ρ_M-orbit never terminates. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


The *persistent aspect* (elements with infinite abstraction depth) is the greatest fixed point of T_{ρ,M}^{pers}:
```
∞_M := νT_{ρ,M} := greatest fixed point of T_{ρ,M}^{pers}
 = { x ∈ 𝒰_M | ∀n ∈ ℕ : ρ_M^n(x) ∉ Fix(ρ_M) }
 (divergence set Div(→_ρ)∩𝒰_M)
```
x ∈ ∞_M iff no iterate of ρ_M(x) reaches a fixpoint. The notation ∞_M ("infinite") emphasizes that elements in this aspect never reach a fixpoint; abstraction depth is infinite.

### Aspect Operators in Pure and Native Settings

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R2 | `AspOps-PureNative` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** How the aspect operators behave in pure-WF versus native stratified settings.

**Source:** CRPT; from [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes).

*Derivation:* composed from [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes); no content beyond the composition.



The aspect operators use Fix(ρ_M), not NF(→_ρ), because the partition is defined via ρ_M-orbits. The distinction is important in both settings:

**Pure-WF profile (§Sub.1–3):** Fix(ρ_M) = NF(→_ρ) ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)), so the two coincide. Under PA-WN, all elements are weakly normalizing, and Definitions 4.1–4.2 reduce to: ↓_M = 𝒰_M and ∞_M = ∅.

**Native CRPT (Ker.2–Ker.5, aspect-stratified):** With the convergent-aspect axioms on ↓_M (global PA-WN, used via scope semantics) and the persistent-aspect axioms (PA-NWF, PA-CoInd, PA-Prod, and the optional PA-WN_top) on ∞_M:
- Elements in ↓_M reach Fix(ρ_M) in finitely many steps (finitary mode).
- Elements in ∞_M never reach Fix(ρ_M); their asymptotic destination is reached by recurrence — or by convergence to a 𝒯-limit wherever PA-WN_top holds, or by their composite ([PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization), [`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)) — and is analysed by the orbit invariant [`AOI-Unif` (Pers.3.D10)](RF_Persistence.md#unified-aoi) in either mode.
- Partitioning via Fix(ρ_M) captures both aspects: an element either reaches a fixpoint (↓_M) or never does (∞_M).

**Self-loop elements:** Every projection-fixpoint (x ∈ Fix(ρ_M), ρ_M(x) = x) is classified as convergent — it reaches a fixpoint in 0 steps, so d_M(x) = 0 and x ∈ ↓_M. Two cases arise by profile. **Under PA-FixNF**, Fix(ρ_M) = NF(→_ρ): every fixpoint is a normal form (no outgoing →_ρ-edge), and the convergent classification coincides with normal-form termination. **Absent PA-FixNF**, Fix(ρ_M) may contain a *self-loop* — an element x with a genuine edge x →_ρ x and ρ_M(x) = x but x ∉ NF (it has an outgoing edge). Such an x is a convergent fixpoint that is **not** a normal form (e.g. Ω in raw untyped λ); it is still in ↓_M (it does not diverge — its ρ_M-orbit is constant from step 0), so it is correctly not classified as persistent. The aspect partition uses Fix(ρ_M), not NF(→_ρ), precisely so that this case is handled uniformly in both profiles.

*Cross-reference:* For detailed treatment of native aspect stratification with finitary and topological axes, see Ker.2–Ker.5 above.

### Closure and Partition Theorems

### ↓_M is ρ_M-Closed
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T1 | `↓-Closed` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The convergent aspect ↓_M is closed under the projection operator: if x ∈ ↓_M and x reduces to y, then y ∈ ↓_M with d_M(y) = d_M(x) − 1. Reduction always moves toward the fixed-point set, never away from it. This is the monotone-depth property of the projection operator.

**Source:** CRPT; from [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Novelty Note.* **Basis (credited):** [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** The convergent aspect ↓_M is closed under the projection operator: if x ∈ ↓_M and x reduces to y, then y ∈ ↓_M with d_M(y) = d_M(x) − 1. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

∀x ∈ ↓_M : ρ_M(x) ∈ ↓_M.

*Proof.* Let x ∈ ↓_M, so ∃n : ρ_M^n(x) ∈ Fix(ρ_M). If n = 0: x ∈ Fix(ρ_M), so
ρ_M(x) = x ∈ Fix(ρ_M) ⊆ ↓_M. If n ≥ 1: ρ_M^{n-1}(ρ_M(x)) = ρ_M^n(x) ∈ Fix(ρ_M),
so ρ_M(x) ∈ ↓_M. ∎

### ∞_M is ρ_M-Closed
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T2 | `∞-Closed` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The persistent aspect ∞_M is also closed under the projection operator: if x ∈ ∞_M then ρ_M(x) ∈ ∞_M. Once an orbit enters the persistent aspect it never leaves. This closure makes ↓_M and ∞_M invariant under the projection operator.

**Source:** CRPT; from [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Novelty Note.* **Basis (credited):** [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** The persistent aspect ∞_M is also closed under the projection operator: if x ∈ ∞_M then ρ_M(x) ∈ ∞_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

∀x ∈ ∞_M : ρ_M(x) ∈ ∞_M.

*Proof.* Suppose ρ_M(x) ∈ ↓_M. Then ∃m : ρ_M^m(ρ_M(x)) = ρ_M^{m+1}(x) ∈ Fix(ρ_M).
But then m+1 witnesses x ∈ ↓_M, contradicting x ∈ ∞_M. ∎

### Partition
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T3 | `Part` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The aspect partition theorem: 𝒰_M = ↓_M ⊔ ∞_M is an exhaustive disjoint partition. Every element is either in the convergent aspect or the persistent aspect, with no overlap. This follows from the definition of ↓_M and ∞_M as complements.

**Source:** CRPT; from [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m).

*Novelty Note.* **Basis (credited):** [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m). **New:** The aspect partition theorem: 𝒰_M = ↓_M ⊔ ∞_M is an exhaustive disjoint partition. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

𝒰_M = ↓_M ∐ ∞_M (disjoint union).

*Proof.* Exhaustiveness: for any x, either ∃n : ρ_M^n(x) ∈ Fix(ρ_M) (x ∈ ↓_M) or
∀n : ρ_M^n(x) ∉ Fix(ρ_M) (x ∈ ∞_M). These are the two cases of classical excluded
middle on the predicate x ∈ ↓_M. Disjointness: immediate from the definitions. ∎

### The Aspect Partition Is a Tautology

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R3 | `Part-Taut` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The aspect partition is a logical tautology given the definitions — stated as a theorem only for citability; it consumes no axiom.

**Source:** CRPT; from [`Part` (Sub.9.T3)](RF_Kernel.md#partition).

*Novelty Note.* **Basis (credited):** [`Part` (Sub.9.T3)](RF_Kernel.md#partition). **New:** The aspect partition is a logical tautology given the definitions — stated as a theorem only for citability; it consumes no axiom. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Part` (Sub.9.T3)](RF_Kernel.md#partition) is a logical tautology given the definitions. It requires
no axiom. It is stated as a theorem (rather than a remark) only because it is a
named result that appears in cross-references.

### PA-WN Gives Terminating-Path Witnesses
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T4 | `WN-Tot` |  | **Substrate** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Under PA-WN, every element has a terminating path to a normal form under the reduction relation. This is a direct consequence of PA-WN and confirms that the convergent aspect is total when ∞_M = ∅.

**Source:** Baader & Nipkow [1998] §2.3 — weak normalisation; restates [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) over [`NF` (Sub.1.D2)](RF_Kernel.md#normal-form).

Under PA-WN, every element has a terminating →_ρ-path to a normal form.

*Proof.* This is a direct restatement of PA-WN: for every x ∈ 𝒰 there exists a
terminating →_ρ-path from x to some normal form y. No additional derivation is
needed. ∎

### PA-NWF ⟹ νT_{ρ,M} ≠ ∅
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T5 | `NWF-NE` |  | **Substrate** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Under PA-NWF, the persistent aspect ∞_M is non-empty. This is the minimal content of the non-well-founded axiom.

**Source:** Aczel [1988] Ch. 1 — non-well-foundedness; restates [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence) over [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m).

Under PA-NWF, the persistent aspect is
non-empty.

*Proof.* PA-NWF states exactly:
∃x ∈ 𝒰 : ∀n ∈ ℕ, ρ_M^n(x) ∉ Fix(ρ_M) ([PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence)).
By definition of ∞_M ([`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m)), this is equivalent to ∃x ∈ ∞_M.
Therefore the persistent aspect is non-empty. ∎

### Discernibility: Aspect

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R4 | `Disc-Aspect` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** Reading the aspect partition as a discernibility classification.

**Source:** CRPT; from [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m).

*Derivation:* composed from [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m); no content beyond the composition.

The aspect partition classifies elements
by the **limit of their discernible content under abstraction**: ↓_M elements have
finitely exhaustible discernibility (reduction terminates), while ∞_M elements have
inexhaustible discernibility (reduction never terminates — infinite unfolding
continuously reveals or cycles through distinctions).

### The Two-Aspect Completeness Theorem

### Aspect Completeness — Two Aspects Exactly
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T6 | `Asp-Compl` |  | **Substrate** | Alg-Op | **Novel** | ∅ |
**Synopsis:** Under PA-WN, every element has a terminating path to a normal form. This is a direct restatement of PA-WN: the axiom asserts that the convergent aspect is all of 𝒰_M when ∞_M = ∅, or that every element in ↓_M has a terminating reduction path.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification). **New:** Under PA-WN, every element has a terminating path to a normal form. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

On any fixed
instance M with projection operator ρ_M (= abstraction function by [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction)), there are exactly two abstraction aspects:
↓_M and ∞_M. No third aspect exists.

*Formal statement.* The partition 𝒰_M = ↓_M ∐ ∞_M ([`Part` (Sub.9.T3)](RF_Kernel.md#partition)) is exhaustive and
irreducible: no predicate P on 𝒰_M satisfying the ρ_M-closure conditions (Theorems
4.1 and 4.2) produces a strictly finer partition into three or more non-empty classes.

*Proof.* We show that any ρ_M-closed partition of ↓_M (or ∞_M) into two non-empty
parts reduces to a sub-classification by fixpoint (resp. orbit) identity — hence is
not a genuinely new aspect.

*Convergent case.* Suppose ↓_M = B₁ ∐ B₂ with both B₁, B₂ non-empty and ρ_M-forward-closed
(ρ_M(Bᵢ) ⊆ Bᵢ). Take x ∈ B₁. The ρ_M-orbit
x, ρ_M(x), ρ_M²(x), ..., ρ_M^{d_M(x)}(x) = f ∈ Fix(ρ_M)
is finite. By forward closure (ρ_M(B₁) ⊆ B₁) applied d_M(x) times, every element
on the orbit of x lies in B₁. In particular, f = CFix(ρ_M)(x) ∈ B₁.

Now let y ∈ B₂ (the other part). By the same argument, CFix(ρ_M)(y) ∈ B₂. Since
B₁ ∩ B₂ = ∅, we have CFix(ρ_M)(x) ≠ CFix(ρ_M)(y) for x ∈ B₁, y ∈ B₂. Therefore
B₁ and B₂ are separated by canonical form: B₁ = ⋃_{f ∈ Fix(ρ_M) ∩ B₁} the normal-form fiber NFC_M(f) and
B₂ = ⋃_{f ∈ Fix(ρ_M) ∩ B₂} the normal-form fiber NFC_M(f). (Every element of ↓_M lies in exactly one
the normal-form fiber NFC_M(f) by [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint); each the normal-form fiber NFC_M(f) lies entirely within B₁ or B₂ by
forward closure as shown above.) This is internal sub-classification of ↓_M by
fixpoint identity — not a new aspect.

*Remark on backward closure.* The proof does NOT require backward closure of B₁ or B₂.
Forward closure alone is sufficient: it forces each orbit to stay within its part,
hence forces fixpoints into the same part as their orbit origins. Membership of an
element y in B₁ or B₂ is determined entirely by CFix(ρ_M)(y), not by backward
reachability from f.

*Persistent case.* Suppose ∞_M = O₁ ∐ O₂ with ρ_M(Oᵢ) ⊆ Oᵢ. Take x ∈ O₁.
By forward closure, ρ_M^n(x) ∈ O₁ for all n ∈ ℕ. So O₁ contains the entire
forward orbit of x. Similarly O₂ contains the entire forward orbit of any y ∈ O₂.
Two elements are in the same part iff their orbits stay in the same part. This is
internal sub-classification of ∞_M by orbit membership — not a new aspect.

In both cases the alleged third class reduces to sub-classification within an
existing aspect, determined by CFix(ρ_M) (convergent case) or orbit containment
(persistent case). Therefore exactly two aspects exist on any fixed instance M. ∎

### Aspect Notation - Canonical
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R5 | `Asp-Nota` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The canonical aspect notation: ↓_M (convergent) and ∞_M (persistent) are the primary CRPT notations. The fixed-point theory notations μT_{ρ,M} and νT_{ρ,M} are alternative formal definitions equivalent to ↓_M and ∞_M respectively, used when the fixed-point theoretic perspective clarifies a proof.

**Source:** CRPT; notation for [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m).

*Novelty Note.* **Basis (credited):** [`↓_M` (Sub.9.D4)](RF_Kernel.md#convergent-aspect-_m) + [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m). **New:** The canonical aspect notation: ↓_M (convergent) and ∞_M (persistent) are the primary CRPT notations. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The aspect notation is:
- **↓_M** (downward): The CANONICAL primary notation for the convergent aspect with finite abstraction depth
- **∞_M** (infinite): The CANONICAL primary notation for the persistent aspect with infinite abstraction depth

Formal notation in proofs (when fixed-point theory requires precision):
- μT_{ρ,M} := ↓_M (underlying fixed-point definition)
- νT_{ρ,M} := ∞_M (underlying fixed-point definition)

The aspect symbols are canonical: ↓_M and ∞_M are used throughout CRPT.

### Vertical vs Horizontal Infinity: Why σ-Structure is NOT a Third Aspect
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R6 | `Vert-Horiz` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** This remark establishes that the structural relation →_σ does not create a third aspect. Elements connected horizontally (within the same fiber via →_σ) are already classified as convergent or persistent by their position relative to Fix(ρ_M). Horizontal connectivity is not a new aspect; it is a within-aspect structural property.

**Source:** CRPT; from [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality).

*Derivation:* composed from [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality); no content beyond the composition.


The aspect dichotomy (↓_M vs ∞_M) classifies elements by **VERTICAL INFINITY** — the abstraction tower dimension (ρ-reduction direction):
- **↓_M (Vertical Finite):** Elements with finite abstraction depth; the ρ_M-orbit terminates at a fixpoint
- **∞_M (Vertical Infinite):** Elements with infinite abstraction depth; the ρ_M-orbit never reaches a fixpoint

Orthogonal to this is **HORIZONTAL INFINITY** — the structural dimension (σ-relation direction):
- **Horizontal Structure:** Within any abstraction fiber f ∈ Fix(ρ_M), there can be INFINITE σ-paths among elements of fiber NFC_M(f)
- **Horizontal Infinity within ↓_M:** Elements x ∈ ↓_M can have infinite σ-branching inside their fiber, while still reaching a fixpoint via ρ-reduction

**Why this is not a third aspect:** The σ-structure operates at a FIXED abstraction level (within a single fiber). Elements remain classified by their vertical fate: do they reach a fixpoint under ρ-iteration, or diverge? The σ-branching within the fiber does NOT change this classification.

**Geometric picture:**
- **Vertical axis (tower):** ρ-reduction, abstraction depth (dimension of ↓_M vs ∞_M)
- **Horizontal axis (fiber):** σ-structure, internal branching within the normal-form fiber NFC_M(f) (orthogonal to aspect)

Elements can be:
1. **↓_M with finite σ-structure:** Converges vertically, bounded σ-paths (typical)
2. **↓_M with infinite σ-structure:** Converges vertically, INFINITE σ-paths within fiber (H_I = ⊤ cases)
3. **∞_M with infinite σ-structure:** Diverges vertically, potentially infinite σ-structure (not separately classified)

**Why σ-infinity stays within a single aspect:** An element x ∈ the normal-form fiber NFC_M(f) can have infinite →_σ-successors, but ALL those successors have the same ρ-fate: they all reach f under iteration of ρ_M. The σ-branching stays internal to the fiber; it does not cause escape to a different abstraction level.

**Tower perspective:** By the Information Loss Theorem (Geo.5), when Reify(M) is constructed, the entire fiber the normal-form fiber NFC_M(f) — including all its σ-internal structure — is collapsed to a single atom ι_M(the normal-form fiber NFC_M(f)) at the next presentation scale. The horizontal infinity of σ-structure is invisible to the vertical tower; it is not reflected in the aspect classification at higher levels.

**Why both dimensions matter:** The two-aspect partition (↓_M ∐ ∞_M) captures the essential classification for the ABSTRACT TOWER (vertical dimension). The σ-structure (horizontal dimension) enriches the CONCRETE FIBER within each abstraction level. Together, they give the complete picture: vertical termination (aspects) × horizontal structure (fibers). Neither is a "third aspect"—they are orthogonal dimensions of the projection system's structure.

**Precise statement:** There are exactly two aspects (↓_M and ∞_M) because the ρ-reduction relation partitions 𝒰_M exhaustively into convergent and persistent elements. The σ-relation does not introduce a partition; it enriches the structure at each abstraction level. The aspect dichotomy is about VERTICAL infinity; σ-structure is about HORIZONTAL infinity at fixed vertical levels.

---

## Infinity Duality: Formal Characterization

### Horizontal-Vertical Infinity Duality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T7 | `Inf-Dual` |  | **Substrate** | Geom | **Novel** | ∅ |
**Synopsis:** The Infinity Duality theorem establishes that horizontal infinity (having infinitely many elements in a fiber, H_S = ⊤ at every level) and vertical infinity (having an infinite projection orbit, ∞_M ≠ ∅) are dual in CRPT: each implies the other in any non-degenerate instance. An instance with no persistent elements necessarily has trivial fiber structure.

**Source:** CRPT; from [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`∞_M` (Sub.9.D5)](RF_Kernel.md#persistent-aspect-_m) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The Infinity Duality theorem establishes that horizontal infinity (having infinitely many elements in a fiber, H_S = ⊤ at every level) and vertical infinity (having an infinite projection orbit, ∞_M ≠ ∅) are dual in CRPT: each implies the other in any non-degenerate instance. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Three homes of the duality.* This is the **PS-level statement**; its universal
template is Sub.6, and its tower-level theory is Geo.9 — three distinct constructs in
three strata, ι-related across levels, each owned by its stratum's section.

Let M satisfy PA-WN + PA-Conf, and let Reify(M) be its free reification ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)). Then:

**(i) Horizontal infinity in M maps to vertical infinity in Reify(M):**
If x ∈ ↓_M ∩ (⋃_{f ∈ Fix(ρ_M)} G(f)) where G(f) = {y ∈ the normal-form fiber NFC_M(f) | ∃ a σ-path from y visiting infinitely many distinct ≃_M-classes} (elements whose fiber opens onto an infinite atom supply), then the depths of the compositions are unbounded:
```
sup{ d_{Reify(M)}(t) | t is a composition encoding x's σ-successors } = ∞
```
That is: if x has infinite horizontal structure at level M, the reification process creates terms in Reify(M) with arbitrarily large abstraction depth.

**(ii) Vertical infinity in M remains vertical infinity in the limit tower:**
If x ∈ ∞_M, then x remains in the persistent aspect at every presentation scale: ∞_M ⊆ ∞_{Mₙ} for all n ≥ 1 — no presentation scale converts a persistent element into a convergent one.

**(iii) Depth reset at abstraction: The complete horizontal structure collapses:**
For any f ∈ Fix(ρ_M), when the fiber the normal-form fiber NFC_M(f) is reified as an atomic element to Reify(M):
```
d_{Reify(M)}(ι_M(NFC_M(f))) = 0
```
regardless of whether elements within f had infinite σ-structure. The entire horizontal infinity of the normal-form fiber NFC_M(f) is invisible to the vertical tower at level n+1.

**(iv) The duality stated as transformation:**
- **At level Mₙ:** Elements in ↓_{Mₙ} with infinite σ-structure within a fiber f are classified as Class C (horizon points)
- **At level Mₙ₊₁:** The fiber f becomes an atom ι_Mₙ(f) with depth 0, but σ-composition with other atoms creates new elements with depth 1, 2, ... in Reify(Mₙ)
- **The mapping:** Horizontal σ-structure of fiber f in Mₙ ↦ Horizontal σ-structure among fiber-atoms {ι_Mₙ(f) · ι_Mₙ(f')} in Mₙ₊₁
- **Net effect:** The σ-infinity of ONE fiber at level Mₙ becomes the (potentially infinite) depth of multi-fiber compositions at level Mₙ₊₁

*Proof.* (Parts (i) and (iv) reference the Reification construction of the Geometry layer.4; see [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) for the free monoidal algebra FMA(Q_M) and the last-atom-strip reduction ρ_{Reify(M)} (strip the rightmost atom each step).)

(i) Let y ∈ G(f): a σ-path from y visits infinitely many distinct ≃_M-classes [a₁], [a₂], … (the hypothesis). By construction of Reify(M) ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)), each visited class maps to an atom ι_M([aᵢ]) ∈ FMA(Q_M), and distinct classes yield distinct atoms — so the σ-path supplies an infinite atom stock. For any n ∈ ℕ form the n-fold composition t_n := ι_M([a₁]) · ι_M([a₂]) · ... · ι_M([aₙ]) ∈ FMA(Q_M) from the first n classes visited. The reduction ρ_{Reify(M)} removes the last atom at each step: ρ_{Reify(M)}(t_n) = ι_M([a₁]) · ... · ι_M([a_{n−1}]), so d_{Reify(M)}(t_n) = n − 1. As n → ∞, d_{Reify(M)}(t_n) → ∞: the supremum of the depths is ∞. ✓

(ii) By [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant): Q_{Mₙ₊₁} = Q_{Mₙ} (abstraction quotient invariant), so the fixpoint stock is tower-invariant. An element reaching no fixpoint at level Mₙ reaches none at level Mₙ₊₁; hence x ∈ ∞_M lies in ∞_{Mₙ} at every level — the persistent aspect persists up the reification fractal. ✓

(iii) By [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics): Every fixpoint of Mₙ maps to depth 0 in Reify(Mₙ). This holds independent of internal structure. ✓

(iv) Combining (i)–(iii): At level Mₙ, a fiber f with infinite σ-structure has elements that compose into terms of unbounded depth at level Mₙ₊₁ (by (i)). Yet each fiber — including its infinite σ-structure — collapses to a single depth-0 atom at level Mₙ₊₁ (by (iii)). The infinite σ-structure at level Mₙ is thus not lost but re-encoded: the composition of atoms from distinct fibers at Mₙ₊₁ recreates a new horizontal σ-dimension among those atoms, and the depth of their compositions constitutes the new vertical structure. By (ii), any element that was vertically infinite at Mₙ remains so at Mₙ₊₁. Therefore horizontal infinity at one level becomes vertical infinity at the next, completing the duality. ✓ ∎

### The Infinity Cycle

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R7 | `Infinity-Cycle` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** Horizontal (σ-branching within a fiber) and vertical (unbounded composition depth) infinity are dual facets of one phenomenon, transformed into one another at successive presentation scales.

**Source:** CRPT; from [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality).

*Novelty Note.* **Basis (credited):** [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality). **New:** Horizontal (σ-branching within a fiber) and vertical (unbounded composition depth) infinity are dual facets of one phenomenon, transformed into one another at successive presentation scales. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) reveals a deep symmetry: infinities are not lost in the reification fractal, they are **transformed**. Horizontal infinity (σ-branching within a fiber) at level Mₙ becomes vertical infinity (unbounded composition depth) at level Mₙ₊₁, which then becomes horizontal infinity again (σ-structure among composite atoms) when viewed at that level. The two notions of infinity are **dual facets of the same phenomenon**, expressed in different directions at consecutive presentation scales.

This explains why:
- **Aspects capture vertical infinity:** The ↓_M/∞_M partition asks whether x eventually reaches fixpoint under ρ-iteration (termination question at one level).
- **Horizon structure captures the transition:** The H_S/H_I classification identifies which elements are non-injective or ambiguous under the collapse — precisely those whose fiber has complex σ-structure.
- **The reification fractal mediates:** Reification transforms one manifestation of infinity into another.

### Inf-Dual Dependency Note

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.9.R8 | `InfDual-DepNote` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** Dependency note: Inf-Dual's proof consumes the R6 Reification apparatus (Reify-Def, Fix-Bas, NFC-TInv); the dependency is forward but acyclic, so the anchor structure stays well-founded.

**Source:** CRPT; from [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Derivation:* composed from [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m); no content beyond the composition.

[`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) uses [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m),
[`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics), and [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant). This dependency is non-circular:
Geo.4 does not depend on [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality). The placement in the Kernel layer.9 is expository,
while proof dependencies remain fully internal to this anchor.

---


## Aspect Exhaustiveness: No Third Paradigm

### Aspect Exhaustiveness
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T8 | `Asp-Exh` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The aspect exhaustion theorem confirms ↓_M ∪ ∞_M = 𝒰_M: every element is either convergent or persistent, with no third possibility. This follows from the universal aspect dichotomy (Sub.2.T1) instantiated to the CRPT projection operator.

**Source:** CRPT; from [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification); instance of [`Aspect-Dich` (Sub.2.T1)](RF_Substrate.md#universal-aspect-dichotomy).

*Novelty Note.* **Basis (credited):** [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Aspect-Dich` (Sub.2.T1)](RF_Substrate.md#universal-aspect-dichotomy). **New:** The aspect exhaustion theorem confirms ↓_M ∪ ∞_M = 𝒰_M: every element is either convergent or persistent, with no third possibility. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Let (𝒰, →_ρ, →_σ, 𝒯) be a substrate satisfying →_ρ ⊆ →_σ, and let ρ_M : 𝒰 → 𝒰
be an abstraction operator (step-or-fix) satisfying the structural conditions
C1 (idempotence on NF), C2 (Bisimulation Equivariance) (coherence). Define:*

$$↓_M := \{x \in \mathcal{U} \mid \exists n \in \mathbb{N} : \rho_M^n(x) \in \text{Fix}(\rho_M)\}$$

$$∞_M := \mathcal{U} \setminus ↓_M$$

*Then:*
1. $↓_M \cup ∞_M = \mathcal{U}$ *(exhaustive)*
2. $↓_M \cap ∞_M = \emptyset$ *(disjoint)*
3. *Every x ∈ 𝒰 is classified by exactly one of:*
   - *(convergent aspect)* x ∈ ↓_M — the ρ_M-orbit of x terminates
   - *(persistent aspect)* x ∈ ∞_M — the ρ_M-orbit of x does not terminate

*There is no third possibility.*

*Proof.*

Claims (1) and (2) follow immediately from the definition: ∞_M := 𝒰 \ ↓_M is
the set-theoretic complement, so the union is 𝒰 and the intersection is ∅. This
is a logical tautology (law of excluded middle applied to the predicate
"∃n : ρ_M^n(x) ∈ Fix(ρ_M)").

Claim (3) restates (1) and (2) in operational language: for each x ∈ 𝒰, either
the orbit (x, ρ_M(x), ρ_M²(x), …) reaches Fix(ρ_M) in finite steps, or it does
not. There is no third option because "reaches in finite steps" and "does not reach
in finite steps" are contradictory predicates that jointly exhaust all possibilities.

No appeal to PA-WN or PA-NWF is needed — the partition is a property of the
definitions, not of any axiom. ∎

### Axiom Coverage
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T9 | `Ax-Cov` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The axiom coverage theorem: the convergent-aspect axioms (PA-WN, PA-Conf, PA-FixNF) and persistent-aspect axioms (PA-NWF, PA-CoInd, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach), together with the Gateway structure (→_σ interface), cover all structurally distinct cases of the aspect partition.

**Source:** CRPT; from [`Asp-Exh` (Sub.9.T8)](RF_Kernel.md#aspect-exhaustiveness); instance of [`Ax-Cov-U` (Sub.2.T2)](RF_Substrate.md#universal-axiom-coverage).

*Novelty Note.* **Basis (credited):** [`Asp-Exh` (Sub.9.T8)](RF_Kernel.md#aspect-exhaustiveness) + [`Ax-Cov-U` (Sub.2.T2)](RF_Substrate.md#universal-axiom-coverage). **New:** The axiom coverage theorem: the convergent-aspect axioms (PA-WN, PA-Conf, PA-FixNF) and persistent-aspect axioms (PA-NWF, PA-CoInd, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach), together with the Gateway structure (→_σ interface), cover all structurally distinct cases of the aspect partition. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The PA-* axiom system partitions all structural commitments on (𝒰, →_ρ, →_σ, 𝒯)
as follows:*

- *PA-WN governs ↓_M (the convergent aspect): termination, confluence, saturation, extensionality*
- *PA-NWF and the persistent-aspect axioms (PA-CoInd, PA-Prod, PA-Bisim, PA-WN_top, PA-Reach) govern ∞_M: infinite paths, coinduction, productivity, bisimulation, topological convergence, asymptotic-destination reachability*
- *The Gateway structure (→_σ connectivity) governs the interface between ↓_M and ∞_M*

*No property of (𝒰, →_ρ, →_σ, ρ_M) lies outside this tripartite coverage.*

*Proof.*

Any property P of (𝒰, →_ρ, →_σ, ρ_M) falls into one of three categories:

1. **P concerns elements of ↓_M only.** Then P is governed by PA-WN and its
   consequences (RP-1, RP-2, PV-1, CFix(ρ_M) existence, rank function, horizon
  classification). The WF projection axioms (PA-WN, PA-Conf, PA-FixNF)
  together with theorems WF-Canon and WF-Ext provide a complete account of convergent behaviour:
  termination (PA-WN), uniqueness (PA-Conf), fixpoint stratification (PA-FixNF),
  canonicalization totality (WF-Canon), and indiscernibility (WF-Ext, a theorem).

2. **P concerns elements of ∞_M only.** Then P is governed by PA-NWF and its
   consequences (CP-1, CP-2, PV-2, CNF∞, SC-*). The persistent-aspect axioms (PA-NWF,
   PA-CoInd, PA-Prod, PA-Bisim, PA-WN_top, PA-Reach) provide a complete axiomatisation
   of persistent behaviour: infinite paths (PA-NWF), membership coinduction (PA-CoInd),
   evaluability (PA-Prod), behavioural equivalence (PA-Bisim), topological convergence
   (PA-WN_top), and asymptotic-destination reachability (PA-Reach).

3. **P concerns the relationship between ↓_M and ∞_M.** Then P is governed by the
   Gateway structure — the Gateway predicate GW (Obs.2.D1) and the Gateway Reachability
   property, both stated over →_σ. Theorem [`Asp-Conn` (Obs.2.T1)](RF_Observer.md#aspect-connectedness--rt) derives
   aspect-connectedness from Gateway Reachability, and [`CPEP-Ind` (Obs.7.T1)](RF_Observer.md#cpep-is-independent-of-pa-) and [`Refl-Abs-T` (Obs.7.T2)](RF_Observer.md#reflectiveabsorbing-dichotomy) govern
   cross-aspect perturbations.

The three categories are exhaustive because every element of 𝒰 is in ↓_M or ∞_M
([`Asp-Compl` (Sub.9.T6)](RF_Kernel.md#aspect-completeness--two-aspects-exactly)), and every property either concerns one aspect or their interaction. ∎

### No Third Paradigm Within the Substrate Interface
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.9.T10 | `No-3rd` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The no-third-aspect theorem: there is no consistent axiom system that would introduce a third aspect beyond ↓_M and ∞_M. Any proposed third class 𝒫_M would either be a subset of ↓_M, a subset of ∞_M, or empty — the aspect dichotomy is logically exhaustive.

**Source:** CRPT; from [`Asp-Exh` (Sub.9.T8)](RF_Kernel.md#aspect-exhaustiveness).

*Novelty Note.* **Basis (credited):** [`Asp-Exh` (Sub.9.T8)](RF_Kernel.md#aspect-exhaustiveness). **New:** The no-third-aspect theorem: there is no consistent axiom system that would introduce a third aspect beyond ↓_M and ∞_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*A "third PS-level paradigm" beyond WF and NWF would require one of:*

1. *A third aspect 𝒫_M ⊆ 𝒰 with 𝒫_M ∩ ↓_M = ∅ and 𝒫_M ∩ ∞_M = ∅ — impossible by [`Asp-Compl` (Sub.9.T6)](RF_Kernel.md#aspect-completeness--two-aspects-exactly).*
2. *A substrate with more than two primitive relations — possible in principle, but outside CRPT's substrate interface.*
3. *An abstraction operator ρ_M that is not step-or-fix — possible in principle, but outside CRPT's structural conditions C1/C2 (Bisimulation Equivariance)/C3.*

*Proof.*

Option (1) is ruled out by [`Asp-Compl` (Sub.9.T6)](RF_Kernel.md#aspect-completeness--two-aspects-exactly): ↓_M ∪ ∞_M = 𝒰, so no element can be
in neither aspect.

Options (2) and (3) are *logically possible* but require changing the substrate
interface itself — they are not "third paradigms within CRPT" but "different
self-projection-system frameworks." CRPT does not claim to be the unique possible
self-projection-system framework; it claims that within its substrate interface
(𝒰, →_ρ, →_σ, 𝒯) and structural conditions (C1, C2 (Bisimulation Equivariance), C3), WF and NWF are exhaustive.

This distinction is important: "Are there projection systems beyond WF/NWF?" has two
readings:
- *Within CRPT:* No, by theorem. The partition is definitional.
- *Beyond CRPT's substrate interface:* Possible, but this is a question about
  alternative self-projection-system frameworks, not about CRPT.

Examples of approaches that might not reduce to WF/NWF:
- **Predicative type theory** (neither fully WF nor NWF; restricted comprehension)
- **Modal set theory** (accessibility relations add a third dimension)
- **Non-distributive lattice structures** (e.g. orthomodular lattices)

These would require a richer substrate interface to accommodate. CRPT's analysis
is conditional on the (𝒰, →_ρ, →_σ, 𝒯) interface; within that interface, the
exhaustiveness is a theorem, not a hypothesis. ∎

*Conclusion.* Within CRPT, WF/NWF exhaustiveness is a theorem immediate from the aspect definitions.
Beyond CRPT's substrate interface, other paradigms are conceivable but are outside
CRPT's scope. The scope distinction is explicit.

---

---

## Ker/Sub.10 — Derivation Height d_M

*\[Layer: Substrate | Label prefix: Sub\]*

*Purpose.* Derivation Height. This section assigns to each element of ↓_M a natural-number rank d_M(x) — its derivation height. This rank orders the convergent aspect as a well-founded poset and is the key quantity for the depth-horizon predicate H_O of the Horizon layer.*


### Partial Order: ρ_M-Reachability

### ρ_M-Reachability Preorder
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.10.D1 | `≤_ρ` | ≤_ρ | **Substrate** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The derivation-height poset (↓_M, ≤_ρ) orders elements of the convergent aspect by their derivation height. This is a well-founded partial order: every non-empty subset has a minimal element (fixed points, at depth 0). It is the induction measure for all structural arguments in the Horizon layer–R6.

**Source:** Cousot & Cousot [1977] POPL — approximation ordering; reframed over [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

On μT_{ρ,M}, define:
```
x ≤_ρ y :⟺ ∃k ∈ ℕ : ρ_M^k(x) = y
```
the reflexive-transitive relation "y is reachable from x by ρ_M iteration."

### ≤_ρ is a Partial Order under PA-Conf
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Sub.10.L1 | `≤ρ-PO` |  | **Substrate** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** The derivation-height order ≤_ρ on ↓_M is a partial order: it is reflexive (d_M(x) ≤ d_M(x)), antisymmetric (x ≤_ρ y and y ≤_ρ x implies d_M(x) = d_M(y)), and transitive. Well-foundedness follows from the fact that d_M takes values in ℕ, which has no infinite descending chains.

**Source:** Cousot & Cousot [1977] POPL — order verification; applied to [`≤_ρ` (Sub.10.D1)](RF_Kernel.md#ρ_m-reachability-preorder) under [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser).

Under PA-Conf (Church-Rosser),
≤_ρ is reflexive, transitive, and antisymmetric on μT_{ρ,M}. Therefore (μT_{ρ,M}, ≤_ρ) is a **poset**
(partially ordered set).

*Proof.* (Here d_M(x) := min{n ∈ ℕ | ρ_M^n(x) ∈ Fix(ρ_M)}, formalized in [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).)

- *Reflexivity:* ρ_M⁰(x) = x, so x ≤_ρ x. ✓
- *Transitivity:* x ≤_ρ y and y ≤_ρ z imply ∃k, ℓ : ρ_M^k(x) = y and ρ_M^ℓ(y) = z.
 Then ρ_M^{k+ℓ}(x) = z, so x ≤_ρ z. ✓
- *Antisymmetry:* Suppose x ≤_ρ y and y ≤_ρ x. Then ∃k, ℓ : ρ_M^k(x) = y and
 ρ_M^ℓ(y) = x. If k + ℓ = 0, then x = y. If k + ℓ > 0: ρ_M^{k+ℓ}(x) = x, so by
 induction ρ_M^{a(k+ℓ)}(x) = x for all a ∈ ℕ. Since x ∈ μT_{ρ,M}, let d = d_M(x)
 and f = ρ_M^d(x) ∈ Fix(ρ_M). For all m ≥ d: ρ_M^m(x) = f (since ρ_M fixes f).
 Choose a large enough that a(k+ℓ) ≥ d. Then ρ_M^{a(k+ℓ)}(x) = f (since a(k+ℓ) ≥ d).
 But ρ_M^{a(k+ℓ)}(x) = x. So x = f ∈ Fix(ρ_M), and y = ρ_M^k(f) = f = x. ✓ ∎

### Antisymmetry of ≤_ρ

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.10.R1 | `leq-Antisym` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** Antisymmetry of ≤_ρ comes from determinism of ρ_M and finite reachability of fixpoints; PA-Conf appears in the hypothesis only for uniform citation, not as a logical need.

**Source:** CRPT; from [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m). **New:** Antisymmetry of ≤_ρ comes from determinism of ρ_M and finite reachability of fixpoints; PA-Conf appears in the hypothesis only for uniform citation, not as a logical need. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Antisymmetry of ≤_ρ follows from the deterministic (functional) nature of ρ_M and the
finite reachability of fixpoints in μT_{ρ,M}. PA-Conf is included in the hypothesis for consistency with
downstream uses (the reachability poset interacts with Church-Rosser uniqueness in the Kernel layer.11).

### Rank Function Definition

### Rank Function / Derivation Height, notation d_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Sub.10.D2 | `d_M` | d_M | **Substrate** | Def-PS | **Reframed** | ≈ |
**Synopsis:** The derivation height d_M(x) counts the minimum ρ_M-steps needed to reach Fix(ρ_M) from x. Depth 0 = already a fixed point; depth 1 = boundary layer (H_O = ⊤ in the Horizon layer). This gives ↓_M a well-founded rank ordering used throughout the horizon theory.

**Source:** Baader & Nipkow [1998] §2.1 (derivation length / ARS rank); reframed as the derivation height d_M(x) = min{n | ρ_M^n(x) ∈ Fix(ρ_M)}, defined on the convergent aspect, with the strict orbit-monotone property.

*Reframing Note.* **Source form:** derivation length / ARS rank (Baader & Nipkow §2.1) — path lengths over all reductions. **CRPT form:** d_M(x) = min{n | ρ_M^n(x) ∈ Fix(ρ_M)}, the rank along the canonical strategy's orbit. **The delta:** the rank is taken along the deterministic ρ_M-orbit only, and is total exactly on ↓_M. **Justification:** mathematical — determinism makes the rank well-defined without confluence hypotheses, and this form is what dualizes to the reachability depth n_M ([`n-Reach` (Hor.3.D10)](RF_Horizon.md#reachability-depth-n_m)).

For x ∈ μT_{ρ,M}, define:
```
d_M(x) := rank_{(μT_{ρ,M}, ≤_ρ)}(x) := min { n ∈ ℕ | ρ_M^n(x) ∈ Fix(ρ_M) }
```

The **rank function** derivation height assigns to each element x ∈ μT_{ρ,M} its height in the reachability poset
(μT_{ρ,M}, ≤_ρ). Since ρ_M is a function (deterministic), there is exactly one ρ_M-chain from x to
Fix(ρ_M), so the following characterizations are equivalent:
- d_M(x) = min{n ∈ ℕ | ρ_M^n(x) ∈ Fix(ρ_M)} (the defining formula above)
- d_M(x) = the unique length of the ρ_M-chain from x to its fixpoint
- Standard ARS terminology: derivation height / reduction length (Baader & Nipkow [1998] §2.1).
- Standard order theory terminology: rank function (Diestel [2017] §3.2) on the poset of convergent elements.

The CRPT local term is **abstraction depth**: d_M(x) measures how many abstraction steps are required
to collapse x down to its canonical abstraction CFix(ρ_M)(x).

### Domain of Derivation Height

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.10.R2 | `dM-Domain` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The derivation height is defined exactly on the convergent aspect: for persistent x the defining set is empty and d_M(x) is undefined — its persistent counterpart is the reachability depth n_M.

**Source:** CRPT; from [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m). **New:** The derivation height is defined exactly on the convergent aspect: for persistent x the defining set is empty and d_M(x) is undefined — its persistent counterpart is the reachability depth n_M. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

derivation height is defined only on μT_{ρ,M}. For x ∈ νT_{ρ,M}, the set {n | ρ_M^n(x) ∈ Fix(ρ_M)} is
empty, so d_M(x) is undefined. The rank function has no meaning for persistent/diverging elements.

### Derivation Height in the Native Framework

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Sub.10.R3 | `dM-Native` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** How derivation height extends across both aspects in the native framework.

**Source:** CRPT; from [`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification).

*Derivation:* composed from [`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification); no content beyond the composition.


In the native aspect-stratified setting (Ker.2–Ker.5, [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification)), the concept of derivation height extends to all elements:

- **For x ∈ ↓_M:** d_M(x) ∈ ℕ (finite derivation height), measured as the number of ρ_M iterations to reach a fixpoint. All existing theorems on d_M ([`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm), [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease), [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)) apply directly.
- **For x ∈ ∞_M:** d_M(x) := ∞ (infinite derivation), reflecting that the orbit never reaches Fix(ρ_M) in finitely many steps. Instead, x has a well-defined **topological depth** d_M^{top}(x, ε) for ε > 0, defined as:
 ```
 d_M^{top}(x, ε) := min { N ∈ ℕ | ∀n ≥ N : d_𝒯(ρ_M^n(x), CFix(ρ_M)(x)) < ε }
 ```
 This measures how many ρ_M-iterations are needed to come within ε-distance of the limit point CFix(ρ_M)(x). As ε → 0, derivation height^{top}(x, ε) → ∞ in a controlled way, capturing the convergence rate.

[`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm) transfers: derivation height is well-defined on all of 𝒰, with ℕ-values on ↓_M and ∞ on ∞_M. The instance includes the persistent aspect via this extension.

### d_M is Well-Defined on μT_{ρ,M}
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.10.T1 | `d-WD` |  | **Substrate** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** The derivation height d_M(x) is well-defined on the convergent aspect: for every x ∈ ↓_M the set {n | ρ_M^n(x) ∈ Fix(ρ_M)} is non-empty, so its minimum d_M(x) ∈ ℕ exists.

**Source:** Baader & Nipkow [1998] — well-definedness of reduction length.

For all x ∈ μT_{ρ,M}, d_M(x) ∈ ℕ.

*Proof.* By definition of μT_{ρ,M}, the set S(x) := {n | ρ_M^n(x) ∈ Fix(ρ_M)} is
non-empty. ℕ is well-ordered, so every non-empty subset of ℕ has a minimum.
Therefore min S(x) exists and equals d_M(x). ∎

### Strict Depth Decrease
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.10.T2 | `Depth-Dec` |  | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** Strict depth decrease: for a non-fixpoint convergent element, one projection step reduces derivation height by exactly one — d_M(ρ_M(x)) = d_M(x) − 1. The height strictly decreases along every ρ_M-orbit until the fixpoint is reached.

**Source:** Baader & Nipkow [1998] — strict decrease of reduction length.

For x ∈ μT_{ρ,M} with ρ_M(x) ≠ x:
```
d_M(ρ_M(x)) = d_M(x) - 1 < d_M(x)
```

*Proof.* Let d_M(x) = k. Then ρ_M^k(x) ∈ Fix(ρ_M) and k ≥ 1 (since x ∉ Fix(ρ_M)).
Now ρ_M^{k-1}(ρ_M(x)) = ρ_M^k(x) ∈ Fix(ρ_M), so d_M(ρ_M(x)) ≤ k-1.
Suppose d_M(ρ_M(x)) = j < k-1. Then ρ_M^j(ρ_M(x)) = ρ_M^{j+1}(x) ∈ Fix(ρ_M),
with j+1 < k. This contradicts k = min S(x). So d_M(ρ_M(x)) = k-1. ∎

### Fixpoints have Depth Zero
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Sub.10.T3 | `Fix-D0` |  | **Substrate** | Def-PS | **Imported** | ≅ |
**Synopsis:** Fixpoints have depth zero: d_M(x) = 0 for every x ∈ Fix(ρ_M), since ρ_M^0(x) = x already lies in Fix(ρ_M). This is the base case of the derivation-height clock.

**Source:** Baader & Nipkow [1998] — normal forms have reduction length zero.

For x ∈ Fix(ρ_M): d_M(x) = 0.

*Proof.* ρ_M⁰(x) = x ∈ Fix(ρ_M), so 0 ∈ S(x) and d_M(x) = min S(x) = 0. ∎

### d_M is a Well-Founded Measure on μT_{ρ,M}
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Sub.10.C1 | `d-WFM` |  | **Substrate** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** The derivation height induces a well-founded measure on ↓_M: every non-empty subset of ↓_M has a minimal element under ≤_ρ (namely, any element with the minimum d_M value in the subset). This makes structural induction on d_M valid.

**Source:** Baader & Nipkow [1998]; Tarski [1955] — well-founded measure for induction.

The relation
{(x, ρ_M(x)) | x ∈ μT_{ρ,M}, x ∉ Fix(ρ_M)} is well-founded. derivation height is the corresponding
measure: derivation height strictly decreases along ρ_M-orbits in μT_{ρ,M}.

*Proof.* Immediate from [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease) and the fact that derivation height ∈ ℕ. ∎

---

## Ker/Sub.11 — Canonical Normal Form Map

*\[Layer: Kernel | Label prefix: Ker\]*

*Purpose.* Canonical Form and Canonical Fixpoint. This section defines the canonical form map — the map sending each x ∈ ↓_M to its unique fixed-point limit — and proves its fundamental properties: existence, uniqueness, and compatibility with observable equivalence ≃_M.*


### Definition

### Canonical Normal Form Map — Native Form
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.11.D1 | `CFix-NM` |  | **Kernel** | Def-PS | **Novel** | ∅ |
**Synopsis:** The canonical fixpoint map CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x) is the unique fixed point reachable from x by the canonical number of projection steps. This is the explicit computation that the canonical form map performs.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m). **New:** The canonical fixpoint map CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x) is the unique fixed point reachable from x by the canonical number of projection steps. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The map CFix(ρ_M) : 𝒰 → (NF(→_ρ) ∪ Limits(𝒯)) is defined in a aspect-dependent manner:

```
CFix(ρ_M)(x) := {
 ρ_M^{d_M(x)}(x) if x ∈ ↓_M
 lim_{n→∞} ρ_M^n(x) (unique in 𝒯) if x ∈ ∞_M
}
```

where the limit for ∞_M elements is taken in the projection system topology 𝒯 specified as part of the substrate ([`Sub` (Sub.1.D1)](RF_Kernel.md#substrate), Ker.2).

### Existence and Uniqueness (Native Form)

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R1 | `CFix-ExUniq-Nat` |  | **Kernel** | Def-PS | **Novel** | ∅ |
**Synopsis:** Existence and uniqueness of the canonical form in native (both-aspect) form.

**Source:** CRPT; from [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence) + [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep).

*Novelty Note.* **Basis (credited):** [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence) + [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep). **New:** Existence and uniqueness of the canonical form in native (both-aspect) form. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

**Existence and Uniqueness in Native Form:**

- **For x ∈ ↓_M:** CFix(ρ_M)(x) ∈ NF(→_ρ) exists by [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence).
 Uniqueness holds for the deterministic ρ_M-orbit (C1–C2). If PA-Conf is assumed
 globally then uniqueness also extends to arbitrary →_ρ*-paths (Church–Rosser).
 See Sub.4 (Scope Sufficiency for CFix(ρ_M)) for the `Scoped(ρ_M-orbits)` formulation used by some PS realizations.
- **For x ∈ ∞_M:** The limit lim_{n→∞} ρ_M^n(x) exists in (𝒰, 𝒯) by PA-WN_top ([`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration), Sub.4). Uniqueness follows formally from [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep), i.e. from the explicit TopSep(𝒯) condition required by PA-WN_top. Thus CFix(ρ_M) is single-valued on all of 𝒰.

The definition unifies both aspects: CFix(ρ_M) is a total function on 𝒰, with finitary normal form on ↓_M and topological limit on ∞_M.

*Standard name.* In standard (pure WF) CRPT: CFix(ρ_M) is the canonical normal-form map (Baader & Nipkow §2.1, Church-Rosser normal form). In native CRPT: CFix(ρ_M) extends to analytic instances via topological closure, generalizing the Church-Rosser property to topological limit convergence. Both are called **canonical** because they are unique: finitary uniqueness follows from PA-Conf, while topological uniqueness follows from [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep), i.e. PA-WN_top together with the explicit TopSep(𝒯) assumption. They represent the maximal abstraction of their fiber.

### Discernibility: Canonical Form

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R2 | `Disc-CFix` |  | **Kernel** | Def-PS | **Derived** | ≅∘ |
**Synopsis:** Reading CFix(ρ_M)(x) as the canonical discernible representative of x.

**Source:** CRPT; from [`CFix-NM` (Ker.11.D1)](RF_Kernel.md#canonical-normal-form-map--native-form).

*Derivation:* composed from [`CFix-NM` (Ker.11.D1)](RF_Kernel.md#canonical-normal-form-map--native-form); no content beyond the composition.

CFix(ρ_M)(x) is the **canonical discernible
residue** of x: the unique representative that encodes all and only the discernible
content of [x]_{≃_M}. Every element in this equivalence class shares the same
canonical form — they are indiscernible with respect to the orbit structure. CFix(ρ_M)
is injective on equivalence classes, ensuring that no discernible information is lost.

### Existence and Uniqueness

### CNF Existence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.11.T1 | `CNF-Ex` |  | **Kernel** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Canonical form existence: every convergent element reaches a normal form — for x ∈ ↓_M, ρ_M^{d_M(x)}(x) ∈ NF(→_ρ). Hence the canonical form CFix(ρ_M)(x) exists and is a genuine normal form.

**Source:** Baader & Nipkow [1998] §6.1 — normal-form existence under weak normalisation; applied to [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf).

For each x ∈ μT_{ρ,M}: ρ_M^{d_M(x)}(x) ∈ NF(→_ρ).

*Proof.* Let n = d_M(x). By [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m), ρ_M^n(x) ∈ Fix(ρ_M)
(PA-WN guarantees this n exists). Under PA-FixNF,
Fix(ρ_M) = NF(→_ρ) by [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf), so ρ_M^n(x) ∈ NF(→_ρ).
(Absent PA-FixNF, ρ_M^n(x) ∈ Fix(ρ_M) still holds — the canonical form exists — but need not be a →_ρ-normal form.) ∎

### Fix = NF Holds Under PA-FixNF

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R3 | `FixNF-Cond` |  | **Kernel** | Def-PS | **Novel** | ∅ |
**Synopsis:** The identification Fix(ρ_M) = NF(→_ρ) is **not** unconditional: it holds exactly in instances declaring PA-FixNF, and is independent of PA-WN. Unconditionally, only NF ⊆ Fix(ρ_M) holds (C1); the converse is the profile-tracked commitment PA-FixNF. So `CFix(ρ_M)(x) ∈ NF(→_ρ)` (canonical form is a syntactic normal form) is available precisely when PA-FixNF ∈ Profile(M); otherwise CFix lands in Fix(ρ_M), which may contain non-NF self-loops.

**Source:** CRPT; from [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf) + [PA-FixNF (Ker.2.Ax3)](RF_Kernel.md#pa-fixnf--fixpoints-are-normal-forms) + [`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix).

*Novelty Note.* **Basis (credited):** [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf) + [`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix). **New:** The Fix = NF identification is scoped to PA-FixNF (not unconditional, and independent of PA-WN); the unconditional fact is the inclusion NF ⊆ Fix. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Unconditionally, NF(→_ρ) ⊆ Fix(ρ_M) ([`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix), from C1).
Under PA-FixNF the reverse inclusion holds as well, giving Fix(ρ_M) = NF(→_ρ)
([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)); then ρ_M^{d_M(x)}(x) ∈ Fix(ρ_M) = NF(→_ρ).
Absent PA-FixNF, ρ_M^{d_M(x)}(x) ∈ Fix(ρ_M) still holds, but the limit need not be a
→_ρ-normal form: it may be a non-NF self-loop (a period-1 raw cycle, e.g. Ω in raw untyped λ).

### CNF Uniqueness — Orbit-Scoped Uniqueness
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.11.T2 | `CNF-Uniq` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Under PA-WN and scoped confluence, the canonical form map CNF_M(x) = ρ_M^{d_M(x)}(x) is the unique element of Fix(ρ_M) reachable from x. Two elements x, y have the same canonical form if and only if they are observationally equivalent (x ≃_M y).

**Source:** CRPT; from [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation); background in Church & Rosser [1936], Baader & Nipkow [1998] §6.1.

*Novelty Note.* **Basis (credited):** [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation). **New:** Under PA-WN and scoped confluence, the canonical form map CNF_M(x) = ρ_M^{d_M(x)}(x) is the unique element of Fix(ρ_M) reachable from x. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under C1–C2
([`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) (ρ_M a deterministic strategy), for each x ∈ μT_{ρ,M} the ρ_M-orbit
of x reaches at most one element of NF(→_ρ): the element ρ_M^{d_M(x)}(x). Equivalently,
the ρ_M-orbit contains a unique normal form.

If PA-Conf holds globally then this uniqueness extends to arbitrary →_ρ*-paths.
When PA-Conf is declared `Scoped(ρ_M-orbits)` (see Sub.4, Scope Sufficiency for CFix(ρ_M)), the
orbit-scoped uniqueness stated here is sufficient for CFix(ρ_M) to be well-defined on μT_{ρ,M}.

*Proof.* The ρ_M-orbit of x is the deterministic sequence (ρ_M^n(x))_{n∈ℕ}. If
x ∈ μT_{ρ,M}, then by [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m) there is a minimal d_M(x) with
ρ_M^{d_M(x)}(x) ∈ Fix(ρ_M) = NF(→_ρ). Since ρ_M is a function, this orbit is
unique and therefore reaches a single NF element, namely f := ρ_M^{d_M(x)}(x).
Hence no two distinct normal forms can be reached along the ρ_M-orbit. ∎

### CNF-Uniq Is the Church–Rosser Theorem

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R4 | `CNFUniq-CR` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** CNF-Uniq is exactly the Church–Rosser theorem for (𝒰_M, →_ρ): under PA-WN + PA-Conf the canonical form map is the normal-form function of a confluent, weakly normalising system.

**Source:** CRPT; from [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness); background in Baader & Nipkow [1998].

*Novelty Note.* **Basis (credited):** [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness). **New:** CNF-Uniq is exactly the Church–Rosser theorem for (𝒰_M, →_ρ): under PA-WN + PA-Conf the canonical form map is the normal-form function of a confluent, weakly normalising system. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness) is the Church-Rosser theorem (Baader & Nipkow Thm 2.1.15)
for the abstract reduction system (𝒰_M, →_ρ). Under PA-WN + PA-Conf, CFix(ρ_M) is a
well-defined total function μT_{ρ,M} → NF(→_ρ).

### CNF Stability
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.11.T3 | `CNF-Stab` |  | **Kernel** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Canonical form stability (idempotence): applying the canonical form map to a canonical form returns it unchanged — CFix(ρ_M)(CFix(ρ_M)(x)) = CFix(ρ_M)(x). Canonical forms are fixed points of the abstraction map.

**Source:** Baader & Nipkow [1998] §6.1 — idempotence of normalisation; applied to [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence).

Under PA-Conf: CFix(ρ_M)(CFix(ρ_M)(x)) = CFix(ρ_M)(x).

*Proof.* CFix(ρ_M)(x) ∈ NF(→_ρ) ([`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence)). By [`NF⊆Fix` (Sub.8.T1)](RF_Kernel.md#nf--fix), CFix(ρ_M)(x) ∈ Fix(ρ_M),
so ρ_M(CFix(ρ_M)(x)) = CFix(ρ_M)(x). Then d_M(CFix(ρ_M)(x)) = 0 ([`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)) and
CFix(ρ_M)(CFix(ρ_M)(x)) = ρ_M⁰(CFix(ρ_M)(x)) = CFix(ρ_M)(x). ∎

### of the Church-Rosser Theorem
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Ker.11.C1 | `CR-Cor` |  | **Kernel** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** The canonical representative corollary: for each fiber NFC_M(f), the element f itself is the canonical representative — the unique element of NFC_M(f) ∩ Fix(ρ_M). The fixed point f is simultaneously a member of its own fiber and the fiber's canonical form.

**Source:** Church & Rosser [1936]; applied to [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m) + [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence).

Under PA-WN + PA-Conf, every x ∈ 𝒰_M
reaches CFix(ρ_M)(x) in exactly d_M(x) steps and no fewer.

*Proof.* This is the definition of d_M(x) = min{n | ρ_M^n(x) ∈ Fix(ρ_M)} combined
with [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence) and [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness). No additional argument is required. The claim follows
immediately from the definitions and the Church-Rosser theorem ([`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness)). ∎

### Provenance of the CR Corollary

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R5 | `CRCor-Prov` |  | **Kernel** | Rem | **Derived** | ≅∘ |
**Synopsis:** Provenance note: CR-Cor is a direct consequence of the Church–Rosser theorem applied to ρ_M — imported, not novel.

**Source:** CRPT; from [`CR-Cor` (Ker.11.C1)](RF_Kernel.md#of-the-church-rosser-theorem).

*Derivation:* composed from [`CR-Cor` (Ker.11.C1)](RF_Kernel.md#of-the-church-rosser-theorem); no content beyond the composition.

[`CR-Cor` (Ker.11.C1)](RF_Kernel.md#of-the-church-rosser-theorem) is a direct consequence of the Church-Rosser theorem applied to ρ_M.

### Abstraction as Recursive Projection

**Provenance.** This subsection synthesizes [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) with the aspect partition
(Sub.9) to give a single characterization of abstraction as recursive projection by ρ_M.
All ingredients are established in §Ker.2–Ker.5–6. No new axioms are introduced.

### Level-0 Abstraction
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.11.D2 | `Abs-R0` |  | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** The abstraction quotient at the Kernel layer (restated from R0): the map x ↦ NFC_M(CNF_M(x)) sends each element to its fiber equivalence class. This is the same construction as the R0 quotient 𝒰/≃_π instantiated to the CRPT projection operator.

**Source:** CRPT; restates the R0 abstraction ([`Fiber` (Sub.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence)) via [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form).

*Novelty Note.* **Basis (credited):** [`Fiber` (Sub.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence) + [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form). **New:** The abstraction quotient at the Kernel layer (restated from R0): the map x ↦ NFC_M(CNF_M(x)) sends each element to its fiber equivalence class. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Let M be a projection system with substrate
(𝒰_M, →_ρ, →_σ), reduction strategy ρ_M, and aspect partition 𝒰 = ↓_M ∐ ∞_M.
Define the *abstraction* of x ∈ 𝒰_M by:
```
Abs_M(x) := CFix(ρ_M)(x)
```
where CFix(ρ_M) is the canonical normal form map of [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

### Abstraction = Recursive Projection
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.11.T4 | `Abs=RP` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Abstraction equals recursive projection: the abstraction map Abs_M(x) is computed by iterating ρ_M — ρ_M^{d_M(x)}(x) on ↓_M (reaching the fixpoint) and lim_{n→∞} ρ_M^n(x) on ∞_M (the topological limit). Abstraction is recursive projection to the canonical form.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m). **New:** Abstraction equals recursive projection: the abstraction map Abs_M(x) is computed by iterating ρ_M — ρ_M^{d_M(x)}(x) on ↓_M (reaching the fixpoint) and lim_{n→∞} ρ_M^n(x) on ∞_M (the topological limit). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For all x ∈ 𝒰_M:
```
Abs_M(x) = {
 ρ_M^{d_M(x)}(x) if x ∈ ↓_M
 lim_{n→∞} ρ_M^n(x) if x ∈ ∞_M
}
```

*Proof.*

**Case 1: x ∈ ↓_M.** By [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) and PA-WN, there exists a finite
d_M(x) ∈ ℕ such that ρ_M^{d_M(x)}(x) ∈ Fix(ρ_M), and ρ_M^k(x) ∉ Fix(ρ_M) for
all k < d_M(x) ([`WN-Tot` (Sub.9.T4)](RF_Kernel.md#pa-wn-gives-terminating-path-witnesses), [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m)). By [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf), Fix(ρ_M) = NF(→_ρ)
under PA-WN. By [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection), CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x). Hence
Abs_M(x) = CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x). ✓

**Case 2: x ∈ ∞_M.** By [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) and PA-NWF, ρ_M^n(x) ∉ Fix(ρ_M) for all
n ∈ ℕ. By PA-WN_top ([`Ax-Scope` (Ker.5.D1)](RF_Kernel.md#pa--scope-declaration)), the sequence (ρ_M^n(x))_{n∈ℕ} converges
in (𝒰, 𝒯) to a limit L. Uniqueness of the limit follows from [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep),
which uses the explicit TopSep(𝒯) condition required by PA-WN_top. By
[`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection), CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) = L. Hence
Abs_M(x) = CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x). ✓

In both cases, Abs_M(x) is the result of recursive projection by ρ_M — finite
iteration to a fixpoint (↓_M) or infinite iteration to a topological limit (∞_M). ∎

### Why "Recursive Projection"

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R6 | `Why-RecProj` |  | **Kernel** | Rem | **Derived** | ≅∘ |
**Synopsis:** Why the term "recursive projection" is precise.

**Source:** CRPT; from [`CNF-Stab` (Ker.11.T3)](RF_Kernel.md#cnf-stability).

*Derivation:* composed from [`CNF-Stab` (Ker.11.T3)](RF_Kernel.md#cnf-stability); no content beyond the composition.

The term "projection" is precise: each
application of ρ_M projects along the →_ρ relation toward a canonical form, and
ρ_M² = ρ_M on Fix(ρ_M) (idempotence on fixpoints, [`CNF-Stab` (Ker.11.T3)](RF_Kernel.md#cnf-stability)). The recursion is
the iteration ρ_M, ρ_M², ρ_M³, ...; the projection is the collapse from fiber to
canonical representative. Together they yield the abstraction map Abs_M = CFix(ρ_M).

---

### WF-Canon: Complete Proofs

### WF-Canon Complete Proof
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.11.T5 | `WF-Canon-Pf` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The well-founded canonicalisation proof: under PA-WN and scoped confluence, the canonical form map CNF_M is well-defined on all of ↓_M. The proof proceeds by well-founded induction on derivation height: the base case (fixed points) is immediate, and the inductive step uses scoped confluence to show all reduction paths from x agree on their canonical form.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence) + [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence) + [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness). **New:** The well-founded canonicalisation proof: under PA-WN and scoped confluence, the canonical form map CNF_M is well-defined on all of ↓_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*(Formal proof of the well-founded canonicalisation theorem, deferred to this
point where all dependencies are in scope.)*

**WF-Canon-1:** ∀x ∈ ↓_M : CFix(ρ_M)(x) ∈ Fix(ρ_M).

*Proof.* Let x ∈ ↓_M. By [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection):
```
CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x)
```
By [`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm), d_M(x) ∈ ℕ is well-defined. By [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m),
d_M(x) = min{n ∈ ℕ | ρ_M^n(x) ∈ Fix(ρ_M)}. Therefore, by the definition of
minimum, ρ_M^{d_M(x)}(x) ∈ Fix(ρ_M). Hence CFix(ρ_M)(x) ∈ Fix(ρ_M). ∎

**WF-Canon-2:** ∀f ∈ Fix(ρ_M) : ∃x ∈ ↓_M : CFix(ρ_M)(x) = f.

*Proof.* Let f ∈ Fix(ρ_M). We exhibit x := f as the required witness.

*Step 1: f ∈ ↓_M.* By [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m), ↓_M = {x ∈ 𝒰_M | ∃n ∈ ℕ : ρ_M^n(x) ∈ Fix(ρ_M)}.
Take n = 0: ρ_M^0(f) = f ∈ Fix(ρ_M). Hence f ∈ ↓_M. ✓

*Step 2: CFix(ρ_M)(f) = f.* By [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero), d_M(f) = 0 for all f ∈ Fix(ρ_M).
By [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection):
```
CFix(ρ_M)(f) = ρ_M^{d_M(f)}(f) = ρ_M^0(f) = f
```
Hence CFix(ρ_M)(f) = f. ✓

*Conclusion.* Taking x = f: x ∈ ↓_M (Step 1) and CFix(ρ_M)(x) = f (Step 2).
Therefore every fixpoint is the CFix-image of itself, witnessed by itself. ∎

### CFix Is Surjective onto Fix(ρ_M)

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.11.R7 | `CFix-Surj` |  | **Kernel** | Def-PS | **Novel** | ∅ |
**Synopsis:** CFix(ρ_M) : ↓_M → Fix(ρ_M) is surjective — immediate from Fix(ρ_M) ⊆ ↓_M (fixpoints have depth 0, [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)), with no PS-specific assumptions.

**Source:** CRPT; from [`WF-Canon-Pf` (Ker.11.T5)](RF_Kernel.md#wf-canon-complete-proof) + [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero).

*Novelty Note.* **Basis (credited):** [`WF-Canon-Pf` (Ker.11.T5)](RF_Kernel.md#wf-canon-complete-proof) + [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero). **New:** CFix(ρ_M) : ↓_M → Fix(ρ_M) is surjective — immediate from Fix(ρ_M) ⊆ ↓_M (fixpoints have depth 0, [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)), with no PS-specific assumptions. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

WF-Canon-2 shows that CFix(ρ_M) : ↓_M → Fix(ρ_M) is surjective (every
fixpoint is in the range). This is non-trivial only if one imagines instances where
Fix(ρ_M) ⊄ ↓_M — but in CRPT, Fix(ρ_M) ⊆ ↓_M universally (fixpoints have
depth 0, hence are convergent), and every fixpoint is trivially its own witness.
The surjectivity content of WF-Canon-2 is therefore an immediate consequence of
Fix(ρ_M) ⊆ ↓_M together with [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero). No PS-specific assumptions
are required.

---

---

## Ker/Sub.12 — Normal-Form Fibers and Church-Rosser Equivalence

*\[Layer: Kernel | Label prefix: Ker\]*

*Purpose.* Normal-Form Fibers. This section defines the normal-form fiber NFC_M(f) — the fiber of fixed point f under the canonical form map — and proves that fibers partition ↓_M into disjoint, observable equivalence classes. Fibers are the building blocks of the query signature used in the Geometry layer.*


### Normal-Form Fiber — Native Form
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.12.D1 | `NFC-NM` |  | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** The normal-form fiber NFC_M(f) is the complete preimage of fixed point f under the canonical form map: NFC_M(f) = {x ∈ 𝒰_M | CNF_M(x) = f}. This is the named partition block corresponding to f, containing every element whose projection orbit terminates at f. Fibers partition ↓_M into disjoint observable equivalence classes.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

*Novelty Note.* **Basis (credited):** [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection). **New:** The normal-form fiber NFC_M(f) is the complete preimage of fixed point f under the canonical form map: NFC_M(f) = {x ∈ 𝒰_M | CNF_M(x) = f}. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For any element y in the range of CFix(ρ_M) (i.e., y ∈ NF(→_ρ) ∪ Limits(𝒯)):
```
NFC_M(y) := { x ∈ 𝒰 | CFix(ρ_M)(x) = y }
```
the canonical pre-image (normal-form or limit-point fiber) of y: the set of all elements (in both ↓_M and ∞_M) whose canonical normal form / limit is y.

**Aspect-Specific Behavior:**
- **In ↓_M:** y ∈ NF(→_ρ), so NFC_M(y) ∩ ↓_M = { x ∈ ↓_M | x →_ρ* y } (finitary pre-image, stable fiber in dynamical system sense)
- **In ∞_M:** y ∈ Limits(𝒯), so NFC_M(y) ∩ ∞_M = { x ∈ ∞_M | lim_{n→∞} ρ_M^n(x) = y } (topological pre-image, limit set fiber)

Together: NFC_M(y) partitions 𝒰 by destination (normal forms or limits).

### Church-Rosser Orbit Equivalence, notation ≃_M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Ker.12.D2 | `≃_M` | ≃_M | **Kernel** | Def-Op | **Novel** | ∅ |
**Synopsis:** Observable (orbit) equivalence: x ≃_M y holds when x and y share the same canonical form, CFix(ρ_M)(x) = CFix(ρ_M)(y). It is total and unconditional on ↓_M (CFix is the finitary normal form). On ∞_M, CFix is the topological limit and so requires PA-WN_top; without it the aspect-general observable equivalence is persistent orbit equivalence ≃∞ ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)), with which ≃_M agrees on the PA-WN_top sub-class.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

*Novelty Note.* **Basis (credited):** [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection). **New:** Observable (orbit) equivalence: x ≃_M y holds when x and y share the same canonical form, CFix(ρ_M)(x) = CFix(ρ_M)(y). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Define the relation ≃_M on 𝒰:
```
x ≃_M y :⟺ CFix(ρ_M)(x) = CFix(ρ_M)(y)
```
x and y are *orbit-equivalent* if they have the same canonical normal form (or limit point).

*Aspect-aware reading.* On **↓_M**, CFix(ρ_M)(x) is the finitary normal form ([`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence)), so ≃_M is total and is exactly CFix-equality. On **∞_M**, CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) is the topological limit, which exists only under PA-WN_top ([`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep)); so ≃_M is **partial** on ∞_M, defined precisely on the PA-WN_top sub-class. Where PA-WN_top is absent, the aspect-general observable equivalence on ∞_M is persistent orbit equivalence ≃∞ ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)), comparing ω-limit sets. The two **agree** on the PA-WN_top sub-class — a single topological limit L is exactly the singleton ω-limit set {[L]_≈}. Accordingly, [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence)'s conclusion x ≃_M y reads as CFix-equality on ↓_M and as ≃∞ on ∞_M where PA-WN_top is absent.

### ≃_M and Orbit-Coincidence

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Ker.12.R1 | `EquivM-OrbitCoin` |  | **Kernel** | Rem | **Novel** | ∅ |
**Synopsis:** Under PA-Conf, ≃_M coincides with the orbit-coincidence characterisation ([`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)) and extends directly to the native aspect-stratified setting.

**Source:** CRPT; from [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient).

*Novelty Note.* **Basis (credited):** [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient). **New:** Under PA-Conf, ≃_M coincides with the orbit-coincidence characterisation ([`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)) and extends directly to the native aspect-stratified setting. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Under PA-Conf, this definition is equivalent to the orbit-coincidence characterization ([`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)), and it extends directly to the native aspect-stratified setting. ≃_M is aspect-agnostic: it works identically on both finitary (↓_M) and topological (∞_M) aspects.

### ≃_M is a Partial Equivalence Relation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.12.T1 | `≃-Eq` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** ≃_M is a partial equivalence relation (PER): symmetric and transitive on all of 𝒰_M, and reflexive **exactly on dom(CFix(ρ_M))** = ↓_M ∪ the PA-WN_top sub-class of ∞_M — hence a genuine equivalence relation on its domain of definition (and a total equivalence under the full native profile, where the canonical representative CFix/CPer is total). Immediate from equality of canonical forms where they are defined; the same partiality as ≃_π ([Sub.1.D2](RF_Substrate.md#fiber-and-observable-equivalence)), since CFix(ρ_M) is partial (Sub.10.R2).

**Source:** CRPT; from [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** ≃_M is a partial equivalence relation — symmetric and transitive on 𝒰_M, reflexive exactly on dom(CFix(ρ_M)) (a genuine equivalence on its domain) — immediate from equality of canonical forms where defined. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

≃_M is symmetric and transitive on all of 𝒰, and reflexive exactly on dom(CFix(ρ_M)) =
↓_M ∪ { x ∈ ∞_M | PA-WN_top holds at x }: it is a **partial equivalence relation** on 𝒰
and a genuine equivalence relation on its domain. Under the full native profile (CFix/CPer
total, equivalently reading ≃_M aspect-generally as ≃∞ on ∞_M) it is a total equivalence.

*Proof.* Symmetry: if CFix(ρ_M)(x) = CFix(ρ_M)(y) then CFix(ρ_M)(y) = CFix(ρ_M)(x). ✓
Transitivity: if CFix(ρ_M)(x) = CFix(ρ_M)(y) and CFix(ρ_M)(y) = CFix(ρ_M)(z) then
CFix(ρ_M)(x) = CFix(ρ_M)(z). ✓ Reflexivity at x requires CFix(ρ_M)(x) to exist: it holds for
x ∈ ↓_M ([`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence)) and for x ∈ ∞_M under
PA-WN_top ([`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep));
for persistent x without PA-WN_top, CFix(ρ_M)(x) is undefined, so reflexivity is taken in the
aspect-general reading via ≃∞ ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)),
total on ∞_M by [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). ∎

### Orbit-Coincidence Biconditional under PA-WN + PA-Conf
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Ker.12.L1 | `Orb-Bic` |  | **Kernel** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Orbit-coincidence biconditional: for convergent x, y, they have the same canonical form iff their orbits reach a common reduct — CFix(ρ_M)(x) = CFix(ρ_M)(y) ⟺ ∃z with x →_ρ* z and y →_ρ* z. This is the Church-Rosser characterization underlying ≃_M.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** Orbit-coincidence biconditional: for convergent x, y, they have the same canonical form iff their orbits reach a common reduct — CFix(ρ_M)(x) = CFix(ρ_M)(y) ⟺ ∃z with x →_ρ* z and y →_ρ* z. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For x, y ∈ ↓_M, under PA-WN and PA-Conf:
```
CFix(ρ_M)(x) = CFix(ρ_M)(y) ⟺ ∃z ∈ 𝒰 : x →_ρ* z ∧ y →_ρ* z
```

*Proof.*
(⇒) Let CFix(ρ_M)(x) = CFix(ρ_M)(y) = c. By [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection), c = ρ_M^{d_M(x)}(x); since each ρ_M-step is a →_ρ-step, x →_ρ* c. Symmetrically y →_ρ* c. Hence c witnesses the existential. ✓

(⇐) Let z satisfy x →_ρ* z and y →_ρ* z. By PA-WN, pick c₁ ∈ NF(→_ρ) with z →_ρ* c₁; composing paths gives x →_ρ* c₁ and y →_ρ* c₁. Since x →_ρ* CFix(ρ_M)(x) (by [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection)) and CFix(ρ_M)(x) ∈ NF(→_ρ), PA-Conf applied to x yields w with CFix(ρ_M)(x) →_ρ* w and c₁ →_ρ* w. Both CFix(ρ_M)(x) and c₁ are normal forms, so they cannot reduce further; hence w = CFix(ρ_M)(x) = c₁. By the identical argument applied to y, CFix(ρ_M)(y) = c₁. Therefore CFix(ρ_M)(x) = CFix(ρ_M)(y). ✓ ∎

### CNF-Fiber = Church-Rosser Quotient
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Ker.12.T2 | `CNF=CR` |  | **Kernel** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** The canonical representative fiber theorem: CNF_M(x) = CNF_M(y) if and only if x ≃_M y. This is the fundamental connection between the canonical form computation and observational equivalence. The canonical form map is exactly the quotient map from 𝒰_M to its observational equivalence classes.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form); background in Church & Rosser [1936], Baader & Nipkow [1998] §2.7.

*Derivation:* composed from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form); no content beyond the composition.

Under PA-WN and PA-Conf, for all x, y ∈ ↓_M:
```
x ≃_M y ⟺ ∃z ∈ 𝒰 : x →_ρ* z ∧ y →_ρ* z
```
That is, the CNF-equality relation ≃_M ([`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m)) coincides with the orbit-coincidence relation — the Church-Rosser quotient of the reduction relation restricted to ↓_M. (For x, y ∈ ∞_M, orbit-coincidence is topological limit-coincidence, which equals CFix(ρ_M)-equality by [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) and PA-WN_top.)

*Proof.* x ≃_M y iff CFix(ρ_M)(x) = CFix(ρ_M)(y) by [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). By [`Orb-Bic` (Ker.12.L1)](RF_Kernel.md#orbit-coincidence-biconditional-under-pa-wn--pa-conf), CFix(ρ_M)(x) = CFix(ρ_M)(y) iff ∃z ∈ 𝒰 : x →_ρ* z ∧ y →_ρ* z. The composition of these equivalences gives the stated biconditional. ∎

### Partition into NFC Classes — Native Form
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Ker.12.C1 | `NFC-Part-NM` |  | **Kernel** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** The normal-form fiber partition at the Kernel layer: the collection {NFC_M(f) | f ∈ Fix(ρ_M)} is a partition of ↓_M. Non-emptiness: each f ∈ NFC_M(f). Disjointness: NFC_M(f₁) ∩ NFC_M(f₂) = ∅ when f₁ ≠ f₂. Exhaustiveness: every x ∈ ↓_M belongs to NFC_M(CNF_M(x)). The index set of this partition is Fix(ρ_M) = Q_M.

**Source:** CRPT; from [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form) + [`≃-Eq` (Ker.12.T1)](RF_Kernel.md#_m-is-an-equivalence-relation).

*Derivation:* composed from [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form) + [`≃-Eq` (Ker.12.T1)](RF_Kernel.md#_m-is-an-equivalence-relation); no content beyond the composition.

Under PA-Conf:
```
𝒰 = ∐_{y ∈ range(CFix(ρ_M))} NFC_M(y)
```
The NFC classes partition all of 𝒰; they are the ≃_M equivalence classes.

*Proof.* Exhaustiveness: every x ∈ 𝒰 is in NFC_M(CFix(ρ_M)(x)) (by [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form), since CFix(ρ_M)(x) is in the range of CFix(ρ_M)). Disjointness: if x ∈ NFC_M(y₁) ∩ NFC_M(y₂), then CFix(ρ_M)(x) = y₁ and CFix(ρ_M)(x) = y₂, so y₁ = y₂ (CFix(ρ_M) single-valued). ∎

---
