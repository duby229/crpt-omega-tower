# CRPT ω-Tower — Instance: Simply-Typed λ-Calculus (λ→ / STLC)

**Instance tag:** `STLC` · **Category:** type_theoretic · **File:** `instances/type_theoretic/CRPT_INST_STLC.md`

This document realizes the simply-typed λ-calculus as a CRPT instance — a **full ω-tower** in
rank/label order, CRPT genuinely applied. Labels mirror the universal coordinate: `STLC.r.s.kn`
instantiates `Rr.s.kn`; every `Source` cites the universal construct, hyperlinked into
`../../CRPT_OMEGA_TOWER_R*.md`. "Model" is used only at R4. Classical references: Tait [1967]
(strong normalisation), Barendregt [1992] (typed λ-calculi), Newman [1942], Brown & Palsberg
[2016] (self-interpretation of total languages).

> **Headline structure (CRPT applied).** λ→ is **strongly normalising** (Tait): *every* term has a
> β-normal form and *every* reduction path terminates. Consequently λ→ is a **pure-WF** instance —
> the persistent aspect is empty (∞ = ∅) — and the PA-FixNF fork that untyped λ exhibits
> **collapses**: there are no non-NF self-loops (no Ω is typable), so `Fix(ρ) = NF` holds
> unconditionally and **PA-FixNF is declared, Global**. λ→ is the clean convergent counterpoint to
> untyped λ ([`CRPT_INST_LAMBDA`](../computational/CRPT_INST_LAMBDA.md)): same convergent six-class
> (E/B/C), but with the entire persistent half of the tower vacuous, and — by lack of polymorphism
> — no internal self-application (R ω is external).

---

## STLC.0 — Projection-System Layer

### STLC.0.1.D1 — λ→ Projection System
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.0.1.D1 | `STLC-ProjSys` | (𝒰_T, π_T) | **Specialized** | ↪ |
**Synopsis:** The carrier is the set of well-typed simply-typed λ-terms modulo α-equivalence; the projection is leftmost-outermost β. Because every term normalises, the projection-system layer is already total-convergent: every orbit is finite.

