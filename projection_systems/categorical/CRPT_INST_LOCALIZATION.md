> **Reification Fractal Port** | Projection System realization
>
> This file documents a domain-specific projection system realization.
> See RF_Conventions.md for the complete naming conventions.

---

# CRPT ω-Tower — Instance: Reflective Localization (Loc, L ⊣ ι)

**Instance tag:** `Loc` · **Category:** categorical · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

A **model specification** for the CRPT ω-Tower: a reflective subcategory and its reflector, described
in CRPT's language, abstract and engine-neutral. **§Loc.0–Loc.1 are the defining data**; **§Loc.2–Loc.10
are the derived structure**. The single claim is a proved **faithful embedding** (§Loc.10). Genesis =
the recursive-projection chain.

> **What Loc is, in CRPT terms (derived below).** Let `C` have a reflective subcategory `D` (inclusion
> `ι:D↪C`, left adjoint reflector `L:C→D`), e.g. Ab⊂Grp (abelianization), Sh⊂PSh (sheafification),
> KHaus⊂Top (Stone–Čech). CRPT reads: the **projection operator is the reflector** `π_Loc=ιL`; it is
> **idempotent** (`Lι≅id`, so `L²≅L`) — which is exactly C3 — so the abstraction completes **in one
> step** and every derivation depth is ≤ 1. `Fix` = the **local objects** `D` = NF; pure-WF. The
> distinctive content: the projection **is an idempotent monad / reflector**, and the instance's
> defining adjunction `L ⊣ ι` **coincides with the tower's** `Reify ⊣ Collapse` (Loc.9). Occupied
> classes are **E (local) and B (non-local) only — no class C** (the *boundary-only* tower). References:
> Mac Lane [1998] §IV; Borceux [1994]; Adámek–Rosický [1994].

---

## Loc.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies: the objects, the reflector as the one-step projection,
the (≤1) convergence datum, the structural relation, the topology, the local axioms.

### Loc Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.0.D1 | `Loc-U` | 𝒰_Loc | **Specialized** | ↪ |
**Synopsis:** The universe is the objects of C up to isomorphism.

**Source:** Mac Lane [1998] §IV.3; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

```
ι : D ↪ C fully faithful ;  L : C → D left adjoint (reflector) ;  L ⊣ ι ;  unit η_X : X → ιLX
𝒰_Loc := Ob(C)/≅
```

### The One-Step Projection π_Loc = ιL (the reflector)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.0.D2 | `Loc-π` | π_Loc = ιL, NF | **Specialized** | ↪ |
**Synopsis:** The projection is the reflector ιL — an idempotent monad — sending each object to its reflection (a local object) and fixing local objects. The CRPT projection operator is here a categorical reflector.

**Source:** Mac Lane §VI.1, Borceux §4.2 (idempotent monads/reflective subcategories); specialized from `ρ_M` (R1.8.D1) / `π` of `ProjSys` (R0.1.D1).

```
π_Loc(X) := ι L X ;  unit η_X : X → π_Loc(X) the projection step
NF(→_η) := Ob(D)/≅   (the local objects — η_X iso, →_η-terminal)
```
**C1–C3.** C1: non-local `X` steps (`X →_η LX` via `η_X`); local `X` fixed. C2: `L` functorial, `X≅Y ⟹
LX≅LY` (preserves ≅ = the bisimilarity). **C3: `Lι≅id` ⟹ `π_Loc²≅π_Loc`** — *this is the idempotent-monad
law, the categorical form of C3.* Single-valued up to ≅ (reflection unique by the universal property).

### The Convergence Datum d_Loc (≤ 1; total, decidable)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.0.D3 | `Loc-d` | d_Loc, Fix(π_Loc) | **Specialized** | ↪ |
**Synopsis:** Idempotency makes the convergence datum bounded by 1 — every object reaches a fixpoint in at most one step — and total. The fixpoints are exactly the local objects.

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1), `d_M` (R1.10.D2); idempotency (C3).

```
Fix(π_Loc) := { X | π_Loc(X)≅X } = Ob(D)/≅   (the local objects = NF)
d_Loc(X) := 0 if X local, else 1            (TOTAL, ≤ 1; decidable given the reflector)
```
*Proof.* `LX∈D` and `L(LX)≅LX` (idempotency) ⟹ `π_Loc(LX)≅LX`, so `LX∈Fix`, reached from `X` in one
step (zero if `X` already local). Hence `d_Loc ≤ 1`, total. ∎

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.0.D4 | `Loc-σT` | →_σ, 𝒯_disc | **Specialized** | ↪ |
**Synopsis:** The structural relation is the morphisms of C (containing the reflection unit); the topology is discrete (no persistent orbits).

