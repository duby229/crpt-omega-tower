> **Reification Fractal Port** | Projection System realization
>
> This file documents a domain-specific projection system realization.
> See RF_Conventions.md for the complete naming conventions.

---

# CRPT ω-Tower — Instance: Untyped λ-Calculus (Λ)

**Instance tag:** `Λ` · **Category:** computational · **Profiled against** [`CRPT_MODEL_PROFILE.md`](../CRPT_MODEL_PROFILE.md).

This is a **model specification** for the CRPT ω-Tower: untyped λ-calculus described in CRPT's
language, in the abstract format of the tower itself and engine-neutral, so any engine can implement
it. It has two parts. **§Λ.0–Λ.1 are the defining data** — the universe, the one-step projection, the
convergence datum, the structural relation, the topology, the local axioms, and the axiom profile they
satisfy — the implementable core a model must supply. **§Λ.2–Λ.10 are the derived structure** — fibers,
horizons, classifications, abstractions, objects, the higher substrate, and closure — which are the
*universal CRPT machinery applied to the defining data*, reported here as the faithful embedding
of λ-calculus. The genesis is the recursive-projection chain:

> projection → fibers → horizons → classifications → abstractions → objects → substrate of a higher
> level → (recurse).

λ-calculus supplies the subject (β-reduction, solvability, Böhm trees, the λ-theories, the canonical
models); CRPT supplies the lens that names and organizes it. References: Church–Rosser [1936],
Curry–Feys [1958], Böhm [1968], Wadsworth [1976], Hyland [1976], Barendregt [1984] (§§2,8,10,11,13,16,19),
Lévy [1978], Longo [1983], Abramsky–Ong [1993], Mogensen [1992].

---

## Λ.0 — Defining Data (the model's own input)

*Purpose.* The data an implementation supplies to realize Λ as a projection system: the universe, the
one-step projection, the convergence datum, the structural relation, the topology, and the
instance-local axioms. Everything in §Λ.1–Λ.10 is determined from these by the universal machinery.

### λ Universe
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.0.D1 | `Λ-U` | 𝒰_Λ | **Specialized** | ↪ |
**Synopsis:** The universe is the set of λ-terms modulo α-equivalence: variables, abstractions, and applications, with bound-variable renaming identified.

**Source:** Barendregt [1984] §2; specialized from the universe `𝒰` of `Sub` (R1.1.D1).

*Specialization Note.* **Basis:** the universe slot of `Sub` (R1.1.D1). **Instantiation:** `𝒰 ↦ Λ/≡_α`. **Faithful:** these are exactly the terms of the untyped λ-calculus; α-equivalence is the identity condition `IC_Λ` (Λ.0.D5).

```
Λ ::= x | (λx.M) | (M N)                𝒰_Λ := Λ/≡_α
substitution M[x:=N] capture-avoiding (Barendregt 2.1.15);  FV(M) the free variables
```

### The One-Step Projection π_Λ
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.0.D2 | `Λ-π` | π_Λ, →_β, NF | **Specialized** | ↪ |
**Synopsis:** The projection is one leftmost-outermost β-step: contract the redex whose λ stands textually leftmost (the leftmost of the outermost redexes); fix normal forms. This single, total, deterministic operation is the model's core; its iteration is the recursive projection.

**Source:** Barendregt [1984] §8.3, §13.2 (head and leftmost reduction); specialized from the projection operator `ρ_M` (R1.8.D1) / the universal `π` of `ProjSys` (R0.1.D1).

*Specialization Note.* **Basis:** `ρ_M` (R1.8.D1), conditions C1–C3. **Instantiation:** `π_Λ` = the leftmost-outermost β-contraction. **Faithful:** normal-order reduction is λ-calculus's canonical normalising strategy.

```
β-redex (λx.P)Q ;  contractum P[x:=Q]
M →_β N  :⟺ N contracts one β-redex of M                              (the reduction relation →_ρ)
NF(→_β)  := { M | M has no β-redex }
LO redex of M∉NF := the redex with no redex to its left or properly containing it (unique)
π_Λ(M)   := contractum of M at its LO redex (M∉NF) ;  π_Λ(M):=M (M∈NF)
head reduction →_h := contract the head redex  (the persistent engine; reveals the HNF / Böhm node)
```
**C1–C3 (it is a projection operator).** C1: `M∉NF ⟹ M →_β π_Λ(M)` genuine, `M∈NF ⟹` fixed/terminal
(for a self-reproducer Ω, `Ω→_β Ω` is genuine, so C1 holds via its first disjunct — Λ.1.T3). C2: π_Λ(M)
is a β-reduct and Böhm-tree equality is β-invariant (Λ.3.T2), so π_Λ preserves ≈_Λ. C3: fixes NF.
Single-valued (LO redex unique).

### The Convergence Datum d_Λ (partial)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.0.D3 | `Λ-d` | d_Λ, Fix(π_Λ) | **Specialized** | ↪ |
**Synopsis:** The convergence datum of a term is the least number of projection steps to a fixpoint, or undefined when no fixpoint is ever reached. It is supplied as part of the model (it cannot be decided by blind iteration on the infinite universe), and it is exactly what makes the canonical form exist on the convergent elements.

**Source:** specialized from the orbit-termination datum of `ProjSys` (R0.1.D1) and the rank function `d_M` (R1.10.D2).

*Specialization Note.* **Basis:** the projection-depth datum of `ProjSys` (R0.1.D1). **Instantiation:** `d_Λ(M)` = number of leftmost-outermost steps from `M` to its β-normal form. **Faithful & honest:** `d_Λ` is a **partial** function — defined exactly on the weakly-normalising terms — and is **not** decidable (membership is the halting problem for λ); the model supplies it as a characterization, computable on finite fragments, exactly as the universal datum is `Option`-valued.

```
Fix(π_Λ) := { M | π_Λ(M) = M }                          (⊇ NF; = NF iff PA-FixNF, Λ.1.T3)
d_Λ(M)   := min{ n | π_Λ^n(M) ∈ Fix(π_Λ) }   (∈ ℕ on Conv_Λ; undefined on Pers_Λ)
```

### Structural Relation and Topology
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.0.D4 | `Λ-σT` | →_σ, 𝒯_BT, obs | **Specialized** | ↪ |
**Synopsis:** The structural relation is the compatible subterm/context closure (it contains β); the topology is the Böhm-tree prefix topology (Hausdorff); the observation a term emits is its head node when it is solvable, else ⊥.

