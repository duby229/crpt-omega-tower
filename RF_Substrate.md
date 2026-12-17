> **Reification Fractal Port** | Layer: **Substrate** | Code: `Sub`
>
> Motivating preamble for the Substrate definition.
> Contains no formal construct tables. All construct status obligations
> begin at the Kernel layer. Content here is redistributed from the
> original R0 (Universal Projection Framework) — see Reframing Note
> in RF_Conventions.md §2.
>
> *This file is part of the RF port of CRPT. See RF_Conventions.md
> for the complete naming convention and reframing notes.*

---

# Substrate — Motivating Preamble — Universal Projection Framework

*Purpose.* Provide the universal semantic framework that CRPT Level R1
instantiates. Every construct at R0 is stated for an arbitrary projection
system Π = (𝒰, π, →_σ). CRPT appears only in designated Instance theorems.
A reader may read R0 without any prior knowledge of CRPT.

*Dependencies.* None. This section contains the Pre.x constructs — the pre-formal projection framework that motivates the Substrate definition (Sub.1.D1 in RF_Kernel.md). These constructs do not claim foundational priority; they provide the intuitive template that the formal PA-* kernel formalizes.

---

## Sub.1 — Projection Systems and Fibers

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

### Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.1.D1 | `ProjSys` | Π = (𝒰, π, →_σ) | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** A projection system Π = (𝒰, π, →_σ) is the minimal structure in which CRPT operates: a universe 𝒰 of elements, a projection map π, and a structural relation →_σ encoding observational connectivity. It is the universal template from which every concrete projection system is a projection system. R0 develops all foundational theorems at this level of generality before any axioms are imposed.

**Source:** CRPT; foundational — the universal projection-system abstraction (𝒰, π, →_σ).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** A projection system Π = (𝒰, π, →_σ) is the minimal structure in which CRPT operates: a universe 𝒰 of elements, a projection map π, and a structural relation →_σ encoding observational connectivity. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A *projection system* is an ordered triple Π = (𝒰, π, →_σ) where:
- 𝒰 is a non-empty class. Elements of 𝒰 are called *elements*.
- π : 𝒰 → 𝒰 is the *projection map*. The set of *fixpoints* of π is
  Fix(π) := {x ∈ 𝒰 | π(x) = x}. No further properties of π are assumed.
- →_σ ⊆ 𝒰 × 𝒰 is the *structural relation*.

Iterate π by: π⁰(x) := x; π^{n+1}(x) := π(π^n(x)). The *canonical form* of
x ∈ 𝒰 under π, when it exists, is the limit of the orbit sequence:
```
CNF_π(x) := lim_{n→∞} π^n(x)    [when the orbit terminates in Fix(π)]
```
Existence of CNF_π(x) is not assumed universally; it is established by Sub.2
for elements of Conv(π).

### Fiber and Observable Equivalence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.1.D2 | `Fiber` | L_π(x), ≃_π | **Substrate** | Def-Op | **Reframed** | ≈ |
**Synopsis:** The fiber L_π(x) is the set of all elements that project to the same image as x under π — the complete 'equivalence class' of x with respect to the projection. The observable equivalence ≃_π relates exactly those elements that share a fiber. This makes fibers the primary observational grouping in any projection system.

**Source:** Lawvere & Schanuel [2009] *Conceptual Mathematics*; Awodey [2010] *Category Theory* §1.4 — fiber / preimage equivalence.

*Reframing Note.* **Source form:** the fiber/preimage of a map (Lawvere & Schanuel; Awodey §1.4). **CRPT form:** the fiber L_π(x) read as an observable-equivalence class with its induced relation ≃_π. **The delta:** the fiber carries an *indistinguishability* reading — elements sharing a canonical image are observationally identified — rather than a merely set-theoretic one. **Justification:** conceptual, stated as such — fiber-as-information-compression is the quantity the horizon theory measures.

For x ∈ 𝒰 define the *fiber* of x under π:
```
L_π(x) := { z ∈ 𝒰 | CNF_π(z) = CNF_π(x) }
```
The *observable equivalence* is:
```
x ≃_π y  :⟺  CNF_π(x) = CNF_π(y)   (equivalently: L_π(x) = L_π(y))
```
≃_π is the kernel of the partial map CNF_π, hence symmetric and transitive on all
of 𝒰, and reflexive **exactly on Conv(π)**: x ≃_π x holds iff CNF_π(x) is defined
(x ∈ Conv(π), Sub.2). It is therefore a **partial equivalence relation (PER)** on 𝒰
and a genuine equivalence relation on Conv(π); on Pers(π), CNF_π(x) is undefined, so
x ≃_π x does not hold and L_π(x) = ∅. For x ∈ Conv(π) the equivalence class
[x]_{≃_π} = L_π(x) (and x ∈ L_π(x)).

### Fiber as Information Complement

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Pre.1.R1 | `Fiber-InfoComp` |  | **Substrate** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The fiber L_π(x) measures information compression: it collects everything π cannot distinguish from x at the canonical level, so larger fibers mean coarser projection.

**Source:** CRPT; from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence).

*Novelty Note.* **Basis (credited):** [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence). **New:** The fiber L_π(x) measures information compression: it collects everything π cannot distinguish from x at the canonical level, so larger fibers mean coarser projection. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

L_π(x) collects every element
that π cannot distinguish from x at the canonical level. The larger L_π(x), the
more information the projection loses at x. The fiber is the exact certificate of
the observability boundary at x — established formally by Pre.1.T1 below.

### π-Observability
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.1.D3 | `Obs_π` | Obs_π(I, x) | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** An invariant I is π-observable at x when it is constant on x's fiber — ∀z ∈ L_π(x): I(z) = I(x). Observability is the property of being determined by the projection image rather than by the specific element.

**Source:** CRPT; from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence).

*Novelty Note.* **Basis (credited):** [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence). **New:** An invariant I is π-observable at x when it is constant on x's fiber — ∀z ∈ L_π(x): I(z) = I(x). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

An invariant I : 𝒰 → S (for any set S) is:
```
π-observable at x      :⟺  ∀z ∈ L_π(x) : I(z) = I(x)
π-unobservable at x    :⟺  ∃z ∈ L_π(x) : I(z) ≠ I(x)
globally π-observable  :⟺  π-observable at every x ∈ 𝒰
```

### Fiber Completeness
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.1.T1 | `Fiber-Compl` |  | **Substrate** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The Fiber Completeness theorem establishes the exact equivalence between three things: x and y being in the same fiber, the invariant f failing to be π-observable at x, and the projection factoring through the quotient 𝒰/≃_π. These are not merely related — they are logically equivalent. Fiber membership, observability failure, and quotient factoring are the same phenomenon viewed differently.

**Source:** CRPT; from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence) + [`Obs_π` (Pre.1.D3)](RF_Substrate.md#π-observability).

*Novelty Note.* **Basis (credited):** [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence) + [`Obs_π` (Pre.1.D3)](RF_Substrate.md#π-observability). **New:** The Fiber Completeness theorem establishes the exact equivalence between three things: x and y being in the same fiber, the invariant f failing to be π-observable at x, and the projection factoring through the quotient 𝒰/≃_π. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*For any projection system Π = (𝒰, π, →_σ) and any convergent x ∈ Conv(π) (where
CNF_π(x) is defined, so x ∈ L_π(x) and |L_π(x)| ≥ 1; for persistent x ∈ Pers(π),
L_π(x) = ∅ and (a)/(b) do not apply):*

*(a) Trivial-fiber observability:* |L_π(x)| = 1 iff every invariant is
π-observable at x.

*(b) Non-trivial-fiber existence:* |L_π(x)| > 1 iff there exists an invariant
that is π-unobservable at x.

*(c) Completeness:* An invariant I is π-observable at x iff I is constant on
L_π(x), iff I factors through the quotient 𝒰/≃_π. The fiber L_π(x) is the
complete and exact certificate of the observability boundary at x.

*(d) Boundary:* Every invariant witnessing unobservability at x varies within
L_π(x). No invariant outside L_π(x) witnesses unobservability at x.

*Proof.*
(a) (⟹) If L_π(x) = {x}: for any I, any z ∈ L_π(x) equals x, so I(z) = I(x).
I is π-observable. (⟸) If |L_π(x)| > 1: part (b) gives an unobservable
invariant, contradicting π-observability of all invariants.

(b) (⟹) Let z ∈ L_π(x) with z ≠ x. Define P_z : 𝒰 → {⊤, ⊥} by P_z(w) := (w = z).
Then P_z(x) = ⊥ and P_z(z) = ⊤, so P_z is π-unobservable at x.
(⟸) If I is π-unobservable at x, then ∃z ∈ L_π(x) with I(z) ≠ I(x), so z ≠ x,
giving |L_π(x)| > 1.

(c) (⟹) I π-observable at x means ∀z ∈ L_π(x) : I(z) = I(x), i.e., I is constant
on [x]_{≃_π}, so I factors through the quotient. (⟸) If I factors through 𝒰/≃_π,
then I(z) is determined by [z]_{≃_π}, so z ≃_π x ⟹ I(z) = I(x). ∎

(d) Follows from (c): any I witnessing unobservability at x fails to be constant on
L_π(x), so the witness must be in L_π(x). ∎

### Reification Monotonicity
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.1.T2 | `Reify-Mono` |  | **Substrate** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** When one projection system refines another (its fibers are finer), the preimage map is monotone: coarser observability means larger fibers means more preimages. This is the order-theoretic foundation for the reification fractal construction, where each reification level has a finer fiber structure than the level below.

**Source:** Birkhoff [1940] *Lattice Theory* — monotonicity of preimage under equivalence refinement.

*If π₁ is finer than π₂ (CNF_{π₁}(x) = CNF_{π₁}(y) ⟹ CNF_{π₂}(x) = CNF_{π₂}(y)),
then L_{π₁}(x) ⊆ L_{π₂}(x) for all x. Finer projections produce smaller fibers.*

*Proof.* z ∈ L_{π₁}(x) ⟹ CNF_{π₁}(z) = CNF_{π₁}(x) ⟹ CNF_{π₂}(z) = CNF_{π₂}(x)
⟹ z ∈ L_{π₂}(x). ∎

### CRPT Fiber Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.1.T3 | `CRPT-Fiber` |  | **Substrate** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** This theorem confirms that the CRPT normal-form fiber NFC_M(f) is exactly the R0 fiber construction instantiated to the CRPT projection operator. Every result proved for fibers in R0 applies directly to normal-form fibers in the Kernel layer and above.

**Source:** CRPT; from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence) + [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form).

*Derivation:* composed from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence) + [`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form); no content beyond the composition.

*The CRPT substrate (𝒰, →_ρ, →_σ, 𝒯) with projection operator ρ_M (Pre.8.D1)
is a projection system Π with π := ρ_M and structural relation →_σ. The fibers are:*
```
L_{ρ_M}(x) = NFC_M(CNF_M(x))    for any x ∈ 𝒰
L_{ρ_M}(f) = NFC_M(f)            for f ∈ Fix(ρ_M)
```
*[`Fiber-Compl` (Pre.1.T1)](RF_Substrate.md#fiber-completeness) is the universal grounding of the horizon predicates H_S,
H_I, H_O (Pre.3.D1) and the six-class partition (Pre.4.T1).*

*Cross-reference: the normal-form fiber (Ker.12.D1); CFix (Ker.11.D1).*

*Proof.* Instantiate Π := (𝒰, ρ_M, →_σ) with π := ρ_M: π is a deterministic projection by C1–C2 ([`ρ_M` (Pre.8.D1)](RF_Kernel.md#projection-operator-ρ_m)), and →_ρ ⊆ →_σ holds by [`Sub` (Pre.1.D1)](RF_Kernel.md#substrate). For f ∈ Fix(ρ_M) the universal fiber L_π(f) collects the elements whose π-orbit lands at f — exactly the normal-form fiber NFC_M(f) ([`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form)); for general x the orbit lands at CNF_M(x), giving L_{ρ_M}(x) = NFC_M(CNF_M(x)). Each clause of [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence) is witnessed by the corresponding R1 construct. ∎