**Source:** specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1).

```
X →_σ Y := X →_η Y ∨ ∃ morphism X→Y in C     (→_η ⊆ →_σ)
𝒯_disc := discrete    (Pers_Loc = ∅ ⟹ PA-WN_top vacuous)
```

### Local Axioms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.0.D5 | `Loc-LA` | LA_Loc, IC_Loc | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the reflective adjunction L ⊣ ι (which defines the projection) and isomorphism as the identity condition — the categorical analogue of extensionality.

**Source:** specialized from `LA_M` (R1.5.D2), `IC_M-LA_M` (R1.5.R4).

```
LA-refl : the adjunction L ⊣ ι (unit η, counit ε iso, D reflective)
IC_Loc : isomorphic objects identified (work in Ob(C)/≅)    native ≈_Loc = ≃_Loc = ≅ / same-reflection
```

> **Implementable core (summary of §Loc.0).** A model realizes Loc by `(Ob(C)/≅, π_Loc=ιL, d_Loc≤1, →_σ,
> 𝒯_disc, LA_Loc)`. The reflector is the only computation; everything is one-step.

---

## Loc.1 — Axiom Profile (what the defining data satisfies)

### Loc Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.T1 | `Loc-Profile` | Profile(Loc) | **Specialized** | ↪ |
**Synopsis:** Loc satisfies the convergent axioms and PA-FixNF globally; persistent axioms vacuous (∞ = ∅). Pure-WF, with `d ≤ 1`.

**Source:** `Ax-Profile` (R1.5.D3), scopes `Ax-Scope` (R1.5.D1), `CRPT-Inst` (R1.5.D4).

| axiom | scope | the categorical fact | proof |
|:---|:---|:---|:---|
| PA-WN | Global | every object reflects in ≤ 1 step | Loc.1.T2 |
| PA-Conf | Global | reflection unique up to unique iso (universal property) | Loc.1.T2 |
| PA-FixNF | Global | Fix = local objects = NF (idempotency) | Loc.1.T3 |
| PA-NWF | Scoped-vacuous | ∞_Loc = ∅ | Loc.1.T2 |
| PA-Prod | Global | the unit η_X is the observable content | — |
| PA-Bisim | Global | ≅ is the bisimilarity; L respects it | — |
| PA-Reach / PA-WN_top / PA-CoInd | vacuous | ∞ = ∅ | Loc.1.T2 |

**Profile type = Pure-WF (boundary-only, d ≤ 1).** **CRPT-Inst:** `Ob(C)≠∅`; witnessed (any local object
∈ Fix; non-degenerate when `D ⊊ C`). ∎

### One-Step Reflection, Uniqueness, Pure-WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.T2 | `Loc-WN` | | **Specialized** | ↪ |
**Synopsis:** Every object reaches its local reflection in ≤ 1 step (PA-WN, idempotency); the reflection is unique up to unique iso (PA-Conf, universal property); ∞ = ∅ (pure-WF).

**Source:** PA-WN (R1.2.Ax1), PA-Conf (R1.2.Ax2), PA-NWF (R1.2.Ax4); Mac Lane §IV.1.

*Proof.* **PA-WN:** `d_Loc≤1` (Loc.0.D3). **PA-Conf:** given `η_X:X→LX` and `η'_X:X→L'X` into `D`, the
universal property yields a unique iso `LX≅L'X` commuting with the units, so `π_Loc(X)` is determined up
to unique iso — confluent. **Pure-WF:** `↓_Loc=Ob(C)/≅`, `∞_Loc=∅`. ∎

### PA-FixNF Holds (idempotency)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.T3 | `Loc-FixNF` | Fix=NF | **Specialized** | ↪ |
**Synopsis:** The fixpoints are exactly the local objects (the reflective subcategory), which are the normal forms; idempotency forbids non-local fixpoints, so PA-FixNF holds.

**Source:** PA-FixNF (R1.2.Ax3); via idempotency.

*Proof.* `X∈D ⟹ η_X` iso `⟹ π_Loc(X)≅X` (local fixed, →_η-terminal). Conversely `π_Loc(X)≅X ⟹ X≅LX∈D`,
so `X` local. No non-local fixpoint (a non-local `X` has the genuine step `η_X` to `LX≇X`). So `Fix=NF`. ∎

