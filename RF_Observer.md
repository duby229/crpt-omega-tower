> **Reification Fractal Port** | Layer: **Observer** | Code: `Obs`
>
> Observer structure, path valuations, the observable triple 𝒪 = (PV, H, D),
> duality theorems, self-projection, perturbation theory.
>
> *This file is part of the RF port of CRPT. See RF_Conventions.md
> for the complete naming convention and reframing notes.*

---

# Observer Layer — Observer, Gateway, Valuation, Duality, Self-Projection, and Perturbation

## Obs.1 — The observable triple

*Purpose.* observable triple. This section defines the observable triple 𝒪_M = (O_M, Gate_M, the orbit signature) — the formal characterisation of M's observability architecture. The observer is not an external agent; it is a derived structure that reads off properties already determined by the substrate and horizon predicates.*


**Remark Obs.1.R3 (Coalgebra Foundation).** In coalgebra, an **observable** on a system is a function that extracts behavioral invariants
from computation. The observable triple 𝒪 = (PV, H, D) is a three-component **coalgebraic observable** 
that characterizes the behavioral essence of any element's orbit under ρ_M. It combines 
trajectory weighting, structural classification, and aspect membership into a unified behavioral signature.

### Connection to PA-Prod Observable
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Obs.1.R1 | `Prod-Conn` |  | **Observer** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The Observable(y) predicate used in PA-Prod is the existential shadow of the path-valuation (PV) observable: PA-Prod's Observable Contract (OC-1/OC-2) guarantees every non-fixpoint ρ_M-step carries non-zero trajectory weight, so the behavioral signature PV(orbit(x)) is well-defined on all orbits in both ↓_M and ∞_M.

**Source:** CRPT; from [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content).

*Novelty Note.* **Basis (credited):** [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content). **New:** The Observable(y) predicate used in PA-Prod is the existential shadow of the path-valuation (PV) observable: PA-Prod's Observable Contract (OC-1/OC-2) guarantees every non-fixpoint ρ_M-step carries non-zero trajectory weight, so the behavioral signature PV(orbit(x)) is well-defined on all orbits in both ↓_M and ∞_M. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The boolean predicate Observable(y)
used in Axiom [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content) is the *existential shadow* of the PV component defined
below. PA-Prod's Observable Contract (OC-1, OC-2) guarantees that every non-fixpoint
ρ_M-step carries non-zero trajectory weight, so the PV trajectory observable
PV(orbit(x)) = ∏ w(xᵢ →_ρ xᵢ₊₁) never accumulates a zero factor at non-fixpoint
steps. This ensures the behavioral signature is well-defined for all orbits in both
↓_M and ∞_M. The PS-specific Observable predicate (instantiated per OC) provides
the semantic grounding: what counts as "non-trivial content" varies by instance, but
the structural guarantee — no silent divergence, no degenerate trajectory weights —
is universal.

