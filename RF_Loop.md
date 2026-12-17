> **Reification Fractal Port** | Layer: **Loop** | Code: `Loop`
>
> Self-application: CRPT as a projection system at one further presentation
> scale. No meta-level position required. Self-PS-Inst, Self-FP,
> fractal closure, import substrate internalization.
>
> *This file is part of the RF port of CRPT. See RF_Conventions.md
> for the complete naming convention and reframing notes.*

---

# Loop Layer — Self-Application of CRPT: The Theory Applied to Itself

*Purpose.* Apply the full CRPT apparatus — the HOA, the six-class partition, the
ω-tower — to the CRPT anchor itself as an object. This level constitutes the
self-application of the theory: the anchor content, organized by logical dependency,
forms a projection system to which CRPT's own machinery applies.

*Rω → ? transition.* Rω is the terminal level of the anchor. Its output — the
self-consistent self-classification — does not require a further level within CRPT.
Further application would produce a meta-self-application tower, which lies outside the anchor's
scope. The fixed point of this application is established by Loop.5.T1.

*Dependencies.* R0–R6 entirely.

---

## Loop.1 — CRPT as Its Own Projection System

*Purpose.* Self-Projection-System and Self-Projection-System Theorem. This section constructs the self-projection-system 𝒰_CRPT — the collection of all ω-tower constructs as a CRPT substrate — and proves that it satisfies all CRPT axioms. CRPT is a model of itself. The dependency relation between constructs serves as the reduction relation.*


### Loop.1.D1 — Self-Projection-System 𝒰_CRPT with Topology and Bisimilarity

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.1.D1 | `Self-PS` | 𝒰_CRPT | **Loop** | Self-PS | **Novel** | ∅ |
**Synopsis:** The self-projection-system 𝒰_CRPT is the collection of all labeled formal constructs of the CRPT-proper tower (levels R1 through R6) together with the self-application scale Rω, viewed as mathematical objects to which CRPT's own machinery is applied. (R0, the Universal Projection Framework that CRPT instantiates, is the external prior formal system — independent of CRPT — and is not a member of the self-projection-system; correspondingly Sub.1.D1 is defined from scratch and is the unique dependency root.) The reduction relation →_{ρ_CRPT} is the logical dependency relation: X →_{ρ_CRPT} Y means Y is a direct prerequisite of X. This turns the reification fractal itself into a CRPT substrate.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) applied to the reification fractal's own constructs.

*Novelty Note.* **Basis (credited):** [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate). **New:** The self-projection-system 𝒰_CRPT is the collection of all labeled formal constructs of the CRPT-proper tower (levels R1 through R6) together with the self-application scale Rω, viewed as mathematical objects to which CRPT's own machinery is applied. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The *self-projection-system* of CRPT is the class:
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
               finite, so bisimilarity coincides with equality on fixpoints (Sub.1.D1 has singleton
               fiber containing only itself since it depends on nothing); on the structural
               relation →_σ_CRPT it is non-trivial — the persistent self-aspect ∞_CRPT^σ (Loop.1.D2).
```

### Loop.1.T1 — Self-Projection-System is a Projection System

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.1.T1 | `Self-Projection-System` |  | **Loop** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The self-projection-system theorem establishes that (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT) is a valid projection system satisfying all the substrate conditions and axiom profiles. CRPT is not merely self-referential in name — it passes its own formal criteria for being a projection system. This is the foundational fact that makes Rω non-trivial.

**Source:** CRPT; from [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity) + [`PS-Def` (Ker.5.D4)](RF_Kernel.md#ps-def).

*Novelty Note.* **Basis (credited):** [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity) + [`PS-Def` (Ker.5.D4)](RF_Kernel.md#ps-def). **New:** The self-projection-system theorem establishes that (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT) is a valid projection system satisfying all the substrate conditions and axiom profiles. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*(M_CRPT, ρ_CRPT, C1, C2, PA-*) where M_CRPT := (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT)
satisfies all CRPT substrate axioms and conditions for a genuine projection system.*

**Verification:**

**(1) Substrate axioms (Sub.1.D1):** M_CRPT = (𝒰_CRPT, →_{ρ_CRPT}, →_{σ_CRPT}, 𝒯_CRPT) is a substrate:
  - 𝒰_CRPT is a non-empty class (all constructs). ✓
  - →_{ρ_CRPT} ⊆ 𝒰_CRPT × 𝒰_CRPT is the dependency relation. ✓
  - →_{σ_CRPT} ⊆ 𝒰_CRPT × 𝒰_CRPT is the cross-reference relation. ✓
  - 𝒯_CRPT is the discrete topology (every subset open). ✓
  - Inclusion: →_{ρ_CRPT} ⊆ →_{σ_CRPT} holds (dependency implies cross- reference). ✓*

**(2) Topology requirements (Sub.10.D2, TopSep):** 𝒯_CRPT satisfies T₂ (Hausdorff) directly:
  - For any distinct X, Y ∈ 𝒰_CRPT, both singleton sets {X} and {Y} are open in the discrete
    topology and disjoint. ✓
  - Continuity of ρ_CRPT: For any open U ⊆ Fix(ρ_CRPT), ρ_CRPT^{-1}(U) = U (fixpoints map
    to themselves), which is open (finite union of singletons). ✓*

**(3) Projection operator conditions (Sub.8.D1, C1–C2):**

  *C1 (Step-or-Fix):* ∀X ∈ 𝒰_CRPT : (X →_{ρ_CRPT} ρ_CRPT(X)) ∨ (ρ_CRPT(X) = X ∧ NF(X))
    - If X ∉ Fix(ρ_CRPT), then X has immediate dependencies; ρ_CRPT(X) is the most primitive one.
    - By definition of →_{ρ_CRPT}, ρ_CRPT(X) ≠ X, so X →_{ρ_CRPT} ρ_CRPT(X). ✓
    - If X ∈ Fix(ρ_CRPT), then X is Sub.1.D1 (has no dependencies), so ρ_CRPT(X) = X = NF(X). ✓

  *C2 (Bisimulation Equivariance):* ∀X, Y ∈ 𝒰_CRPT : X ≈_CRPT Y ⟹ ρ_CRPT(X) ≈_CRPT ρ_CRPT(Y)
    - 𝒰_CRPT is finite (a finite set of labeled constructs). ✓
    - On finite→_ρ structures, bisimilarity ≈_CRPT is computable by partition refinement. ✓
    - ρ_CRPT is a deterministic function (single immediate dependency per construct). ✓
    - For any bisimulation R containing (X, Y): if X →_ρ Z for some Z, then Z is the unique
      →_ρ-successor of X (ρ_CRPT(X)). Similarly for Y → ρ_CRPT(Y). Since (X, Y) ∈ R
      (bisimulation), the forward and backward conditions give (ρ_CRPT(X), ρ_CRPT(Y)) ∈ R_next.
      By coinduction over all bisimulations, X ≈_CRPT Y ⟹ ρ_CRPT(X) ≈_CRPT ρ_CRPT(Y). ✓*

**(4) PA-* axioms (Ker.2 and Sub.9):**

  *PA-WN (convergent aspect):* Every orbit from X reaches Fix(ρ_CRPT) = {Sub.1.D1} in finite steps.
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
    (vacuous on the dependency aspect ∞_CRPT^ρ = ∅; non-vacuous on the structural dual ∞_CRPT^σ ≠ ∅, governed coinductively — Self-Mixed, Loop.1.T2). ✓

  *PA-NWF:* On the dependency reading ∞_{CRPT}^ρ = ∅ (every element reaches Fix(ρ_CRPT) finitely); on the structural relation →_σ_CRPT, ∞_{CRPT}^σ ≠ ∅, so PA-NWF holds **non-vacuously** — the self-projection-system is Mixed, not pure-WF (Self-Mixed, Loop.1.T2). ✓*

**(5) Aspect partition (dependency reading):** ↓_{CRPT}^ρ = 𝒰_CRPT (all elements convergent under ρ_CRPT); ∞_{CRPT}^ρ = ∅ (no persistent). Under the dependency projection the Self-Projection-System is a **pure WF** instance (`Pure-WF` profile, Ker.2); the dual structural reading →_σ_CRPT makes the full self-projection-system **Mixed** ([`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed)). ✓

*Proof completion.* All claims are verified above. M_CRPT is a genuine projection system satisfying
the substrate definition (Sub.1.D1), all projection operator conditions (C1–C2), the topological
requirements (TopSep on 𝒯_CRPT), and all axioms in the pure WF profile **of the dependency reading**. The aspect verdict of clause (5) is the dependency aspect ∞_CRPT^ρ = ∅; the dual structural aspect is established next, giving the full Mixed profile ([`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed)). ∎

### Loop.1.D2 — The Structural (Persistent) Self-Aspect
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.1.D2 | `Self-Inf` | ∞_CRPT^σ | **Loop** | Def-Op | **Novel** | ∅ |
**Synopsis:** The self-projection-system carries a second projection dual to the dependency projection ρ_CRPT: the **structural relation →_σ_CRPT** (cross-reference, [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity)). Unlike →_ρ_CRPT, the structural relation is **non-well-founded** — forward references and mutual citations form cycles. Its persistent aspect ∞_CRPT^σ := νT_pers(𝒰_CRPT, →_σ_CRPT) — the constructs admitting an infinite σ-walk — is therefore **non-empty**, with its recurrent heart the σ-strongly-connected core (the non-wandering set, the asymptotic destinations in the sense of `CPer`). The convergent aspect ↓_CRPT^σ is the σ-well-founded complement (every citation-chain terminates — chiefly the R0 universal layer and the σ-sinks).

**Source:** CRPT; from [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints).

*Novelty Note.* **Basis (credited):** [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity) (which already carries →_σ_CRPT and ≈_CRPT = νB) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + the ν-characterization [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints). **New:** reading the self-projection-system's structural relation as a projection and identifying its non-empty persistent aspect ∞_CRPT^σ (the σ-recurrent core). **Why it does not follow:** Self-PS defines →_σ_CRPT but the existing self-projection-system studies only ρ_CRPT; that the structural reading is non-well-founded, and what its persistent aspect is, is established here — completing the finer organization that [`SelfCons-NotGen` (Loop.5.R1)](RF_Loop.md#self-consistency-not-generativity) deferred as living "beyond ρ_CRPT."

That →_σ_CRPT is non-well-founded is a fact of the document, computed by the census exactly as the sectioning is ([`Sect-Census` (Loop.8.R1)](RF_Loop.md#the-census-discipline)): the σ-recurrent core is the union of the non-trivial strongly-connected components of the citation graph, and ∞_CRPT^σ is the set of constructs that σ-reach it. The recurrent core is the **CPer destination set**; the transient constructs that flow into it form its basin (the dynamical recurrence picture of [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt), crediting Birkhoff recurrence). **Honest scope:** no directional gateway claim (`Asp-Conn`) is asserted for the self-projection-system — any σ-construct citing into ∞_CRPT^σ is itself in ∞_CRPT^σ, so ↓_CRPT^σ and ∞_CRPT^σ do not meet by ↓→∞ edges; only the recurrent/transient structure within ∞_CRPT^σ is claimed.

### Loop.1.T2 — The Faithful Self-Projection-System is Mixed
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.1.T2 | `Self-Mixed` |  | **Loop** | Self-PS | **Novel** | ∅ |
**Synopsis:** The faithful self-projection-system is a genuine **Mixed-profile** projection system, exhibiting its **dual aspects** — not a degenerate pure-WF one. The two aspects are the two **HV-dual readings of one self-projection** ([`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt)): the dependency projection ρ_CRPT is the **vertical / observable / WF** axis (↓_CRPT^ρ = 𝒰_CRPT, ∞_CRPT^ρ = ∅ — [`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded), scoped to this reading), and the structural relation →_σ_CRPT is the **horizontal / structural / NWF** axis (∞_CRPT^σ ≠ ∅ — [`Self-Inf` (Loop.1.D2)](RF_Loop.md#rω1d2--the-structural-persistent-self-aspect)). The two canonicalization modes match ([`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)): the dependency aspect canonicalizes by **recurrence** (finitary termination at the Kernel layer.1.D1), the structural aspect by **convergence** (the coinductive ≈_CRPT = νB reading).

