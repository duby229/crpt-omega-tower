# CRPT ω-Tower — Instance: Simply-Typed λ-Calculus (λ→ / STLC)

**Instance tag:** `λτ` · **Category:** type_theoretic · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

A **model specification** for the CRPT ω-Tower: the simply-typed λ-calculus described in CRPT's
language, in the abstract format of the tower itself and engine-neutral. **§λτ.0–λτ.1 are the defining
data** (the implementable core a model supplies); **§λτ.2–λτ.10 are the derived structure** (the
universal CRPT machinery applied), reported as the faithful embedding of λ→. The single claim about λ→
is the proved **faithful embedding** (§λτ.10), not a foundation. Genesis = the recursive-projection
chain: projection → fibers → horizons → classifications → abstractions → objects → higher substrate.

> **What λ→ is, in CRPT terms (derived below).** Strong normalisation (Tait) makes λ→ a **Pure-WF**
> instance: every term converges, the persistent aspect is **empty**, and — sharply unlike untyped λ —
> the **PA-FixNF fork collapses** (Ω = (λx.xx)(λx.xx) is *untypable*, so there are no non-NF
> self-loops and `Fix = NF` holds outright). Two further consequences a type theorist will check: the
> convergence datum `d_λτ` is **total and decidable** (vs undecidable for untyped λ), and λ→ has **no
> internal self-interpreter** (it is not Turing-complete — its representable functions are the extended
> polynomials), so its Rω self-application is *external*. λ→ is the clean convergent counterpoint to
> [untyped λ](../computational/CRPT_INST_LAMBDA.md). References: Tait [1967], Newman [1942],
> Statman [1979], Schwichtenberg [1976], Barendregt–Dekkers–Statman [2013], Girard–Lafont–Taylor [1989].

---

## λτ.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies to realize λ→ as a CRPT instance: the universe of
well-typed terms, the one-step projection, the (total, decidable) convergence datum, the structural
relation, the topology, and the local axioms.

### λ→ Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | λτ.0.D1 | `λτ-U` | 𝒰_λτ | **Specialized** | ↪ |
**Synopsis:** The universe is the set of well-typed simply-typed λ-terms modulo α-equivalence — terms over simple types built from base sorts by →, retaining only those with a typing derivation.

**Source:** Barendregt–Dekkers–Statman [2013] §1; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

*Specialization Note.* **Basis:** the universe slot of `Sub` (R1.1.D1). **Instantiation:** `𝒰 ↦ { M | ⊢ M:A for some A }/≡_α`. **Faithful:** these are exactly the well-typed terms; subject reduction (λτ.0.D2) keeps →_β within 𝒰_λτ.

```
types  A,B ::= o (base) | A→B            terms  M,N ::= xᴬ | (λxᴬ.M) | (M N)   (Church-style)
𝒰_λτ := { M | ⊢ M : A for some A } / ≡_α
```

### The One-Step Projection π_λτ
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | λτ.0.D2 | `λτ-π` | π_λτ, →_β, NF | **Specialized** | ↪ |
**Synopsis:** The projection is one leftmost-outermost β-step, fixing normal forms. Under strong normalisation every reduction strategy terminates, so the choice of LO is for definiteness, not necessity; subject reduction keeps the step inside 𝒰_λτ.

**Source:** Barendregt–Dekkers–Statman [2013] §1 (subject reduction); specialized from `ρ_M` (R1.8.D1) / the universal `π` of `ProjSys` (R0.1.D1).

```
β-redex (λxᴬ.P)Q ;  contractum P[x:=Q]    NF(→_β) := { M | no β-redex }
π_λτ(M) := contractum at the LO redex (M∉NF) ;  := M (M∈NF)     (subject reduction: ⊢π_λτ(M):A)
```
**C1–C3.** C1: non-NF terms step; NF fixed; **no self-loop case arises** — `π_λτ(M)=M` requires NF
(strong normalisation forbids `M→_β M`), so unlike untyped λ the first disjunct never fixes a non-NF
term. C2: π_λτ preserves βη-equivalence (a β-reduct). C3: fixes NF. Single-valued.