### Aspect Partition (d ≤ 1)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.1.T4 | `Loc-Asp` | ↓_Loc, ∞_Loc | **Specialized** | ↪ |
`↓_Loc = Ob(C)/≅` (every object reflects in ≤1 step), `∞_Loc = ∅`, `d_Loc ∈ {0,1}`. **Pure-WF,
boundary-only.** **Source:** `Asp-Strat` (R1.9.D3), idempotency C3. ∎

---

## Loc.2 — Aspect × Mode (derived)

### Aspects and Modes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.2.T1 | `Loc-AspMode` | | **Specialized** | ↪ |
**Synopsis:** Convergent = everything (d ≤ 1); persistent = empty; the only mode is recurrence (one-step reflection). Boundary-only pure-WF — there is no aspect/mode variation and no depth beyond 1.

**Source:** `Asp-Strat` (R1.9.D3), `Mode` (R1.4.D1). ∎

---

## Loc.3 — Fibers (derived)

### Fibers = the Reflective Subcategory D
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.3.T1 | `Loc-Fiber` | ≃_Loc | **Specialized** | ↪ |
**Synopsis:** Two objects are observably equivalent iff they have isomorphic reflections; the fiber of an object is the class with the same reflection. The fiber structure is indexed by the local objects D.

**Source:** `Fiber` (R0.1.D2) (total — reflection always exists), `CNF=CR` (R1.12.T2).

`X ≃_Loc Y :⟺ LX ≅ LY`; `L_Loc(X) = {Y | LY≅LX}` (the fiber over `LX∈D`). The ≃-classes are indexed by
`Ob(D)/≅` — the fiber structure *is* the reflective subcategory. ∎

---

## Loc.4 — Horizons (derived)

### Horizons: H_S from Non-Injective Reflection; No Depth ≥ 2
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.4.T1 | `Loc-Horiz` | H_S, H_I, H_O | **Specialized** | ↪ |
**Synopsis:** Because many objects reflect to the same local object, every object with a co-reflecting sibling has H_S = ⊤; and since d ≤ 1, the kernel of any reflection contains the depth-0 local object, so H_I = ⊥ everywhere — there is no H_I = ⊤. The reflection's non-injectivity is the source of the horizon.

**Source:** `H_S` (Hor.1.D1), `H_I` (Hor.1.D2), `H_O` (Hor.1.D4); `H_I-Dec` (Hor.1.C1).

*Proof.* For `X` with `LX`, the preimage `π_Loc⁻¹(LX) = {Y | LY≅LX}` contains `LX` (depth 0) and (for
non-local `X`) depth-1 objects: **H_S(X)=⊤** when the reflection is non-injective at `LX` (the generic
case). **H_I(X)=⊥ for all X:** the kernel always contains the depth-0 local object `LX`, so it is never
derivation-height-uniform (depths 0 and 1 mix); by H_I-Dec, H_I=⊥. There is **no depth ≥ 2**, hence no
H_I=⊤. **H_O:** `d=1`. ∎

---

## Loc.5 — Classifications (derived)

### Six-Class: E and B Only (Boundary-Only Tower)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.5.T1 | `Loc-6Class` | | **Specialized** | ↪ |
**Synopsis:** Loc occupies E (local objects, the fixpoints) and B (non-local objects, depth 1); A, C, D, F empty. The absence of class C (no H_I = ⊤) is the categorical signature: the reflection is a one-step, boundary abstraction.

**Source:** `6-Part` (Hor.2.T1), `F=∅` (Hor.2.T2).

| object | d_Loc | Fix | H_S | H_I | class |
|:---|:---:|:---:|:---:|:---:|:---:|
| local (∈ D) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| non-local | 1 | ⊥ | ⊤ | ⊥ | **B** |

*Proof.* H_I=⊥ everywhere (Loc.4.T1) ⟹ the H_I=⊤ classes **C, F empty**; H_S=⊤ on generic objects ⟹
A, D empty; local = fixpoints ⟹ E; non-local depth-1 ⟹ B. **Class C empty** because `d≤1` forbids the
non-normal-image case yielding H_I=⊤. This **boundary-only** occupancy (E + B) distinguishes
localization from the multi-step instances (λ, GB), which occupy C. NWF six-class empty (∞=∅).
*Degenerate sub-case:* a local object with no non-local sibling (injective at that point) is class D;
for genuine localizations (Ab⊂Grp, Sh⊂PSh) the reflection is massively non-injective, so E/B dominate. ∎

---

## Loc.6 — Abstractions (derived)

### Canonical Form = the Reflection
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.6.T1 | `Loc-Abs` | CNF_Loc = L | **Specialized** | ↪ |
**Synopsis:** The canonical form of an object is its reflection LX — the universal local approximation. The canonical-form map is the reflector itself, total, image = D; and it is an *adjoint*, a literal instance of the Galois/Cousot abstraction. No persistent layer (∞ = ∅).