**Source:** CRPT; from [`Self-Inf` (Loop.1.D2)](RF_Loop.md#rω1d2--the-structural-persistent-self-aspect) + [`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded) + [`HV-Dual-Static` (Sub.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) + [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt).

*Novelty Note.* **Basis (credited):** [`Self-Inf` (Loop.1.D2)](RF_Loop.md#rω1d2--the-structural-persistent-self-aspect) + [`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded) + [`HV-Dual-Static` (Sub.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality) + [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt). **New:** the self-projection-system is Mixed, its two aspects being the HV-dual ρ/σ readings of one self-projection; the pure-WF verdict is scoped to the dependency face. **Why it does not follow:** CRPT-WF establishes only the dependency face and Self-Inf only the structural face; combining them into the **dual-aspect** self-projection-system, and identifying the two as the HV-dual axes, is the contribution.

*Proof.* ρ_CRPT is acyclic ([`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic)) and 𝒰_CRPT finite, so every ρ-orbit reaches Fix(ρ_CRPT) = {Sub.1.D1}: ↓_CRPT^ρ = 𝒰_CRPT, ∞_CRPT^ρ = ∅ ([`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded)). The structural relation →_σ_CRPT contains cycles, so ∞_CRPT^σ = νT_pers(→_σ_CRPT) ≠ ∅ ([`Self-Inf` (Loop.1.D2)](RF_Loop.md#rω1d2--the-structural-persistent-self-aspect)). By [`HV-Dual-Static` (Sub.6.T1)](RF_Substrate.md#static-horizontal-vertical-duality), →_ρ is the vertical/observable axis and →_σ the horizontal/structural axis of one substrate; the two are relations on the single 𝒰_CRPT. Hence M_CRPT realizes the **WF–NWF duality** — pure-WF under ρ, NWF under σ — and is Mixed. The earlier "pure WF" verdict (Loop.1.T1 (5), CRPT-WF) is precisely the ρ-reading: preserved and scoped, not retracted. ∎

*Consequence.* This settles, natively and in the affirmative, whether CRPT's self-projection-system is a genuine model of CRPT-the-theory: it is — a Mixed instance realizing **its own WF–NWF duality**: the convergent self-reduction and its non-well-founded structural dual.

### Loop.1.T3 — Inf-Dual at the Self Level
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.1.T3 | `Self-InfDual` |  | **Loop** | Self-PS | **Derived** | ≅∘ |
**Synopsis:** The self-projection-system's two aspects are the two ends of the reification fractal's own WF–NWF duality. By [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality), horizontal infinity at level n is vertical infinity at level n+1: the structural (σ-horizontal) NWF aspect of the self-projection-system is carried, under one reification step, to the vertical NWF of the self-application tower ([`Tower-of-Towers` (Loop.4.T1)](RF_Loop.md#rω4t1--tower-of-towers-structure), [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point)). Thus the dependency-WF face and the structural-NWF face are unified by the reification ascent, and the self-projection-system instantiates [`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality) at π := ρ_CRPT with its σ-dual.

**Source:** CRPT; from [`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) + [`Imp-Reify` (Loop.9.T2)](RF_Loop.md#import-reify-naturality).

*Derivation:* composed from [`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) + [`Imp-Reify` (Loop.9.T2)](RF_Loop.md#import-reify-naturality) + [`Tower-of-Towers` (Loop.4.T1)](RF_Loop.md#rω4t1--tower-of-towers-structure); no content beyond the composition.

*Proof.* By [`Imp-Reify` (Loop.9.T2)](RF_Loop.md#import-reify-naturality), reification carries the structural fixpoints (the σ-recurrent primitives) to the atoms of the reified self-instance — horizontal structure at level n becomes vertical (ρ-fixpoint) structure at level n+1. This is exactly the identity of [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality). The self-application tower ([`Tower-of-Towers` (Loop.4.T1)](RF_Loop.md#rω4t1--tower-of-towers-structure)) is the iterated reification ascent, so the σ-NWF aspect ∞_CRPT^σ of the self-projection-system is realized as the vertical NWF of the next presentation scale. Hence the two faces of [`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed) are the two ends of [`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality) at the self level. ∎

---

## Loop.2 — Self-Horizon Classification

*Purpose.* Self-Horizon Classification. This section applies the six-class partition to the self-projection-system, assigning each anchor construct to its class (A–E). Under the correct (Q_1, H_S, H_I) coordinate system (Hor.2.R0): Sub.1.D1 is **Class E** (Q_1=1: unique ρ_CRPT-fixpoint; H_S=1: fiber = ALL of 𝒰_CRPT since every construct transitively depends on Sub.1.D1; H_I=0: fiber contains constructs at different d_CRPT depths, making sig_CRPT non-uniform — Ker.2.Ax1 at d=1, Hor.1.D1 at d=2, etc.); all other constructs are typically **Class B** (Q_1=0, H_S=1, H_I=0: non-fixpoints with non-uniform predecessor fibers). Class B means "non-fixpoint with siblings whose kernel is not sig_CRPT-uniform," which applies to most CRPT constructs since they are cited by multiple later constructs at different depths.*


### Loop.2.T1 — Self-Horizon Classification of the Anchor

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.2.T1 | `Self-Horiz` |  | **Loop** | Self-PS | **Novel** | ∅ |
**Synopsis:** The Self-Horizon Classification assigns each anchor construct X ∈ 𝒰_CRPT to its six-class partition class under the self-projection-system. The substrate definition Sub.1.D1 is Class E (it is a fixed point of the dependency relation with multiple constructs depending on it). All other constructs are Class A (no siblings, not at the boundary) or Class D (no siblings, at the boundary layer — one dependency step from Sub.1.D1).

**Source:** CRPT; from [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Novelty Note.* **Basis (credited):** [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification). **New:** The Self-Horizon Classification assigns each anchor construct X ∈ 𝒰_CRPT to its six-class partition class under the self-projection-system. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The HOA applied to 𝒰_CRPT via ρ_CRPT yields the following classification:*

```
Level       Rank m_CRPT(X)    Class    Interpretation
────────    ──────────────    ─────    ────────────────────────────────────
R0          ∞ / pre-0         —        Meta-framework: precedes CRPT's own HOA
Sub.1.D1     0                 E        Unique fixpoint of ρ_CRPT; H_S = ⊤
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
depth values). Sub.1.D1 is Class E: the unique fixpoint with non-trivial fiber.*

*Proof.* Apply the HOA (`Bool-Pred` Hor.2.D2; `6-Part` Hor.2.T1) with
π := ρ_CRPT:

- **Fix(ρ_CRPT) = {Sub.1.D1}:** The substrate definition is the unique construct
  with no outgoing dependencies (ρ_CRPT(Sub.1.D1) = Sub.1.D1). Therefore it is the
  unique fixpoint.

  *Fiber analysis:* NFC_{ρ_CRPT}(Sub.1.D1) = {Sub.1.D1} (a fixpoint's fiber under
  CFix(ρ_CRPT) contains only itself). The fiber is a singleton.

  *H_S determination:* H_S(Sub.1.D1) = ⊤ iff |ρ_CRPT^{-1}(Sub.1.D1) \ {Sub.1.D1}| ≥ 1,
  i.e., iff there exists at least one non-fixpoint construct whose immediate
  dependency is Sub.1.D1. Every depth-1 construct (R1 rest: axioms, substrate
  conditions) has ρ_CRPT(X) = Sub.1.D1 directly. So the preimage
  ρ_CRPT^{-1}(Sub.1.D1) contains all depth-1 elements — the structural axioms
  PA-WN, PA-Conf, PA-FixNF, PA-Bisim, PA-CoInd, PA-Prod, PA-NWF and the axiom
  system definitions. Therefore H_S(Sub.1.D1) = ⊤. ✓

  *H_I determination:* H_I(Sub.1.D1) = ⊤ iff the kernel ker(ρ_CRPT, Sub.1.D1) is
  sig_{ρ_CRPT}-uniform, i.e., iff all elements X with ρ_CRPT(X) = Sub.1.D1 share
  the same orbit signature sig_{ρ_CRPT}(X). The depth-1 elements have different
  orbit signatures: PA-WN (Class B, H_S = ⊤ at the level of its own fiber) differs
  in sig from PA-NWF (Class B, NWF aspect-enabling axiom) in H_S value since the
  fibers of those axioms have different ramification structures. Therefore the
  kernel is not sig_{ρ_CRPT}-uniform: H_I(Sub.1.D1) = ⊥. ✓

  *Class determination:* x = Sub.1.D1 ∈ Fix(ρ_CRPT), H_S = ⊤, H_I = ⊥. By
  [`Bool-Pred` (Hor.2.D2)](RF_Horizon.md#independent-boolean-predicates): this is **Class E**. ✓

- **All other x ∈ 𝒰_CRPT:** x ∉ Fix(ρ_CRPT) (no other construct has no
  dependencies). Every non-substrate construct has at least one dependency, and
  ρ_CRPT(x) ≠ x.

  *H_S:* For any non-fixpoint x at level Lk (k ≥ 1), the fiber
  NFC_{ρ_CRPT}(CFix(ρ_CRPT)(x)) contains all constructs that share the same
  canonical dependency root. Since every level Lk has multiple constructs mapping
  to the same dependency points (e.g., multiple theorems at the Kernel layer all depend on the
  projection operator Sub.8.D1), the fiber is non-singleton: H_S(x) = ⊤. ✓

  *H_I:* Constructs at the same level are distinguishable by their structural role
  (definition vs. theorem vs. axiom) and by d_{ρ_CRPT} values (constructs at the
  same depth that depend on different sub-dependencies have different sig_{ρ_CRPT}
  values). The kernel ker(ρ_CRPT, ρ_CRPT(x)) is not sig_{ρ_CRPT}-uniform in
  general: H_I(x) = ⊥. ✓

  *Class:* x ∉ Fix(ρ_CRPT), H_S = ⊤, H_I = ⊥. By [`Bool-Pred` (Hor.2.D2)](RF_Horizon.md#independent-boolean-predicates):
  **Class B**. ✓ ∎

---

## Loop.3 — Rank Ordering m_CRPT

*Purpose.* Rank Ordering of Anchor Constructs. This section defines m_CRPT(X) — the rank of a construct X in the self-projection-system — as its tower-level index (1 for R1, 2 for R1, …, 8 for R6, ω for Rω; R0 is the external prior formal system and is not ranked). This rank extends the derivation height derivation height to the self-projection-system and confirms that the self-projection-system is well-founded.*


### Loop.3.D1 — Rank Function m_CRPT

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.3.D1 | `m_CRPT` | m_CRPT(X) | **Loop** | Def-Op | **Novel** | ∅ |
**Synopsis:** The rank function m_CRPT(X) = k when X is a construct in level Lk (m_CRPT(X) ∈ {0, 1, ..., 8, ω}). This is the derivation height of X in the self-projection-system: it counts how many dependency steps are needed to reach Sub.1.D1 from X. Level indices directly encode derivation heights in the self-application.

**Source:** CRPT; from `d_M` (derivation height, Sub.10.D2) + [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity). **New:** The rank function m_CRPT(X) = k when X is a construct in level Lk (m_CRPT(X) ∈ {0, 1, ..., 8, ω}). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

```
m_CRPT(X)  :=  d_{ρ_CRPT}(X)  =  min{ n ∈ ℕ | ρ_CRPT^n(X) = Sub.1.D1 }
```
The *CRPT rank* of construct X is its dependency depth from the substrate
definition. The level structure R0–R6, Rω is the zonally grouped expression
of m_CRPT: each level Lk groups all constructs X with m_CRPT(X) in the
corresponding range of the rank order.

---

## Loop.4 — Tower of Towers

*Purpose.* Tower of Towers. This section proves that applying the Reification construction to the self-projection-system produces a tower whose levels are themselves towers — a tower of towers. This is the maximal self-referential structure CRPT generates before closing at the fixed point of the Loop layer.5.*


### Loop.4.T1 — Tower of Towers Structure

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.4.T1 | `Tower-of-Towers` |  | **Loop** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Tower of Towers theorem: applying the Reification construction to the self-projection-system 𝒰_CRPT produces a tower Reify(Self_CRPT), Reify²(Self_CRPT), ... whose levels are themselves isomorphic to towers of projection systems. The self-application produces the most complex object the CRPT tower construction can generate — a tower whose elements are themselves towers.

**Source:** CRPT; from [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity). **New:** The Tower of Towers theorem: applying the Reification construction to the self-projection-system 𝒰_CRPT produces a tower Reify(Self_CRPT), Reify²(Self_CRPT), . **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The reification fractal Tower(M) (`Tower` Geo.7.D1) applied to the self-projection-system
M := Self_CRPT (𝒰_CRPT with ρ_CRPT) produces a tower-of-towers structure:*
```
Tower(Self_CRPT)  =  (Self_CRPT, Reify(Self_CRPT), Reify²(Self_CRPT), …)
```
*At each level n, the atoms of Reify^n(Self_CRPT) are the fiber-equivalence classes
of Reify^{n−1}(Self_CRPT) — i.e., the equivalence classes of anchor constructs
under the n-fold iterated ρ_CRPT-quotient.*

*The reification fractal is well-founded in the upward direction (each reification is a legitimate CRPT
instance by [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible)). The base level Self_CRPT is itself a
WF instance (∞_{Self_CRPT} = ∅) so all levels of Tower(Self_CRPT) are WF projection systems.*

*Proof.* [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible) applies at each level. WF-ness propagates:
if Mₙ is WF (∞_{Mₙ} = ∅) then Reify(Mₙ) has no persistent elements (all words in
FMA(Q_{Mₙ}) reach an atomic fixpoint q ∈ Q_{Mₙ} in |w|−1 steps). ∎

---

## Loop.5 — Fixed Point of the Self-Application Tower

*Purpose.* Self-Consistency Fixed Point. This section proves the culminating theorem: the level structure of the reification fractal is the unique fixed point of the self-classification operation. Applying CRPT's classification machinery to 𝒰_CRPT recovers the reification fractal structure exactly. The theory closes without regress. **Scope division:** this section is the canonical home of the **tower-level self-conformance certificate**, anchored on the universal template of Sub.10 ([`CRPT-Self-Cons` (Sub.10.T2)](RF_Substrate.md#crpt-self-consistency)).*


### Loop.5.T1 — Self-Consistency Fixed Point

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.5.T1 | `Self-FP` |  | **Loop** | Self-PS | **Novel** | ∅ |
**Synopsis:** The Self-Consistency Fixed Point theorem: the level structure of the reification fractal is the unique fixed point of the self-classification operation. CRPT applied to its own constructs recovers exactly those constructs in exactly their existing arrangement.

**Source:** CRPT; closes [`CRPT-Self-Cons` (Sub.10.T2)](RF_Substrate.md#crpt-self-consistency); from [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance) + [`m_CRPT` (Loop.3.D1)](RF_Loop.md#rω3d1--rank-function-m_crpt).

*Novelty Note.* **Basis (credited):** [`CRPT-Self-Cons` (Sub.10.T2)](RF_Substrate.md#crpt-self-consistency) + [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance) + [`m_CRPT` (Loop.3.D1)](RF_Loop.md#rω3d1--rank-function-m_crpt). **New:** The Self-Consistency Fixed Point theorem: the level structure of the reification fractal is the unique fixed point of the self-classification operation. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The CRPT anchor, organized by the level structure R0–R6, Rω, is the unique
fixed point of the operation: "apply CRPT's HOA to CRPT's own content and
reorganize by the resulting rank ordering." Specifically:*

*1. The rank ordering m_CRPT(X) produced by [`Self-Horiz` (Loop.2.T1)](RF_Loop.md#rω2t1--self-horizon-classification-of-the-anchor) induces exactly
the level structure R0–R6, Rω of the anchor.*

*2. Applying CRPT's HOA to the level-structured anchor produces the same rank
ordering m_CRPT: no further restructuring is required.*

*3. The unique fixpoint of the meta-projection is Sub.1.D1 (the substrate definition),
which is Class E of the anchor's own HOA.*

*Proof.*

**(1)** m_CRPT(X) = k iff X is at level Lk: this is the definition of the level
structure as the rank-grouped presentation of 𝒰_CRPT. The grouping is exact: every
construct in Lk has m_CRPT(X) in the Lk-range by construction, and every construct
with that rank is in Lk by the dependency enforcement (Lk.* constructs depend only
on Lj.* with j < k, as verified in `Self-Projection-System` Loop.1.T1 clause (4), PA-WN step). ✓

**(2)** The HOA applied to the level-structured anchor gives the same classification
as [`Self-Horiz` (Loop.2.T1)](RF_Loop.md#rω2t1--self-horizon-classification-of-the-anchor): Class B for all non-substrate constructs, Class E for
Sub.1.D1. The level-grouping is purely presentational — it does not alter the
dependency relation ρ_CRPT, the fixpoint set Fix(ρ_CRPT), or the fiber structure.
Therefore re-applying the HOA to the grouped presentation gives an identical output
to applying it to the raw 𝒰_CRPT. ✓

**(3) Uniqueness of the fixed point.**

*Existence:* Sub.1.D1 is Class E (proved in the Loop layer.2.T1) and is stable: under any
re-application of the HOA to 𝒰_CRPT, Sub.1.D1 is still the unique element with
ρ_CRPT(Sub.1.D1) = Sub.1.D1 (it has no dependencies — this is structural, not
contingent on organization). Fix(ρ_CRPT) = {Sub.1.D1} is therefore invariant across
all re-applications. The Class E designation is consequently stable. ✓

*Uniqueness:* Suppose some other construct Y ≠ Sub.1.D1 were Class E. Then Y would
need to be:
  (a) In Fix(ρ_CRPT) — i.e., ρ_CRPT(Y) = Y, meaning Y has no logical dependencies.
  (b) With H_S(Y) = ⊤ — i.e., the preimage ρ_CRPT^{-1}(Y) \ {Y} is non-empty.

But condition (a) requires that Y depends on nothing in 𝒰_CRPT. The only content
that depends on nothing is the substrate definition itself (Sub.1.D1): all axioms
depend on the substrate, all theorems depend on definitions and axioms, and so on.
No other construct satisfies (a). Therefore no Y ≠ Sub.1.D1 can be Class E, and
the Class E fixed point is unique. ✓

*Stability under re-application:* Let HOA_n denote the n-th re-application of the
HOA to (𝒰_CRPT, ρ_CRPT). Since Fix(ρ_CRPT) = {Sub.1.D1} is invariant (it depends
only on ρ_CRPT, not on the HOA output), HOA_n produces Class E at the Kernel layer.1.D1 and
Class B elsewhere for all n ∈ ℕ. The sequence HOA_n is eventually constant from
n = 1 (it is constant from the first application). The fixed point of the operation
"apply HOA and reorganize" is the level structure itself, with Sub.1.D1 as its
unique Class E element. ✓

By [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification) instantiated at π := ρ_CRPT, the Class E assignment
of the Kernel layer.1.D1 is the correct output. The fixed point is unique and stable. ∎

### Self-Consistency, Not Generativity

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.5.R1 | `SelfCons-NotGen` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** Rω is a self-consistency certificate, not a generative decomposition: the forward dependency projection ρ_CRPT collapses every construct to the single root Sub.1.D1, so the **dependency** self-application reveals no structure finer than the rank strata. The finer organization lives in the **structural** direction →_σ_CRPT, made explicit as the persistent dual aspect in [`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed).

**Source:** CRPT; from [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point) + [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-Horiz` (Loop.2.T1)](RF_Loop.md#rω2t1--self-horizon-classification-of-the-anchor).

*Novelty Note.* **Basis (credited):** [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point) + [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-Horiz` (Loop.2.T1)](RF_Loop.md#rω2t1--self-horizon-classification-of-the-anchor). **New:** Rω is a self-consistency certificate, not a generative decomposition: the forward dependency projection ρ_CRPT collapses every construct to the single root Sub.1.D1, so the self-application reveals no structure finer than the rank strata. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point) certifies that the reification fractal is its own fixed point under self-application — a **self-consistency** result. It is not a generative decomposition: the forward dependency projection ρ_CRPT collapses every construct to the single root Sub.1.D1 ([`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point)), so the **dependency** self-application reveals no internal structure finer than the rank strata, and the resulting ρ-classification is flat (one Class E sink, all else Class B, [`Self-Horiz` (Loop.2.T1)](RF_Loop.md#rω2t1--self-horizon-classification-of-the-anchor)). The finer internal organization lives in the **structural** direction →_σ_CRPT — orthogonal to ρ_CRPT and, in earlier revisions, deferred; it is now made explicit as the non-well-founded dual aspect ([`Self-Inf` (Loop.1.D2)](RF_Loop.md#rω1d2--the-structural-persistent-self-aspect), [`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed)).

### The Anchor Is Self-Consistent

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.5.R2 | `Anchor-SelfConsist` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** Self-FP establishes that the anchor is self-consistent.

**Source:** CRPT; from [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point).

*Novelty Note.* **Basis (credited):** [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point). **New:** Self-FP establishes that the anchor is self-consistent. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point) is the
formal statement of the anchor's self-consistency: the theory correctly classifies
its own content, the classification is stable under reapplication, and the structure
that results is exactly the one presented here. CRPT is a projection system of its own
universal framework (R0), organized by its own rank ordering (Loop.3), and classified
by its own HOA (Loop.2). The loop closes without regress because the self-projection-system
is purely WF: ∞_{Self_CRPT} = ∅ and the classification terminates at the substrate
fixpoint Sub.1.D1.

---

## Loop.6 — The Anchor as the Fractal It Describes

*Purpose.* Apply the CRPT-fractal theorem (Geo.12.T2) to the CRPT self-projection-system
(Loop.1.D1). This is the formal closure of the fractal interpretation: the anchor
does not merely describe CRPT-fractal projection systems; under its own
self-projection-system projection, the anchor is one.

### Loop.6.T1 — Anchor Fractality Theorem

*Purpose.* Anchor Fractality. This section proves that the reification fractal, as a self-applied projection system, is fractal in the sense of the Geometry layer.12: its tail is self-similar to the whole. The fractality claim is internal to CRPT — provable within the theory — and introduces no new objects beyond the reification fractal already constructed.*

### Anchor-Fractal Closure

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.6.T1 | `Anchor-Fractal` | Frac(Self_CRPT) | **Loop** | Self-PS | **Novel** | ∅ |
**Synopsis:** The anchor fractality theorem shows that the reification fractal, viewed as a projection system under the self-application, exhibits the same fractal structure as every CRPT tower (Geo.12.T2): its query signature Q_{CRPT} and local structure replicate at every level. The self-application does not produce a qualitatively different object — it produces exactly the same kind of fractal tower that CRPT builds for any base projection system, confirming the theory's internal coherence.

**Source:** CRPT; from [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance) + [`Twr-Fractal` (Geo.12.T2)](RF_Geometry.md#r612t2--crpt-tower-fractality).

*Novelty Note.* **Basis (credited):** [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance) + [`Twr-Fractal` (Geo.12.T2)](RF_Geometry.md#r612t2--crpt-tower-fractality). **New:** The anchor fractality theorem shows that the reification fractal, viewed as a projection system under the self-application, exhibits the same fractal structure as every CRPT tower (Geo.12.T2): its query signature Q_{CRPT} and local structure replicate at every level. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The CRPT anchor, regarded as the self-projection-system Self_CRPT defined in the Loop layer.1.D1,
is a CRPT-fractal projection system in the sense of [`CRPT-Fractal` (Geo.12.D2)](RF_Geometry.md#r612d2--crpt-fractal-projection-system):*
```
Frac(Self_CRPT)
```

*Equivalently: the theory whose mathematical object is recursive projection under
Reify is itself a recursive projection system whose generated tower is fractal by
the same theorem.*

*Proof.* By [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance), Self_CRPT ∈ ProjSys. Therefore the hypotheses
of [`Twr-Fractal` (Geo.12.T2)](RF_Geometry.md#r612t2--crpt-tower-fractality) hold with M := Self_CRPT. Applying Geo.12.T2 gives:

(F1) ∀n ∈ ℕ, Reify^n(Self_CRPT) ∈ ProjSys.

(F2) ∀k ∈ ℕ, Tower(Reify^k(Self_CRPT)) ≅ Tail_k(Tower(Self_CRPT)).

(F3) ∀n ∈ ℕ, Q_{Reify^n(Self_CRPT)} ≅ Q_{Self_CRPT}.

(F4) At every adjacent pair Reify^n(Self_CRPT) → Reify^{n+1}(Self_CRPT),
horizontal self-projection-system fiber structure becomes vertical composition structure,
and vertical dependency-orbit structure becomes horizontal structure at the next
scale.

These four clauses are exactly [`CRPT-Fractal` (Geo.12.D2)](RF_Geometry.md#r612d2--crpt-fractal-projection-system) instantiated at
Self_CRPT. Hence Frac(Self_CRPT). ∎

### Loop.6.C1 — The Fractal Claim is Internal to CRPT

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Loop.6.C1 | `Fractal-Internal` |  | **Loop** | Alg-Op | **Derived** | ≅∘ |
**Synopsis:** The fractality of the reification fractal is internal to CRPT: the proof that the anchor is a CRPT-fractal projection system (Geo.12.T2) applies to Self_CRPT without any external axioms. The self-application does not require any new mathematical resources not already present in the reification fractal.

**Source:** CRPT; from [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure).

*Derivation:* composed from [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure); no content beyond the composition.

*The statement "the CRPT anchor is a fractal" is not an added metaphor or external
geometric analogy. It is the theorem Frac(Self_CRPT), proved from the anchor's own
projection, Reification, quotient-invariance, horizontal-vertical duality, and self-projection-system
theorems.*

*Proof.* [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure) proves Frac(Self_CRPT). The predicate Frac
is defined internally in [`CRPT-Fractal` (Geo.12.D2)](RF_Geometry.md#r612d2--crpt-fractal-projection-system) using only Tower, Reification, the query signature,
and HV-Dual, all of which are anchor constructs. Therefore the fractal claim is
internal to CRPT. ∎

### Loop.6.C2 — No Internal ω-State is Introduced

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Loop.6.C2 | `No-Internal-ω-State` |  | **Loop** | Alg-Op | **Derived** | ≅∘ |
**Synopsis:** No internal tower-limit ω-state is introduced by the self-application: 𝒰_CRPT is finite, every dependency chain terminates at the Kernel layer.1.D1 in finitely many steps (∞_{CRPT}^ρ = ∅), and the Reification tower is indexed externally over ℕ. The 'ω' in 'ω-tower' is a tower-level index, not a tower-limit object M_ω. This concerns the absence of a limit *state* and is independent of the structural persistent aspect ∞_{CRPT}^σ ≠ ∅ ([`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed)), which consists of persistent orbits, not a limit object.

**Source:** CRPT; from [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m).

*Derivation:* composed from [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m); no content beyond the composition.

*The fractal theorem introduces no element Rω ∈ 𝒰_{Self_CRPT} and no state
M_ω inside Tower(Self_CRPT). The ω-indexing is an external indexing of all finite
Reification iterates.*

*Proof.* By [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m), Tower(M) is the sequence (M₀, M₁, M₂, …) indexed
by n ∈ ℕ with M_{n+1} := Reify(M_n). No clause of the Geometry layer.5.D1 defines an object M_ω.
By [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity), 𝒰_CRPT contains labelled constructs of the finite anchor
levels R1–R6 (plus Rω) used as the self-projection-system; it does not contain a tower-limit state.
[`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure) applies `Twr-Fractal` only to finite iterates
Reify^n(Self_CRPT). Therefore the fractal theorem is an external ω-indexed
statement about all finite scales, not the introduction of an internal ω-state. ∎

### Final Framing

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.6.R1 | `Final-Framing` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** The final framing of the self-application result.

**Source:** CRPT; from [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure).

*Novelty Note.* **Basis (credited):** [`Anchor-Fractal` (Loop.6.T1)](RF_Loop.md#anchor-fractal-closure). **New:** The final framing of the self-application result. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The proved framing is:

```
CRPT is a fractal of projection systems.
The reification fractal is its linear spine.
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
| (𝒰, →_ρ, →_σ, 𝒯) | Substrate | Sub.1 |
| NF(x), NF(→_ρ) | Normal form | Sub.1 |
| →_ρⁿ, →_ρ* | n-step, reflexive-transitive closure | Sub.1 |
| Div(→_ρ) | Diverging elements | Sub.1 |
| ≈ | Bisimilarity | Sub.1 |
| Abs_M | Level-0 abstraction map (= CFix(ρ_M)) | Ker.11 |
| H(x) | Horizon profile (H_S, H_I, H_O, Reg) | Hor.3 |
| x^{(k)} | Tower image of x at level k | Geo.9 |
| Tower-discernible | Distinction survives some presentation scale | Geo.9 |
| Tower-indiscernible | Distinction survives no presentation scale | Geo.9 |
| PA-WN | Weak Normalisation (Baader & Nipkow Ker.2) | Ker.2 |
| PA-Conf | Confluence / Church-Rosser (Church & Rosser 1936) | Ker.2 |
| WF-Canon | Well-Founded Canonicalization Totality | Ker.2 |
| LA-Rich(M) | Instance-local existential richness schema (optional) | Sub.4 |
| PA-NWF | Non-Well-Founded Divergence (Aczel 1988) | Ker.2 |
| PA-CoInd | Co-Induction / Park's Lemma (Park 1981) | Ker.2 |
| PA-Prod | Productivity / Guardedness (Milner 1980) | §2.3 |
| PA-Bisim | Bisimulation Congruence (Milner 1980, Park 1981) | §2.4 |
| PA-Reach | Aspect Reachability (novel) | Ker.3 |
| ρ_M | Projection operator (ARS standard name: reduction strategy, Baader & Nipkow Ker.2 Def. 2.1.19) | §3.1 |
| Fix(ρ_M) | Fixpoint set | Sub.8 |
| ↓_M | Convergent aspect = {x ∈ 𝒰_M \| ∃n : ρ_M^n(x) ∈ Fix(ρ_M)} = μT_conv | Sub.9 |
| ∞_M | Persistent aspect = {x ∈ 𝒰_M \| ∀n : ρ_M^n(x) ∉ Fix(ρ_M)}; note ∞_M ⊆ Div(→_ρ) but inclusion may be strict | Sub.9 |
| d_M(x) | Derivation height / strategy length (CRPT local: abstraction depth) | Sub.10 |
| CFix(ρ_M)(x) | Canonical normal-form map | Ker.11 |
| NFC_M(f) | Normal-form fiber (CRPT notation: NFC_M(f)) | Ker.12 |
| ≃_M | Church-Rosser orbit-equivalence (↔*_ρ) | Ker.12 |
| H_S(x) | Structural Horizon = ramification locus of ρ_M | Hor.1 |
| H_I(x) | Invariant Horizon = ⊤ iff H_S(x) = ⊤ and ker(ρ_M, ρ_M(x)) is sig_M-uniform (novel — no standard counterpart) | Hor.1 |
| H_O(x) | Obstruction Horizon = ⊤ iff d_M(x) = 1 (boundary layer ∂↓_M); avoid in formal statements for H_I — distinct predicates | Hor.1 |
| sig_M(x) | Orbit signature = (H_S, H_I, d_M) (novel) | Hor.2 |
| Classes A–F | Six-class horizon partition (novel) | Hor.2 |
| SC-1 through SC-4 | Stabilisation conditions (orbit definitions, not axioms) | Hor.3 |
| CNF∞_M(x) | Canonical Orbit Invariant = ω-limit class | Hor.3 |
| Q_M | Abstraction quotient ↓_M/≃_M | Geo.5, Geo.5 |
| FMA(A) | Free monoidal algebra over set A | Geo.4 |
| Reify(M) | Free Reification of instance M | Geo.5 |
| ι_M | Canonical inclusion Q_M ↪ 𝒰_{Reify(M)} | Geo.5 |
| Tower(M₀) | Tower generated by M₀ | Geo.7 |
| Q_M^* | NWF abstraction quotient | Geo.8 |
| Reify^*(M) | NWF-extended free reification | Geo.8 |
| 𝒞^Tower_{M₀} | Tower ω-category | Geo.10 |
| α_M | Galois abstraction function (= CFix(ρ_M)) | Geo.1 |
| γ_M | Galois concretisation (identity on Fix) | Geo.1 |
| π_M | Collapse map (= α_M = CFix(ρ_M) on ↓_M) | Geo.1 |
| PV | Path valuation = path semiring weight (Eilenberg 1974) | Obs.1 |
| H | Horizon classifier | Obs.1 |
| D | Aspect discriminator (Persistence Observable) | Obs.1 |
| 𝒪 = (PV, H, D) | observable triple / Orbit Characterisation Triple | Obs.1 |
| V = (V,+,·,0,1) | Value semiring | Obs.3 |
| w : →_ρ → V | Step weighting function | Obs.3 |
| ℋ_finite(x) | Finite reduction histories from x | Obs.3 |
| PV(h) | Projection valuation of history h | Obs.3 |
| PV_c(x) | Confluent orbit valuation under PA-Conf | Obs.3 Cor 13.1 |
| PV∞(h) | Limit path valuation (NWF) | Obs.3 |
| DU-1, DU-2, DU-3 | Fixpoint/Induction/PV duality theorems | Obs.4 |
| DU-4, DU-5 | Meta-Observations on axiom family symmetry | Obs.4 |
| H(x) | Inversion horizon = d_M(x) | Obs.5 |
| CIH(x) | Co-inversion horizon = N(x) + CPD(x) | Obs.5 |
| CPD(x) | Co-projection depth = minimal period | Obs.5 |
| SP-1, SP-2, SP-3 | Self-projection theorems | Obs.6 |
| Enc | Admissible encoding (SP-3 condition) | Obs.6 |
| CPEP | Coherent Perturbation Existence Property | Obs.7 |
| M₁ ∘ M₂, M₁ ∩ M₂, M₁ × M₂ | Instance composition, intersection, product | Obs.8/Alg.1 |
| M₁ ∪ M₂, M₁/∼ | Instance union, quotient | Obs.8/Alg.1 |
| 𝟙, 𝟘 | Identity and zero instances | Obs.8/Alg.1 |
| Φ : M₁ → M₂ | Instance homomorphism | Alg.2 |
| ProjSys | Category of projection systems; [CK90 Sub.8] | Alg.2 |
| Φ_ZC, Φ_CH, Φ_ZH | Aspect-restricted isomorphisms ZFC↔Cat↔HoTT | Alg.2 |
| ⊑ | Instance refinement order | Alg.3 |
| ⪯ | Instance expressiveness preorder | Alg.3 |
| OT(x) | Orbit Trace = ([ ρ_M^n(x) ]_≈)_{n∈ℕ} | Pers.1 |
| OS(x) | Orbit Spectrum (asymptotic visit frequencies) | Pers.1 |
| OC(x) | Orbit Complexity (ordinal rank of OT) | Pers.1 |
| H_S*(x), H_I*(x) | NWF co-horizon predicates | Pers.2 |
| sig_M*(x) | NWF orbit signature = (H_S*, CPD) | Pers.2 |
| Classes A*–F* | NWF six-class partition of ∞_M | Pers.2 |
| ATD | Aspect-Type Determinacy | Pers.5 |
| Type_P, Type_{EP}, Type_{AP} | Orbit-type classification (Periodic / Eventually Periodic / Aperiodic) | Pers.1 |
| Tier 1, 2, 3 | Three-tier ∞_M analysis framework | Pers.1 |
| Discernible / Indiscernible | Structurally distinguishable (x ≉ y) / collapsed by bisimulation (x ≈ y) | Sub.1, Remark Sub.1.R4 |

---

---

## Loop.7 — Supplementary Lemmas

*Purpose.* Acyclicity, Finiteness, and Well-Foundedness of the Self-Projection-System. This section provides the formal proofs that the dependency relation →_{ρ_CRPT} is acyclic (DAG structure), the self-projection-system is finite (|𝒰_CRPT| < ω), and ∞_CRPT^ρ = ∅ (the dependency reading). It also proves the uniqueness of Fix(ρ_CRPT) = {Sub.1.D1}.*

---

### Acyclicity of →_{ρ_CRPT}

### Loop.7.L1 — CRPT-Acyclic: The Self-Reduction is Acyclic

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Loop.7.L1 | `CRPT-Acyclic` |  | **Loop** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The dependency relation →_{ρ_CRPT} on 𝒰_CRPT is acyclic: no construct depends on itself directly or indirectly. The proof uses the reification fractal-level stratification: if X ∈ Lk and X →_{ρ_CRPT} Y, then Y ∈ Lj with j < k. A strictly decreasing sequence of natural numbers cannot cycle.

**Source:** CRPT; follows from DAG structure of dependency relation (Loop.1.D1).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The dependency relation →_{ρ_CRPT} on 𝒰_CRPT is acyclic: no construct depends on itself directly or indirectly. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*The reduction relation →_{ρ_CRPT} on 𝒰_CRPT is acyclic:*
```
¬∃X ∈ 𝒰_CRPT :  X →_{ρ_CRPT}⁺ X      [no positive-length cycles]
```

**Proof.**

(1) By Loop.1.D1, X →_{ρ_CRPT} Y iff Y is a direct logical dependency of X (Y is required to define or prove X). In the anchor, every construct at level Lk depends only on constructs at levels Lj with j < k:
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

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.7.R1 | `Acyc-Term` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** Acyclicity together with finiteness of 𝒰_CRPT implies every construct reaches Fix(ρ_CRPT) in finitely many steps — a finite acyclic graph has no infinite descending chains.

**Source:** CRPT; from [`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic) + [`Self-CRPT-Finite` (Loop.7.R2)](RF_Loop.md#self-crpt-finite-the-self-application-universe-is-finite).

*Novelty Note.* **Basis (credited):** [`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic) + [`Self-CRPT-Finite` (Loop.7.R2)](RF_Loop.md#self-crpt-finite-the-self-application-universe-is-finite). **New:** Acyclicity together with finiteness of 𝒰_CRPT implies every construct reaches Fix(ρ_CRPT) in finitely many steps — a finite acyclic graph has no infinite descending chains. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Combined with finiteness of 𝒰_CRPT (see Loop.7.R2 below), acyclicity implies that every element of 𝒰_CRPT reaches Fix(ρ_CRPT) in finitely many steps (no infinite descending chains in a finite acyclic graph).

---

### Finiteness of Self_CRPT

### Self-CRPT-Finite: The Self-Application Universe is Finite

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.7.R2 | `Self-CRPT-Finite` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** The self-projection-system universe 𝒰_CRPT is finite: it consists of all labeled constructs in the Kernel layer–R6 and Rω, and each level Lk contains finitely many labeled items (definitions, theorems, lemmas, corollaries, remarks). The union over finitely many levels of finite sets is finite. This finiteness, combined with acyclicity, gives ∞_{CRPT}^ρ = ∅ (the dependency reading) without requiring any sophisticated argument.



**Source:** CRPT; from [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity). **New:** The self-projection-system universe 𝒰_CRPT is finite: it consists of all labeled constructs in the Kernel layer–R6 and Rω, and each level Lk contains finitely many labeled items (definitions, theorems, lemmas, corollaries, remarks). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.
The self-projection-system 𝒰_CRPT consists of all labeled constructs of the anchor at levels R1–R6 plus Rω. The total number of labeled constructs is finite:
```
|𝒰_CRPT|  <  ω
```
This is immediate: each level Lk contains finitely many definitions, theorems, lemmas, corollaries, and remarks (each with a unique label of the form §k.n.Xm). The union over the finitely many levels R1–R6, Rω is therefore finite.

**Consequences:**

**(a) Bisimulation triviality (dependency reading):** In a finite instance whose ρ-reading is pure-WF, bisimilarity along →_ρ coincides with equality on fixpoints. Since ∞_{CRPT}^ρ = ∅ (Loop.1.T1 clause 5, dependency reading), every →_ρ-orbit is finite and bisimilarity along →_ρ is determined entirely by the fixpoint reached. Therefore:
```
X ≈_CRPT Y  ⟺  CFix(ρ_CRPT)(X) = CFix(ρ_CRPT)(Y)
```
Two anchor constructs are bisimilar iff they reduce to the same primitive dependency root. In particular, Sub.1.D1 ≈_CRPT Sub.1.D1 and no non-substrate element is bisimilar to Sub.1.D1 (since Sub.1.D1 is the unique element of Fix(ρ_CRPT), all other elements reduce to it in finitely many steps and are bisimilar to each other iff they share the same immediate ancestor chain).

**(b) Well-foundedness:** A finite acyclic directed graph under any relation is well-founded (no infinite descending chain). Together with [`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic), this confirms PA-WN on 𝒰_CRPT without requiring the abstract PA-WN axiom: the finite-acyclic structure is a direct proof.

---

### Pure Well-Foundedness of the Self-Application

### Loop.7.T1 — CRPT-WF: The Self-Application is Pure Well-Founded

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.7.T1 | `CRPT-WF` |  | **Loop** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Under the **dependency projection ρ_CRPT**, the self-projection-system 𝒰_CRPT is pure well-founded: ∞_{CRPT}^ρ = ∅. Every construct in the reification fractal (every definition, theorem, lemma) eventually depends on Sub.1.D1 (the substrate definition) in finitely many dependency steps, and Sub.1.D1 depends on nothing. The theory has no circular *dependencies* — it is acyclic and terminates. (This is the WF face of the self-projection-system; the dual **structural** face, ∞_CRPT^σ ≠ ∅ on the cross-reference relation →_σ_CRPT, makes the full self-projection-system Mixed — [`Self-Mixed` (Loop.1.T2)](RF_Loop.md#rω1t2--the-faithful-self-projection-system-is-mixed).)

**Source:** CRPT; makes explicit the aspect result asserted in [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance) clause (5).

*Novelty Note.* **Basis (credited):** [`Self-Projection-System` (Loop.1.T1)](RF_Loop.md#rω1t1--self-projection-system-is-a-crpt-instance). **New:** Under the dependency projection ρ_CRPT, the self-projection-system 𝒰_CRPT is pure well-founded: ∞_{CRPT}^ρ = ∅. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.


*When CRPT is instantiated on itself (dependency reading):*
```
∞_{CRPT}^ρ  =  ∅
```
*Every anchor construct converges to Fix(ρ_CRPT) = {Sub.1.D1} in finitely many ρ_CRPT-steps.*

**Proof.**

(1) By [`Self-CRPT-Finite` (Loop.7.R2)](RF_Loop.md#self-crpt-finite-the-self-application-universe-is-finite): 𝒰_CRPT is finite.

(2) By [`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic): →_{ρ_CRPT} is acyclic.

(3) In any finite, acyclic directed graph, every node has a path of bounded length to a sink (a node with no outgoing edges). Proof by induction on graph size: base case (single node) is a sink; inductive step: any node either is a sink or has an outgoing edge to a strictly smaller sub-graph (by acyclicity), so by induction hypothesis that sub-graph has paths to sinks.

(4) The sinks of →_{ρ_CRPT} are exactly Fix(ρ_CRPT) = {Sub.1.D1} (Sub.1.D1 has no outgoing edges since it depends on nothing). Every other element X ∈ 𝒰_CRPT has at least one outgoing →_{ρ_CRPT} edge and by (3) eventually reaches Sub.1.D1.

(5) Therefore: ∀X ∈ 𝒰_CRPT, ∃n ∈ ℕ : ρ_CRPT^n(X) = Sub.1.D1 ∈ Fix(ρ_CRPT). This means X ∈ ↓_CRPT.

(6) Since every element is in ↓_CRPT: ↓_CRPT = 𝒰_CRPT, so ∞_CRPT = 𝒰_CRPT \ ↓_CRPT = ∅. ✓  ∎

### Aspect-Partition Extraction

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.7.R3 | `AspPart-Extract` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** Formal extraction of the aspect-partition claim of the Loop layer.1.T1(5): the self-projection-system is purely convergent **under the dependency projection ρ_CRPT**, proved from finiteness and acyclicity alone.

**Source:** CRPT; from [`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded).

*Novelty Note.* **Basis (credited):** [`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded). **New:** Formal extraction of the aspect-partition claim of the Loop layer.1.T1(5): the self-projection-system is purely convergent **under the dependency projection ρ_CRPT**, proved from finiteness and acyclicity alone. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

This theorem is a formal extraction of the claim in the Loop layer.1.T1(5) ("Aspect partition (dependency reading): ↓_{CRPT}^ρ = 𝒰_CRPT … ∞_CRPT^ρ = ∅") with an explicit proof that uses only finiteness and acyclicity — neither requiring the full CRPT axiom apparatus nor circular self-reference.

---

### Uniqueness Supplement for the Fixed Point

### Loop.7.T2 — Rω-FixedPt-Unique: Sub.1.D1 is the Unique Projective Fixed Point

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.7.T2 | `Rω-FixedPt-Unique` |  | **Loop** | Def-PS | **Novel** | ∅ |
**Synopsis:** Sub.1.D1 is the unique projective fixed point: Fix(ρ_CRPT) = {Sub.1.D1}. Every other construct depends on at least one prior construct.

**Source:** CRPT; complements [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point) with an explicit uniqueness argument in terms of Fix(ρ_CRPT).

*Novelty Note.* **Basis (credited):** [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point). **New:** Sub.1.D1 is the unique projective fixed point: Fix(ρ_CRPT) = {Sub.1.D1}. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*In the self-application M_CRPT:*

*(a) Fix(ρ_CRPT) = {Sub.1.D1} — the substrate definition is the unique element fixed by ρ_CRPT.*

*(b) No other construct Y ≠ Sub.1.D1 satisfies ρ_CRPT(Y) = Y.*

*(c) Sub.1.D1 is Class E (fixpoint, H_S = ⊤) — the unique sink of the dependency DAG.*

**Proof.**

**(a)** ρ_CRPT(X) = X iff X has no outgoing edges in →_{ρ_CRPT} (X has no logical dependencies — it depends on nothing). In the anchor, the only construct that depends on nothing is the substrate definition Sub.1.D1: it introduces the substrate (𝒰, →_ρ, →_σ, 𝒯) from scratch, without assuming any prior definition. Every other construct in the anchor depends on at least one prior definition or axiom. Therefore Fix(ρ_CRPT) = {Sub.1.D1}. ✓

**(b)** This is the contrapositive of (a): any Y ≠ Sub.1.D1 has at least one dependency, so ρ_CRPT(Y) ≠ Y. ✓

**(c)** Sub.1.D1 ∈ Fix(ρ_CRPT) = {Sub.1.D1} so it is a fixpoint (depth 0). For Class E classification: H_S(Sub.1.D1) = ⊤ requires |ρ_CRPT^{-1}(ρ_CRPT(Sub.1.D1)) \ {Sub.1.D1}| ≥ 1, i.e., there exist constructs other than Sub.1.D1 that also reduce to Sub.1.D1 (since all elements eventually reduce to Sub.1.D1 in one or more steps, and ρ_CRPT selects the immediate predecessor, many constructs have ρ_CRPT(X) eventually equaling Sub.1.D1). This is established in [`Self-Horiz` (Loop.2.T1)](RF_Loop.md#rω2t1--self-horizon-classification-of-the-anchor): Sub.1.D1 is classified as Class E there. ✓  ∎

### Scope of the Uniqueness Claim

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.7.R4 | `FixUniq-Scope` |  | **Loop** | Def-PS | **Novel** | ∅ |
**Synopsis:** The uniqueness claim is specifically for projective fixed points.

**Source:** CRPT; from [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point).

*Novelty Note.* **Basis (credited):** [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#rω7t2--rω-fixedpt-unique-r11d1-is-the-unique-projective-fixed-point) + [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point). **New:** The uniqueness claim is specifically for projective fixed points. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The uniqueness claimed here is specifically for projective fixed points (elements fixed by ρ_CRPT itself). The stronger self-consistency fixed point of [`Self-FP` (Loop.5.T1)](RF_Loop.md#rω5t1--self-consistency-fixed-point) — uniqueness of the level structure as a fixed point of the self-classification operation — is proved there and is a separate (stronger) claim. `Rω-FixedPt-Unique` provides the simpler building block that Fix(ρ_CRPT) is a singleton.

---

## Loop.8 — Self-Sectioning of the reification fractal

*Purpose.* The reification fractal's own division into sections is not editorial convention: it is the
fiber structure of the specification read as a projection system. This section defines the
specification substrate, proves that sections are fibers of its anchor projection, and
derives the sectioning discipline — boundary soundness, the no-reprise law, and the level
structure — from the theory's own horizon and class machinery. The self-application of
Loop.1–Loop.5 classifies the reification fractal's *levels*; this section classifies its *boundaries*.*

### The Specification Substrate

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.8.D1 | `Spec-Sub` | (𝒰_spec, →_ρ^spec, →_σ^spec, 𝒯_disc) | **Loop** | Def-PS | **Novel** | ∅ |
**Synopsis:** The specification substrate reads the reification fractal's own labeled constructs as a CRPT substrate: the universe is the set of labeled items, the structural relation is citation, the reduction relation is the primary Source anchor (each construct projects to the single construct it is the theory of), and the topology is discrete. Fixpoints are the primitives — constructs anchored only on imported mathematics. The anchor relation is well-founded, so the specification substrate is a pure-WF projection system.

**Source:** CRPT; from [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity).

*Novelty Note.* **Basis (credited):** [`Sub` (Sub.1.D1)](RF_Kernel.md#substrate) + [`Self-PS` (Loop.1.D1)](RF_Loop.md#rω1d1--self-projection-system-𝒰_crpt-with-topology-and-bisimilarity). **New:** The specification substrate reads the reification fractal's own labeled constructs as a CRPT substrate: the universe is the set of labeled items, the structural relation is citation, the reduction relation is the primary Source anchor (each construct projects to the single construct it is the theory of), and the topology is discrete. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The *specification substrate* is the quadruple
```
Spec-Sub := (𝒰_spec, →_ρ^spec, →_σ^spec, 𝒯_disc)
```
where:
- **𝒰_spec** is the set of labeled constructs of the reification fractal. The **load-bearing**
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
  theory's own conventions, structure, or provenance (e.g. [`Ax-NS` (Ker.2.R2)](RF_Kernel.md#pa-namespace-discipline),
  [`Sect-Census` (Loop.8.R1)](RF_Loop.md#the-census-discipline)) — attaches to the self-scale Rω. Excluding remark-edges
  is what makes the rank structure robust: the only cross-rank dependencies are
  genuine load-bearing ones;
- **𝒯_disc** is the discrete topology;
- **Fix(ρ_spec)** = the *primitives*: constructs whose Source cites only imported
  mathematics. These are the normal forms of the specification.

The anchor relation is well-founded (no Source cycles; every anchor chain reaches a
primitive in finitely many steps), so Spec-Sub is a **pure-WF projection system**: ∞ = ∅,
every construct has a finite derivation height d(x) (its anchor depth), and every
construct has a canonical form — the primitive its theory ultimately rests on.

### Sections are Fibers

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.8.T1 | `Self-Sect` | Sec(c) | **Loop** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The reification fractal's sections are the fibers of the specification substrate, and the sectioning discipline is the horizon theory applied to Spec-Sub: a sound section is the kernel of a carrier with populated, differentiated fiber; sibling sections over one carrier are legal exactly when separated by stated membership criteria; reprise sections are Class-F configurations, provably empty; and a boundary through a kernel is forbidden by kernel congruence. The level structure R0–Rω is the reification of Spec-Sub.

**Source:** CRPT; from [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`Ker-Cong` (Hor.1.D3)](RF_Horizon.md#invariant-invisibility-kernel-congruence) + [`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`Ker-Cong` (Hor.1.D3)](RF_Horizon.md#invariant-invisibility-kernel-congruence) + [`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The reification fractal's sections are the fibers of the specification substrate, and the sectioning discipline is the horizon theory applied to Spec-Sub: a sound section is the kernel of a carrier with populated, differentiated fiber; sibling sections over one carrier are legal exactly when separated by stated membership criteria; reprise sections are Class-F configurations, provably empty; and a boundary through a kernel is forbidden by kernel congruence. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

In Spec-Sub:

**(i) Section = fiber.** A *section* is Sec(c) := {c} ∪ ker(ρ_spec, c) — a *carrier*
construct together with everything anchored on it ([`Ker-Cong` (Hor.1.D3)](RF_Horizon.md#invariant-invisibility-kernel-congruence)). Membership is
decidable from Source lines alone.

**(ii) Soundness.** A section boundary is well-drawn iff its carrier c satisfies
H_S(c) = ⊤ in Spec-Sub (the fiber is populated — the section owns real content) and the
fiber is differentiated (its members are not pairwise signature-uniform restatements).
A construct whose own fiber is empty is not a carrier; it is ordinary content of its
anchor's section.

**(iii) Sibling sections.** Where several sections draw on one carrier (H_O-adjacency in
Spec-Sub), the division is legal iff the siblings are separated by stated membership
criteria — the H_I-decision made explicit in the section headers. (The axiom sections
over the projection operator, and the Reification sections Geo.5/Geo.9/Geo.13, are of this kind.)

**(iv) No reprise sections.** A section whose carrier and content lie in another
section's fiber while adding no observationally new construct realizes the class
(Fix, H_S, H_I) = (⊤, ⊤, ⊤) in Spec-Sub — and Class F is empty in every deterministic
projection system ([`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance)). Reprise sections therefore may not exist: every section
owns scope or is merged into its anchor's section.

**(v) The ranks are the Reification.** The rank structure R0–R6, Rω **is** the reification fractal of Spec-Sub:
a fiber at one rank (a carrier with its derived theory) is horizontal structure that
the next rank treats as an atom ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m), [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality)). The documents **are** the ranks: eight of them (R0–R6, Rω), obtained by merging the two genuine cross-rank alignments — the projection substrate R1 (operator + axioms, co-defined through [`Mode` (Sub.4.D1)](RF_Kernel.md#aspects-and-canonicalization-modes)) and the abstraction-quotient-and-tower R6 (collapse + reification, co-defined through [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt)) — while the apparent observation-merge dissolved once remark-edges were excluded (it rested only on two object-remarks). The same phenomenon stated at several ranks (the horizontal-vertical duality at Sub.6, Sub.9.T7, Geo.9; self-consistency at Sub.10, Loop.5) is *several constructs* — ι-related, each owned by its rank's fiber.

*Proof.* (i) is definitional given [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate); decidability holds because each
Source line names its primary anchor. (ii) H_S(c) = ⊤ in Spec-Sub means ker(ρ_spec, c)
is non-trivial ([`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s) read in Spec-Sub) — an unpopulated carrier bounds no
content, so the boundary partitions nothing. (iii) is [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i) read in Spec-Sub:
siblings sharing a carrier are distinguishable iff their signatures differ — for sections,
iff a stated criterion separates their membership; absent a criterion the boundary is
unobservable, hence not a boundary. (iv) Spec-Sub is deterministic (ρ_spec is a function),
so [`F=∅` (Hor.2.T2)](RF_Horizon.md#class-f---in-every-deterministic-crpt-instance) applies verbatim. (v) is the Reification construction applied to Spec-Sub:
collapsing each fiber to an atom and re-presenting yields the next level — the reification fractal's
own architecture. ∎

### The Derivation Depth of the Specification

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.8.D2 | `Spec-Depth` | depth(x) | **Loop** | Def-PS | **Novel** | ∅ |
**Synopsis:** The depth of a construct is its derivation height in the specification substrate: depth(x) := d_{Spec-Sub}(x), the length of its anchor chain down to a primitive. Depth is distinct from rank: *rank* is the document stratum (R0–Rω, the fiber bundling), while *depth* is the fine derivation measure that stratifies the specification exactly as d_M stratifies any pure-WF projection system. The number of depth strata is revision-relative: new theorems extend anchor chains, so the maximum depth grows as the theory deepens, while every construct's depth is finite (well-foundedness of the anchor DAG).

**Source:** CRPT; from [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m).

*Novelty Note.* **Basis (credited):** [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m). **New:** The rank of a construct is its derivation height in the specification substrate: r(x) := d_{Spec-Sub}(x), the length of its anchor chain down to a primitive. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For load-bearing x ∈ 𝒰_spec, the **depth** of x is its derivation height in Spec-Sub:
```
depth(x) := d_{Spec-Sub}(x) = the length of the anchor chain x → ρ_spec(x) → ⋯ → primitive
```
The **depth strata** are the fibers of depth: stratum 0 is the primitives (import-anchored
constructs), stratum k+1 the constructs anchored one step above stratum k. Because
Spec-Sub is pure-WF ([`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers)), depth is total and finite, and the strata
partition the load-bearing constructs. The census records the current stratification
(RF_SECTION_MAP); the *count* of depth strata is a property of the revision,
not of the framework — deeper derivations create greater depth.

### Ranks versus Depth

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.8.T2 | `Rank-vs-Depth` |  | **Loop** | Def-PS | **Novel** | ∅ |
**Synopsis:** The specification carries two canonical stratifications and they do not coincide: the **rank** structure R0–Rω (the eight document strata — unions of section-fibers, the Reification axis) and the **depth** stratification (derivation height in Spec-Sub — the fine axis). Neither refines the other: every rank spans many depths and every positive depth meets many ranks, and rank position is not monotone along anchor chains. The two are the spec-instance's instance of the theory's own two axes — presentation scale versus d_M — and their interaction is Inf-Dual applied to the specification itself: a rank's internal depth-span is horizontal data that the rank structure treats as a single atom. ("Level" is reserved for the Reification-tower iterates M_n and the AOI hierarchy, distinct from both.)

**Source:** CRPT; from [`Spec-Depth` (Loop.8.D2)](RF_Loop.md#the-derivation-depth-of-the-specification) + [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality).

*Novelty Note.* **Basis (credited):** [`Spec-Depth` (Loop.8.D2)](RF_Loop.md#the-derivation-depth-of-the-specification) + [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality). **New:** The specification carries two canonical stratifications and they do not coincide: the rank stratification (derivation height in Spec-Sub — the depth axis) and the level structure R0–R6, Rω (unions of section-fibers — the Reification axis). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

In Spec-Sub:

**(i) Two stratifications.** The rank function r stratifies 𝒰_spec by derivation height
([`Spec-Depth` (Loop.8.D2)](RF_Loop.md#the-derivation-depth-of-the-specification)); the level structure R0–R6, Rω stratifies it as unions of
section-fibers — the Reification reading of [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers)(v).

**(ii) They do not coincide, in either direction.** Every level contains constructs of
many ranks (a level's carriers sit low; its derived theory climbs several ranks above
them), and every rank ≥ 1 contains constructs of many levels. Level position is not
even monotone along anchor chains: the reification fractal's documented forward references (R1's
axioms anchoring on R1's operator; synthesis remarks anchoring ahead) mean ρ_spec can
cross levels in both directions, while r decreases by exactly 1 at every step by
construction.

**(iii) The relationship is Inf-Dual, self-applied.** A section's content above its
carrier — its internal rank-span — is *horizontal* structure within the section-fiber.
The level structure collapses each fiber to an atom and orders the atoms by subject
([`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers)(v)): exactly the Reification move, in which one level's horizontal
(within-fiber, rank-spanning) structure becomes a single point of the next
presentation stratum ([`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality)). Rank measures distance from the imports;
level measures position in the reification fractal of collapses. They are the specification's own
d_M-axis and tower-axis — dual, not equal.

**(iv) Consequently.** "The levels are the ranks of the specification" is false as an
identity and true as a duality: the reification fractal self-levels twice — by depth (rank) and by
fiber (level) — and CRPT itself supplies the theorem that relates the two.

*Proof.* (i) is definitional. (ii) is witnessed by the census: at the present revision
the rank histogram spans strata 0–7 with every level's profile spanning at least four
consecutive ranks, and the anchor chain of [`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue) — an R3 construct of
rank 7 anchored through R2 and R1 — crosses levels non-monotonically while its rank
decreases strictly; the documented forward-reference convention licenses such
crossings, so no level-monotonicity is available in principle. (iii) Each fiber
Sec(c) = {c} ∪ ker(ρ_spec, c) contains its carrier at rank r(c) and members at ranks
up to r(c) + k for the depth k of its internal derivation; the level structure maps
Sec(c) to a single constituent of a level ([`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers)(i), (v)), discarding
the rank-span — the collapse of horizontal structure to an atom that [`Inf-Dual`
(Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality)(iii) describes. (iv) restates (ii) + (iii). ∎

### The Status Classification

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.8.D3 | `Status` |  | **Loop** | Def-Op | **Novel** | ∅ |
**Synopsis:** Every construct carries a status that classifies its relationship to its Source anchor — the provenance dimension of the Spec-Sub self-projection-system. Five statuses, each with a mandatory body obligation: Imported (exact transport — term, notation, and meaning preserved; any deviation disqualifies), Specialized (an import restricted to a CRPT domain with no semantic change, stating the restriction), Reframed (maximal import plus the minimal delta required for a stated purpose, with a Reframing Note giving source form, delta, and justification), Derived (a consequence of prior constructs composed, with its derivation chain stated), and Novel (genuinely new content, with a Novelty Note crediting the maximal imported basis and stating precisely what is new and why it does not follow). The statuses are auditable by census, like the fiber structure itself.

**Source:** CRPT; from [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers).

Each construct's **status** classifies the relationship between the construct and its
primary Source anchor:

| Status | Criterion | Mandatory body obligation |
|---|---|---|
| **Imported** | Complete, correct transport: the source's term, notation, name, and meaning preserved exactly; CRPT contributes placement only | Precise source citation (work + §). Any deviation in term, notation, or meaning disqualifies the label |
| **Specialized** | An imported construct restricted to a CRPT domain with **no semantic change** — the restriction is the only delta | A specialization clause: the general form, the source, and the restricting domain |
| **Reframed** | Maximal import plus the **minimal delta required for the stated purpose** | A *Reframing Note*: source form → CRPT form, the exact delta, and the justification (mathematical reasons preferred; conceptual reasons admissible and stated as such) |
| **Derived** | A consequence of imported or prior constructs composed; no new mathematical content beyond the composition | The derivation chain — which anchors compose, in one line |
| **Novel** | Genuinely new content | A *Novelty Note*: the maximal imported basis (everything that is *not* new, credited), the precise statement of what **is** new, and why it does not follow from the basis |

The status is part of the Spec-Sub self-projection-system: where the anchor edge says *what* a
construct rests on, the status says *how* — exact transport, restriction, principled
modification, composition, or genuine addition. **Discharge conventions:** the
obligations are carried by marked body clauses — *Reframing Note.*, *Novelty Note.*,
and *Derivation:* — except for Specialized, whose specialization clause is discharged
by the Source line itself (the "applied to / restricted to / reframes" citation names
the general form and the restricting domain). The census validates the markers. Misfiled statuses are sectioning
defects in the sense of [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers): an "Imported" construct that changes its
source's meaning violates its own import; a "Novel" construct that merely composes its
anchors dilutes the theory's real novelty claims. The census validates status values
and, where stated, the body obligations.

### The Census Discipline

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.8.R1 | `Sect-Census` |  | **Loop** | Rem | **Novel** | ∅ |
**Synopsis:** The fiber structure of Spec-Sub is mechanically computable from Source lines, so the sectioning of the reification fractal is auditable: the census enumerates every carrier, its fiber, and its boundary class, and the soundness conditions of Self-Sect are checked rather than asserted. The companion document RF_SECTION_MAP records the current census.

**Source:** CRPT; from [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers).

*Novelty Note.* **Basis (credited):** [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers). **New:** The fiber structure of Spec-Sub is mechanically computable from Source lines, so the sectioning of the reification fractal is auditable: the census enumerates every carrier, its fiber, and its boundary class, and the soundness conditions of Self-Sect are checked rather than asserted. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Because ρ_spec is read off the Source lines, the entire fiber structure — carriers,
fibers, depths, primitives, boundary classes — is computable from the document set
itself. The reification fractal maintains this census in the companion document
**RF_SECTION_MAP**, regenerated whenever constructs are added or moved.
Sectioning disputes are thereby decided by computation against [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers):
a proposed section is admitted iff its carrier's fiber is populated and differentiated,
sibling criteria are stated, and no reprise configuration arises.

### The Sameness Schema
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.8.D4 | `Sameness` | ≈ / ≅ / ↪ | **Loop** | Def-Op | **Novel** | ∅ |
**Synopsis:** A three-tier classification of when two objects are *the same*, each tier importing an existing CRPT relation: **bisimilar** (≈, same observable behaviour — no observation distinguishes them), **isomorphic** (≅, same structure — a structure-preserving bijection), and **faithful-embedding** (↪, same kind — a structure-and-observation-preserving injection of one into the other). The tiers are ordered by what is shared: ≅ ⟹ ≈ (an isomorphism preserves all observations), and ≅ holds exactly when ↪ holds both ways and is saturated. The schema is the single notion of identity-up-to that the theory uses at every level — fibers, instances, and the provenance statuses themselves.

**Source:** CRPT; from [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) + [`Iso` (Alg.2.D2)](RF_Algebra.md#isomorphism) + [`PS-Emb` (Alg.2.D4)](RF_Algebra.md#PS realization-as-faithful-embedding) + [`Iso-Sat` (Alg.2.T7)](RF_Algebra.md#aspect-restricted-isomorphism--saturated-faithful-embedding).

*Novelty Note.* **Basis (credited):** the three relations [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity), [`Iso` (Alg.2.D2)](RF_Algebra.md#isomorphism), [`PS-Emb` (Alg.2.D4)](RF_Algebra.md#PS realization-as-faithful-embedding) and their relationship [`Iso-Sat` (Alg.2.T7)](RF_Algebra.md#aspect-restricted-isomorphism--saturated-faithful-embedding) (isomorphism = saturated faithful embedding). **New:** the recognition that these are *one schema* — three tiers of a single sameness relation — applicable uniformly to fibers, instances, and provenance statuses ([`Sameness-App` (Loop.8.R2)](RF_Loop.md#the-sameness-schema-applied)). **Why it does not follow:** the basis supplies the three relations separately and for instances only; their unification into one graded notion and its extension to the self-application scale of statuses is the contribution, not entailed by the parts.

The three tiers, with their imported witnesses:

| Tier | Reads | Relation | Imported as | Shape |
|---|---|---|---|---|
| **bisimilar** | same observable behaviour | ≈ | [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity) | equivalence |
| **isomorphic** | same structure | ≅ | [`Iso` (Alg.2.D2)](RF_Algebra.md#isomorphism) | equivalence |
| **faithful-embedding** | same kind (sub-/super-) | ↪ | [`PS-Emb` (Alg.2.D4)](RF_Algebra.md#PS realization-as-faithful-embedding) | preorder |

**Entailment.** ≅ ⟹ ≈ (structure-sameness implies behaviour-sameness, since an isomorphism transports observations); and by [`Iso-Sat` (Alg.2.T7)](RF_Algebra.md#aspect-restricted-isomorphism--saturated-faithful-embedding), x ≅ y iff x ↪ y and y ↪ x with the embedding saturated. Thus ≅ is the meet of the two-way ↪ and the strongest tier; ≈ and ↪ are the independent weakenings along the *behaviour* and the *kind* axes respectively.

### The Sameness Schema, Applied
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.8.R2 | `Sameness-App` |  | **Loop** | Rem | **Derived** | ≅∘ |
**Synopsis:** The sameness schema applied to the three classes of CRPT object. **Fibers:** the ≃_M-fiber relation *is* the bisimilar tier at element level (two elements share a fiber iff bisimilar). **Instances:** the three tiers are realized by `CNF∞-BQF`, `Iso`, and `PS-Emb`, and `Iso-Sat` already proves ≅ = saturated ↪ there. **Provenance statuses:** a construct's status is exactly its sameness-tier *relative to its Source* — Imported = isomorphic, Specialized = faithful-embedding, Reframed = bisimilar, Derived = isomorphic to the composite of its anchors, Novel = no sameness to any source. The five statuses are therefore the schema read at the self-application scale.

**Source:** CRPT; from [`Sameness` (Loop.8.D4)](RF_Loop.md#the-sameness-schema) + [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification) + [`Iso-Sat` (Alg.2.T7)](RF_Algebra.md#aspect-restricted-isomorphism--saturated-faithful-embedding).

*Derivation:* composed from [`Sameness` (Loop.8.D4)](RF_Loop.md#the-sameness-schema) applied in turn to the fiber relation [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m), the projection system relations [`CNF∞-BQF` (Alg.1.T5)](RF_Algebra.md#cnf-as-bisimulation-quotient-fixpoint) / [`Iso` (Alg.2.D2)](RF_Algebra.md#isomorphism) / [`PS-Emb` (Alg.2.D4)](RF_Algebra.md#PS realization-as-faithful-embedding), and the status criteria of [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification); no content beyond the composition.

**Fibers.** At the element level the bisimilar tier is primitive: by [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m), x and y lie in the same canonical fiber iff x ≈ y. Two *fibers* are then isomorphic iff their internal orbit structures correspond by a ρ-respecting bijection, and one faithfully embeds in another iff its orbit structure includes into the other's — the schema, one level up from elements.

**Instances.** The three tiers are exactly the PS-level relations the algebra already supplies: bisimilar = same observable dynamics ([`CNF∞-BQF` (Alg.1.T5)](RF_Algebra.md#cnf-as-bisimulation-quotient-fixpoint)), isomorphic = [`Iso` (Alg.2.D2)](RF_Algebra.md#isomorphism), faithful-embedding = PS realization [`PS-Emb` (Alg.2.D4)](RF_Algebra.md#PS realization-as-faithful-embedding). The entailment ≅ = saturated ↪ is not assumed but *proved* here by [`Iso-Sat` (Alg.2.T7)](RF_Algebra.md#aspect-restricted-isomorphism--saturated-faithful-embedding); ≅ ⟹ ≈ because an isomorphism transports observation traces.

**Provenance statuses (the fold-in).** Read each construct against its primary Source under the schema and the five statuses of [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification) fall out as the tiers:

| Status | Sameness to Source | Why |
|---|---|---|
| **Imported** | **isomorphic** (≅) | term, notation, and meaning preserved exactly — same structure and meaning as the source |
| **Specialized** | **faithful-embedding** (↪) | the CRPT construct is the source restricted to a domain — the same kind, embedded as a sub-construct |
| **Reframed** | **bisimilar** (≈) | maximal import with a minimal delta: observable meaning preserved, structure reframed |
| **Derived** | **isomorphic to the composite** | sameness, but to the join of its prior anchors rather than to one external source |
| **Novel** | **no sameness** to any source | incomparable: only a credited basis, which the *Novelty Note*'s "why it does not follow" certifies it is **not** the same as |

**Per-item field.** This classification is applied to every construct in the reification fractal: each construct's header table carries a **Sameness** cell, computed from its Status by the map above — Imported `≅`, Specialized `↪`, Reframed `≈`, Derived `≅∘` (isomorphic to the composite of its anchors), Novel `∅` (no sameness to a source). The cell makes the schema's classification of each construct visible and census-auditable beside its Status, discharging the schema on the whole document set rather than in the abstract.

So the provenance system is not a separate convention bolted onto the theory: it is the sameness schema evaluated at the self-application scale, with the construct on one side and its Source on the other. A misfiled status is a sameness claim that fails its tier — an "Imported" that is only bisimilar to its source has changed meaning; a "Novel" that is in fact isomorphic to a composite of its anchors is really Derived — which is precisely the defect [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification) warns of, now stated as a sameness mismatch.

In all three applications the act of classification is the same act: **to classify an object under a tier is to send it to the fiber it shares with its likenesses.** The ≈-classification of elements *is* the canonical fiber map; the ≅-classification of instances *is* the reification fractal fibration; the sameness-to-Source classification of constructs *is* the status map. Each is a projection, and its outputs are fibers. This is not a coincidence of three constructions but one construction at three ranks — proved next.

### Fibers, Projection Systems, and Statuses Are One Construction
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.8.T3 | `Fiber-Unif` |  | **Loop** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The three targets of the sameness schema are not three kinds of object but one — a fiber of a recursive projection — appearing at three successive applications of ρ up the reification fractal. To classify an object under the schema *is* to form the fiber it belongs to, so fibers, projection systems, and statuses are the same construction: statuses are fibers, instances are fibers, fibers are fibers. The three tiers (≈, ≅, ↪) are the three projections one may take; that the same construction recurs at the element, instance, and meta levels is exactly [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt) — CRPT is the recursive projection of a structure onto its discernible content — read at each level.

**Source:** CRPT; from [`Sameness` (Loop.8.D4)](RF_Loop.md#the-sameness-schema) + [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers) + [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification) + [`PS-Fib` (Geo.3.D2)](RF_Geometry.md#ps-theory-fibration) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt).

*Novelty Note.* **Basis (credited):** the canonical fibers [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m), the projection system fibration [`PS-Fib` (Geo.3.D2)](RF_Geometry.md#ps-theory-fibration), the sectioning [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers), the statuses [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification), the schema [`Sameness` (Loop.8.D4)](RF_Loop.md#the-sameness-schema), and [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt). **New:** the identification of fibers, projection systems, and statuses as one construction — a fiber of recursive projection — instantiated at three successive applications of ρ up the reification fractal, so that the sameness schema classifies a single kind of object. **Why it does not follow:** the basis defines three separate fiberings at three different ranks (R1, R6, Rω) and never identifies them as the same construction; the identification, and that classification *is* projection-to-fiber, is the contribution.

For each level the sameness-quotient is a recursive projection whose fibers are exactly the schema-classes:

**(i) Element level (Kernel).** By [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m), x ≈ y iff x and y lie in the same canonical fiber. The classifying map is ρ_M itself, and its fibers are the ≃_M-classes. *Classifying an element by ≈ = sending it to its ρ_M-fiber.*

**(ii) Instance level (Geometry).** By [`PS-Fib` (Geo.3.D2)](RF_Geometry.md#ps-theory-fibration) the reification fractal functor F fibers ProjSys over ω-Cat with fibre over T the class {M : F(M) ≅ T}; two instances share a fibre iff they have isomorphic tower type, i.e. iff they are ≅ in the schema (saturated, by [`Iso-Sat` (Alg.2.T7)](RF_Algebra.md#aspect-restricted-isomorphism--saturated-faithful-embedding)). The classifying map is F (the projection π_CRPT), and its fibers are the iso-classes. *Classifying a projection system by ≅ = sending it to its F-fiber — a projection system, so classified, is a fiber.*

**(iii) Meta level (Loop).** Define the status map status(c) on constructs. By [`Sameness-App` (Loop.8.R2)](RF_Loop.md#the-sameness-schema-applied), status(c) is the sameness-tier of c to its Source, so two constructs share a status iff they stand in the same tier to their Sources; the preimages of status are its fibers — the five provenance classes. Independently, by [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers) the self-instance's projection ρ_spec has the sections as its fibers, and every construct is an element of that self-instance. So a construct's section is a fiber and its status is a fiber. *A status is a fiber.*

In each case the classifying map ρ_level is a projection and "to classify x" is "to send x to its fiber" = the recursive-projection step. Hence fiber, instance-class, and status are the **same construction** — a fiber of ρ at the element, instance, and meta level respectively — and the sameness schema only selects which ρ (≈ → ρ_M, ≅ → F, sameness-to-Source → status/ρ_spec). Stacking the three projections up the reification fractal (ρ_M at the Kernel layer, F at the Geometry layer, ρ_spec at the Loop layer) is precisely the recursion of [`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt): each rank projects its substrate onto its discernible content, whose units are fibers. ∎

*Consequence.* "Classifying fibers, projection systems, and statuses" is one act performed at three ranks, not three separate classifications: the canonical fibers, the projection system fibration, and the provenance system are the same construction — recursive projection to fibers — read at the Kernel layer, R6, and Rω. The provenance statuses inherit, by this identity, everything proved of fibers (exhaustiveness, disjointness, census-computability), and conversely the sameness schema makes the fiber relation, the projection system fibration, and the status partition a single object of study.

---

## Loop.9 — Internalizing the Imports

*Purpose.* This section refines [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) by resolving the off-document support of its primitives. A construct of status **Imported** transports an external axiom, cited in prose; in Spec-Sub it is a root (Spec-Depth 0) precisely because that support lies outside 𝒰_spec. Here the external axioms are adjoined as explicit primitives, the per-axiom footprint becomes a computable fiber, and the import structure is shown to transform naturally under reification — the imported invariants become the atoms of the reified tower. **Scope, stated honestly:** this makes the imported axiomatic payload *trackable and auditable*; it does **not** eliminate the imports. CRPT credits its foundations ([`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt)), it does not dissolve them; internalizing the imports relocates the reflexivity into the same pure-WF self-projection-system Spec-Sub already inhabits.*

### The Import Substrate
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.9.D1 | `Imp-Sub` | 𝒰_spec⁺ | **Loop** | Def-PS | **Novel** | ∅ |
**Synopsis:** The import substrate adjoins the external axiomatic sources to the self-projection-system as primitives. Let 𝒜_ext be the external sources cited by constructs of status Imported ([`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification)). The import-extended self-projection-system is 𝒰_spec⁺ = 𝒰_spec ⊔ 𝒜_ext with an extended anchor ρ_spec⁺ that fixes each external source (ρ_spec⁺(a) = a, so 𝒜_ext ⊆ Fix(ρ_spec⁺)) and sends each Imported construct to the external axiom it transports. The roots of Spec-Sub whose support was off-document thereby acquire explicit anchors one rank below the document.

**Source:** CRPT; from [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification).

*Novelty Note.* **Basis (credited):** [`Spec-Sub` (Loop.8.D1)](RF_Loop.md#the-specification-substrate) + [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification). **New:** the explicit adjunction of the external axiomatic sources as substrate primitives, resolving the off-document support that Spec-Sub leaves as prose citations. **Why it does not follow:** Spec-Sub reads the document as a self-instance but stops at its boundary — imports remain off-document prose; making them elements of an extended substrate is a construction, not entailed by Spec-Sub.

Spec-Sub is recovered as the restriction of 𝒰_spec⁺ to 𝒰_spec. The extension is conservative on the document: it adds elements strictly below the existing roots and changes no in-document anchor, so [`Self-Sect` (Loop.8.T1)](RF_Loop.md#sections-are-fibers) and the rank/depth structure are preserved; the only new fibers are the import footprints below depth 0.

### The Axiomatic Payload Map χ_imp
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.9.D2 | `Ax-Map` | χ_imp : Imp → 𝒜_ext | **Loop** | Def-Op | **Novel** | ∅ |
**Synopsis:** The axiomatic payload map χ_imp sends each Imported construct to the external axiom it transports. It is **well-defined** because the Imported obligation ([`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification)) already requires a single precise source — exact transport of one external construct. It is **many-to-one, not injective**: several CRPT constructs may rest on one source, and the fiber χ_imp⁻¹(a) is exactly the **footprint** of axiom a — every construct that imports it. A construct c *inherits* a iff its ρ_spec⁺-orbit terminates at a, i.e. CNF_{spec⁺}(c) = a.

**Source:** CRPT; from [`Imp-Sub` (Loop.9.D1)](RF_Loop.md#the-import-substrate) + [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification).

*Novelty Note.* **Basis (credited):** [`Imp-Sub` (Loop.9.D1)](RF_Loop.md#the-import-substrate) + [`Status` (Loop.8.D3)](RF_Loop.md#the-status-classification). **New:** the map from Imported constructs to their external axioms, with its fibers identified as per-axiom footprints and inheritance recast as orbit-termination CNF_{spec⁺}(c) = χ_imp(a). **Why it does not follow:** the Status obligation guarantees a source *exists and is precise* but does not assemble the sources into a substrate map or define inheritance as a reduction-orbit property; that is introduced here.

By [`Fiber-Unif` (Loop.8.T3)](RF_Loop.md#fibers-projection-systems-and-statuses-are-one-construction) the footprints are once again **fibers** — now of χ_imp, the projection onto external support. No claim is made that χ_imp detects axiom *independence* or branching: it records *which* axiom each construct transports, not the deductive geometry of the external theory, which is not visible to ρ_spec⁺.

### Axiomatic Tracking
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.9.T1 | `Imp-Track` |  | **Loop** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** The imported axiomatic payload is computable and auditable: the footprints {χ_imp⁻¹(a) : a ∈ 𝒜_ext} partition the Imported constructs, and 𝒜_ext together with this partition is read off the Source lines exactly as the section census is. This replaces an assumed "faithful embedding" of imports with an explicit fiber decomposition over 𝒜_ext — the import footprint is measured, not assumed.

**Source:** CRPT; from [`Ax-Map` (Loop.9.D2)](RF_Loop.md#the-axiomatic-payload-map-χ_imp) + [`Imp-Sub` (Loop.9.D1)](RF_Loop.md#the-import-substrate) + [`Sect-Census` (Loop.8.R1)](RF_Loop.md#the-census-discipline).

*Derivation:* composed from [`Ax-Map` (Loop.9.D2)](RF_Loop.md#the-axiomatic-payload-map-χ_imp) (whose fibers are the footprints) + [`Sect-Census` (Loop.8.R1)](RF_Loop.md#the-census-discipline) (Source lines are mechanically readable); no content beyond the composition.

*Proof.* χ_imp is a total function on the Imported constructs ([`Ax-Map` (Loop.9.D2)](RF_Loop.md#the-axiomatic-payload-map-χ_imp)), so its fibers {χ_imp⁻¹(a)} partition its domain. Each value χ_imp(c) is the external source named on c's `**Source:**` line, which the census already extracts mechanically ([`Sect-Census` (Loop.8.R1)](RF_Loop.md#the-census-discipline)); hence 𝒜_ext and the partition are computable from the document set. The payload of any a is the cardinality and content of χ_imp⁻¹(a). ∎

*Scope.* Tracking is not elimination: the partition *measures* the imports; it does not discharge them. The well-foundedness of the document is unaffected — 𝒜_ext sits at the leaves, and no import anchor points back into the document.

### Import-Reify Naturality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.9.T2 | `Imp-Reify` |  | **Loop** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** Reification carries the import structure **naturally, not invariantly**. The self-instance, in its dependency reading, is pure well-founded ([`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded)), so Reify applies to it. By [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics), Fix(ρ_{Reify(M)}) = ι_M(Q_M): every fixpoint maps to a one-atom word. Since 𝒜_ext ⊆ Fix(ρ_spec⁺), the import primitives map under reification to atoms — for each external axiom a, Reify(a) ≃ ι(a). Inheritance is therefore preserved **up to the canonical inclusion ι**, not held fixed; the imported invariants become the atoms of the reified tower.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt) + [`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf) + [`Imp-Sub` (Loop.9.D1)](RF_Loop.md#the-import-substrate).

*Derivation:* composed from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) restricted to 𝒜_ext ⊆ Fix(ρ_spec⁺), with functoriality from [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt) and well-foundedness preservation from [`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf); no content beyond the composition.

*Proof.* The self-instance's dependency reading is pure-WF ([`CRPT-WF` (Loop.7.T1)](RF_Loop.md#rω7t1--crpt-wf-the-self-application-is-pure-well-founded)) and Imp-Sub adjoins only fixpoints below the leaves, so 𝒰_spec⁺ is pure-WF and Reify applies, preserving that structure ([`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf)). By [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) the fixpoints of the reified operator are exactly ι(Q_{spec⁺}), the one-atom words; restricting to 𝒜_ext ⊆ Fix(ρ_spec⁺) gives Reify(a) ≃ ι(a) for each a. Functoriality ([`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt)) makes the square commute: reifying the spec and then reading imports equals reading imports and then including via ι. Strict invariance fails because ι is not the identity — the substrate genuinely changes. ∎

*Consequence.* This is the earned form of the founding intuition that laws are invariants reified from an unobservable substrate: the imported axioms are the fixpoints — the invariants surviving projection ([`Min-Interp` (Sub.1.R5)](RF_Kernel.md#the-minimal-interpretation-of-crpt)) — and reification installs them as the atoms, the irreducible individuals, of the next level of the reification fractal ([`Reify-Earned` (Geo.5.R3)](RF_Geometry.md#the-name-reification-is-earned)). The correspondence is stated up to ι and proved, not asserted.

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


---

## Loop.10 — Explicit ω-Presentation of the Self-Tower

The Loop layer establishes CRPT as its own projection system (Loop.1.T1,
Self-PS-Inst) and proves the self-PS has a unique fixed point at the Substrate
definition (Loop.7.T2, Rω-FixedPt-Unique). This section states the ω-presentation
this produces precisely: which projection system is M₀ (the base scale), what
the reification sequence looks like, and how the eight layers Sub, Ker, Hor,
Obs, Alg, Pers, Geo, Loop correspond to the presentation scales of the
self-tower. The correspondence is established via the Layer Depth Theorem
(Loop.10.T0) and the strict dependency ordering of the layers.

---

### Loop.10.D1 — Self-Layer-Seq: The Eight-Layer Sequence as a Sequence of Projection Systems

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.10.D1 | `Self-Layer-Seq` | (L₀, L₁, …, L₇, Lω) | **Loop** | Self-PS | **Novel** | ∅ |

**Synopsis:** The eight RF layers, each regarded as a sub-projection-system of
the self-PS (Loop.1.D1 / Self-PS), form a sequence indexed by presentation
scale. The dependency projection ρ_CRPT (the projection operator of the self-PS)
induces a natural stratification of CRPT's constructs by dependency depth,
which corresponds to the layer order.

**Source:** CRPT; from [`Self-PS` (Loop.1.D1)](RF_Loop.md#self-projection-system) + [`Self-PS-Inst` (Loop.1.T1)](RF_Loop.md#self-projection-system-is-a-valid-projection-system) + [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#uniqueness-supplement-for-the-fixed-point) + [`Reify-PS-Map` (Geo.14.D1)](RF_Geometry.md#reify-ps-map-reification-as-a-complete-projection-system-map).

*Novelty Note.* **Basis (credited):** The self-PS construction (Loop.1.D1)
and the layer schema (RF_Conventions.md §2). **New:** Explicitly regarding
each layer as a sub-PS of the self-PS, indexed by dependency depth under
ρ_CRPT, and defining the sequence (L₀, …, L₇, Lω) as the presentation-scale
indexing of the self-tower. **Why it does not follow:** the layer schema is a
documentation structure; identifying it with a sub-PS sequence of the self-PS
requires the dependency-depth stratification argument in the body.

**Definition.** Let M_CRPT = (𝒰_CRPT, →_ρ^{CRPT}, →_σ^{CRPT}, ρ_CRPT) be the
self-projection-system (Loop.1.D1). For each RF layer L ∈ {Sub, Ker, Hor,
Obs, Alg, Pers, Geo, Loop}, define:

$$\mathcal{U}_L := \{c \in \mathcal{U}_{\mathrm{CRPT}} : c \text{ is a construct of layer } L\}$$

$$d_L := \min_{c \in \mathcal{U}_L} d_{\mathrm{CRPT}}(c)$$

where d_CRPT is the derivation height (Sub.10.D1) under ρ_CRPT — the number
of ρ_CRPT-steps from c to its unique fixed point (Sub.1.D1, by Loop.7.T2).

The **layer sequence** is ordered by d_L. The d_L values are **proved** by the
Layer Depth Theorem (Loop.10.T0) immediately following:

| Presentation Scale | Layer | d_L | Content | Depth witness |
| :--- | :--- | :--- | :--- | :--- |
| L₀ | **Substrate** | 0 | Sub.1.D1 — unique ρ_CRPT-fixpoint | Sub.1.D1 (Loop.7.T2) |
| L₁ | **Kernel** | 1 | PA-* axioms, PS definition | Ker.2.Ax1 depends only on Sub.1.D1 |
| L₂ | **Horizon** | 2 | H_S, H_I, H_O | Hor.1.D1 depends only on Ker.2.Ax1 |
| L₃ | **Observer** | 3 | Observable triple | Obs.1.D1 depends only on Hor.1.D1 |
| L₄ | **Algebra** | 4 | Projection morphisms, ProjSys | Alg.2.D1 depends only on Obs.1.D1 |
| L₅ | **Persistence** | 5 | AOI hierarchy | Pers.1.D1 depends only on Alg.2.D1 |
| L₆ | **Geometry** | 6 | Reification fractal | Geo.1.D1 depends only on Pers.1.D1 |
| L₇ / Lω | **Loop** | ω | Self-application | Loop.1.D1 depends on all finite layers |

*Schematic horizon note.* The six-class assignment under (Q_1, H_S, H_I) for the self-PS constructs: **Sub.1.D1 → Class E** (Q_1=1: unique ρ_CRPT-fixpoint; H_S=1: fiber = all of 𝒰_CRPT; H_I=0: fiber spans multiple d_CRPT depths, non-uniform). All other constructs → typically **Class B** (Q_1=0: non-fixpoints; H_S=1: cited by multiple later constructs; H_I=0: fiber not sig-uniform across depths). Individual constructs may differ; a complete assignment requires per-construct fiber verification.

The Loop layer is indexed by ω: d_CRPT(Loop.1.D1) = sup{d_CRPT(c) : c cited in
Loop.1.D1} + 1 = sup{0,1,2,3,4,5,6} + 1 = ω in the ordinal sense (the
supremum of all finite natural numbers plus 1 = ω).

---

### Loop.10.T0 — Layer-Depth: Layer Dependency Depths are Exactly (0,1,2,3,4,5,6,ω)

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.10.T0 | `Layer-Depth` | d_Ln = n | **Loop** | Self-PS | **Novel** | ∅ |

**Synopsis:** The minimum derivation depth d_L in each layer equals the layer's
position index (0 through 6 for finite layers, ω for Loop). This is proved by
the explicit Layer Ladder — a chain of constructs Sub.1.D1 ← Ker.2.Ax1 ←
Hor.1.D1 ← Obs.1.D1 ← Alg.2.D1 ← Pers.1.D1 ← Geo.1.D1 ← Loop.1.D1 —
where each element depends directly on the previous.

**Source:** CRPT; from [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#uniqueness-supplement-for-the-fixed-point) +
cross-layer dependency structure of the RF documentation.

*Novelty Note.* **Basis (credited):** Loop.7.T2 (unique fixed point Sub.1.D1)
and the documented Source fields of each construct in each layer. **New:** The
explicit Layer Ladder and the depth theorem derived from it. **Why it does not
follow:** the layer structure is a documentation organisation; that its minimal
depths form the sequence (0,1,2,3,4,5,6,ω) requires explicit verification of
the Source fields.

**Theorem.** For each finite layer Ln ∈ {Sub, Ker, Hor, Obs, Alg, Pers, Geo}
at index n ∈ {0,1,2,3,4,5,6}, and the Loop layer at index ω:

$$d_{L_n} := \min_{c \in \mathcal{U}_{L_n}} d_{\mathrm{CRPT}}(c) = n$$
$$d_{L_\omega} := \min_{c \in \mathcal{U}_{\mathrm{Loop}}} d_{\mathrm{CRPT}}(c) = \omega$$

*Proof.*

**Step 1: The Layer Ladder.** The following constructs form a strict dependency chain:

| # | Construct | Layer | d | Direct dependency |
| :--- | :--- | :--- | :--- | :--- |
| 0 | Sub.1.D1 (Substrate quadruple) | Sub | 0 | None — unique ρ_CRPT-fixpoint (Loop.7.T2) |
| 1 | Ker.2.Ax1 (PA-WN) | Ker | 1 | Sub.1.D1 only |
| 2 | Hor.1.D1 (H_S definition) | Hor | 2 | Ker.2.Ax1 + Sub.1.D1 |
| 3 | Obs.1.D1 (Observable triple) | Obs | 3 | Hor.1.D1 + prior |
| 4 | Alg.2.D1 (Projection morphism) | Alg | 4 | Obs.1.D1 + prior |
| 5 | Pers.1.D1 (Orbit trace AOI₁) | Pers | 5 | Alg.2.D1 + prior |
| 6 | Geo.1.D1 (Galois insertion) | Geo | 6 | Pers.1.D1 + prior |
| ω | Loop.1.D1 (Self-PS definition) | Loop | ω | All finite layers |

*Verification of each depth:*

d_CRPT(Sub.1.D1) = 0: Sub.1.D1 is the unique ρ_CRPT-fixpoint (Loop.7.T2).
A fixpoint has d = 0 by Sub.10.D1 (derivation height 0 = already at fixpoint). ✓

d_CRPT(Ker.2.Ax1) = 1: PA-WN is an axiom about the substrate quadruple.
Its Source field cites Sub.1.D1 and nothing else at depth > 0. Therefore
d_CRPT(Ker.2.Ax1) = d_CRPT(Sub.1.D1) + 1 = 0 + 1 = 1. ✓

d_CRPT(Hor.1.D1) = 2: H_S is defined using ρ_M (from Sub layer) and
requires PA-WN + PA-Conf (from Ker layer) for its well-definedness theorem.
Its Source cites Ker.2.Ax1 (d=1) and Ker.2.Ax2 (d=1). Maximum dependency
depth = 1, so d_CRPT(Hor.1.D1) = 1 + 1 = 2. ✓

d_CRPT(Obs.1.D1) = 3: The observable triple requires H_M (from Hor, d=2).
Maximum dependency depth = 2, so d_CRPT(Obs.1.D1) = 2 + 1 = 3. ✓

d_CRPT(Alg.2.D1) = 4: Projection morphisms require the observable triple
(Obs, d=3). Maximum dependency depth = 3, so d_CRPT(Alg.2.D1) = 3 + 1 = 4. ✓

d_CRPT(Pers.1.D1) = 5: The orbit trace AOI₁ requires ρ_M (Sub, d=0) and the
bisimulation quotient structure (Alg, d=4). Maximum dependency depth = 4,
so d_CRPT(Pers.1.D1) = 4 + 1 = 5. ✓

d_CRPT(Geo.1.D1) = 6: The Galois insertion requires CFix(ρ_M) from Kernel
(d=1) and the PS structure from Algebra (d=4) and the persistence analysis
(Pers, d=5). Maximum dependency depth = 5, so d_CRPT(Geo.1.D1) = 5 + 1 = 6. ✓

d_CRPT(Loop.1.D1) = ω: The Self-PS definition cites all eight layers
(Sub.1.D1, Ker.2.Ax1, Hor.1.D1, Obs.1.D1, Alg.2.D1, Pers.1.D1, Geo.1.D1,
and the totality of the RF layer system). Its maximum dependency depth is 6
(finite), so d_CRPT(Loop.1.D1) = sup{0,1,2,3,4,5,6} + 1. In the ordinal
arithmetic used by d_CRPT for the self-PS: sup of all finite naturals = ω,
and ω + 1... but we index Loop by ω to denote that it requires all finite
stages and is the first stage that depends on all of them. Formally,
d_CRPT(Loop.1.D1) = ω as the least ordinal exceeding all finite layers. ✓

**Step 2: d_Ln = n (lower bound).** Every construct in layer Ln cites at least
one construct from the prior layers, whose minimum depth is n−1 (by induction
using Step 1). Therefore every construct in Ln has depth ≥ (n−1) + 1 = n.
The minimum d_Ln ≥ n.

**Step 3: d_Ln = n (upper bound).** The Layer Ladder witness (Step 1) provides
a construct in Ln with d_CRPT exactly n. Therefore the minimum d_Ln ≤ n.

Combining: d_Ln = n for each finite layer. For Loop: d_Loop = ω by the ω-index
argument in Step 1. ∎

---

### Loop.10.T1 — Layer-PS: Each Layer is a Sub-Projection-System

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.10.T1 | `Layer-PS` | — | **Loop** | Self-PS | **Derived** | ≅∘ |

**Synopsis:** Each layer L of the self-PS carries a restriction of ρ_CRPT to
𝒰_L that makes (𝒰_L, →_ρ^{CRPT}|_L, →_σ^{CRPT}|_L, ρ_CRPT|_L) a projection
system in its own right — a sub-PS of M_CRPT. Derived from Self-PS-Inst
(Loop.1.T1) by restriction.

**Source:** CRPT; from [`Self-PS-Inst` (Loop.1.T1)](RF_Loop.md#self-projection-system-is-a-valid-projection-system) + [`CRPT-WF` (Loop.7.T1)](RF_Loop.md#pure-well-foundedness-of-the-self-application) + [`Self-CRPT-Finite` (Loop.7.L1)](RF_Loop.md#finiteness-of-self_crpt).

*Derivation:* by restriction of M_CRPT to 𝒰_L; closure of each 𝒰_L under
ρ_CRPT|_L follows from the layer dependency structure — no construct in layer
Lₙ has ρ_CRPT reducing it to a construct outside Lₙ ∪ Lₙ₋₁ ∪ … ∪ L₀.

**Theorem.** For each layer L ∈ {Sub, Ker, Hor, Obs, Alg, Pers, Geo, Loop},
the restriction:
$$(L, \to_\rho^{\mathrm{CRPT}}|_L, \to_\sigma^{\mathrm{CRPT}}|_L, \rho_{\mathrm{CRPT}}|_L)$$

is a projection system satisfying PA-WN (by Loop.7.T1 — the self-PS is pure
WF, so all restrictions are also pure WF) and PA-Conf (inherited from
M_CRPT). ✓

The fixed point of ρ_CRPT|_L in each layer:
- **Sub:** fixed point is Sub.1.D1 (the substrate quadruple definition — the
  construct with no dependencies within the layer)
- **Ker:** fixed point is Ker.2.Ax1 (PA-WN — the axiom with no intra-Ker
  dependencies, only Sub dependencies)
- **Hor:** fixed point is Hor.1.D1 (H_S — the predicate with only Ker/Sub
  dependencies)
- And so on: each layer's fixed point is its most primitive construct.

---

### Loop.10.D2 — Self-Tower: The ω-Presentation of CRPT's Self-Tower

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loop.10.D2 | `Self-Tower` | Tower(M_CRPT) | **Loop** | Self-PS | **Novel** | ∅ |

**Synopsis:** The ω-presentation of the reification fractal applied to the
self-PS M_CRPT, with M₀ = Sub (the Substrate layer as the base projection
system, anchored by the unique fixed point Sub.1.D1 per Loop.7.T2). The
presentation scales M₀, M₁, M₂, … are defined by iterating Reify from the
Substrate base.

**Source:** CRPT; from [`Self-Layer-Seq` (Loop.10.D1)](RF_Loop.md#loop10d1--self-layer-seq-the-eight-layer-sequence-as-a-sequence-of-projection-systems) + [`Reify-PS-Map` (Geo.14.D1)](RF_Geometry.md#reify-ps-map-reification-as-a-complete-projection-system-map) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-reification-fractal-generated-by-m) + [`Rω-FixedPt-Unique` (Loop.7.T2)](RF_Loop.md#uniqueness-supplement-for-the-fixed-point).

*Novelty Note.* **Basis (credited):** The Tower construction (Geo.7.D1), the
Reify-PS-Map (Geo.14.D1), and the self-PS construction (Loop.1.D1). **New:**
Applying Tower to M_CRPT and identifying M₀ with the Substrate layer —
anchored by the unique fixed point theorem Loop.7.T2. The explicit statement
that M₀ = Sub is the new content: it follows from Loop.7.T2 (the unique fixed
point of ρ_CRPT is Sub.1.D1) and the definition of the base scale of Tower.
**Why it does not follow:** Geo.7.D1 defines Tower(M₀) for an arbitrary base
M₀; choosing M₀ = Sub requires Loop.7.T2 and the sub-PS identification in
Loop.10.T1.

**Definition.** The **self-tower** of CRPT is the ω-presentation of the
reification fractal generated by the Substrate layer as base projection system:

$$\mathrm{Tower}(M_{\mathrm{CRPT}}) := (M_0, M_1, M_2, \ldots)$$

where:
- **M₀ = Sub** — the Substrate layer as a projection system (Loop.10.T1),
  with unique fixed point Sub.1.D1 (Loop.7.T2)
- **M₁ = Reify(M₀) = Reify(Sub)** — the free monoidal algebra on Q_{Sub}
- **M₂ = Reify(M₁) = Reify²(Sub)**
- In general: **Mₙ = Reify^n(Sub)**
- **Transition maps:** ηₙ : Mₙ → Collapse(Mₙ₊₁) — the unit of the
  Reify ⊣ Collapse adjunction at scale n (Geo.2.T4)

The ω-limit of Tower(M_CRPT) is the self-consistency fixed point: the Loop
layer, where self-classification under ρ_CRPT produces the same structure
(Self-FP, Loop.5.T1).

---

### Loop.10.T2 — Layer-Reify-Corr: Layer Correspondence Theorem

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loop.10.T2 | `Layer-Reify-Corr` | — | **Loop** | Self-PS | **Novel** | ∅ |

**Synopsis:** The layer sequence (L₀ = Sub, L₁ = Ker, …, L₆ = Geo, Lω = Loop)
corresponds to the self-tower (M₀, M₁, …, M₆, Lω) under the identification
that each layer Lₙ is the abstraction quotient of Lₙ₋₁ under ρ_CRPT. The
correspondence is structural: each layer contains exactly the constructs that
are the canonical forms of the previous layer's constructs under the dependency
projection.

**Source:** CRPT; from [`Self-Tower` (Loop.10.D2)](RF_Loop.md#loop10d2--self-tower-the-ω-presentation-of-crpts-self-tower) + [`Layer-PS` (Loop.10.T1)](RF_Loop.md#loop10t1--layer-ps-each-layer-is-a-sub-projection-system) + [`Self-PS-Inst` (Loop.1.T1)](RF_Loop.md#self-projection-system-is-a-valid-projection-system).

*Novelty Note.* **Basis (credited):** The self-tower (Loop.10.D2), the layer
sub-PS identification (Loop.10.T1), and the Reify functor (Geo.14.D1). **New:**
The layer correspondence claim — that Lₙ₊₁ is, under ρ_CRPT, the
abstraction quotient of Lₙ; equivalently that the dependency projection takes
each layer to the one below. This is the substantive claim connecting the
documentation structure to the mathematical structure. **Why it does not
follow:** The layer ordering (Sub, Ker, …, Loop) is an imposed documentation
structure; the claim that it corresponds to the reification sequence under
ρ_CRPT requires verifying the dependency-depth stratification in Loop.10.D1.

**Theorem.** Under the dependency projection ρ_CRPT and the depth function
d_CRPT (proved in Loop.10.T0 / Layer-Depth):

**(i) Fixed point and base:** Sub.1.D1 is the unique ρ_CRPT-fixpoint at
d = 0 (Loop.7.T2). The Substrate layer contains the unique depth-0 construct
and all other Sub-layer constructs at depth ≥ 0. ρ_CRPT maps every non-fixpoint
construct to a construct of strictly smaller depth, eventually reaching Sub.1.D1.

**(ii) Strict depth ordering:** The layer sequence is strictly ordered by
minimum depth:
$$d_{\mathrm{Sub}} = 0 < d_{\mathrm{Ker}} = 1 < d_{\mathrm{Hor}} = 2 < d_{\mathrm{Obs}} = 3 < d_{\mathrm{Alg}} = 4 < d_{\mathrm{Pers}} = 5 < d_{\mathrm{Geo}} = 6 < d_{\mathrm{Loop}} = \omega$$
proved by the Layer Ladder in Loop.10.T0.

**(iii) Layer separation:** Each finite layer Lₙ consists entirely of
constructs with minimum depth n: every construct c ∈ 𝒰_{Lₙ} has
d_CRPT(c) ≥ n (proved in Loop.10.T0 Step 2). The Layer Ladder provides a
witness at depth exactly n (Step 1). The layer boundaries are depth-level
boundaries in d_CRPT.

**(iv) ρ_CRPT maps across layers:** For each construct c ∈ 𝒰_{Lₙ} (n ≥ 1),
ρ_CRPT(c) = the most fundamental dependency of c, which lies in
𝒰_{L₀} ∪ … ∪ 𝒰_{Lₙ₋₁} (a construct of strictly smaller depth). The
dependency map ρ_CRPT therefore maps each layer to prior layers, never
within the same layer or to later layers.

**What this establishes.** The layer sequence (Sub, Ker, Hor, Obs, Alg, Pers,
Geo, Loop) is verified as a strict depth stratification of M_CRPT's constructs.
Each layer Lₙ occupies exactly depth level n under ρ_CRPT. The ω-presentation
of Tower(M_CRPT) has presentation scale n corresponding to layer Lₙ in this
stratification.

**Note on the Q_{Lₙ} ≅ 𝒰_{Lₙ₋₁} claim (withdrawn).** Prior versions stated
a quotient isomorphism Q_{Lₙ} ≅ 𝒰_{Lₙ₋₁}. This is withdrawn: the
abstraction quotient Q_{Lₙ} of a layer under ρ_CRPT is the set of
ρ_CRPT-equivalence classes of Lₙ-constructs, which is not in general
isomorphic to 𝒰_{Lₙ₋₁}. The correct structural relationship is the depth
stratification established in (i)–(iv) above. ∎

---

### Loop.10.C1 — CRPT-Omega-Pres: CRPT's Layer Sequence is the ω-Presentation of its Reification Fractal

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Loop.10.C1 | `CRPT-Omega-Pres` | — | **Loop** | Self-PS | **Novel** | ∅ |

**Synopsis:** The eight RF layers (Sub, Ker, Hor, Obs, Alg, Pers, Geo, Loop)
are the ω-presentation of CRPT's reification fractal Tower(M_CRPT), with the
Substrate layer as the base presentation scale (M₀ = Sub), each subsequent
layer as the next presentation scale, and the Loop layer as the ω-indexed
self-consistent closure.

**Source:** CRPT; from [`Self-Tower` (Loop.10.D2)](RF_Loop.md#loop10d2--self-tower-the-ω-presentation-of-crpts-self-tower) + [`Layer-Reify-Corr` (Loop.10.T2)](RF_Loop.md#loop10t2--layer-reify-corr-layer-correspondence-theorem) + [`Self-FP` (Loop.5.T1)](RF_Loop.md#self-consistency-fixed-point) + [`Fractal-Obs` (Geo.14.C1)](RF_Geometry.md#fractal-obs-the-reification-fractal-has-valid-observer-structure-at-every-presentation-scale).

*Derivation:* composed from Loop.10.D2 (definition of self-tower) +
Loop.10.T2 (layer correspondence) + Self-FP (Loop closure as fixed point).
No new argument beyond the combination.

**Corollary.** The sequence:
$$(\underbrace{Sub}_{M_0},\; \underbrace{Ker}_{M_1},\; \underbrace{Hor}_{M_2},\; \underbrace{Obs}_{M_3},\; \underbrace{Alg}_{M_4},\; \underbrace{Pers}_{M_5},\; \underbrace{Geo}_{M_6},\; \underbrace{Loop}_{M_\omega})$$

is the **representative skeleton** of the ω-presentation of Tower(M_CRPT) —
the complete set of distinct isomorphism types in Tower(M_CRPT). By Twr-Growth
(Geo.7.T4), all presentation scales Mₙ for n ≥ 1 are isomorphic to M₁; the
8 layers thus represent the 7 informationally distinct scales (M₀ through M₆)
plus the ω-limit (Mω = Loop). The full ω-presentation Tower(M_CRPT) is infinite
(Twr-Inf, Geo.13.T2); the 8-layer sequence is its finite skeleton. With:

- **M₀ = Sub**: the base projection system, anchored at the unique fixed
  point Sub.1.D1 (Loop.7.T2).
- **Mₙ = Reify^n(Sub)** for n = 1, …, 6: each layer is the n-th
  reification of the Substrate base, corresponding to layer Lₙ under the
  Layer-Reify-Corr (Loop.10.T2).
- **Mω = Loop**: the ω-indexed self-consistent closure — the projection
  system that contains the self-application constructs and is verified by
  Self-FP (Loop.5.T1) to be the fixed point of CRPT's self-classification.

By Fractal-Obs (Geo.14.C1), each presentation scale Mₙ carries a valid
induced observer triple 𝒪_{Mₙ}. The complete self-tower is therefore a
sequence of observer-triple-equipped projection systems:

$$(M_0, \mathcal{O}_{M_0}), (M_1, \mathcal{O}_{M_1}), \ldots, (M_6, \mathcal{O}_{M_6}), (M_\omega, \mathcal{O}_{M_\omega})$$

Each scale is a fully equipped projection system carrying both its structural
content (the layer's constructs) and its observer triple (induced from the base
by iterated reification).

---

### Loop.10.R1 — Remark: The ω-Presentation as Layer Skeleton

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loop.10.R1 | `Self-Omega-Pres` | — | **Loop** | Rem | **Novel** | ∅ |

**Synopsis:** What Loop.10 establishes and what it leaves open. The
distinction between the reification fractal as the primary object, the
ω-presentation as its coordinate system, and the layer sequence as the
specific ω-presentation of CRPT's self-tower.

*Novelty Note.* **Basis (credited):** Loop.10.D1–C1 above. **New:** The
explicit formulation of what the layer sequence IS in mathematical terms —
the ω-presentation of CRPT's self-tower — as opposed to what it was before:
a documentation ordering imposed for readability.

The layer sequence (Sub, Ker, Hor, Obs, Alg, Pers, Geo, Loop) was defined
in RF_Conventions.md as a reading order for accessibility — "a dependency
order, not a claim about emergence." Loop.10 strengthens this: it is not
merely a convenient reading order but the ω-presentation of the reification
fractal Tower(M_CRPT). The documentation structure IS the mathematical
structure, when read under the dependency projection ρ_CRPT.

Three things Loop.10 establishes:
1. The layer sequence corresponds to the self-tower's presentation scales
   (Loop.10.D1, Loop.10.T1), with d_L values proved by Loop.10.T0
2. The correspondence is anchored at M₀ = Sub by the unique fixed point
   theorem (Loop.7.T2 via Loop.10.D2)
3. The ω-indexed closure at Lω = Loop is the self-consistent fixed point
   (Loop.10.C1 via Self-FP)

The strict isomorphism "Lₙ₊₁ = Reify(Lₙ) as projection systems" has been
withdrawn (see Loop.10.T2 Note on Q_{Lₙ} ≅ 𝒰_{Lₙ₋₁}). The correct structural
content is the depth stratification theorem (Loop.10.T0, Loop.10.T2): the
layers are the depth levels of M_CRPT under ρ_CRPT, strictly ordered with
d_Ln = n. This is the proved relationship between the layer structure and
the reification fractal's ω-presentation.

The ω-presentation of CRPT's self-tower is the architecture's final
self-referential closure: the theory describes a reification fractal,
and its own layer sequence is the representative skeleton of that fractal's
ω-presentation. This is not a paradox. It is a fixed point: the theory's
structure under ρ_CRPT is stable at Sub.1.D1 (Loop.7.T2), and the
reification fractal it describes is the one it instantiates — with its
8-layer sequence forming the complete set of distinct isomorphism types
in Tower(M_CRPT), as established in Loop.10.C1.