### The Convergence Datum d_λτ (total and decidable)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.0.D3 | `λτ-d` | d_λτ, Fix(π_λτ) | **Specialized** | ↪ |
**Synopsis:** Because λ→ is strongly normalising, the convergence datum is total — every term reaches its normal form — and decidable (iterate π_λτ; termination is guaranteed). This is the sharp contrast with untyped λ, whose convergence datum is partial and undecidable.

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1) and `d_M` (R1.10.D2); strong normalisation Tait [1967].

```
Fix(π_λτ) := { M | π_λτ(M)=M } = NF(→_β)        (= NF, no non-NF self-loops — λτ.1.T3)
d_λτ(M)   := min{ n | π_λτ^n(M) ∈ Fix } ∈ ℕ      (TOTAL on 𝒰_λτ; decidable)
```
*Proof (totality + decidability).* By Tait's reducibility method every well-typed term is strongly
normalising (λτ.1.T2a); so the π_λτ-orbit reaches NF in finitely many steps for **every** `M`, making
`d_λτ` total; and since one step is computable and termination is guaranteed, `d_λτ` is computable —
the model's convergence datum is a total recursive function (the engine computes it by iteration). ∎

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | λτ.0.D4 | `λτ-σT` | →_σ, 𝒯_disc | **Specialized** | ↪ |
**Synopsis:** The structural relation is the compatible subterm/context closure (containing β); the topology is discrete — there are no persistent orbits to take limits of (PA-WN_top is vacuous).

**Source:** specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1).

```
M →_σ N := M →_β N ∨ N a subterm/context neighbour of M      (→_β ⊆ →_σ)
𝒯_disc  := discrete topology     (Pers_λτ = ∅, λτ.2.T1 ⟹ PA-WN_top vacuous)
```

### Local Axioms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | λτ.0.D5 | `λτ-LA` | LA_λτ, IC_λτ | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the β-rule, α-equivalence as identity, the well-typedness condition carving 𝒰_λτ out of raw terms, the optional η-rule, and the observable equivalence (βη / contextual, which on λ→ is decidable).

**Source:** specialized from `LA_M` (R1.5.D2), identity condition `IC_M-LA_M` (R1.5.R4).

```
β : (λxᴬ.P)Q →_β P[x:=Q]    IC_λτ : ≡_α    LA-Typ : membership = well-typedness ⊢ M:A (closed under →_β)
optional η ; native ≈_λτ = ≃_λτ = βη-equality (= contextual equivalence on λ→, decidable)
```

> **Implementable core (summary of §λτ.0).** A model realizes λ→ by supplying `(𝒰_λτ, π_λτ, d_λτ, →_σ,
> 𝒯_disc, LA_λτ)`. Unlike untyped λ, `d_λτ` is **total and decidable**, so λ→ sits squarely in the
> engine's finite/decidable scope (the universe is infinite but every term's behaviour is decidable).

---

## λτ.1 — Axiom Profile (what the defining data satisfies)

*Purpose.* The nine PA-* verified — λ→'s profile is **Pure-WF**.

### λ→ Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.1.T1 | `λτ-Profile` | Profile(λ→) | **Specialized** | ↪ |
**Synopsis:** λ→ satisfies the convergent axioms and PA-FixNF globally; the persistent axioms are scoped-vacuous (∞ = ∅). It is the canonical Pure-WF instance.

**Source:** specialized from `Ax-Profile` (R1.5.D3), scopes `Ax-Scope` (R1.5.D1), `CRPT-Inst` (R1.5.D4); profile types [DEFINITIONS_INDEX Part IV](../../CRPT_OMEGA_TOWER_DEFINITIONS_INDEX.md).

| axiom | scope | λ→ theorem | proof |
|:---|:---|:---|:---|
| PA-WN | Global | strong normalisation (every term, every path) | λτ.1.T2a |
| PA-Conf | Global | confluence (Newman: local confluence + SN) | λτ.1.T2b |
| PA-FixNF | Global | Fix = NF (no self-loops; Ω untypable) — **fork collapses** | λτ.1.T3 |
| PA-NWF | Scoped-vacuous | ∞_λτ = ∅ (pure-WF) | λτ.1.T2c |
| PA-CoInd | Scoped-vacuous | νF = ∅ | λτ.1.T2c |
| PA-Prod | Global | every non-NF term emits head content | — |
| PA-Bisim | Global | βη-equality is a congruence | — |
| PA-Reach | Scoped-vacuous | ∞ = ∅ | λτ.1.T2c |
| PA-WN_top | Vacuous | ∞ = ∅, discrete 𝒯 | λτ.0.D4 |

