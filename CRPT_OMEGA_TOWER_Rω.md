# Rω — Meta-CRPT: The Theory Applied to Itself

*Purpose.* Apply the full CRPT apparatus — the HOA, the six-class partition, the
ω-tower — to the CRPT anchor itself as an object. This level constitutes the
self-application of the theory: the anchor content, organized by logical dependency,
forms a projection system to which CRPT's own machinery applies.

*Rω → ? transition.* Rω is the terminal level of the anchor. Its output — the
self-consistent self-classification — does not require a further level within CRPT.
Further application would produce a meta-meta-tower, which lies outside the anchor's
scope. The fixed point of this application is established by Rω.5.T1.

*Dependencies.* R0–R6 entirely.

---

## Rω.1 — CRPT as Its Own Projection System

*Purpose.* Self-Substrate and Self-Model Theorem. This section constructs the self-substrate 𝒰_CRPT — the collection of all ω-tower constructs as a CRPT substrate — and proves that it satisfies all CRPT axioms. CRPT is a model of itself. The dependency relation between constructs serves as the reduction relation.*


### Rω.1.D1 — Self-Substrate 𝒰_CRPT with Topology and Bisimilarity

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.1.D1 | `U_CRPT` | 𝒰_CRPT | **Novel** | ∅ |
**Synopsis:** The self-substrate 𝒰_CRPT is the collection of all labeled formal constructs of the CRPT-proper tower (levels R1 through R6) together with the meta-level Rω, viewed as mathematical objects to which CRPT's own machinery is applied. (R0, the Universal Projection Framework that CRPT instantiates, is the external meta-foundation — independent of CRPT — and is not a member of the self-substrate; correspondingly R1.1.D1 is defined from scratch and is the unique dependency root.) The reduction relation →_{ρ_CRPT} is the logical dependency relation: X →_{ρ_CRPT} Y means Y is a direct prerequisite of X. This turns the tower itself into a CRPT substrate.

