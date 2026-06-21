# CRPT ω-Tower — Instance: Reflective Localization (Loc, L ⊣ ι)

**Instance tag:** `Loc` · **Category:** categorical · **File:** `instances/categorical/CRPT_INST_LOCALIZATION.md`

A reflective subcategory and its reflector, realized as a CRPT instance — a **full ω-tower** in
rank/label order, CRPT genuinely applied. Labels `Loc.r.s.kn` ↔ `Rr.s.kn`; `Source` lines cite the
universal construct (hyperlinked into `../../CRPT_OMEGA_TOWER_R*.md`). "Model" only at R4. References:
Mac Lane *CWM* [1998] §IV; Gabriel–Zisman [1967]; Borceux [1994] (reflective subcategories);
Adámek–Rosický [1994] (localizations).

> **Headline structure (CRPT applied).** Let C be a category with a **reflective subcategory** D
> (inclusion ι : D ↪ C with left adjoint reflector L : C → D), e.g. Ab ⊂ Grp (abelianization),
> Sh ⊂ PSh (sheafification), compact-Hausdorff ⊂ Top (Stone–Čech). CRPT reads: the **projection
> operator is the reflector** ρ_Loc = ιL, the unit η_X : X → LX is the projection step, and the
> **fixpoints are exactly the local objects** D. The reflector is **idempotent** (L ι ≅ id, so
> L² ≅ L), which is precisely C3 — and means *the abstraction completes in one step*: every object is
> at derivation depth ≤ 1. This is the **adjunction instance**: CRPT's own slogan "projection =
> abstraction via a Galois insertion / adjunction" is here *literally the substrate's ρ*, with the
> instance's L ⊣ ι mirroring the tower's Reify ⊣ Collapse (Loc.6). Pure-WF, occupied classes **E**
> (local) and **B** (non-local) only — the *boundary-only tower* (no class C, since d ≤ 1).

---

## Loc.0 — Projection-System Layer

### Loc.0.1.D1 — The Localization Projection System
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.0.1.D1 | `Loc-ProjSys` | (𝒰_Loc, ρ_Loc) | **Specialized** | ↪ |
**Synopsis:** The carrier is the objects of C up to isomorphism; the projection is the reflector composed with the inclusion. Each object projects, in one step, to its reflection — a local object — and local objects are fixed.