**Profile type = Pure-WF.** Lattice position (R4.4): λ→ refines into untyped λ by type-erasure
(λτ.10.T2), and is itself refined by polymorphic/total systems. **CRPT-Inst:** `𝒰_λτ≠∅`; profile
consistent + witnessed (`λxᴬ.x ∈ NF`). ∎

### Strong Normalisation, Confluence, Pure-WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.1.T2a | `λτ-SN` | | **Imported** | ≅ |
**Synopsis:** Every simply-typed term is strongly normalising (Tait); confluence then follows from local confluence by Newman's Lemma; and the persistent aspect is empty.

**Source:** PA-WN (R1.2.Ax1), PA-Conf (R1.2.Ax2), PA-NWF (R1.2.Ax4); Tait [1967], Newman [1942].

*Proof.* **SN (λτ.1.T2a):** Tait's reducibility — define `Red_A` by induction on `A` (`Red_o` = SN
terms of type `o`; `Red_{A→B} = {M | ∀N∈Red_A. MN∈Red_B}`), show every reducible term is SN, reducibility
is closed under the term formers (key: `M[x:=N]∈Red ⟹ (λx.M)N∈Red`), and every typed term is reducible
(induction on typing). Hence every term is SN — *all* paths terminate. **PA-Conf (λτ.1.T2b):** β is
locally confluent (its critical pairs close); SN + local confluence ⟹ confluence (Newman). **Pure-WF
(λτ.1.T2c):** SN ⟹ every term reaches NF, so `↓_λτ = 𝒰_λτ` and `∞_λτ = ∅`; the persistent axioms
quantify over the empty ∞ and hold scoped-vacuously. ∎

### PA-FixNF Holds — the Fork Collapses
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.1.T3 | `λτ-FixNF` | Fix(π_λτ)=NF | **Specialized** | ↪ |
**Synopsis:** Unlike untyped λ, λ→ has no non-NF self-loops, so PA-FixNF is not a profile choice but a theorem: Fix(π_λτ)=NF. The Ω-style self-reproducers are simply not typable, so the untyped fork has no λ→ realization.

**Source:** PA-FixNF (R1.2.Ax3); via λτ.1.T2a.

*Proof.* If `π_λτ(M)=M` with `M∉NF`, then `M→_β M`, an infinite reduction — contradicting SN
(λτ.1.T2a). So `Fix=NF`. The untyped witness `Ω=(λx.xx)(λx.xx)` is **untypable** (`xx` needs `x:A` and
`x:A→B` simultaneously), so the Λ_raw branch has no λ→ realization: λ→ sits unambiguously on the
PA-FixNF side, no fork. ∎

### Aspect Partition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.1.T4 | `λτ-Asp` | ↓_λτ, ∞_λτ | **Specialized** | ↪ |
`↓_λτ = 𝒰_λτ` (all terms normalise, λτ.1.T2a); `∞_λτ = ∅`. λ→ is **Pure-WF**. **Source:** `Asp-Strat`
(R1.9.D3); reduction `AspOps-PureNative` (R1.9.R2). ∎

---

## λτ.2 — Aspect × Mode (derived)

### Aspects and Modes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.2.T1 | `λτ-AspMode` | | **Specialized** | ↪ |
**Synopsis:** The convergent aspect is everything; the persistent aspect is empty. The only mode is recurrence (LO termination at the β-NF); convergence degenerates (the NF is its own limit). There is no aspect/mode variation — the defining feature of a pure-WF instance.

**Source:** `Asp-Strat` (R1.9.D3), `Mode` (R1.4.D1).

`↓_λτ = 𝒰_λτ`, `∞_λτ = ∅` (λτ.1.T4); mode = recurrence everywhere, d_λτ total (λτ.0.D3). ∎

---

## λτ.3 — Fibers (derived)

### Convergent Fibers; the βη-NF Classes
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.3.T1 | `λτ-Fiber` | ≃_λτ, NFC | **Specialized** | ↪ |
**Synopsis:** The fibers are the βη-normal-form classes — and on λ→ observable (contextual) equivalence is decidable and coincides with βη-equality, so the fiber structure is the decidable term model.

