# CRPT ω-Tower — Instance: Polynomial Reduction modulo a Gröbner Basis (GB)

**Instance tag:** `GB` · **Category:** mathematical (commutative algebra) · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

A **model specification** for the CRPT ω-Tower: polynomial reduction modulo an ideal, described in
CRPT's language, abstract and engine-neutral. **§GB.0–GB.1 are the defining data**; **§GB.2–GB.10 are
the derived structure**. The single claim is a proved **faithful embedding** (§GB.10). Genesis = the
recursive-projection chain.

> **What GB is, in CRPT terms (derived below).** Fix a field `k`, the ring `R = k[x₁,…,xₙ]`, a monomial
> order `≤`, an ideal `I`, and a **Gröbner basis** `G` of `I`. The projection is multivariate
> top-reduction `π_G`. CRPT reads a **Pure-WF** instance with *rich* canonical forms: `Fix = NF` = the
> **reduced polynomials** (the standard-monomial representatives of `R/I`), and `d_G` is **total and
> decidable** (the monomial order is a well-order). The **characteristic axiom is PA-Conf**: confluence
> holds **iff `G` is a Gröbner basis** (Buchberger). This is the instance where *confluence* is the
> hard, defining property (contrast λ→, where PA-WN is hard), and where the **scoped-confluence**
> phenomenon (`SC-Orb`) makes Buchberger's algorithm a *confluence completion*. References:
> Buchberger [1965], Cox–Little–O'Shea [2015], Becker–Weispfenning [1993].

---

## GB.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies: the polynomial ring, top-reduction modulo `G`, the
(total, decidable) convergence datum, the structural relation, the topology, the local axioms.

### GB Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.0.D1 | `GB-U` | 𝒰_GB | **Specialized** | ↪ |
**Synopsis:** The universe is the polynomial ring `R = k[x₁,…,xₙ]` over a field, with a fixed monomial order.

**Source:** Cox–Little–O'Shea [2015] §2; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

*Specialization Note.* **Basis:** the universe slot of `Sub` (R1.1.D1). **Instantiation:** `𝒰 ↦ R = k[x₁,…,xₙ]`, with a monomial order `≤` (a multiplicative well-order, Dickson's Lemma). **Faithful:** these are exactly the polynomials; the ideal `I` and Gröbner basis `G` parameterize the projection (GB.0.D2).

```
R = k[x₁,…,xₙ] ;  monomial order ≤ (well-order) ;  I ⊆ R ideal ;  G Gröbner basis of I (LT(G) gen. LT(I))
𝒰_GB := R
```

### The One-Step Projection π_G (top-reduction)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.0.D2 | `GB-π` | π_G, →_G, NF | **Specialized** | ↪ |
**Synopsis:** The projection reduces the ≤-largest reducible monomial modulo `G`: subtract the multiple of a generator that cancels it. Fixed points are the reduced polynomials. Iterating is the multivariate division algorithm.

**Source:** Cox–Little–O'Shea [2015] §2.3, §2.6; specialized from `ρ_M` (R1.8.D1) / `π` of `ProjSys` (R0.1.D1).

```
p →_G q := q = p − (c·x^α/LT(gᵢ))·gᵢ cancels the ≤-largest monomial of p divisible by some LT(gᵢ)
NF(→_G) := { reduced polynomials: no monomial divisible by any LT(gᵢ) }
π_G(p)  := the one-step top-reduction (p reducible) ;  := p (p reduced)
```
**C1–C3.** C1: a reducible `p` steps (strictly lowers the ≤-leading reducible monomial); a reduced `p`
is fixed/terminal. No self-loop: a reduction strictly decreases the monomial multiset (well-order), so
`π_G(p)=p` only when reduced. C2: π_G preserves the residue mod `I` (so respects `≃_GB`). C3: fixes
reduced polys. Single-valued (largest reducible monomial unique; quotient determined by `≤`).

### The Convergence Datum d_G (total and decidable)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.0.D3 | `GB-d` | d_G, Fix(π_G) | **Specialized** | ↪ |
**Synopsis:** The monomial order is a well-order, so reduction terminates: the convergence datum is total and decidable, and the fixpoints are exactly the reduced polynomials (= normal forms).

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1), `d_M` (R1.10.D2); termination Dickson's Lemma (Cox–Little–O'Shea §2.4).