**Source:** `CFix-NM` (R1.11.D1), `CNF-Uniq` (R1.11.T2); abstraction-as-adjoint `RP=Abs` (R1.8.T4).

`CNF_Loc(X) := π_Loc^{d_Loc(X)}(X) = LX ∈ D`, total, unique up to ≅ (Loc.1.T2). The unit `η_X:X→LX` is
the universal arrow to a local object — CNF is the abstraction function, here an *adjoint* (`RP=Abs`).
CNF∞, SC-1..4, orbit types are over `∞_Loc=∅`, hence empty. ∎

---

## Loc.7 — Observer & Analysis Layer (derived)

### Observer Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.7.D1 | `Loc-Obs` | (PV_Loc, HC_Loc, AD_Loc) | **Specialized** | ↪ |
**Synopsis:** The observer reads an object by a binary local/non-local point value, its class (E or B), and its reflection; discernibility is same-reflection. AOI empty (∞ = ∅).

**Source:** `PV/HC/AD-Obs` (Obs.1.D2–4), `Disc-Obs` (Obs.1.R3).

```
PV_{Loc,c}(X):=c^{d_Loc(X)}∈{1,c}   HC_Loc(X):=class∈{E,B}   AD_Loc(X):=LX∈D
discernibility: same reflection (= ≃_Loc)   AOI: empty
```
The observer **computes the localization functor**. ∎

---

## Loc.8 — Objects (derived)

### The Reflective Subcategory as Objects
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Loc.8.D1 | `Loc-Obj` | Q_Loc, Sem(Loc) | **Specialized** | ↪ |
**Synopsis:** The reflection classes become the objects — the reflective subcategory D (the local objects). No persistent object layer.

**Source:** `Ab-Quot-28` (Geo.5.D1), `Sem` (Hor.3.D9).

`Q_Loc := Ob(C)/≃_Loc ≅ Ob(D)/≅` (the local objects); `Sem(Loc) = Q_Loc` (`Q∞=∅`). The objects are the
sheaves / abelian groups / compact-Hausdorff spaces — the reflective subcategory itself. ∎

---

## Loc.9 — Higher Substrate (derived) — The Reify ⊣ Collapse Mirror

### Reify(Loc): Collapse = the Reflector
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.9.T1 | `Loc-Reify` | Reify(Loc), Collapse(Loc) | **Specialized** | ↪ |
**Synopsis:** The instance's own adjunction L ⊣ ι is the same shape as the tower's Reify ⊣ Collapse: Collapse(Loc) is the reflective subcategory D (the local objects), with collapse map κ = L. So for this instance the tower's Collapse *is* the reflector, and the universal Reify ⊣ Collapse restricts to the instance's own L ⊣ ι. Localization is self-reflective.

**Source:** `Reify-Def` (Geo.5.D2), the adjunction `Reify⊣Coll` (Geo.2.T4), `Collapse` (Geo.1).

`Collapse(Loc) =` the discrete instance on `Ob(D)/≅` = the local objects, with `κ = L`. Thus **Collapse
for this instance is the reflector**, and `Reify ⊣ Collapse` restricts to `L ⊣ ι`. `Reify(Loc)=FMA(Q_Loc)`
over `D`; `η_{Loc}` is the localization unit. Localization is the instance whose projection operator and
the tower's reflector are *one adjunction*. ∎

---

## Loc.10 — Closure (derived)

### Loc ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.10.T1 | `Loc-Model` | | **Specialized** | ↪ |
By Loc.1.T1, Loc is a projection system with a consistent witnessed Pure-WF profile; by Mod-Corr it is a
scope-aware model of `T_CRPT`. Hence **Loc ⊧ T_CRPT**, the categorical pure-WF model whose projection is
an idempotent monad. **Source:** `Mod-Corr` (Alg.3.T1), `Σ_CRPT` (Alg.3.D10). ∎

### Loc as a Faithful Embedding; the Adjunction as Galois Insertion
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.10.T2 | `Loc-Faithful` | Φ_Loc | **Novel** | ∅ |
**Synopsis:** The CRPT embedding of Loc is faithful: Φ_Loc is injective, structure-preserving, and structure-reflecting — the CRPT-derived constructs coincide with the categorical notions (reflector, local objects, same-reflection), and the defining adjunction L ⊣ ι *is* the Galois-insertion shape the universal recursive projection abstracts.