**Source:** Specialized from [`ProjSys` (R0.1.D1)](../../CRPT_OMEGA_TOWER_R0.md); carrier 𝒰_Loc := Ob(C)/≅, map ρ_Loc := ιL ([Loc.1.8.D1](#loc18d1--the-reflector-as-projection-operator-ρ_loc)).

```
ι : D ↪ C  fully faithful inclusion ;  L : C → D  left adjoint (reflector) ;  L ⊣ ι
unit η_X : X → ι L X ;  𝒰_Loc := Ob(C)/≅ ;  ρ_Loc := ι L  (Loc.1.8.D1)
```

### Loc.0.1.D2 — Fiber and Observable Equivalence (Same Reflection)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.0.1.D2 | `Loc-Fiber` | ≃_Loc, L_Loc(X) | **Specialized** | ↪ |
**Synopsis:** Two objects are observably equivalent iff they have isomorphic reflections; the fiber of an object is the class of objects with the same reflection. The canonical forms are the local objects, so the fiber structure is the reflective subcategory D.

**Source:** Specialized from [`Fiber` (R0.1.D2)](../../CRPT_OMEGA_TOWER_R0.md); reflection is total, so ≃_Loc is a total equivalence.

```
X ≃_Loc Y  :⟺  L X ≅ L Y          (total: every object has a reflection)
L_Loc(X)   := { Y | L Y ≅ L X }    (the fiber over the local object L X)
```
The canonical forms are the objects of D; ≃_Loc-classes are indexed by Ob(D)/≅ — the fiber structure
*is* the reflective subcategory.

### Loc.0.2.D1 — Aspects: Pure-WF, Depth ≤ 1
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.0.2.D1 | `Loc-Asp` | Conv_Loc, Pers_Loc | **Specialized** | ↪ |
**Synopsis:** Idempotency makes every object reach a fixpoint in at most one step, so the convergent aspect is everything, the persistent aspect is empty, and every derivation height is 0 or 1. This is the boundary-only pure-WF instance.

**Source:** Specialized from [`Asp-Strat` (R1.9.D3)](../../CRPT_OMEGA_TOWER_R1.md); idempotency is C3 ([`ρ_M` R1.8.D1](../../CRPT_OMEGA_TOWER_R1.md)).

Conv_Loc = Ob(C)/≅ (every X reaches L X ∈ Fix in ≤ 1 step); Pers_Loc = ∅; d_Loc(X) ∈ {0,1}.

*Proof.* L X ∈ D and L(L X) ≅ L X (idempotency, since L ι ≅ id_D), so ρ_Loc(L X) ≅ L X — L X is a
fixpoint, reached from X in one step (or zero, if X already local). ∎

---

## Loc.1 — Substrate, Axioms, Operator, Canonical Form

### Loc.1.1.D1 — The Localization Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.1.1.D1 | `Loc-Sub` | (Ob(C)/≅, →_η, →_mor, 𝒯_disc) | **Specialized** | ↪ |
**Synopsis:** The substrate is the objects of C with the reflection-unit as projection axis, the morphisms of C as structural axis, and the discrete topology (no persistent orbits).

**Source:** Specialized from [`Sub` (R1.1.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
X →_η Y   :⟺  Y ≅ L X and X ∉ D   (the reflection step, witnessed by the unit η_X : X → LX)
X →_mor Y :⟺  X →_η Y  ∨  ∃ morphism X → Y in C    (→_η ⊆ →_mor)
𝒯_disc    := discrete (Pers = ∅, PA-WN_top vacuous)
```
The structural axis →_mor carries the full categorical hom-structure; the projection axis →_η is the
reflection. →_η ⊆ →_mor (the unit η_X is a morphism).

### Loc.1.8.D1 — The Reflector as Projection Operator ρ_Loc
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.1.8.D1 | `Loc-ρ` | ρ_Loc = ιL | **Specialized** | ↪ |
**Synopsis:** The projection operator is the reflector ιL : C → C — an idempotent monad. It sends each object to its reflection and fixes local objects. This is the distinctive feature of the instance: the CRPT projection operator is realized as a categorical reflector / idempotent monad.

**Source:** Specialized from [`ρ_M` (R1.8.D1)](../../CRPT_OMEGA_TOWER_R1.md); idempotent monad Mac Lane §VI.1, Borceux §4.2.

ρ_Loc(X) := ι L X, with the unit η_X : X → ρ_Loc(X) the projection step.

**C1–C3.** C1: a non-local X steps (X →_η LX via η_X); a local X is fixed (η_X iso). **C2
(bisimulation-equivariance):** L is a functor, so X ≅ Y ⟹ LX ≅ LY — ρ_Loc preserves the structural
equivalence (≅, which is the bisimulation here, Loc.1.3.T1). **C3 (idempotency):** L ι ≅ id_D, so
ρ_Loc² ≅ ρ_Loc — *this is exactly the idempotent-monad law*, the categorical form of C3. Single-valued
up to ≅ (reflections are unique up to unique iso by the universal property). ✓

### Loc.1.8.D3 — Fixpoints = Local Objects = Normal Forms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.8.D3 | `Loc-Fix` | Fix(ρ_Loc) | **Specialized** | ↪ |
**Synopsis:** The fixpoints are exactly the local objects (the reflective subcategory D), which are the normal forms; idempotency forbids non-local fixpoints, so PA-FixNF holds.

**Source:** Specialized from [`Fix` (R1.8.D3)](../../CRPT_OMEGA_TOWER_R1.md) + [`Fix=NF` (R1.8.T2)](../../CRPT_OMEGA_TOWER_R1.md); profiled meaning [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

Fix(ρ_Loc) = Ob(D)/≅ = NF(→_η).

*Proof.* X ∈ D ⟹ η_X iso ⟹ ρ_Loc(X) ≅ X (local objects are fixed; they are →_η-terminal = NF). Conversely
ρ_Loc(X) ≅ X ⟹ X ≅ LX ∈ D, so X is local. No non-NF self-loop: a non-local X has the genuine step
η_X to LX ≇ X. Hence Fix = local = NF and PA-FixNF holds. ∎

### Loc.1.2.D1 — Localization Axiom Profile (Pure-WF, PA-FixNF Global)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.1.2.D1 | `Loc-Profile` | Profile(Loc) | **Specialized** | ↪ |
**Synopsis:** Localization satisfies the convergent axioms and PA-FixNF globally; persistent axioms are vacuous; PA-Conf is automatic from the universal property (reflections unique up to iso).

**Source:** Specialized from [`Ax-Profile` (R1.5.D3)](../../CRPT_OMEGA_TOWER_R1.md), scopes [`Ax-Scope` (R1.5.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
Profile(Loc) = ( PA-Profile_Loc , LA_Loc )
  PA-WN     Global          — d_Loc ≤ 1: every object reflects in one step             (Loc.1.2.T1)
  PA-Conf   Global          — reflection unique up to unique iso (universal property)   (Loc.1.2.T2)
  PA-FixNF  Global          — Fix = local = NF (idempotency)                            (Loc.1.8.D3)
  PA-NWF    Scoped-vacuous  — Pers = ∅ (pure-WF)
  PA-Prod   Global          — the unit η_X is the observable content of the step
  PA-Bisim  Global          — ≅ (categorical iso) is the bisimulation; L respects it
  PA-Reach  Scoped-vacuous  — ∞ = ∅
  PA-WN_top Vacuous         — ∞ = ∅
  PA-CoInd  theorem(SOL)/LA — νF = ∅ (vacuous)
LA_Loc = { LA-refl , IC_≅ }   (the adjunction L ⊣ ι; isomorphism as identity)
```

### Loc.1.2.T1 — PA-WN: One-Step Reflection
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.2.T1 | `Loc-WN` | | **Specialized** | ↪ |
**Synopsis:** Every object reaches its local reflection in at most one projection step, so PA-WN holds with derivation height bounded by 1 — the strongest possible termination.

**Source:** Specialized from [PA-WN (R1.2.Ax1)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* By idempotency (Loc.0.2.D1), ρ_Loc(X) = LX ∈ Fix; so d_Loc(X) ≤ 1 and the orbit terminates at
the first step. PA-WN holds Global. ∎

### Loc.1.2.T2 — PA-Conf: Uniqueness of Reflection
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.2.T2 | `Loc-Conf` | | **Specialized** | ↪ |
**Synopsis:** The universal property of the reflection makes it unique up to unique isomorphism, so the projection is single-valued (up to ≅) and confluence is immediate.

**Source:** Specialized from [PA-Conf (R1.2.Ax2)](../../CRPT_OMEGA_TOWER_R1.md); universal property of the unit (Mac Lane §IV.1).

*Proof.* Given η_X : X → LX and η'_X : X → L'X both reflections into D, the universal property yields a
unique iso LX ≅ L'X commuting with the units. So ρ_Loc(X) is determined up to unique iso — single-valued
in Ob(C)/≅ — and reduction is confluent. ∎

### Loc.1.3.T1 — PA-Bisim: Isomorphism as the Bisimulation
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.3.T1 | `Loc-Bisim` | ≅ | **Specialized** | ↪ |
**Synopsis:** Categorical isomorphism is the bisimilarity of this instance, and the reflector preserves it (functoriality), so PA-Bisim holds; bisimilar (isomorphic) objects have isomorphic reflections.

**Source:** Specialized from [PA-Bisim (R1.3.Ax1)](../../CRPT_OMEGA_TOWER_R1.md).

≅ is an equivalence and a congruence for the categorical structure; L is a functor, so X ≅ Y ⟹ LX ≅ LY
(C2). On Ob(C)/≅, isomorphic objects are identified, and ≅ refines ≃_Loc (X ≅ Y ⟹ LX ≅ LY ⟹ X ≃ Y). ∎

### Loc.1.5.D2 — Instance-Local Axioms LA_Loc
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.1.5.D2 | `Loc-LA` | LA_Loc | **Specialized** | ↪ |
**Synopsis:** The local data are the reflective adjunction L ⊣ ι (which defines the projection) and isomorphism as the identity condition — the categorical analogue of extensionality.

**Source:** Specialized from [`LA_M` (R1.5.D2)](../../CRPT_OMEGA_TOWER_R1.md); IC analogue [`IC_M-LA_M` (R1.5.R4)](../../CRPT_OMEGA_TOWER_R1.md).

```
LA-refl : the adjunction L ⊣ ι with unit η, counit ε (ε iso, D reflective)
IC_≅    : isomorphic objects are identified (work in Ob(C)/≅)
```

### Loc.1.5.D3 — CRPT-Instance Certificate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.5.D3 | `Loc-Inst` | | **Specialized** | ↪ |
**Synopsis:** A reflective localization is a CRPT instance: non-trivial, with a consistent witnessed pure-WF profile.

**Source:** Specialized from [`CRPT-Inst` (R1.5.D4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* (1) Non-trivial: Ob(C) ≠ ∅. (2) Consistent: Loc.1.2.T1/T2 + PA-FixNF (Loc.1.8.D3) jointly
hold; persistent axioms vacuous. (3) Witness: any local object (∈ D) is a fixpoint witnessing the WF
aspect; any non-local object witnesses a depth-1 element. (Non-degeneracy requires D ⊊ C, i.e. a
genuine non-local object.) ∎

### Loc.1.11.T1 — CNF_Loc: The Reflection
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.11.T1 | `Loc-CNF` | CNF_Loc | **Specialized** | ↪ |
**Synopsis:** The canonical form of an object is its reflection L X — the universal local approximation. The canonical-form map is the reflector itself, total, with image the reflective subcategory D.

**Source:** Specialized from [`CFix-NM` (R1.11.D1)](../../CRPT_OMEGA_TOWER_R1.md) + [`CNF-Uniq` (R1.11.T2)](../../CRPT_OMEGA_TOWER_R1.md).

CNF_Loc(X) := ρ_Loc^{d_Loc(X)}(X) = L X ∈ D, total, unique up to ≅ (Loc.1.2.T2). The unit η_X : X → LX
is the universal arrow to a local object — CNF is the abstraction function, *and here it is an
adjoint*, a literal instance of the Galois/Cousot–Cousot abstraction the universal CNF generalizes
([`RP=Abs` R1.8.T4](../../CRPT_OMEGA_TOWER_R1.md)). ∎

---

## Loc.2 — Horizons and the Six-Class Partition

### Loc.2.1.T1 — Horizons: H_S from Many-to-One Reflection; No Depth ≥ 2
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.2.1.T1 | `Loc-Horiz` | | **Specialized** | ↪ |
**Synopsis:** Because many objects reflect to the same local object, every object with a co-reflecting sibling has H_S = ⊤; and since derivation height never exceeds 1, the kernel of any reflection contains the depth-0 local object, so H_I = ⊥ everywhere — there is no H_I = ⊤ class. The reflection's non-injectivity is the source of the horizon.

**Source:** Specialized from [`H_S` (R2.1.D1)](../../CRPT_OMEGA_TOWER_R2.md) + [`H_I` (R2.1.D2)](../../CRPT_OMEGA_TOWER_R2.md), decided by [`H_I-Dec` (R2.1.C1)](../../CRPT_OMEGA_TOWER_R2.md).

For X with reflection LX: ρ_Loc⁻¹(LX) = { Y : LY ≅ LX } ⊇ { LX (depth 0), and any non-local Y with
LY ≅ LX (depth 1) }. **H_S(X) = ⊤** whenever the reflection is non-injective at LX (the generic case:
≥ 2 objects share the reflection). **H_I(X) = ⊥** for all X: the kernel ρ_Loc⁻¹(LX) always contains
the depth-0 local object LX, so it is never derivation-height-uniform (it has both depth 0 and, for
non-local X, depth 1) — by H_I-Dec, H_I = ⊥. There is **no depth ≥ 2**, hence no H_I = ⊤. ∎

### Loc.2.2.T1 — Six-Class Partition: E and B Only (Boundary-Only Tower)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.2.2.T1 | `Loc-6Part` | | **Specialized** | ↪ |
**Synopsis:** Localization occupies exactly classes E (local objects, the fixpoints) and B (non-local objects, depth 1); A, C, D, F are empty. The absence of class C (no H_I = ⊤) is the categorical signature: the reflection is a one-step, boundary abstraction.

**Source:** Specialized from [`6-Part` (R2.2.T1)](../../CRPT_OMEGA_TOWER_R2.md); F empty by [`F=∅` (R2.2.T2)](../../CRPT_OMEGA_TOWER_R2.md).

| Object | d_Loc | Q1 (Fix) | H_S | H_I | Class |
|:---|:---:|:---:|:---:|:---:|:---:|
| local (∈ D) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| non-local | 1 | ⊥ | ⊤ | ⊥ | **B** |

*Proof.* H_I = ⊥ everywhere (Loc.2.1.T1), so the H_I = ⊤ classes **C, F are empty**. H_S = ⊤ on the
generic (non-injective-reflection) objects empties A, D. Local objects are fixpoints (Q1=⊤ ⇒ **E**);
non-local are depth-1 non-fixpoints (Q1=⊥ ⇒ **B**). Class **C empty** because d ≤ 1 forbids the
non-normal-image case that yields H_I = ⊤. This **boundary-only** occupancy (E + B) distinguishes
localization from the multi-step instances (λ, GB), which also occupy C. ∎

*Degenerate sub-case.* If a local object has *no* non-local sibling reflecting to it (injective at
that point), it has H_S = ⊥ and sits in class **D** (isolated fixpoint); a non-local object that is the
unique preimage of its reflection would be class **A**. For genuine localizations (Ab⊂Grp, Sh⊂PSh)
the reflection is massively non-injective, so E/B dominate.

---

## Loc.3 — Observer

### Loc.3.1.D1 — The Localization Observable Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.3.1.D1 | `Loc-Obs` | (PV_Loc, HC_Loc, AD_Loc) | **Specialized** | ↪ |
**Synopsis:** The observer reads an object via a binary local/non-local point value, its class (E or B), and its reflection. The observer is complete for the localization: two objects are indistinguishable iff they have the same reflection.

**Source:** Specialized from [`PV-Obs` (R3.1.D2)](../../CRPT_OMEGA_TOWER_R3.md), [`HC-Obs` (R3.1.D3)](../../CRPT_OMEGA_TOWER_R3.md), [`AD-Obs` (R3.1.D4)](../../CRPT_OMEGA_TOWER_R3.md).

```
PV_{Loc,c}(X) := c^{d_Loc(X)} ∈ {1, c}    HC_Loc(X) := class ∈ {E, B}    AD_Loc(X) := L X ∈ D
```
Discernibility ([`Disc-Obs` R3.1.R3](../../CRPT_OMEGA_TOWER_R3.md)) = ≃_Loc = same reflection: the
observer computes the localization functor.

---

## Loc.4 — Instance Algebra and Model Correspondence

### Loc.4.2.T1 — Faithful Embedding; the Adjunction as Galois Insertion
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.4.2.T1 | `Loc-Emb` | | **Specialized** | ↪ |
**Synopsis:** Localization instantiates the universal framework as a faithful embedding, and its defining adjunction L ⊣ ι is exactly the Galois-insertion shape that the universal recursive projection abstracts — so this instance realizes CRPT's abstraction architecture concretely at the object level.

**Source:** Specialized from [`Inst-Emb` (R4.2.D4)](../../CRPT_OMEGA_TOWER_R4.md); the abstraction-as-adjoint theorem [`RP=Abs` (R1.8.T4)](../../CRPT_OMEGA_TOWER_R1.md).

The vocabulary maps ρ ↦ ιL, Fix ↦ Ob(D), ≃ ↦ same-reflection, ≈ ↦ ≅ faithfully (↪). The reflective
adjunction L ⊣ ι is a **Galois insertion** between (Ob(C)/≅, →) and (Ob(D)/≅, =): L ι ≅ id (the
insertion), η the unit — precisely [`RP=Abs` (R1.8.T4)](../../CRPT_OMEGA_TOWER_R1.md) made an
object-level adjunction. Localization is thus the instance whose ρ *is* the abstraction adjoint.

### Loc.4.3.T1 — Model Correspondence: Loc ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.4.3.T1 | `Loc-Model` | | **Specialized** | ↪ |
**Synopsis:** A reflective localization is a model of the CRPT theory under its pure-WF profile; here only is it called a model. It is the categorical pure-WF model whose projection is an idempotent monad.

**Source:** Specialized from [`Mod-Corr` (R4.3.T1)](../../CRPT_OMEGA_TOWER_R4.md) over [`Σ_CRPT` (R4.3.D10)](../../CRPT_OMEGA_TOWER_R4.md).

*Proof.* Loc.1.5.D3 + Mod-Corr: the Σ_CRPT-structure on Ob(C)/≅ satisfies the convergent axioms
globally (PA-Conf via the universal property) and the persistent ones vacuously. Hence Loc ⊧ T_CRPT, a
pure-WF model. ∎

---

## Loc.5 — Persistent Invariants (Empty)

### Loc.5.1.R1 — The Persistent Rank Is Unoccupied
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Loc.5.1.R1 | `Loc-NoPers` | | **Derived** | ≅∘ |
**Synopsis:** Idempotency makes the persistent aspect empty (every orbit terminates in one step), so the entire R5 layer (AOI, NWF classes, CPD, tiers) is vacuous — recorded, not omitted.

**Source:** Derived from Loc.0.2.D1 (Pers = ∅) + R5.

AOI_Loc, CNF∞_Loc, CPD_Loc, and the NWF classes are defined over Pers_Loc = ∅, hence empty. The
boundary-only tower has, in addition to no class C, no persistent content at all.

---

## Loc.6 — Reify Tower (The Mirror)

### Loc.6.5.D2 — Reify(Loc) and the Reify ⊣ Collapse Mirror
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.6.5.D2 | `Loc-Reify` | Reify(Loc) | **Specialized** | ↪ |
**Synopsis:** The instance's own reflective adjunction L ⊣ ι is the same shape as the tower's Reify ⊣ Collapse: Collapse(Loc) is the reflective subcategory D (the local objects), and the unit η is both the localization unit and the Collapse-reflector unit. Localization is the instance where the tower's abstraction adjunction and the instance's projection coincide.

**Source:** Specialized from [`Reify-Def` (R6.5.D2)](../../CRPT_OMEGA_TOWER_R6.md) + the adjunction [`Reify⊣Coll` (R6.2.T4)](../../CRPT_OMEGA_TOWER_R6.md); [`Collapse` R6.1](../../CRPT_OMEGA_TOWER_R6.md).

Collapse(Loc) = the discrete instance on Ob(D)/≅ = the local objects (the ≃_Loc-classes), with the
collapse map κ = L. Thus **Collapse for this instance is the reflector**, and the universal
Reify ⊣ Collapse adjunction restricts to the instance's own L ⊣ ι. Reify(Loc) = FMA over Q_Loc = D;
η_{Loc} : Loc → Collapse(Reify(Loc)) is the localization unit. Localization is *self-reflective*: its
projection operator and the tower's reflector are one adjunction. ∎

---

## Loc.ω — Self-Application (Localizing Localizations)

### Loc.ω.1.T1 — The 2-Category of Reflective Subcategories
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.ω.1.T1 | `Loc-Self` | | **Specialized** | ↪ |
**Synopsis:** Reflective subcategories of C themselves form a (large) lattice/2-category, and "take the reflective closure" is an idempotent operation on it — a localization of localizations. So the localization instance self-applies: the construction applies to its own ambient structure, completely characterized as the lattice of reflective subcategories.

**Source:** Specialized from [`Self-Model` (Rω.1.T1)](../../CRPT_OMEGA_TOWER_Rω.md); the lattice of reflective subcategories (Adámek–Rosický §6, the "orthogonality" structure).

The reflective subcategories of C form a complete lattice ℛ(C) under inclusion (intersection of
reflective subcategories is reflective). "Reflective closure" cl : Sub(C) → ℛ(C) is itself an
idempotent reflector on Sub(C) — a *localization at the meta-level*. Hence Loc applies to its own
ambient: (ℛ(C), cl) is again a localization instance, a faithful self-embedding (↪,
[`Inst-Emb` R4.2.D4](../../CRPT_OMEGA_TOWER_R4.md)). The Rω self-application is the localization
operation reflected onto the lattice of localizations — closed and complete. ∎

---

## Loc — Rank Coverage

| Rank | Instantiated | Vacuous / Inherited |
|:---|:---|:---|
| **R0** | Loc.0.1.D1 ProjSys · Loc.0.1.D2 Fiber (= D) · Loc.0.2.D1 aspects (pure-WF, d ≤ 1) | horizon locus = R2 kernel; HV-duality (η / morphisms); SOL-1 (→\* closure); **Finite-Collapse N/A** for large C |
| **R1** | Loc.1.1.D1 Sub · Loc.1.8.D1/D3 ρ_Loc/Fix · Loc.1.2.D1 profile · Loc.1.2.T1/T2 + Loc.1.3.T1 · Loc.1.5.D2/D3 · Loc.1.11.T1 CNF | d_Loc inline (R1.10, ≤1); aspect operators degenerate (R1.9.R2); minimality inherited (R1.6) |
| **R2** | Loc.2.1.T1 horizons · Loc.2.2.T1 six-class (E,B; no C) | persistent CNF∞ (R2.3) **empty** |
| **R3** | Loc.3.1.D1 observer (= L) | CPD empty; coinduction degenerate |
| **R4** | Loc.4.2.T1 Inst-Emb (adjunction = Galois insertion) · Loc.4.3.T1 Mod-Corr | algebra/category membership inherited |
| **R5** | Loc.5.1.R1 (rank provably empty) | AOI / NWF / tiers empty |
| **R6** | Loc.6.5.D2 Reify/Collapse — **Collapse = the reflector** (mirror) | FMA inherited |
| **Rω** | Loc.ω.1.T1 self-application (lattice of reflective subcategories, proved) | — |

## Loc — Summary

**Profile:** pure-WF; convergent axioms + **PA-FixNF Global**; persistent axioms vacuous. **Aspects:**
Conv = Ob(C)/≅, Pers = ∅, **d ≤ 1**. **Occupied classes:** E (local objects = D) and B (non-local) —
**no class C** (the boundary-only tower; H_I = ⊥ everywhere). **Canonical form:** CNF_Loc = L = the
reflector, image = the reflective subcategory D. **Distinctive CRPT content:** the projection operator
**is an idempotent monad / reflector**, and the instance's defining adjunction L ⊣ ι **coincides with
the tower's Reify ⊣ Collapse** (Loc.6) — localization is the instance where CRPT's abstraction
architecture is literally the substrate's dynamics. Examples: Ab ⊂ Grp, Sh ⊂ PSh, KHaus ⊂ Top.