```
Fix(π_G) := { p | π_G(p)=p } = NF(→_G)        (reduced polynomials; = NF — GB.1.T3)
d_G(p)   := min{ n | π_G^n(p) ∈ Fix } ∈ ℕ      (TOTAL; decidable)
```
*Proof (totality + decidability).* Each →_G step replaces a monomial divisible by some `LT(gᵢ)` by a
combination of strictly ≤-smaller monomials; the monomial multiset strictly decreases in the
well-founded multiset order, so reduction terminates from **every** `p` (`d_G` total), and since one
step is computable, `d_G` is computable (`R/I` is decidable). ∎

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.0.D4 | `GB-σT` | →_σ, 𝒯_disc | **Specialized** | ↪ |
**Synopsis:** The structural relation is the polynomial-support/arithmetic adjacency (containing →_G); the topology is discrete (no persistent orbits).

**Source:** specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1).

```
p →_σ q := p →_G q ∨ q shares support/arithmetic adjacency with p      (→_G ⊆ →_σ)
𝒯_disc  := discrete    (Pers_GB = ∅ ⟹ PA-WN_top vacuous)
```

### Local Axioms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.0.D5 | `GB-LA` | LA_GB, IC_GB | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the polynomial-reduction rule (the ring + ideal generators) and polynomial equality as the identity condition.

**Source:** specialized from `LA_M` (R1.5.D2), `IC_M-LA_M` (R1.5.R4).

```
GB-reduce : p →_G p − (c x^α/LT(gᵢ)) gᵢ      IC_GB : polynomial equality (coefficient-wise)
native ≈_GB = ≃_GB = congruence mod I (the quotient-ring equality)
```

> **Implementable core (summary of §GB.0).** A model realizes GB by `(R, ≤, I, G, π_G, d_G, →_σ, 𝒯_disc,
> LA_GB)`. `d_G` total & decidable ⟹ GB is fully in the engine's decidable scope (finite computations).

---

## GB.1 — Axiom Profile (what the defining data satisfies)

### GB Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.T1 | `GB-Profile` | Profile(GB) | **Specialized** | ↪ |
**Synopsis:** GB satisfies the convergent axioms and PA-FixNF globally; persistent axioms are vacuous (∞ = ∅). The signature feature is that PA-Conf is exactly the Gröbner-basis property.

**Source:** `Ax-Profile` (R1.5.D3), scopes `Ax-Scope` (R1.5.D1), `CRPT-Inst` (R1.5.D4).

| axiom | scope | the algebra theorem | proof |
|:---|:---|:---|:---|
| PA-WN | Global | termination of division (well-order) | GB.1.T2 |
| PA-Conf | Global ⟺ Gröbner | Buchberger: all S-polynomials reduce to 0 | GB.1.T3a |
| PA-FixNF | Global | Fix = reduced = NF (no self-loops) | GB.1.T3 |
| PA-NWF | Scoped-vacuous | ∞_GB = ∅ (pure-WF) | GB.1.T2 |
| PA-Prod | Global | each reduction lowers the leading monomial | — |
| PA-Bisim | Global | ≃-classes (= R/I) reduction-respecting | — |
| PA-Reach / PA-WN_top / PA-CoInd | vacuous | ∞ = ∅ | GB.1.T2 |

**Profile type = Pure-WF.** **CRPT-Inst:** `R≠0`; witnessed (any standard monomial is a reduced
fixpoint). ∎

### Termination, Confluence-iff-Gröbner, Pure-WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.T2 | `GB-WN` | | **Imported** | ≅ |
**Synopsis:** Division terminates (well-order), so PA-WN holds globally and the persistent aspect is empty.