---

## Sub.2 — Universal Orbit Fate Classification

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*The projection map π partitions 𝒰 into orbit-terminating and orbit-non-terminating
elements. This partition precedes every axiom — it follows from the definition of
iteration and excluded middle alone.*

### Convergent and Persistent Elements
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.2.D1 | `Conv`, `Pers` | Conv(π), Pers(π) | **Substrate** | Def-Op | **Reframed** | ≈ |
**Synopsis:** Convergent elements are those whose projection orbit reaches a fixed point in finitely many steps. This is the pre-axiomatic definition of the convergent aspect ↓_M: it depends only on the projection map and the definition of fixed point, requiring no axioms to state.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That*; Terese [2003] — weak normalisation, reframed as the convergent/persistent aspect partition.

*Reframing Note.* **Source form:** weak normalisation of abstract reduction systems (Baader & Nipkow; Terese) — a global property a system has or lacks. **CRPT form:** the orbit-fate dichotomy Conv(π)/Pers(π) — a pre-axiomatic, element-local classification. **The delta:** normalisation becomes per-element fate, and non-normalising elements become first-class citizens of a aspect rather than failures of a property. **Justification:** mathematical — the two-aspect substrate requires fate to be element-local so that both aspects coexist within one instance.

```
Conv(π)  :=  { x ∈ 𝒰 | ∃n ∈ ℕ : π^n(x) ∈ Fix(π) }
Pers(π)  :=  𝒰 \ Conv(π)
```

For x ∈ Conv(π), CNF_π(x) := π^{d_π(x)}(x) where d_π(x) := min{n ∈ ℕ | π^n(x)
∈ Fix(π)} is the *orbit depth* of x. For x ∈ Pers(π), CNF_π(x) is not defined
by finite iteration; the persistent-aspect canonical form (when it exists) is
defined by Sub.8.

### Aspects Prior to Axioms

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Pre.2.R1 | `Asp-PreAx` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The fate dichotomy is pre-axiomatic: Conv(π) ∪ Pers(π) = 𝒰 follows from the definitions and excluded middle alone; axioms populate the aspects, they never create the dichotomy.

**Source:** CRPT; from `Conv`, [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements).

*Novelty Note.* **Basis (credited):** [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements). **New:** The fate dichotomy is pre-axiomatic: Conv(π) ∪ Pers(π) = 𝒰 follows from the definitions and excluded middle alone; axioms populate the aspects, they never create the dichotomy. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The dichotomy Conv(π) ∪ Pers(π) = 𝒰 is a
logical consequence of the definition of Conv(π) and excluded middle. No axiom
of any projection system is required. The PA-* axiom families of the Kernel layer are organized
by this prior structure: their tripartite coverage (Pre.2.T2) is forced by the
dichotomy's existence.

### Universal Aspect Dichotomy
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.2.T1 | `Aspect-Dich` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The aspect dichotomy theorem establishes that Conv(π) ∪ Pers(π) = 𝒰 is a logical truth following from the definition of iteration and excluded middle, not from any axiom. This means the aspect partition is prior to and independent of the PA-* axiom system of the Kernel layer.

**Source:** CRPT; from `Conv`, [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements).

*Novelty Note.* **Basis (credited):** [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements). **New:** The aspect dichotomy theorem establishes that Conv(π) ∪ Pers(π) = 𝒰 is a logical truth following from the definition of iteration and excluded middle, not from any axiom. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*For any projection system Π:*
1. *Conv(π) ∪ Pers(π) = 𝒰  (exhaustive)*
2. *Conv(π) ∩ Pers(π) = ∅  (disjoint)*
3. *Every x ∈ 𝒰 belongs to exactly one of the two sets.*

*Proof.* (1) and (2) hold by Pers(π) := 𝒰 \ Conv(π). (3) follows from (1) and
(2). No axiom is used; the proof is purely set-theoretic. ∎

### Universal Axiom Coverage
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.2.T2 | `Ax-Cov-U` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Any complete theory of a projection system — one that proves all true statements about convergent elements, persistent elements, and their interaction — must include at least three families of axioms: one governing the convergent aspect, one governing the persistent aspect, and one governing the interface between them. This metatheorem motivates the three-family structure of the PA-* axioms in the Kernel layer.