### Coalgebraic Observable / Behavioral Functor
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.1.D1 | `Behav-F` |  | **Observer** | Def-Op | **Imported** | ≅ |
**Synopsis:** The behavioral functor maps each projection system to its observable triple and maps each homomorphism to the corresponding map between behavioral spaces. Its naturality is scoped, not global: the semantic residue (aspect, canonical class) commutes with every projection morphism ([`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue)), while the full triple does not — PV and H are finer than ≃_M and unconstrained by the homomorphism conditions ([`Obs-Pres` (Obs.1.T3)](RF_Observer.md#observer-preservation-profile)).

**Source:** Rutten [2000] *Universal coalgebra* — coalgebraic observable / behavioural functor.

A **coalgebraic observable** on projection system M is a map:
```
𝒪 : 𝒰_M ⟶ 𝑶_M
```
where 𝑶_M is a **behavioral space** (product of observables) encoding the essential information 
about M's orbits. The observable triple's three components realize this at the syntactic level.

*Naturality, scoped.* The transformation is natural exactly on its **semantic residue**:
the (aspect, canonical-class) component π_sem commutes with every projection morphism
([`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue)). The full triple is **not** natural — no homomorphism condition
constrains PV or H ([`Obs-Pres` (Obs.1.T3)](RF_Observer.md#observer-preservation-profile)). The coalgebraic source's "natural
transformation" applies, in CRPT, to the semantic component.

### Path Valuation (Trajectory Observable)

### Path Valuation / Weighted Trajectory Observable
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.1.D2 | `PV-Obs` |  | **Observer** | Def-Op | **Reframed** | ≈ |
**Synopsis:** The point-value observer assigns a numerical observable value to each element based solely on its current projection-orbit position: the canonical form, derivation height, and horizon profile at that point. It is the simplest observer type — it sees only the element itself, not its history or context.

**Source:** Eilenberg [1974]; Droste, Kuich & Vogler [2009] — weighted path / semiring valuation, reframed as the point-value projection observable.

*Reframing Note.* **Source form:** the weighted path valuation of formal-language theory (Eilenberg [1974]; Droste–Kuich–Vogler [2009]) over arbitrary runs. **CRPT form:** the same semiring valuation taken along the canonical ρ_M-orbit. **The delta:** the path set — the orbit singled out by C1 replaces arbitrary runs; the valuation algebra transports verbatim. **Justification:** mathematical — determinism makes the orbit the canonical run, so the source theory applies without modification.

For a reduction path π = (x₀, x₁, ..., xₙ) with xᵢ the reduction relation xᵢ₊₁:
```
PV(π) := ∏ᵢ₌₀^{n-1} w(xᵢ →_ρ xᵢ₊₁) ∈ V [Behavioral Valuation / Weighted Signature]
```
where w : →_ρ → V is a **behavioral weight** (step-weighting function) valued in a semiring V, 
and ∏ is the semiring product. PV is the **trajectory observable**: the weighted accumulation 
of observable events (reduction steps) along the orbit.

**Etymology & Standard Name.** 
- **Category Theory / Coalgebra:** This is a *behavioral predicate* in the coalgebraic sense 
 (Rutten [2000] §1.2: observables extract observable properties from a system state).
- **Formal Language Theory:** PV is a *path semiring valuation* or *weighted path function* 
 (Eilenberg [1974]; Droste, Kuich & Vogler [2009]): standard in weighted automata theory.
- **Process Algebra:** PV is a *weighted behavioral trace* (Milner [1980] §2: traces are 
 observable behavior sequences).

The interpretation depends on context: 
- In unweighted form (w ≡ 1), PV counts the trajectory length.
- With weights (e.g., cost, probability), PV accumulates behavioral cost / likelihood.

### Horizon Classifier (Structural Observable)

### Horizon Classifier / Structural Observable
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.1.D3 | `HC-Obs` |  | **Observer** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** The horizon-constrained observer is a point-value observer that is additionally constrained by the horizon profile: its output changes discontinuously at the H_O boundary (depth 1) and at H_S transitions. This instances observers that react to structural branching.

**Source:** CRPT; from [`Bool-Pred` (Hor.2.D2)](RF_Horizon.md#independent-boolean-predicates) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Derivation:* the standard classifying-map pattern — an observable valued in a finite partition (Rutten [2000]) — composed with the six-class partition [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification); the mathematical content is the partition's, the classifier contributes composition only.

The function:
```
H : μT_{ρ,M} → {A, B, C, D, E, F}
```
assigns each element its **structural observable class label** from the six-class partition (Hor.2).

**H captures:** For each x ∈ ↓_M, the observable answers three structural questions:
1. Is x a fixpoint? (Q1 → Class in {A,B,C} vs {M,E,F})
2. Is ρ_M(x) ramified (multiple preimages)? (Q2: H_S(x) → Distinguishes {A,M} from {B,C,E,F})
3. Are preimages signature-indistinguishable? (Q3: H_I(x) → Distinguishes {B,E} from {C,F})

**Interpretation - Coalgebraic Structural Predicate.** 
H is a **structural observable** that classifies behavioral position (De Nicola & Hennessy [1984]): 
where does x sit in the abstraction landscape? Is it already abstracted (fixpoint)? Is it 
at a non-injective collapse point? Is the collapse ambiguous (indistinguishable)?

### Aspect Discriminator (Persistence Observable)

### Aspect Discriminator / Persistence Observable
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.1.D4 | `AD-Obs` |  | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** The aspect-dependent observer uses different observation strategies for convergent and persistent elements: induction-based observation for ↓_M elements and coinduction-based observation for ∞_M elements. This is the canonical CRPT observer, implementing the native aspect stratification at the observational level.

**Source:** CRPT; from the aspect partition (`Asp-Strat` Sub.9.D3).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The aspect-dependent observer uses different observation strategies for convergent and persistent elements: induction-based observation for ↓_M elements and coinduction-based observation for ∞_M elements. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The function:
```
D : 𝒰_M → {WF, NWF} 
D(x) := { WF if x ∈ μT_{ρ,M}, [Convergent/Well-Founded behavior]
 { NWF if x ∈ νT_{ρ,M} [Persistent/Non-Well-Founded behavior]
```

**D captures:** The **aspect membership observable** — the fundamental binary classifier 
of long-term orbital behavior: does the orbit eventually stabilize (WF), or persist indefinitely (NWF)?

**Interpretation - Coalgebraic Behavioral Discriminant.**
D is a **behavioral discriminant** in the sense of Park [1981] and Milner [1980]: it classifies 
which coinductive (persistent) or well-founded (convergent) operational semantics governs the element. 
In symbolic dynamics (Katok & Hasselblatt [1995]), this distinguishes ultimately periodic orbits (WF) 
from aperiodic ones (NWF).

### The observable triple as Unified Observable

### Coalgebraic Observable Triple
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.1.D5 | `Obs-Triple` |  | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** The observable triple 𝒪_M = (O_M, Gate_M, the orbit signature) is a formal characterisation of the observability structure inherent in instance M. It is not an external measurement device — it reveals the projection system's own internal observability architecture. O_M specifies which elements are observable; Gate_M controls access between aspects; the orbit signature assigns comparable signatures to observable elements. Together they determine which elements can be distinguished by any query in the query signature.

**Source:** CRPT; from [`PV-Obs` (Obs.1.D2)](RF_Observer.md#path-valuation--weighted-trajectory-observable) + [`HC-Obs` (Obs.1.D3)](RF_Observer.md#horizon-classifier--structural-observable) + [`AD-Obs` (Obs.1.D4)](RF_Observer.md#aspect-discriminator--persistence-observable).

*Novelty Note.* **Basis (credited):** [`PV-Obs` (Obs.1.D2)](RF_Observer.md#path-valuation--weighted-trajectory-observable) + [`HC-Obs` (Obs.1.D3)](RF_Observer.md#horizon-classifier--structural-observable) + [`AD-Obs` (Obs.1.D4)](RF_Observer.md#aspect-discriminator--persistence-observable). **New:** The observable triple 𝒪_M = (O_M, Gate_M, the orbit signature) is a formal characterisation of the observability structure inherent in instance M. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


The **observable triple** (formally,
the **coalgebraic observable**) is the unified behavioral signature:
```
𝒪 : 𝒰_M → (V × {A,B,C,D,E,F} × {WF, NWF})
𝒪(x) := (PV(orbit(x)), H(x), D(x))
```

Three components:
1. **PV(x)** — Weighted trajectory accumulation (behavioral valuation)
2. **H(x)** — Horizon structural class (position in abstraction landscape) 
3. **D(x)** — Aspect membership (convergent vs persistent)

**Invariance.** The observer is a *behaviour*, hence invariant under bisimilarity ≈
([`Bisim` (Sub.1.D6)](RF_Kernel.md#bisimulation)) — the finest substrate equivalence — and **not** under the coarser
orbit-equivalence ≃_M ([`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m)):
- For x, y ∈ ↓_M: x ≈ y ⟹ 𝒪(x) = 𝒪(y)
- For x, y ∈ ∞_M: x ≈ y ⟹ 𝒪(x) ≃_𝒪 𝒪(y), the asymptotic observable comparing ω-limit classes ≃∞ ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence), [`AOI1-BisInv` (Pers.1.T1)](RF_Persistence.md#aoi-1-bisimulation-invariance))

Because ≈ ⊆ ≃_M is *strict* ([PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence)), bisimilarity is properly finer, and
the observer separates elements *within* a single ≃_M class. Of the three components only
the aspect D(x) is ≃_M-invariant (≃_M does not cross aspects, [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m)); the
behavioural valuation PV and the horizon class H are **not** ≃_M-invariant. **Witness.** On a
forward orbit a →_ρ b →_ρ c with also d →_ρ c, all of a, b, d share the canonical form
CFix = c and so lie in one ≃_M class, yet the observer separates them. The horizon class
already distinguishes a — H(a) = A, since ρ⁻¹(b) = {a} is a single preimage — from b and d,
which are both H(b) = H(d) = B (ramified at c, kernel {b, c, d} of mixed depth). The path
valuation distinguishes the orbits by trajectory length: PV(a) = 2 while PV(b) = PV(d) = 1.
So under the unweighted observer 𝒪(a) ≠ 𝒪(b) = 𝒪(d) (b and d sit in symmetric position one
step from c and are observationally identical), and a faithful step-weighting w that separates
b →_ρ c from d →_ρ c makes all three pairwise distinct. Either way 𝒪 properly refines ≃_M —
it separates a from b within the single ≃_M class of c. The ≃_M-invariant
residue of 𝒪 is exactly the (aspect, canonical-form) datum recorded by the semantic base
[`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm); the full observer refines it.

### Coalgebraic Observable is Fully Derived / Constructible
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.1.T1 | `Obs-Const` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The observable triple 𝒪_M = (PV, H, D) is fully derived from prior definitions with no new axioms: PV from the path valuation (Obs.3), H from the six-class horizon partition (Hor.2), D from the aspect partition (Sub.9). The observer architecture is a consequence of the substrate, not an independent postulate.

**Source:** CRPT; from [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content).

*Novelty Note.* **Basis (credited):** [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content). **New:** The observable triple 𝒪_M = (PV, H, D) is fully derived from prior definitions with no new axioms: PV from the path valuation (Obs.3), H from the six-class horizon partition (Hor.2), D from the aspect partition (Sub.9). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The observable triple 𝒪 = (PV, H, D) is constructible from prior definitions without any new axioms:

*Proof.* 
- **PV Component:** Requires only a weighting function w : →_ρ → V (which may be the constant 
 function 1 in the unweighted case). Defined on finite trajectories in μT_{ρ,M} via [`PV1` (Obs.3.T1)](RF_Observer.md#pv-1-wf-existence) (WF), 
 or limiting trajectories in νT_{ρ,M} via [`PV2` (Obs.3.T2)](RF_Observer.md#pv-2-nwf-existence) (NWF). ✓
- **H Component:** Defined from H_S, H_I, derivation height via the six-class partition (Hor.2). ✓ 
- **D Component:** Defined from the aspect partition μT_{ρ,M} ∐ νT_{ρ,M} (Sub.9, [`Part` (Sub.9.T3)](RF_Kernel.md#partition)). ✓
All three components are functions defined on previously established structures. No new axioms. ✓ ∎

### Naturality of the Semantic Residue
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.1.T2 | `Obs-Nat` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The semantic projection is natural: for every projection morphism Φ : M₁ → M₂, the square Sem(Φ) ∘ π_sem^{M₁} = π_sem^{M₂} ∘ Φ commutes up to ≃ — aspects map to aspects and canonical classes to canonical classes. This is the precise naturality content of the behavioral functor; it lives on the ≃-quotient category, where Φ_E and Φ_ρ supply exactly the two commutations needed.

**Source:** CRPT; from [`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`Asp-Nat` (Geo.11.C1)](RF_Geometry.md#naturality-of-aspect-partition).

*Novelty Note.* **Basis (credited):** [`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`Asp-Nat` (Geo.11.C1)](RF_Geometry.md#naturality-of-aspect-partition). **New:** The semantic projection is natural: for every projection morphism Φ : M₁ → M₂, the square Sem(Φ) ∘ π_sem^{M₁} = π_sem^{M₂} ∘ Φ commutes up to ≃ — aspects map to aspects and canonical classes to canonical classes. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For every homomorphism Φ : M₁ → M₂ ([`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂)) and every x ∈ 𝒰_{M₁}:
```
π_sem^{M₂}(Φ(x))  =  Sem(Φ)(π_sem^{M₁}(x))
```
where Sem(Φ) maps a convergent class [x]_{≃} to [Φ(x)]_{≃} and a persistent ω-limit
class to its Φ-image. The square commutes in ProjSys_≃.

*Proof.* **Aspect component:** Φ preserves the aspect partition ([`Asp-Nat` (Geo.11.C1)](RF_Geometry.md#naturality-of-aspect-partition)),
so π_sem's case split is respected. **Convergent classes:** x ≃_{M₁} y ⟹ Φ(x) ≃_{M₂} Φ(y)
(Φ_E), so [x]_{≃} ↦ [Φ(x)]_{≃} is well-defined; and Φ(CFix(x)) ≃_{M₂} CFix(Φ(x)) by
iterating Φ_ρ along the canonical orbit, so the class assignment commutes with
canonicalization. **Persistent classes:** Φ_R maps the orbit of x onto the orbit of Φ(x)
(up to ≃ at each step, Φ_ρ), so classes visited cofinally map to classes visited
cofinally and 𝒯-accumulation points to accumulation points where declared — the ω-limit
class of x maps into that of Φ(x). Both components of π_sem commute; the square holds. ∎

### Observer Preservation Profile
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.1.T3 | `Obs-Pres` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** What projection morphisms preserve of the observable triple, component by component: the aspect D always; the canonical class up to ≃ always; the horizon class H and the path valuation PV in general not — no homomorphism condition constrains them, and ≃-equivalent elements already differ in H within a single instance. This preservation profile is exact: it states everything that is preserved and exhibits the failure for everything that is not.

**Source:** CRPT; from [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue).

*Novelty Note.* **Basis (credited):** [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue). **New:** What projection morphisms preserve of the observable triple, component by component: the aspect D always; the canonical class up to ≃ always; the horizon class H and the path valuation PV in general not — no homomorphism condition constrains them, and ≃-equivalent elements already differ in H within a single instance. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For every homomorphism Φ : M₁ → M₂ and x ∈ 𝒰_{M₁}:

(i) **D is preserved:** D(Φ(x)) = D(x) — aspects map to aspects ([`Asp-Nat` (Geo.11.C1)](RF_Geometry.md#naturality-of-aspect-partition)).

(ii) **The canonical class is preserved up to ≃:** Φ(CFix(x)) ≃_{M₂} CFix(Φ(x))
([`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue)).

(iii) **H is not preserved in general:** there are homomorphisms with
H(Φ(x)) ≠ H(x). *Witness:* take x with H_S(x) = ⊤ by a sibling y (ρ(y) = ρ(x), y ≉ x)
and Φ collapsing the ≃-class (e.g. the quotient κ into Collapse(M),
[`Collapse-Hom` (Geo.1.C4)](RF_Geometry.md#quotient-projection-is-an-instance-homomorphism)): the image has a single preimage, H_S drops to ⊥. The four
homomorphism conditions never mention fiber multiplicity, so nothing forbids this.

(iv) **PV is not preserved in general:** path valuations are computed against each
instance's own step weighting w ([`Step-W` (Obs.3.D2)](RF_Observer.md#step-weighting)), and [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) imposes no
weight condition; a target projection system re-weighting the image steps changes PV while
remaining a homomorphism. *Witness:* identity on the universe with w₂ ≠ w₁.

*Proof.* Clauses (i) and (ii) are [`Asp-Nat` (Geo.11.C1)](RF_Geometry.md#naturality-of-aspect-partition) and [`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue) respectively; clauses (iii) and (iv) are established by their stated witnesses (the collapse quotient for H; re-weighting for PV). ∎

*Consequence.* Expectations that homomorphisms transport the full observable triple are
false by design: the transportable content is exactly the semantic residue (D, canonical
class) — the natural part ([`Obs-Nat` (Obs.1.T2)](RF_Observer.md#naturality-of-the-semantic-residue)); H and PV are instance-relative observables.

### Coalgebraic Terminology & Origins
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Obs.1.R2 | `Coal-Term` |  | **Observer** | Rem | **Specialized** | ↪ |
**Synopsis:** This remark explains the three alternative names for the observable triple and why 'observable triple' is preferred. 'Orbit characterisation triple' emphasises the orbit-classification function. 'Behavioral signature' emphasises the behavioral identification role. 'observable triple' is preferred because it captures the epistemological role: it represents what can be known about an element by a projection-based observer.

**Source:** Rutten [2000] *Universal Coalgebra*; De Nicola & Hennessy [1984] *Testing Equivalences for Processes*; applied to [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple).

The name "observer triple" originates from De Nicola & Hennessy [1984] **observational congruence** 
in process algebra: an external observer interacting with a system can only distinguish systems 
by what it can observe. The formal machinery now comes from coalgebra (Rutten [2000] §1; 
Jacobs [2016] §2.3): an observable is a map from system states to behavioral spaces. Here, the observer 
triple is the three-component observable that fully characterizes behavior under abstraction.

Alternative terminology (all equivalent):
- **Orbit Characterisation Triple** — emphasizes classification of abstraction orbits
- **Behavioral Signature** — emphasizes behavioral identification 
- **Coalgebraic Signature Functor** — emphasizes the category-theoretic role
- **Observable Triple** (formal name used below)

### Discernibility: observable triple

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Obs.1.R3 | `Disc-Obs` |  | **Observer** | Rem | **Derived** | ≅∘ |
**Synopsis:** Reading the observable triple as a discernibility extractor.

**Source:** CRPT; from [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple).

*Derivation:* composed from [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple); no content beyond the composition.

The observable triple 𝒪 extracts the
**maximally discernible information** from an element's orbit: trajectory weight (PV),
structural position (H), and aspect membership (M). Two elements with identical 𝒪
are **observationally indiscernible** — no observer with access to these three
components can distinguish them. Conversely, elements with different 𝒪 values are
guaranteed discernible. The observable triple is thus the **minimal sufficient
statistic** for CRPT-style discernibility.

---

## Obs.2 — Aspect Reachability: Gateway Structure

*Purpose.* Gateway and Aspect Reachability. This section defines the gateway predicate GW(x) identifying elements that serve as passage points between ↓_M and ∞_M, and proves the aspect-connectivity theorem: under the Gateway Reachability condition, every element in ∞_M is reachable from ↓_M via a gateway.*


This section is the principal place the structural relation →_σ is used. The Gateway
construction requires the enriched substrate (𝒰, →_ρ, →_σ, 𝒯).

### Gateway
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.2.D1 | `GW` | GW(x) | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** The gateway GW(x) predicate identifies elements that serve as passage points between the convergent aspect ↓_M and the persistent aspect ∞_M. Gateway elements are observable from both sides of the aspect boundary. They are critical for the aspect-connectivity theorem: without gateways, the two aspects would be completely isolated from each other under observation.

**Source:** CRPT; from the aspect partition (`Asp-Strat` Sub.9.D3) + [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple).

*Novelty Note.* **Basis (credited):** [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple). **New:** The gateway GW(x) predicate identifies elements that serve as passage points between the convergent aspect ↓_M and the persistent aspect ∞_M. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


x ∈ μT_{ρ,M} is a *gateway* if:
```
∃y ∈ νT_{ρ,M} : x →_σ y
```
x has a →_σ-step to a persistent element.

**Gateway Reachability (GR).** An instance satisfies *Gateway Reachability* if every
non-fixpoint convergent element has a →_σ-path to some persistent element:
```
∀x ∈ μT_{ρ,M} \ Fix(ρ_M) : ∃y ∈ νT_{ρ,M} : x →_σ* y
```
GR is an PS-level structural property of →_σ, not one of the PA-* axioms and not a
consequence of them. It holds vacuously when ∞_M = ∅.

### Gateway Reachability vs. PA-Reach

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Obs.2.R1 | `GR-vs-Reach` |  | **Observer** | Rem | **Novel** | ∅ |
**Synopsis:** Gateway reachability (a →_σ property) versus PA-Reach (a ρ_M property).

**Source:** CRPT; from [`GW` (Obs.2.D1)](RF_Observer.md#gateway) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization).

*Novelty Note.* **Basis (credited):** [`GW` (Obs.2.D1)](RF_Observer.md#gateway) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** Gateway reachability (a →_σ property) versus PA-Reach (a ρ_M property). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

GR is a →_σ-connectivity property
and is distinct from PA-Reach. PA-Reach (Ker.3) is a projection property: it asserts
that every persistent ρ_M-orbit has a canonically representable asymptotic destination
(reached by recurrence or convergence); it constrains
ρ_M on the persistent aspect and says nothing about cross-aspect connectivity.
Cross-aspect reachability necessarily uses →_σ rather than →_ρ, because →_ρ maps
μT_{ρ,M} into μT_{ρ,M} ([`↓-Closed` (Sub.9.T1)](RF_Kernel.md#_m-is-ρ_m-closed)); this is why GR is stated over →_σ.

### Aspect Connectedness — RT
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.2.T1 | `Asp-Conn` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The aspect connectivity theorem: under Gateway Reachability, every persistent element is reachable from some convergent element via a gateway. The two aspects are not completely separate worlds — there is always a →_σ-path from the well-founded side to any persistent element. This is a structural property of →_σ, independent of PA-Reach (which constrains ρ_M on ∞_M).

**Source:** CRPT; from [`GW` (Obs.2.D1)](RF_Observer.md#gateway) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization).

*Novelty Note.* **Basis (credited):** [`GW` (Obs.2.D1)](RF_Observer.md#gateway) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** The aspect connectivity theorem: under Gateway Reachability, every persistent element is reachable from some convergent element via a gateway. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under Gateway Reachability, μT_{ρ,M} and νT_{ρ,M} are
→_σ*-connected: for every x ∈ μT_{ρ,M} \ Fix(ρ_M), there is a →_σ*-path from x to νT_{ρ,M}.

*Proof.* Direct from the statement of Gateway Reachability and [`RT*` (Sub.1.D4)](RF_Kernel.md#reflexive-transitive-closure). ∎

---

## Obs.3 — Projection Valuation

*Purpose.* Projection Valuation. This section assigns a numerical valuation to each element based on derivation height and horizon predicates, and proves it is invariant under ≃_M. The projection valuation is the tool for proving observer consistency across the six-class partition.*


### Value Semiring

### Value Semiring V
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.3.D1 | `VS` | V | **Observer** | Def-Op | **Imported** | ≅ |
**Synopsis:** The value semiring V = (V, +, ·, 0, 1) is the coefficient domain for the projection valuation. Standard instances: (ℝ₊, +, ×, 0, 1) for real-valued weights, (ℕ, +, ×, 0, 1) for counting, (𝔹, ∨, ∧, ⊥, ⊤) for Boolean reachability. The projection valuation is parametric in the choice of semiring.

**Source:** Kuich & Salomaa [1986], *Semirings, Automata and Languages* — value semirings; the coefficient domain of [`PV-WF` (Obs.3.D4)](RF_Observer.md#projection-valuation--wf).

A *value semiring* is a tuple
V = (V, +, ·, 0, 1) where (V, +, 0) is a commutative monoid, (V, ·, 1) is a monoid,
· distributes over +, and 0 · v = v · 0 = 0 for all v ∈ V. Standard examples:
(ℝ₊, +, ×, 0, 1); (ℕ, +, ×, 0, 1); (B, ∨, ∧, ⊥, ⊤) the Boolean semiring.

### Step Weighting
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.3.D2 | `Step-W` | w(x, y) | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The step weighting function w assigns a semiring value to each single reduction step x →_ρ y. Multiplicative composition of step weights along a reduction path gives the weight of the entire path. The projection valuation accumulates these weights using the semiring multiplication.

**Source:** Kuich & Salomaa [1986] — weighted transitions; applied to [`VS` (Obs.3.D1)](RF_Observer.md#value-semiring-v) over →_ρ.

A *step weighting* is a function
w : →_ρ → V assigning a value to each reduction step.

### Finite Reduction Histories
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.3.D3 | `FRH` |  | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The set of finite reduction histories ℋ_finite(x) from x is the tree of all finite reduction paths starting at x. Each node of the tree is a reduction step; each leaf is either a normal form or a maximal finite prefix. The projection valuation is defined by summing over all paths in this tree.

**Source:** Baader & Nipkow [1998] — finite reduction sequences; Kuich & Salomaa [1986]; applied to [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

The set of *finite reduction
histories from x* is:
```
ℋ_finite(x) := { h = (x₀ →_ρ x₁ →_ρ ··· →_ρ xₙ) | x₀ = x, n ≥ 0 }
```
The empty history ε_x has x₀ = x and n = 0.

### Projection Valuation — WF
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.3.D4 | `PV-WF` |  | **Observer** | Def-Op | **Reframed** | ≈ |
**Synopsis:** The finite reduction history set ℋ_finite(x) and its path enumeration: paths in ℋ_finite(x) are finite sequences x = x₀ →_ρ x₁ →_ρ ... →_ρ xₙ. The empty path ε_x (length 0) has weight 1 (the semiring unit). The projection valuation is the sum of weights of all paths.

**Source:** Kuich & Salomaa [1986] — weighted path valuation; reframed over [`FRH` (Obs.3.D3)](RF_Observer.md#finite-reduction-histories) + [`Step-W` (Obs.3.D2)](RF_Observer.md#step-weighting).

*Reframing Note.* **Source form:** weighted path valuation over arbitrary runs of an automaton (Kuich & Salomaa). **CRPT form:** the valuation PV over the finite reduction histories ℋ_finite(x) of an element. **The delta:** the path space is the element's own reduction tree. **Justification:** mathematical — anchoring the path space at x turns the valuation into an observable *of the element*, which is what the observable triple consumes.

For x ∈ μT_{ρ,M}:
```
PV : ℋ_finite(x) → V
PV(ε_x) := 1
PV(h ∘ (xₙ →_ρ xₙ₊₁)) := PV(h) · w(xₙ →_ρ xₙ₊₁)
```
PV is the *multiplicative accumulation of step-weights* along the history.

### WF Projection Valuation

### PV-1: WF Existence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.3.T1 | `PV1` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Projection Valuation Theorem: for any semiring V and step-weighting function w, the projection valuation PV_M assigns to each element x ∈ ↓_M the sum PV_M(x) = Σ_{h ∈ ℋ_finite(x)} prod_i(w(hᵢ)) over all finite reduction histories from x. This valuation is well-defined (the sum is finite under PA-WN) and multiplicative over path concatenation (PV-mult). It is **not** ≃_M-invariant — it strictly accumulates along the projection orbit, so it refines ≃_M (the observer separates elements within a ≃_M class, [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple)); the ≃_M-invariant residue of the observer is the aspect/canonical-class datum alone, and the behavioral (bisimilarity ≈) invariance is the one PV carries (Obs.1.D5).

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + semiring valuations (Kuich & Salomaa [1986]).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** The Projection Valuation Theorem: for any semiring V and step-weighting function w, the projection valuation PV_M assigns to each element x ∈ ↓_M the sum PV_M(x) = Σ_{h ∈ ℋ_finite(x)} prod_i(w(hᵢ)) over all finite reduction histories from x. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under PA-WN: PV is well-defined and
satisfies **(PV-mult):** PV(h₁ ∘ h₂) = PV(h₁) · PV(h₂) for all composable h₁, h₂.

*Proof.*
Step 1 (Finiteness): By PA-WN, every orbit from x terminates; every history has
length ≤ d_M(x). ℋ_finite(x) is a finite tree. ✓

Step 2 (Well-definedness): Construction by induction on |h|. Base: PV(ε_x) = 1 ∈ V.
Step: PV(h ∘ step) = PV(h) · w(step), using the given w. ✓

Step 3 (PV-mult): PV(h₁ ∘ h₂) = ∏ w-values along h₁ then h₂ = PV(h₁) · PV(h₂)
by associativity of · in V. ✓ ∎

### PV-1C: Orbit Valuation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Obs.3.C1 | `PV1C` |  | **Observer** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** The projection valuation corollary: along the deterministic ρ_M-orbit, PV_c(x) is the multiplicative accumulation of step weights to the canonical form, PV_c(x) = ∏ᵢ w(ρ_M^i(x) →_ρ ρ_M^{i+1}(x)) for i = 0,…,d_M(x)−1. It is (1) **strictly accumulating** under the projection operator on ↓_M — PV_c(x) = w(x →_ρ ρ_M(x)) · PV_c(ρ_M(x)) — and (2) constant on persistent orbits after stabilization. It is **not** ≃_M-invariant: since x ≃_M ρ_M(x) yet PV_c strictly accumulates, the valuation distinguishes ≃_M-equivalent elements ([`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple)).

**Source:** CRPT; from [`PV1` (Obs.3.T1)](RF_Observer.md#pv-1-wf-existence) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Derivation:* composed from [`PV1` (Obs.3.T1)](RF_Observer.md#pv-1-wf-existence) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m); no content beyond the composition.

Under PA-WN and C1–C2
([`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m) (ρ_M deterministic): define PV_c : μT_{ρ,M} → V by
PV_c(x) := PV(x, ρ_M(x), ..., CFix(ρ_M)(x)). PV_c is well-defined and
PV_c(x) = ∏ᵢ w(ρ_M^i(x) →_ρ ρ_M^{i+1}(x)) for i = 0, ..., d_M(x)-1.

*Proof.* Since ρ_M is a function (C1–C2), the ρ_M-orbit of x is the unique
sequence x = ρ_M^0(x), ρ_M^1(x), ..., ρ_M^{d_M(x)}(x) = CFix(ρ_M)(x). Under PA-WN
this orbit is finite, hence it is a single history in ℋ_finite(x). PV_c(x) is PV
applied to this history:
PV_c(x) = PV(ε_x) · w(x →_ρ ρ_M(x)) · w(ρ_M(x) →_ρ ρ_M^2(x)) · ··· · w(ρ_M^{d_M(x)-1}(x) →_ρ CFix(ρ_M)(x))
= ∏ᵢ w(ρ_M^i(x) →_ρ ρ_M^{i+1}(x)). Well-definedness follows from C1–C2 (single-step
edges along the ρ_M-orbit) and finiteness by PA-WN. ✓ ∎

### NWF Projection Valuation

### Infinite Reduction Histories from x
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.3.D5 | `IRH-x` |  | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The persistent aspect projection valuation extends the finite-history valuation to elements of ∞_M using the scope conditions and the coinductive structure from PA-CoInd. For SC-1 elements, the persistent valuation converges to a limit determined by the periodic orbit's accumulated weight.

**Source:** Baader & Nipkow [1998] — infinite reduction sequences; applied to [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m); the persistent counterpart of [`FRH` (Obs.3.D3)](RF_Observer.md#finite-reduction-histories).

For x ∈ νT_{ρ,M}:
```
ℋ_infinite(x) := { h : ℕ → 𝒰_M | h(0) = x, ∀n : h(n) →_ρ h(n+1) }
```

### PV∞ — NWF Valuation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.3.D6 | `PV∞` |  | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** The infinite projection valuation PV∞(h) := lim_{n→∞} PV(h|_n) extends the projection valuation to infinite reduction histories by taking the limit of finite-prefix valuations in a topologised semiring.

**Source:** CRPT; from [`PV-Obs` (Obs.1.D2)](RF_Observer.md#path-valuation--weighted-trajectory-observable); topological extension.

*Novelty Note.* **Basis (credited):** [`PV-Obs` (Obs.1.D2)](RF_Observer.md#path-valuation--weighted-trajectory-observable). **New:** The infinite projection valuation PV∞(h) := lim_{n→∞} PV(h|_n) extends the projection valuation to infinite reduction histories by taking the limit of finite-prefix valuations in a topologised semiring. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For x ∈ νT_{ρ,M} with SC-1/2/3, and a
semiring V with a topology (metric or order) under which limits are defined:
```
PV∞(h) := lim_{n→∞} PV(h|_n)
```
where h|_n is the finite prefix of h of length n.

### PV-2: NWF Existence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.3.T2 | `PV2` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Existence of the persistent valuation: under PA-NWF + PA-Prod + SC-1/2/3, the limit valuation PV∞(h) exists and is well-defined for every infinite history h ∈ ℋ_infinite(x). The finite-prefix valuations PV(h|_n) form a determined sequence whose stabilisation is guaranteed by the scope conditions; PV∞ is its limit. This is the persistent counterpart of the finite-history valuation [`PV1` (Obs.3.T1)](RF_Observer.md#pv-1-wf-existence).

**Source:** CRPT; from [`PV∞` (Obs.3.D6)](RF_Observer.md#pv--nwf-valuation) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content).

*Novelty Note.* **Basis (credited):** [`PV∞` (Obs.3.D6)](RF_Observer.md#pv--nwf-valuation) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence) + [PA-Prod (Ker.2.Ax6)](RF_Kernel.md#pa-prod--productivity--guardedness--observable-content). **New:** Existence of the persistent valuation: under PA-NWF + PA-Prod + SC-1/2/3, the limit valuation PV∞(h) exists and is well-defined for every infinite history h ∈ ℋ_infinite(x). **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.

Under PA-NWF + PA-Prod + SC-1/2/3:
PV∞(h) exists and is well-defined for all h ∈ ℋ_infinite(x).

*Proof.* By PA-Prod, each h(n) ∈ ℋ_infinite(x) is observable. The sequence
(PV(h|_n))_{n∈ℕ} is determined by the step-weights along h. Under SC-2 the
horizon-signature sequence is eventually periodic with stable period, and under SC-3
the valuation sequence stabilises ([`SC-2` (Hor.3.D3)](RF_Horizon.md#sc-2-eventual-periodicity-of-horizon-signature), [`SC-3` (Hor.3.D4)](RF_Horizon.md#sc-3-eventual-periodicity-of-valuation-sequence)); hence the
sequence PV(h|_n) stabilises or has a well-defined limiting product under the
semiring's topology. ✓ ∎

### PV Duality — DU-3
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.3.T3 | `PV-Dual` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The projection valuation duality theorem: the valuation of a convergent element factors through the valuation of its canonical form — PV_M(x) = w-path(x, CNF_M(x)) · PV_M^{fix}(CNF_M(x)), where w-path is the accumulated weight of the canonical reduction path and PV_M^{fix} is the valuation of the fixpoint's own (constant) history. Element valuation = path contribution times canonical-form contribution.

**Source:** CRPT; from [`PV-WF` (Obs.3.D4)](RF_Observer.md#projection-valuation--wf) + [`Step-W` (Obs.3.D2)](RF_Observer.md#step-weighting) + [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

*Novelty Note.* **Basis (credited):** [`PV-WF` (Obs.3.D4)](RF_Observer.md#projection-valuation--wf) + [`Step-W` (Obs.3.D2)](RF_Observer.md#step-weighting) + [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection). **New:** The projection valuation duality theorem: the valuation of a convergent element factors through the valuation of its canonical form — PV_M(x) = w-path(x, CNF_M(x)) · PV_M^{fix}(CNF_M(x)), where w-path is the accumulated weight of the canonical reduction path and PV_M^{fix} is the valuation of the fixpoint's own (constant) history. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For x ∈ ↓_M with canonical form f := CNF_M(x) reached along the canonical reduction
path x →_ρ ρ_M(x) →_ρ ⋯ →_ρ ρ_M^{d_M(x)}(x) = f:
```
PV_M(x) = w-path(x, f) · PV_M^{fix}(f)
```
where
```
w-path(x, f) := ∏_{i=0}^{d_M(x)−1} w(ρ_M^i(x) →_ρ ρ_M^{i+1}(x))    (`Step-W` (Obs.3.D2))
PV_M^{fix}(f) := PV of the constant history at f                    (the fixpoint's own valuation)
```

*Proof.* The canonical history of x decomposes as the concatenation of the finite
canonical path from x to f (length d_M(x), [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m)) with the constant history
at f (f ∈ Fix(ρ_M), so every further step is the trivial step at f). PV is
multiplicative over path concatenation ([`PV-WF` (Obs.3.D4)](RF_Observer.md#projection-valuation--wf): the valuation of a history
is the semiring product of its step weights, taken in path order), so the valuation of
the concatenation is the product of the two factors: the accumulated path weight
w-path(x, f), then the valuation of f's constant history, PV_M^{fix}(f). Well-definedness
of the factorisation — independence of any choices — is [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection): the
canonical path is the determined ρ_M-orbit. ∎

---

## Obs.4 — Duality Theorems

*Purpose.* Five Duality Theorems. This section establishes five duality results relating the convergent and persistent aspects, the abstraction and concretisation maps, and the horizon predicates. Duality is the formal expression of the complementarity between well-founded structure and coinductive structure in CRPT.*


### Comparison, not joint assumption
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Obs.4.R1 | `WN-NWF-Comp` |  | **Observer** | Alg-Op | **Novel** | ∅ |
**Synopsis:** PA-WN and PA-NWF are mutually exclusive only when stated as global axioms over an undifferentiated substrate; in aspect-stratified instances they coexist by scope, PA-WN ranging over the convergent aspect ↓_M and PA-NWF over the persistent aspect ∞_M.

**Source:** CRPT; from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence); background in WF rewriting (Baader & Nipkow [1998]) and non-well-founded sets (Aczel [1988]).

*Novelty Note.* **Basis (credited):** [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence). **New:** PA-WN and PA-NWF are mutually exclusive only when stated as global axioms over an undifferentiated substrate; in aspect-stratified instances they coexist by scope, PA-WN ranging over the convergent aspect ↓_M and PA-NWF over the persistent aspect ∞_M. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

PA-WN and PA-NWF are **mutually exclusive when both are stated as global axioms
over an undifferentiated substrate without aspect stratification.** That is:
- In pure WF instances (∞_M = ∅): PA-WN holds globally, PA-NWF is false.
- In pure NWF instances (↓_M = ∅): PA-NWF holds globally, PA-WN is false.
In either pure profile, the two axioms are incompatible as universal quantifications
over 𝒰_M.

**Critical Qualification: Native Stratified Instances (both ↓_M ≠ ∅ and ∞_M ≠ ∅).**
In native stratified instances, PA-WN and PA-NWF are **not in conflict**. They coexist
via aspect-scoped interpretation: PA-WN is interpreted as ∀x ∈ ↓_M (convergent aspect),
and PA-NWF is interpreted as ∀x ∈ ∞_M (persistent aspect). Since ↓_M and ∞_M
are disjoint by definition, no element is asked to satisfy both axioms. This is not
an exception to mutual exclusivity; it is a change of logical scope. The duality
theorems (DU-1 through DU-3 below) apply uniformly across all instance profiles; native
instances automatically receive aspect-stratified interpretations by this mechanism.

### ρ-Predecessor Operator
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.4.D1 | `Pre_ρ-14` | Pre_ρ(X) | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The ρ-predecessor operator Pre_ρ(X) := { x ∈ 𝒰_M | ρ_M(x) ∈ X } collects the elements whose one-step projection image lands in X. It is the projection-operator instance of the standard predecessor transformer.

**Source:** Cousot & Cousot [1977] POPL — predecessor (pre-) operator; applied to [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

For X ⊆ 𝒰_M define:
```
Pre_ρ(X) := { x ∈ 𝒰_M | ρ_M(x) ∈ X }.
```

### Aspect Fixpoint Operators
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.4.D2 | `Asp-FPO` |  | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The aspect fixpoint operators T_conv(X) := Fix(ρ_M) ∪ Pre_ρ(X) and T_pers(X) := (𝒰_M \ Fix(ρ_M)) ∩ Pre_ρ(X) are monotone transformers on (𝒫(𝒰_M), ⊆) whose least and greatest fixpoints reconstruct the convergent and persistent aspects.

**Source:** Tarski [1955] — lattice fixpoint operators; applied to [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification).

On the complete lattice
(𝒫(𝒰_M), ⊆), define:
```
T_conv(X) := Fix(ρ_M) ∪ Pre_ρ(X),
T_pers(X) := (𝒰_M \ Fix(ρ_M)) ∩ Pre_ρ(X).
```

### Monotonicity of T_conv and T_pers
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Obs.4.L1 | `T-Mono` |  | **Observer** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Both aspect fixpoint operators T_conv and T_pers are monotone on (𝒫(𝒰_M), ⊆), so by Knaster–Tarski each has well-defined least and greatest fixpoints — the precondition for the aspect fixpoint construction.

**Source:** Tarski [1955] — monotonicity (hypothesis of the Knaster–Tarski theorem); applied to [`Pre_ρ-14` (Obs.4.D1)](RF_Observer.md#ρ-predecessor-operator).

T_conv and T_pers are monotone.

*Proof.* If X ⊆ Y, then Pre_ρ(X) ⊆ Pre_ρ(Y). Union/intersection with fixed sets
preserves inclusion. Hence T_conv(X) ⊆ T_conv(Y) and T_pers(X) ⊆ T_pers(Y). ∎

### Aspects as Least/Greatest Fixpoints
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.4.T1 | `Asp-FP` |  | **Observer** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Aspects as fixpoints: the convergent aspect ↓_M is the least fixpoint μT_conv and the persistent aspect ∞_M is the greatest fixpoint νT_pers of the aspect operators. This gives the aspect partition an order-theoretic (μ/ν) characterization.

**Source:** Tarski [1955] — least/greatest fixpoints (μ/ν); applied to [`Asp-FPO` (Obs.4.D2)](RF_Observer.md#aspect-fixpoint-operators), characterizing the aspects.

The aspect partition is
exactly the μ/ν decomposition:
```
↓_M = μT_{ρ,M}, ∞_M = νT_{ρ,M}.
```

*Proof.*
Let B := ↓_M = {μ-aspect element condition}

First show B is a fixed point of T_conv.
- If x ∈ B, either x ∈ Fix(ρ_M), or x ∉ Fix(ρ_M) and ρ_M(x) ∈ B (drop one step from
 a witnessing orbit). So x ∈ T_conv(B).
- If x ∈ T_conv(B), then either x ∈ Fix(ρ_M) (hence x ∈ B), or ρ_M(x) ∈ B; in the
 latter case prepend one ρ-step to a witness for ρ_M(x) ∈ B, giving x ∈ B.
Thus T_conv(B)=B.

Now show leastness. Let X ⊆ 𝒰_M with T_conv(X) ⊆ X (pre-fixed point). Then
Fix(ρ_M) ⊆ X. If ρ_M^n(x) ∈ Fix(ρ_M), repeated use of Pre_ρ(X) ⊆ X gives
x ∈ X by induction on n. Hence B ⊆ X. Therefore B = μT_conv.

Let O := ∞_M = {ν-aspect element condition}

First show O is a fixed point of T_pers.
- If x ∈ O, then x ∉ Fix(ρ_M) and ρ_M(x) ∈ O, so x ∈ T_pers(O).
- If x ∈ T_pers(O), then x ∉ Fix(ρ_M) and ρ_M(x) ∈ O. Hence all iterates of x are
 outside Fix(ρ_M), so x ∈ O.
Thus T_pers(O)=O.

Now show greatestness. Let X ⊆ 𝒰_M with X ⊆ T_pers(X) (post-fixed point). Then for
every x ∈ X: x ∉ Fix(ρ_M) and ρ_M(x) ∈ X. Iterating yields ρ_M^n(x) ∈ X ⊆ 𝒰_M\Fix(ρ_M)
for all n, so x ∈ O. Hence X ⊆ O. Therefore O = νT_pers. ∎

### RP-1 / CP-1 Convention
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.4.D3 | `RP-CP1` |  | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The RP-1/CP-1 conventions name the two fixpoint disciplines of projection reasoning: RP-1 is convergent-aspect least-fixpoint reasoning through μT_conv, and CP-1 is persistent-aspect greatest-fixpoint reasoning through νT_pers.

**Source:** Cousot & Cousot [1977] POPL — μ/ν fixpoint-reasoning conventions; applied to [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

`RP-1` denotes WF least-fixpoint projection reasoning on (𝒫(𝒰_M), ⊆) through μT_conv. 
`CP-1` denotes NWF greatest-fixpoint projection reasoning on (𝒫(𝒰_M), ⊆) through νT_pers.

### RP-2 / CP-2 Convention
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.4.D4 | `RP-CP2` |  | **Observer** | Def-Op | **Specialized** | ↪ |
**Synopsis:** The RP-2/CP-2 conventions name the two proof principles: RP-2 is induction on derivation height over μT_{ρ,M}, and CP-2 is co-induction via Park's Lemma on T_pers (P ⊆ T_pers(P) ⟹ P ⊆ νT_pers).

**Source:** Cousot & Cousot [1977] POPL — induction/coinduction conventions; Park [1981] for the coinduction principle; applied to [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection).

`RP-2` denotes induction on derivation height over μT_{ρ,M} (= μT_conv). 
`CP-2` denotes co-induction via Park's Lemma on T_pers: P ⊆ T_pers(P) ⟹ P ⊆ νT_pers.

### DU-1: Fixpoint Duality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.4.T2 | `FP-Dual` |  | **Observer** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Fixpoint duality (DU-1): convergent-aspect recursive projection builds least fixpoints μF, while persistent-aspect co-recursive projection builds greatest fixpoints νF; the two are order-duals (smallest pre-fixpoint vs largest post-fixpoint) by Knaster–Tarski. WF reasoning is least-fixpoint reasoning; NWF reasoning is greatest-fixpoint reasoning.

**Source:** Tarski [1955], *A lattice-theoretical fixpoint theorem*; Cousot & Cousot [1977] POPL — μ/ν fixpoint duality; applied to [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints).

In the convergent aspect (PA-WN), recursive
projection constructs *least fixpoints* μF. In the persistent aspect (PA-NWF + PA-CoInd),
co-recursive projection constructs *greatest fixpoints* νF. μF and νF are formally
dual: μF is the smallest pre-fixpoint; νF is the largest post-fixpoint.

*Proof.* By [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints), ↓_M = μT_conv and ∞_M = νT_pers. By Knaster-Tarski, μ
and ν are order-dual fixed points on complete lattices for monotone operators. So
WF reasoning is least-fixpoint reasoning, and NWF reasoning is greatest-fixpoint
reasoning. ∎

### DU-2: Induction/Co-Induction Duality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.4.T3 | `Ind-CoInd` |  | **Observer** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** Induction/co-induction duality (DU-2): well-founded induction over derivation height (RP-2) on the least fixpoint ↓_M and Park-style coinduction (CP-2) on the greatest fixpoint ∞_M are formally dual proof principles, by Knaster–Tarski on the complete lattice (𝒫(𝒰_M), ⊆).

**Source:** Knaster [1928]; Tarski [1955]; Park [1981] LNCS 104 — induction/coinduction duality; applied to [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints).

RP-2 (induction) and
CP-2 (co-induction) are formally dual:

| Induction (RP-2) | Co-Induction (CP-2 / Park's Lemma) |
|:---:|:---:|
| Base Fix(ρ_M) + ρ-step closure ⟹ ∀x∈μT_{ρ,M}: P(x) | P ⊆ T_pers(P) ⟹ P ⊆ νT_{ρ,M} |
| Proves properties on the least aspect fixpoint | Proves memberships in the greatest aspect fixpoint |
| Minimum: builds up from base | Maximum: admits any consistent P |

*Proof.* RP-2: structural induction on d_M(x) ∈ ℕ (well-founded by [`d-WFM` (Sub.10.C1)](RF_Kernel.md#d_m-is-a-well-founded-measure-on-μt_ρm)).
CP-2: instantiate Axiom PA-CoInd with Φ := T_pers to obtain
P ⊆ T_pers(P) ⟹ P ⊆ νT_pers. The two principles are dual by Knaster-Tarski on
the complete lattice (𝒫(𝒰_M), ⊆). ∎

### DU-3: PV Duality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.4.T4 | `PV-Dual-14` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** PV duality (DU-3): the WF path valuation PV (over finite histories) and the NWF limit valuation PV∞ (over infinite histories) are one construction at different granularities — PV∞(h) = lim_{n→∞} PV(h|_n). Finite and persistent valuation coincide in the limit.

**Source:** Kuich & Salomaa [1986], *Semirings, Automata and Languages*; Eilenberg [1974], *Automata, Languages and Machines* Vol. A — formal-power-series valuations; applied to [`PV-WF` (Obs.3.D4)](RF_Observer.md#projection-valuation--wf).

*Novelty Note.* **Basis (credited):** Kuich & Salomaa [1986], *Semirings, Automata and Languages*; [`PV-WF` (Obs.3.D4)](RF_Observer.md#projection-valuation--wf). **New:** PV duality (DU-3): the WF path valuation PV (over finite histories) and the NWF limit valuation PV∞ (over infinite histories) are one construction at different granularities — PV∞(h) = lim_{n→∞} PV(h|_n). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

PV∞ = lim PV ([`PV-Dual` (Obs.3.T3)](RF_Observer.md#pv-duality--du-3) above). The
WF path valuation PV ([`PV1` (Obs.3.T1)](RF_Observer.md#pv-1-wf-existence)) and NWF limit valuation PV∞ ([`PV2` (Obs.3.T2)](RF_Observer.md#pv-2-nwf-existence)) are
the same construction applied to finite vs infinite histories.

*Proof.* [`PV-Dual` (Obs.3.T3)](RF_Observer.md#pv-duality--du-3) already establishes, for each admissible infinite history
h ∈ ℋ_infinite(x), that PV∞(h) is the limit of valuations of finite prefixes:
PV∞(h) = lim_{n→∞} PV(h|_n). The WF valuation PV of [`PV1` (Obs.3.T1)](RF_Observer.md#pv-1-wf-existence) is exactly the
same valuation functional applied to finite histories; the NWF valuation PV∞ of
[`PV2` (Obs.3.T2)](RF_Observer.md#pv-2-nwf-existence) is its limit extension along infinite histories under SC-1/2/3.
Hence WF and NWF valuation formalisms are one construction at different orbit
granularities (finite-prefix vs limit). Therefore PV∞ = lim PV. ∎

**Meta-Observation DU-4 (Axiom Family Symmetry).** The WF/NWF architecture pairs
WF theorem-layer canonicalization with NWF coinductive closure:
WF side {PA-WN, PA-Conf, PA-FixNF, WF-Canon} and NWF side {PA-NWF, PA-CoInd, PA-Prod, PA-Bisim}
exhibit structural symmetry: PA-WN ↔ PA-NWF (termination/persistence),
PA-Conf ↔ PA-Bisim (unique result/bisimulation quotient), WF-Canon ↔ PA-CoInd
(least-fixpoint canonicalization/co-induction). This is a design observation,
not a provable proposition.

**Meta-Observation DU-5 (Aspect-Independent Vocabulary).** The projection
vocabulary — ρ_M, derivation height, CNF/CNF∞, PV, horizon classification — is structurally
identical for convergent and persistent aspects. The sole structural difference is PA-WN vs PA-NWF.

### Fold–Unfold Correspondence

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.4.T5 | `Fold-Unfold` |  | **Observer** | Thm-Gen | **Specialized** | ↪ |
**Synopsis:** The two aspects of the WF–NWF duality are exactly the initial-algebra / terminal-coalgebra (fold / unfold) duality of recursion-scheme theory, restricted to CRPT's projection operator. The convergent aspect ↓_M is the initial algebra μ — the home of the catamorphism (fold), realized by well-founded induction on d_M; the persistent aspect ∞_M is the terminal coalgebra ν — the home of the anamorphism (unfold), realized by the coinductive orbit trace. "Aspect" is CRPT's official name for the two sides; fold/unfold is the imported recursion-theoretic identity, proved here, so the name is earned, not borrowed.

**Source:** Meijer, Fokkinga & Paterson [1991] *Functional Programming with Bananas, Lenses, Envelopes and Barbed Wire* — catamorphism/anamorphism (fold/unfold); Hagino [1987] — categorical data types, initial algebra / terminal coalgebra; Rutten [2000] — coalgebra/anamorphism; Tarski [1955] — μ/ν; Park [1981] — coinduction; restricted to [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints).

*Specialization clause:* the general form is the initial-algebra/terminal-coalgebra (fold/unfold) duality of an endofunctor (Meijer–Fokkinga–Paterson [1991]; Hagino [1987]); here it is restricted to the projection endofunctor's two fixpoints ↓_M = μ and ∞_M = ν, with no change to the recursion-scheme content.

The two aspects coincide with the fold/unfold duality term-for-term:

| | Convergent aspect ↓_M | Persistent aspect ∞_M |
|---|---|---|
| Lattice fixpoint | μT — least ([`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints)) | νT — greatest ([`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints)) |
| Categorical | initial algebra (Lambek) | terminal coalgebra |
| Recursion scheme | **catamorphism** (fold) | **anamorphism** (unfold) |
| Proof principle | induction (RP-2) | coinduction (CP-2) ([`Ind-CoInd` (Obs.4.T3)](RF_Observer.md#du-2-inductionco-induction-duality)) |
| ρ_M reads as | folding the orbit down to its fixpoint (depth d_M) | unfolding x into its orbit trace OT(x) |

*Proof.* By [`Asp-FP` (Obs.4.T1)](RF_Observer.md#aspects-as-leastgreatest-fixpoints), ↓_M = μT_{ρ,M} (least fixpoint) and ∞_M = νT_{ρ,M}
(greatest fixpoint) of the monotone aspect operator on (𝒫(𝒰_M), ⊆). By Lambek's lemma
the least fixpoint carries the **initial algebra** structure and the greatest the
**terminal coalgebra** structure of the associated endofunctor (Hagino [1987]). The
unique map *out of* the initial algebra is the catamorphism (fold), and CRPT realizes it
as well-founded induction on the derivation height d_M (RP-2, [`Ind-CoInd` (Obs.4.T3)](RF_Observer.md#du-2-inductionco-induction-duality)):
every convergent element folds in d_M(x) steps to CFix(x). The unique map *into* the
terminal coalgebra is the anamorphism (unfold), and CRPT realizes it as the orbit trace
OT(x) = ([ρ_M^n(x)]_≈)_n ([`OT` (Pers.1.D1)](RF_Persistence.md#orbit-trace-otx) — the coinductively generated stream),
the unfold of x along ρ_M. Thus the convergent aspect *is* the fold side and the
persistent aspect *is* the unfold side of the standard recursion-scheme duality; the
identification is exact, and ρ_M is the shared structure map (fold-step on ↓_M,
unfold-step on ∞_M). ∎

*Consequence.* The official name **aspect** denotes the two sides; this theorem certifies
that they are the fold and unfold of recursion-scheme theory — so the duality is imported
(Meijer–Fokkinga–Paterson; Hagino; Rutten; Tarski; Park), not a CRPT invention. CRPT's
own contribution to the duality is only its *graded* failure of symmetry at the
complete-classifier level ([`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality)).

---

## Obs.5 — Projection Depth and Inversion Horizon

*Purpose.* Inversion Horizon and Canonical Period. This section introduces the inversion horizon (the boundary at which a projection orbit 'turns around'), the canonical period CPD for periodic persistent orbits, and the canonical inversion horizon CIH. These notions prepare the ground for the NWF-extended Reify* of the Geometry layer.8.*


### PD-3: Depth Monotonicity
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Obs.5.C1 | `PD3` |  | **Observer** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** Projection decrements derivation height by exactly one off the fixpoint set: for x ∈ μT_{ρ,M} \ Fix(ρ_M), d_M(ρ_M(x)) = d_M(x) − 1. Each projection step moves one rank closer to the canonical form.

**Source:** Baader & Nipkow [1998] — depth monotonicity; via [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease).

For x ∈ μT_{ρ,M} \ Fix(ρ_M):
d_M(ρ_M(x)) = d_M(x) − 1.

*Proof.* [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease). ∎

### PD-4: Orbit Non-Injectivity Beyond Horizon
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.5.T1 | `PD4` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Orbit non-injectivity beyond the horizon: for j > d_M(x), ρ_M^j collapses x to its canonical fixpoint, so the j-step pre-image of x is exactly its NFC class NFC_M(CFix(ρ_M)(x)). Past the derivation-height horizon the projection is maximally non-injective — no inverse can separate elements of the same fiber.

**Source:** CRPT; from [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient).

*Novelty Note.* **Basis (credited):** [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient). **New:** Orbit non-injectivity beyond the horizon: for j > d_M(x), ρ_M^j collapses x to its canonical fixpoint, so the j-step pre-image of x is exactly its NFC class NFC_M(CFix(ρ_M)(x)). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under PA-WN + PA-Conf, for j ≥ d_M(x) we have ρ_M^j(x) = CFix(ρ_M)(x), and the j-step
coincidence set is the part of x's NFC class that has **converged by step j**:
```
{y ∈ μT_{ρ,M} | ρ_M^j(y) = ρ_M^j(x)} = {y ∈ NFC_M(CFix(ρ_M)(x)) | d_M(y) ≤ j}
                                     ⊆ NFC_M(CFix(ρ_M)(x)).
```
As j → ∞ the bound d_M(y) ≤ j drops away and the union exhausts the whole class:
⋃_{j ≥ d_M(x)} {y | ρ_M^j(y) = ρ_M^j(x)} = NFC_M(CFix(ρ_M)(x)). So beyond the horizon the
orbit collapses x's entire fiber to a single point — no inverse separates elements of the
same NFC class.

*Proof.* For j ≥ d_M(x): ρ_M^j(x) = ρ_M^{j−d_M(x)}(CFix(ρ_M)(x)) = CFix(ρ_M)(x) (since
CFix(ρ_M)(x) ∈ Fix(ρ_M) and ρ_M fixes it). (⊆) If ρ_M^j(y) = ρ_M^j(x) = CFix(ρ_M)(x), then
ρ_M^j(y) ∈ Fix(ρ_M), so d_M(y) ≤ j and CFix(ρ_M)(y) = ρ_M^j(y) = CFix(ρ_M)(x), i.e.
y ∈ NFC_M(CFix(ρ_M)(x)) ([`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient): x ≃_M y iff CFix(ρ_M)(x) = CFix(ρ_M)(y)).
(⊇ for the converged part) If y ∈ NFC_M(CFix(ρ_M)(x)) with d_M(y) ≤ j, then ρ_M^j(y) =
CFix(ρ_M)(y) = CFix(ρ_M)(x) = ρ_M^j(x). (Exhaustion) every y ∈ NFC_M(CFix(ρ_M)(x)) has
d_M(y) ≤ j once j ≥ d_M(y), so it enters the coincidence set; the union over j is the entire
NFC class. The set equality at a *fixed* j requires j ≥ max{d_M(y) : y ∈ NFC class} (e.g.
bounded-depth/finite instances); in general only the inclusion and the limit hold. ∎

### IH-1: Inversion Horizon
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.5.T2 | `IH` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The inversion horizon H(x) := d_M(x) is the depth beyond which ρ_M^j cannot invert x: for every j > H(x), x's entire NFC class maps to a single point. It marks where one-step invertibility is irrecoverably lost.

**Source:** CRPT; from [`PD4` (Obs.5.T1)](RF_Observer.md#pd-4-orbit-non-injectivity-beyond-horizon).

*Novelty Note.* **Basis (credited):** [`PD4` (Obs.5.T1)](RF_Observer.md#pd-4-orbit-non-injectivity-beyond-horizon). **New:** The inversion horizon H(x) := d_M(x) is the depth beyond which ρ_M^j cannot invert x: for every j > H(x), x's entire NFC class maps to a single point. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under PA-WN + PA-Conf:
H(x) := d_M(x) is the inversion horizon of x ∈ μT_{ρ,M}. For j ≥ H(x) the j-step
coincidence set is x's NFC class restricted to the elements converged by step j,
{y ∈ μT_{ρ,M} | ρ_M^j(y) = ρ_M^j(x)} = {y ∈ NFC_M(CFix(ρ_M)(x)) | d_M(y) ≤ j} ⊆ NFC_M(CFix(ρ_M)(x)),
and ⋃_{j} of these is NFC_M(CFix(ρ_M)(x)): past the horizon the orbit irrecoverably
collapses x's fiber.

*Proof.* [`PD4` (Obs.5.T1)](RF_Observer.md#pd-4-orbit-non-injectivity-beyond-horizon) with H(x) = d_M(x). ∎

### IH-1.1
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Obs.5.C2 | `IH1.1` |  | **Observer** | Thm-Gen | **Imported** | ≅ |
**Synopsis:** The inversion horizon is always finite: H(x) = d_M(x) ∈ ℕ for every x ∈ μT_{ρ,M}, since derivation height is a finite natural number in the convergent aspect.

**Source:** Baader & Nipkow [1998] — finite derivation height; via [`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm).

H(x) = d_M(x) ∈ ℕ for all x ∈ μT_{ρ,M}.

*Proof.* H(x) := d_M(x) by definition ([`IH` (Obs.5.T2)](RF_Observer.md#ih-1-inversion-horizon)); d_M(x) ∈ ℕ by [`d-WD` (Sub.10.T1)](RF_Kernel.md#d_m-is-well-defined-on-μt_ρm). ∎

### IH-1.2
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Obs.5.C3 | `IH1.2` |  | **Observer** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** The structural horizon coincides with the one-step inversion ambiguity: H_S(x) = ⊤ iff x is not uniquely recoverable from ρ_M(x). The ramification locus is exactly where one-step projection loses injectivity.

**Source:** CRPT; from [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s); background in Baader & Nipkow [1998], Park [1981].

*Derivation:* composed from [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s); no content beyond the composition.

H_S(x) = ⊤ iff x is not uniquely recoverable from
ρ_M(x): the one-step inversion ambiguity is precisely the ramification locus.

*Proof.* H_S(x) = ⊤ iff |ρ_M⁻¹(ρ_M(x))| > 1 ([`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s)) iff ∃y ≠ x with
ρ_M(y) = ρ_M(x) iff x cannot be uniquely recovered from ρ_M(x). ∎

### Co-Projection Depth CPD
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.5.D1 | `CPD` | CPD(x) | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Canonical Period CPD(σ) is the minimal period of a periodic persistent orbit in orbit class σ. For SC-1 elements, CPD(σ) is the first p ≥ 1 such that ρ_M^p(x) ≃_M x for x in class σ. CPD generalises derivation height d_M to the persistent aspect.

**Source:** CRPT; from [`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** The Canonical Period CPD(σ) is the minimal period of a periodic persistent orbit in orbit class σ. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For x ∈ νT_{ρ,M} satisfying SC-4,
let N(x) := min{N ∈ ℕ | ∃p ≥ 1 : ∀n ≥ N : [ρ_M^{n+p}(x)]_≈ = [ρ_M^n(x)]_≈} (the
**pre-period** of the quotient orbit, which exists by [`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity)). The *minimal period* is:
```
CPD(x) := min{p ≥ 1 | [ρ_M^{N(x)+p}(x)]_≈ = [ρ_M^{N(x)}(x)]_≈}
```
For Type P elements (SC-1), CPD(x) = 1 and N(x) coincides with the SC-1 stabilisation
index. For Type EP elements (SC-4 ∧ ¬SC-1), CPD(x) ≥ 2 ([`OTC` (Pers.2.D1)](RF_Persistence.md#orbit-type-classification)).

### CPD-1: Co-Projection Depth is Finite
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.5.T3 | `CPD-Fin` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The canonical period is finite: under PA-NWF + PA-Bisim + SC-4, CPD(x) ∈ ℕ for every x in the persistent aspect satisfying SC-4. The bisimulation-quotient orbit is eventually periodic with a finite minimal period.

**Source:** CRPT; from [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd) + [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence) + [`SC-4-Def` (Hor.3.D5)](RF_Horizon.md#sc-4-finite-symbolic-orbit-bounded-ω-limit-set).

*Novelty Note.* **Basis (credited):** [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd) + [PA-Bisim (Ker.3.Ax1)](RF_Kernel.md#pa-bisim--bisimulation-congruence) + [`SC-4-Def` (Hor.3.D5)](RF_Horizon.md#sc-4-finite-symbolic-orbit-bounded-ω-limit-set). **New:** The canonical period is finite: under PA-NWF + PA-Bisim + SC-4, CPD(x) ∈ ℕ for every x in the persistent aspect satisfying SC-4. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under PA-NWF + PA-Bisim + SC-4:
for all x ∈ νT_{ρ,M} satisfying SC-4, CPD(x) ∈ ℕ.

*Proof.* SC-4: |{[ρ_M^n(x)]_≈ | n ∈ ℕ}| < ∞ — finitely many bisimulation classes
are visited. The sequence ([ρ_M^n(x)]_≈)_{n∈ℕ} takes values in a finite set S.
By the pigeonhole principle there exist n₁ < n₂ with [ρ_M^{n₁}(x)]_≈ = [ρ_M^{n₂}(x)]_≈.
Let p = n₂ − n₁. PA-Bisim gives ρ̄_M([ρ_M^n(x)]_≈) = [ρ_M^{n+1}(x)]_≈ (the induced
map on S is well-defined and deterministic). Since [ρ_M^{n₁}(x)]_≈ = [ρ_M^{n₁+p}(x)]_≈
and the dynamics on S is deterministic: [ρ_M^{n₁+kp}(x)]_≈ = [ρ_M^{n₁}(x)]_≈ for
all k ≥ 0. The orbit on S is periodic. The minimum period p_min ≤ p is well-defined
and finite. N(x) exists in ℕ by [`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity) (eventual periodicity). Hence CPD(x) = p_min ∈ ℕ. ∎

### CIH-1: Co-Inversion Horizon
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.5.T4 | `CIH` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Canonical Inversion Horizon CIH(x) is the derivation height at which the orbit of x reaches its canonical inversion point. Elements with CIH(x) = 1 are at the boundary between the convergent and persistent aspects; those with larger CIH have a longer convergent prefix before entering their persistent cycle.

**Source:** CRPT; from [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd) + [`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity) + [`CPD-Fin` (Obs.5.T3)](RF_Observer.md#cpd-1-co-projection-depth-is-finite).

*Novelty Note.* **Basis (credited):** [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd) + [`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity) + [`CPD-Fin` (Obs.5.T3)](RF_Observer.md#cpd-1-co-projection-depth-is-finite). **New:** The Canonical Inversion Horizon CIH(x) is the derivation height at which the orbit of x reaches its canonical inversion point. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Under PA-NWF + PA-Bisim + SC-4:
CIH(x) := N(x) + CPD(x) ∈ ℕ, and for all n ≥ CIH(x):
```
[ρ_M^{n+CPD(x)}(x)]_≈ = [ρ_M^n(x)]_≈
```
If additionally SC-1(x) holds (Type P, CPD(x) = 1), then for all n ≥ N(x):
```
[ρ_M^n(x)]_≈ = CNF∞_M(x)
```

*Proof.* CIH(x) ∈ ℕ: N(x) ∈ ℕ ([`SC4-EP` (Hor.3.T1)](RF_Horizon.md#sc-4--eventual-periodicity), eventual periodicity), CPD(x) ∈ ℕ ([`CPD-Fin` (Obs.5.T3)](RF_Observer.md#cpd-1-co-projection-depth-is-finite)). ✓

For n ≥ N(x): [ρ_M^{n+CPD(x)}(x)]_≈ = [ρ_M^n(x)]_≈ by periodicity of the orbit on
the bisimulation quotient (proven in [`CPD-Fin` (Obs.5.T3)](RF_Observer.md#cpd-1-co-projection-depth-is-finite): the orbit on S is periodic with
minimal period CPD(x)). Since CIH(x) ≥ N(x), the claim holds for n ≥ CIH(x). ✓

If SC-1(x) holds, then CPD(x) = 1, so [ρ_M^n(x)]_≈ = [ρ_M^{N(x)}(x)]_≈ =: CNF∞_M(x)
for all n ≥ N(x) ([`CNF∞-Def` (Hor.3.D6)](RF_Horizon.md#canonical-orbit-invariant-cnf_m-ω-limit-quotient)). ✓ ∎

---

## Obs.6 — Self-Projection

*Purpose.* Self-Projection. This section proves that the observable triple 𝒪_M is a fixed point of the projection operator when ρ_M is applied to the observer's own outputs. The observer structure is self-consistent with the projection it observes.*


*Notation 16.0 (Fixpoint-Operator Convention for Projections).* In this section,
Fᵢ and Gᵢ denote monotone endofunctions on the complete lattice (𝒫(𝒰_M), ⊆).
Their least/greatest fixed points are written μFᵢ and νGᵢ. By [`RP-CP1` (Obs.4.D3)](RF_Observer.md#rp-1--cp-1-convention),
WF projections are RP-1 (least-fixpoint based) and NWF projections are CP-1
(greatest-fixpoint based).

### SP-1: Closure
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.6.T1 | `SP1` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The self-projection theorem: the observable triple 𝒪_M, when treated as an element of a suitable projection system of observable triples, is a fixed point of the projection operator on that instance. The observer structure is self-consistent: observing the observer produces the same observer. This is the first instance of CRPT's self-referential closure, culminating in the Loop layer.

**Source:** CRPT; from [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple).

*Novelty Note.* **Basis (credited):** [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple). **New:** The self-projection theorem: the observable triple 𝒪_M, when treated as an element of a suitable projection system of observable triples, is a fixed point of the projection operator on that instance. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For any two projection operators proj₁, proj₂
each derived from PA-WN (RP-1) or PA-NWF (CP-1), the composition proj₂ ∘ proj₁
is a valid projection operator of the appropriate type.

*Proof.* Four cases:

**Case 1 (WF∘WF):** proj₁, proj₂ satisfy RP-1. proj₁(x) = μF₁.x ∈ 𝒰_M.
Apply proj₂: proj₂(μF₁.x) = μF₂.(μF₁.x). By PA-WN, both applications have
finite depth. d_M(μF₂.(μF₁.x)) ≤ d_M(μF₁.x) ≤ d_M(x) (depth non-increasing
under projection). Transitivity of reduction: x →* μF₂.(μF₁.x). This is the
least fixpoint of F₂ applied to the image of F₁. Satisfies RP-1. ✓

**Case 2 (NWF∘NWF):** proj₁, proj₂ satisfy CP-1. proj₁(x) = νF₁.x (greatest
fixpoint of F₁). PA-CoInd: νF₁ is the greatest P with P ⊆ F₁(P); νF₂ is the
greatest Q with Q ⊆ F₂(Q). The composition νF₂.(νF₁.x) satisfies CP-1 because:
the set {νF₂.(νF₁.x) | x ∈ 𝒰_M} is a post-fixpoint of F₂∘F₁ (PA-CoInd
compositionality). ✓

**Case 3 (WF∘NWF):** proj₁ satisfies CP-1 (NWF); proj₂ satisfies RP-1 (WF).
proj₁(x) = νF₁.x has productive outputs (PA-Prod). RP-1 extracts finite
structure from those outputs: proj₂(νF₁.x) = μF₂.(νF₁.x). The result is a
WF fixpoint. Satisfies RP-1. ✓

**Case 4 (NWF∘WF):** proj₁ satisfies RP-1 (WF); proj₂ satisfies CP-1 (NWF).
proj₁(x) = CFix(ρ_M)(x) ∈ Fix(ρ_{M₁}) is a WF fixpoint.

*Sub-case 4a — persistent embedding exists:* If ∃ embedding ι : Fix(ρ_{M₁}) → 𝒰_{M₂}
such that ι(CFix(ρ_M)(x)) generates a persistent orbit under ρ_{M₂}, then
proj₂(ι(CFix(ρ_M)(x))) satisfies CP-1 and proj₂ ∘ ι ∘ proj₁ is a valid NWF
projection operator. ✓

*Sub-case 4b — fixpoint absorbed:* If CFix(ρ_M)(x) ∈ Fix(ρ_{M₂}) (the WF fixpoint
is also a fixpoint of the NWF operator), then proj₂(CFix(ρ_M)(x)) = CFix(ρ_M)(x)
(C1: a fixpoint maps to itself). The composition degenerates to proj₁ (the WF
projection), which satisfies RP-1. This is covered by Case 1 with F₂ constant. ✓

In all four cases the composition is a valid projection operator. ∎

### SP-2: Fixpoint
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.6.T2 | `SP2` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Self-Projection Theorem SP2: the observable triple 𝒪_M, when regarded as an element of the meta-observer instance, satisfies the observer consistency condition with respect to its own classification. The observable triple consistently classifies the projection system that defines it — there is no self-referential inconsistency in applying the observer framework to the observer itself.

**Source:** CRPT; from [`SP1` (Obs.6.T1)](RF_Observer.md#sp-1-closure).

*Novelty Note.* **Basis (credited):** [`SP1` (Obs.6.T1)](RF_Observer.md#sp-1-closure). **New:** Self-Projection Theorem SP2: the observable triple 𝒪_M, when regarded as an element of the meta-observer instance, satisfies the observer consistency condition with respect to its own classification. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For any projection operator proj derived from
PA-WN or PA-NWF: ∃x ∈ 𝒰_M : proj(proj(x)) ≈ proj(x).

*Proof.* WF case: the sequence xₙ₊₁ = proj(xₙ) is non-increasing in derivation height; it
stabilises by well-foundedness of ℕ at some k with d_M(xₖ) = d_M(xₖ₊₁), giving
proj(xₖ) = xₖ. NWF case: PA-CoInd gives νF.(νF.x) ≃_M νF.x (maximality). ∎

### Admissible Encoding
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.6.D1 | `Enc` |  | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** An admissible encoding Enc : Terms(CRPT) × 𝒰_M → 𝒰_M represents CRPT-computable terms as substrate elements, subject to injectivity on terms, WF and NWF faithfulness (it reduces to the term's projection result in each aspect), and compositionality.

**Source:** CRPT; from [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** An admissible encoding Enc : Terms(CRPT) × 𝒰_M → 𝒰_M represents CRPT-computable terms as substrate elements, subject to injectivity on terms, WF and NWF faithfulness (it reduces to the term's projection result in each aspect), and compositionality. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

An *admissible encoding* is a function
Enc : Terms(CRPT) × 𝒰_M → 𝒰_M where Terms(CRPT) is the set of CRPT-computable
terms (built from variables, ρ_M, composition, and fixpoint constructors), satisfying:
- **(Enc-1) Injectivity on terms:** Enc(t₁, x) ≃_M Enc(t₂, x) ⟹ t₁ = t₂, where t₁ = t₂
 is **denotational** equality of terms: ⟦t₁⟧ = ⟦t₂⟧ as functions 𝒰_M → 𝒰_M
 (equivalently, Terms(CRPT) is quotiented by denotational equality before injectivity
 is stated). Syntactic equality is too fine: by Enc-2 all proj-computing terms at a
 convergent x land in one ≃_M fiber, yet syntactically distinct terms (e.g.
 CFix(Var) and CFix(Var) ∘ Var) compute the same function — injectivity can only
 separate terms that *denote* differently.
- **(Enc-2) WF faithfulness:** For any term t computing proj via RP-1 and x ∈ μT_{ρ,M}:
 ∃n : Enc(t, x) →^n y with NF(y) and y ≃_M proj(x).
- **(Enc-3) NWF faithfulness:** For any term t computing proj via CP-1 and x ∈ νT_{ρ,M}:
 ∃ an infinite path Enc(t, x) →^ω (z₀, z₁, ...) with ∀n : zₙ ≃_M proj|ₙ(x).
- **(Enc-4) Compositionality:** Enc(t₁ ∘ t₂, x) ≃_M Enc(t₁, Enc(t₂, x)).

### SP-3: Conditional Universality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.6.T3 | `SP3` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Self-Projection Theorem SP3: under the encoding Enc, the image Enc(𝒪_M) is a fixed point of the projection operator on M'. This is the formal content of Self-Projection: the observable triple is stable under the meta-projection, confirming that the observer architecture does not change when projected through its own observational lens.

**Source:** CRPT; from [`Enc` (Obs.6.D1)](RF_Observer.md#admissible-encoding) + [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple).

*Novelty Note.* **Basis (credited):** [`Enc` (Obs.6.D1)](RF_Observer.md#admissible-encoding) + [`Obs-Triple` (Obs.1.D5)](RF_Observer.md#coalgebraic-observable-triple). **New:** Self-Projection Theorem SP3: under the encoding Enc, the image Enc(𝒪_M) is a fixed point of the projection operator on M'. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Assuming an admissible encoding
Enc ([`Enc` (Obs.6.D1)](RF_Observer.md#admissible-encoding)): for every CRPT-computable projection operator proj, there
exists c_proj ∈ 𝒰_M such that for all x ∈ 𝒰_M: ρ_M*(Enc(c_proj, x)) ≃_M proj(x).

*Proof.* Given Enc, set c_proj := Enc(t_proj, ·) for the term t_proj computing proj.
For x ∈ μT_{ρ,M}: Enc-2 gives Enc(t_proj, x) →* y ≃_M proj(x). For x ∈ νT_{ρ,M}: Enc-3
gives the infinite path approximating proj(x). Compositions: Enc-4. ∎

### SP-3 Under the Enc Hypothesis

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Obs.6.R1 | `SP3-Enc` |  | **Observer** | Rem | **Novel** | ∅ |
**Synopsis:** SP-3 holds as a theorem under the explicit Enc (encoding) hypothesis.

**Source:** CRPT; from [`SP1` (Obs.6.T1)](RF_Observer.md#sp-1-closure).

*Novelty Note.* **Basis (credited):** [`SP1` (Obs.6.T1)](RF_Observer.md#sp-1-closure). **New:** SP-3 holds as a theorem under the explicit Enc (encoding) hypothesis. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

SP-3 is a theorem under the explicit Enc hypothesis. Enc is not guaranteed
by PA-* axioms; it is an additional realization structure (analogous to Gödel numbering).
Enc is verified for λ-calculus (Church encoding), ZFC (ordinal coding), and coalgebra
(structural encoding). For realizations without Enc, SP-3 does not apply.

---

## Obs.7 — Coherent Perturbation

*Purpose.* Coherent Perturbation. This section defines coherent perturbation — a structured modification of M's reduction strategy that preserves the observable triple — and proves that coherent perturbations form a group under composition. This is the stability theory of the CRPT observer architecture.*


### ρ_M-Perturbation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.7.D1 | `Perturb` | δρ_M | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** A perturbation of the projection operator ρ_M is a map ρ'_M satisfying C1–C2 that differs from ρ_M at only finitely many points. Perturbations are the local modifications of the dynamics whose observational detectability the rest of the Observer layer.7 analyzes.

**Source:** CRPT; from [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m).

*Novelty Note.* **Basis (credited):** [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** A perturbation of the projection operator ρ_M is a map ρ'_M satisfying C1–C2 that differs from ρ_M at only finitely many points. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A *perturbation* of ρ_M is a function
ρ'_M : 𝒰_M → 𝒰_M satisfying C1 and C2, with
|{x ∈ 𝒰_M | ρ'_M(x) ≠ ρ_M(x)}| < ∞ (finitely many points differ).

### CPEP
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.7.D2 | `CPEP` | CPEP | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** A substrate has the Coherent Perturbation Existence Property (CPEP) if every convergent non-fixpoint element admits a coherent ρ_M-perturbation into the persistent aspect whose persistent canonical orbit invariant CNF∞ matches its convergent canonical form CFix — every convergent element can be coherently continued into a persistent orbit with the same asymptotic destination.

**Source:** CRPT; from [`Perturb` (Obs.7.D1)](RF_Observer.md#ρ_m-perturbation) + [`CNF∞-Def` (Hor.3.D6)](RF_Horizon.md#canonical-orbit-invariant-cnf_m-ω-limit-quotient).

*Novelty Note.* **Basis (credited):** [`Perturb` (Obs.7.D1)](RF_Observer.md#ρ_m-perturbation) + [`CNF∞-Def` (Hor.3.D6)](RF_Horizon.md#canonical-orbit-invariant-cnf_m-ω-limit-quotient). **New:** A substrate has the Coherent Perturbation Existence Property (CPEP) if every convergent non-fixpoint element admits a coherent ρ_M-perturbation into the persistent aspect whose CNF∞ matches its convergent canonical form CFix. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A substrate (𝒰_M, →_ρ, →_σ) satisfies the
*Coherent Perturbation Existence Property* (CPEP) if for every x ∈ μT_{ρ,M} \ Fix(ρ_M)
there exists a ρ_M-perturbation ρ'_M and a persistent element x' ∈ νT_{ρ,M} reached from x
under the perturbation (x →_σ* x') with CNF∞_{M'}(x') = [CFix(ρ_M)(x)]_≈: every convergent
non-fixpoint element admits a coherent perturbation into the persistent aspect matching its
convergent canonical form. (Equivalently, the substrate is *reflective*, [`Refl-Abs-D` (Obs.7.D3)](RF_Observer.md#reflectiveabsorbing).)

### CPEP is Independent of PA-*
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.7.T1 | `CPEP-Ind` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** CPEP independence: the Coherent Perturbation Existence Property is independent of the PA-* axioms — neither CPEP nor ¬CPEP is provable from PA-WN…PA-Reach. Witnessed by two instances (M_cohere satisfying CPEP, M_absorb failing it) that both satisfy all PA-* axioms.

**Source:** CRPT; from [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep); independence via the M_cohere / M_absorb counter-PSs.

*Novelty Note.* **Basis (credited):** [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep). **New:** CPEP independence: the Coherent Perturbation Existence Property is independent of the PA-* axioms — neither CPEP nor ¬CPEP is provable from PA-WN…PA-Reach. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

CPEP is not provable from PA-WN
through PA-Reach, and ¬CPEP is not provable from them either. There exist substrates
satisfying all PA-* that satisfy CPEP, and others that satisfy all PA-* but fail CPEP.

*Proof.* We exhibit two explicit instances of PA-NWF + PA-Bisim + SC-1–SC-4 that
disagree on CPEP.

**Instance M_cohere (CPEP holds):** Let 𝒰 = ℕ⁺ ∪ {ω, ω′} with:
- ρ(n) = n−1 for n ≥ 2; ρ(1) = 1 (fixpoint). Fix(ρ) = {1}.
- ρ(ω) = ω′, ρ(ω′) = ω (the persistent aspect is a 2-cycle with no fixpoint, so its ρ-orbit never
  reaches Fix(ρ); hence ω, ω′ ∈ Pers(ρ) by [`Pers` (Sub.2.D1)](RF_Substrate.md#convergent-and-persistent-elements)).
- →_σ: n →_σ ω (embed each convergent element into the persistent cycle).
- ≈: ω ≈ ω′ ≈ 1 (the persistent cycle is bisimilar to the convergent fixpoint); every n ≥ 2 is its
  own bisimulation class. So [1]_≈ = {1, ω, ω′}.
- CNF(n) = 1 for all n ∈ ℕ⁺. CNF∞(ω) = [ω]_≈ = [1]_≈.

This satisfies PA-NWF (ω, ω′ have the non-terminating orbit ω → ω′ → ω → … under →_ρ, never
reaching Fix(ρ)), PA-Bisim (≈ as defined), SC-1/SC-4 (the persistent orbit visits the single
bisimulation class [1]_≈).

For any n ≥ 2 (convergent, CFix(ρ)(n) = 1) the perturbation ρ′ with ρ′(n) = ω (a →_σ-step, and
→_ρ ⊆ →_σ) carries n into the persistent cycle: x′ = ω ∈ νT_{ρ,M}, with CNF∞_{M′}(ω) = [ω]_≈ =
[1]_≈ = [CFix(ρ)(n)]_≈. So every convergent non-fixpoint admits a coherent perturbation.
CPEP holds. ✓ The substrate is reflective.

The instance satisfies PA-WN (ℕ⁺ part), PA-NWF (ω, ω′ part), PA-Reach (n →_σ ω). ✓

**Instance M_absorb (CPEP fails):** Let 𝒰 = ℕ⁺ ∪ {α, α′} with:
- ρ(n) = n−1 for n ≥ 2; ρ(1) = 1. ρ(α) = α′, ρ(α′) = α (the persistent aspect is a 2-cycle with no
  fixpoint, so α, α′ ∈ Pers(ρ) by [`Pers` (Sub.2.D1)](RF_Substrate.md#convergent-and-persistent-elements)).
- →_σ: n →_σ α for all n ≥ 1 (all convergent elements perturb only into the persistent cycle).
- ≈: α ≈ α′ (the cycle is a single bisimulation class), but α ≁ 1 (the persistent cycle is not
  bisimilar to the convergent fixpoint); every n ≥ 2 is its own class.
- CNF(n) = 1. CNF∞(α) = [α]_≈ ≠ [1]_≈.

For any n ≥ 2 the only persistent elements reachable under a perturbation are α, α′, with
CNF∞_{M′}(α) = [α]_≈ ≠ [1]_≈ = [CFix(ρ)(n)]_≈ (α ≁ 1: the persistent 2-cycle and the convergent
fixpoint are not bisimilar). So no coherent perturbation exists: (α / CNF∞) ≄_M CNF(n) = 1.
CPEP fails. ✓ The substrate is absorbing.

The instance satisfies PA-NWF (α, α′ part), PA-Bisim (≈ as defined), SC-1/SC-4. ✓

**Single-fixpoint case:** If |Fix(ρ_M)| = 1, then for any x ∈ μT_{ρ,M}, CFix(ρ_M)(x)
equals the unique fixpoint f. For any perturbation x →_σ* x' ∈ ∞_M, the unique
NFC class is the normal-form fiber NFC_M(f) = μT_{ρ,M} ([`≃-Eq` (Ker.12.T1)](RF_Kernel.md#_m-is-an-equivalence-relation)), so CNF∞_M(x') = [f]_≈ = [CFix(ρ_M)(x)]_≈.
CPEP holds trivially. ✓ ∎

### Reflective/Absorbing
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Obs.7.D3 | `Refl-Abs-D` |  | **Observer** | Def-Op | **Novel** | ∅ |
**Synopsis:** A substrate is *reflective* if every non-fixpoint convergent element admits a coherent perturbation into the persistent aspect whose persistent canonical form CNF∞ matches its convergent canonical form; it is *absorbing* if no such perturbation exists. This dichotomy classifies how perturbations propagate to orbit tails.

**Source:** CRPT; from [`Perturb` (Obs.7.D1)](RF_Observer.md#ρ_m-perturbation) + [`CNF∞-Def` (Hor.3.D6)](RF_Horizon.md#canonical-orbit-invariant-cnf_m-ω-limit-quotient).

*Novelty Note.* **Basis (credited):** [`Perturb` (Obs.7.D1)](RF_Observer.md#ρ_m-perturbation) + [`CNF∞-Def` (Hor.3.D6)](RF_Horizon.md#canonical-orbit-invariant-cnf_m-ω-limit-quotient). **New:** A substrate is *reflective* if every non-fixpoint convergent element admits a coherent perturbation into the persistent aspect whose persistent canonical form CNF∞ matches its convergent canonical form; it is *absorbing* if no such perturbation exists. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A substrate is *reflective* if for every
x ∈ μT_{ρ,M} \ Fix(ρ_M) there exists a perturbation x →_σ* x' ∈ νT_{ρ,M} such that
CNF∞_M(x') = [CFix(ρ_M)(x)]_≈. It is *absorbing* if for all such perturbations:
CNF∞_M(x') ≠ [CFix(ρ_M)(x)]_≈.

### Reflective/Absorbing Dichotomy
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Obs.7.T2 | `Refl-Abs-T` |  | **Observer** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The reflective/absorbing dichotomy determines CPEP: a reflective substrate satisfies CPEP, an absorbing substrate fails it, and mixed substrates satisfy only partial CPEP (the ∀x condition fails). This links the perturbation-propagation classification to the coherent-perturbation property.

**Source:** CRPT; from [`Refl-Abs-D` (Obs.7.D3)](RF_Observer.md#reflectiveabsorbing) + [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep).

*Novelty Note.* **Basis (credited):** [`Refl-Abs-D` (Obs.7.D3)](RF_Observer.md#reflectiveabsorbing) + [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep). **New:** The reflective/absorbing dichotomy determines CPEP: a reflective substrate satisfies CPEP, an absorbing substrate fails it, and mixed substrates satisfy only partial CPEP (the ∀x condition fails). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

A substrate is *reflective* if
ρ'_M perturbations propagate to affect the orbit tails; *absorbing* if perturbations
are absorbed before reaching the stable tail. Reflective ⟹ CPEP; absorbing ⟹ ¬CPEP.

*Proof.*
**(i) Reflective ⟹ CPEP:** If the substrate is reflective, then by [`Refl-Abs-D` (Obs.7.D3)](RF_Observer.md#reflectiveabsorbing),
for every x ∈ μT_{ρ,M} \ Fix(ρ_M) there exists a perturbation x →_σ* x' ∈ νT_{ρ,M} with
CNF∞_M(x') = [CFix(ρ_M)(x)]_≈. This is exactly [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep) (CPEP). ✓

**(ii) Absorbing ⟹ ¬CPEP:** If the substrate is absorbing, then by [`Refl-Abs-D` (Obs.7.D3)](RF_Observer.md#reflectiveabsorbing),
for all x ∈ μT_{ρ,M} \ Fix(ρ_M) and all perturbations x →_σ* x' ∈ νT_{ρ,M}:
CNF∞_M(x') ≠ [CFix(ρ_M)(x)]_≈. Hence no coherent perturbation exists, so the existential
condition in [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep) fails. Therefore ¬CPEP. ✓

*Remark.* The instance M_cohere from [`CPEP-Ind` (Obs.7.T1)](RF_Observer.md#cpep-is-independent-of-pa-) is reflective; M_absorb is absorbing.
Mixed substrates (neither purely reflective nor absorbing) satisfy partial CPEP —
some elements admit coherent perturbations, others do not. CPEP fails for mixed
substrates since the ∀x quantifier in [`CPEP` (Obs.7.D2)](RF_Observer.md#cpep) is not satisfied. ∎

---