**Source:** `Inst-Emb` (Alg.2.D4), `Iso-Sat` (Alg.2.T7), `RP=Abs` (R1.8.T4), Sameness `Fiber-Unif` (Rω.8.T3); facts Loc.1–Loc.6.

*Novelty Note.* **Basis (credited):** `Inst-Emb` (Alg.2.D4) + Loc.1–Loc.6. **New:** the faithful-embedding theorem for Loc, and the identification of its `L ⊣ ι` with the universal abstraction adjunction. **Why it does not follow:** `Inst-Emb`/`RP=Abs` are abstract; that *this* instance realizes them at the object level is proved here.

*Proof.* Φ_Loc is identity on `Ob(C)/≅` (injective). **Preserving (dictionary):** π = ιL; `Fix` = local
objects = NF; `CNF` = L; `≃`=`≈`=same-reflection/≅; `↓`=Ob(C)/≅, `∞`=∅ — definitional, and Loc⊧T_CRPT
(Loc.10.T1). **Reflecting:** distinct reflections ⟹ distinct fibers; ≃_Loc is exactly same-reflection by
definition — no structure lost. So Φ_Loc faithful (Sameness ↪). The reflective adjunction `L ⊣ ι` is a
**Galois insertion** between `(Ob(C)/≅, →)` and `(Ob(D)/≅, =)` (`Lι≅id`, η the unit) — precisely
`RP=Abs` (R1.8.T4) made an object-level adjunction. Localization is the instance whose projection *is*
the abstraction adjoint. ∎

### Self-Application: the Lattice of Reflective Subcategories
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Loc.10.T3 | `Loc-Self` | | **Specialized** | ↪ |
**Synopsis:** Reflective subcategories of C form a complete lattice, and "reflective closure" is itself an idempotent reflector on it — a localization of localizations. So Loc self-applies: the construction applies to its own ambient structure.

**Source:** `Self-Model` (Rω.1.T1); the lattice of reflective subcategories Adámek–Rosický §6.

The reflective subcategories of C form a complete lattice `ℛ(C)` under inclusion (intersections are
reflective); "reflective closure" `cl : Sub(C) → ℛ(C)` is an idempotent reflector on `Sub(C)` — a
localization at the self-application scale. So `(ℛ(C), cl)` is again a Loc-instance: a faithful self-embedding
(Sameness ↪) — the localization operation reflected onto the lattice of localizations. ∎

---

## Loc — Model-Profile Coverage (audit map)

| § | dimension | D/d | Loc realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_Loc, →_σ, 𝒯, LA | **D** | Ob(C)/≅; **π = reflector ιL (idempotent monad)**; d ≤ 1; IC=≅ |
| 1 | axiom profile | **D** | **Pure-WF (boundary-only)**; PA-FixNF via idempotency |
| 2 | aspect × mode | d | ↓ = all (d≤1), ∞ = ∅; recurrence only |
| 3 | fibers | d | same-reflection classes (indexed by D) |
| 4 | horizons | d | H_S=⊤; **H_I=⊥ everywhere** (d≤1) |
| 5 | classifications | d | **E (local) + B (non-local) only — no class C** (boundary-only) |
| 6 | abstractions | d | CNF = L (the reflection); an *adjoint*; SC/types empty |
| 7 | observer + AOI | d | (PV,HC,AD) = the localization functor; AOI empty |
| 8 | objects | d | the reflective subcategory D (sheaves / Ab / KHaus) |
| 9 | higher substrate | d | **Collapse = the reflector; L ⊣ ι ≡ Reify ⊣ Collapse** |
| 10 | closure | d | Loc ⊧ T_CRPT; **faithful embedding Φ_Loc** (adjunction = Galois insertion); lattice-of-reflectors self-application |

**Summary.** The defining data `(Ob(C)/≅, π_Loc=ιL, d_Loc≤1, 𝒯_disc, LA_Loc)` makes Loc a **Pure-WF,
boundary-only** projection system; the universal machinery yields its faithful structure — classes **E and
B only (no C)**, the reflective subcategory as fibers/objects, CNF = the reflector. The load-bearing
result is the **faithful embedding** Φ_Loc (Loc.10.T2). The distinctive CRPT content: the projection
operator **is an idempotent monad/reflector**, and the instance's `L ⊣ ι` **coincides with the tower's
Reify ⊣ Collapse** (Loc.9) — localization is the instance where CRPT's abstraction architecture is
literally the substrate's dynamics. Examples: Ab⊂Grp, Sh⊂PSh, KHaus⊂Top. CRPT makes no foundational
claim — only this faithful embedding.