**Source:** Barendregt [1984] §10 (Böhm trees), §8 (solvability); specialized from the `→_σ`, `𝒯` slots of `Sub` (R1.1.D1) and the observation labelling `Obs-Lab` (R1.1.D8).

```
M →_σ N := M →_β N ∨ N a one-hole-context / subterm neighbour of M           (→_β ⊆ →_σ)
𝒯_BT    := prefix topology on Böhm trees; basic opens fix a finite prefix; Hausdorff (TopSep)
obs(M)  := the head node (λx⃗.y, arity k) if M solvable (has a HNF λx⃗.yM⃗), else ⊥   (§8.3)
```

### Local Axioms and the Bisimilarity/Observable Equivalence Choice
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.0.D5 | `Λ-LA` | LA_Λ, IC_Λ, (≈_Λ, ≃_Λ) | **Specialized** | ↪ |
**Synopsis:** The instance-local data: the β-rule (which defines →_β), α-equivalence as the identity condition, the optional η-rule, and the selection of the bisimilarity and observable equivalence from the λ-theory lattice.

**Source:** specialized from `LA_M` (R1.5.D2), identity condition `IC_M-LA_M` (R1.5.R4).

*Specialization Note.* **Basis:** `LA_M` (R1.5.D2). **Instantiation:** `LA_Λ = { β-rule ; IC_Λ : ≡_α }`; the native equivalences are `≈_Λ = ` Böhm-tree equality `𝓑` and `≃_Λ =` contextual equivalence `𝓗*`, with `𝓑 ⊆ 𝓗*` (Λ.3.T2). **Faithful:** these are λ-calculus's own commitments and its standard observational theory.

```
β : (λx.P)Q →_β P[x:=Q]      IC_Λ : M ≡_α N ⟹ M=N      optional η : λx.Mx →_η M (x∉FV M)
native bisimilarity ≈_Λ := Böhm-tree equality 𝓑 ;  observable equivalence ≃_Λ := 𝓗*  (𝓑 ⊆ 𝓗*)
```

> **Implementable core (summary of §Λ.0).** A model realizes Λ by supplying `(𝒰_Λ, π_Λ, d_Λ, →_σ, 𝒯_BT,
> obs, LA_Λ)`. From these the universal machinery derives §Λ.2–Λ.10. On the **finite/decidable** scope
> these are exact computations; the **infinite** tier (full d_Λ, PA-WN_top, Böhm-tree limits) is the
> topological extension. The undecidability of d_Λ (and of solvability, Böhm-tree equality) is a
> faithful fact of λ-calculus, recorded — not a defect of the spec.

---

## Λ.1 — Axiom Profile (what the defining data satisfies)

*Purpose.* The nine PA-* axioms verified against the defining data, with scopes — λ's profile. This is
where the defining data is certified a projection system, and the profile type and the Ω fork are fixed.

### λ Axiom Profile
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.1.T1 | `Λ-Profile` | Profile(Λ) | **Specialized** | ↪ |
**Synopsis:** λ is a Native-Stratified (Mixed) projection system: both aspects inhabited, the seven core axioms hold, PA-FixNF is the Ω fork (Λ.1.T3). Each axiom names a theorem of λ-calculus.

**Source:** specialized from `Ax-Profile` (R1.5.D3) with scopes `Ax-Scope` (R1.5.D1); criterion `CRPT-Inst` (R1.5.D4); profile types in [DEFINITIONS_INDEX Part IV](../../CRPT_OMEGA_TOWER_DEFINITIONS_INDEX.md).

| axiom | scope | λ-calculus theorem | proof |
|:---|:---|:---|:---|
| PA-WN | Scoped(↓_Λ) | leftmost reduction normalises (Standardisation) | Λ.1.T2 |
| PA-Conf | Global | Church–Rosser | Λ.1.T3a |
| PA-FixNF | **fork** | Ω is a non-NF fixpoint | Λ.1.T3 |
| PA-NWF | Global | non-normalising terms exist (Ω, M₃) | Λ.1.T2 |
| PA-CoInd | SOL-thm / LA | νF = ∞_Λ (Knaster–Tarski on 𝒫(Λ)) | Λ.1.T2 |
| PA-Prod | Global | solvable terms emit a head node, unsolvables emit ⊥ | Λ.1.T2 |
| PA-Bisim | Global | Böhm-tree equality 𝓑 is a congruence, 𝓑 ⊆ 𝓗* | Λ.3.T2 |
| PA-Reach | Global | Böhm Approximation: the head-trace converges to BT(M) | Λ.6.T2 |
| PA-WN_top | Global | 𝒯_BT Hausdorff; Böhm-tree limits unique | Λ.0.D4 |

**Profile type = Native-Stratified (Mixed).** Lattice position (`⊑`,`⪯`,`Ax-Lat`, Alg.4): refines its
strongly-normalising sub-instances (STLC, CL fragments), refined by βη/sensible extensions.
**CRPT-Inst:** `𝒰_Λ ≠ ∅`; profile consistent + witnessed (`I ∈ ↓_Λ`, `Ω ∈ ∞_Λ`). ∎

### Core Convergent/Persistent Theorems (PA-WN, PA-NWF, PA-CoInd, PA-Prod)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.1.T2 | `Λ-WN-NWF` | | **Specialized** | ↪ |
**Synopsis:** Leftmost reduction normalises (so d_Λ is total on ↓_Λ); non-normalising terms exist (Ω, M₃, both unsolvable); the persistent aspect is a greatest fixpoint; productivity is solvability.

**Source:** specialized from PA-WN (R1.2.Ax1), PA-NWF (R1.2.Ax4), PA-CoInd (R1.2.Ax5), PA-Prod (R1.2.Ax6); Standardisation Barendregt 11.4.7/13.2.2; solvability 8.3.14; Wadsworth [1976].