**Source:** specialized from `Fiber` (R0.1.D2) (total here — SN), `CNF=CR` (R1.12.T2); decidability of βη on λ→ (Statman [1979]).

`M ≃_λτ N :⟺ CNF_λτ(M) =_βη CNF_λτ(N)`, a total equivalence (SN + CR). βη-equality on λ→ is **decidable**
(Statman): the fibers are a decidable partition. The persistent fibers are empty (∞=∅). ∎

---

## λτ.4 — Horizons (derived)

### H_S, H_I, H_O (convergent only)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.4.T1 | `λτ-Horiz` | H_S, H_I, H_O | **Specialized** | ↪ |
**Synopsis:** H_S = ⊤ everywhere via the always-typable identity sibling; H_I = ⊤ exactly at LO-depth ≥ 2 (kernel d-uniformity); H_O marks depth 1. (Strategy-relative, like untyped λ.) Co-horizons are empty (∞ = ∅).

**Source:** `H_S` (R2.1.D1), `H_I` (R2.1.D2), `H_O` (R2.1.D4); `H_I-Dec` (R2.1.C1).

*Proof.* **H_S(M)=⊤:** with `y=π_λτ(M):A`, the sibling `T=(λz^{A→A}.y)(λx^A.x)` is well-typed (the
identity `λx^A.x` inhabits `A→A` for **every** `A`, so no base-type constant is needed), `π_λτ(T)=y`,
`T≠M`. **H_I via H_I-Dec:** `d≤1` ⟹ kernel mixes depth 0 (the NF) and 1 ⟹ H_I=⊥; `d=k≥2` ⟹ uniform
depth `k` ⟹ H_I=⊤. **H_O:** `d=1`. (The depth grading is strategy-relative — cf. untyped λ, Λ.4.R1.) ∎

---

## λτ.5 — Classifications (derived)

### Six-Class Occupancy (E/B/C; NWF empty)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.5.T1 | `λτ-6Class` | | **Specialized** | ↪ |
**Synopsis:** λ→ occupies WF classes E (β-NF), B (depth 1), C (depth ≥ 2); A, D, F empty. All NWF classes are empty (∞ = ∅). Class E contains *only* β-normal forms — no self-reproducers (Ω untypable).

**Source:** `6-Part` (R2.2.T1), `F=∅` (R2.2.T2); NWF six-class R5 (empty here).

| term | d_λτ | Fix | H_S | H_I | class |
|:---|:---:|:---:|:---:|:---:|:---:|
| β-NF | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth 1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth ≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

H_S=⊤ empties A,D; F=∅; H_I by λτ.4.T1. The entire NWF six-class is empty (pure-WF). ∎

---

## λτ.6 — Abstractions (derived)

### Canonical Form (total, decidable); SC/orbit types empty
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.6.T1 | `λτ-Abs` | CNF_λτ | **Specialized** | ↪ |
**Synopsis:** The canonical form is the unique β-normal form, total on all of λ→ (SN) and decidable (Statman). There is no persistent abstraction: CNF∞, the scope conditions, and the orbit types are all empty (∞ = ∅) — recorded, not omitted.

**Source:** `CFix-NM` (R1.11.D1) + `CNF-Uniq` (R1.11.T2); persistent layer R2.3/R5 (empty here).

`CNF_λτ(M) := π_λτ^{d_λτ(M)}(M)`, total (SN) and unique (CR), the βη-normal form. **Persistent layer:**
`CNF∞_λτ`, `SC-1..4`, and the AP/EP/P orbit types are defined over `∞_λτ=∅`, hence empty — the pure-WF
signature. ∎

---

## λτ.7 — Observer & Analysis Layer (derived)

### Observer Triple
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | λτ.7.D1 | `λτ-Obs` | (PV_λτ, HC_λτ, AD_λτ) | **Specialized** | ↪ |
**Synopsis:** The observer reads a term by a discounted (decidable) reduction-length value, its six-class, and uniformly its β-normal form; discernibility is decidable βη-equality. The AOI hierarchy is empty (∞ = ∅).

**Source:** `PV/HC/AD-Obs` (R3.1.D2–4), `Disc-Obs` (R3.1.R3); AOI R5.1 (empty here).