**Source:** CRPT; from [`Sub` (R1.1.D1)](CRPT_OMEGA_TOWER_R1.md#substrate) applied to the tower's own constructs.

*Novelty Note.* **Basis (credited):** [`Sub` (R1.1.D1)](CRPT_OMEGA_TOWER_R1.md#substrate). **New:** The self-substrate 𝒰_CRPT is the collection of all labeled formal constructs of the CRPT-proper tower (levels R1 through R6) together with the meta-level Rω, viewed as mathematical objects to which CRPT's own machinery is applied. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The *self-substrate* of CRPT is the class:
```
𝒰_CRPT  :=  { all labelled constructs of the anchor: definitions, axioms,
              theorems, lemmas, corollaries, remarks at levels R1–R6 (and Rω) }
```
with relations and topology:
```
→_{ρ_CRPT}  :  X →_{ρ_CRPT} Y  iff  Y is logically required to define or prove X
               (the dependency relation on anchor constructs)

ρ_CRPT(X)  :=  the most primitive construct that X directly depends on
               (the immediate dependency projection)

→_{σ_CRPT}  :  the cross-reference relation (X →_{σ_CRPT} Y iff X cites Y
               without logical dependency — notational or motivational reference)

𝒯_CRPT     :  the discrete topology on 𝒰_CRPT (every subset is open; all elements isolated)
               Justification: 𝒰_CRPT is a finite set of labeled constructs, so all points
               satisfy the T₂ (Hausdorff) separation axiom trivially. The discrete topology
               ensures TopSep(𝒯_CRPT) holds and all continuity requirements are satisfied.

≈_CRPT     :  the bisimilarity relation on →_ρ-orbits defined by the coinductive greatest
               fixed point of the bisimulation functional on (𝒰_CRPT, →_ρ_CRPT).
               Remark: In the dependency (WF) aspect (∞_CRPT^ρ = ∅), every →_ρ-orbit is
               finite, so bisimilarity coincides with equality on fixpoints (R1.1.D1 has singleton
               fiber containing only itself since it depends on nothing); on the structural
               relation →_σ_CRPT it is non-trivial — the persistent self-aspect ∞_CRPT^σ (Rω.1.D2).
```

### Rω.1.T1 — Self-Substrate is a CRPT Instance

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.1.T1 | `Self-Model` | | **Novel** | ∅ |
**Synopsis:** The self-substrate theorem establishes that (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT) is a valid CRPT instance satisfying all the substrate conditions and axiom profiles. CRPT is not merely self-referential in name — it passes its own formal criteria for being a CRPT instance. This is the foundational fact that makes Rω non-trivial.

**Source:** CRPT; from [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity) + [`CRPT-Inst` (R1.5.D4)](CRPT_OMEGA_TOWER_R1.md#crpt-instance).

*Novelty Note.* **Basis (credited):** [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity) + [`CRPT-Inst` (R1.5.D4)](CRPT_OMEGA_TOWER_R1.md#crpt-instance). **New:** The self-substrate theorem establishes that (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT) is a valid CRPT instance satisfying all the substrate conditions and axiom profiles. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*(M_CRPT, ρ_CRPT, C1, C2, PA-*) where M_CRPT := (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT)
satisfies all CRPT substrate axioms and conditions for a genuine CRPT instance.*

**Verification:**

**(1) Substrate axioms (R1.1.D1):** M_CRPT = (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT) is a substrate:
  - 𝒰_CRPT is a non-empty class (all constructs). ✓
  - →_{ρ_CRPT} ⊆ 𝒰_CRPT × 𝒰_CRPT is the dependency relation. ✓
  - →_{σ_CRPT} ⊆ 𝒰_CRPT × 𝒰_CRPT is the cross-reference relation. ✓
  - 𝒯_CRPT is the discrete topology (every subset open). ✓
  - Inclusion: →_{ρ_CRPT} ⊆ →_{σ_CRPT} holds (dependency implies cross- reference). ✓*

**(2) Topology requirements (R1.10.D2, TopSep):** 𝒯_CRPT satisfies T₂ (Hausdorff) directly:
  - For any distinct X, Y ∈ 𝒰_CRPT, both singleton sets {X} and {Y} are open in the discrete
    topology and disjoint. ✓
  - Continuity of ρ_CRPT: For any open U ⊆ Fix(ρ_CRPT), ρ_CRPT^{-1}(U) = U (fixpoints map
    to themselves), which is open (finite union of singletons). ✓*

**(3) Projection operator conditions (R1.8.D1, C1–C2):**

  *C1 (Step-or-Fix):* ∀X ∈ 𝒰_CRPT : (X →_{ρ_CRPT} ρ_CRPT(X)) ∨ (ρ_CRPT(X) = X ∧ NF(X))
    - If X ∉ Fix(ρ_CRPT), then X has immediate dependencies; ρ_CRPT(X) is the most primitive one.
    - By definition of →_{ρ_CRPT}, ρ_CRPT(X) ≠ X, so X →_{ρ_CRPT} ρ_CRPT(X). ✓
    - If X ∈ Fix(ρ_CRPT), then X is R1.1.D1 (has no dependencies), so ρ_CRPT(X) = X = NF(X). ✓

  *C2 (Bisimulation Equivariance):* ∀X, Y ∈ 𝒰_CRPT : X ≈_CRPT Y ⟹ ρ_CRPT(X) ≈_CRPT ρ_CRPT(Y)
    - 𝒰_CRPT is finite (a finite set of labeled constructs). ✓
    - On finite→_ρ structures, bisimilarity ≈_CRPT is computable by partition refinement. ✓
    - ρ_CRPT is a deterministic function (single immediate dependency per construct). ✓
    - For any bisimulation R containing (X, Y): if X →_ρ Z for some Z, then Z is the unique
      →_ρ-successor of X (ρ_CRPT(X)). Similarly for Y → ρ_CRPT(Y). Since (X, Y) ∈ R
      (bisimulation), the forward and backward conditions give (ρ_CRPT(X), ρ_CRPT(Y)) ∈ R_next.
      By coinduction over all bisimulations, X ≈_CRPT Y ⟹ ρ_CRPT(X) ≈_CRPT ρ_CRPT(Y). ✓*

**(4) PA-* axioms (R1.2 and R1.9):**

  *PA-WN (convergent aspect):* Every orbit from X reaches Fix(ρ_CRPT) = {R1.1.D1} in finite steps.
    - 𝒰_CRPT is finite. The dependency relation→_{ρ_CRPT} is well-founded (no cycles by
      level-number enforcement: Lk.* constructs depend only on Lj.* with j < k). ✓
    - Weak normalisation holds: all elements have terminating ρ_CRPT-orbits. ✓

  *PA-Conf (confluence):* All →_{ρ_CRPT}-paths from the same X converge.
    - ρ_CRPT is a deterministic function (each construct has a unique most primitive dependency). ✓
    - No branching: every element has at most one →_{ρ_CRPT}-successor (ρ_CRPT(X)). ✓
    - All paths coincide (diamond property trivially holds). ✓

  *PA-FixNF:* ρ_CRPT(X) = X ⟺ NF(X).  By definition of →_{ρ_CRPT} and NF (normal form = no outgoing edges). ✓

  *PA-Bisim:* Bisimilar structures in finite →_ρ systems have identical orbits (w.f.). ✓

  *PA-CoInd (coinduction):* Park's Lemma applies to ℘(𝒰_CRPT) with monotone operators. ✓

  *PA-Prod (productivity):* On finite 𝒰_CRPT, all non-fixpoint elements produce observable content
    (vacuous on the dependency aspect ∞_CRPT^ρ = ∅; non-vacuous on the structural dual ∞_CRPT^σ ≠ ∅, governed coinductively — Self-Mixed, Rω.1.T2). ✓

  *PA-NWF:* On the dependency reading ∞_{CRPT}^ρ = ∅ (every element reaches Fix(ρ_CRPT) finitely); on the structural relation →_σ_CRPT, ∞_{CRPT}^σ ≠ ∅, so PA-NWF holds **non-vacuously** — the self-model is Mixed, not pure-WF (Self-Mixed, Rω.1.T2). ✓*

**(5) Aspect partition (dependency reading):** ↓_{CRPT}^ρ = 𝒰_CRPT (all elements convergent under ρ_CRPT); ∞_{CRPT}^ρ = ∅ (no persistent). Under the dependency projection the Self-Model is a **pure WF** instance (`Pure-WF` profile, R1.2); the dual structural reading →_σ_CRPT makes the full self-model **Mixed** ([`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed)). ✓

*Proof completion.* All claims are verified above. M_CRPT is a genuine CRPT instance satisfying
the substrate definition (R1.1.D1), all projection operator conditions (C1–C2), the topological
requirements (TopSep on 𝒯_CRPT), and all axioms in the pure WF profile **of the dependency reading**. The aspect verdict of clause (5) is the dependency aspect ∞_CRPT^ρ = ∅; the dual structural aspect is established next, giving the full Mixed profile ([`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed)). ∎

### Rω.1.D2 — The Structural (Persistent) Self-Aspect
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.1.D2 | `Self-Inf` | ∞_CRPT^σ | **Novel** | ∅ |
**Synopsis:** The self-substrate carries a second projection dual to the dependency projection ρ_CRPT: the **structural relation →_σ_CRPT** (cross-reference, [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity)). Unlike →_ρ_CRPT, the structural relation is **non-well-founded** — forward references and mutual citations form cycles. Its persistent aspect ∞_CRPT^σ := νT_pers(𝒰_CRPT, →_σ_CRPT) — the constructs admitting an infinite σ-walk — is therefore **non-empty**, with its recurrent heart the σ-strongly-connected core (the non-wandering set, the asymptotic destinations in the sense of `CPer`). The convergent aspect ↓_CRPT^σ is the σ-well-founded complement (every citation-chain terminates — chiefly the R0 universal layer and the σ-sinks).

**Source:** CRPT; from [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity) + [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification) + [`Asp-FP` (R3.4.T1)](CRPT_OMEGA_TOWER_R3.md#aspects-as-leastgreatest-fixpoints).

*Novelty Note.* **Basis (credited):** [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity) (which already carries →_σ_CRPT and ≈_CRPT = νB) + [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification) + the ν-characterization [`Asp-FP` (R3.4.T1)](CRPT_OMEGA_TOWER_R3.md#aspects-as-leastgreatest-fixpoints). **New:** reading the self-substrate's structural relation as a projection and identifying its non-empty persistent aspect ∞_CRPT^σ (the σ-recurrent core). **Why it does not follow:** U_CRPT defines →_σ_CRPT but the existing self-model studies only ρ_CRPT; that the structural reading is non-well-founded, and what its persistent aspect is, is established here — completing the finer organization that [`SelfCons-NotGen` (Rω.5.R1)](CRPT_OMEGA_TOWER_Rω.md#self-consistency-not-generativity) deferred as living "beyond ρ_CRPT."

That →_σ_CRPT is non-well-founded is a fact of the document, computed by the census exactly as the sectioning is ([`Sect-Census` (Rω.8.R1)](CRPT_OMEGA_TOWER_Rω.md#the-census-discipline)): the σ-recurrent core is the union of the non-trivial strongly-connected components of the citation graph, and ∞_CRPT^σ is the set of constructs that σ-reach it. The recurrent core is the **CPer destination set**; the transient constructs that flow into it form its basin (the dynamical recurrence picture of [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt), crediting Birkhoff recurrence). **Honest scope:** no directional gateway claim (`Asp-Conn`) is asserted for the self-model — any σ-construct citing into ∞_CRPT^σ is itself in ∞_CRPT^σ, so ↓_CRPT^σ and ∞_CRPT^σ do not meet by ↓→∞ edges; only the recurrent/transient structure within ∞_CRPT^σ is claimed.

### Rω.1.T2 — The Faithful Self-Model is Mixed
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.1.T2 | `Self-Mixed` | | **Novel** | ∅ |
**Synopsis:** The faithful self-model is a genuine **Mixed-profile** CRPT instance, exhibiting its **dual aspects** — not a degenerate pure-WF one. The two aspects are the two **HV-dual readings of one self-projection** ([`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt)): the dependency projection ρ_CRPT is the **vertical / observable / WF** axis (↓_CRPT^ρ = 𝒰_CRPT, ∞_CRPT^ρ = ∅ — [`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded), scoped to this reading), and the structural relation →_σ_CRPT is the **horizontal / structural / NWF** axis (∞_CRPT^σ ≠ ∅ — [`Self-Inf` (Rω.1.D2)](CRPT_OMEGA_TOWER_Rω.md#rω1d2--the-structural-persistent-self-aspect)). The two canonicalization modes match ([`Mode` (R1.4.D1)](CRPT_OMEGA_TOWER_R1.md#aspects-and-canonicalization-modes)): the dependency aspect canonicalizes by **recurrence** (finitary termination at R1.1.D1), the structural aspect by **convergence** (the coinductive ≈_CRPT = νB reading).

**Source:** CRPT; from [`Self-Inf` (Rω.1.D2)](CRPT_OMEGA_TOWER_Rω.md#rω1d2--the-structural-persistent-self-aspect) + [`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded) + [`HV-Dual-Static` (R0.6.T1)](CRPT_OMEGA_TOWER_R0.md#static-horizontal-vertical-duality) + [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt).

*Novelty Note.* **Basis (credited):** [`Self-Inf` (Rω.1.D2)](CRPT_OMEGA_TOWER_Rω.md#rω1d2--the-structural-persistent-self-aspect) + [`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded) + [`HV-Dual-Static` (R0.6.T1)](CRPT_OMEGA_TOWER_R0.md#static-horizontal-vertical-duality) + [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt). **New:** the self-model is Mixed, its two aspects being the HV-dual ρ/σ readings of one self-projection; the pure-WF verdict is scoped to the dependency face. **Why it does not follow:** CRPT-WF establishes only the dependency face and Self-Inf only the structural face; combining them into the **dual-aspect** self-model, and identifying the two as the HV-dual axes, is the contribution.

*Proof.* ρ_CRPT is acyclic ([`CRPT-Acyclic` (Rω.7.L1)](CRPT_OMEGA_TOWER_Rω.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic)) and 𝒰_CRPT finite, so every ρ-orbit reaches Fix(ρ_CRPT) = {R1.1.D1}: ↓_CRPT^ρ = 𝒰_CRPT, ∞_CRPT^ρ = ∅ ([`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded)). The structural relation →_σ_CRPT contains cycles, so ∞_CRPT^σ = νT_pers(→_σ_CRPT) ≠ ∅ ([`Self-Inf` (Rω.1.D2)](CRPT_OMEGA_TOWER_Rω.md#rω1d2--the-structural-persistent-self-aspect)). By [`HV-Dual-Static` (R0.6.T1)](CRPT_OMEGA_TOWER_R0.md#static-horizontal-vertical-duality), →_ρ is the vertical/observable axis and →_σ the horizontal/structural axis of one substrate; the two are relations on the single 𝒰_CRPT. Hence M_CRPT realizes the **WF–NWF duality** — pure-WF under ρ, NWF under σ — and is Mixed. The earlier "pure WF" verdict (Rω.1.T1 (5), CRPT-WF) is precisely the ρ-reading: preserved and scoped, not retracted. ∎

*Consequence.* This settles, natively and in the affirmative, whether CRPT's self-model is a genuine model of CRPT-the-theory: it is — a Mixed instance realizing **its own WF–NWF duality**: the convergent self-reduction and its non-well-founded structural dual.

### Rω.1.T3 — Inf-Dual at the Self Level
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.1.T3 | `Self-InfDual` | | **Derived** | ≅∘ |
**Synopsis:** The self-model's two aspects are the two ends of the tower's own WF–NWF duality. By [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality), horizontal infinity at level n is vertical infinity at level n+1: the structural (σ-horizontal) NWF aspect of the self-model is carried, under one reification step, to the vertical NWF of the meta-tower ([`Tower-of-Towers` (Rω.4.T1)](CRPT_OMEGA_TOWER_Rω.md#rω4t1--tower-of-towers-structure), [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point)). Thus the dependency-WF face and the structural-NWF face are unified by the reification ascent, and the self-model instantiates [`WF-NWF-Dual` (R2.3.T9)](CRPT_OMEGA_TOWER_R2.md#wfnwf-canonical-form-duality) at π := ρ_CRPT with its σ-dual.

**Source:** CRPT; from [`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed) + [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality) + [`Imp-Reify` (Rω.9.T2)](CRPT_OMEGA_TOWER_Rω.md#import-reify-naturality).

*Derivation:* composed from [`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed) + [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality) + [`Imp-Reify` (Rω.9.T2)](CRPT_OMEGA_TOWER_Rω.md#import-reify-naturality) + [`Tower-of-Towers` (Rω.4.T1)](CRPT_OMEGA_TOWER_Rω.md#rω4t1--tower-of-towers-structure); no content beyond the composition.

*Proof.* By [`Imp-Reify` (Rω.9.T2)](CRPT_OMEGA_TOWER_Rω.md#import-reify-naturality), reification carries the structural fixpoints (the σ-recurrent primitives) to the atoms of the reified self-instance — horizontal structure at level n becomes vertical (ρ-fixpoint) structure at level n+1. This is exactly the identity of [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality). The meta-tower ([`Tower-of-Towers` (Rω.4.T1)](CRPT_OMEGA_TOWER_Rω.md#rω4t1--tower-of-towers-structure)) is the iterated reification ascent, so the σ-NWF aspect ∞_CRPT^σ of the self-model is realized as the vertical NWF of the next tower level. Hence the two faces of [`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed) are the two ends of [`WF-NWF-Dual` (R2.3.T9)](CRPT_OMEGA_TOWER_R2.md#wfnwf-canonical-form-duality) at the self level. ∎

---

## Rω.2 — Self-Horizon Classification

*Purpose.* Self-Horizon Classification. This section applies the six-class partition to the self-substrate, assigning each anchor construct to its class (A–E). The substrate definition R1.1.D1 is Class E (unique fixed point with siblings); all other constructs are classified by their dependency depth and sibling structure.*


### Rω.2.T1 — Self-Horizon Classification of the Anchor

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.2.T1 | `Self-Horiz` | | **Novel** | ∅ |
**Synopsis:** The Self-Horizon Classification assigns each anchor construct X ∈ 𝒰_CRPT to its six-class partition class under the self-substrate. The substrate definition R1.1.D1 is Class E (it is a fixed point of the dependency relation with multiple constructs depending on it). All other constructs are Class A (no siblings, not at the boundary) or Class D (no siblings, at the boundary layer — one dependency step from R1.1.D1).

**Source:** CRPT; from [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity) + [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Novelty Note.* **Basis (credited):** [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity) + [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification). **New:** The Self-Horizon Classification assigns each anchor construct X ∈ 𝒰_CRPT to its six-class partition class under the self-substrate. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The HOA applied to 𝒰_CRPT via ρ_CRPT yields the following classification:*

```
Level       Rank m_CRPT(X)    Class    Interpretation
────────    ──────────────    ─────    ────────────────────────────────────
R0          ∞ / pre-0         —        Meta-framework: precedes CRPT's own HOA
R1.1.D1     0                 E        Unique fixpoint of ρ_CRPT; H_S = ⊤
                                        (many constructs depend on it); H_I = ⊥
                                        (those constructs are distinguishable)
R1 rest     1                 B        Depth-1 non-fixpoints; distinguishable by
                                        structural role (axiom vs. definition)
R1          2–3               B        Depth-2–3; distinguishable by function
R2          3–4               B        Depth-3–4; fiber/horizon machinery
R3          5                 B        Depth-5; classification output
R4          5–6               B        Depth-5–6; observer/perturbation tools
R5          7–8               B        Depth-7–8; formal model theory
R6          8–9               B        Depth-8–9; orbit theory
R6          8+                B        Depth 8+; categorical and tower
Rω          ∞ / self          —        Self-referential: applies HOA to 𝒰_CRPT
```

*Every level except R0 and Rω classifies as Class B: non-fixpoint, H_S = ⊤
(multiple constructs per level projecting to the same dependency points),
H_I = ⊥ (all constructs are distinguishable by their structural roles and
depth values). R1.1.D1 is Class E: the unique fixpoint with non-trivial fiber.*

*Proof.* Apply the HOA (`Bool-Pred` R2.2.D2; `6-Part` R2.2.T1) with
π := ρ_CRPT:

- **Fix(ρ_CRPT) = {R1.1.D1}:** The substrate definition is the unique construct
  with no outgoing dependencies (ρ_CRPT(R1.1.D1) = R1.1.D1). Therefore it is the
  unique fixpoint.

  *Fiber analysis:* NFC_{ρ_CRPT}(R1.1.D1) = {R1.1.D1} (a fixpoint's fiber under
  CFix(ρ_CRPT) contains only itself). The fiber is a singleton.

  *H_S determination:* H_S(R1.1.D1) = ⊤ iff |ρ_CRPT^{-1}(R1.1.D1) \ {R1.1.D1}| ≥ 1,
  i.e., iff there exists at least one non-fixpoint construct whose immediate
  dependency is R1.1.D1. Every depth-1 construct (R1 rest: axioms, substrate
  conditions) has ρ_CRPT(X) = R1.1.D1 directly. So the preimage
  ρ_CRPT^{-1}(R1.1.D1) contains all depth-1 elements — the structural axioms
  PA-WN, PA-Conf, PA-FixNF, PA-Bisim, PA-CoInd, PA-Prod, PA-NWF and the axiom
  system definitions. Therefore H_S(R1.1.D1) = ⊤. ✓

  *H_I determination:* H_I(R1.1.D1) = ⊤ iff the kernel ker(ρ_CRPT, R1.1.D1) is
  sig_{ρ_CRPT}-uniform, i.e., iff all elements X with ρ_CRPT(X) = R1.1.D1 share
  the same orbit signature sig_{ρ_CRPT}(X). The depth-1 elements have different
  orbit signatures: PA-WN (Class B, H_S = ⊤ at the level of its own fiber) differs
  in sig from PA-NWF (Class B, NWF aspect-enabling axiom) in H_S value since the
  fibers of those axioms have different ramification structures. Therefore the
  kernel is not sig_{ρ_CRPT}-uniform: H_I(R1.1.D1) = ⊥. ✓

  *Class determination:* x = R1.1.D1 ∈ Fix(ρ_CRPT), H_S = ⊤, H_I = ⊥. By
  [`Bool-Pred` (R2.2.D2)](CRPT_OMEGA_TOWER_R2.md#independent-boolean-predicates): this is **Class E**. ✓

- **All other x ∈ 𝒰_CRPT:** x ∉ Fix(ρ_CRPT) (no other construct has no
  dependencies). Every non-substrate construct has at least one dependency, and
  ρ_CRPT(x) ≠ x.

  *H_S:* For any non-fixpoint x at level Lk (k ≥ 1), the fiber
  NFC_{ρ_CRPT}(CFix(ρ_CRPT)(x)) contains all constructs that share the same
  canonical dependency root. Since every level Lk has multiple constructs mapping
  to the same dependency points (e.g., multiple theorems at R1 all depend on the
  projection operator R1.8.D1), the fiber is non-singleton: H_S(x) = ⊤. ✓

  *H_I:* Constructs at the same level are distinguishable by their structural role
  (definition vs. theorem vs. axiom) and by d_{ρ_CRPT} values (constructs at the
  same depth that depend on different sub-dependencies have different sig_{ρ_CRPT}
  values). The kernel ker(ρ_CRPT, ρ_CRPT(x)) is not sig_{ρ_CRPT}-uniform in
  general: H_I(x) = ⊥. ✓

  *Class:* x ∉ Fix(ρ_CRPT), H_S = ⊤, H_I = ⊥. By [`Bool-Pred` (R2.2.D2)](CRPT_OMEGA_TOWER_R2.md#independent-boolean-predicates):
  **Class B**. ✓ ∎

---

## Rω.3 — Rank Ordering m_CRPT

*Purpose.* Rank Ordering of Anchor Constructs. This section defines m_CRPT(X) — the rank of a construct X in the self-substrate — as its tower-level index (1 for R1, 2 for R1, …, 8 for R6, ω for Rω; R0 is the external meta-foundation and is not ranked). This rank extends the derivation height derivation height to the self-substrate and confirms that the self-substrate is well-founded.*


### Rω.3.D1 — Rank Function m_CRPT

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.3.D1 | `m_CRPT` | m_CRPT(X) | **Novel** | ∅ |
**Synopsis:** The rank function m_CRPT(X) = k when X is a construct in level Lk (m_CRPT(X) ∈ {0, 1, ..., 8, ω}). This is the derivation height of X in the self-substrate: it counts how many dependency steps are needed to reach R1.1.D1 from X. Level indices directly encode derivation heights in the self-application.

**Source:** CRPT; from `d_M` (derivation height, R1.10.D2) + [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity). **New:** The rank function m_CRPT(X) = k when X is a construct in level Lk (m_CRPT(X) ∈ {0, 1, ..., 8, ω}). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

```
m_CRPT(X)  :=  d_{ρ_CRPT}(X)  =  min{ n ∈ ℕ | ρ_CRPT^n(X) = R1.1.D1 }
```
The *CRPT rank* of construct X is its dependency depth from the substrate
definition. The level structure R0–R6, Rω is the zonally grouped expression
of m_CRPT: each level Lk groups all constructs X with m_CRPT(X) in the
corresponding range of the rank order.

---

## Rω.4 — Tower of Towers

*Purpose.* Tower of Towers. This section proves that applying the Reification construction to the self-substrate produces a tower whose levels are themselves towers — a tower of towers. This is the maximal self-referential structure CRPT generates before closing at the fixed point of Rω.5.*


### Rω.4.T1 — Tower of Towers Structure

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.4.T1 | `Tower-of-Towers` | | **Novel** | ∅ |
**Synopsis:** The Tower of Towers theorem: applying the Reification construction to the self-substrate 𝒰_CRPT produces a tower Reify(Self_CRPT), Reify²(Self_CRPT), ... whose levels are themselves isomorphic to towers of CRPT instances. The self-application produces the most complex object the CRPT tower construction can generate — a tower whose elements are themselves towers.

**Source:** CRPT; from [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity). **New:** The Tower of Towers theorem: applying the Reification construction to the self-substrate 𝒰_CRPT produces a tower Reify(Self_CRPT), Reify²(Self_CRPT), . **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The ω-tower Tower(M) (`Tower` R6.7.D1) applied to the self-substrate
M := Self_CRPT (𝒰_CRPT with ρ_CRPT) produces a tower-of-towers structure:*
```
Tower(Self_CRPT)  =  (Self_CRPT, Reify(Self_CRPT), Reify²(Self_CRPT), …)
```
*At each level n, the atoms of Reify^n(Self_CRPT) are the fiber-equivalence classes
of Reify^{n−1}(Self_CRPT) — i.e., the equivalence classes of anchor constructs
under the n-fold iterated ρ_CRPT-quotient.*

*The tower is well-founded in the upward direction (each reification is a legitimate CRPT
instance by [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible)). The base level Self_CRPT is itself a
WF instance (∞_{Self_CRPT} = ∅) so all levels of Tower(Self_CRPT) are WF CRPT instances.*

*Proof.* [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible) applies at each level. WF-ness propagates:
if Mₙ is WF (∞_{Mₙ} = ∅) then Reify(Mₙ) has no persistent elements (all words in
FMA(Q_{Mₙ}) reach an atomic fixpoint q ∈ Q_{Mₙ} in |w|−1 steps). ∎

---

## Rω.5 — Fixed Point of the Meta-Tower

*Purpose.* Self-Consistency Fixed Point. This section proves the culminating theorem: the level structure of the ω-tower is the unique fixed point of the meta-HOA operation. Applying CRPT's classification machinery to 𝒰_CRPT recovers the ω-tower structure exactly. The theory closes without regress. **Scope division:** this section is the canonical home of the **tower-level self-conformance certificate**, anchored on the universal template of R0.10 ([`CRPT-Self-Cons` (R0.10.T2)](CRPT_OMEGA_TOWER_R0.md#crpt-self-consistency)).*


### Rω.5.T1 — Self-Consistency Fixed Point

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.5.T1 | `Self-FP` | | **Novel** | ∅ |
**Synopsis:** The Self-Consistency Fixed Point theorem: the level structure of the ω-tower is the unique fixed point of the meta-HOA operation. CRPT applied to its own constructs recovers exactly those constructs in exactly their existing arrangement.

**Source:** CRPT; closes [`CRPT-Self-Cons` (R0.10.T2)](CRPT_OMEGA_TOWER_R0.md#crpt-self-consistency); from [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance) + [`m_CRPT` (Rω.3.D1)](CRPT_OMEGA_TOWER_Rω.md#rω3d1--rank-function-m_crpt).

*Novelty Note.* **Basis (credited):** [`CRPT-Self-Cons` (R0.10.T2)](CRPT_OMEGA_TOWER_R0.md#crpt-self-consistency) + [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance) + [`m_CRPT` (Rω.3.D1)](CRPT_OMEGA_TOWER_Rω.md#rω3d1--rank-function-m_crpt). **New:** The Self-Consistency Fixed Point theorem: the level structure of the ω-tower is the unique fixed point of the meta-HOA operation. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The CRPT anchor, organized by the level structure R0–R6, Rω, is the unique
fixed point of the operation: "apply CRPT's HOA to CRPT's own content and
reorganize by the resulting rank ordering." Specifically:*

*1. The rank ordering m_CRPT(X) produced by [`Self-Horiz` (Rω.2.T1)](CRPT_OMEGA_TOWER_Rω.md#rω2t1--self-horizon-classification-of-the-anchor) induces exactly
the level structure R0–R6, Rω of the anchor.*

*2. Applying CRPT's HOA to the level-structured anchor produces the same rank
ordering m_CRPT: no further restructuring is required.*

*3. The unique fixpoint of the meta-projection is R1.1.D1 (the substrate definition),
which is Class E of the anchor's own HOA.*

*Proof.*

**(1)** m_CRPT(X) = k iff X is at level Lk: this is the definition of the level
structure as the rank-grouped presentation of 𝒰_CRPT. The grouping is exact: every
construct in Lk has m_CRPT(X) in the Lk-range by construction, and every construct
with that rank is in Lk by the dependency enforcement (Lk.* constructs depend only
on Lj.* with j < k, as verified in `Self-Model` Rω.1.T1 clause (4), PA-WN step). ✓

**(2)** The HOA applied to the level-structured anchor gives the same classification
as [`Self-Horiz` (Rω.2.T1)](CRPT_OMEGA_TOWER_Rω.md#rω2t1--self-horizon-classification-of-the-anchor): Class B for all non-substrate constructs, Class E for
R1.1.D1. The level-grouping is purely presentational — it does not alter the
dependency relation ρ_CRPT, the fixpoint set Fix(ρ_CRPT), or the fiber structure.
Therefore re-applying the HOA to the grouped presentation gives an identical output
to applying it to the raw 𝒰_CRPT. ✓

**(3) Uniqueness of the fixed point.**

*Existence:* R1.1.D1 is Class E (proved in Rω.2.T1) and is stable: under any
re-application of the HOA to 𝒰_CRPT, R1.1.D1 is still the unique element with
ρ_CRPT(R1.1.D1) = R1.1.D1 (it has no dependencies — this is structural, not
contingent on organization). Fix(ρ_CRPT) = {R1.1.D1} is therefore invariant across
all re-applications. The Class E designation is consequently stable. ✓

*Uniqueness:* Suppose some other construct Y ≠ R1.1.D1 were Class E. Then Y would
need to be:
  (a) In Fix(ρ_CRPT) — i.e., ρ_CRPT(Y) = Y, meaning Y has no logical dependencies.
  (b) With H_S(Y) = ⊤ — i.e., the preimage ρ_CRPT^{-1}(Y) \ {Y} is non-empty.

But condition (a) requires that Y depends on nothing in 𝒰_CRPT. The only content
that depends on nothing is the substrate definition itself (R1.1.D1): all axioms
depend on the substrate, all theorems depend on definitions and axioms, and so on.
No other construct satisfies (a). Therefore no Y ≠ R1.1.D1 can be Class E, and
the Class E fixed point is unique. ✓

*Stability under re-application:* Let HOA_n denote the n-th re-application of the
HOA to (𝒰_CRPT, ρ_CRPT). Since Fix(ρ_CRPT) = {R1.1.D1} is invariant (it depends
only on ρ_CRPT, not on the HOA output), HOA_n produces Class E at R1.1.D1 and
Class B elsewhere for all n ∈ ℕ. The sequence HOA_n is eventually constant from
n = 1 (it is constant from the first application). The fixed point of the operation
"apply HOA and reorganize" is the level structure itself, with R1.1.D1 as its
unique Class E element. ✓

By [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification) instantiated at π := ρ_CRPT, the Class E assignment
of R1.1.D1 is the correct output. The fixed point is unique and stable. ∎

### Self-Consistency, Not Generativity

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.5.R1 | `SelfCons-NotGen` | | **Novel** | ∅ |
**Synopsis:** Rω is a self-consistency certificate, not a generative decomposition: the forward dependency projection ρ_CRPT collapses every construct to the single root R1.1.D1, so the **dependency** self-application reveals no structure finer than the rank strata. The finer organization lives in the **structural** direction →_σ_CRPT, made explicit as the persistent dual aspect in [`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed).

**Source:** CRPT; from [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point) + [`Rω-FixedPt-Unique` (Rω.7.T2)](CRPT_OMEGA_TOWER_Rω.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-Horiz` (Rω.2.T1)](CRPT_OMEGA_TOWER_Rω.md#rω2t1--self-horizon-classification-of-the-anchor).

*Novelty Note.* **Basis (credited):** [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point) + [`Rω-FixedPt-Unique` (Rω.7.T2)](CRPT_OMEGA_TOWER_Rω.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-Horiz` (Rω.2.T1)](CRPT_OMEGA_TOWER_Rω.md#rω2t1--self-horizon-classification-of-the-anchor). **New:** Rω is a self-consistency certificate, not a generative decomposition: the forward dependency projection ρ_CRPT collapses every construct to the single root R1.1.D1, so the self-application reveals no structure finer than the rank strata. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point) certifies that the tower is its own fixed point under self-application — a **self-consistency** result. It is not a generative decomposition: the forward dependency projection ρ_CRPT collapses every construct to the single root R1.1.D1 ([`Rω-FixedPt-Unique` (Rω.7.T2)](CRPT_OMEGA_TOWER_Rω.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point)), so the **dependency** self-application reveals no internal structure finer than the rank strata, and the resulting ρ-classification is flat (one Class E sink, all else Class B, [`Self-Horiz` (Rω.2.T1)](CRPT_OMEGA_TOWER_Rω.md#rω2t1--self-horizon-classification-of-the-anchor)). The finer internal organization lives in the **structural** direction →_σ_CRPT — orthogonal to ρ_CRPT and, in earlier revisions, deferred; it is now made explicit as the non-well-founded dual aspect ([`Self-Inf` (Rω.1.D2)](CRPT_OMEGA_TOWER_Rω.md#rω1d2--the-structural-persistent-self-aspect), [`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed)).

### The Anchor Is Self-Consistent

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.5.R2 | `Anchor-SelfConsist` | | **Novel** | ∅ |
**Synopsis:** Self-FP establishes that the anchor is self-consistent.

**Source:** CRPT; from [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point).

*Novelty Note.* **Basis (credited):** [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point). **New:** Self-FP establishes that the anchor is self-consistent. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point) is the
formal statement of the anchor's self-consistency: the theory correctly classifies
its own content, the classification is stable under reapplication, and the structure
that results is exactly the one presented here. CRPT is an instance of its own
universal framework (R0), organized by its own rank ordering (Rω.3), and classified
by its own HOA (Rω.2). The loop closes without regress because the self-substrate
is purely WF: ∞_{Self_CRPT} = ∅ and the classification terminates at the substrate
fixpoint R1.1.D1.

---

## Rω.6 — The Anchor as the Fractal It Describes

*Purpose.* Apply the CRPT-fractal theorem (R6.12.T2) to the CRPT self-substrate
(Rω.1.D1). This is the formal closure of the fractal interpretation: the anchor
does not merely describe CRPT-fractal projection systems; under its own
self-substrate projection, the anchor is one.

### Rω.6.T1 — Anchor Fractality Theorem

*Purpose.* Anchor Fractality. This section proves that the ω-tower, as a self-applied CRPT instance, is fractal in the sense of R6.12: its tail is self-similar to the whole. The fractality claim is internal to CRPT — provable within the theory — and introduces no new objects beyond the tower already constructed.*

### Anchor-Fractal Closure

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.6.T1 | `Anchor-Fractal` | Frac(Self_CRPT) | **Novel** | ∅ |
**Synopsis:** The anchor fractality theorem shows that the ω-tower, viewed as a CRPT instance under the self-application, exhibits the same fractal structure as every CRPT tower (R6.12.T2): its query signature Q_{CRPT} and local structure replicate at every level. The self-application does not produce a qualitatively different object — it produces exactly the same kind of fractal tower that CRPT builds for any base instance, confirming the theory's internal coherence.

**Source:** CRPT; from [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance) + [`Twr-Fractal` (R6.12.T2)](CRPT_OMEGA_TOWER_R6.md#r612t2--crpt-tower-fractality).

*Novelty Note.* **Basis (credited):** [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance) + [`Twr-Fractal` (R6.12.T2)](CRPT_OMEGA_TOWER_R6.md#r612t2--crpt-tower-fractality). **New:** The anchor fractality theorem shows that the ω-tower, viewed as a CRPT instance under the self-application, exhibits the same fractal structure as every CRPT tower (R6.12.T2): its query signature Q_{CRPT} and local structure replicate at every level. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The CRPT anchor, regarded as the self-substrate Self_CRPT defined in Rω.1.D1,
is a CRPT-fractal projection system in the sense of [`CRPT-Fractal` (R6.12.D2)](CRPT_OMEGA_TOWER_R6.md#r612d2--crpt-fractal-projection-system):*
```
Frac(Self_CRPT)
```

*Equivalently: the theory whose mathematical object is recursive projection under
Reify is itself a recursive projection system whose generated tower is fractal by
the same theorem.*

*Proof.* By [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance), Self_CRPT ∈ Inst_CRPT. Therefore the hypotheses
of [`Twr-Fractal` (R6.12.T2)](CRPT_OMEGA_TOWER_R6.md#r612t2--crpt-tower-fractality) hold with M := Self_CRPT. Applying R6.12.T2 gives:

(F1) ∀n ∈ ℕ, Reify^n(Self_CRPT) ∈ Inst_CRPT.

(F2) ∀k ∈ ℕ, Tower(Reify^k(Self_CRPT)) ≅ Tail_k(Tower(Self_CRPT)).

(F3) ∀n ∈ ℕ, Q_{Reify^n(Self_CRPT)} ≅ Q_{Self_CRPT}.

(F4) At every adjacent pair Reify^n(Self_CRPT) → Reify^{n+1}(Self_CRPT),
horizontal self-substrate fiber structure becomes vertical composition structure,
and vertical dependency-orbit structure becomes horizontal structure at the next
scale.

These four clauses are exactly [`CRPT-Fractal` (R6.12.D2)](CRPT_OMEGA_TOWER_R6.md#r612d2--crpt-fractal-projection-system) instantiated at
Self_CRPT. Hence Frac(Self_CRPT). ∎

### Rω.6.C1 — The Fractal Claim is Internal to CRPT

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Rω.6.C1 | `Fractal-Internal` | | **Derived** | ≅∘ |
**Synopsis:** The fractality of the ω-tower is internal to CRPT: the proof that the anchor is a CRPT-fractal projection system (R6.12.T2) applies to Self_CRPT without any external axioms. The self-application does not require any new mathematical resources not already present in the tower.

**Source:** CRPT; from [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure).

*Derivation:* composed from [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure); no content beyond the composition.

*The statement "the CRPT anchor is a fractal" is not an added metaphor or external
geometric analogy. It is the theorem Frac(Self_CRPT), proved from the anchor's own
projection, Reification, quotient-invariance, horizontal-vertical duality, and self-model
theorems.*

*Proof.* [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure) proves Frac(Self_CRPT). The predicate Frac
is defined internally in [`CRPT-Fractal` (R6.12.D2)](CRPT_OMEGA_TOWER_R6.md#r612d2--crpt-fractal-projection-system) using only Tower, Reification, the query signature,
and HV-Dual, all of which are anchor constructs. Therefore the fractal claim is
internal to CRPT. ∎

### Rω.6.C2 — No Internal ω-State is Introduced

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Rω.6.C2 | `No-Internal-ω-State` | | **Derived** | ≅∘ |
**Synopsis:** No internal tower-limit ω-state is introduced by the self-application: 𝒰_CRPT is finite, every dependency chain terminates at R1.1.D1 in finitely many steps (∞_{CRPT}^ρ = ∅), and the Reification tower is indexed externally over ℕ. The 'ω' in 'ω-tower' is a tower-level index, not a tower-limit object M_ω. This concerns the absence of a limit *state* and is independent of the structural persistent aspect ∞_{CRPT}^σ ≠ ∅ ([`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed)), which consists of persistent orbits, not a limit object.

**Source:** CRPT; from [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure) + [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m).

*Derivation:* composed from [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure) + [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m); no content beyond the composition.

*The fractal theorem introduces no element Rω ∈ 𝒰_{Self_CRPT} and no state
M_ω inside Tower(Self_CRPT). The ω-indexing is an external indexing of all finite
Reification iterates.*

*Proof.* By [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m), Tower(M) is the sequence (M₀, M₁, M₂, …) indexed
by n ∈ ℕ with M_{n+1} := Reify(M_n). No clause of R6.5.D1 defines an object M_ω.
By [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity), 𝒰_CRPT contains labelled constructs of the finite anchor
levels R1–R6 (plus Rω) used as the self-substrate; it does not contain a tower-limit state.
[`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure) applies `Twr-Fractal` only to finite iterates
Reify^n(Self_CRPT). Therefore the fractal theorem is an external ω-indexed
statement about all finite scales, not the introduction of an internal ω-state. ∎

### Final Framing

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.6.R1 | `Final-Framing` | | **Novel** | ∅ |
**Synopsis:** The final framing of the self-application result.

**Source:** CRPT; from [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure).

*Novelty Note.* **Basis (credited):** [`Anchor-Fractal` (Rω.6.T1)](CRPT_OMEGA_TOWER_Rω.md#anchor-fractal-closure). **New:** The final framing of the self-application result. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The proved framing is:

```
CRPT is a fractal of projection systems.
The ω-tower is its linear spine.
Reify is the scale operator.
Fibers at one scale become atoms at the next.
Quotients are invariant across scales.
Horizontal and vertical structure exchange roles at every adjacent scale.
The anchor itself, as Self_CRPT, satisfies this same fractal theorem.
```

This is exactly what the proof chain establishes: R6 proves fractality for all
CRPT towers; Rω proves that the anchor is one of those towers under self-application.

## Canonical Notation and References

## Notation Index


---


| Symbol | Name | Section |
|--------|------|---------|
| (𝒰, →_ρ, →_σ, 𝒯) | Substrate | R1.1 |
| NF(x), NF(→_ρ) | Normal form | R1.1 |
| →_ρⁿ, →_ρ* | n-step, reflexive-transitive closure | R1.1 |
| Div(→_ρ) | Diverging elements | R1.1 |
| ≈ | Bisimilarity | R1.1 |
| Abs_M | Level-0 abstraction map (= CFix(ρ_M)) | R1.11 |
| H(x) | Horizon profile (H_S, H_I, H_O, Reg) | R2.3 |
| x^{(k)} | Tower image of x at level k | R6.9 |
| Tower-discernible | Distinction survives some tower level | R6.9 |
| Tower-indiscernible | Distinction survives no tower level | R6.9 |
| PA-WN | Weak Normalisation (Baader & Nipkow R1.2) | R1.2 |
| PA-Conf | Confluence / Church-Rosser (Church & Rosser 1936) | R1.2 |
| WF-Canon | Well-Founded Canonicalization Totality | R1.2 |
| LA-Rich(M) | Instance-local existential richness schema (optional) | R1.4 |
| PA-NWF | Non-Well-Founded Divergence (Aczel 1988) | R1.2 |
| PA-CoInd | Co-Induction / Park's Lemma (Park 1981) | R1.2 |
| PA-Prod | Productivity / Guardedness (Milner 1980) | §2.3 |
| PA-Bisim | Bisimulation Congruence (Milner 1980, Park 1981) | §2.4 |
| PA-Reach | Aspect Reachability (novel) | R1.3 |
| ρ_M | Projection operator (ARS standard name: reduction strategy, Baader & Nipkow R1.2 Def. 2.1.19) | §3.1 |
| Fix(ρ_M) | Fixpoint set | R1.8 |
| ↓_M | Convergent aspect = {x ∈ 𝒰_M \| ∃n : ρ_M^n(x) ∈ Fix(ρ_M)} = μT_conv | R1.9 |
| ∞_M | Persistent aspect = {x ∈ 𝒰_M \| ∀n : ρ_M^n(x) ∉ Fix(ρ_M)}; note ∞_M ⊆ Div(→_ρ) but inclusion may be strict | R1.9 |
| d_M(x) | Derivation height / strategy length (CRPT local: abstraction depth) | R1.10 |
| CFix(ρ_M)(x) | Canonical normal-form map | R1.11 |
| NFC_M(f) | Normal-form fiber (CRPT notation: NFC_M(f)) | R1.12 |
| ≃_M | Church-Rosser orbit-equivalence (↔*_ρ) | R1.12 |
| H_S(x) | Structural Horizon = ramification locus of ρ_M | R2.1 |
| H_I(x) | Invariant Horizon = ⊤ iff H_S(x) = ⊤ and ker(ρ_M, ρ_M(x)) is sig_M-uniform (novel — no standard counterpart) | R2.1 |
| H_O(x) | Obstruction Horizon = ⊤ iff d_M(x) = 1 (boundary layer ∂↓_M); avoid in formal statements for H_I — distinct predicates | R2.1 |
| sig_M(x) | Orbit signature = (H_S, H_I, d_M) (novel) | R2.2 |
| Classes A–F | Six-class horizon partition (novel) | R2.2 |
| SC-1 through SC-4 | Stabilisation conditions (orbit definitions, not axioms) | R2.3 |
| CNF∞_M(x) | Canonical Orbit Invariant = ω-limit class | R2.3 |
| Q_M | Abstraction quotient ↓_M/≃_M | R6.5, R6.5 |
| FMA(A) | Free monoidal algebra over set A | R6.4 |
| Reify(M) | Free Reification of instance M | R6.5 |
| ι_M | Canonical inclusion Q_M ↪ 𝒰_{Reify(M)} | R6.5 |
| Tower(M₀) | Tower generated by M₀ | R6.7 |
| Q_M^* | NWF abstraction quotient | R6.8 |
| Reify^*(M) | NWF-extended free reification | R6.8 |
| 𝒞^Tower_{M₀} | Tower ω-category | R6.10 |
| α_M | Galois abstraction function (= CFix(ρ_M)) | R6.1 |
| γ_M | Galois concretisation (identity on Fix) | R6.1 |
| π_M | Collapse map (= α_M = CFix(ρ_M) on ↓_M) | R6.1 |
| PV | Path valuation = path semiring weight (Eilenberg 1974) | R3.1 |
| H | Horizon classifier | R3.1 |
| D | Aspect discriminator (Persistence Observable) | R3.1 |
| 𝒪 = (PV, H, D) | observable triple / Orbit Characterisation Triple | R3.1 |
| V = (V,+,·,0,1) | Value semiring | R3.3 |
| w : →_ρ → V | Step weighting function | R3.3 |
| ℋ_finite(x) | Finite reduction histories from x | R3.3 |
| PV(h) | Projection valuation of history h | R3.3 |
| PV_c(x) | Confluent orbit valuation under PA-Conf | R3.3 Cor 13.1 |
| PV∞(h) | Limit path valuation (NWF) | R3.3 |
| DU-1, DU-2, DU-3 | Fixpoint/Induction/PV duality theorems | R3.4 |
| DU-4, DU-5 | Meta-Observations on axiom family symmetry | R3.4 |
| H(x) | Inversion horizon = d_M(x) | R3.5 |
| CIH(x) | Co-inversion horizon = N(x) + CPD(x) | R3.5 |
| CPD(x) | Co-projection depth = minimal period | R3.5 |
| SP-1, SP-2, SP-3 | Self-projection theorems | R3.6 |
| Enc | Admissible encoding (SP-3 condition) | R3.6 |
| CPEP | Coherent Perturbation Existence Property | R3.7 |
| M₁ ∘ M₂, M₁ ∩ M₂, M₁ × M₂ | Instance composition, intersection, product | R3.8/R4.1 |
| M₁ ∪ M₂, M₁/∼ | Instance union, quotient | R3.8/R4.1 |
| 𝟙, 𝟘 | Identity and zero instances | R3.8/R4.1 |
| Φ : M₁ → M₂ | Instance homomorphism | R4.2 |
| Inst_CRPT | Category of CRPT instances; [CK90 R1.8] | R4.2 |
| Φ_ZC, Φ_CH, Φ_ZH | Aspect-restricted isomorphisms ZFC↔Cat↔HoTT | R4.2 |
| ⊑ | Instance refinement order | R4.3 |
| ⪯ | Instance expressiveness preorder | R4.3 |
| OT(x) | Orbit Trace = ([ ρ_M^n(x) ]_≈)_{n∈ℕ} | R5.1 |
| OS(x) | Orbit Spectrum (asymptotic visit frequencies) | R5.1 |
| OC(x) | Orbit Complexity (ordinal rank of OT) | R5.1 |
| H_S*(x), H_I*(x) | NWF co-horizon predicates | R5.2 |
| sig_M*(x) | NWF orbit signature = (H_S*, CPD) | R5.2 |
| Classes A*–F* | NWF six-class partition of ∞_M | R5.2 |
| ATD | Aspect-Type Determinacy | R5.5 |
| Type_P, Type_{EP}, Type_{AP} | Orbit-type classification (Periodic / Eventually Periodic / Aperiodic) | R5.1 |
| Tier 1, 2, 3 | Three-tier ∞_M analysis framework | R5.1 |
| Discernible / Indiscernible | Structurally distinguishable (x ≉ y) / collapsed by bisimulation (x ≈ y) | R1.1, Remark R1.1.R4 |

---

---

## Rω.7 — Supplementary Lemmas

*Purpose.* Acyclicity, Finiteness, and Well-Foundedness of the Self-Substrate. This section provides the formal proofs that the dependency relation →_{ρ_CRPT} is acyclic (DAG structure), the self-substrate is finite (|𝒰_CRPT| < ω), and ∞_CRPT^ρ = ∅ (the dependency reading). It also proves the uniqueness of Fix(ρ_CRPT) = {R1.1.D1}.*

---

### Acyclicity of →_{ρ_CRPT}

### Rω.7.L1 — CRPT-Acyclic: The Self-Reduction is Acyclic

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Rω.7.L1 | `CRPT-Acyclic` | | **Novel** | ∅ |
**Synopsis:** The dependency relation →_{ρ_CRPT} on 𝒰_CRPT is acyclic: no construct depends on itself directly or indirectly. The proof uses the tower-level stratification: if X ∈ Lk and X →_{ρ_CRPT} Y, then Y ∈ Lj with j < k. A strictly decreasing sequence of natural numbers cannot cycle.

**Source:** CRPT; follows from DAG structure of dependency relation (Rω.1.D1).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The dependency relation →_{ρ_CRPT} on 𝒰_CRPT is acyclic: no construct depends on itself directly or indirectly. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The reduction relation →_{ρ_CRPT} on 𝒰_CRPT is acyclic:*
```
¬∃X ∈ 𝒰_CRPT :  X →_{ρ_CRPT}⁺ X      [no positive-length cycles]
```

**Proof.**

(1) By Rω.1.D1, X →_{ρ_CRPT} Y iff Y is a direct logical dependency of X (Y is required to define or prove X). In the anchor, every construct at level Lk depends only on constructs at levels Lj with j < k:
```
R0 depends on: nothing  (universal framework)
R1 depend on: R0 only
R2–R3 depend on: R1
R4–R6 depend on: R1–R3
R6 depends on: R1–R6
Rω depends on: R0–R6
```

(2) This stratification defines a strict partial order: if X ∈ Lk and Y ∈ Lj with X →_{ρ_CRPT} Y, then j < k (Y is at a strictly lower level than X). In particular, the dependency relation respects the level ordering: level index strictly decreases along every →_{ρ_CRPT} edge.

(3) Suppose a cycle exists: X₀ →_{ρ_CRPT} X₁ →_{ρ_CRPT} ... →_{ρ_CRPT} Xₙ = X₀. Each arrow reduces level index: level(X₀) > level(X₁) > ... > level(Xₙ) = level(X₀). This is a strictly decreasing sequence in ℕ that returns to its starting value — a contradiction.

Therefore →_{ρ_CRPT} is acyclic. ✓  ∎

### Acyclicity Implies Termination

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.7.R1 | `Acyc-Term` | | **Novel** | ∅ |
**Synopsis:** Acyclicity together with finiteness of 𝒰_CRPT implies every construct reaches Fix(ρ_CRPT) in finitely many steps — a finite acyclic graph has no infinite descending chains.

**Source:** CRPT; from [`CRPT-Acyclic` (Rω.7.L1)](CRPT_OMEGA_TOWER_Rω.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic) + [`Self-CRPT-Finite` (Rω.7.R2)](CRPT_OMEGA_TOWER_Rω.md#self-crpt-finite-the-self-application-universe-is-finite).

*Novelty Note.* **Basis (credited):** [`CRPT-Acyclic` (Rω.7.L1)](CRPT_OMEGA_TOWER_Rω.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic) + [`Self-CRPT-Finite` (Rω.7.R2)](CRPT_OMEGA_TOWER_Rω.md#self-crpt-finite-the-self-application-universe-is-finite). **New:** Acyclicity together with finiteness of 𝒰_CRPT implies every construct reaches Fix(ρ_CRPT) in finitely many steps — a finite acyclic graph has no infinite descending chains. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Combined with finiteness of 𝒰_CRPT (see Rω.7.R2 below), acyclicity implies that every element of 𝒰_CRPT reaches Fix(ρ_CRPT) in finitely many steps (no infinite descending chains in a finite acyclic graph).

---

### Finiteness of Self_CRPT

### Self-CRPT-Finite: The Self-Application Universe is Finite

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.7.R2 | `Self-CRPT-Finite` | | **Novel** | ∅ |
**Synopsis:** The self-substrate universe 𝒰_CRPT is finite: it consists of all labeled constructs in R1–R6 and Rω, and each level Lk contains finitely many labeled items (definitions, theorems, lemmas, corollaries, remarks). The union over finitely many levels of finite sets is finite. This finiteness, combined with acyclicity, gives ∞_{CRPT}^ρ = ∅ (the dependency reading) without requiring any sophisticated argument.



**Source:** CRPT; from [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity). **New:** The self-substrate universe 𝒰_CRPT is finite: it consists of all labeled constructs in R1–R6 and Rω, and each level Lk contains finitely many labeled items (definitions, theorems, lemmas, corollaries, remarks). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.
The self-substrate 𝒰_CRPT consists of all labeled constructs of the anchor at levels R1–R6 plus Rω. The total number of labeled constructs is finite:
```
|𝒰_CRPT|  <  ω
```
This is immediate: each level Lk contains finitely many definitions, theorems, lemmas, corollaries, and remarks (each with a unique label of the form §k.n.Xm). The union over the finitely many levels R1–R6, Rω is therefore finite.

**Consequences:**

**(a) Bisimulation triviality (dependency reading):** In a finite instance whose ρ-reading is pure-WF, bisimilarity along →_ρ coincides with equality on fixpoints. Since ∞_{CRPT}^ρ = ∅ (Rω.1.T1 clause 5, dependency reading), every →_ρ-orbit is finite and bisimilarity along →_ρ is determined entirely by the fixpoint reached. Therefore:
```
X ≈_CRPT Y  ⟺  CFix(ρ_CRPT)(X) = CFix(ρ_CRPT)(Y)
```
Two anchor constructs are bisimilar iff they reduce to the same primitive dependency root. In particular, R1.1.D1 ≈_CRPT R1.1.D1 and no non-substrate element is bisimilar to R1.1.D1 (since R1.1.D1 is the unique element of Fix(ρ_CRPT), all other elements reduce to it in finitely many steps and are bisimilar to each other iff they share the same immediate ancestor chain).

**(b) Well-foundedness:** A finite acyclic directed graph under any relation is well-founded (no infinite descending chain). Together with [`CRPT-Acyclic` (Rω.7.L1)](CRPT_OMEGA_TOWER_Rω.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic), this confirms PA-WN on 𝒰_CRPT without requiring the abstract PA-WN axiom: the finite-acyclic structure is a direct proof.

---

### Pure Well-Foundedness of the Self-Application

### Rω.7.T1 — CRPT-WF: The Self-Application is Pure Well-Founded

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.7.T1 | `CRPT-WF` | | **Novel** | ∅ |
**Synopsis:** Under the **dependency projection ρ_CRPT**, the self-substrate 𝒰_CRPT is pure well-founded: ∞_{CRPT}^ρ = ∅. Every construct in the tower (every definition, theorem, lemma) eventually depends on R1.1.D1 (the substrate definition) in finitely many dependency steps, and R1.1.D1 depends on nothing. The theory has no circular *dependencies* — it is acyclic and terminates. (This is the WF face of the self-model; the dual **structural** face, ∞_CRPT^σ ≠ ∅ on the cross-reference relation →_σ_CRPT, makes the full self-model Mixed — [`Self-Mixed` (Rω.1.T2)](CRPT_OMEGA_TOWER_Rω.md#rω1t2--the-faithful-self-model-is-mixed).)

**Source:** CRPT; makes explicit the aspect result asserted in [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance) clause (5).

*Novelty Note.* **Basis (credited):** [`Self-Model` (Rω.1.T1)](CRPT_OMEGA_TOWER_Rω.md#rω1t1--self-substrate-is-a-crpt-instance). **New:** Under the dependency projection ρ_CRPT, the self-substrate 𝒰_CRPT is pure well-founded: ∞_{CRPT}^ρ = ∅. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.


*When CRPT is instantiated on itself (dependency reading):*
```
∞_{CRPT}^ρ  =  ∅
```
*Every anchor construct converges to Fix(ρ_CRPT) = {R1.1.D1} in finitely many ρ_CRPT-steps.*

**Proof.**

(1) By [`Self-CRPT-Finite` (Rω.7.R2)](CRPT_OMEGA_TOWER_Rω.md#self-crpt-finite-the-self-application-universe-is-finite): 𝒰_CRPT is finite.

(2) By [`CRPT-Acyclic` (Rω.7.L1)](CRPT_OMEGA_TOWER_Rω.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic): →_{ρ_CRPT} is acyclic.

(3) In any finite, acyclic directed graph, every node has a path of bounded length to a sink (a node with no outgoing edges). Proof by induction on graph size: base case (single node) is a sink; inductive step: any node either is a sink or has an outgoing edge to a strictly smaller sub-graph (by acyclicity), so by induction hypothesis that sub-graph has paths to sinks.

(4) The sinks of →_{ρ_CRPT} are exactly Fix(ρ_CRPT) = {R1.1.D1} (R1.1.D1 has no outgoing edges since it depends on nothing). Every other element X ∈ 𝒰_CRPT has at least one outgoing →_{ρ_CRPT} edge and by (3) eventually reaches R1.1.D1.

(5) Therefore: ∀X ∈ 𝒰_CRPT, ∃n ∈ ℕ : ρ_CRPT^n(X) = R1.1.D1 ∈ Fix(ρ_CRPT). This means X ∈ ↓_CRPT.

(6) Since every element is in ↓_CRPT: ↓_CRPT = 𝒰_CRPT, so ∞_CRPT = 𝒰_CRPT \ ↓_CRPT = ∅. ✓  ∎

### Aspect-Partition Extraction

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.7.R3 | `AspPart-Extract` | | **Novel** | ∅ |
**Synopsis:** Formal extraction of the aspect-partition claim of Rω.1.T1(5): the self-substrate is purely convergent **under the dependency projection ρ_CRPT**, proved from finiteness and acyclicity alone.

**Source:** CRPT; from [`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded).

*Novelty Note.* **Basis (credited):** [`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded). **New:** Formal extraction of the aspect-partition claim of Rω.1.T1(5): the self-substrate is purely convergent **under the dependency projection ρ_CRPT**, proved from finiteness and acyclicity alone. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

This theorem is a formal extraction of the claim in Rω.1.T1(5) ("Aspect partition (dependency reading): ↓_{CRPT}^ρ = 𝒰_CRPT … ∞_CRPT^ρ = ∅") with an explicit proof that uses only finiteness and acyclicity — neither requiring the full CRPT axiom apparatus nor circular self-reference.

---

### Uniqueness Supplement for the Fixed Point

### Rω.7.T2 — Rω-FixedPt-Unique: R1.1.D1 is the Unique Projective Fixed Point

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.7.T2 | `Rω-FixedPt-Unique` | | **Novel** | ∅ |
**Synopsis:** R1.1.D1 is the unique projective fixed point: Fix(ρ_CRPT) = {R1.1.D1}. Every other construct depends on at least one prior construct.

**Source:** CRPT; complements [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point) with an explicit uniqueness argument in terms of Fix(ρ_CRPT).

*Novelty Note.* **Basis (credited):** [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point). **New:** R1.1.D1 is the unique projective fixed point: Fix(ρ_CRPT) = {R1.1.D1}. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In the self-application M_CRPT:*

*(a) Fix(ρ_CRPT) = {R1.1.D1} — the substrate definition is the unique element fixed by ρ_CRPT.*

*(b) No other construct Y ≠ R1.1.D1 satisfies ρ_CRPT(Y) = Y.*

*(c) R1.1.D1 is Class E (fixpoint, H_S = ⊤) — the unique sink of the dependency DAG.*

**Proof.**

**(a)** ρ_CRPT(X) = X iff X has no outgoing edges in →_{ρ_CRPT} (X has no logical dependencies — it depends on nothing). In the anchor, the only construct that depends on nothing is the substrate definition R1.1.D1: it introduces the substrate (𝒰, →_ρ, →_σ, 𝒯) from scratch, without assuming any prior definition. Every other construct in the anchor depends on at least one prior definition or axiom. Therefore Fix(ρ_CRPT) = {R1.1.D1}. ✓

**(b)** This is the contrapositive of (a): any Y ≠ R1.1.D1 has at least one dependency, so ρ_CRPT(Y) ≠ Y. ✓

**(c)** R1.1.D1 ∈ Fix(ρ_CRPT) = {R1.1.D1} so it is a fixpoint (depth 0). For Class E classification: H_S(R1.1.D1) = ⊤ requires |ρ_CRPT^{-1}(ρ_CRPT(R1.1.D1)) \ {R1.1.D1}| ≥ 1, i.e., there exist constructs other than R1.1.D1 that also reduce to R1.1.D1 (since all elements eventually reduce to R1.1.D1 in one or more steps, and ρ_CRPT selects the immediate predecessor, many constructs have ρ_CRPT(X) eventually equaling R1.1.D1). This is established in [`Self-Horiz` (Rω.2.T1)](CRPT_OMEGA_TOWER_Rω.md#rω2t1--self-horizon-classification-of-the-anchor): R1.1.D1 is classified as Class E there. ✓  ∎

### Scope of the Uniqueness Claim

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.7.R4 | `FixUniq-Scope` | | **Novel** | ∅ |
**Synopsis:** The uniqueness claim is specifically for projective fixed points.

**Source:** CRPT; from [`Rω-FixedPt-Unique` (Rω.7.T2)](CRPT_OMEGA_TOWER_Rω.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point).

*Novelty Note.* **Basis (credited):** [`Rω-FixedPt-Unique` (Rω.7.T2)](CRPT_OMEGA_TOWER_Rω.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point). **New:** The uniqueness claim is specifically for projective fixed points. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The uniqueness claimed here is specifically for projective fixed points (elements fixed by ρ_CRPT itself). The stronger self-consistency fixed point of [`Self-FP` (Rω.5.T1)](CRPT_OMEGA_TOWER_Rω.md#rω5t1--self-consistency-fixed-point) — uniqueness of the level structure as a fixed point of the meta-HOA operation — is proved there and is a separate (stronger) claim. `Rω-FixedPt-Unique` provides the simpler building block that Fix(ρ_CRPT) is a singleton.

---

## Rω.8 — Self-Sectioning of the Tower

*Purpose.* The tower's own division into sections is not editorial convention: it is the
fiber structure of the specification read as a CRPT instance. This section defines the
specification substrate, proves that sections are fibers of its anchor projection, and
derives the sectioning discipline — boundary soundness, the no-reprise law, and the level
structure — from the theory's own horizon and class machinery. The self-application of
Rω.1–Rω.5 classifies the tower's *levels*; this section classifies its *boundaries*.*

### The Specification Substrate

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.8.D1 | `Spec-Sub` | (𝒰_spec, →_ρ^spec, →_σ^spec, 𝒯_disc) | **Novel** | ∅ |
**Synopsis:** The specification substrate reads the tower's own labeled constructs as a CRPT substrate: the universe is the set of labeled items, the structural relation is citation, the reduction relation is the primary Source anchor (each construct projects to the single construct it is the theory of), and the topology is discrete. Fixpoints are the primitives — constructs anchored only on imported mathematics. The anchor relation is well-founded, so the specification substrate is a pure-WF CRPT instance.

**Source:** CRPT; from [`Sub` (R1.1.D1)](CRPT_OMEGA_TOWER_R1.md#substrate) + [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`Sub` (R1.1.D1)](CRPT_OMEGA_TOWER_R1.md#substrate) + [`U_CRPT` (Rω.1.D1)](CRPT_OMEGA_TOWER_Rω.md#rω1d1--self-substrate-𝒰_crpt-with-topology-and-bisimilarity). **New:** The specification substrate reads the tower's own labeled constructs as a CRPT substrate: the universe is the set of labeled items, the structural relation is citation, the reduction relation is the primary Source anchor (each construct projects to the single construct it is the theory of), and the topology is discrete. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The *specification substrate* is the quadruple
```
Spec-Sub := (𝒰_spec, →_ρ^spec, →_σ^spec, 𝒯_disc)
```
where:
- **𝒰_spec** is the set of labeled constructs of the tower. The **load-bearing**
  constructs (definitions, theorems, lemmas, corollaries, axioms) carry the rank
  structure; **remarks are commentary** and are treated specially (below);
- **x →_σ^spec y** iff x cites y (any cross-reference);
- **x →_ρ^spec y** iff y is x's *primary anchor* — the first construct cited in x's
  Source line, the construct x is the theory *of* — restricted to load-bearing x.
  Each load-bearing construct has at most one primary anchor, so ρ_spec is a
  deterministic projection on non-primitives, and →_ρ^spec ⊆ →_σ^spec;
- **Remarks are not ρ_spec-edges.** A remark is *about* a construct, not *derived
  from* it; its Source citation is an *aboutness* pointer, not a structural
  dependency. An **object-remark** attaches to its subject construct and inherits
  that subject's rank, contributing no edge; a **meta-remark** — commentary on the
  theory's own conventions, structure, or provenance (e.g. [`Ax-NS` (R1.2.R2)](CRPT_OMEGA_TOWER_R1.md#pa-namespace-discipline),
  [`Sect-Census` (Rω.8.R1)](CRPT_OMEGA_TOWER_Rω.md#the-census-discipline)) — attaches to the meta-rank Rω. Excluding remark-edges
  is what makes the rank structure robust: the only cross-rank dependencies are
  genuine load-bearing ones;
- **𝒯_disc** is the discrete topology;
- **Fix(ρ_spec)** = the *primitives*: constructs whose Source cites only imported
  mathematics. These are the normal forms of the specification.

The anchor relation is well-founded (no Source cycles; every anchor chain reaches a
primitive in finitely many steps), so Spec-Sub is a **pure-WF CRPT instance**: ∞ = ∅,
every construct has a finite derivation height d(x) (its anchor depth), and every
construct has a canonical form — the primitive its theory ultimately rests on.

### Sections are Fibers

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.8.T1 | `Self-Sect` | Sec(c) | **Novel** | ∅ |
**Synopsis:** The tower's sections are the fibers of the specification substrate, and the sectioning discipline is the horizon theory applied to Spec-Sub: a sound section is the kernel of a carrier with populated, differentiated fiber; sibling sections over one carrier are legal exactly when separated by stated membership criteria; reprise sections are Class-F configurations, provably empty; and a boundary through a kernel is forbidden by kernel congruence. The level structure R0–Rω is the reification of Spec-Sub.

**Source:** CRPT; from [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`Ker-Cong` (R2.1.D3)](CRPT_OMEGA_TOWER_R2.md#invariant-invisibility-kernel-congruence) + [`F=∅` (R2.2.T2)](CRPT_OMEGA_TOWER_R2.md#class-f---in-every-deterministic-crpt-instance) + [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`Ker-Cong` (R2.1.D3)](CRPT_OMEGA_TOWER_R2.md#invariant-invisibility-kernel-congruence) + [`F=∅` (R2.2.T2)](CRPT_OMEGA_TOWER_R2.md#class-f---in-every-deterministic-crpt-instance) + [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). **New:** The tower's sections are the fibers of the specification substrate, and the sectioning discipline is the horizon theory applied to Spec-Sub: a sound section is the kernel of a carrier with populated, differentiated fiber; sibling sections over one carrier are legal exactly when separated by stated membership criteria; reprise sections are Class-F configurations, provably empty; and a boundary through a kernel is forbidden by kernel congruence. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

In Spec-Sub:

**(i) Section = fiber.** A *section* is Sec(c) := {c} ∪ ker(ρ_spec, c) — a *carrier*
construct together with everything anchored on it ([`Ker-Cong` (R2.1.D3)](CRPT_OMEGA_TOWER_R2.md#invariant-invisibility-kernel-congruence)). Membership is
decidable from Source lines alone.

**(ii) Soundness.** A section boundary is well-drawn iff its carrier c satisfies
H_S(c) = ⊤ in Spec-Sub (the fiber is populated — the section owns real content) and the
fiber is differentiated (its members are not pairwise signature-uniform restatements).
A construct whose own fiber is empty is not a carrier; it is ordinary content of its
anchor's section.

**(iii) Sibling sections.** Where several sections draw on one carrier (H_O-adjacency in
Spec-Sub), the division is legal iff the siblings are separated by stated membership
criteria — the H_I-decision made explicit in the section headers. (The axiom sections
over the projection operator, and the Reification sections R6.5/R6.9/R6.13, are of this kind.)

**(iv) No reprise sections.** A section whose carrier and content lie in another
section's fiber while adding no observationally new construct realizes the class
(Fix, H_S, H_I) = (⊤, ⊤, ⊤) in Spec-Sub — and Class F is empty in every deterministic
CRPT instance ([`F=∅` (R2.2.T2)](CRPT_OMEGA_TOWER_R2.md#class-f---in-every-deterministic-crpt-instance)). Reprise sections therefore may not exist: every section
owns scope or is merged into its anchor's section.

**(v) The ranks are the Reification.** The rank structure R0–R6, Rω **is** the tower of Spec-Sub:
a fiber at one rank (a carrier with its derived theory) is horizontal structure that
the next rank treats as an atom ([`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m), [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality)). The documents **are** the ranks: eight of them (R0–R6, Rω), obtained by merging the two genuine cross-rank alignments — the projection substrate R1 (operator + axioms, co-defined through [`Mode` (R1.4.D1)](CRPT_OMEGA_TOWER_R1.md#aspects-and-canonicalization-modes)) and the abstraction-quotient-and-tower R6 (collapse + reification, co-defined through [`Reify-F` (R6.2.D4)](CRPT_OMEGA_TOWER_R6.md#free-reification-functor-reify--inst_crpt--inst_crpt)) — while the apparent observation-merge dissolved once remark-edges were excluded (it rested only on two object-remarks). The same phenomenon stated at several ranks (the horizontal-vertical duality at R0.6, R1.9.T7, R6.9; self-consistency at R0.10, Rω.5) is *several constructs* — ι-related, each owned by its rank's fiber.

*Proof.* (i) is definitional given [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate); decidability holds because each
Source line names its primary anchor. (ii) H_S(c) = ⊤ in Spec-Sub means ker(ρ_spec, c)
is non-trivial ([`H_S` (R2.1.D1)](CRPT_OMEGA_TOWER_R2.md#structural-horizon-h_s) read in Spec-Sub) — an unpopulated carrier bounds no
content, so the boundary partitions nothing. (iii) is [`H_I` (R2.1.D2)](CRPT_OMEGA_TOWER_R2.md#invariant-horizon--kernel-congruence-predicate-h_i) read in Spec-Sub:
siblings sharing a carrier are distinguishable iff their signatures differ — for sections,
iff a stated criterion separates their membership; absent a criterion the boundary is
unobservable, hence not a boundary. (iv) Spec-Sub is deterministic (ρ_spec is a function),
so [`F=∅` (R2.2.T2)](CRPT_OMEGA_TOWER_R2.md#class-f---in-every-deterministic-crpt-instance) applies verbatim. (v) is the Reification construction applied to Spec-Sub:
collapsing each fiber to an atom and re-presenting yields the next level — the tower's
own architecture. ∎

### The Derivation Depth of the Specification

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.8.D2 | `Spec-Depth` | depth(x) | **Novel** | ∅ |
**Synopsis:** The depth of a construct is its derivation height in the specification substrate: depth(x) := d_{Spec-Sub}(x), the length of its anchor chain down to a primitive. Depth is distinct from rank: *rank* is the document stratum (R0–Rω, the fiber bundling), while *depth* is the fine derivation measure that stratifies the specification exactly as d_M stratifies any pure-WF CRPT instance. The number of depth strata is revision-relative: new theorems extend anchor chains, so the maximum depth grows as the theory deepens, while every construct's depth is finite (well-foundedness of the anchor DAG).

**Source:** CRPT; from [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`d_M` (R1.10.D2)](CRPT_OMEGA_TOWER_R1.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`d_M` (R1.10.D2)](CRPT_OMEGA_TOWER_R1.md#rank-function--derivation-height-notation-d_m). **New:** The rank of a construct is its derivation height in the specification substrate: r(x) := d_{Spec-Sub}(x), the length of its anchor chain down to a primitive. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For load-bearing x ∈ 𝒰_spec, the **depth** of x is its derivation height in Spec-Sub:
```
depth(x) := d_{Spec-Sub}(x) = the length of the anchor chain x → ρ_spec(x) → ⋯ → primitive
```
The **depth strata** are the fibers of depth: stratum 0 is the primitives (import-anchored
constructs), stratum k+1 the constructs anchored one step above stratum k. Because
Spec-Sub is pure-WF ([`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers)), depth is total and finite, and the strata
partition the load-bearing constructs. The census records the current stratification
(CRPT_OMEGA_TOWER_SECTION_MAP); the *count* of depth strata is a property of the revision,
not of the framework — deeper derivations create greater depth.

### Ranks versus Depth

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.8.T2 | `Rank-vs-Depth` | | **Novel** | ∅ |
**Synopsis:** The specification carries two canonical stratifications and they do not coincide: the **rank** structure R0–Rω (the eight document strata — unions of section-fibers, the Reification axis) and the **depth** stratification (derivation height in Spec-Sub — the fine axis). Neither refines the other: every rank spans many depths and every positive depth meets many ranks, and rank position is not monotone along anchor chains. The two are the spec-instance's instance of the theory's own two axes — tower level versus d_M — and their interaction is Inf-Dual applied to the specification itself: a rank's internal depth-span is horizontal data that the rank structure treats as a single atom. ("Level" is reserved for the Reification-tower iterates M_n and the AOI hierarchy, distinct from both.)

**Source:** CRPT; from [`Spec-Depth` (Rω.8.D2)](CRPT_OMEGA_TOWER_Rω.md#the-derivation-depth-of-the-specification) + [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers) + [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality).

*Novelty Note.* **Basis (credited):** [`Spec-Depth` (Rω.8.D2)](CRPT_OMEGA_TOWER_Rω.md#the-derivation-depth-of-the-specification) + [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers) + [`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality). **New:** The specification carries two canonical stratifications and they do not coincide: the rank stratification (derivation height in Spec-Sub — the depth axis) and the level structure R0–R6, Rω (unions of section-fibers — the Reification axis). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

In Spec-Sub:

**(i) Two stratifications.** The rank function r stratifies 𝒰_spec by derivation height
([`Spec-Depth` (Rω.8.D2)](CRPT_OMEGA_TOWER_Rω.md#the-derivation-depth-of-the-specification)); the level structure R0–R6, Rω stratifies it as unions of
section-fibers — the Reification reading of [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers)(v).

**(ii) They do not coincide, in either direction.** Every level contains constructs of
many ranks (a level's carriers sit low; its derived theory climbs several ranks above
them), and every rank ≥ 1 contains constructs of many levels. Level position is not
even monotone along anchor chains: the tower's documented forward references (R1's
axioms anchoring on R1's operator; synthesis remarks anchoring ahead) mean ρ_spec can
cross levels in both directions, while r decreases by exactly 1 at every step by
construction.

**(iii) The relationship is Inf-Dual, self-applied.** A section's content above its
carrier — its internal rank-span — is *horizontal* structure within the section-fiber.
The level structure collapses each fiber to an atom and orders the atoms by subject
([`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers)(v)): exactly the Reification move, in which one level's horizontal
(within-fiber, rank-spanning) structure becomes a single point of the next
presentation stratum ([`Inf-Dual` (R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality)). Rank measures distance from the imports;
level measures position in the tower of collapses. They are the specification's own
d_M-axis and tower-axis — dual, not equal.

**(iv) Consequently.** "The levels are the ranks of the specification" is false as an
identity and true as a duality: the tower self-levels twice — by depth (rank) and by
fiber (level) — and CRPT itself supplies the theorem that relates the two.

*Proof.* (i) is definitional. (ii) is witnessed by the census: at the present revision
the rank histogram spans strata 0–7 with every level's profile spanning at least four
consecutive ranks, and the anchor chain of [`Obs-Nat` (R3.1.T2)](CRPT_OMEGA_TOWER_R3.md#naturality-of-the-semantic-residue) — an R3 construct of
rank 7 anchored through R2 and R1 — crosses levels non-monotonically while its rank
decreases strictly; the documented forward-reference convention licenses such
crossings, so no level-monotonicity is available in principle. (iii) Each fiber
Sec(c) = {c} ∪ ker(ρ_spec, c) contains its carrier at rank r(c) and members at ranks
up to r(c) + k for the depth k of its internal derivation; the level structure maps
Sec(c) to a single constituent of a level ([`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers)(i), (v)), discarding
the rank-span — the collapse of horizontal structure to an atom that [`Inf-Dual`
(R1.9.T7)](CRPT_OMEGA_TOWER_R1.md#horizontal-vertical-infinity-duality)(iii) describes. (iv) restates (ii) + (iii). ∎

### The Status Classification

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.8.D3 | `Status` | | **Novel** | ∅ |
**Synopsis:** Every construct carries a status that classifies its relationship to its Source anchor — the provenance dimension of the Spec-Sub self-model. Five statuses, each with a mandatory body obligation: Imported (exact transport — term, notation, and meaning preserved; any deviation disqualifies), Specialized (an import restricted to a CRPT domain with no semantic change, stating the restriction), Reframed (maximal import plus the minimal delta required for a stated purpose, with a Reframing Note giving source form, delta, and justification), Derived (a consequence of prior constructs composed, with its derivation chain stated), and Novel (genuinely new content, with a Novelty Note crediting the maximal imported basis and stating precisely what is new and why it does not follow). The statuses are auditable by census, like the fiber structure itself.

**Source:** CRPT; from [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers).

Each construct's **status** classifies the relationship between the construct and its
primary Source anchor:

| Status | Criterion | Mandatory body obligation |
|---|---|---|
| **Imported** | Complete, correct transport: the source's term, notation, name, and meaning preserved exactly; CRPT contributes placement only | Precise source citation (work + §). Any deviation in term, notation, or meaning disqualifies the label |
| **Specialized** | An imported construct restricted to a CRPT domain with **no semantic change** — the restriction is the only delta | A specialization clause: the general form, the source, and the restricting domain |
| **Reframed** | Maximal import plus the **minimal delta required for the stated purpose** | A *Reframing Note*: source form → CRPT form, the exact delta, and the justification (mathematical reasons preferred; conceptual reasons admissible and stated as such) |
| **Derived** | A consequence of imported or prior constructs composed; no new mathematical content beyond the composition | The derivation chain — which anchors compose, in one line |
| **Novel** | Genuinely new content | A *Novelty Note*: the maximal imported basis (everything that is *not* new, credited), the precise statement of what **is** new, and why it does not follow from the basis |

The status is part of the Spec-Sub self-model: where the anchor edge says *what* a
construct rests on, the status says *how* — exact transport, restriction, principled
modification, composition, or genuine addition. **Discharge conventions:** the
obligations are carried by marked body clauses — *Reframing Note.*, *Novelty Note.*,
and *Derivation:* — except for Specialized, whose specialization clause is discharged
by the Source line itself (the "applied to / restricted to / reframes" citation names
the general form and the restricting domain). The census validates the markers. Misfiled statuses are sectioning
defects in the sense of [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers): an "Imported" construct that changes its
source's meaning violates its own import; a "Novel" construct that merely composes its
anchors dilutes the theory's real novelty claims. The census validates status values
and, where stated, the body obligations.

### The Census Discipline

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.8.R1 | `Sect-Census` | | **Novel** | ∅ |
**Synopsis:** The fiber structure of Spec-Sub is mechanically computable from Source lines, so the sectioning of the tower is auditable: the census enumerates every carrier, its fiber, and its boundary class, and the soundness conditions of Self-Sect are checked rather than asserted. The companion document CRPT_OMEGA_TOWER_SECTION_MAP records the current census.

**Source:** CRPT; from [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers).

*Novelty Note.* **Basis (credited):** [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers). **New:** The fiber structure of Spec-Sub is mechanically computable from Source lines, so the sectioning of the tower is auditable: the census enumerates every carrier, its fiber, and its boundary class, and the soundness conditions of Self-Sect are checked rather than asserted. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Because ρ_spec is read off the Source lines, the entire fiber structure — carriers,
fibers, depths, primitives, boundary classes — is computable from the document set
itself. The tower maintains this census in the companion document
**CRPT_OMEGA_TOWER_SECTION_MAP**, regenerated whenever constructs are added or moved.
Sectioning disputes are thereby decided by computation against [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers):
a proposed section is admitted iff its carrier's fiber is populated and differentiated,
sibling criteria are stated, and no reprise configuration arises.

### The Sameness Schema
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.8.D4 | `Sameness` | ≈ / ≅ / ↪ | **Novel** | ∅ |
**Synopsis:** A three-tier classification of when two objects are *the same*, each tier importing an existing CRPT relation: **bisimilar** (≈, same observable behaviour — no observation distinguishes them), **isomorphic** (≅, same structure — a structure-preserving bijection), and **faithful-embedding** (↪, same kind — a structure-and-observation-preserving injection of one into the other). The tiers are ordered by what is shared: ≅ ⟹ ≈ (an isomorphism preserves all observations), and ≅ holds exactly when ↪ holds both ways and is saturated. The schema is the single notion of identity-up-to that the theory uses at every level — fibers, instances, and the provenance statuses themselves.

**Source:** CRPT; from [`Bisim~` (R1.1.D7)](CRPT_OMEGA_TOWER_R1.md#bisimilarity) + [`Iso` (R4.2.D2)](CRPT_OMEGA_TOWER_R4.md#isomorphism) + [`Inst-Emb` (R4.2.D4)](CRPT_OMEGA_TOWER_R4.md#instantiation-as-faithful-embedding) + [`Iso-Sat` (R4.2.T7)](CRPT_OMEGA_TOWER_R4.md#aspect-restricted-isomorphism--saturated-faithful-embedding).

*Novelty Note.* **Basis (credited):** the three relations [`Bisim~` (R1.1.D7)](CRPT_OMEGA_TOWER_R1.md#bisimilarity), [`Iso` (R4.2.D2)](CRPT_OMEGA_TOWER_R4.md#isomorphism), [`Inst-Emb` (R4.2.D4)](CRPT_OMEGA_TOWER_R4.md#instantiation-as-faithful-embedding) and their relationship [`Iso-Sat` (R4.2.T7)](CRPT_OMEGA_TOWER_R4.md#aspect-restricted-isomorphism--saturated-faithful-embedding) (isomorphism = saturated faithful embedding). **New:** the recognition that these are *one schema* — three tiers of a single sameness relation — applicable uniformly to fibers, instances, and provenance statuses ([`Sameness-App` (Rω.8.R2)](CRPT_OMEGA_TOWER_Rω.md#the-sameness-schema-applied)). **Why it does not follow:** the basis supplies the three relations separately and for instances only; their unification into one graded notion and its extension to the meta-level of statuses is the contribution, not entailed by the parts.

The three tiers, with their imported witnesses:

| Tier | Reads | Relation | Imported as | Shape |
|---|---|---|---|---|
| **bisimilar** | same observable behaviour | ≈ | [`Bisim~` (R1.1.D7)](CRPT_OMEGA_TOWER_R1.md#bisimilarity) | equivalence |
| **isomorphic** | same structure | ≅ | [`Iso` (R4.2.D2)](CRPT_OMEGA_TOWER_R4.md#isomorphism) | equivalence |
| **faithful-embedding** | same kind (sub-/super-) | ↪ | [`Inst-Emb` (R4.2.D4)](CRPT_OMEGA_TOWER_R4.md#instantiation-as-faithful-embedding) | preorder |

**Entailment.** ≅ ⟹ ≈ (structure-sameness implies behaviour-sameness, since an isomorphism transports observations); and by [`Iso-Sat` (R4.2.T7)](CRPT_OMEGA_TOWER_R4.md#aspect-restricted-isomorphism--saturated-faithful-embedding), x ≅ y iff x ↪ y and y ↪ x with the embedding saturated. Thus ≅ is the meet of the two-way ↪ and the strongest tier; ≈ and ↪ are the independent weakenings along the *behaviour* and the *kind* axes respectively.

### The Sameness Schema, Applied
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Rω.8.R2 | `Sameness-App` | | **Derived** | ≅∘ |
**Synopsis:** The sameness schema applied to the three classes of CRPT object. **Fibers:** the ≃_M-fiber relation *is* the bisimilar tier at element level (two elements share a fiber iff bisimilar). **Instances:** the three tiers are realized by `CNF∞-BQF`, `Iso`, and `Inst-Emb`, and `Iso-Sat` already proves ≅ = saturated ↪ there. **Provenance statuses:** a construct's status is exactly its sameness-tier *relative to its Source* — Imported = isomorphic, Specialized = faithful-embedding, Reframed = bisimilar, Derived = isomorphic to the composite of its anchors, Novel = no sameness to any source. The five statuses are therefore the schema read at the meta-level.

**Source:** CRPT; from [`Sameness` (Rω.8.D4)](CRPT_OMEGA_TOWER_Rω.md#the-sameness-schema) + [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification) + [`Iso-Sat` (R4.2.T7)](CRPT_OMEGA_TOWER_R4.md#aspect-restricted-isomorphism--saturated-faithful-embedding).

*Derivation:* composed from [`Sameness` (Rω.8.D4)](CRPT_OMEGA_TOWER_Rω.md#the-sameness-schema) applied in turn to the fiber relation [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m), the instance relations [`CNF∞-BQF` (R4.1.T5)](CRPT_OMEGA_TOWER_R4.md#cnf-as-bisimulation-quotient-fixpoint) / [`Iso` (R4.2.D2)](CRPT_OMEGA_TOWER_R4.md#isomorphism) / [`Inst-Emb` (R4.2.D4)](CRPT_OMEGA_TOWER_R4.md#instantiation-as-faithful-embedding), and the status criteria of [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification); no content beyond the composition.

**Fibers.** At the element level the bisimilar tier is primitive: by [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m), x and y lie in the same canonical fiber iff x ≈ y. Two *fibers* are then isomorphic iff their internal orbit structures correspond by a ρ-respecting bijection, and one faithfully embeds in another iff its orbit structure includes into the other's — the schema, one level up from elements.

**Instances.** The three tiers are exactly the instance-level relations the algebra already supplies: bisimilar = same observable dynamics ([`CNF∞-BQF` (R4.1.T5)](CRPT_OMEGA_TOWER_R4.md#cnf-as-bisimulation-quotient-fixpoint)), isomorphic = [`Iso` (R4.2.D2)](CRPT_OMEGA_TOWER_R4.md#isomorphism), faithful-embedding = instantiation [`Inst-Emb` (R4.2.D4)](CRPT_OMEGA_TOWER_R4.md#instantiation-as-faithful-embedding). The entailment ≅ = saturated ↪ is not assumed but *proved* here by [`Iso-Sat` (R4.2.T7)](CRPT_OMEGA_TOWER_R4.md#aspect-restricted-isomorphism--saturated-faithful-embedding); ≅ ⟹ ≈ because an isomorphism transports observation traces.

**Provenance statuses (the fold-in).** Read each construct against its primary Source under the schema and the five statuses of [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification) fall out as the tiers:

| Status | Sameness to Source | Why |
|---|---|---|
| **Imported** | **isomorphic** (≅) | term, notation, and meaning preserved exactly — same structure and meaning as the source |
| **Specialized** | **faithful-embedding** (↪) | the CRPT construct is the source restricted to a domain — the same kind, embedded as a sub-construct |
| **Reframed** | **bisimilar** (≈) | maximal import with a minimal delta: observable meaning preserved, structure reframed |
| **Derived** | **isomorphic to the composite** | sameness, but to the join of its prior anchors rather than to one external source |
| **Novel** | **no sameness** to any source | incomparable: only a credited basis, which the *Novelty Note*'s "why it does not follow" certifies it is **not** the same as |

**Per-item field.** This classification is applied to every construct in the tower: each construct's header table carries a **Sameness** cell, computed from its Status by the map above — Imported `≅`, Specialized `↪`, Reframed `≈`, Derived `≅∘` (isomorphic to the composite of its anchors), Novel `∅` (no sameness to a source). The cell makes the schema's classification of each construct visible and census-auditable beside its Status, discharging the schema on the whole document set rather than in the abstract.

So the provenance system is not a separate convention bolted onto the theory: it is the sameness schema evaluated at the meta-level, with the construct on one side and its Source on the other. A misfiled status is a sameness claim that fails its tier — an "Imported" that is only bisimilar to its source has changed meaning; a "Novel" that is in fact isomorphic to a composite of its anchors is really Derived — which is precisely the defect [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification) warns of, now stated as a sameness mismatch.

In all three applications the act of classification is the same act: **to classify an object under a tier is to send it to the fiber it shares with its likenesses.** The ≈-classification of elements *is* the canonical fiber map; the ≅-classification of instances *is* the tower fibration; the sameness-to-Source classification of constructs *is* the status map. Each is a projection, and its outputs are fibers. This is not a coincidence of three constructions but one construction at three ranks — proved next.

### Fibers, Instances, and Statuses Are One Construction
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.8.T3 | `Fiber-Unif` | | **Novel** | ∅ |
**Synopsis:** The three targets of the sameness schema are not three kinds of object but one — a fiber of a recursive projection — appearing at three successive applications of ρ up the tower. To classify an object under the schema *is* to form the fiber it belongs to, so fibers, instances, and statuses are the same construction: statuses are fibers, instances are fibers, fibers are fibers. The three tiers (≈, ≅, ↪) are the three projections one may take; that the same construction recurs at the element, instance, and meta levels is exactly [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt) — CRPT is the recursive projection of a structure onto its discernible content — read at each level.

**Source:** CRPT; from [`Sameness` (Rω.8.D4)](CRPT_OMEGA_TOWER_Rω.md#the-sameness-schema) + [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers) + [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification) + [`Inst-Fib` (R6.3.D2)](CRPT_OMEGA_TOWER_R6.md#instance-theory-fibration) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt).

*Novelty Note.* **Basis (credited):** the canonical fibers [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m), the instance fibration [`Inst-Fib` (R6.3.D2)](CRPT_OMEGA_TOWER_R6.md#instance-theory-fibration), the sectioning [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers), the statuses [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification), the schema [`Sameness` (Rω.8.D4)](CRPT_OMEGA_TOWER_Rω.md#the-sameness-schema), and [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt). **New:** the identification of fibers, instances, and statuses as one construction — a fiber of recursive projection — instantiated at three successive applications of ρ up the tower, so that the sameness schema classifies a single kind of object. **Why it does not follow:** the basis defines three separate fiberings at three different ranks (R1, R6, Rω) and never identifies them as the same construction; the identification, and that classification *is* projection-to-fiber, is the contribution.

For each level the sameness-quotient is a recursive projection whose fibers are exactly the schema-classes:

**(i) Element level (R1).** By [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m), x ≈ y iff x and y lie in the same canonical fiber. The classifying map is ρ_M itself, and its fibers are the ≃_M-classes. *Classifying an element by ≈ = sending it to its ρ_M-fiber.*

**(ii) Instance level (R6).** By [`Inst-Fib` (R6.3.D2)](CRPT_OMEGA_TOWER_R6.md#instance-theory-fibration) the tower functor F fibers Inst_CRPT over ω-Cat with fibre over T the class {M : F(M) ≅ T}; two instances share a fibre iff they have isomorphic tower type, i.e. iff they are ≅ in the schema (saturated, by [`Iso-Sat` (R4.2.T7)](CRPT_OMEGA_TOWER_R4.md#aspect-restricted-isomorphism--saturated-faithful-embedding)). The classifying map is F (the projection π_CRPT), and its fibers are the iso-classes. *Classifying an instance by ≅ = sending it to its F-fiber — an instance, so classified, is a fiber.*

**(iii) Meta level (Rω).** Define the status map status(c) on constructs. By [`Sameness-App` (Rω.8.R2)](CRPT_OMEGA_TOWER_Rω.md#the-sameness-schema-applied), status(c) is the sameness-tier of c to its Source, so two constructs share a status iff they stand in the same tier to their Sources; the preimages of status are its fibers — the five provenance classes. Independently, by [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers) the self-instance's projection ρ_spec has the sections as its fibers, and every construct is an element of that self-instance. So a construct's section is a fiber and its status is a fiber. *A status is a fiber.*

In each case the classifying map ρ_level is a projection and "to classify x" is "to send x to its fiber" = the recursive-projection step. Hence fiber, instance-class, and status are the **same construction** — a fiber of ρ at the element, instance, and meta level respectively — and the sameness schema only selects which ρ (≈ → ρ_M, ≅ → F, sameness-to-Source → status/ρ_spec). Stacking the three projections up the tower (ρ_M at R1, F at R6, ρ_spec at Rω) is precisely the recursion of [`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt): each rank projects its substrate onto its discernible content, whose units are fibers. ∎

*Consequence.* "Classifying fibers, instances, and statuses" is one act performed at three ranks, not three separate classifications: the canonical fibers, the instance fibration, and the provenance system are the same construction — recursive projection to fibers — read at R1, R6, and Rω. The provenance statuses inherit, by this identity, everything proved of fibers (exhaustiveness, disjointness, census-computability), and conversely the sameness schema makes the fiber relation, the instance fibration, and the status partition a single object of study.

---

## Rω.9 — Internalizing the Imports

*Purpose.* This section refines [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) by resolving the off-document support of its primitives. A construct of status **Imported** transports an external axiom, cited in prose; in Spec-Sub it is a root (Spec-Depth 0) precisely because that support lies outside 𝒰_spec. Here the external axioms are adjoined as explicit primitives, the per-axiom footprint becomes a computable fiber, and the import structure is shown to transform naturally under reification — the imported invariants become the atoms of the reified tower. **Scope, stated honestly:** this makes the imported axiomatic payload *trackable and auditable*; it does **not** eliminate the imports. CRPT credits its foundations ([`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt)), it does not dissolve them; internalizing the imports relocates the reflexivity into the same pure-WF self-model Spec-Sub already inhabits.*

### The Import Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.9.D1 | `Imp-Sub` | 𝒰_spec⁺ | **Novel** | ∅ |
**Synopsis:** The import substrate adjoins the external axiomatic sources to the self-substrate as primitives. Let 𝒜_ext be the external sources cited by constructs of status Imported ([`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification)). The import-extended self-substrate is 𝒰_spec⁺ = 𝒰_spec ⊔ 𝒜_ext with an extended anchor ρ_spec⁺ that fixes each external source (ρ_spec⁺(a) = a, so 𝒜_ext ⊆ Fix(ρ_spec⁺)) and sends each Imported construct to the external axiom it transports. The roots of Spec-Sub whose support was off-document thereby acquire explicit anchors one rank below the document.

**Source:** CRPT; from [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification).

*Novelty Note.* **Basis (credited):** [`Spec-Sub` (Rω.8.D1)](CRPT_OMEGA_TOWER_Rω.md#the-specification-substrate) + [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification). **New:** the explicit adjunction of the external axiomatic sources as substrate primitives, resolving the off-document support that Spec-Sub leaves as prose citations. **Why it does not follow:** Spec-Sub reads the document as a self-instance but stops at its boundary — imports remain off-document prose; making them elements of an extended substrate is a construction, not entailed by Spec-Sub.

Spec-Sub is recovered as the restriction of 𝒰_spec⁺ to 𝒰_spec. The extension is conservative on the document: it adds elements strictly below the existing roots and changes no in-document anchor, so [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers) and the rank/depth structure are preserved; the only new fibers are the import footprints below depth 0.

### The Axiomatic Payload Map χ_imp
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Rω.9.D2 | `Ax-Map` | χ_imp : Imp → 𝒜_ext | **Novel** | ∅ |
**Synopsis:** The axiomatic payload map χ_imp sends each Imported construct to the external axiom it transports. It is **well-defined** because the Imported obligation ([`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification)) already requires a single precise source — exact transport of one external construct. It is **many-to-one, not injective**: several CRPT constructs may rest on one source, and the fiber χ_imp⁻¹(a) is exactly the **footprint** of axiom a — every construct that imports it. A construct c *inherits* a iff its ρ_spec⁺-orbit terminates at a, i.e. CNF_{spec⁺}(c) = a.

**Source:** CRPT; from [`Imp-Sub` (Rω.9.D1)](CRPT_OMEGA_TOWER_Rω.md#the-import-substrate) + [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification).

*Novelty Note.* **Basis (credited):** [`Imp-Sub` (Rω.9.D1)](CRPT_OMEGA_TOWER_Rω.md#the-import-substrate) + [`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification). **New:** the map from Imported constructs to their external axioms, with its fibers identified as per-axiom footprints and inheritance recast as orbit-termination CNF_{spec⁺}(c) = χ_imp(a). **Why it does not follow:** the Status obligation guarantees a source *exists and is precise* but does not assemble the sources into a substrate map or define inheritance as a reduction-orbit property; that is introduced here.

By [`Fiber-Unif` (Rω.8.T3)](CRPT_OMEGA_TOWER_Rω.md#fibers-instances-and-statuses-are-one-construction) the footprints are once again **fibers** — now of χ_imp, the projection onto external support. No claim is made that χ_imp detects axiom *independence* or branching: it records *which* axiom each construct transports, not the deductive geometry of the external theory, which is not visible to ρ_spec⁺.

### Axiomatic Tracking
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.9.T1 | `Imp-Track` | | **Derived** | ≅∘ |
**Synopsis:** The imported axiomatic payload is computable and auditable: the footprints {χ_imp⁻¹(a) : a ∈ 𝒜_ext} partition the Imported constructs, and 𝒜_ext together with this partition is read off the Source lines exactly as the section census is. This replaces an assumed "faithful embedding" of imports with an explicit fiber decomposition over 𝒜_ext — the import footprint is measured, not assumed.

**Source:** CRPT; from [`Ax-Map` (Rω.9.D2)](CRPT_OMEGA_TOWER_Rω.md#the-axiomatic-payload-map-χ_imp) + [`Imp-Sub` (Rω.9.D1)](CRPT_OMEGA_TOWER_Rω.md#the-import-substrate) + [`Sect-Census` (Rω.8.R1)](CRPT_OMEGA_TOWER_Rω.md#the-census-discipline).

*Derivation:* composed from [`Ax-Map` (Rω.9.D2)](CRPT_OMEGA_TOWER_Rω.md#the-axiomatic-payload-map-χ_imp) (whose fibers are the footprints) + [`Sect-Census` (Rω.8.R1)](CRPT_OMEGA_TOWER_Rω.md#the-census-discipline) (Source lines are mechanically readable); no content beyond the composition.

*Proof.* χ_imp is a total function on the Imported constructs ([`Ax-Map` (Rω.9.D2)](CRPT_OMEGA_TOWER_Rω.md#the-axiomatic-payload-map-χ_imp)), so its fibers {χ_imp⁻¹(a)} partition its domain. Each value χ_imp(c) is the external source named on c's `**Source:**` line, which the census already extracts mechanically ([`Sect-Census` (Rω.8.R1)](CRPT_OMEGA_TOWER_Rω.md#the-census-discipline)); hence 𝒜_ext and the partition are computable from the document set. The payload of any a is the cardinality and content of χ_imp⁻¹(a). ∎

*Scope.* Tracking is not elimination: the partition *measures* the imports; it does not discharge them. The well-foundedness of the document is unaffected — 𝒜_ext sits at the leaves, and no import anchor points back into the document.

### Import-Reify Naturality
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Rω.9.T2 | `Imp-Reify` | | **Derived** | ≅∘ |
**Synopsis:** Reification carries the import structure **naturally, not invariantly**. The self-instance, in its dependency reading, is pure well-founded ([`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded)), so Reify applies to it. By [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics), Fix(ρ_{Reify(M)}) = ι_M(Q_M): every fixpoint maps to a one-atom word. Since 𝒜_ext ⊆ Fix(ρ_spec⁺), the import primitives map under reification to atoms — for each external axiom a, Reify(a) ≃ ι(a). Inheritance is therefore preserved **up to the canonical inclusion ι**, not held fixed; the imported invariants become the atoms of the reified tower.

**Source:** CRPT; from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) + [`Reify-Endo` (R6.2.T3)](CRPT_OMEGA_TOWER_R6.md#reify-is-an-endofunctor-on-inst_crpt) + [`Reify-Pure-WF` (R6.13.C1)](CRPT_OMEGA_TOWER_R6.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf) + [`Imp-Sub` (Rω.9.D1)](CRPT_OMEGA_TOWER_Rω.md#the-import-substrate).

*Derivation:* composed from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) restricted to 𝒜_ext ⊆ Fix(ρ_spec⁺), with functoriality from [`Reify-Endo` (R6.2.T3)](CRPT_OMEGA_TOWER_R6.md#reify-is-an-endofunctor-on-inst_crpt) and well-foundedness preservation from [`Reify-Pure-WF` (R6.13.C1)](CRPT_OMEGA_TOWER_R6.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf); no content beyond the composition.

*Proof.* The self-instance's dependency reading is pure-WF ([`CRPT-WF` (Rω.7.T1)](CRPT_OMEGA_TOWER_Rω.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded)) and Imp-Sub adjoins only fixpoints below the leaves, so 𝒰_spec⁺ is pure-WF and Reify applies, preserving that structure ([`Reify-Pure-WF` (R6.13.C1)](CRPT_OMEGA_TOWER_R6.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf)). By [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) the fixpoints of the reified operator are exactly ι(Q_{spec⁺}), the one-atom words; restricting to 𝒜_ext ⊆ Fix(ρ_spec⁺) gives Reify(a) ≃ ι(a) for each a. Functoriality ([`Reify-Endo` (R6.2.T3)](CRPT_OMEGA_TOWER_R6.md#reify-is-an-endofunctor-on-inst_crpt)) makes the square commute: reifying the spec and then reading imports equals reading imports and then including via ι. Strict invariance fails because ι is not the identity — the substrate genuinely changes. ∎

*Consequence.* This is the earned form of the founding intuition that laws are invariants reified from an unobservable substrate: the imported axioms are the fixpoints — the invariants surviving projection ([`Min-Interp` (R1.1.R5)](CRPT_OMEGA_TOWER_R1.md#the-minimal-interpretation-of-crpt)) — and reification installs them as the atoms, the irreducible individuals, of the next level of the tower ([`Reify-Earned` (R6.5.R3)](CRPT_OMEGA_TOWER_R6.md#the-name-reification-is-earned)). The correspondence is stated up to ι and proved, not asserted.

---

## References

[1] F. Baader and T. Nipkow. *Term Rewriting and All That*. Cambridge University Press, 1998.

[2] A. Church and J. B. Rosser. "Some Properties of Conversion." *Transactions of the American Mathematical Society* 39(3):472–482, 1936.

[3] R. De Nicola and M. Hennessy. "Testing Equivalences for Processes." *Theoretical Computer Science* 34(1-2):83–133, 1984.

[4] S. Eilenberg. *Automata, Languages, and Machines*, Vol. A. Academic Press, 1974.

[5] R. Hartshorne. *Algebraic Geometry*. Graduate Texts in Mathematics 52. Springer, 1977.

[6] L. Henkin. "The Completeness of the First-Order Functional Calculus." *Journal of Symbolic Logic* 14(3):159–166, 1949.

[7] A. Katok and B. Hasselblatt. *Introduction to the Modern Theory of Dynamical Systems*. Cambridge University Press, 1995.

[8] R. Milner. *A Calculus of Communicating Systems*. Lecture Notes in Computer Science 92. Springer, 1980.

[9] M. Park. "Concurrency and Automata on Infinite Sequences." In *Theoretical Computer Science*, Lecture Notes in Computer Science 104, pp. 167–183. Springer, 1981.

[10] Terese. *Term Rewriting Systems*. Cambridge Tracts in Theoretical Computer Science 55. Cambridge University Press, 2003.

[11] P. Aczel. *Non-Well-Founded Sets*. CSLI Lecture Notes 14. Stanford, 1988.

[12] J. J. M. M. Rutten. "Universal Coalgebra: A Theory of Systems." *Theoretical Computer Science* 249(1):3–80, 2000.

[13] B. Jacobs. *Introduction to Coalgebra: Towards Mathematics of States and Observation*. Cambridge University Press, 2017.

[14] M. Droste, W. Kuich, and H. Vogler (eds.). *Handbook of Weighted Automata*. Springer, 2009.

[15] J. W. de Bakker and E. P. de Vink. *Control Flow Semantics*. MIT Press, 1996.

[16] K. Weihrauch. *Computable Analysis*. Springer, 2000.

[17] A. Kechris. *Classical Descriptive Set Theory*. Springer, 1995.


---

*End of CRPT Abstract Anchor — ω-Tower.*
*Levels R0 through Rω. Every construct appears once in its dependency-correct canonical level.*
*The structure is the theory's own self-classification and fractal theorem, realized.*