**Source:** Specialized from [`ProjSys` (R0.1.D1)](../../CRPT_OMEGA_TOWER_R0.md); carrier 𝒰_T := Λ_→/≡_α, map π_T := ρ_T ([STLC.1.8.D1](#stlc18d1--leftmost-outermost-projection-operator-ρ_t)).

```
Types     A, B ::= o (base, ≥1 constant per base sort) | A → B
Terms     M, N ::= xᴬ | (λxᴬ.M) | (M N)         (well-typed; Curry/Church à la Church)
𝒰_T := { M | ⊢ M : A for some A } / ≡_α
π_T := ρ_T   (leftmost-outermost one-step β)
```

### STLC.0.1.D2 — Fiber and Observable Equivalence (Total)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.0.1.D2 | `STLC-Fiber` | ≃_T, L_T(M) | **Specialized** | ↪ |
**Synopsis:** Two terms are observably equivalent iff they share a β-normal form. Because λ→ is strongly normalising, the canonical map is total, so ≃_T is a genuine (total) equivalence relation — not merely a partial one — on the whole carrier.

**Source:** Specialized from [`Fiber` (R0.1.D2)](../../CRPT_OMEGA_TOWER_R0.md); totality is the SN strengthening of the universal PER.

```
M ≃_T N := CNF_T(M) =_α CNF_T(N)        (total: every term has a β-NF, STLC.1.2.T1)
L_T(M)  := { N | N ≃_T M }
```
Reflexivity is unconditional here (every term is in Conv_T), so the partiality that scopes ≃_π to
Conv(π) universally is, for λ→, vacuous — `Conv_T = 𝒰_T`.

### STLC.0.2.D1 — Aspects: Pure-WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.0.2.D1 | `STLC-Asp` | Conv_T, Pers_T | **Specialized** | ↪ |
**Synopsis:** Every λ→ term reaches a fixpoint, so the convergent aspect is everything and the persistent aspect is empty. λ→ is a pure-WF instance — the foundational case where CRPT's persistent machinery is present but unoccupied.

**Source:** Specialized from [`Asp-Strat` (R1.9.D3)](../../CRPT_OMEGA_TOWER_R1.md); pure-WF reduction of the aspect partition ([`AspOps-PureNative` (R1.9.R2)](../../CRPT_OMEGA_TOWER_R1.md)).

```
Conv_T = 𝒰_T        (every term normalises — STLC.1.2.T1)
Pers_T = ∅          (no term has an infinite ρ_T-orbit — strong normalisation)
```

---

## STLC.1 — Substrate, Axioms, Operator, Canonical Form

### STLC.1.1.D1 — The λ→ Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.1.1.D1 | `STLC-Sub` | (𝒰_T, →_β, →_σ, 𝒯_disc) | **Specialized** | ↪ |
**Synopsis:** The λ→ substrate is the typed-term universe with β-reduction as the projection axis, the subterm/applicative-context closure as the structural axis, and — since there are no persistent orbits — the discrete topology, which trivially supplies all (degenerate) limits.

**Source:** Specialized from [`Sub` (R1.1.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
𝒰_T := Λ_→/≡_α
M →_β N   :⟺  N contracts one β-redex of M (typing preserved — subject reduction)
M →_σ N   :⟺  M →_β N  ∨  N a one-step structural (subterm/context) neighbour of M    (→_β ⊆ →_σ)
𝒯_disc    := discrete topology (Pers_T = ∅, so PA-WN_top is vacuous; TopSep trivial)
```
Subject reduction (typing is preserved by →_β) makes →_β well-defined on 𝒰_T.

### STLC.1.8.D1 — Leftmost-Outermost Projection Operator ρ_T
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.1.8.D1 | `STLC-ρ` | ρ_T | **Specialized** | ↪ |
**Synopsis:** ρ_T contracts the leftmost-outermost β-redex, fixing normal forms. Under strong normalisation, every strategy normalises, so the choice of LO is for definiteness, not necessity; iterating ρ_T reaches the unique β-normal form in finitely many steps.

**Source:** Specialized from [`ρ_M` (R1.8.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
ρ_T(M) := contract LO redex of M   (if any) ;   ρ_T(M) := M   if M ∈ NF(→_β)
```
**C1–C3.** C1: a non-NF term steps (M →_β ρ_T(M)); an NF is fixed. **No self-loop case arises** —
no typed term satisfies M →_β M (that would require an infinite reduction, contradicting SN), so
unlike untyped λ the first disjunct of C1 never fixes a non-NF term. C2: ρ_T preserves βη-/Böhm
equivalence (a head step). C3: fixes NF. Single-valued (LO redex unique). ✓

### STLC.1.8.D3 — Fixpoints of ρ_T = Normal Forms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.1.8.D3 | `STLC-Fix` | Fix(ρ_T) | **Specialized** | ↪ |
**Synopsis:** In λ→ the fixpoints of the projection operator are exactly the β-normal forms — the reverse inclusion needs no self-loop hypothesis because strong normalisation forbids non-NF self-loops outright. This is the clean case where the universal Fix=NF holds with PA-FixNF satisfied automatically.

**Source:** Specialized from [`Fix` (R1.8.D3)](../../CRPT_OMEGA_TOWER_R1.md) + [`Fix=NF` (R1.8.T2)](../../CRPT_OMEGA_TOWER_R1.md); profiled meaning [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

Fix(ρ_T) = NF(→_β).

*Proof.* (⊇) [`NF⊆Fix` (R1.8.T1)](../../CRPT_OMEGA_TOWER_R1.md). (⊆) If ρ_T(M) = M and M ∉ NF, then
M →_β M is a genuine step, generating the infinite reduction M →_β M →_β ⋯, contradicting strong
normalisation (STLC.1.2.T1). Hence M ∈ NF. ∎ (This *proves* PA-FixNF for λ→ — STLC.1.2.T5 — rather
than assuming it; the untyped fork collapses.)

### STLC.1.2.D1 — λ→ Axiom Profile (Pure-WF, PA-FixNF Global)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.1.2.D1 | `STLC-Profile` | Profile(λ→) | **Specialized** | ↪ |
**Synopsis:** λ→ satisfies the convergent axioms globally and PA-FixNF globally; the persistent axioms (PA-NWF, PA-Reach) are scoped-vacuous since ∞ = ∅; PA-WN_top is vacuous; PA-Bisim and PA-Prod hold; PA-CoInd is theorem/LA exactly as universally.

**Source:** Specialized from [`Ax-Profile` (R1.5.D3)](../../CRPT_OMEGA_TOWER_R1.md), scopes via [`Ax-Scope` (R1.5.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
Profile(λ→) = ( PA-Profile_T , LA_T )
  PA-WN     Global          — strong normalisation (Tait): every term normalises    (STLC.1.2.T1)
  PA-Conf   Global          — confluence (Newman: SN + local confluence)            (STLC.1.2.T2)
  PA-FixNF  Global          — Fix(ρ_T) = NF, no self-loops (proved)                  (STLC.1.2.T5 / 1.8.D3)
  PA-NWF    Scoped-vacuous  — Pers_T = ∅ (no persistent witness; λ→ is pure-WF)      (STLC.1.2.R1)
  PA-Prod   Global          — every non-NF term emits head content
  PA-Bisim  Global          — βη/Böhm equivalence is a congruence
  PA-Reach  Scoped-vacuous  — ∞ = ∅, universal over ∞ is empty
  PA-WN_top Vacuous         — ∞ = ∅, discrete 𝒯
  PA-CoInd  theorem(SOL)/LA  — over 𝒫(Λ_→); νF = ∅ here (vacuous)
LA_T = { LA-β , IC_λ→ }     (β-rule; α-equivalence as identity)
```
λ→ is **Mixed-profile's degenerate WF corner**: the seven-core minus the persistent leg, plus
PA-FixNF. By [`AspOps-PureNative` (R1.9.R2)](../../CRPT_OMEGA_TOWER_R1.md) the aspect operators reduce
to ↓_T = 𝒰_T, ∞_T = ∅.

### STLC.1.2.T1 — PA-WN: Strong Normalisation (Tait)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.1.2.T1 | `STLC-SN` | | **Imported** | ≅ |
**Synopsis:** Every simply-typed term is strongly normalising: all reduction paths terminate. In particular every term has a β-normal form and the convergent aspect is total — the strongest possible form of PA-WN.

**Source:** Specialized from [PA-WN (R1.2.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); imported from Tait [1967] (reducibility/computability candidates).

Every M ∈ 𝒰_T is SN; hence d_T(M) = (length of LO orbit to NF) ∈ ℕ is total.

*Proof.* Tait's reducibility method: define reducibility sets Red_A by induction on the type A
(Red_o = SN terms of type o; Red_{A→B} = { M | ∀N ∈ Red_A. M N ∈ Red_B }); show every reducible
term is SN, reducibility is closed under the term formers (the key lemma: M[x:=N] reducible ⟹
(λx.M)N reducible), and every well-typed term is reducible (by induction on typing). Hence every
typed term is SN. PA-WN holds Global (in fact strongly: *all* paths terminate, not just one). ∎

### STLC.1.2.T2 — PA-Conf: Confluence (Newman)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.1.2.T2 | `STLC-Conf` | | **Imported** | ≅ |
**Synopsis:** β-reduction on typed terms is confluent; with strong normalisation this follows from local confluence by Newman's Lemma, and yields unique normal forms.

**Source:** Specialized from [PA-Conf (R1.2.Ax2)](../../CRPT_OMEGA_TOWER_R1.md); Newman [1942] + local confluence of β (or restrict Church–Rosser to typed terms).

*Proof.* β is locally confluent (the critical pairs of β-contraction close — standard, e.g.
overlapping redexes commute via the substitution lemma). By STLC.1.2.T1 the system is SN. Newman's
Lemma (local confluence + SN ⟹ confluence) gives confluence; unique normal forms follow. ∎

### STLC.1.2.T5 — PA-FixNF Holds (Fork Collapses)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.1.2.T5 | `STLC-FixNF` | | **Specialized** | ↪ |
**Synopsis:** Unlike untyped λ, λ→ has no non-NF self-loops, so PA-FixNF is not a profile choice but a theorem: every projection-fixpoint is a normal form. The Ω-style self-reproducers are simply not typable.

**Source:** Specialized from [PA-FixNF (R1.2.Ax3)](../../CRPT_OMEGA_TOWER_R1.md); via STLC.1.2.T1.

PA-FixNF holds Global; Fix(ρ_T) = NF(→_β) (STLC.1.8.D3).

*Proof.* By STLC.1.8.D3, using SN to forbid non-NF self-loops. The untyped witness Ω = (λx.xx)(λx.xx)
is **untypable** (xx requires x : A and x : A→B simultaneously, impossible in λ→), so the fork's
Λ_raw branch has no λ→ realization: λ→ sits unambiguously on the PA-FixNF side. ∎

### STLC.1.2.R1 — Persistent Axioms Are Scoped-Vacuous
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | STLC.1.2.R1 | `STLC-NWF-Vac` | | **Derived** | ≅∘ |
**Synopsis:** Because λ→ has no persistent terms, PA-NWF, PA-Reach, PA-WN_top, and the coinductive content are satisfied vacuously (scoped to ∞ = ∅). This is the foundational pure-WF profile, not an inconsistency — the persistent machinery is present and simply unoccupied.

**Source:** Derived from [PA-NWF (R1.2.Ax4)](../../CRPT_OMEGA_TOWER_R1.md) + STLC.0.2.D1 (∞_T = ∅).

PA-NWF asserts ∞ ≠ ∅; λ→ does not satisfy it (it is pure-WF), so PA-NWF is **absent / scoped-vacuous**
in Profile(λ→) — exactly the WF-only counterinstance pattern for PA-NWF independence
([R1.6](../../CRPT_OMEGA_TOWER_R1.md)). The other ∞-indexed axioms quantify over the empty ∞_T and
hold vacuously. No persistent rank content (R2.3, R5) is occupied.

### STLC.1.5.D2 — Instance-Local Axioms LA_T
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.1.5.D2 | `STLC-LA` | LA_T | **Specialized** | ↪ |
**Synopsis:** As for untyped λ, the local data are the β-rule and α-identity; additionally the typing relation ⊢ is a structural constraint carving 𝒰_T out of raw terms, recorded as an instance-local well-formedness condition.

**Source:** Specialized from [`LA_M` (R1.5.D2)](../../CRPT_OMEGA_TOWER_R1.md); IC analogue [`IC_M-LA_M` (R1.5.R4)](../../CRPT_OMEGA_TOWER_R1.md).

```
LA-β    : (λxᴬ.P) Q →_β P[x := Q]
IC_λ→   : M ≡_α N ⟹ M = N
LA-Typ  : membership in 𝒰_T is well-typedness ⊢ M : A (closed under subject reduction)
```

### STLC.1.5.D3 — CRPT-Instance Certificate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.1.5.D3 | `STLC-Inst` | | **Specialized** | ↪ |
**Synopsis:** λ→ is a CRPT instance: non-trivial, with a consistent witnessed pure-WF profile.

**Source:** Specialized from [`CRPT-Inst` (R1.5.D4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* (1) Non-trivial: λxᴬ.x ∈ 𝒰_T. (2) Consistent: STLC.1.2.T1/T2/T5 + vacuous persistent
axioms (STLC.1.2.R1) are jointly satisfiable. (3) Witness: any β-NF (e.g. λxᴬ.x) witnesses the WF
aspect; no persistent witness is needed (pure-WF). ∎

### STLC.1.11.T1 — CNF_T: Total Canonical Form
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.1.11.T1 | `STLC-CNF` | CNF_T | **Specialized** | ↪ |
**Synopsis:** Every λ→ term has a unique β-normal form, computed by iterating ρ_T; the canonical-form map is total on the whole universe, the cleanest instance of the universal CNF.

**Source:** Specialized from [`CFix-NM` (R1.11.D1)](../../CRPT_OMEGA_TOWER_R1.md) + [`CNF-Uniq` (R1.11.T2)](../../CRPT_OMEGA_TOWER_R1.md).

CNF_T(M) := ρ_T^{d_T(M)}(M) ∈ NF(→_β), total on 𝒰_T (existence STLC.1.2.T1, uniqueness STLC.1.2.T2).

---

## STLC.2 — Horizons and the Six-Class Partition

### STLC.2.1.T1 — H_S: Universal Ramification via the Identity Sibling
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.2.1.T1 | `STLC-HS` | | **Specialized** | ↪ |
**Synopsis:** Every λ→ term has a structural horizon: the always-typable identity gives a distinct sibling with the same projection image, so H_S = ⊤ throughout. No type-inhabitation hypothesis is needed because the identity λxᴬ.x inhabits A→A for every A.

**Source:** Specialized from [`H_S` (R2.1.D1)](../../CRPT_OMEGA_TOWER_R2.md).

For every M ∈ 𝒰_T (say ρ_T(M) : A), H_S(M) = ⊤.

*Proof.* Let y = ρ_T(M) : A, pick fresh z, and form T = (λz^{A→A}. y)(λx^A.x). T is well-typed (type
A), distinct from M, and its LO redex is the outer application, contracting to y[z := id] = y. So
ρ_T(T) = y = ρ_T(M), hence |ρ_T⁻¹(ρ_T(M))| ≥ 2 and H_S(M) = ⊤. The identity λx^A.x is typable for
every A, so the construction is uniform — no base-type constant required. ∎

### STLC.2.1.T2 — H_I via Kernel d-Uniformity
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.2.1.T2 | `STLC-HI` | | **Specialized** | ↪ |
**Synopsis:** As in untyped λ, the invariant horizon is decided by kernel derivation-height uniformity, giving H_I = ⊤ exactly at depth ≥ 2; β-NFs and depth-1 terms have H_I = ⊥ because the kernel of their (normal) image contains the depth-0 normal form.

**Source:** Specialized from [`H_I` (R2.1.D2)](../../CRPT_OMEGA_TOWER_R2.md) (kernel locus), decided by [`H_I-Dec` (R2.1.C1)](../../CRPT_OMEGA_TOWER_R2.md).

For M ∈ 𝒰_T: H_I(M) = ⊤ ⟺ d_T(M) ≥ 2.

*Proof.* Identical kernel argument to the untyped case ([`Λ.2.1.T2`](../computational/CRPT_INST_LAMBDA.md)),
valid because (i) H_S = ⊤ throughout (STLC.2.1.T1), (ii) the identity-sibling lies in the kernel,
and (iii) SN makes d_T total. If ρ_T(M) ∈ NF (i.e. d_T(M) ≤ 1) the kernel contains the depth-0
normal form alongside depth-1 predecessors — not uniform, H_I = ⊥; if d_T(M) = k ≥ 2 the image is
non-normal and all predecessors have height k — uniform, H_I = ⊤. ∎

### STLC.2.2.T1 — Six-Class Partition (E/B/C; A,D,F empty)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.2.2.T1 | `STLC-6Part` | | **Specialized** | ↪ |
**Synopsis:** λ→ occupies exactly classes E (β-NFs), B (depth-1), C (depth-≥2); A, D, F are empty. The classification is identical to untyped λ's convergent aspect — but here it is the *entire* tower, since there is no persistent aspect.

**Source:** Specialized from [`6-Part` (R2.2.T1)](../../CRPT_OMEGA_TOWER_R2.md); F empty by [`F=∅` (R2.2.T2)](../../CRPT_OMEGA_TOWER_R2.md).

| Term | d_T | Q1 (Fix) | H_S | H_I | Class |
|:---|:---:|:---:|:---:|:---:|:---:|
| β-normal form | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth-1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth-≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

*Proof.* H_S = ⊤ everywhere (STLC.2.1.T1) empties A, D. H_I by STLC.2.1.T2. β-NFs are fixpoints
(Q1=⊤, H_I=⊥ ⇒ **E**); depth-1 (Q1=⊥, H_I=⊥ ⇒ **B**); depth-≥2 (Q1=⊥, H_I=⊤ ⇒ **C**). F empty by
F=∅. **No self-reproducers** (STLC.1.2.T5), so — unlike untyped λ_raw — class E contains *only*
β-normal forms. The NWF six-class (R5) is entirely empty (Pers_T = ∅). ∎

---

## STLC.3 — Observer

### STLC.3.1.D1 — The λ→ Observable Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.3.1.D1 | `STLC-Obs` | (PV_T, HC_T, AD_T) | **Specialized** | ↪ |
**Synopsis:** The λ→ observer reads a term through a discounted normalisation-length point value, its six-class horizon, and — uniformly, since every term converges — its β-normal form. There is no aspect split: the aspect-dependent observer degenerates to the convergent reading everywhere.

**Source:** Specialized from [`PV-Obs` (R3.1.D2)](../../CRPT_OMEGA_TOWER_R3.md), [`HC-Obs` (R3.1.D3)](../../CRPT_OMEGA_TOWER_R3.md), [`AD-Obs` (R3.1.D4)](../../CRPT_OMEGA_TOWER_R3.md).

```
PV_{T,c}(M) := c^{d_T(M)}     HC_T(M) := class ∈ {E,B,C}     AD_T(M) := CNF_T(M)
```
Discernibility ([`Disc-Obs` (R3.1.R3)](../../CRPT_OMEGA_TOWER_R3.md)) on λ→ is exactly ≃_T (same β-NF):
the observer is **complete for βη/observational equivalence on normal forms**.

---

## STLC.4 — Instance Algebra and Model Correspondence

### STLC.4.2.T1 — λ→ as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.4.2.T1 | `STLC-Emb` | | **Specialized** | ↪ |
**Synopsis:** λ→ instantiates the universal framework as a faithful embedding, and embeds into untyped λ: the type-erasure map ε: λ→ → Λ is an injective-on-classes CRPT homomorphism onto the strongly-normalising, PA-FixNF-respecting sub-instance of untyped λ.

**Source:** Specialized from [`Inst-Emb` (R4.2.D4)](../../CRPT_OMEGA_TOWER_R4.md) + [`Hom` (R4.2.D1)](../../CRPT_OMEGA_TOWER_R4.md); λ→ sits in [`CRPT-Inst-18` (R4.1.D1)](../../CRPT_OMEGA_TOWER_R4.md).

Type-erasure ε preserves →_β, ρ, Fix, ≃, and the aspect partition; its image is the SN fragment of
Λ_lab (every λ→ term erases to an SN untyped term). Thus λ→ ↪ untyped λ as a sub-instance, and λ→
↪ universal framework as a faithful embedding (Sameness ↪).

### STLC.4.3.T1 — Model Correspondence: λ→ ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.4.3.T1 | `STLC-Model` | | **Specialized** | ↪ |
**Synopsis:** λ→ is a model of the CRPT theory under its pure-WF profile; here, and only here, λ→ is called a model of CRPT. It is the canonical pure-WF model — every convergent-side axiom satisfied, the persistent side vacuous.

**Source:** Specialized from [`Mod-Corr` (R4.3.T1)](../../CRPT_OMEGA_TOWER_R4.md) over [`Σ_CRPT` (R4.3.D10)](../../CRPT_OMEGA_TOWER_R4.md).

*Proof.* By STLC.1.5.D3, λ→ is a CRPT instance with a consistent witnessed profile; by Mod-Corr the
CRPT instances are exactly the scope-aware models of T_CRPT. The Σ_CRPT-structure on 𝒰_T satisfies
the convergent axioms globally and the persistent ones vacuously (STLC.1.2.R1). Hence λ→ ⊧ T_CRPT,
as a pure-WF model. ∎

---

## STLC.5 — Persistent Invariants (Empty)

### STLC.5.1.R1 — The Persistent Rank Is Unoccupied
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | STLC.5.1.R1 | `STLC-NoPers` | | **Derived** | ≅∘ |
**Synopsis:** λ→ has no persistent elements, so the entire R5 layer — AOI, NWF six-class, CPD, orbit types — is empty for λ→. This is recorded, not omitted: the rank is present and provably vacuous.

**Source:** Derived from STLC.0.2.D1 (Pers_T = ∅) + the R5 persistent classification (R5).

For λ→: AOI_T, CNF∞_T, CPD_T, and the NWF classes A*–F* are all defined over Pers_T = ∅, hence
empty. The three-tier persistent hierarchy ([R5](../../CRPT_OMEGA_TOWER_R5.md)) has no instances. This
is the defining feature of a pure-WF model: the persistent machinery exists but classifies nothing.

---

## STLC.6 — Reify Tower

### STLC.6.5.D2 — Reify(λ→)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | STLC.6.5.D2 | `STLC-Reify` | Reify(λ→) | **Specialized** | ↪ |
**Synopsis:** Reifying λ→ builds the free monoidal algebra over its β-normal-form classes; since λ→ is already pure-WF, Collapse(λ→) is the discrete instance of β-NF classes and λ→ is a fixpoint of the Reify ⊣ Collapse cycle up to ≃ — it sits at the WF base of the tower.

**Source:** Specialized from [`Reify-Def` (R6.5.D2)](../../CRPT_OMEGA_TOWER_R6.md) + [`FMA` (R6.4.D1)](../../CRPT_OMEGA_TOWER_R6.md); adjunction [`Reify⊣Coll` (R6.2.T4)](../../CRPT_OMEGA_TOWER_R6.md).

Reify(λ→) = FMA over Q_T = 𝒰_T/≃_T. Collapse(λ→) is discrete on Q_T (every class a normal form);
since λ→ is pure-WF, η_{λ→}: λ→ → Collapse(Reify(λ→)) is an iso onto the β-NF classes — λ→ is
**already at the pure-WF reflector base** ([`Collapse` R6.1](../../CRPT_OMEGA_TOWER_R6.md)).

---

## STLC.ω — Self-Application (Obstructed)

### STLC.ω.1.T1 — λ→ Has No Internal Self-Application
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | STLC.ω.1.T1 | `STLC-NoSelf` | | **Specialized** | ↪ |
**Synopsis:** Simply-typed λ→ cannot encode its own term syntax and reduction as λ→-terms: it lacks the polymorphism to type a uniform self-interpreter. So — in sharp contrast to untyped λ, which is a self-instance — λ→'s Rω self-application is external (carried out in a metatheory), not internal. This is a complete structural verdict, not a deferral.

**Source:** Specialized from the self-application layer [`Self-Model` (Rω.1.T1)](../../CRPT_OMEGA_TOWER_Rω.md); expressivity contrast Brown & Palsberg [2016].

λ→ admits **no** internal self-interpreter E : 𝒰_T with E ⌜M⌝ ↠_β M uniformly in M.

*Proof.* A uniform self-interpreter would require a single type for the codes ⌜M⌝ of all terms and
a typed eval returning each term at its own type — i.e. a type ∀A. Code_A → A. Simple types have no
quantifier; the code type and the result type cannot vary uniformly within λ→. Concretely, the
representable functions of λ→ are exactly the *extended polynomials* (Schwichtenberg), far too weak
to contain an evaluator for all of λ→. Hence no internal E exists. *Contrast:* untyped λ self-applies
(`Λ.ω.1.T1`), and more expressive total systems (System Fω) regain self-interpretation
(Brown–Palsberg [2016]); λ→ is below that threshold. The Rω self-tower for λ→ is therefore external:
λ→ is studied as a CRPT instance from within a richer metatheory, with no internal Λ→-image. ∎

---

## STLC — Rank Coverage

Every universal rank is instantiated or provably vacuous; nothing is omitted.

| Rank | Instantiated | Vacuous / Inherited |
|:---|:---|:---|
| **R0** | STLC.0.1.D1 ProjSys · STLC.0.1.D2 Fiber (total) · STLC.0.2.D1 aspects (pure-WF) | horizon locus = R2 (kernel); HV-duality (→_β/→_σ); SOL: SOL-1 →_β\* used, **SOL-2 Div / SOL-6 greatest-bisim degenerate** (∞=∅); Finite-Collapse N/A (λ→ infinite) |
| **R1** | STLC.1.1.D1 Sub · STLC.1.8.D1/D3 ρ_T/Fix · STLC.1.2.D1 profile · STLC.1.2.T1/T2/T5 + R1 · STLC.1.5.D2/D3 · STLC.1.11.T1 CNF | d_T inline (R1.10); aspect operators degenerate (R1.9.R2); minimality basis inherited (R1.6) |
| **R2** | STLC.2.1.T1 H_S · STLC.2.1.T2 H_I · STLC.2.2.T1 six-class (E/B/C) | persistent CNF∞ (R2.3) **empty** (Pers=∅) |
| **R3** | STLC.3.1.D1 observer triple | CPD (R3.5) empty; coinduction duality degenerate |
| **R4** | STLC.4.2.T1 Inst-Emb (+ erasure into λ) · STLC.4.3.T1 Mod-Corr (pure-WF model) | instance algebra / category membership inherited |
| **R5** | STLC.5.1.R1 (rank provably empty) | AOI / NWF classes / tiers all empty (R5) |
| **R6** | STLC.6.5.D2 Reify/Collapse (WF base) | FMA + adjunction inherited |
| **Rω** | STLC.ω.1.T1 self-application **obstructed** (proved) | — (rank fully resolved: λ→ is not a self-instance) |

## STLC — Summary

**Profile:** pure-WF; convergent axioms + **PA-FixNF Global** (proved, not chosen); persistent
axioms scoped-vacuous. **Aspects:** Conv_T = 𝒰_T, Pers_T = ∅. **Occupied classes:** E, B, C (A, D, F
and all NWF classes empty). **Canonical form:** CNF_T total (unique β-NF). **Self-application:** none
internal (no polymorphism). **Contrast with untyped λ:** the PA-FixNF fork collapses (Ω untypable),
the persistent half of the tower vanishes, and self-application is lost — the price and reward of
strong normalisation, read directly off the CRPT tower.
