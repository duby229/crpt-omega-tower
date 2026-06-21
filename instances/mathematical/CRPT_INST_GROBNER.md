# CRPT ω-Tower — Instance: Polynomial Reduction modulo a Gröbner Basis (GB)

**Instance tag:** `GB` · **Category:** mathematical (commutative algebra) · **File:** `instances/mathematical/CRPT_INST_GROBNER.md`

Polynomial reduction modulo an ideal, realized as a CRPT instance — a **full ω-tower** in rank/label
order, CRPT genuinely applied. Labels `GB.r.s.kn` ↔ `Rr.s.kn`; `Source` lines cite the universal
construct (hyperlinked into `../../CRPT_OMEGA_TOWER_R*.md`). "Model" only at R4. References:
Buchberger [1965], Cox–Little–O'Shea *Ideals, Varieties, and Algorithms* [2015], Becker–Weispfenning
[1993].

> **Headline structure (CRPT applied).** Fix a field k, the polynomial ring R = k[x₁,…,xₙ], a monomial
> order ≤, an ideal I ⊆ R, and a **Gröbner basis** G of I. The projection is **multivariate
> division**: ρ_G reduces the largest reducible monomial of a polynomial modulo G. CRPT reads a
> **pure-WF** instance with *rich* canonical forms: `Fix(ρ_G) = NF` = the **reduced polynomials**,
> which are exactly the standard-monomial representatives of the quotient ring R/I. The
> characteristic axiom here is **PA-Conf**: confluence holds **iff G is a Gröbner basis**
> (Buchberger's criterion). This is the instance where confluence is the hard, defining property
> (contrast λ→, where confluence is automatic and PA-WN is hard), and where the **scoped-confluence**
> option (`SC-Orb`) becomes visible for non-Gröbner generating sets.

---

## GB.0 — Projection-System Layer

### GB.0.1.D1 — The Reduction Projection System
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.0.1.D1 | `GB-ProjSys` | (𝒰_GB, ρ_G) | **Specialized** | ↪ |
**Synopsis:** The carrier is the polynomial ring; the projection is top-reduction modulo a fixed Gröbner basis. Every reduction sequence terminates and reaches a unique reduced polynomial — the canonical representative of the polynomial's residue class.

**Source:** Specialized from [`ProjSys` (R0.1.D1)](../../CRPT_OMEGA_TOWER_R0.md); carrier 𝒰_GB := R = k[x₁,…,xₙ], map ρ_G ([GB.1.8.D1](#gb18d1--the-reduction-projection-operator-ρ_g)).

```
R = k[x₁,…,xₙ] ;  monomial order ≤ (a well-order on monomials, multiplicative) ;
I ⊆ R ideal ;  G = {g₁,…,g_m} a Gröbner basis of I (LT(G) generates LT(I))
𝒰_GB := R ;  ρ_G := top-reduction by G (GB.1.8.D1)
```

### GB.0.1.D2 — Fiber and Observable Equivalence = the Quotient Ring
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.0.1.D2 | `GB-Fiber` | ≃_GB, L_GB(p) | **Specialized** | ↪ |
**Synopsis:** Two polynomials are observably equivalent iff they have the same normal form modulo G — equivalently, iff they are congruent modulo I. The fiber structure is therefore exactly the quotient ring R/I, and the canonical forms are its standard-monomial basis.

**Source:** Specialized from [`Fiber` (R0.1.D2)](../../CRPT_OMEGA_TOWER_R0.md); the residue identification is Cox–Little–O'Shea §5.3.

```
p ≃_GB q  :⟺  CNF_G(p) = CNF_G(q)  ⟺  p − q ∈ I       (total: every polynomial reduces, GB.1.2.T1)
L_GB(p)   := p + I  (the coset)
```
The canonical forms NF = { reduced polynomials } form a k-vector-space basis of R/I (the *standard
monomials* — monomials not divisible by any LT(gᵢ)). So unlike degenerate instances, ≃_GB is **rich**:
its classes are the elements of R/I.

### GB.0.2.D1 — Aspects: Pure-WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.0.2.D1 | `GB-Asp` | Conv_GB, Pers_GB | **Specialized** | ↪ |
**Synopsis:** Because the monomial order is a well-order, every reduction terminates: the convergent aspect is everything and the persistent aspect is empty. Gröbner reduction is a pure-WF instance with rich canonical forms.

**Source:** Specialized from [`Asp-Strat` (R1.9.D3)](../../CRPT_OMEGA_TOWER_R1.md); pure-WF reduction [`AspOps-PureNative` (R1.9.R2)](../../CRPT_OMEGA_TOWER_R1.md).

Conv_GB = R (every polynomial reduces to NF in finitely many steps, GB.1.2.T1); Pers_GB = ∅.

---

## GB.1 — Substrate, Axioms, Operator, Canonical Form

### GB.1.1.D1 — The Gröbner Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.1.1.D1 | `GB-Sub` | (R, →_G, →_σ, 𝒯_disc) | **Specialized** | ↪ |
**Synopsis:** The substrate is the polynomial ring with the top-reduction relation as projection axis, the polynomial-arithmetic/support adjacency as structural axis, and the discrete topology (no persistent orbits).

**Source:** Specialized from [`Sub` (R1.1.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
p →_G q   :⟺  q = p − (c·x^α)·gᵢ  cancels a monomial of p divisible by LT(gᵢ)   (one reduction)
p →_σ q   :⟺  p →_G q  ∨  q shares support/arithmetic adjacency with p          (→_G ⊆ →_σ)
𝒯_disc    := discrete (Pers = ∅, PA-WN_top vacuous)
```

### GB.1.8.D1 — The Reduction Projection Operator ρ_G
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.1.8.D1 | `GB-ρ` | ρ_G | **Specialized** | ↪ |
**Synopsis:** ρ_G reduces the ≤-largest reducible monomial of p (the deterministic top-reduction strategy), fixing reduced polynomials. Iterating ρ_G is the multivariate division algorithm; modulo a Gröbner basis it computes the unique normal form.

**Source:** Specialized from [`ρ_M` (R1.8.D1)](../../CRPT_OMEGA_TOWER_R1.md); Cox–Little–O'Shea §2.3 (division), §2.6 (Gröbner).

```
ρ_G(p) := p − (lc·x^α/LT(gᵢ))·gᵢ   for the ≤-largest monomial of p divisible by some LT(gᵢ)
ρ_G(p) := p                         if p is reduced (no monomial divisible by any LT(gᵢ))
```
**C1–C3.** C1: a reducible p steps (p →_G ρ_G(p)); a reduced p is fixed (and is a normal form). No
self-loop: a reduction strictly lowers the ≤-leading reducible monomial, so ρ_G(p)=p only when p
reduced. C2: ρ_G respects ≃_GB (reduction preserves the residue mod I). C3: fixes reduced polys.
Single-valued (largest reducible monomial unique; quotient determined by ≤). ✓

### GB.1.8.D3 — Fixpoints = Reduced Polynomials = Normal Forms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.8.D3 | `GB-Fix` | Fix(ρ_G) | **Specialized** | ↪ |
**Synopsis:** The fixpoints are exactly the reduced polynomials, which are the reduction normal forms; termination (well-order) forbids non-NF self-loops, so PA-FixNF holds outright.

**Source:** Specialized from [`Fix` (R1.8.D3)](../../CRPT_OMEGA_TOWER_R1.md) + [`Fix=NF` (R1.8.T2)](../../CRPT_OMEGA_TOWER_R1.md); profiled meaning [`Fix-Profiled` (R1.8.R7)](../../CRPT_OMEGA_TOWER_R1.md).

Fix(ρ_G) = NF(→_G) = { reduced polynomials }.

*Proof.* (⊇) reduced ⇒ fixed ([`NF⊆Fix` R1.8.T1](../../CRPT_OMEGA_TOWER_R1.md)). (⊆) if ρ_G(p)=p and p
reducible, the reduction strictly decreases the ≤-leading reducible monomial, so ρ_G(p)≠p —
contradiction; hence p reduced. (No self-loops: the monomial order is a well-order, GB.1.2.T1.) ∎

### GB.1.2.D1 — Gröbner Axiom Profile (Pure-WF, PA-FixNF Global)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.1.2.D1 | `GB-Profile` | Profile(GB) | **Specialized** | ↪ |
**Synopsis:** Gröbner reduction satisfies the convergent axioms and PA-FixNF globally; the persistent axioms are vacuous (Pers = ∅). The signature feature is that PA-Conf is exactly the Gröbner-basis property.

**Source:** Specialized from [`Ax-Profile` (R1.5.D3)](../../CRPT_OMEGA_TOWER_R1.md), scopes [`Ax-Scope` (R1.5.D1)](../../CRPT_OMEGA_TOWER_R1.md).

```
Profile(GB) = ( PA-Profile_GB , LA_GB )
  PA-WN     Global          — termination of division (monomial order well-founded)   (GB.1.2.T1)
  PA-Conf   Global ⟺ Gröbner — Buchberger: all S-polynomials reduce to 0               (GB.1.2.T2)
  PA-FixNF  Global          — Fix = reduced = NF (no self-loops)                        (GB.1.8.D3)
  PA-NWF    Scoped-vacuous  — Pers = ∅ (pure-WF)
  PA-Prod   Global          — each reduction lowers the leading monomial (observable)
  PA-Bisim  Global          — ≃-classes (= R/I) with reduction-respecting structure
  PA-Reach  Scoped-vacuous  — ∞ = ∅
  PA-WN_top Vacuous         — ∞ = ∅
  PA-CoInd  theorem(SOL)/LA — νF = ∅ (vacuous)
LA_GB = { LA-poly , IC_= }   (the ring axioms / reduction rule; polynomial equality as identity)
```

### GB.1.2.T1 — PA-WN: Termination of Division
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.2.T1 | `GB-WN` | | **Imported** | ≅ |
**Synopsis:** Multivariate division terminates: every reduction strictly decreases the leading monomial in a well-order, so no infinite reduction exists and every polynomial reaches a reduced form.

**Source:** Specialized from [PA-WN (R1.2.Ax1)](../../CRPT_OMEGA_TOWER_R1.md); Dickson's Lemma / well-ordering of monomial orders (Cox–Little–O'Shea §2.4).

*Proof.* A monomial order is a well-order on monomials (Dickson's Lemma). Each →_G step replaces a
monomial m = c·x^α (divisible by some LT(gᵢ)) by a k-combination of strictly ≤-smaller monomials.
The multiset of monomials of p strictly decreases in the multiset extension of ≤ (a well-order), so
reduction terminates. Hence PA-WN holds Global; d_G(p) = (number of steps to NF) ∈ ℕ. ∎

### GB.1.2.T2 — PA-Conf: Confluence ⟺ Gröbner (Buchberger)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.2.T2 | `GB-Conf` | | **Imported** | ≅ |
**Synopsis:** Reduction modulo G is confluent if and only if G is a Gröbner basis — equivalently, iff every S-polynomial reduces to zero (Buchberger's criterion). This is the characteristic axiom: PA-Conf is precisely the Gröbner property, and for a non-Gröbner generating set it fails (normal forms become non-unique).

**Source:** Specialized from [PA-Conf (R1.2.Ax2)](../../CRPT_OMEGA_TOWER_R1.md); Buchberger [1965] (S-polynomial criterion).

→_G is confluent ⟺ G is a Gröbner basis of I ⟺ ∀ i,j: S(gᵢ,gⱼ) →_G* 0.

*Proof.* By Newman's Lemma (GB.1.2.T1 gives termination), confluence ⟺ local confluence. The only
critical pairs of →_G arise from monomials reducible by two generators, i.e. from S-polynomials
S(gᵢ,gⱼ) = (lcm/LT(gᵢ))gᵢ − (lcm/LT(gⱼ))gⱼ. Local confluence at such overlaps holds ⟺ each
S(gᵢ,gⱼ) reduces to 0 (Buchberger's criterion). And "all S-polys → 0" ⟺ "G is a Gröbner basis"
(LT(G) generates LT(I)). Hence PA-Conf ⟺ Gröbner. ∎

### GB.1.2.R1 — Scoped Confluence for Non-Gröbner Generating Sets
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | GB.1.2.R1 | `GB-ScopedConf` | | **Derived** | ≅∘ |
**Synopsis:** If the generating set F of I is not a Gröbner basis, global PA-Conf fails — distinct reduction paths give distinct "normal forms" — but reduction along the deterministic ρ_F-orbit is still single-valued, so PA-Conf can be declared Scoped(ρ-orbits) and still supports a well-defined orbit canonical form. Buchberger's algorithm is the completion that restores global confluence.

**Source:** Derived from [`SC-Orb` (R1.5.D5)](../../CRPT_OMEGA_TOWER_R1.md) + [`Scope-Suf` (R1.5.T2)](../../CRPT_OMEGA_TOWER_R1.md).

For non-Gröbner F: →_F is terminating but not confluent (the S-polynomial obstruction GB.1.2.T2),
so global PA-Conf fails. However ρ_F (the deterministic top-reduction) gives each p a unique
ρ_F-orbit and hence a unique orbit-normal form; declaring **PA-Conf = Scoped(ρ_F-orbits)** is sound
([`SC-Orb` R1.5.D5](../../CRPT_OMEGA_TOWER_R1.md)). Buchberger's algorithm completes F to a Gröbner
basis G, promoting PA-Conf to Global — the CRPT reading of Gröbner-basis computation as
**confluence completion**. This is the instance where the scoped-vs-global confluence distinction is
concrete and computational.

### GB.1.5.D2 — Instance-Local Axioms LA_GB
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.1.5.D2 | `GB-LA` | LA_GB | **Specialized** | ↪ |
**Synopsis:** The local data are the polynomial-reduction rule (the ring structure + the ideal generators) and polynomial equality as identity.

**Source:** Specialized from [`LA_M` (R1.5.D2)](../../CRPT_OMEGA_TOWER_R1.md).

```
LA-poly : p →_G p − (c x^α/LT(gᵢ)) gᵢ      IC_= : polynomial equality (coefficient-wise)
```

### GB.1.5.D3 — CRPT-Instance Certificate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.5.D3 | `GB-Inst` | | **Specialized** | ↪ |
**Synopsis:** Gröbner reduction is a CRPT instance: non-trivial, with a consistent witnessed pure-WF profile (PA-Conf via the Gröbner property).

**Source:** Specialized from [`CRPT-Inst` (R1.5.D4)](../../CRPT_OMEGA_TOWER_R1.md).

*Proof.* (1) Non-trivial: R ≠ 0. (2) Consistent: GB.1.2.T1/T2 + PA-FixNF (GB.1.8.D3) jointly hold for
a Gröbner basis G; persistent axioms vacuous. (3) Witness: any standard monomial is a reduced
fixpoint witnessing the WF aspect. ∎

### GB.1.11.T1 — CNF_G: Normal Form modulo I
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.11.T1 | `GB-CNF` | CNF_G | **Specialized** | ↪ |
**Synopsis:** Every polynomial has a unique normal form modulo a Gröbner basis — its canonical representative in R/I, expressed in standard monomials. The canonical-form map is total and its image is a vector-space basis of the quotient ring.

**Source:** Specialized from [`CFix-NM` (R1.11.D1)](../../CRPT_OMEGA_TOWER_R1.md) + [`CNF-Uniq` (R1.11.T2)](../../CRPT_OMEGA_TOWER_R1.md).

CNF_G(p) := ρ_G^{d_G(p)}(p), total (GB.1.2.T1), unique iff G Gröbner (GB.1.2.T2). The map
p ↦ CNF_G(p) is the k-linear projection R ↠ span(standard monomials) ≅ R/I; membership p ∈ I ⟺
CNF_G(p) = 0 (the ideal-membership test). ∎

---

## GB.2 — Horizons and the Six-Class Partition

### GB.2.1.T1 — H_S and H_I (Kernel d-Uniformity)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.2.1.T1 | `GB-Horiz` | | **Specialized** | ↪ |
**Synopsis:** Every reducible polynomial has reduction-siblings (add any ideal element with the right leading term), so H_S = ⊤ off the trivial cases; and the invariant horizon follows the universal kernel d-uniformity law, giving H_I = ⊤ at reduction depth ≥ 2.

**Source:** Specialized from [`H_S` (R2.1.D1)](../../CRPT_OMEGA_TOWER_R2.md) + [`H_I` (R2.1.D2)](../../CRPT_OMEGA_TOWER_R2.md), decided by [`H_I-Dec` (R2.1.C1)](../../CRPT_OMEGA_TOWER_R2.md).

For p with image y = ρ_G(p): the polynomials reducing to y in one step are { y + (c x^α) gᵢ : monomial
choices } — generally ≥ 2, so **H_S(p) = ⊤** whenever a reduction exists; and **H_I(p) = ⊤ ⟺ d_G(p) ≥
2**, by the kernel argument of [`Λ.2.1.T2`](../computational/CRPT_INST_LAMBDA.md): if y is reduced
(d_G(p) ≤ 1) its kernel contains the depth-0 form y; if y is non-reduced (d_G(p) ≥ 2) all preimages
share depth d_G(p). ∎

### GB.2.2.T1 — Six-Class Partition (E/B/C)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.2.2.T1 | `GB-6Part` | | **Specialized** | ↪ |
**Synopsis:** Reduced polynomials (the standard-monomial representatives) are class E; depth-1 polynomials are B; depth-≥2 are C. A, D, F empty. The class structure mirrors any confluent terminating rewriting system; here class E is canonically the quotient ring R/I.

**Source:** Specialized from [`6-Part` (R2.2.T1)](../../CRPT_OMEGA_TOWER_R2.md); F empty by [`F=∅` (R2.2.T2)](../../CRPT_OMEGA_TOWER_R2.md).

| Polynomial | d_G | Q1 (Fix) | H_S | H_I | Class |
|:---|:---:|:---:|:---:|:---:|:---:|
| reduced (∈ R/I rep.) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth-1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth-≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

*Proof.* As GB.2.1.T1 + the universal six-class (Q1=Fix, H_S, H_I); H_S=⊤ off isolated cases empties
A,D; F empty by F=∅. Class **E = the standard monomials = a basis of R/I** — the canonical-form
stratum is the quotient ring. The NWF six-class (R5) is empty (Pers = ∅). ∎

*Remark.* A polynomial already reduced with no nontrivial sibling (e.g. in I = (0), every polynomial
is its own unique form) would be class A/D; for a proper ideal with reductions, H_S=⊤ holds for all
reducible inputs, so the occupied classes are E, B, C.

---

## GB.3 — Observer

### GB.3.1.D1 — The Gröbner Observable Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.3.1.D1 | `GB-Obs` | (PV_GB, HC_GB, AD_GB) | **Specialized** | ↪ |
**Synopsis:** The observer reads a polynomial via a discounted reduction-length value, its six-class, and uniformly (all converge) its normal form — the residue in R/I. The observer is complete for the quotient: two polynomials are indistinguishable iff congruent mod I.

**Source:** Specialized from [`PV-Obs` (R3.1.D2)](../../CRPT_OMEGA_TOWER_R3.md), [`HC-Obs` (R3.1.D3)](../../CRPT_OMEGA_TOWER_R3.md), [`AD-Obs` (R3.1.D4)](../../CRPT_OMEGA_TOWER_R3.md).

```
PV_{GB,c}(p) := c^{d_G(p)}    HC_GB(p) := class ∈ {E,B,C}    AD_GB(p) := CNF_G(p) ∈ R/I
```
Discernibility ([`Disc-Obs` R3.1.R3](../../CRPT_OMEGA_TOWER_R3.md)) = ≃_GB = congruence mod I: the
observer computes the quotient ring.

---

## GB.4 — Instance Algebra and Model Correspondence

### GB.4.2.T1 — Faithful Embedding; Ideal Operations as Algebra
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.4.2.T1 | `GB-Emb` | | **Specialized** | ↪ |
**Synopsis:** Gröbner reduction instantiates the universal framework as a faithful embedding, and the instance-algebra operations realize ideal operations: intersection of instances ↔ ideal sum/intersection, product ↔ product rings, quotient ↔ further quotient by a larger ideal.

**Source:** Specialized from [`Inst-Emb` (R4.2.D4)](../../CRPT_OMEGA_TOWER_R4.md); instance algebra [`CRPT-Inst-18` (R4.1.D1)](../../CRPT_OMEGA_TOWER_R4.md).

The universal vocabulary maps ρ ↦ ρ_G, Fix ↦ reduced polys, ≃ ↦ congruence mod I faithfully (↪).
Ideal containment I ⊆ J induces a CRPT homomorphism R/I ↠ R/J (a quotient/collapse), so the lattice
of ideals embeds into the instance algebra — Gröbner instances form a sub-poset of `Inst_CRPT`
mirroring the ideal lattice.

### GB.4.3.T1 — Model Correspondence: GB ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.4.3.T1 | `GB-Model` | | **Specialized** | ↪ |
**Synopsis:** Gröbner reduction is a model of the CRPT theory under its pure-WF profile; here only is it called a model. It is the algebraic pure-WF model whose canonical-form stratum is a quotient ring.

**Source:** Specialized from [`Mod-Corr` (R4.3.T1)](../../CRPT_OMEGA_TOWER_R4.md) over [`Σ_CRPT` (R4.3.D10)](../../CRPT_OMEGA_TOWER_R4.md).

*Proof.* GB.1.5.D3 + Mod-Corr: the Σ_CRPT-structure on R satisfies the convergent axioms globally
(PA-Conf via Gröbner) and persistent axioms vacuously. Hence GB ⊧ T_CRPT, a pure-WF model. ∎

---

## GB.5 — Persistent Invariants (Empty)

### GB.5.1.R1 — The Persistent Rank Is Unoccupied
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | GB.5.1.R1 | `GB-NoPers` | | **Derived** | ≅∘ |
**Synopsis:** Termination makes the persistent aspect empty, so the entire R5 layer (AOI, NWF classes, CPD, tiers) is vacuous for Gröbner reduction — recorded, not omitted.

**Source:** Derived from GB.0.2.D1 (Pers = ∅) + R5.

AOI_GB, CNF∞_GB, CPD_GB, and all NWF classes are defined over Pers_GB = ∅, hence empty. This is the
pure-WF signature: the persistent machinery is present and classifies nothing.

---

## GB.6 — Reify Tower

### GB.6.5.D2 — Reify(GB)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.6.5.D2 | `GB-Reify` | Reify(GB) | **Specialized** | ↪ |
**Synopsis:** Reifying Gröbner reduction builds the free monoidal algebra over the standard monomials (the canonical observables); Collapse(GB) is the discrete instance R/I. As a pure-WF instance, GB already sits at the reflector base of the tower.

**Source:** Specialized from [`Reify-Def` (R6.5.D2)](../../CRPT_OMEGA_TOWER_R6.md) + [`FMA` (R6.4.D1)](../../CRPT_OMEGA_TOWER_R6.md); [`Reify⊣Coll` (R6.2.T4)](../../CRPT_OMEGA_TOWER_R6.md).

Reify(GB) = FMA over Q_GB = standard monomials. Collapse(GB) is discrete on R/I (each residue a
normal form). η_{GB} is an iso onto R/I — GB is at the pure-WF base ([`Collapse` R6.1](../../CRPT_OMEGA_TOWER_R6.md)).

---

## GB.ω — Self-Application (via Substitution / Elimination)

### GB.ω.1.T1 — Self-Application by Substitution Functoriality
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.ω.1.T1 | `GB-Self` | | **Specialized** | ↪ |
**Synopsis:** Polynomial reduction self-applies through the substitution endomorphisms of R and through elimination: reduction in R[y]/J restricts (by an elimination order) to reduction in R, so the Gröbner instance contains scaled copies of itself. Full Gödel-style self-encoding is external; the internal self-application is the substitution/elimination structure, completely characterized here.

**Source:** Specialized from [`Self-Model` (Rω.1.T1)](../../CRPT_OMEGA_TOWER_Rω.md); elimination theory Cox–Little–O'Shea §3.

Substitution endomorphisms φ: R → R (x_i ↦ p_i) form a monoid acting on the instance, and an
**elimination order** makes the projection R[y₁,…,y_r] ↠ R (eliminate the y's) a CRPT homomorphism
carrying the larger Gröbner instance onto the smaller — a self-similar embedding of GB into GB
(Sameness ↪, [`Inst-Emb` R4.2.D4](../../CRPT_OMEGA_TOWER_R4.md)). This realizes the Rω layer
internally as the elimination/substitution self-structure; richer self-reference (encoding
Buchberger's algorithm as a polynomial datum) is carried out in an external metatheory and is not
needed for the self-application certificate. ∎

---

## GB — Rank Coverage

| Rank | Instantiated | Vacuous / Inherited |
|:---|:---|:---|
| **R0** | GB.0.1.D1 ProjSys · GB.0.1.D2 Fiber (= R/I) · GB.0.2.D1 aspects (pure-WF) | horizon locus = R2 kernel; HV-duality (→_G / support); SOL-1 (→_G\* closure); **Finite-Collapse N/A** (R infinite) |
| **R1** | GB.1.1.D1 Sub · GB.1.8.D1/D3 ρ_G/Fix · GB.1.2.D1 profile · GB.1.2.T1/T2 + R1.2.R1 scoped · GB.1.5.D2/D3 · GB.1.11.T1 CNF | d_G inline (R1.10); aspect operators degenerate (R1.9.R2); minimality inherited (R1.6) |
| **R2** | GB.2.1.T1 H_S/H_I · GB.2.2.T1 six-class (E = R/I) | persistent CNF∞ (R2.3) **empty** |
| **R3** | GB.3.1.D1 observer (computes R/I) | CPD empty; coinduction degenerate |
| **R4** | GB.4.2.T1 Inst-Emb (ideal lattice) · GB.4.3.T1 Mod-Corr | algebra/category membership inherited |
| **R5** | GB.5.1.R1 (rank provably empty) | AOI / NWF / tiers empty |
| **R6** | GB.6.5.D2 Reify/Collapse (WF base) | FMA + adjunction inherited |
| **Rω** | GB.ω.1.T1 self-application (substitution/elimination, proved) | — |

## GB — Summary

**Profile:** pure-WF; convergent axioms + **PA-FixNF Global**; **PA-Conf ⟺ Gröbner basis**
(Buchberger) — the characteristic axiom; persistent axioms vacuous. **Aspects:** Conv = R, Pers = ∅.
**Occupied classes:** E (= standard monomials = R/I), B, C. **Canonical form:** CNF_G total, image =
the quotient ring R/I. **Distinctive CRPT content:** confluence is the hard/defining axiom (not PA-WN),
and the **scoped-confluence** option (GB.1.2.R1) makes Buchberger's algorithm a *confluence
completion* — phenomena the functional/dynamical instances do not exhibit.