**Source:** CRPT; from [`Aspect-Dich` (Pre.2.T1)](RF_Substrate.md#universal-aspect-dichotomy).

*Novelty Note.* **Basis (credited):** [`Aspect-Dich` (Pre.2.T1)](RF_Substrate.md#universal-aspect-dichotomy). **New:** Any complete theory of a projection system — one that proves all true statements about convergent elements, persistent elements, and their interaction — must include at least three families of axioms: one governing the convergent aspect, one governing the persistent aspect, and one governing the interface between them. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Any formal theory T(Π) that completely characterises a projection system Π must
contain axioms of exactly three kinds:*

*(i) Convergent-aspect axioms: termination of π-orbits, uniqueness of the fixpoint
reached, existence of canonical representatives.*

*(ii) Persistent-aspect axioms: existence of infinite orbits, coinductive proof
principles, productivity of the orbit, behavioral equivalence via the structural relation.*

*(iii) Interface axioms: structural reachability between Conv(π) and Pers(π) via the structural relation.*

*No property of 𝒰 lies outside this tripartite coverage.*

*Proof.* Any property P of Π concerns some x ∈ 𝒰. By [`Aspect-Dich` (Pre.2.T1)](RF_Substrate.md#universal-aspect-dichotomy):

If x ∈ Conv(π): P concerns orbit-terminating behavior. The minimal axiomatic
requirements are: (a) termination (the orbit halts in Fix(π)), (b) uniqueness of
the fixpoint reached (canonical form uniqueness), (c) existence of a canonical
representative for each element. These are type (i).

If x ∈ Pers(π): P concerns infinite-orbit behavior. Minimal requirements: (a)
existence of infinite orbits, (b) coinductive principle for reasoning over ∞_M-limits,
(c) productivity (each orbit step yields observable content), (d) behavioral
equivalence of persistent elements via →_σ-bisimulation. These are type (ii).

If P concerns the relationship between Conv(π) and Pers(π): π alone cannot cross
between aspects (Conv(π) is π-closed by Pre.2.L1 below). Cross-aspect properties
require the structural relation, so any complete treatment needs a reachability axiom over the structural relation.
This is type (iii).

The three categories are exhaustive because every property either concerns one
aspect (type (i) or (ii)) or concerns both (type (iii)). They are necessary:
absent type-(i) axioms, termination cannot be proved; absent type-(ii), no
coinductive reasoning; absent type-(iii), no cross-aspect structure. ∎

### Conv(π) is π-Closed
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Pre.2.L1 | `Conv-Closed` |  | **Substrate** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** The convergent aspect is closed under the projection operator: if x converges and x reduces to y, then y also converges (in one fewer step). This is a standard ARS result transplanted to the CRPT setting.

**Source:** Baader & Nipkow [1998] *Term Rewriting and All That* — weakly normalising elements are closed under reduction.

*If x ∈ Conv(π) then π(x) ∈ Conv(π).*

*Proof.* ∃n : π^n(x) ∈ Fix(π). If n = 0: x ∈ Fix(π), so π(x) = x ∈ Fix(π) ⊆ Conv(π).
If n ≥ 1: π^{n−1}(π(x)) = π^n(x) ∈ Fix(π), so π(x) ∈ Conv(π). ∎

### CRPT Aspect Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.2.T3 | `CRPT-Aspects` |  | **Substrate** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** This instance theorem confirms that the PA-* axiom families in the Kernel layer — convergent-aspect (PA-WN, PA-Conf, PA-FixNF) and persistent-aspect (PA-NWF, PA-CoInd, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach) — together with the Gateway structure governing the aspect interface, correspond exactly to the coverage classes required by the Tripartite Coverage metatheorem.

**Source:** CRPT; from [`Ax-Cov-U` (Pre.2.T2)](RF_Substrate.md#universal-axiom-coverage); projection system with ↓_M, ∞_M.

*Derivation:* composed from [`Ax-Cov-U` (Pre.2.T2)](RF_Substrate.md#universal-axiom-coverage); no content beyond the composition.

*The CRPT axiom system with Conv(ρ_M) = ↓_M and Pers(ρ_M) = ∞_M is the canonical
realization of [`Ax-Cov-U` (Pre.2.T2)](RF_Substrate.md#universal-axiom-coverage):*

- *PA-WN + PA-Conf + PA-FixNF cover Conv(ρ_M) = ↓_M  [type (i)]*
- *PA-NWF + PA-CoInd + PA-Prod cover Pers(ρ_M) = ∞_M, with [PA-WN_top (Pre.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) on its convergence sub-class  [type (ii)]*
- *the universal axioms PA-Bisim + PA-Reach span both aspects; PA-Reach ensures recursive projection in Pers(ρ_M) reaches its asymptotic destination, bridging finite observability with infinite production  [type (iii), constraint on projection on substrate ∞_M]*

*[`Aspect-Dich` (Pre.2.T1)](RF_Substrate.md#universal-aspect-dichotomy) is the universal grounding for [`Asp-Exh` (Pre.9.T8)](RF_Kernel.md#aspect-exhaustiveness) and
[`Ax-Cov` (Pre.9.T9)](RF_Kernel.md#axiom-coverage) of the anchor.*

*Cross-reference: aspect definitions Pre.9.D4–D2 (Sub.9.1); axiom system Ker.2.1–Ker.2.4.*

*Proof.* Instantiating π := ρ_M makes Conv(π) = ↓_M and Pers(π) = ∞_M definitionally ([`Conv` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements); [`↓_M` (Pre.9.D4)](RF_Kernel.md#convergent-aspect-_m), [`∞_M` (Pre.9.D5)](RF_Kernel.md#persistent-aspect-_m)). The coverage types of [`Ax-Cov-U` (Pre.2.T2)](RF_Substrate.md#universal-axiom-coverage) are witnessed clause-by-clause: type (i) by PA-WN + PA-Conf + PA-FixNF on ↓_M ([`Mode-Comp` (Pre.4.T1)](RF_Kernel.md#aspect-coexistence-and-mode-coverage)(iii)); type (ii) by PA-NWF + PA-CoInd + PA-Prod on ∞_M, with [PA-WN_top (Pre.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence) on its convergence sub-class; type (iii) by the universal axioms — PA-Reach's destination guarantee makes the persistent aspect finitely observable ([`CPer-Ex` (Hor.3.T6)](RF_Horizon.md#cper-existence)). ∎

---

## Sub.3 — Universal Horizon Predicates

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*Given the orbit fate dichotomy of Sub.2, the next structural question is: among all
elements, which ones sit in non-trivial fibers, and among those, which can be
distinguished from their fiber-siblings? The horizon predicates answer this for
any projection system.*

### Universal Horizon Predicates
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.3.D1 | `H_S^π`, `H_K^π`, `H_I^π`, `H_O^π` |  | **Substrate** | Class-El | **Novel** | ∅ |
**Synopsis:** The universal horizon predicates are the projection-system-level forms of the horizon hierarchy: H_S^π (structural ramification — non-trivial canonical fiber, total collapse), H_K^π (branch ramification — non-trivial one-step kernel), H_I^π (invisible branch ramification — kernel signature-uniformity), and H_O^π (depth-boundary, d_π = 1). H_K^π refines H_S^π (`Ram-Refine` Pre.3.R2); the branch horizon H_K^π is the one the invariant horizon, orbit signature, and six-class partition are built over (it specializes to the CRPT H_S, Hor.1.D1), while the fiber horizon H_S^π is the orbit-invariant observability horizon (Pre.3.T1(a)/T3).

**Source:** CRPT; from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence).

*Novelty Note.* **Basis (credited):** [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence). **New:** The universal horizon predicates H_S^π (fiber/total-collapse ramification), H_K^π (one-step/branch ramification), H_I^π (invisible branch ramification), H_O^π (depth boundary) are the projection-system-level forms of the horizon hierarchy, defined for any projection system Π via the canonical fiber, the one-step kernel, and the projection map; the fiber and kernel ramifications are distinct (π is generally not idempotent) and ordered by refinement. **Why it does not follow:** the basis supplies the ingredients; the notions assembled from them, and the roles they are defined to play in the theory, are introduced here rather than entailed.

For any projection system Π = (𝒰, π, →_σ) and any x ∈ Conv(π):

**Horizon-S (Structural Ramification — canonical fiber, total collapse):**
```
H_S^π(x)  :⟺  |L_π(x)| > 1
```
H_S^π(x) = ⊤ iff x lies in a non-trivial fiber: some other element shares x's canonical form.
This is the **total-collapse** ramification; it is **orbit-invariant** (Pre.3.T3) and is exactly
the observability horizon (Pre.3.T1(a) / [`Fiber-Compl` (Pre.1.T1)](RF_Substrate.md#fiber-completeness)).

**Horizon-K (Branch Ramification — one-step kernel):**
```
ker_π(x)  :=  { z ∈ 𝒰 | π(z) = π(x) }        H_K^π(x)  :⟺  |ker_π(x)| > 1
```
H_K^π(x) = ⊤ iff π is non-injective at π(x): x has a **one-step branch-sibling** z ≠ x with
π(z) = π(x). This is the **branch-locus** ramification — the locus over which the invariant
horizon, the orbit signature, and the six-class partition (Sub.4) are defined, and the universal
form of the projection system H_S ([`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s),
`|ρ_M⁻¹(ρ_M(x))| > 1`). It **refines** H_S^π (`Ram-Refine`, Pre.3.R2: H_K^π ⟹ H_S^π, strictly)
and, unlike H_S^π, is **orbit-non-invariant** (Pre.3.T3).

**Horizon-O (Depth Boundary Horizon):**
```
H_O^π(x)  :⟺  d_π(x) = 1
```
H_O^π(x) = ⊤ iff x is exactly one π-step from its canonical form — the boundary layer
∂Conv(π) = {x | d_π(x) = 1}. This is the third **independent** horizon dimension: H_S^π and
H_I^π are fiber/kernel (ramification) properties, while H_O^π is the orbit-depth boundary,
independent of ramification. Its persistent dual is the period-1 co-horizon H_O* (CPD = 1,
Pers.4.D3), under the WF/NWF duality.

**Horizon-I (Invisible Ramification):**

Let the *structural signature* of x be:
```
sig_π(x)  :=  (H_K^π(x),  d_π(x))
```
where d_π(x) := min{n ∈ ℕ | π^n(x) ∈ Fix(π)} for x ∈ Conv(π).

```
H_I^π(x)  :⟺  H_K^π(x)  ∧  ∀z ∈ ker_π(x) : sig_π(z) = sig_π(x)
```
H_I^π(x) = ⊤ iff x has a one-step branch-sibling (H_K^π(x)) AND all of its
kernel-siblings (the elements with the same π-image) are signature-indistinguishable
from x — the branch ramification is observationally invisible.

The precondition and the quantifier locus are **both the one-step kernel ker_π(x)**,
not the full canonical fiber L_π(x): this is the non-degenerate definition, and the one
the projection system H_I (Hor.1.D2) realizes via the kernel congruence ker(ρ_M, ρ_M(x)).
Over the full L_π(x) the canonical form CNF_π(x) always sits at depth 0 while a
non-fixpoint x sits at depth d_π(x) ≥ 1, so a fiber-quantified signature is never uniform
on L_π(x) and a fiber H_I would be vacuously ⊥ for every non-fixpoint; the kernel restores
non-triviality because the kernel-siblings of a non-fixpoint share its depth
(d_π(z) = d_π(π(x)) + 1), so sig_π can be uniform across ker_π(x).

### H_O^π Is the Boundary Layer

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Pre.3.R1 | `BdyLayer-HO` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The depth-boundary horizon H_O^π(x) := (d_π(x) = 1) is exactly the boundary layer ∂Conv(π) = {x | d_π(x) = 1}. It is distinct from the fixpoint-ramification region Fix(π) ∧ H_S^π — the canonical representatives with non-trivial fibers (classes E/F) — which is a combination of class coordinates (Pre.4.D1), not a horizon predicate.

**Source:** CRPT; from `H_S^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates).

*Novelty Note.* **Basis (credited):** [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates). **New:** H_O^π is the boundary layer (d_π = 1); the fixpoint-ramification region Fix ∧ H_S^π is a distinct class-coordinate combination, not a third horizon. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The depth-boundary horizon H_O^π(x) := (d_π(x) = 1) — "x is one π-step from its canonical
form" — is the boundary layer ∂Conv(π). It must not be conflated with the fixpoint-ramification
region Fix(π) ∧ H_S^π(x) (canonical representatives with non-trivial fibers, the depth-0
classes E/F): the former concerns non-fixpoints at depth 1, the latter fixpoints at depth 0.
The fixpoint-ramification region is recovered from the class coordinates (Q1 = Fix, Q2 = H_K,
Pre.4.D1), not from a horizon predicate.

### Branch Ramification Refines Fiber Ramification

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Pre.3.R2 | `Ram-Refine` |  | **Substrate** | Rem | **Novel** | ∅ |
**Synopsis:** The two ramification horizons are ordered: one-step branch ramification refines total-collapse fiber ramification. For x ∈ Conv(π), H_K^π(x) ⟹ H_S^π(x) — a one-step branch-sibling (π(z) = π(x), z ≠ x) is, a fortiori, a canonical-fiber sibling (CNF_π(z) = CNF_π(x)). The implication is **strict**: on a linear orbit x → y → z (z fixed) with x the unique one-step preimage of y, x has H_S^π(x) = ⊤ (the fiber {x,y,z}) but H_K^π(x) = ⊥ (no one-step sibling). The converse holds **on fixpoints**: for f ∈ Fix(π), H_S^π(f) ⟹ H_K^π(f) (a non-trivial canonical fiber of a fixpoint supplies a depth-1 one-step preimage).

**Source:** CRPT; from `H_S^π`, [`H_K^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) + [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence).

*Novelty Note.* **Basis (credited):** `H_S^π`, [`H_K^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates). **New:** branch ramification H_K^π strictly refines fiber ramification H_S^π (with equality forced on Fix(π)); the two horizons are the one-step and total-collapse non-injectivity loci of π, distinct because π is generally not idempotent. **Why it does not follow:** the basis supplies the two predicates; their ordering, strictness, and the fixpoint coincidence are established here, not entailed.

For x ∈ Conv(π):
```
H_K^π(x)  ⟹  H_S^π(x)                              (refinement)
∃Π,x :  H_S^π(x) = ⊤  ∧  H_K^π(x) = ⊥             (strictness; the linear orbit)
f ∈ Fix(π) :  H_S^π(f)  ⟺  H_K^π(f)               (coincidence on fixpoints)
```
*Proof.* (Refinement) If π(z) = π(x) and z ≠ x then z and x have the same orbit tail, so
CNF_π(z) = CNF_π(π(z)) = CNF_π(π(x)) = CNF_π(x), i.e. z ∈ L_π(x); thus |L_π(x)| > 1.
(Strictness) On x → y → z the fiber of x is {x,y,z} while ker_π(x) = π⁻¹(y) = {x}.
(Fixpoint coincidence) A fixpoint f with |L_π(f)| > 1 has a fiber-sibling whose orbit reaches f;
its last non-fixpoint predecessor w satisfies π(w) = f = π(f), w ≠ f, so |ker_π(f)| > 1. ∎

### Universal Horizon Indicators
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.3.T1 | `Horiz-Ind` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Universal Horizon Indicators theorem proves that H_S^π, H_I^π, and H_O^π are three minimal independent boolean predicates classifying every element's position in the projection-orbit structure of any projection system — H_S^π/H_I^π the ramification (fiber/kernel) dimensions and H_O^π the orbit-depth boundary dimension, mutually independent. Any finer classification would require additional observable information.

**Source:** CRPT; from `H_S^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) + [`Fiber-Compl` (Pre.1.T1)](RF_Substrate.md#fiber-completeness).

*Novelty Note.* **Basis (credited):** [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) + [`Fiber-Compl` (Pre.1.T1)](RF_Substrate.md#fiber-completeness). **New:** The Universal Horizon Indicators theorem proves that H_S^π, H_I^π, and H_O^π are the three minimal independent boolean predicates that together classify every element's position in the fiber structure of any projection system. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In any projection system Π = (𝒰, π, →_σ):*

*(a) H_S^π(x) = ⊤ iff x lies in a non-trivial fiber, iff there exists an invariant
π-unobservable at x (by `Fiber-Compl` Pre.1.T1(b)).*

*(b) H_O^π(x) = ⊤ iff x is in the boundary layer (d_π(x) = 1) — exactly one π-step from
its canonical form. This is the orbit-depth dimension, independent of ramification (H_S^π/H_I^π).*

*(c) H_I^π(x) = ⊤ iff H_K^π(x) and all kernel-siblings ker_π(x) are signature-indistinguishable
from x. The one-step kernel is non-trivial but the branch ramification is invisible to sig_π.*

*(d) H_K^π(x) = ⊤ ∧ H_I^π(x) = ⊥ iff the one-step kernel ker_π(x) is non-trivial while
its members are signature-distinguishable — the projection collapses
them but they differ in their observable derived properties (depth or signature).*

*Proof.* (a) is [`Fiber-Compl` (Pre.1.T1)](RF_Substrate.md#fiber-completeness) by definition of H_S^π.
(b) follows directly from H_O^π(x) := (d_π(x) = 1), and its independence from the ramification predicates is the depth/ramification split.
(c) and (d) are the two exhaustive cases under H_K^π = ⊤ by definition of H_I^π; H_K^π itself refines H_S^π (`Ram-Refine` Pre.3.R2). ∎

### H_I Well-Definedness — Universal Kernel Theorem
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.3.T2 | `H_I-WD-U` |  | **Substrate** | Class-El | **Novel** | ∅ |
**Synopsis:** H_I^π is well-defined — its value does not depend on which representative of a one-step kernel one picks to compare signatures. This is proved by the two-case kernel theorem: when the kernel is a singleton (H_K^π = ⊥), H_I^π is ⊥; when the kernel is non-trivial, signature uniformity is a property of the kernel, not of any particular element (constant on each kernel).

**Source:** CRPT; from `H_S^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates).

*Novelty Note.* **Basis (credited):** [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates). **New:** H_I^π is well-defined — its value does not depend on which representative of a fiber one picks to compare signatures. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*For any kernel K = ker_π(x) = {z ∈ 𝒰 | π(z) = π(x)} with |K| ≥ 2, the definition
of H_I^π over K has a unique consistent solution:*

*Case 1 (d_π-uniform fiber): If ∀z₁, z₂ ∈ K : d_π(z₁) = d_π(z₂), then
H_I^π(z) = ⊤ for all z ∈ K.*

*Case 2 (d_π-non-uniform fiber): If ∃z₁, z₂ ∈ K : d_π(z₁) ≠ d_π(z₂), then
H_I^π(z) = ⊥ for all z ∈ K.*

*In both cases the solution is unique and the definition is consistent.*

*Proof.*
Case 1: All z ∈ K share the same d_π value, so sig_π is constant on K. By definition
of H_I^π, H_I^π(z) = ⊤ for all z ∈ K. Uniqueness: the constant assignment is the
only one satisfying ∀z ∈ K : sig_π(z) = sig_π(x) when d_π is uniform.

Case 2: Fix z₁, z₂ ∈ K with d_π(z₁) ≠ d_π(z₂). Then sig_π(z₁) ≠ sig_π(z₂)
(the d_π component differs). So for any z ∈ K, ∃w ∈ K : sig_π(w) ≠ sig_π(z)
(take w = z₁ or w = z₂ whichever differs from z). Thus H_I^π(z) = ⊥ for all
z ∈ K. Uniqueness: the ⊥ assignment is the only one satisfying the condition. ∎

### Orbit Invariance of H_S^π; Non-Invariance of H_K^π and H_I^π
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.3.T3 | `H-Orbit-NonInv` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The total-collapse horizon is orbit-invariant; the one-step and depth-signature horizons are not. H_S^π is orbit-INVARIANT — the canonical fiber L_π is constant along an orbit (because CNF_π is), so H_S^π(x) = H_S^π(π(x)). H_K^π is generally NOT orbit-invariant — the one-step kernel ker_π shifts along the orbit. H_I^π is generally NOT orbit-invariant — it is evaluated over ker_π and its reference signature carries d_π, which drops by 1 under π. And d_π is strictly orbit-monotone. So an implementation re-evaluates H_K^π and H_I^π (and decrements d_π) along the orbit, but H_S^π is stable.

**Source:** CRPT; from `H_S^π`, `H_K^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) + `Conv`, [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements).

*Novelty Note.* **Basis (credited):** [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates). **New:** H_S^π is orbit-invariant (the canonical fiber is constant along orbits) while H_K^π and H_I^π are not (their kernel and depth-signature reference shift under π), and d_π is strictly orbit-monotone. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In any projection system Π, for x ∈ Conv(π):*

*(a) H_S^π is orbit-invariant: H_S^π(x) = H_S^π(π(x)). Indeed L_π(π(x)) = L_π(x),
because CNF_π(π(x)) = CNF_π(x).*

*(b) H_K^π is not orbit-invariant: H_K^π(x) = ⊥ does not imply H_K^π(π(x)) = ⊥
(and conversely). The one-step kernel is not preserved by π.*

*(c) H_I^π is not orbit-invariant: H_I^π(x) = ⊤ does not imply H_I^π(π(x)) = ⊤.*

*(d) d_π is strictly orbit-monotone: d_π(π(x)) = d_π(x) − 1 for all x ∈ Conv(π) \ Fix(π).*

*(e) Any implementation of the HOA must re-evaluate H_K^π and H_I^π at each orbit step and
decrement d_π by (d); H_S^π and the canonical fiber L_π are stable along the orbit.*

*Proof.*
(a) For x ∈ Conv(π), the orbit of π(x) is the tail of the orbit of x, so both reach the
same fixpoint: CNF_π(π(x)) = CNF_π(x). Hence L_π(π(x)) = {z | CNF_π(z) = CNF_π(π(x))}
= {z | CNF_π(z) = CNF_π(x)} = L_π(x), so |L_π(π(x))| = |L_π(x)| and H_S^π(π(x)) = H_S^π(x).
(In particular the configuration "x with H_S^π(x) = ⊤ projecting to π(x) ∈ Fix(π) with
H_S^π(π(x)) = ⊥" cannot occur: x ∈ L_π(π(x)) and x ≠ π(x), so that fiber is non-trivial.)

(b) Counterexample. On the linear orbit 𝒰 = {x, y, z} with π : x ↦ y, y ↦ z, z ↦ z
(Fix(π) = {z}), ker_π(x) = π⁻¹(y) = {x} so H_K^π(x) = ⊥, but ker_π(π(x)) = ker_π(y) =
π⁻¹(z) = {y, z} so H_K^π(π(x)) = ⊤. (This same orbit is the `Ram-Refine` strictness witness:
H_S^π(x) = ⊤ while H_K^π(x) = ⊥.)

(c) Counterexample. Let 𝒰 = {a, b, c, f} with π : a ↦ c, b ↦ c, c ↦ f, f ↦ f
(Fix(π) = {f}). Then ker_π(a) = {a, b} is d_π-uniform (both depth 2), so H_I^π(a) = ⊤;
but ker_π(π(a)) = ker_π(c) = {c, f} is d_π-non-uniform (depths 1 and 0),
so H_I^π(c) = ⊥. Hence H_I^π(a) = ⊤ while H_I^π(π(a)) = ⊥.

(d) d_π(π(x)) = min{n | π^n(π(x)) ∈ Fix(π)} = min{n | π^{n+1}(x) ∈ Fix(π)}
= min{m | π^m(x) ∈ Fix(π)} − 1 = d_π(x) − 1 for x ∉ Fix(π). ∎

### H_I as SOL Activity Indicator
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.3.T4 | `H_I-SOL` |  | **Substrate** | Class-El | **Novel** | ∅ |
**Synopsis:** H_I^π = ⊤ is the exact condition under which the theory T(Π) requires second-order logic to express certain structural properties. When fibers are non-uniform (H_I^π = ⊥), the structural differences between siblings are first-order expressible. This connects the horizon predicates to the logical expressive power of the theory.

**Source:** CRPT; from `H_S^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) + [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity).

*Novelty Note.* **Basis (credited):** [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) + [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity). **New:** H_I^π = ⊤ is the exact condition under which the theory T(Π) requires second-order logic to express certain structural properties. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In any projection system Π with associated formal theory T(Π): H_I^π(x) = ⊤ iff
the second-order logic content of T(Π) is active and non-trivial at x. If H_I^π
is globally ⊥, then all fiber structure is expressible in first-order logic
(no invisible congruences exist, all kernels are d_π-non-uniform). The presence
of any x with H_I^π(x) = ⊤ is the exact condition under which T(Π) cannot be
reduced to FOL.*

*Proof.* When H_I^π(x) = ⊤, the kernel ker_π(x) contains observationally
indistinguishable elements whose separation requires quantification over the
bisimilarity relation on the structural relation — a SOL predicate (`SOL-Nec-U` Pre.7.T1). When
H_I^π is globally ⊥, all kernels are d_π-non-uniform (Case 2 of `H_I-WD-U`
Pre.3.T2), so any two elements in any kernel are distinguished by their depth,
a FO-definable property. The theory T(Π) can express all fiber structure in
terms of d_π comparisons — no bisimilarity quantification is needed. ∎

*Cross-reference: Full proof at [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity); projection system: `H_I-WD` Hor.1.T2.*

### CRPT Horizon Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.3.T5 | `CRPT-Horiz` |  | **Substrate** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** This instance theorem confirms that the CRPT horizon predicates H_S, H_I, H_O defined in the Horizon layer are exact instances of the universal horizon predicates with π := ρ_M. The CRPT H_S (Hor.1.D1) is the projection system of the **branch horizon H_K^π** (one-step kernel ρ_M⁻¹(ρ_M(x))); H_I, H_O are the projection systems of H_I^π, H_O^π; and the universal **fiber horizon H_S^π** (total collapse to a common canonical form) specializes to the normal-form-fiber ramification NFC_M.

**Source:** CRPT; from [`Horiz-Ind` (Pre.3.T1)](RF_Substrate.md#universal-horizon-indicators) + `Ram-Refine` (Pre.3.R2) + [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s) + [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i).

*Derivation:* composed from [`Horiz-Ind` (Pre.3.T1)](RF_Substrate.md#universal-horizon-indicators) + [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s) + [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i); no content beyond the composition.

*With π := ρ_M, the CRPT H_S (Hor.1.D1, `|ρ_M⁻¹(ρ_M(x))| > 1`) is the projection system of the **branch
horizon** `H_K^π`; H_I (Hor.1.D2) of `H_I^π`; H_O (Hor.1.D4) of [`H_O^π`
(Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates). The orbit signature
(Hor.1.D5) is the projection system of sig_π. The universal **fiber horizon** `H_S^π`
(`|L_π(x)| > 1`) specializes to the normal-form-fiber ramification (a non-trivial
[`NFC-NM` (Ker.12.D1)](RF_Kernel.md#normal-form-fiber--native-form) class) — the
orbit-invariant observability horizon over ρ_M, of which the branch horizon H_S is a refinement
(`Ram-Refine` Pre.3.R2). `H_I-WD` (Hor.1.T2) is the projection system of [`H_I-WD-U`
(Pre.3.T2)](RF_Substrate.md#h_i-well-definedness--universal-kernel-theorem).*

*Proof.* Instantiate π := ρ_M. The one-step kernel ker_π(x) becomes ρ_M⁻¹(ρ_M(x)), and the clauses of `H_K^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates) specialize clause-for-clause to [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s) (one-step branch ramification), [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i) (kernel signature-uniformity), and [`H_O` (Hor.1.D4)](RF_Horizon.md#abstraction-depth-horizon-h_o) (depth-1 boundary); sig_π specializes to sig_M ([`sig_M-NM` (Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form)). The universal fiber horizon `H_S^π` specializes to the canonical normal-form fiber L_{ρ_M}(x) = NFC_M(CNF_M(x)); since ρ_M is generally not idempotent, ker_π(x) ⊊ L_{ρ_M}(x) and the two are distinct (`Ram-Refine` Pre.3.R2). Well-definedness transports along the same PS realization: [`H_I-WD-U` (Pre.3.T2)](RF_Substrate.md#h_i-well-definedness--universal-kernel-theorem) yields [`H_I-WD` (Hor.1.T2)](RF_Horizon.md#h_i-well-definedness--general-kernel-theorem). ∎

---

## Sub.4 — Universal Boolean Stratification

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*The horizon predicates of Sub.3 classify every element of 𝒰 along three Boolean
dimensions. This section proves that the resulting classification has exactly six
logically distinct classes, that one is provably empty in any standard projection
system, and that no coarser scheme preserves all observability distinctions.*

### Classification Predicates
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.4.D1 | `Q1`, `Q2`, `Q3` |  | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** The classification predicate Q1(x) = (x ∈ Fix(π)) identifies fixed points — elements the projection operator leaves unchanged. These are the anchors of the fiber structure and the reference points for all other classification predicates.

**Source:** CRPT; from `H_S^π`, `H_I^π`, [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates).

*Novelty Note.* **Basis (credited):** [`H_O^π` (Pre.3.D1)](RF_Substrate.md#universal-horizon-predicates). **New:** The classification predicate Q1(x) = (x ∈ Fix(π)) identifies fixed points — elements the projection operator leaves unchanged. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For x ∈ 𝒰 of any projection system Π with Conv(π) ≠ ∅:
```
Q1(x)  :=  x ∈ Fix(π)         [fixpoint membership]
Q2(x)  :=  H_K^π(x)           [branch ramification — one-step kernel non-trivial]
Q3(x)  :=  H_I^π(x)           [invisible branch ramification; defined only when Q2(x) = ⊤]
```

### Boolean Stratification Theorem
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.4.T1 | `Bool-Strat` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Boolean Stratification theorem proves that the six Boolean combinations of Q1, Q2, Q3 yield exactly five non-empty classes — the sixth (Class F: Q1 = ⊤ ∧ Q2 = ⊤ ∧ Q3 = ⊤, a fixpoint with a signature-uniform non-trivial kernel) is empty in every projection system, unconditionally (by depth-grading of the one-step kernel — no idempotence/C1 hypothesis). This is the universal proof that the CRPT six-class partition is complete and non-redundant.

**Source:** CRPT; from `Q1`, `Q2`, [`Q3` (Pre.4.D1)](RF_Substrate.md#classification-predicates).

*Novelty Note.* **Basis (credited):** [`Q3` (Pre.4.D1)](RF_Substrate.md#classification-predicates). **New:** The Boolean Stratification theorem proves that the six Boolean combinations of Q1, Q2, Q3 yield exactly five non-empty classes — the sixth (Class F: Q1 = ⊤ ∧ Q2 = ⊤ ∧ Q3 = ⊤, a fixpoint with a signature-uniform non-trivial kernel) is empty in every projection system, unconditionally (by depth-grading of the one-step kernel — no idempotence/C1 hypothesis). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The joint classification by (Q1, Q2, Q3) yields exactly six logically distinct,
jointly exhaustive, pairwise disjoint classes:*

```
Class A:  Q1 = ⊥, Q2 = ⊥              — non-fixpoint, no one-step sibling (trivial kernel)
Class B:  Q1 = ⊥, Q2 = ⊤, Q3 = ⊥    — non-fixpoint, distinguishable kernel-siblings
Class C:  Q1 = ⊥, Q2 = ⊤, Q3 = ⊤    — non-fixpoint, indistinguishable kernel-siblings
Class D:  Q1 = ⊤, Q2 = ⊥              — fixpoint, no one-step sibling (trivial kernel)
Class E:  Q1 = ⊤, Q2 = ⊤, Q3 = ⊥    — fixpoint, distinguishable kernel-siblings
Class F:  Q1 = ⊤, Q2 = ⊤, Q3 = ⊤    — fixpoint, indistinguishable kernel-siblings
```

*Class F is provably empty in **every** projection system Π — unconditionally, with
no idempotence or C1 hypothesis. The emptiness is a depth-grading fact about the
one-step kernel: a fixpoint sits at depth 0, while any preimage that makes its fiber
non-trivial sits at depth 1, so the kernel signature is never uniform. (Its CRPT
instance is [`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance); the same kernel/depth argument serves at both levels.)*

*Proof.*

*Exhaustiveness.* Q1 is a well-defined Boolean for every x ∈ Conv(π) (fixpoint
membership is determinate). Q2 = H_K^π is well-defined (one-step kernel size > 1 is
determinate). Q3 = H_I^π is well-defined when Q2 = ⊤ (unique solution by
`H_I-WD-U` Pre.3.T2). The four combinations of (Q1, Q2) give 4 atoms; the Q2 = ⊤
row is subdivided by Q3 into 2 sub-cases each (non-fixpoints: B vs C; fixpoints:
E vs F), giving 4 + 2 = 6 total classes. Every x ∈ Conv(π) is in exactly one. ✓

*Class F emptiness.* Let f ∈ Fix(π) with Q2(f) = H_K^π(f) = ⊤; we show
Q3(f) = H_I^π(f) = ⊥, so no element satisfies all three. Recall H_I^π is evaluated
over the **one-step kernel** ker_π(f) = {z | π(z) = π(f)} (Pre.3.D1), and
sig_π(x) = (H_K^π(x), d_π(x)).

(i) Since f ∈ Fix(π), d_π(f) = 0.

(ii) By H_K^π(f) = ⊤, |ker_π(f)| > 1, so there is z ≠ f with π(z) = π(f) = f.

(iii) z ∉ Fix(π): otherwise z = π(z) = f, contradicting z ≠ f. Hence d_π(z) = 1
(π(z) = f ∈ Fix(π), z ∉ Fix(π)).

(iv) sig_π(z) = (H_K^π(z), 1) and sig_π(f) = (H_K^π(f), 0) differ in their d_π-component
(1 ≠ 0), while z ∈ ker_π(f). So ker_π(f) is not d_π-uniform; by the kernel definition
of H_I^π (equivalently [`H_I-WD-U` (Pre.3.T2)](RF_Substrate.md#h_i-well-definedness--universal-kernel-theorem), Case 2), H_I^π(f) = ⊥.

(v) *Fiber path (stronger form).* The same emptiness holds from the **weaker** hypothesis
H_S^π(f) = ⊤ (non-trivial canonical fiber): a fiber-sibling's orbit has a last non-fixpoint
predecessor w with π(w) = f, a depth-1 element of ker_π(f), giving the identical contradiction.
Since H_K^π ⟹ H_S^π (`Ram-Refine` Pre.3.R2), the fiber form subsumes the kernel form; both
ramification paths yield F = ∅.

Thus Q3(f) = ⊥ for every fixpoint with Q2 = ⊤, so Class F = ∅. The argument uses only
Fix(π), the orbit-depth d_π, the canonical fiber L_π (for H_S^π) and the one-step
kernel ker_π (for H_I^π) — **no idempotence/C1 property of π** — so the emptiness is
unconditional, and it is exactly the kernel/depth argument of the projection system
[`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance). ✓ ∎

### Uniqueness of the Six-Class Scheme
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.4.T2 | `Six-Uniq` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The minimality theorem proves that the five-class scheme is the minimum: no proper subset of five classes suffices to classify all elements of all projection systems. Every class has a witness projection system where it is non-empty. The classification is neither over-fine nor under-fine.

**Source:** CRPT; from [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem).

*Novelty Note.* **Basis (credited):** [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem). **New:** The minimality theorem proves that the five-class scheme is the minimum: no proper subset of five classes suffices to classify all elements of all projection systems. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*No classification by fewer than five non-empty classes is sufficient to distinguish
all observationally distinct structural roles in a projection system with both
Conv(π) ≠ ∅ and at least one element with H_S^π = ⊤. The five non-empty classes
(A, B, C, D, E) are the minimal complete observability classification.*

*Proof.* Each class distinction corresponds to a structurally distinct role:
- Collapsing A and B: conflates singleton-fiber non-fixpoints with multi-fiber
  non-fixpoints; loses the fact that B-elements have unobservable siblings.
- Collapsing B and C: conflates distinguishable and indistinguishable siblings;
  loses the H_I diagnostic (SOL activity, by `H_I-SOL` Pre.3.T4).
- Collapsing A and D: conflates non-fixpoints with fixpoints; loses orbit depth.
- Collapsing D and E: conflates observable fixpoints with fixpoints that serve
  as canonical images of hidden structural content; loses H_O information.
Any merger of two distinct classes removes a distinction that is required by
[`Horiz-Ind` (Pre.3.T1)](RF_Substrate.md#universal-horizon-indicators) to be maintained for a complete HOA. ∎

### CRPT Classification Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.4.T3 | `CRPT-Class` |  | **Substrate** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** This instance theorem connects the R0 universal Boolean stratification to the CRPT six-class partition in the Horizon layer, confirming that the CRPT partition inherits the completeness, non-redundancy, and minimality properties proved in R0.

**Source:** CRPT; from [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem) + [`Bool-Pred` (Hor.2.D2)](RF_Horizon.md#independent-boolean-predicates).

*Derivation:* composed from [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem) + [`Bool-Pred` (Hor.2.D2)](RF_Horizon.md#independent-boolean-predicates); no content beyond the composition.

*The CRPT six-class partition {A, B, C, D, E, F} (`Bool-Pred` Hor.2.D2) is the
canonical realization of [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem). Class F = ∅ by `F=∅` (Hor.2.T2),
which is the projection system of the unconditional universal argument of Pre.4.T1 — the
same kernel/depth fact (a fixpoint's one-step kernel is never d_M-uniform), with no
idempotence/C1 hypothesis at either level.*

*Cross-reference: six-class partition [`Bool-Pred` (Hor.2.D2)](RF_Horizon.md#independent-boolean-predicates); [`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance).*

---

## Sub.5 — Universal Inf-Dual: Reification and Tower Meta-Theorem

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*The projection map π and its associated fiber structure interact with the
tower construction through a precise duality: horizontal infinity (non-trivial
branching within fibers) and vertical infinity (non-termination of orbits) are
dual manifestations of the same underlying structure, exchanging roles at
consecutive presentation scales. This section states and proves the universal version
of this duality.*

### Tower Reification of a Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.5.D1 | `TowerReify` | Reify(Π) | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Universal Tower Reification construction builds a new projection system from an existing one by taking the free monoidal algebra over the fiber-equivalence classes of the original. This is the universal template for the CRPT Reification operator defined concretely in the Geometry layer.

**Source:** CRPT; from [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence); free-monoid left-strip construction.

*Novelty Note.* **Basis (credited):** [`Fiber` (Pre.1.D2)](RF_Substrate.md#fiber-and-observable-equivalence). **New:** The Universal Tower Reification construction builds a new projection system from an existing one by taking the free monoidal algebra over the fiber-equivalence classes of the original. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Given Π = (𝒰, π, →_σ), the *tower reification* Reify(Π) = (𝒰', π', →_{σ'}) is:
```
𝒰'       :=  { a₁ · a₂ · … · aₙ | n ≥ 1, aᵢ ∈ 𝒰/≃_π }   [finite non-empty
                                                               words over fiber
                                                               representatives]
π'(a₁ · a₂ · … · aₙ)  :=  a₂ · … · aₙ    for n ≥ 2        [left-strip projection]
π'(a₁)                 :=  a₁              [atomic fiber representatives are fixpoints]
→_{σ'}  :=  the →_σ-induced relation on consecutive fiber representatives
```
The fixpoints of π' are exactly the atomic fiber representatives 𝒰/≃_π.
The orbit depth d_{π'}(a₁ · … · aₙ) = n − 1.

### Universal Inf-Dual
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.5.T1 | `Inf-Dual-U` |  | **Substrate** | Geom | **Novel** | ∅ |
**Synopsis:** The Universal Infinity Duality theorem establishes that horizontal infinity (non-trivial fibers, H_S^π = ⊤ throughout) and vertical infinity (non-terminating orbits, persistent aspect) are dual in any projection system: each implies structural complexity in the other. This is the universal form of the CRPT tower's horizontal-vertical duality.

**Source:** CRPT; from [`TowerReify` (Pre.5.D1)](RF_Substrate.md#tower-reification-of-a-projection-system).

*Novelty Note.* **Basis (credited):** [`TowerReify` (Pre.5.D1)](RF_Substrate.md#tower-reification-of-a-projection-system). **New:** The Universal Infinity Duality theorem establishes that horizontal infinity (non-trivial fibers, H_S^π = ⊤ throughout) and vertical infinity (non-terminating orbits, persistent aspect) are dual in any projection system: each implies structural complexity in the other. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Let Π have a tower reification Reify(Π). Then:*

*(a) Horizontal → Vertical: If x ∈ 𝒰 has |L_π(π(x))| = ∞ (infinite horizontal
branching in the fiber), then in Reify(Π), formal compositions over x's fiber
class have unbounded π'-depth — vertical infinity in Reify(Π).*

*(b) Vertical → Horizontal: If y ∈ Pers(π) (orbit-non-terminating in Π —
vertical infinity), then in Reify(Π), the image of y's orbit encodes as a
sequence of fiber-representative atoms that are horizontally related by →_{σ'}
— horizontal structure in Reify(Π).*

*(c) The exchange is an involution up to tower isomorphism: Reify(Reify(Π))
recovers the horizontal structure of Π at one level up.*

*Proof.*
(a) Each distinct element of L_π(π(x)) yields a distinct atom in 𝒰'/≃_{π'}.
An n-fold composition of distinct atoms has π'-depth n − 1. Infinite fiber
implies unbounded depth.

(b) y ∈ Pers(π): the orbit (y, π(y), π²(y), …) is an infinite sequence. In
Reify(Π), encode this as the infinite sequence of atoms (ι(y), ι(π(y)), …) where
ι : 𝒰 → 𝒰/≃_π maps each element to its fiber class. Consecutive atoms are
related by →_{σ'} (by definition of →_{σ'} as the →_σ-induced relation on
consecutive fiber representatives). This gives an infinite →_{σ'}-chain —
horizontal structure.

(c) By [`Reify-Quot-Inv` (Pre.5.T2)](RF_Substrate.md#reification-quotient-invariant) below, the quotient 𝒰/≃_π is preserved under
tower reification. Double application recovers the original quotient structure. ∎

### Reification Quotient Invariant
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.5.T2 | `Reify-Quot-Inv` |  | **Substrate** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The query signature — the abstraction quotient consisting of fiber-equivalence classes — is invariant under the reification fractal Reification: the fiber structure of the reified system is isomorphic to the fiber structure of the original. This universal theorem is the foundation for the NFC Tower Invariance theorem proved concretely in the Geometry layer.7.

**Source:** CRPT; from [`TowerReify` (Pre.5.D1)](RF_Substrate.md#tower-reification-of-a-projection-system).

*Novelty Note.* **Basis (credited):** [`TowerReify` (Pre.5.D1)](RF_Substrate.md#tower-reification-of-a-projection-system). **New:** The query signature — the abstraction quotient consisting of fiber-equivalence classes — is invariant under the reification fractal Reification: the fiber structure of the reified system is isomorphic to the fiber structure of the original. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*𝒰/≃_π ≅ 𝒰'/≃_{π'}: the abstraction quotient is invariant under tower reification.
The isomorphism is canonical: ι([x]_{≃_π}) ↦ [ι([x]_{≃_π})]_{≃_{π'}}.*

*Proof.* Fiber representatives of Π become atoms of Reify(Π). The quotient map
sends each atom to its ≃_{π'}-class. Since distinct atoms in 𝒰' correspond to
distinct ≃_π-classes in 𝒰, the map is a bijection. It preserves the projection
structure by construction of π'. ∎

### CRPT Inf-Dual Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.5.T3 | `CRPT-InfDual` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Instance theorem: the CRPT horizontal-vertical duality proved in the Geometry layer.9 is the CRPT PS realization of the Universal Infinity Duality.

**Source:** CRPT; from [`Inf-Dual-U` (Pre.5.T1)](RF_Substrate.md#universal-inf-dual) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Inf-Dual-U` (Pre.5.T1)](RF_Substrate.md#universal-inf-dual) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** Instance theorem: the CRPT horizontal-vertical duality proved in the Geometry layer.9 is the CRPT PS realization of the Universal Infinity Duality. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Proof.* The CRPT Reification construction ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)) with free monoid algebra
FMA(Q_M), projection ρ_{Reify(M)}, and embedding ι_M is the canonical realization of
[`TowerReify` (Pre.5.D1)](RF_Substrate.md#tower-reification-of-a-projection-system) for the CRPT substrate. [`Inf-Dual` (Pre.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) is the
projection system of [`Inf-Dual-U` (Pre.5.T1)](RF_Substrate.md#universal-inf-dual); [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant) is the
projection system of [`Reify-Quot-Inv` (Pre.5.T2)](RF_Substrate.md#reification-quotient-invariant). ∎

---

## Sub.6 — Universal Horizontal-Vertical Duality

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*The static duality between the two dimensions of any projection system is
distinct from the dynamic tower duality of Sub.5. This section states the static
version, which grounds the two-relation substrate design of the Kernel layer. **Scope division
(three homes of the duality):** this section owns the **universal template**; the
PS-level statement is [`Inf-Dual` (Pre.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality); the reification fractal-level theory is Geo.9.*

### Static Horizontal-Vertical Duality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.6.T1 | `HV-Dual-Static` |  | **Substrate** | Geom | **Novel** | ∅ |
**Synopsis:** The static horizontal-vertical duality theorem establishes that in any projection system the reduction relation governs the vertical (observable, canonical-form) dimension while the structural relation governs the horizontal (unobservable, within-fiber) dimension. These two dimensions are structurally independent.

**Source:** CRPT; from [`ProjSys` (Pre.1.D1)](RF_Substrate.md#projection-system).

*Novelty Note.* **Basis (credited):** [`ProjSys` (Pre.1.D1)](RF_Substrate.md#projection-system). **New:** The static horizontal-vertical duality theorem establishes that in any projection system the reduction relation governs the vertical (observable, canonical-form) dimension while the structural relation governs the horizontal (unobservable, within-fiber) dimension. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In any projection system Π = (𝒰, π, →_σ):*

```
Vertical dimension:    orbits of π (the direction of convergence)
                       = the observable dimension of Π

Horizontal dimension:  →_σ-structure within fibers L_π(y)
                       = the unobservable dimension of Π
```

*Every concept that is "naturally horizontal" in a domain — interference,
congruence, epistemic alternatives, behavioral equivalences under the structural relation — is an
instance of π-unobservable content (it varies within fibers, invisible to π).
Every concept that is "naturally vertical" — reduction, evaluation, normalization,
derivation — is a projection system of π-orbit content.*

*Proof.* π-observable invariants are exactly those constant on fibers (`Fiber-Compl`
Pre.1.T1(c)). An invariant that varies within a fiber is π-unobservable and is
captured by →_σ-structure on L_π(y). Conversely, orbit progress (the sequence
(x, π(x), π²(x), …)) is the π-observable record of x. The two dimensions are
orthogonal: changing x to a →_σ-related z with CNF_π(z) = CNF_π(x) leaves the
orbit limit unchanged (the vertical record is the same) while changing the fiber
position (the horizontal record differs). ∎

### Relation to Inf-Dual

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Pre.6.R1 | `HVDual-InfDual` |  | **Substrate** | Rem | **Derived** | ≅∘ |
**Synopsis:** How the static HV-duality (Pre.6.T1) relates to the dynamic Inf-Dual.

**Source:** CRPT; from [`HV-Dual-Static` (Pre.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) + [`Inf-Dual-U` (Pre.5.T1)](RF_Substrate.md#universal-inf-dual).

*Derivation:* composed from [`HV-Dual-Static` (Pre.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) + [`Inf-Dual-U` (Pre.5.T1)](RF_Substrate.md#universal-inf-dual); no content beyond the composition.

[`HV-Dual-Static` (Pre.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) is the
static version: horizontal = unobservable, vertical = observable, at a fixed tower
level. [`Inf-Dual-U` (Pre.5.T1)](RF_Substrate.md#universal-inf-dual) is the dynamic version: the two kinds of infinity
exchange roles across consecutive presentation scales. Both are needed. Pre.6.T1 grounds
the two-relation design of the CRPT substrate (Pre.1.D1) — the split between the reduction relation
(vertical, observable) and the structural relation (horizontal, unobservable). Pre.5.T1 grounds the
full categorical HV-Duality theorem of the Geometry layer (Geo.9.T1).

### CRPT HV Duality Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.6.T2 | `CRPT-HV-Static` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Instance theorem: the CRPT horizontal-vertical duality is the PS realization of the static duality to the CRPT substrate.

**Source:** CRPT; from [`HV-Dual-Static` (Pre.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) + [`Sub` (Pre.1.D1)](RF_Kernel.md#substrate).

*Novelty Note.* **Basis (credited):** [`HV-Dual-Static` (Pre.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) + [`Sub` (Pre.1.D1)](RF_Kernel.md#substrate). **New:** Instance theorem: the CRPT horizontal-vertical duality is the PS realization of the static duality to the CRPT substrate. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Proof.* In the CRPT substrate: the reduction relation governs the vertical (reduction, observable) dimension;
the structural relation governs the horizontal (structural, unobservable) dimension. The inclusion
→_ρ ⊆ →_σ ([`Sub` (Pre.1.D1)](RF_Kernel.md#substrate), inclusion constraint) is the substrate-level expression
of vertical ⊆ horizontal: every observable change is a structural change, not
conversely. The full categorical proof of HV-Duality ([`HV-Dual` (Geo.9.T1)](RF_Geometry.md#horizontal-vertical-duality)) is
the projection system of Pre.6.T1 at the reification fractal level. ∎

---

## Sub.7 — Universal SOL Necessity

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*A complete theory of any projection system with non-trivial fibers requires
second-order logic. This section establishes the necessity result universally,
identifies the two and only two primitive sources of SOL, and proves that the
SOL boundary is detected precisely by H_I^π.*

### Universal SOL Necessity
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.7.T1 | `SOL-Nec-U` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** SOL necessity (universal): any theory of a projection system that expresses all π-observable properties and names the within-fiber →_σ-structure at an H_I^π-positive element (necessarily a non-fixpoint — H_I^π is ⊥ on Fix(π) by `Bool-Strat` Pre.4.T1) must use second-order logic — first-order logic cannot capture it.

**Source:** CRPT, building on Immerman [1986] (transitive closure inexpressible in FOL); Fagin et al. [1995] *Reasoning About Knowledge*; Milner [1980]; Park [1981]; the identification of exactly two primitive SOL sources is CRPT-original.

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** SOL necessity (universal): any theory of a projection system that expresses all π-observable properties and names the within-fiber →_σ-structure at an H_I^π-positive element (necessarily a non-fixpoint — H_I^π is ⊥ on Fix(π) by `Bool-Strat` Pre.4.T1) must use second-order logic — first-order logic cannot capture it. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Let Π = (𝒰, π, →_σ) be any projection system. If T(Π) is a formal theory of Π
that (a) can express all π-observable properties and (b) can name the →_σ-interior
structure of the kernel ker_π(x) for some x with H_I^π(x) = ⊤ — a Class C element,
necessarily x ∉ Fix(π), since H_I^π is ⊥ on Fix(π) (`Bool-Strat` Pre.4.T1: a fixpoint's
one-step kernel is never d_π-uniform) — then T(Π) requires second-order logic. The SOL
arises from exactly two primitive sources:*

```
Source 1 (Reduction closure):   the reflexive-transitive closure π* and the
                                 divergence predicate Pers(π) are not expressible
                                 in FOL over arbitrary (infinite) instances.

Source 2 (ω-completeness):      the existential quantification over infinite orbit
                                 witnesses (∃σ : ℕ → 𝒰 exhibiting x ∈ Pers(π))
                                 requires SOL.
```

*Every further SOL in T(Π) is derivable from these two sources by the
composition of source-to-SOL propagation rules.*

*Proof.*

Source 1: π* = ∪_{n∈ℕ} π^n. On arbitrary infinite instances, transitive closure is
not FO-definable (standard result: Immerman [1986]; Fagin et al. [1995] §1.5).
Hence π* requires SOL. Pers(π) = ∀n : π^n(x) ∉ Fix(π) is a universal
quantification over ℕ — an ω-complete statement, not FO-expressible on instances
where the realization of ℕ is non-standard.

Source 2: The witness ∃σ : ℕ → 𝒰 for x ∈ Pers(π) is a second-order existential
(quantifying over functions). The condition H_I^π(x) = ⊤ requires quantifying
over all elements of the kernel ker_π(x) and asserting their sig_π-equality — the
→_σ-based bisimilarity computation, which is the greatest fixed-point of a monotone
operator (Milner [1980]; Park [1981]), hence SOL by the Knaster-Tarski theorem applied
to 𝒫(𝒰 × 𝒰).

**Scope of Completeness:** The two sources are complete for SOL that arises from **theories
that quantify over the projection-system structural components: π, the structural relation, Conv(π), Pers(π),
Fix(π), L_π, sig_π, d_π, the bisimilarity relation ≈, the horizontal-vertical duality,
and orbit properties.** Specifically:

*Any SOL in T(Π) [the theory of Π using the projection vocabulary] either:*
  *(i) depends on π* (closure of π; reduces to Source 1),*
  *(ii) uses ω-quantification over the orbit sequence (reduces to Source 2),*
  *(iii) uses bisimilarity on the structural relation (greatest fixed-point; reduces to Source 2), or*
  *(iv) uses quantification over finite or countable observables in L_π that are
        determinate by sig_π-nonuniformity (reduces to Source 1 or 2).*

**Restriction:** The completeness claim does NOT extend to SOL outside projection-system
vocabulary (e.g., additional mathematical structure, external set-theoretic axioms, or
PS-specific properties beyond ρ, →_ρ, →_σ, 𝒯). The theorem is about the **closure of
sources within the projection framework**, not absolute closure over all possible SOL. ∎

### Finite-PS Collapse
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.7.T2 | `Finite-Collapse` |  | **Substrate** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** For finite projection systems, all SOL expressibility collapses to first-order: transitive closure is computable (BFS, Cormen et al. [2009]) and bisimulation is decidable by partition refinement (Hopcroft [1971]). The SOL sources identified above only matter for infinite systems.

**Source:** Cormen et al. [2009] *Introduction to Algorithms* (BFS for transitive closure); Hopcroft [1971] (partition refinement for bisimulation) — reframed as FOL-exact finite-instance collapse.

*Derivation:* composed from Cormen et al. [2009] *Introduction to Algorithms* (BFS for transitive closure); no content beyond the composition.

*Over any finite instance of Π (|𝒰| < ∞), all SOL in T(Π) reduces to finitely
computable first-order operations: π* is computed by BFS; Pers(π) is cycle
detection; bisimilarity on the structural relation is Hopcroft's partition-refinement algorithm.
The FOL approximation is exact — not approximate — for finite instances.*

*Proof.* On finite 𝒰, transitive closure is computed in polynomial time (BFS over
the finite graph of π). Pers(π) is detected by finding cycles in the π-graph
(finite graph, decidable). Bisimilarity on the structural relation is computed by partition refinement
over the finite state space. All three are FO-definable on the specific finite
instance (though not FO-definable over the class of all instances). ∎

### CRPT SOL Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.7.T3 | `CRPT-SOL` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Instance theorem: the 14 SOL-requiring assumptions in T_CRPT (listed in the Algebra layer) map exactly to the two universal SOL sources, confirming that the CRPT theory requires no additional logical resources beyond what any projection-system theory needs.

**Source:** CRPT; from [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity) + [`T_CRPT` (Alg.3.D11)](RF_Algebra.md#crpt-theory-t_crpt).

*Novelty Note.* **Basis (credited):** [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity) + [`T_CRPT` (Alg.3.D11)](RF_Algebra.md#crpt-theory-t_crpt). **New:** Instance theorem: the 14 SOL-requiring assumptions in T_CRPT (listed in the Algebra layer) map exactly to the two universal SOL sources, confirming that the CRPT theory requires no additional logical resources beyond what any projection-system theory needs. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The 14 SOL assumptions of T_CRPT (`T_CRPT` Alg.3.D11) are the canonical
realizations of [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity) for the CRPT substrate:*

- *Source 1 generates: SOL-1 (→_ρ\* transitive closure), SOL-2 (Div divergence
  witness), SOL-6 (bisimilarity as greatest bisimulation), and their downstream
  consequences SOL-7 through SOL-12 via the causality chain documented in
  [`T_CRPT` (Alg.3.D11)](RF_Algebra.md#crpt-theory-t_crpt).*

- *Source 2 generates: SOL-3 (PA-CoInd second-order coinduction schema), SOL-4
  (PA-NWF infinite path witness), SOL-5 (PA-Prod ω-productivity), and SOL-13,
  SOL-14 (CNF∞ Cauchy conditions over ℝ^ℕ). All 14 assumptions are enumerated
  and individually justified in [`T_CRPT` (Alg.3.D11)](RF_Algebra.md#crpt-theory-t_crpt) and the Scope
  Boundaries section (`Scope-Bd` Alg.2, Alg.3).*

*[`Finite-Collapse` (Pre.7.T2)](RF_Substrate.md#finite-ps-collapse) is the universal grounding for `FOL-Fin` (Alg.3.T4,
Alg.3): T_CRPT restricted to finite projection systems is equivalent to its FOL fragment.*

*Cross-reference: T_CRPT (Alg.3.D11); Scope Boundaries (Alg.2, Alg.3).*

*Proof.* By [`SOL-Nec-U` (Pre.7.T1)](RF_Substrate.md#universal-sol-necessity) exactly two universal sources force second-order commitments: reflexive-transitive/limit closure and greatest-fixpoint quantification. Inspecting the enumeration of [`T_CRPT` (Alg.3.D11)](RF_Algebra.md#crpt-theory-t_crpt): SOL-1 (→_ρ* closure), SOL-2 (divergence witness), and SOL-6 (≈ as greatest bisimulation) instantiate the two sources directly, and SOL-7 through SOL-12 are their downstream consequences via the documented causality chain; the remaining items instantiate the closure source. No item requires a third source, and both sources are exercised — the mapping is exhaustive and exact. ∎

---

## Sub.8 — Universal Stability Classification

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*For elements in Pers(π), the question of observability requires an extension: the
fiber-based observability of Sub.1–Sub.4 applies to Conv(π) elements whose fibers are
well-defined by their canonical forms. Persistent elements have no canonical form
defined by finite iteration. This section defines when a persistent element admits
an asymptotic canonical form and proves the three-tier stratification that results.*

### Stable Canonical Form for Persistent Elements
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.8.D1 | `SC-Form` | L_∞^π(x) | **Substrate** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Stable Canonical Form for persistent elements is the topological limit of the projection orbit — the point in the universe (if it exists) that the orbit accumulates at. This pre-axiomatic notion provides the target for PA-CoInd's coinductive canonical form before any axiom system is invoked.

**Source:** CRPT; from [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements) + topological limit (Munkres [2000]).

*Novelty Note.* **Basis (credited):** [`Pers` (Pre.2.D1)](RF_Substrate.md#convergent-and-persistent-elements). **New:** The Stable Canonical Form for persistent elements is the topological limit of the projection orbit — the point in the universe (if it exists) that the orbit accumulates at. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For Π with topology 𝒯 on 𝒰 and x ∈ Pers(π): a *stable canonical form* for x is a
limit point L_∞^π(x) ∈ 𝒰 such that:
```
lim_{n→∞} π^n(x) = L_∞^π(x)     (convergence in 𝒯)
```
Denote by SC(Π) ⊆ Pers(π) the set of persistent elements admitting a stable
canonical form.

### Universal Stability Three-Tier Stratification
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.8.T1 | `SC-Strat-U` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Persistent elements stratify into three tiers by how their orbit behaves asymptotically: unconditionally stable (orbit converges to a π-fixpoint limit in 𝒯 — a fixpoint approached but, since x is persistent, never reached), Cauchy-convergent (orbit is Cauchy in the topology), and axiom-requiring (neither of the above — requires PA-CoInd for any canonical treatment). This stratification is universal, not CRPT-specific.

**Source:** CRPT; from [`SC-Form` (Pre.8.D1)](RF_Substrate.md#stable-canonical-form-for-persistent-elements).

*Novelty Note.* **Basis (credited):** [`SC-Form` (Pre.8.D1)](RF_Substrate.md#stable-canonical-form-for-persistent-elements). **New:** Persistent elements stratify into three tiers by how their orbit behaves asymptotically: unconditionally stable (orbit converges to a π-fixpoint limit in 𝒯 — a fixpoint approached but, since x is persistent, never reached), Cauchy-convergent (orbit is Cauchy in the topology), and axiom-requiring (neither of the above — requires PA-CoInd for any canonical treatment). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Elements of Pers(π) stratify into exactly three tiers:*

*Tier 1 (Unconditional): x ∈ Pers(π) whose orbit has a π-fixpoint limit in 𝒯
with no further conditions. SC(Π) ⊇ Tier 1. The stable canonical form exists
and equals the topological limit.*

*Tier 2 (Cauchy convergence): x ∈ Pers(π) whose orbit is Cauchy in 𝒯 (for
every ε > 0, ∃N : ∀m, n > N : d_𝒯(π^m(x), π^n(x)) < ε). In complete metric
spaces, SC(Π) ⊇ Tier 1 ∪ Tier 2.*

*Tier 3 (Topological axiom required): x ∈ Pers(π) admitting a stable canonical
form only under additional topological completeness axioms on 𝒯 (e.g., compactness
or completeness of the metric).*

*Elements of Pers(π) that are asymptotically π-periodic — ∃k > 0 :
lim_{n→∞} d_𝒯(π^{n+k}(x), π^n(x)) = 0 but the orbit has no single limit —
are provably outside SC(Π) for any shift-invariant assignment.*

*Proof.*

Tier classification: Tier 1 ⊆ Tier 2 ⊆ Tier 3 by implication strength of
convergence conditions. Tier 3 requires topological axioms not present at R0
level; it is realized in the CRPT substrate by [PA-WN_top (Pre.7.Ax1)](RF_Kernel.md#pa-wn_top--topological-weak-normalisation--asymptotic-convergence).

Asymptotically periodic elements: Let x be asymptotically π-periodic with period k.
Any shift-invariant stable form L must satisfy L = L_∞^π(π^k(x)) = L_∞^π(x) (by
shift-invariance). But the orbit of x approaches a cycle (π^{n+k}(x) → π^n(x)
for all n) rather than a single point: there are k limit points, not one. No
single L exists satisfying both the shift-invariance condition and the convergence
condition. Therefore x ∉ SC(Π). ∎

### CRPT Stability Projection System
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.8.T2 | `CRPT-SC` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Instance theorem: the CRPT persistent canonical form CNF∞_M and the scope conditions SC-1 through SC-4 are the CRPT PS realization of the universal three-tier stratification.

**Source:** CRPT; from [`SC-Strat-U` (Pre.8.T1)](RF_Substrate.md#universal-stability-three-tier-stratification) + [`SC-1` (Hor.3.D2)](RF_Horizon.md#sc-1-ω-limit-bisimulation-fixation).

*Novelty Note.* **Basis (credited):** [`SC-Strat-U` (Pre.8.T1)](RF_Substrate.md#universal-stability-three-tier-stratification) + [`SC-1` (Hor.3.D2)](RF_Horizon.md#sc-1-ω-limit-bisimulation-fixation). **New:** Instance theorem: the CRPT persistent canonical form CNF∞_M and the scope conditions SC-1 through SC-4 are the CRPT PS realization of the universal three-tier stratification. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*CRPT's SC-1 through SC-4 conditions (Hor.3.D2–D5, R2) and the three-tier ∞_M
framework (`3-Tier` Pers.2.D2) are the canonical realization of
[`SC-Strat-U` (Pre.8.T1)](RF_Substrate.md#universal-stability-three-tier-stratification) in the CRPT substrate:*

- *Tier 1 = the unconditional tier (PA-NWF + PA-Bisim only): orbit types AP/EP/P*
- *Tier 2 = the SC-4 tier: CNF∞_M, CPD, and the NWF class partition*
- *Tier 3 = the PA-WN_top tier (Pre.7.Ax1): topological limit classification*

*CNF∞_M (`CNF∞-Def` Hor.3.D6, R2) is the CRPT stable canonical form for Tier 1
and Tier 2 elements. [`SC-Imp` (Pers.3.T1)](RF_Persistence.md#single-class-impossibility) is the projection system of the
asymptotically periodic impossibility result.*

*Cross-reference: SC-1 (Hor.3.D2, R2); SC-2 (Hor.3.D3, R2); SC-3 (Hor.3.D4, R2);
SC-4 (Hor.3.D5, R2); CNF∞_M (Hor.3.D6, R2); three-tier framework (Pers.2.D2);
SC-Imp (Pers.3.T1).*

*Proof.* Instantiate the universal stratification [`SC-Strat-U` (Pre.8.T1)](RF_Substrate.md#universal-stability-three-tier-stratification) with π := ρ_M. The universal tiers are graded by assumption strength exactly as [`3-Tier` (Pers.2.D2)](RF_Persistence.md#three-tier-_m-analysis-framework) grades the persistent theory: the unconditional tier maps to the orbit-type layer (PA-NWF + PA-Bisim only), the stability-conditional tier maps to the SC-4 layer (CNF∞_M, CPD, the NWF partition), and the topology-conditional tier maps to the PA-WN_top layer (Pre.7.Ax1). The SC-k family ([`SC-k` (Pers.3.D12)](RF_Persistence.md#generalised-hierarchy)) realizes the universal stability conditions, clause for clause. ∎

---

## Sub.9 — Universal Projection Category

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*Projection systems and structure-preserving maps between them form a category.
This section defines the morphism conditions universally and proves category laws.*

### Morphism of Projection Systems
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Pre.9.D1 | `ProjMor` | Φ : Π₁ → Π₂ | **Substrate** | Def-Op | **Reframed** | ≈ |
**Synopsis:** A morphism of projection systems is a function between universes that preserves all four components: the structural relation →_σ (Φ-R), observable equivalence (Φ-≃), the projection map up to ≃ (Φ-π), and the local-axiom profile (Φ-L). These conditions make projection systems into a category where structure-preserving maps are precisely the CRPT homomorphisms of the Algebra layer.

**Source:** Mac Lane [1971] *Categories for the Working Mathematician* §I.1 — morphisms of structured sets, reframed as projection-system morphisms.

*Reframing Note.* **Source form:** morphisms of structured sets (Mac Lane §I.1) — preserve whatever structure is declared. **CRPT form:** the four conditions (Φ-R), (Φ-≃), (Φ-π), (Φ-L). **The delta:** the preserved structure is fixed to exactly the four projection-system components. **Justification:** mathematical — these four are precisely what makes fibers map into fibers, so the morphisms are the fiber-respecting maps.

A *morphism* Φ : Π₁ → Π₂ between projection systems is a function
Φ_𝒰 : 𝒰₁ → 𝒰₂ satisfying:

```
(Φ-R)  Relation preservation:
       x →_{σ₁} y  ⟹  Φ_𝒰(x) →_{σ₂} Φ_𝒰(y)

(Φ-≃)  Equivalence preservation:
       x ≃_{π₁} y  ⟹  Φ_𝒰(x) ≃_{π₂} Φ_𝒰(y)

(Φ-π)  Projection commutativity (up to ≃_{π₂}):
       Φ_𝒰(π₁(x)) = π₂(Φ_𝒰(x))  ∨  Φ_𝒰(π₁(x)) ≃_{π₂} π₂(Φ_𝒰(x))    for all x ∈ 𝒰₁
       — the reflexive closure of ≃_{π₂}.  Since ≃_{π₂} is a PER (reflexive only on
       Conv(π₂), Pre.1.D2), the equality disjunct is what the identity morphism uses and is
       required for id to be a morphism when π₂(Φ_𝒰(x)) is persistent.

(Φ-L)  Local axiom compatibility:
       the local axiom profile of Π₁ pushes forward consistently into
       that of Π₂ (non-contradiction condition)
```

### Universal Projection Category ProjSys
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.9.T1 | `ProjSys-Cat` | **ProjSys** | **Substrate** | Rel-PS | **Reframed** | ≈ |
**Synopsis:** The category ProjSys has projection systems as objects and projection system morphisms as morphisms. ProjSys is the full subcategory of ProjSys whose objects satisfy the PA-* axioms of the Kernel layer. This situates CRPT within the broader landscape of projection-based mathematical structures.

**Source:** Mac Lane [1971] *Categories for the Working Mathematician*; Awodey [2010] *Category Theory* — large-category construction; the morphism conditions (Φ-R), (Φ-≃), (Φ-π), (Φ-L) are CRPT-original.

*Reframing Note.* **Source form:** the standard large-category construction (Mac Lane; Awodey). **CRPT form:** ProjSys, with projection systems as objects and [`ProjMor` (Pre.9.D1)](RF_Substrate.md#morphism-of-projection-systems) morphisms. **The delta:** the morphism class — identity and composition close under the four projection conditions, checked componentwise. **Justification:** mathematical — the construction transports verbatim once the morphism class is fixed; the choice of class is the CRPT content.

*Projection systems with morphisms satisfying (Φ-R), (Φ-≃), (Φ-π), (Φ-L)
form a (possibly large) category* **ProjSys** *with:*

- *Identity: id_Π := id_{𝒰}; (Φ-R) and (Φ-≃) hold trivially, and (Φ-π) holds by its
  equality disjunct (id(π(x)) = π(id(x)) literally).*
- *Composition: (Ψ ∘ Φ)_𝒰 := Ψ_𝒰 ∘ Φ_𝒰, closed under all four conditions.*
- *Category laws: unitality and associativity hold by those of function composition.*

*Proof.* (Φ-R) is closed under composition (standard). (Φ-≃): if x ≃_{π₁} y
then Φ_𝒰(x) ≃_{π₂} Φ_𝒰(y) by Φ, and Ψ_𝒰(Φ_𝒰(x)) ≃_{π₃} Ψ_𝒰(Φ_𝒰(y)) by Ψ.
(Φ-π): the reflexive closure is closed under Ψ_𝒰 (the equality disjunct by congruence, the
≃ disjunct by Ψ's (Φ-≃)) and is transitive, so
Ψ_𝒰(Φ_𝒰(π₁(x))) (= or ≃_{π₃}) Ψ_𝒰(π₂(Φ_𝒰(x))) (= or ≃_{π₃}) π₃(Ψ_𝒰(Φ_𝒰(x))).
(Φ-L): non-contradiction pushes forward under composition by transitivity.
Category laws are inherited from function composition. ∎

### CRPT ProjSys Realization
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.9.T2 | `PS-DefCat` |  | **Substrate** | Def-PS | **Novel** | ∅ |
**Synopsis:** This theorem formally establishes ProjSys as a full subcategory of ProjSys: every projection system is a projection system, and every CRPT homomorphism is a projection system morphism. The CRPT category inherits the categorical structure of ProjSys.

**Source:** CRPT; from [`ProjSys-Cat` (Pre.9.T1)](RF_Substrate.md#universal-projection-category-projsys) + [`ProjMor` (Pre.9.D1)](RF_Substrate.md#morphism-of-projection-systems); the PS-level category is presented at [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) with [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂).

*Novelty Note.* **Basis (credited):** [`ProjSys-Cat` (Pre.9.T1)](RF_Substrate.md#universal-projection-category-projsys) + [`ProjMor` (Pre.9.D1)](RF_Substrate.md#morphism-of-projection-systems) + [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂). **New:** This theorem formally establishes ProjSys as a full subcategory of ProjSys: every projection system is a projection system, and every CRPT homomorphism is a projection system morphism. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*ProjSys (`ProjSys-Cat` Alg.2.T1) is the full subcategory of* **ProjSys** *on
projection systems satisfying the CRPT substrate ([`Sub` (Pre.1.D1)](RF_Kernel.md#substrate)) with the PA-* system (Ker.2, Ker.3, Sub.7) and
structural conditions C1, C2, C3 (Pre.8.D1). The projection system homomorphism
conditions Φ_R, Φ_E, Φ_ρ, Φ_LA (`PM-Def` Alg.2.D1) are the CRPT specialization
of (Φ-R), (Φ-≃), (Φ-π), (Φ-L) above.*

*Cross-reference: Hom (Alg.2.D1); ProjSys-Cat (Alg.2.T1); Cat-Eq (Alg.3.T3).*

*Proof.* Objects: every projection system is a projection system with π := ρ_M ([`CRPT-Fiber` (Pre.1.T3)](RF_Substrate.md#crpt-fiber-projection-system)), so the objects of ProjSys form a subclass of ProjSys-objects. Morphisms: the four homomorphism conditions of [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) are the projection systems of (Φ-R), (Φ-≃), (Φ-π), (Φ-L) of [`ProjMor` (Pre.9.D1)](RF_Substrate.md#morphism-of-projection-systems). Fullness: a ProjSys-morphism between projection systems satisfies exactly those four conditions, hence is already a CRPT homomorphism — no morphisms are missing. Composition and identities coincide with the categorical structure verified at [`Cat-Laws` (Alg.5.T2)](RF_Algebra.md#category-laws). ∎

---

## Sub.10 — Self-Application and Meta-Consistency

*\[Layer: Substrate | Status: Motivating preamble — no formal construct status\]*

*The universal HOA applies to itself. This section proves that the self-application
terminates without regress, identifies the fixed point of the meta-classification,
and establishes the universal orbit non-invariance result needed by any HOA
implementation. **Scope division:** this section owns the **universal-level
template** of self-consistency (Π applied to CRPT's own R0 structure); the
tower-level certificate — the reification fractal as a projection system — is Loop.5, anchored on
[`CRPT-Self-Cons` (Pre.10.T2)](RF_Substrate.md#crpt-self-consistency).*

### Meta-HOA Self-Consistency
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.10.T1 | `HOA-Self-Cons` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** When the CRPT classification machinery (the HOA — the Horizon-Observer Architecture) is applied to the collection of all R0 constructs as elements of a projection system, it terminates. The unique fixed point is Pre.1.D1 (the projection system definition itself), classified as Class E. This foreshadows the full self-application proved in the Loop layer.

**Source:** CRPT; from [`ProjSys-Cat` (Pre.9.T1)](RF_Substrate.md#universal-projection-category-projsys) + [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem).

*Novelty Note.* **Basis (credited):** [`ProjSys-Cat` (Pre.9.T1)](RF_Substrate.md#universal-projection-category-projsys) + [`Bool-Strat` (Pre.4.T1)](RF_Substrate.md#boolean-stratification-theorem). **New:** When the CRPT classification machinery (the HOA — the Horizon-Observer Architecture) is applied to the collection of all R0 constructs as elements of a projection system, it terminates. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The Universal HOA (Sub.1–Sub.9), treated as a projection system Π_{HOA} over the
universe 𝒰_{HOA} of HOA-type documents with dependency projection π_{HOA}
("X depends on Y" as the →_{ρ_{HOA}} relation), satisfies:*

```
Conv(π_{HOA}) = 𝒰_{HOA}           [all HOA content has finite dependency chains]
Fix(π_{HOA})  = { Pre.1.D1 }       [projection systems (Sub.1) have no HOA-
                                    internal dependencies]
```

*Pre.1.D1 (Projection System definition) is Class E of its own HOA: a fixpoint
with H_S = ⊤ (many constructs depend on it) and H_I = ⊥ (those constructs are
distinguishable by their structural roles: Sub.2 through Sub.10 are observationally
distinct modules).*

*Proof.* Every HOA construct has a finite dependency chain ending at Pre.1.D1
(projection systems are the base concept). So Conv(π_{HOA}) = 𝒰_{HOA} and
Fix(π_{HOA}) = {Pre.1.D1}. H_S: |L_{π_{HOA}}(Pre.1.D1)| = |𝒰_{HOA}| > 1 (all
HOA content is in the fiber). H_I = ⊥: each module R0.k has a distinct structural
role (orbit fate vs. horizon predicates vs. stratification vs. …), so their
sig_{π_{HOA}} values differ. No infinite regress: the dependency relation on
𝒰_{HOA} is well-founded (no circular definitions in R0). ∎

### CRPT Self-Consistency
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Pre.10.T2 | `CRPT-Self-Cons` |  | **Substrate** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** This theorem confirms that the reification fractal anchor, when treated as a projection system under its own dependency relation, satisfies all R0 projection-system axioms and has the level-index function as its rank. The self-application of the Loop layer follows directly.

**Source:** CRPT; from [`HOA-Self-Cons` (Pre.10.T1)](RF_Substrate.md#meta-hoa-self-consistency).

*Novelty Note.* **Basis (credited):** [`HOA-Self-Cons` (Pre.10.T1)](RF_Substrate.md#meta-hoa-self-consistency). **New:** This theorem confirms that the reification fractal anchor, when treated as a projection system under its own dependency relation, satisfies all R0 projection-system axioms and has the level-index function as its rank. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The CRPT anchor, treated as the self-projection-system 𝒰_{CRPT} with dependency relation
→_{ρ_{CRPT}}, satisfies:*

```
Conv(ρ_{CRPT}) = 𝒰_{CRPT}         [all anchor content has finite dependency chains]
CNF(𝒰_{CRPT}) = Pre.1.D1          [the substrate definition is the canonical form
                                   of the entire anchor]
```

*The level structure R0–R6, Rω is the zonally grouped expression of the rank
function m_{CRPT}(X) := d_{ρ_{CRPT}}(X) (dependency depth from the substrate).
The structure is self-consistent: no level assignment contradicts the HOA applied
to the anchor itself.*

*Proof.* No anchor construct is self-dependent (no circular definitions — verified
level by level: each level k construct depends only on levels < k). Therefore
Conv(ρ_{CRPT}) = 𝒰_{CRPT}. The unique fixpoint (depth 0) is the substrate
definition Pre.1.D1 (Sub.1.1): everything else depends on it and nothing at depth 0
depends on anything else in the anchor. the normal-form fiber (Ker.12.D1) and CFix (Ker.11.D1,
Ker.11) are applied to the self-projection-system by instantiating the universal definitions
of Sub.1 at π := ρ_{CRPT}. ∎

---