```
PV_{λτ,c}(M):=c^{d_λτ(M)}   HC_λτ(M):=class∈{E,B,C}   AD_λτ(M):=β-NF
discernibility: decidable βη-equality (Statman)        AOI: empty (∞=∅)
```
The observer is **complete and decidable** for βη-equivalence — λ→'s special virtue over untyped λ. ∎

---

## λτ.8 — Objects (derived)

### Term Model
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | λτ.8.D1 | `λτ-Obj` | Q_λτ, Sem(λ→) | **Specialized** | ↪ |
**Synopsis:** The βη-NF classes become the objects — λ→'s term model. The standard denotational models are the full type hierarchy / Henkin models / cartesian closed categories; there is no persistent object layer (∞ = ∅).

**Source:** `Ab-Quot-28` (R6.5.D1), `Sem` (R2.3.D9); models Barendregt–Dekkers–Statman §3 (the full type frame, Henkin models).

`Q_λτ := 𝒰_λτ/≃_λτ` (the βη-NF classes); `Sem(λ→) = Q_λτ` (`Q∞ = ∅`). The objects are interpreted in any
cartesian closed category (the categorical semantics of λ→); the full type hierarchy over a base set is
the canonical set-theoretic model. ∎

---

## λτ.9 — Higher Substrate (derived)

### Reify(λ→) and the Pure-WF Reflector Base
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.9.T1 | `λτ-Reify` | Reify(λ→), Collapse(λ→) | **Under review** | ↪ |
**Synopsis:** The proposed reified carrier is the free semigroup `Q_λτ⁺` of nonempty words over βη-normal-form classes, and the selected finite-word projection is well-founded. Any reflector or unit interpretation is outside the established Reify–Collapse result and is not asserted here.

**Source:** `Reify-Def` (R6.5.D2), `FMA-WF` (legacy tag, R6.4.L1), `Collapse` (R6.1). The instance-level Reify domain and compatibility remain under review.

`Reify(λ→) = Q_λτ⁺` is the proposed finite-word carrier; `Collapse(λ→)` is discrete on `Q_λτ`. No unit map or adjunction follows from these definitions. Because the base is pure-WF, the word projection itself has finite depth. Claims that this is a reflector base or that it resolves a duality with untyped λ remain under audit. ∎

---

## λτ.10 — Closure (derived)

### λ→ ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.10.T1 | `λτ-Model` | | **Specialized** | ↪ |
By λτ.1.T1, λ→ is a CRPT instance with a consistent witnessed Pure-WF profile; by Mod-Corr the instances
are exactly the scope-aware models of `T_CRPT`. Hence **λ→ ⊧ T_CRPT**, the canonical pure-WF model.
**Source:** `Mod-Corr` (R4.3.T1) over `Σ_CRPT` (R4.3.D10). ∎

### λ→ as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.10.T2 | `λτ-Faithful` | Φ_λτ | **Novel** | ∅ |
**Synopsis:** The CRPT embedding of λ→ is faithful: Φ_λτ (identity on the carrier) is injective, structure-preserving, and structure-reflecting — the CRPT-derived constructs coincide with their classical λ→ counterparts, and the induced equivalences reflect exactly λ→'s native ones. CRPT founds nothing about λ→; it embeds it faithfully.

**Source:** `Inst-Emb` (R4.2.D4), `Iso-Sat` (R4.2.T7), Sameness `Fiber-Unif` (Rω.8.T3); the λ→ facts λτ.1–λτ.6.

*Novelty Note.* **Basis (credited):** `Inst-Emb` (R4.2.D4) + the derived structure λτ.1–λτ.6. **New:** the faithful-embedding theorem for λ→. **Why it does not follow:** `Inst-Emb` defines faithful embedding abstractly; that *this* embedding is faithful (and where iso) is proved from λ→'s theorems.

*Proof.* Φ_λτ is identity on `𝒰_λτ` (a bijection onto well-typed terms mod α) — **injective**.
**Structure-preserving (dictionary):** π-orbit = LO-β; `Fix`=NF (λτ.1.T3); `CNF`=βη-NF; `≃`=`≈`=βη-equality;
`↓`=𝒰_λτ, `∞`=∅; fibers = βη-NF classes — each a definitional identity or cited theorem, and λ→⊧T_CRPT
(λτ.10.T1), so Φ_λτ is a homomorphism. **Structure-reflecting (faithfulness):** distinct βη-NFs ⟹
distinct fibers (decidable βη, Statman); there is no persistent structure to lose. Hence Φ_λτ is a
**faithful embedding** (Sameness ↪); since `↓_λτ=𝒰_λτ`, it is in fact an **isomorphism** onto the
convergent (= whole) structure (`Iso-Sat` R4.2.T7) — λ→ is faithfully embedded *and saturated*. The
embedding family is the `(strategy × {β, βη})` variants (no persistent theories; aspect is
strategy-invariant since SN, only depth grading varies). ∎