*Proof.* **PA-WN:** Standardisation ⟹ leftmost reduction is normalising; if `M` has a β-NF, the orbit
reaches it, so `d_Λ` is defined and finite on ↓_Λ. **PA-NWF:** `Ω=δδ` (`δ=λx.xx`) head-reduces to
itself forever — unsolvable, `BT(Ω)=⊥`; `M₃=ω₃ω₃` (`ω₃=λx.x(xx)`) head-reduces `M₃→_h ω₃M₃→_h
M₃(M₃M₃)→_h…`, never reaching a head variable — also unsolvable, `BT(M₃)=⊥` (its *term* grows, it
produces *no* head structure). Neither has a β-NF, so `∞_Λ ≠ ∅`. **PA-CoInd:** `F(S)={M|π_Λ(M)∈S}∖Fix`
is monotone on `(𝒫(Λ),⊆)`; `νF=∞_Λ` (Knaster–Tarski; SOL-theorem from PA-NWF, else an LA_Λ schema).
**PA-Prod:** `M` solvable ⟺ has a HNF ⟺ `∃C[]. C[M]=_β I` (8.3.14); solvable `M∉NF` emit a head node
under head reduction, unsolvables emit `⊥` (`BT=⊥`); productivity holds in the Böhm-tree sense. ∎

#### Church–Rosser (PA-Conf)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.1.T3a | `Λ-CR` | | **Imported** | ≅ |
**Synopsis:** β-reduction is confluent (Tait–Martin-Löf parallel-reduction diamond); normal forms are unique. This is the λ-calculus theorem CRPT names PA-Conf.

**Source:** PA-Conf (R1.2.Ax2); Church–Rosser [1936], Takahashi [1995].

*Proof.* Parallel reduction `⇒`: `x⇒x`; `λx.P⇒λx.P'` if `P⇒P'`; `PQ⇒P'Q'` if `P⇒P',Q⇒Q'`;
`(λx.P)Q⇒P'[x:=Q']` if `P⇒P',Q⇒Q'`. Then `→_β⊆⇒⊆↠_β`, so `↠_β=⇒*`. Substitution lemma:
`P⇒P',Q⇒Q'⟹P[x:=Q]⇒P'[x:=Q']` (induction on `P`). Diamond for `⇒` (induction on `M`; redex case closes
via the substitution lemma) ⟹ `⇒*=↠_β` confluent ⟹ unique β-NFs. ∎

### The Self-Reproducers and the PA-FixNF Fork
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.1.T3 | `Λ-Fork` | Fix(π_Λ); Λ_lab, Λ_raw | **Novel** | ∅ |
**Synopsis:** Ω = (λx.xx)(λx.xx) reduces to itself: a projection-fixpoint outside NF. Raw β (PA-FixNF absent) makes Ω a convergent self-fixpoint; Lévy-labelled β (PA-FixNF present) makes it persistent. Both are valid models; they differ only on the self-reproducers, which are exactly the unsolvable ⊥-terms reached as raw cycles.

**Source:** the profiled meaning of a fixpoint `Fix-Profiled` (R1.8.R7) + PA-FixNF (R1.2.Ax3); labelling Lévy [1978].

*Novelty Note.* **Basis (credited):** `Fix-Profiled` (R1.8.R7); the existence of λ-terms with `π_Λ(M)=M∉NF`. **New:** the explicit two-model fork resolving "is Ω a fixpoint or non-terminating" as a CRPT profile choice, realized both ways. **Why it does not follow:** the basis fixes the profiled reading abstractly; that untyped λ realizes both sides, and via which device, is the contribution.

`Fix(π_Λ) ⊇ NF` always. **Λ_raw** (PA-FixNF ∉ Profile): `Ω=δδ →_β δδ =Ω`, `π_Λ(Ω)=Ω∉NF`: PA-FixNF
fails, `Ω∈Conv_Λ` (`d_Λ(Ω)=0`). **Λ_lab** (PA-FixNF ∈ Profile): Lévy labels strictly increase per
contraction, so `Ω⁰→Ω¹→⋯` never repeats — `Ω∈Pers_Λ`, `Fix=NF`, PA-FixNF holds. **Λ_lab is primary**
(it matches `BT(Ω)=⊥`, "Ω non-terminating"). ∎

### Aspect Partition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.1.T4 | `Λ-Asp` | ↓_Λ, ∞_Λ | **Specialized** | ↪ |
**Synopsis:** The convergent aspect is the weakly-normalising terms (where d_Λ is defined); the persistent aspect is the rest. λ is Mixed.

**Source:** specialized from `Asp-Strat` (R1.9.D3).

`Conv_Λ = { M | d_Λ(M) defined } =` weakly-normalising terms; `Pers_Λ = 𝒰_Λ ∖ Conv_Λ`. Witnesses
`I∈↓_Λ`, `Ω,M₃∈∞_Λ`. Refined by solvability in Λ.2. ∎

---

## Λ.2 — Aspect × Mode (derived) — *projection → aspects*

*Purpose.* The two orthogonal axes the projection induces: the aspect (orbit-fate, refined by λ's
solvability) and the mode (reach mechanism).

### Aspect Partition Refined by Solvability
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.2.T1 | `Λ-Asp3` | ↓_Λ, ∞_Λ^sol, ∞_Λ^⊥ | **Specialized** | ↪ |
**Synopsis:** λ's solvability refines the persistent aspect into solvable-non-normalising terms (a non-⊥ infinite Böhm tree) and unsolvable terms (Böhm tree ⊥) — the structurally correct three-way partition.

**Source:** specialized from `Asp-Strat` (R1.9.D3); solvability Barendregt §8, Böhm trees §10.

```
↓_Λ      = weakly-normalising         BT finite (the β-NF)        e.g. I, c_n=λfx.fⁿx
∞_Λ^sol  = solvable, non-normalising   BT infinite, ≠ ⊥           e.g. λg.Y(λm.g m) = λg.g(g(g…))
∞_Λ^⊥    = unsolvable                  BT = ⊥                      e.g. Ω, M₃, Y K
```
*Proof.* By the Böhm-tree characterisation: `M∈↓_Λ ⟺ BT(M)` finite; among non-normalising terms,
solvable ⟺ `BT(M)≠⊥` (a head node, §8,§10), else `BT(M)=⊥`. Strata nonempty (witnesses; unsolvability
of `Ω,M₃,YK` by head-reduction non-termination without a head variable). ∎

### Modes on Each Aspect
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.2.T2 | `Λ-Mode` | recurrence, convergence | **Specialized** | ↪ |
**Synopsis:** On ↓_Λ the canonical object is reached by recurrence (LO termination at the β-NF). On ∞_Λ it is reached by convergence always (the Böhm tree is the 𝒯_BT-limit of head reduction) and by recurrence where the Böhm tree is regular. Mode is orthogonal to aspect.

**Source:** specialized from `Mode` (R1.4.D1), coverage `Mode-Comp` (R1.4.T1).