**Source:** PA-WN (R1.2.Ax1), PA-NWF (R1.2.Ax4); Dickson's Lemma.

*Proof.* The monomial multiset strictly decreases per step in a well-order ⟹ termination ⟹ every `p`
reaches a reduced form ⟹ `↓_GB = R`, `∞_GB = ∅`; the persistent axioms are scoped-vacuous. ∎

#### GB.1.T3a — PA-Conf ⟺ Gröbner (Buchberger)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.T3a | `GB-Conf` | | **Imported** | ≅ |
**Synopsis:** Reduction modulo `G` is confluent iff `G` is a Gröbner basis — iff every S-polynomial reduces to 0 (Buchberger's criterion). This is the characteristic axiom: PA-Conf *is* the Gröbner property.

**Source:** PA-Conf (R1.2.Ax2); Buchberger [1965].

*Proof.* Termination (GB.1.T2) + Newman: confluence ⟺ local confluence. The critical pairs of →_G come
from monomials reducible by two generators — i.e. from S-polynomials `S(gᵢ,gⱼ)`; local confluence at
each holds ⟺ `S(gᵢ,gⱼ) →_G* 0` (Buchberger), ⟺ `LT(G)` generates `LT(I)` ⟺ `G` is a Gröbner basis.
Hence PA-Conf ⟺ Gröbner. ∎

#### GB.1.R1 — Scoped Confluence for Non-Gröbner Generating Sets
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | GB.1.R1 | `GB-ScopedConf` | | **Derived** | ≅∘ |
**Synopsis:** For a non-Gröbner generating set `F`, global PA-Conf fails (normal forms are not unique), but the deterministic π_F gives a unique orbit-normal form, so PA-Conf can be declared Scoped(ρ-orbits). Buchberger's algorithm completes `F` to a Gröbner basis — the CRPT reading of Gröbner computation as *confluence completion*.

**Source:** `SC-Orb` (R1.5.D5), `Scope-Suf` (R1.5.T2).

For non-Gröbner `F`, →_F is terminating but not confluent (the S-polynomial obstruction); declaring
**PA-Conf = Scoped(π_F-orbits)** is sound (`SC-Orb`). Buchberger completion promotes PA-Conf to Global.
This is the instance where the scoped-vs-global confluence distinction is concrete and computational. ∎

### PA-FixNF Holds
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.T3 | `GB-FixNF` | Fix(π_G)=NF | **Specialized** | ↪ |
**Synopsis:** Termination forbids non-NF self-loops, so Fix = NF (the reduced polynomials); PA-FixNF holds outright.

**Source:** PA-FixNF (R1.2.Ax3); via GB.1.T2.

*Proof.* If `π_G(p)=p` with `p` reducible, the reduction strictly lowers the leading reducible monomial,
so `π_G(p)≠p` — contradiction. Hence `p` reduced. So `Fix=NF`. ∎

### Aspect Partition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.1.T4 | `GB-Asp` | ↓_GB, ∞_GB | **Specialized** | ↪ |
`↓_GB = R` (everything reduces), `∞_GB = ∅`. GB is **Pure-WF**. **Source:** `Asp-Strat` (R1.9.D3),
`AspOps-PureNative` (R1.9.R2). ∎

---

## GB.2 — Aspect × Mode (derived)

### Aspects and Modes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.2.T1 | `GB-AspMode` | | **Specialized** | ↪ |
**Synopsis:** Convergent = everything; persistent = empty; the only mode is recurrence (reduction terminates at the reduced form), d_G total. No aspect/mode variation — pure-WF.

**Source:** `Asp-Strat` (R1.9.D3), `Mode` (R1.4.D1). ∎

---

## GB.3 — Fibers (derived)

### Fibers = the Quotient Ring R/I
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.3.T1 | `GB-Fiber` | ≃_GB, NFC | **Specialized** | ↪ |
**Synopsis:** Two polynomials are observably equivalent iff congruent mod I iff they share a reduced normal form — so the fiber structure is exactly the quotient ring R/I, and the canonical forms (the standard monomials) are a k-vector-space basis of R/I. Rich, decidable, countably infinite classes.

**Source:** `Fiber` (R0.1.D2) (total — termination), `CNF=CR` (R1.12.T2); residue identification Cox–Little–O'Shea §5.3.

`p ≃_GB q :⟺ CNF_G(p)=CNF_G(q) :⟺ p−q ∈ I`. The NF set (reduced polys) is a basis of R/I (the
**standard monomials** — those not divisible by any `LT(gᵢ)`); ≃_GB-classes ↔ elements of R/I. Unlike
trivial set-theoretic NFC, this is rich. ∎

---

## GB.4 — Horizons (derived)

### H_S, H_I, H_O
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.4.T1 | `GB-Horiz` | H_S, H_I, H_O | **Specialized** | ↪ |
**Synopsis:** A reducible polynomial has reduction-siblings (add any ideal element with the right leading term), so H_S = ⊤ off the trivial cases; H_I follows kernel d-uniformity (H_I = ⊤ ⟺ d ≥ 2). Co-horizons empty (∞ = ∅).

**Source:** `H_S` (R2.1.D1), `H_I` (R2.1.D2), `H_O` (R2.1.D4); `H_I-Dec` (R2.1.C1).

*Proof.* For `p` with `y=π_G(p)`, the preimages reducing to `y` in one step are `{y + (c x^α)gᵢ}` —
generically ≥ 2 ⟹ **H_S(p)=⊤** whenever `p` is reducible. **H_I:** `d≤1` ⟹ `y` reduced, kernel mixes
depth 0 (`y`) and 1 ⟹ H_I=⊥; `d=k≥2` ⟹ `y` non-reduced, preimages depth `k` ⟹ H_I=⊤. **H_O:** `d=1`. ∎

---

## GB.5 — Classifications (derived)

### Six-Class (E = R/I, B, C; NWF empty)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.5.T1 | `GB-6Class` | | **Specialized** | ↪ |
**Synopsis:** Reduced polynomials (the standard-monomial representatives = R/I) are class E; depth-1 polynomials B; depth-≥2 C. A, D, F empty; all NWF classes empty (∞ = ∅). Class E *is* the quotient ring.

**Source:** `6-Part` (R2.2.T1), `F=∅` (R2.2.T2); NWF six-class R5 (empty).

| polynomial | d_G | Fix | H_S | H_I | class |
|:---|:---:|:---:|:---:|:---:|:---:|
| reduced (∈ R/I rep.) | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth 1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth ≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

H_S=⊤ off trivial cases empties A,D; F=∅; H_I by GB.4.T1. **Class E = standard monomials = R/I** — the
canonical-form stratum is the quotient ring. NWF six-class empty. (For the trivial ideal `I=(0)` every
polynomial is its own unique reduced form with no sibling — class A/D; for a proper ideal with
reductions, E/B/C are occupied.) ∎

---

## GB.6 — Abstractions (derived)

### Canonical Form mod I; SC/orbit types empty
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.6.T1 | `GB-Abs` | CNF_G | **Specialized** | ↪ |
**Synopsis:** The canonical form is the unique normal form modulo a Gröbner basis — the residue in R/I in standard monomials, total and decidable; ideal membership is `CNF_G(p)=0`. No persistent abstraction (∞ = ∅).

**Source:** `CFix-NM` (R1.11.D1), `CNF-Uniq` (R1.11.T2); persistent layer R2.3/R5 (empty).

`CNF_G(p) := π_G^{d_G(p)}(p)`, total (GB.1.T2), unique iff Gröbner (GB.1.T3a); the k-linear projection
`R ↠ span(standard monomials) ≅ R/I`; `p ∈ I ⟺ CNF_G(p)=0` (the membership test). CNF∞, SC-1..4, and the
AP/EP/P orbit types are over `∞_GB=∅`, hence empty. ∎

---

## GB.7 — Observer & Analysis Layer (derived)

### Observer Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.7.D1 | `GB-Obs` | (PV_GB, HC_GB, AD_GB) | **Specialized** | ↪ |
**Synopsis:** The observer reads a polynomial by a discounted reduction-length value, its six-class, and its residue in R/I; discernibility is congruence mod I (decidable). The AOI hierarchy is empty (∞ = ∅).

**Source:** `PV/HC/AD-Obs` (R3.1.D2–4), `Disc-Obs` (R3.1.R3); AOI R5.1 (empty).

```
PV_{GB,c}(p):=c^{d_G(p)}   HC_GB(p):=class∈{E,B,C}   AD_GB(p):=CNF_G(p)∈R/I
discernibility: congruence mod I (decidable)   AOI: empty
```
The observer **computes the quotient ring** — GB's special virtue. ∎

---

## GB.8 — Objects (derived)

### The Quotient Ring as Objects
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | GB.8.D1 | `GB-Obj` | Q_GB, Sem(GB) | **Specialized** | ↪ |
**Synopsis:** The reduced-polynomial classes become the objects — the quotient ring R/I (with its k-vector-space basis of standard monomials). The variety V(I) is the geometric dual. No persistent object layer.

**Source:** `Ab-Quot-28` (R6.5.D1), `Sem` (R2.3.D9); R/I and V(I) Cox–Little–O'Shea §5,§4.

`Q_GB := R/≃_GB = R/I` (the quotient ring); `Sem(GB)=Q_GB` (`Q∞=∅`). The objects carry the algebra of
R/I; `V(I)` (the affine variety) is the geometric dual via the Nullstellensatz. ∎

---

## GB.9 — Higher Substrate (derived)

### Reify(GB)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.9.T1 | `GB-Reify` | Reify(GB), Collapse(GB) | **Under review** | ↪ |
**Synopsis:** The proposed reified carrier is the free semigroup `Q_GB⁺` of nonempty words over standard-monomial classes; Collapse(GB) is the discrete quotient instance R/I. Its reflector-base relationship is retained as a candidate and is being aligned with the Reify–Collapse adjunction in R6.2.T4 and its typed core in R6.4.T2.

**Source:** `Reify-Def` (R6.5.D2), `FMA-WF` (legacy tag, R6.4.L1), `Collapse` (R6.1). Instance-level compatibility remains under review.

`Reify(GB)=Q_GB⁺` is the proposed finite-word carrier over standard-monomial classes; `Collapse(GB)` is discrete on R/I. No unit or adjunction is established by these definitions. ∎

---

## GB.10 — Closure (derived)

### GB ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.10.T1 | `GB-Model` | | **Specialized** | ↪ |
By GB.1.T1, GB is a CRPT instance with a consistent witnessed Pure-WF profile; by Mod-Corr it is a
scope-aware model of `T_CRPT`. Hence **GB ⊧ T_CRPT**, the algebraic pure-WF model whose canonical-form
stratum is a quotient ring. **Source:** `Mod-Corr` (R4.3.T1), `Σ_CRPT` (R4.3.D10). ∎

### GB as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.10.T2 | `GB-Faithful` | Φ_GB | **Novel** | ∅ |
**Synopsis:** The CRPT embedding of GB is faithful: Φ_GB (identity on R) is injective, structure-preserving, and structure-reflecting — the CRPT-derived constructs coincide with the classical algebra notions (reduced form, R/I, ideal membership), and reflect exactly the congruence-mod-I structure. On ↓ (= all of R) it is a saturated isomorphism.

**Source:** `Inst-Emb` (R4.2.D4), `Iso-Sat` (R4.2.T7), Sameness `Fiber-Unif` (Rω.8.T3); facts GB.1–GB.6.

*Novelty Note.* **Basis (credited):** `Inst-Emb` (R4.2.D4) + GB.1–GB.6. **New:** the faithful-embedding theorem for GB. **Why it does not follow:** `Inst-Emb` is abstract; that *this* embedding is faithful is proved from the algebra.

*Proof.* Φ_GB is identity on `R` (injective). **Preserving (dictionary):** π-orbit = top-reduction;
`Fix`=NF=reduced; `CNF`=normal form mod G; `≃`=`≈`=congruence mod I; `↓`=R, `∞`=∅; fibers = R/I-classes
— definitional/cited, and GB⊧T_CRPT (GB.10.T1). **Reflecting:** distinct residues in R/I ⟹ distinct
fibers (CNF injective on R/I), and congruence-mod-I is exactly ≃_GB by definition — no structure lost.
Hence Φ_GB faithful (Sameness ↪); since `↓_GB=R`, a **saturated isomorphism** onto the (whole)
convergent structure (`Iso-Sat`). *Relativity:* faithful relative to the monomial order `≤` and the
Gröbner basis (a different `≤` gives a different reduced form / faithful embedding — the standard "term
order" choice). ∎

### Instance Algebra and Self-Application
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | GB.10.T3 | `GB-Self` | | **Specialized** | ↪ |
**Synopsis:** The lattice of ideals embeds into the instance algebra (I ⊆ J induces R/I ↠ R/J, a collapse); GB self-applies through substitution endomorphisms and elimination (reduction in R[y]/J restricts to reduction in R), giving self-similar copies. Full Gödel-style self-encoding is external.

**Source:** algebra R4.1/R4.2; `Inst-Emb` (R4.2.D4); elimination Cox–Little–O'Shea §3.

**Algebra:** `I ⊆ J` ⟹ a CRPT homomorphism `R/I ↠ R/J` (quotient/collapse), so the ideal lattice
embeds into `Inst_CRPT`. **Self-application:** substitution endomorphisms `φ: x_i ↦ p_i` form a monoid
acting on GB, and an elimination order makes `R[y₁,…,y_r] ↠ R` a CRPT homomorphism carrying the larger
Gröbner instance onto the smaller — a self-similar embedding (Sameness ↪). Richer self-reference
(encoding Buchberger as a polynomial datum) is external. ∎

---

## GB — Model-Profile Coverage (audit map)

| § | dimension | D/d | GB realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_G, →_σ, 𝒯, LA | **D** | R=k[x⃗]; π_G top-reduction; **d_G total & decidable**; 𝒯_disc; ≈=≃=mod I |
| 1 | axiom profile | **D** | **Pure-WF**; **PA-Conf ⟺ Gröbner (Buchberger)**; scoped confluence (GB.1.R1) |
| 2 | aspect × mode | d | ↓ = R, ∞ = ∅; recurrence only |
| 3 | fibers | d | **R/I** (standard monomials); rich, decidable |
| 4 | horizons | d | H_S=⊤; H_I=⊤⟺d≥2 |
| 5 | classifications | d | WF **E = R/I**, B, C; NWF empty |
| 6 | abstractions + SC + types | d | CNF = normal form mod G (total, decidable); membership = CNF=0; SC/types empty |
| 7 | observer + AOI | d | (PV,HC,AD) — **computes R/I**; AOI empty |
| 8 | objects | d | R/I (+ variety V(I)); Q∞ empty |
| 9 | higher substrate | d | Reify(GB)=standard monomials⁺; pure-WF base |
| 10 | closure | d | GB ⊧ T_CRPT; **faithful embedding Φ_GB (iso/saturated)**; ideal lattice; elimination self-similarity |

**Summary.** The defining data `(R, ≤, I, G, π_G, d_G total+decidable, 𝒯_disc, LA_GB)` makes GB a
**Pure-WF** CRPT instance; the universal machinery yields its faithful structure — the convergent
six-class with **E = the quotient ring R/I**, the persistent half **provably empty**, and the
canonical form computing residues (`p∈I ⟺ CNF_G(p)=0`). The load-bearing result is the **faithful
embedding** Φ_GB (GB.10.T2), a saturated isomorphism. The distinctive CRPT content: **PA-Conf is the
characteristic axiom** (= Gröbner basis), and the **scoped-confluence** option (GB.1.R1) makes
Buchberger's algorithm a *confluence completion* — phenomena no functional/dynamical instance exhibits.
CRPT makes no foundational claim — only this faithful embedding.