### Instance Algebra and Self-Application (Obstructed)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | λτ.10.T3 | `λτ-Self` | | **Specialized** | ↪ |
**Synopsis:** λ→ embeds into untyped λ by type-erasure (a sub-instance: the SN, PA-FixNF-respecting fragment), and CL/BCK/BCI fragments are sub-instances. But λ→ has **no internal self-interpreter** — it is not Turing-complete (its representable first-order functions are the extended polynomials), so its Rω self-application is *external*, not internal. This is a genuine structural verdict, contrasting untyped λ's self-encoding.

**Source:** algebra R4.1/R4.2; `Inst-Emb` (R4.2.D4); self-application `Self-Model` (Rω.1.T1); expressivity Statman [1979], Schwichtenberg [1976], Barendregt–Dekkers–Statman §1–2.

**Type-erasure:** `ε: λ→ → Λ` is an injective-on-classes CRPT homomorphism onto the SN fragment of
untyped λ (every λ→ term erases to an SN untyped term) — so λ→ is a sub-instance of [untyped λ](../computational/CRPT_INST_LAMBDA.md).
**Self-application obstructed:** a uniform self-interpreter needs a single type for all codes and an eval
returning each term at its own type — i.e. `∀A. Code_A → A` — which simple types lack; concretely λ→'s
representable functions are too weak (extended polynomials). So no internal `E` exists; the Rω self-tower
is external (λ→ is studied within a richer metatheory). *Contrast:* untyped λ self-applies (Λ.10.T3);
more expressive total systems (System Fω) regain self-interpretation — λ→ is below that threshold. ∎

---

## λτ — Model-Profile Coverage (audit map)

| § | dimension | D/d | λ→ realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_λτ, →_σ, 𝒯, LA | **D** | well-typed terms; π_λτ=LO-β; **d_λτ total & decidable**; 𝒯_disc; ≈=≃=βη |
| 1 | axiom profile | **D** | **Pure-WF**; 9 PA-\* proved; **PA-FixNF holds (fork collapses, Ω untypable)** |
| 2 | aspect × mode | d | ↓ = all, ∞ = ∅; recurrence only |
| 3 | fibers | d | βη-NF classes; **decidable** term model |
| 4 | horizons | d | H_S=⊤; H_I=⊤⟺d≥2; co-horizons empty |
| 5 | classifications | d | WF E/B/C; **all NWF empty** |
| 6 | abstractions + SC + types | d | CNF=βη-NF (total, decidable); SC/orbit types empty |
| 7 | observer + AOI | d | (PV,HC,AD), decidable; AOI empty |
| 8 | objects | d | term model / CCC / Henkin models; Q∞ empty |
| 9 | higher substrate | d | Reify(λ→)=Q_λτ⁺; free truncation adjunction core (full instance integration under review) |
| 10 | closure | d | λ→ ⊧ T_CRPT; **faithful embedding Φ_λτ (iso/saturated)**; type-erasure sub-instance; **self-application obstructed** |

**Summary.** The defining data `(𝒰_λτ, π_λτ=LO-β, d_λτ total+decidable, →_σ, 𝒯_disc, LA_λτ)` makes λ→ a
**Pure-WF** CRPT instance; the universal machinery yields its faithful structure — the convergent
six-class E/B/C with the entire persistent half **provably empty**, the decidable βη-NF fibers and term
model, and the proposed finite-word reification over βη-normal-form classes (under audit). The load-bearing result is the **faithful embedding** Φ_λτ (λτ.10.T2),
here a *saturated isomorphism* onto the (whole) convergent structure. The two sharp contrasts with
untyped λ: the **PA-FixNF fork collapses** (Ω untypable ⟹ Fix=NF, no choice), and λ→ is **decidable but
not self-interpreting** (Rω external). CRPT makes no foundational claim about λ→ — only this faithful
embedding.