- **↓_Λ:** recurrence (PA-WN); convergence degenerate. - **∞_Λ:** convergence everywhere
  (`lim_n π_Λ^n(M)=BT(M)` in 𝒯_BT, Λ.6.T2); recurrence on regular-Böhm-tree (SC-4) terms; composite
  otherwise (`Reach-Decomp` R1.3.T4). Aspect ≠ mode. ∎

---

## Λ.3 — Fibers (derived) — *projection creates fibers*

*Purpose.* The projection's indiscernibility classes, and λ's spectrum of them (the λ-theories).

### Convergent Fibers; NFC Richness; Böhm Separability
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.3.T1 | `Λ-Fiber` | ≃-fibers, NFC | **Specialized** | ↪ |
**Synopsis:** On ↓_Λ the fibers are the β-NF classes — countably infinitely many — and distinct βη-normal forms are separable (Böhm's theorem). The convergent fiber structure is maximally fine.

**Source:** specialized from `Fiber` (R0.1.D2) (a PER reflexive on Conv) and the Church–Rosser quotient `CNF=CR` (R1.12.T2); separability Barendregt 10.4.2.

*Proof.* The fiber of `M∈↓_Λ` is `{N | CNF_Λ(N)=_α CNF_Λ(M)}`, well-defined by CR (Λ.1.T3a). The
`c_n=λfx.fⁿx` are pairwise-distinct β-NFs ⟹ countably-infinite NFC classes. Separability: distinct
βη-NFs `M≠N` admit `C[]` with `C[M]=_β I`, `C[N]=_β K` (10.4.2). ∎

### Persistent Fibers; the λ-Theory Lattice (PA-Bisim)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.3.T2 | `Λ-Bisim` | ≈_Λ=𝓑 ⊆ ≃_Λ=𝓗* | **Specialized** | ↪ |
**Synopsis:** The native bisimilarity is Böhm-tree equality 𝓑 (a congruence, β-invariant); the observable equivalence is the maximal sensible theory 𝓗* (contextual equivalence); 𝓑 ⊆ 𝓗*, so PA-Bisim (≈ ⊆ ≃) holds. The λ-theory lattice λβ ⊊ λβη ⊊ 𝓗 ⊊ 𝓑 ⊊ 𝓗* gives the spectrum of admissible fibers; the lazy regime would use Lévy–Longo trees (applicative bisimilarity) instead.

**Source:** PA-Bisim (R1.3.Ax1); Böhm/Lévy–Longo trees, sensible theories Barendregt §10,16,19; `Th(D∞)=𝓗*` Hyland [1976]/Wadsworth [1976]; applicative bisimilarity Abramsky–Ong [1993].

*Proof.* `M ≈_Λ N :⟺ BT(M)=BT(N)`. (i) β-invariant (10.1.6) ⟹ π_Λ-equivariant. (ii) congruence (the
Böhm-tree model is a λ-model, §18.3). (iii) `𝓑 ⊆ 𝓗*`: Böhm-tree-equal terms are contextually equal,
and 𝓗* additionally equates trees agreeing up to infinite η (16.2). Hence `≈_Λ=𝓑 ⊆ 𝓗*=≃_Λ` — PA-Bisim
holds, non-vacuously. On ↓_Λ all collapse to "same βη-NF" (separability). ∎

---

## Λ.4 — Horizons (derived) — *fibers create horizons*

*Purpose.* The horizon predicates the kernel structure produces. (This is the CRPT horizon
stratification of λ by reduction depth — a re-coordinatization, stated as such, not a deep λ notion.)

### H_S, H_I, H_O; Co-Horizons
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.4.T1 | `Λ-Horiz` | H_S,H_I,H_O; H_S*,H_I*,H_O* | **Specialized** | ↪ |
**Synopsis:** On ↓_Λ: H_S = ⊤ everywhere (identity sibling); H_I = ⊤ exactly at LO-derivation depth ≥ 2 (kernel d-uniformity); H_O marks depth 1. On ∞_Λ the co-horizons track the Böhm-tree period.

**Source:** specialized from `H_S` (Hor.1.D1), `H_I` (Hor.1.D2), `H_O` (Hor.1.D4); decided by `H_I-Dec` (Hor.1.C1); co-horizons Pers.

*Proof.* **H_S(M)=⊤** (`M∈↓_Λ`): with `y=π_Λ(M)`, fresh `z`, `T=(λz.y)I` has LO redex the outer
application and `π_Λ(T)=y=π_Λ(M)`, `T≠M`. **H_I** (`H_I(M)=⊤ ⟺ ker(π_Λ,π_Λ(M))` is d_Λ-uniform): `d≤1`
⟹ image a β-NF whose kernel mixes depth 0 (the NF) and 1 ⟹ H_I=⊥; `d=k≥2` ⟹ image non-normal, all
preimages depth `k` ⟹ H_I=⊤. **H_O:** `d_Λ=1`. **Co-horizons:** `H_O*(M)=⊤ ⟺ CPD(M)=1`. ∎

### Strategy-Dependence of the Horizon Depth (what is canonical vs presentation)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Λ.4.R1 | `Λ-Horiz-StratDep` | | **Novel** | ∅ |
**Synopsis:** The horizon **depth** d_Λ — and with it the B/C split of the convergent six-class — counts leftmost-outermost steps, so it depends on the choice of projection strategy; the semantically meaningful structure (canonical form, fibers, aspects, solvability, Böhm trees) does not. The horizon stratification is therefore a *presentation* relative to the chosen projection, not a strategy-invariant of λ-calculus.

**Source:** CRPT; from the projection-strategy choice `Λ-π` (Λ.0.D2) + Church–Rosser (Λ.1.T3a).

*Novelty Note.* **Basis (credited):** `Λ-π` (Λ.0.D2), Church–Rosser. **New:** the precise split — *what* in the λ embedding is strategy-invariant and *what* is strategy-relative. **Why it does not follow:** the basis fixes one strategy; isolating which derived structure survives a change of strategy is the contribution.

- **Strategy-invariant** (independent of the normalising strategy): convergence membership ↓_Λ / ∞_Λ
  (weak normalisation is a property of the *term*, not the strategy), the canonical form CNF_Λ = the
  β-NF (Church–Rosser), the fibers ≃_Λ, solvability, the Böhm tree, CNF∞_Λ, ≈_Λ = 𝓑. These are the
  semantically meaningful constructs.
- **Strategy-relative:** the derivation height `d_Λ` (an LO step-count) and hence `H_O`/the **B vs C**
  assignment of a non-NF term. Witness: `M = (λx.y)((λw.w)z)` has LO-depth 1 (LO discards the argument
  in one step ⟹ class **B**), but innermost-depth 2 (reduce `(λw.w)z` first ⟹ class **C**) — yet its
  β-NF is `y` either way. Class **E** (β-NF, depth 0) and the A/D/F-emptiness are invariant; only the
  depth-graded B/C split moves.

Consequently the λ embedding is **canonical at the level of fibers/aspects/canonical-forms/Böhm
trees** and **strategy-relative only in the depth-graded horizon presentation** — exactly the sense in
which Λ is a *faithful embedding relative to the chosen projection* ([`Λ-Faithful` (Λ.10.T2)](#λ-calculus-as-a-faithful-embedding)).

---

## Λ.5 — Classifications (derived) — *horizons create classifications*

*Purpose.* The twelve-class occupancy of λ.

### Twelve-Class Occupancy
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.5.T1 | `Λ-12Class` | | **Specialized** | ↪ |
**Synopsis:** WF: E (β-NF), B (depth 1), C (depth ≥ 2); A, D, F empty. NWF (by Böhm-tree period CPD): CPD 1 (unsolvable ⊥-terms and regular period-1 spines) ⟹ F\*; CPD ≥ 2 ⟹ C\*; non-regular (Type AP) carry only the Tier-1 orbit trace; A\*,B\*,D\*,E\* empty. In Λ_raw the self-reproducers fall in WF class E instead.

**Source:** specialized from `6-Part` (Hor.2.T1) (classes by Q1=Fix, H_S, H_I), `F=∅` (Hor.2.T2); NWF six-class Pers.

| term | d_Λ | Fix | H_S | H_I | class |
|:---|:---:|:---:|:---:|:---:|:---:|
| β-NF | 0 | ⊤ | ⊤ | ⊥ | **E** |
| depth 1 | 1 | ⊥ | ⊤ | ⊥ | **B** |
| depth ≥2 | ≥2 | ⊥ | ⊤ | ⊤ | **C** |

*Proof.* H_S=⊤ empties A,D (Λ.4.T1); F=∅ (a fixpoint's kernel mixes depth 0 and 1); H_I as tabulated.
**NWF:** CPD computed from the Böhm-tree period (Λ.6); A\*/B\* empty (co-siblings exist, share CPD),
D\*/E\* empty (would need CPD 1 with H_S\*=⊥ or H_I\*=⊥). ∎

---

## Λ.6 — Abstractions (derived) — *classifications create abstractions*

*Purpose.* The canonical representatives — β-NF on ↓, Böhm tree on ∞ — the scope conditions, and the
orbit types.

### Canonical Forms and Ranks
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.6.T1 | `Λ-Abs` | CNF_Λ, CNF∞_Λ, n_Λ | **Specialized** | ↪ |
**Synopsis:** The convergent abstraction is the unique β-NF (total on ↓_Λ by PA-WN, unique by CR); the persistent abstraction is the Böhm tree (the 𝒯_BT-limit of head reduction). The convergent rank is d_Λ; the persistent rank is the depth to the recurrent Böhm-tree cycle.

**Source:** specialized from `CFix-NM` (R1.11.D1) + `CNF-Uniq` (R1.11.T2); `CNF∞-Def` (Hor.3.D6); ranks `d_M` (R1.10.D2), `n-Reach` (Hor.3.D10); duality `WF-NWF-Dual` (Hor.3.T9).

```
CNF_Λ(M)  := π_Λ^{d_Λ(M)}(M) = the β-NF     (M∈↓_Λ; total, unique)
CNF∞_Λ(M) := BT(M) = lim_n π_Λ^n(M) ∈ 𝒯_BT  (M∈∞_Λ; total by PA-WN_top)
n_Λ(M)    := depth to the recurrent Böhm-tree cycle (∞_Λ)
```

### Böhm Approximation (PA-Reach), Scope Conditions, Orbit Types
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.6.T2 | `Λ-SC` | BT-limit; SC-1..4; AP/EP/P | **Specialized** | ↪ |
**Synopsis:** Head reduction reveals the Böhm tree level by level; its limit is BT(M) (Böhm Approximation Theorem) — this is PA-Reach. SC-4 holds for M iff BT(M) is regular. The orbit types partition ∞_Λ by Böhm-tree shape, with corrected witnesses.

**Source:** specialized from PA-Reach (R1.3.Ax2); `SC-1..4` (Hor.3.D2–D5); orbit types `OTC` (Pers.2.D1); Böhm Approximation Barendregt 10.1.

*Proof / classification.* The observation trace `OT(M)=(obs(π_Λ^n(M)))_n` reveals successive Böhm-tree
nodes; by the Approximation Theorem `BT(M)=lim_n π_Λ^n(M)` in 𝒯_BT (PA-Reach, convergence mode).
**SC-4(M) ⟺ BT(M) regular** (finitely many distinct subtrees); **SC-1(M) ⟺** the trace is eventually
class-constant; SC-2/3 add signature/valuation periodicity. **Orbit types:**

| type | Böhm tree | witness |
|:---|:---|:---|
| **P** (SC-1, CPD 1) | ⊥, or regular period-1 spine | `Ω`, `M₃`, `Y K` (all **⊥**); `λg.g(g(g…))` |
| **EP** (SC-4, CPD ≥ 2) | regular, period ≥ 2 | a Böhm spine alternating two head nodes |
| **AP** (non-SC-4) | **non-regular** | a solvable term whose Böhm tree encodes a non-eventually-periodic sequence (λ-definable) |

**Correction recorded:** `Ω, M₃, Y K` are **unsolvable** (`BT=⊥`, regular ⟹ SC-4, **Type P**) — not
aperiodic. Term-size growth (M₃) is not Böhm-tree growth; Type AP requires a *solvable, non-regular*
Böhm tree. ∎

---

## Λ.7 — Observer & Analysis Layer (derived) — *the observable triple and AOI*

### Observer Triple; Discernibility; AOI as Böhm-Tree Symbolic Dynamics
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.7.D1 | `Λ-Obs` | (PV_Λ,HC_Λ,AD_Λ); OT,OS,OC | **Specialized** | ↪ |
**Synopsis:** The observer reads a term by a discounted reduction cost, its twelve-class, and its aspect canonical datum (β-NF or Böhm tree). Discernibility is contextual equivalence 𝓗* (βη-NF separability on ↓). The AOI hierarchy is the symbolic dynamics of the Böhm-tree construction.

**Source:** specialized from `PV/HC/AD-Obs` (Obs.1.D2–4), `Disc-Obs` (Obs.1.R3); `CPD` (Obs.5.D2); AOI `OT/OS/OC` (Pers.1.D1–3), `AOI-Mast` (Pers.1.T4).

```
PV_{Λ,c}(M):=c^{d_Λ(M)} (↓)   HC_Λ(M):=twelve-class   AD_Λ(M):=β-NF (↓) / BT(M) (∞)
OT(M)=revealed Böhm-node sequence   OS(M)=asymptotic node-class frequencies (SC-4)   OC(M)=Borel rank of {OT(M)}
discernibility: βη-NF on ↓ (Böhm separability); 𝓗* in general
```
For λ the AOI *is* the symbolic dynamics of the Böhm-tree construction: ⊥-terms have trivial traces
(Type P); regular trees eventually-periodic traces (EP); non-regular trees aperiodic traces of positive
Borel complexity (AP). ∎

---

## Λ.8 — Objects (derived) — *abstractions become objects*

### The Term Model and Böhm-Tree Model
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.8.D1 | `Λ-Obj` | Q_Λ, Q∞_Λ, Sem(Λ) | **Specialized** | ↪ |
**Synopsis:** The β-NF classes become term-model values; the Böhm-tree classes become the Böhm-tree model (the theory 𝓑); together they are λ's semantic domain. The reflexive Scott domains D∞ (with Th(D∞)=𝓗*) are a canonical object — recorded, not over-identified with the quotient.

**Source:** specialized from `Ab-Quot-28` (Geo.5.D1), `Q∞` (Hor.3.D8), `Sem` (Hor.3.D9); models Barendregt §18–19, Hyland [1976].

```
Q_Λ  := 𝒰_Λ/≃_Λ   (term-model values; on ↓ the βη-NF classes)
Q∞_Λ := ∞_Λ/≈_Λ   (Böhm-tree classes — the model of 𝓑)
Sem(Λ) := Q_Λ ⊔ Q∞_Λ
```
*Caveat (no over-claim):* `D∞ ≅ [D∞→D∞]` is Scott's inverse-limit reflexive domain, `Th(D∞)=𝓗*`
(Hyland–Wadsworth); it is *a* canonical object, **not** literally `Sem(Λ)`, and its relation to the
Reify-tower (Λ.9) is an analogy, stated as such. ∎

---

## Λ.9 — Higher Substrate (derived) — *objects become the substrate of a higher level*

### Reify(Λ), the Tower of Towers, Fractality
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.9.T1 | `Λ-Reify` | Reify(Λ), Collapse(Λ) | **Specialized** | ↪ |
**Synopsis:** λ's objects, as the alphabet of a free monoidal algebra with a length-reducing projection, form a pure-WF higher substrate; the chain recurses on it; iterating gives λ's tower of towers, with λ's Böhm-tree (σ-horizontal) infinity reappearing as the next level's vertical infinity.

**Source:** specialized from `Reify-Def` (Geo.5.D2), `FMA-WF` (Geo.4.L1), `Reify⊣Coll` (Geo.2.T4), `Tower-of-Towers` (Rω.4.T1), `Inf-Dual` (R1.9.T7), fractality `Twr-Fractal` (Geo.12.T2).

*Proof.* `Reify(Λ):=FMA(Q_Λ)` (length-reducing projection; well-founded, FMA-WF) is a pure-WF CRPT
instance; the chain runs on it. `Collapse(Λ)` = discrete on `Q_Λ`. Tower `Λ⟶Reify(Λ)⟶⋯`; by Inf-Dual
λ's unbounded Böhm-tree depth becomes the next level's vertical infinity. λ's self-similar Böhm trees
and self-encoding make the tail fractally self-similar (`Twr-Fractal`). *(The Scott `D∞` inverse limit
is an order-theoretic fixed point of an analogous reflexive ascent — noted as analogy, Λ.8.D1.)* ∎

---

## Λ.10 — Closure (derived) — *model, self-application, sameness*

### λ ⊧ T_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.10.T1 | `Λ-Model` | | **Specialized** | ↪ |
**Synopsis:** λ, as the Σ_CRPT-structure built from the defining data, satisfies its profile — a model of the CRPT theory. Here, and only here, λ is called a "model."

**Source:** specialized from `Mod-Corr` (Alg.3.T1) over `Σ_CRPT` (Alg.3.D10).

By Λ.1.T1, λ is a projection system with a consistent witnessed profile; by Mod-Corr the instances are
exactly the scope-aware models of `T_CRPT` (PA-FixNF in profile for Λ_lab, relativized out for Λ_raw).
Hence **λ ⊧ T_CRPT**. ∎

### λ-Calculus as a Faithful Embedding
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.10.T2 | `Λ-Faithful` | Φ_Λ | **Novel** | ∅ |
**Synopsis:** The central claim of this instance, and the only claim it makes about λ-calculus: the CRPT embedding of λ is **faithful**. The embedding map Φ_Λ (identity on the carrier) is an **injective**, **structure-preserving**, **structure-reflecting** embedding of the universal CRPT vocabulary into λ-calculus's native structure — the CRPT-derived constructs *coincide with* their classical λ counterparts, and the CRPT-induced equivalences reflect *exactly* λ's native ones. CRPT thereby asserts no foundation for λ; it asserts a faithful structural embedding, relative to the chosen projection.

**Source:** CRPT; instantiation-as-faithful-embedding `Inst-Emb` (Alg.2.D4), aspect-restricted saturation `Iso-Sat` (Alg.2.T7), Sameness schema `Fiber-Unif` (Rω.8.T3); the λ facts are Λ.1–Λ.6 (Church–Rosser, Standardisation, solvability, Böhm trees, separability).

*Novelty Note.* **Basis (credited):** `Inst-Emb` (Alg.2.D4) + the derived structure of Λ.1–Λ.6. **New:** the explicit faithful-embedding theorem for λ — the dictionary proved as equalities, with injectivity, preservation, and reflection — establishing that the CRPT lens neither invents nor loses λ-structure. **Why it does not follow:** `Inst-Emb` defines faithful embedding abstractly; that *this* embedding of λ is faithful (and exactly where it is an isomorphism) must be proved from λ-calculus's own theorems.

Let Φ_Λ be the embedding of the universal projection vocabulary into the λ structure, identity on
the carrier `𝒰_Λ = Λ/≡_α`. Φ_Λ is a **faithful embedding**, with the following dictionary holding as
identities:

| universal construct | λ realization (proved) |
|:---|:---|
| `π` / `ρ_M` orbit | the leftmost-outermost β-reduction sequence (Λ.0.D2) |
| `Fix` | NF (= Fix under PA-FixNF, Λ.1.T3) |
| `CNF` | the unique β-normal form (Λ.1.T2 WN + Λ.1.T3a CR) |
| `≃_M` (observable equiv.) | contextual equivalence 𝓗\*; on ↓ "same βη-NF" (Λ.3) |
| `≈` (bisimilarity) | Böhm-tree equality 𝓑 (Λ.3.T2) |
| aspects `↓ / ∞` | weakly-normalising / non-normalising terms (Λ.1.T4); refined by solvability (Λ.2.T1) |
| fibers `L_M` | β-NF classes (↓) / Böhm-tree classes (∞) (Λ.2,Λ.3) |
| `CNF∞` | the Böhm tree (Λ.6.T1) |
| PA-Prod | solvability (Λ.1.T2) |

*Proof.*
**(Injective.)** Φ_Λ is the identity on `𝒰_Λ = Λ/≡_α`, a bijection onto λ-terms mod α; and the
universal constructs `(ρ_M, Fix, ≃, ≈, ↓/∞, CNF, CNF∞, …)` map to pairwise-distinct operations/relations
on Λ (the dictionary entries are distinct). So Φ_Λ is injective.
**(Structure-preserving — "no CRPT artifact beyond λ".)** Each dictionary row is a definitional identity
or a cited λ-theorem (Λ.0–Λ.6): the CRPT-derived relation, *computed*, **is** the classical λ notion.
In particular λ ⊧ T_CRPT (Λ.10.T1), so every universal axiom holds of the images: Φ_Λ is a homomorphism.
**(Structure-reflecting — "no λ-distinction lost", faithfulness).** Conversely every classical
λ-distinction is visible to CRPT: distinct β-NFs ⟹ distinct fibers (NFC is injective on β-NFs — Böhm
**separability**, Λ.3.T1); WN vs non-WN ⟹ distinct aspects; distinct Böhm trees ⟹ distinct ≈_Λ-classes
(= distinct CNF∞); contextually distinct terms ⟹ distinct ≃_Λ (since ≃_Λ = 𝓗\* = contextual equivalence
*by definition*, Λ.3.T2). Hence no λ-distinction collapses under Φ_Λ: Φ_Λ reflects the structure.
**(Conclusion.)** Φ_Λ is injective, structure-preserving, and structure-reflecting — a **faithful
embedding** (`Inst-Emb` Alg.2.D4; Sameness ↪, `Fiber-Unif` Rω.8.T3). Restricted to the convergent aspect
↓_Λ it is an **aspect-restricted isomorphism** (`Iso-Sat` Alg.2.T7): there the correspondence
CRPT-fibers ↔ β-NF classes is a bijection (CNF_Λ total and unique). Therefore Λ is a faithful
embedding of untyped λ-calculus. ∎

*Relativity (the precise scope of "faithful").* Faithfulness is **relative to the chosen projection**
(leftmost-outermost β) and the chosen observational theory (`≈,≃) = (𝓑, 𝓗\*)`. The semantically
meaningful structure — fibers, aspects, canonical forms, solvability, Böhm trees — is **strategy- and
theory-invariant** to within these choices; only the depth-graded horizon presentation is
strategy-relative (Λ.4.R1). A different admissible projection or λ-theory (Λ.3.T2 lattice) yields a
different, *equally faithful*, embedding. CRPT makes **no claim to found λ-calculus** — only to
embed it faithfully as one instance of the syntax→semantics→syntax emergence. The members of that
family are defined explicitly next (Λ.10.D1).

### The Family of Faithful Embeddings of λ (the alternatives, explicit)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Λ.10.D1 | `Λ-Embeddings` | Φ_Λ^{(s,θ)} | **Novel** | ∅ |
**Synopsis:** The native faithful embedding Φ_Λ (Λ.10.T2) is one member of a precisely-delimited family, parameterized by a **projection strategy** `s` (the choice of `π_Λ`) and an **observational theory** `θ` (the choice of `≈`/`≃`). Each pair `(s, θ)` is a faithful embedding `Φ_Λ^{(s,θ)}`; all members agree on the invariant core and differ only in the depth-graded horizon presentation (`s`) and the fiber granularity (`θ`). These are not vague "other interpretations" — they are exactly λ-calculus's standard operational regimes and λ-theories.

**Source:** CRPT; from the projection choice `Λ-π` (Λ.0.D2), the λ-theory lattice (Λ.3.T2), the strategy-dependence remark (Λ.4.R1), and the faithful-embedding theorem (Λ.10.T2); `Inst-Emb` (Alg.2.D4).

*Novelty Note.* **Basis (credited):** Λ.10.T2 + Λ.0.D2 + Λ.3.T2 + Λ.4.R1. **New:** the explicit enumeration of the alternative faithful embeddings as the `(strategy × theory)` family, with what each fixes and what stays invariant. **Why it does not follow:** Λ.10.T2 proves the native member faithful; that the alternatives are exactly this family, and each is faithful, is the added content.

**Strategy axis `s`** — the choice of the one-step projection `π_Λ` (each is normalising for *its*
canonical object; all share `CNF`=β-NF on ↓ by Church–Rosser):
- **`s = LO` (native):** leftmost-outermost β. Convergent aspect = weakly-normalising terms; canonical
  object = the β-normal form. The full-normal-form reading (the one developed in §Λ.0–§Λ.9).
- **`s = head`:** head reduction `→_h`. The convergent boundary becomes the **head-normalising
  (solvable)** terms; the canonical datum is built level-by-level as the **Böhm tree**; the ⊥/non-⊥
  (unsolvable/solvable) split is primary. Faithful embedding emphasising solvability.
- **`s = wh` (lazy):** weak-head reduction (call-by-name lazy λ-calculus). Here `≈` is **applicative
  bisimilarity = Lévy–Longo tree equality** (Abramsky–Ong [1993]); weak-head-normalising terms such as
  `λx.Ω` are distinguished from `⊥`. Faithful embedding of the lazy regime.
- (further regimes — spine, applicative/call-by-value — are faithful embeddings of their operational
  semantics in the same way.)

**Theory axis `θ`** — the choice of `(≈, ≃)` from the λ-theory lattice (Λ.3.T2), finest to coarsest:
- `θ = λβ` (β-conversion, finest) ⊊ `λβη` (+ extensionality) ⊊ `𝓗` (equate unsolvables) ⊊ **`𝓑`**
  (Böhm-tree equality — native `≈`) ⊊ **`𝓗*`** (maximal sensible = contextual equivalence — native `≃`).
  Coarser `θ` ⟹ coarser fibers.

**Each `(s, θ)` is a faithful embedding.** The dictionary of Λ.10.T2 holds with `π_Λ := s`, `(≈,≃) := θ`
(injective, structure-preserving, structure-reflecting), so `Φ_Λ^{(s,θ)}` is faithful (Sameness ↪;
aspect-restricted, an iso by `Iso-Sat` Alg.2.T7). **They coincide on the invariant core** — the aspect
partition (weak normalisation is strategy-free), `CNF`=β-NF (Church–Rosser), solvability, the Böhm
trees — and **differ only** in (i) the depth-graded horizon presentation (the `s`-step counts, Λ.4.R1)
and (ii) the fiber granularity (the `θ`-quotient). The **native** member is `(LO, (𝓑, 𝓗*))`. ∎

### Instance Algebra and Self-Application
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Λ.10.T3 | `Λ-Self` | | **Specialized** | ↪ |
**Synopsis:** Sub-instances (CL, λI, BCK/BCI) and extensions (βη, 𝓗*) place λ in ProjSys; and λ is self-encoding (Mogensen self-interpreter; second fixed-point theorem; reflexive D∞), so the emergence chain embeds faithfully inside λ itself — λ's tail self-similar to the whole.

**Source:** algebra Alg.1/Alg.2; self-application `Self-Model` (Rω.1.T1), `Anchor-Fractal` (Rω.6.T1); `Inst-Emb` (Alg.2.D4); Mogensen [1992], second fixed-point Barendregt 6.5.9.

**Algebra:** CL, λI are sub-instances (closed under π_Λ); βη/𝓗* coarser refinements (Λ.3.T2).
**Self-application:** Mogensen–Scott `⌜·⌝` with `E⌜M⌝↠_β M` and λ-definable `ρ̂_Λ⌜M⌝↠_β⌜π_Λ(M)⌝`; the
second fixed-point theorem (6.5.9) gives self-reference; `D∞≅[D∞→D∞]` is the reflexive object. So `⌜·⌝`
is a faithful **self**-embedding `(𝒰_Λ,π_Λ) ↪ (⌜Λ⌝,ρ̂_Λ)` — distinct from the framework embedding Φ_Λ
(Λ.10.T2): here λ models *itself*, exhibiting the fractal self-similarity of its own tower. ∎

---

## Λ — Model-Profile Coverage (audit map)

| § | dimension | defining (D) / derived (d) | λ realization |
|:---|:---|:---:|:---|
| 0 | substrate, π, d_Λ, →_σ, 𝒯, LA | **D** | 𝒰_Λ; π_Λ=LO-β (one step); d_Λ partial (undecidable); 𝒯_BT; IC=α; ≈=𝓑,≃=𝓗* |
| 1 | axiom profile | **D** | Native-Stratified (Mixed); 9 PA-\* proved; Ω fork |
| 2 | aspect × mode | d | ↓ / ∞^sol / ∞^⊥ (solvability); recurrence/Böhm-limit convergence |
| 3 | fibers | d | β-NF classes (∞-many, separable) / Böhm trees; λβ⊊λβη⊊𝓗⊊𝓑⊊𝓗\* |
| 4 | horizons | d | H_S=⊤; H_I=⊤⟺d≥2; co-horizons by CPD |
| 5 | classifications | d | WF E/B/C; NWF F\*(⊥/period-1)/C\*(period-p) |
| 6 | abstractions + SC + types | d | β-NF / BT; SC-4⟺regular BT; P/EP/AP (corrected witnesses) |
| 7 | observer + AOI | d | (PV,HC,AD); OT/OS/OC = Böhm-tree symbolic dynamics; 𝓗\* |
| 8 | objects | d | term model / Böhm model 𝓑; D∞ (Th=𝓗\*), caveated |
| 9 | higher substrate | d | Reify(Λ)=FMA(Q_Λ); tower; D∞ analogy |
| 10 | closure | d | λ ⊧ T_CRPT; **faithful embedding Φ_Λ (Λ.10.T2, the load-bearing claim)**; the `(strategy × theory)` family of faithful embeddings (Λ.10.D1, explicit); CL/βη algebra; Mogensen self-embedding; ↪ |

**Summary.** The defining data `(𝒰_Λ, π_Λ=LO-β, d_Λ, →_σ, 𝒯_BT, obs, LA_Λ)` makes Λ a Native-Stratified
(Mixed) projection system; the universal machinery then yields λ's faithful structure — the solvability
three-stratum aspect, Böhm-separable fibers across the λ-theory lattice (`≈=𝓑 ⊆ ≃=𝓗*`), the kernel
horizons and twelve-class, the β-NF/Böhm-tree abstractions with `SC-4 ⟺ regular Böhm tree` and the
corrected P/EP/AP orbit types, the term/Böhm-tree models and D∞ (caveated), the FMA higher substrate.
**The load-bearing result is the Faithful Embedding theorem (Λ.10.T2):** the embedding map
Φ_Λ is an injective, structure-preserving, structure-reflecting embedding — the CRPT-derived constructs
*coincide with* the classical λ notions (β-NF, 𝓗\*, Böhm trees, solvability) and *reflect* exactly λ's
distinctions; on ↓_Λ it is an aspect-restricted isomorphism. **CRPT makes no foundational claim about
λ** — only this faithful embedding, *relative to the chosen projection* (the canonical structure is
strategy-invariant; only the depth-graded horizon presentation is strategy-relative, Λ.4.R1). The one
modelling choice is the PA-FixNF fork at the self-reproducers (Λ_lab F\* / Λ_raw E), proved both ways.
The spec is abstract and engine-neutral; `d_Λ`'s undecidability is recorded as a faithful fact
(computable on finite fragments; the topological tier is the infinite extension).
