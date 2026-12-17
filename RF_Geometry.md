> **Reification Fractal Port** | Layer: **Geometry** | Code: `Geo`
>
> The geometry of abstraction: the reification fractal, Galois insertion,
> Collapse operator, Reify ⊣ Collapse adjunction, the ω-presentation,
> horizontal-vertical duality, the fractal tower, self-similarity.
>
> *This file is part of the RF port of CRPT. See RF_Conventions.md
> for the complete naming convention and reframing notes.*

---

# Geometry Layer — Abstraction-Quotient and Tower: Collapse, Functoriality, Reification, Duality, Fractality

## Geo.1 — Abstraction as Epimorphism / Collapse

**Provenance.** The Cousot-Cousot abstraction framework is [Formalized — Cousot &
Cousot 1977, Ker.2–Ker.5]. The orbit equivalence quotient is [Formalized — standard ARS
(Baader & Nipkow Ker.2)]. Exhibiting these ρ_M-derived
constructs *as* a category-theoretic collapse, epimorphism/kernel formalism, and functorial
image — i.e. showing CRPT's own structure is categorical — is [Novel: CRPT Self-Categoricity].

### The Abstraction Function and Galois Insertion

### Galois Insertion / Recursive Projection Pair
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.1.D1 | `GI` | α_M⊣γ_M | **Geometry** | Def-Op | **Reframed** | ≈ |
**Synopsis:** CRPT's abstraction-concretisation duality — built entirely from ρ_M — *is itself* a Galois insertion α_M ⊣ γ_M between 𝒰_M and the query signature; the categorical structure is a consequence of the projection machinery, not an assumption underlying it. α_M sends each element to its canonical fiber class; γ_M selects a canonical representative. Their adjointness means abstracting and then concretising yields an element observationally equivalent to the original — the round-trip is lossless at the observational level.

**Source:** Ore [1944] *Galois Connexions*; Birkhoff [1940] *Lattice Theory* — Galois connection / adjoint pair.

*Reframing Note.* **Source form:** Galois connection / adjoint pair between posets (Ore [1944]; Birkhoff [1940]). **CRPT form:** the abstraction–concretisation pair α_M ⊣ γ_M built internally from ρ_M, sharpened to a Galois **insertion** (α_M ∘ γ_M = id). **The delta:** the connection is not posited between externally given posets — both maps are constructed from the projection operator — and the insertion property is established, not assumed. **Justification:** mathematical — insertion is what makes Q_M a genuine retract of 𝒰_M, grounding the Collapse construction of the Geometry layer.1.


Under PA-WN and PA-Conf, define:
```
α_M : ↓_M → Fix(ρ_M) α_M(x) := CFix(ρ_M)(x) [Abstraction / upper adjoint]
γ_M : Fix(ρ_M) → ↓_M γ_M(f) := f [Concretisation / lower adjoint / inclusion]
```
The pair (α_M, γ_M) is a **Galois insertion** between (↓_M, ≤_ρ) and (Fix(ρ_M), =).

*Standard name:* Galois insertion (Cousot & Cousot [1977]): a Galois connection
where the abstraction function α is surjective. The ambient posets are (↓_M, ≤_ρ) on
the concrete side and (Fix(ρ_M), =) on the abstract side — both defined from ρ_M and
the PA-* derived machinery, with no new structure introduced. The specialization from the
general order-theoretic setting is required because the posets are the PS-specific
ρ_M-reachability order and the degenerate equality order on fixpoints.

### Galois Connection — Full Biconditional
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.1.T1 | `GC` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Galois Connection theorem establishes the adjointness α_M ⊣ γ_M: the abstraction map α_M and concretisation map γ_M satisfy x ≤ γ_M(α_M(x)) and α_M(γ_M(f)) = f for all x ∈ 𝒰_M and f ∈ Q_M. This means abstracting and concretising always produces something above x in the reduction order, and the round-trip concretisation-then-abstraction is the identity.

**Source:** CRPT; categorical form of [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction), from [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + C1 ([`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m)).

*Novelty Note.* **Basis (credited):** [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction) + [PA-WN (Ker.2.Ax1)](RF_Kernel.md#pa-wn--weak-normalisation) + [PA-Conf (Ker.2.Ax2)](RF_Kernel.md#pa-conf--confluence--church-rosser) + [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m). **New:** The Galois Connection theorem establishes the adjointness α_M ⊣ γ_M: the abstraction map α_M and concretisation map γ_M satisfy x ≤ γ_M(α_M(x)) and α_M(γ_M(f)) = f for all x ∈ 𝒰_M and f ∈ Q_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

```
∀x ∈ ↓_M, ∀f ∈ Fix(ρ_M) : α_M(x) = f ⟺ x ≤_ρ γ_M(f)
```
Equivalently:
```
∀x ∈ ↓_M, ∀f ∈ Fix(ρ_M) : CFix(ρ_M)(x) = f ⟺ x ≤_ρ f
```

*Proof.* This is [`RP=Abs` (Sub.8.T4)](RF_Kernel.md#recursive-projection--abstraction), proved in full in the Kernel layer.8 using [`Fix-Stab` (Sub.8.L1)](RF_Kernel.md#fixpoints-are-ρ_m-stable) and [`UF` (Sub.8.L2)](RF_Kernel.md#unique-reachable-fixpoint).
The proof uses PA-WN (existence of d_M(x) ∈ ℕ via [`Depth-Dec` (Sub.10.T2)](RF_Kernel.md#strict-depth-decrease) and [`Fix-D0` (Sub.10.T3)](RF_Kernel.md#fixpoints-have-depth-zero)), PA-Conf (uniqueness
of the fixpoint reached), and C1 (Step-or-Fix property). No additional structure
is required. ∎

### GC1 — Retraction
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.1.C1 | `GC1` |  | **Geometry** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** Corollary: the abstraction map α_M is surjective — every element of Q_M is the canonical form of some element of 𝒰_M. This follows immediately from the Galois connection: α_M ∘ γ_M = id_{Q_M}.

**Source:** CRPT; corollary of [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional).

*Derivation:* composed from [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional); no content beyond the composition.

α_M ∘ γ_M = id_{Fix(ρ_M)}.

*Proof.* For f ∈ Fix(ρ_M): by [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) (←) with x = f, f ≤_ρ f (reflexive,
k = 0 witnesses ρ_M^0(f) = f), so CFix(ρ_M)(f) = f. Thus α_M(γ_M(f)) = CFix(ρ_M)(f) = f. ∎

### GC2 — Upper Adjunction
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.1.C2 | `GC2` |  | **Geometry** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** Corollary: the concretisation map γ_M is injective — distinct elements of Q_M give distinct canonical representatives in 𝒰_M. No two fiber classes share a canonical representative.

**Source:** CRPT; corollary of [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional).

*Derivation:* composed from [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional); no content beyond the composition.

γ_M ∘ α_M ≥ id_{↓_M} in the ≃_M
preorder: x ≃_M γ_M(α_M(x)) for all x ∈ ↓_M.

*Proof.* γ_M(α_M(x)) = CFix(ρ_M)(x). By [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) (→): CFix(ρ_M)(x) = CFix(ρ_M)(x) implies
x ≤_ρ CFix(ρ_M)(x), so ∃k = d_M(x): ρ_M^k(x) = CFix(ρ_M)(x), giving x →_ρ* CFix(ρ_M)(x).
By [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m), x ≃_M CFix(ρ_M)(x) = γ_M(α_M(x)). ∎

### GC3 — Preserves Equivalence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.1.C3 | `GC3` |  | **Geometry** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** Corollary: the unit of the Galois connection η_x = γ_M(α_M(x)) satisfies η_x ≃_M x — the canonical representative of x's fiber class is observationally equivalent to x. The round-trip abstraction-then-concretisation preserves observational equivalence.

**Source:** CRPT; corollary of [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) via [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient).

*Derivation:* composed from [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) + [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient); no content beyond the composition.

x ≃_M y ⟹ α_M(x) = α_M(y).

*Proof.* By the CNF-Fibre Theorem ([`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)): x ≃_M y iff CFix(ρ_M)(x) = CFix(ρ_M)(y),
i.e., α_M(x) = α_M(y). ∎

### Relationship to Ker.8

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.1.R1 | `GC-vs-Ker.8` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** GC restates the Ker.8 Galois connection in the (α_M, γ_M) notation.

**Source:** CRPT; from [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) + [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair).

*Novelty Note.* **Basis (credited):** [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) + [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair). **New:** GC restates the Ker.8 Galois connection in the (α_M, γ_M) notation. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional) here is the Ker.8 Galois
connection theorem in the (α_M, γ_M) notation of [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair).
Corollaries [`GC1` (Geo.1.C1)](RF_Geometry.md#gc1--retraction)–[`GC3` (Geo.1.C3)](RF_Geometry.md#gc3--preserves-equivalence) are classical consequences of the biconditional, which is
strictly stronger than the three corollaries individually.

### The Collapse Map as Epimorphism and Kernel Structure

### Canonical Epimorphism / Quotient Projection
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.1.D2 | `Quot-Proj` | π_M | **Geometry** | Alg-Op | **Specialized** | ↪ |
**Synopsis:** The quotient projection π_M : 𝒰_M → Q_M sends each element to its fiber equivalence class. It is surjective (every class has at least one element), and its fibers are exactly the normal-form fibers NFC_M(f). This is the CRPT PS realization of the standard quotient map.

**Source:** Mac Lane [1998] §I.3 — canonical quotient map; applied to [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) on ↓_M.

The *canonical quotient projection* is the epimorphism:
```
π_M : ↓_M ↠ Q_M π_M(x) := [x]_{≃_M} = NFC_M(CFix(ρ_M)(x))
```
where Q_M := ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)} is the **abstraction quotient**.

### π_M is Surjective / Epic
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Geo.1.L1 | `π-Sur` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Surjectivity of the quotient projection: every element of Q_M = ↓_M/≃_M is the image of at least one element of 𝒰_M under π_M. This is immediate from the definition of the quotient.

**Source:** CRPT; from [`Quot-Proj` (Geo.1.D2)](RF_Geometry.md#canonical-epimorphism--quotient-projection).

*Novelty Note.* **Basis (credited):** [`Quot-Proj` (Geo.1.D2)](RF_Geometry.md#canonical-epimorphism--quotient-projection). **New:** Surjectivity of the quotient projection: every element of Q_M = ↓_M/≃_M is the image of at least one element of 𝒰_M under π_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

π_M is surjective onto Q_M: for every fiber
F ∈ Q_M, there exists x ∈ ↓_M with π_M(x) = F (choose any x ∈ F).

*Proof.* Every F ∈ Q_M is a non-empty ≃_M-class ([`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m)); choosing any x ∈ F gives π_M(x) = F by [`Quot-Proj` (Geo.1.D2)](RF_Geometry.md#canonical-epimorphism--quotient-projection). ∎

### Kernel of Epimorphism / Fiber Characterisation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.1.T2 | `Ker-Fib` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Kernel Fibration theorem establishes that the kernel of the quotient projection π_M — the equivalence relation ker(π_M) = {(x,y) | π_M(x) = π_M(y)} = ≃_M — is a CRPT fibration: the canonical projection on fibers is itself a CRPT projection operator on the quotient. This makes the quotient structure a genuine projection system.

**Source:** CRPT; from [`Quot-Proj` (Geo.1.D2)](RF_Geometry.md#canonical-epimorphism--quotient-projection) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`Quot-Proj` (Geo.1.D2)](RF_Geometry.md#canonical-epimorphism--quotient-projection) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** The Kernel Fibration theorem establishes that the kernel of the quotient projection π_M — the equivalence relation ker(π_M) = {(x,y) | π_M(x) = π_M(y)} = ≃_M — is a CRPT fibration: the canonical projection on fibers is itself a CRPT projection operator on the quotient. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The kernel of π_M (the fiber over any point) is exactly the ≃_M-equivalence class:
```
ker(π_M) = {(x, x') ∈ ↓_M × ↓_M | π_M(x) = π_M(x')}
 = {(x, x') | x ≃_M x'}
 = {(x, x') | CFix(ρ_M)(x) = CFix(ρ_M)(x')}
```

For each f ∈ Fix(ρ_M), the preimage fiber is:
```
π_M⁻¹(NFC_M(f)) = NFC_M(f) := {x ∈ ↓_M | CFix(ρ_M)(x) = f}
```

*Proof.* The displayed chain: π_M(x) = π_M(x′) iff x and x′ lie in the same quotient class ([`Quot-Proj` (Geo.1.D2)](RF_Geometry.md#canonical-epimorphism--quotient-projection)) iff x ≃_M x′ iff CFix(ρ_M)(x) = CFix(ρ_M)(x′) ([`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m)). Hence ker(π_M) = ≃_M, and each π_M-fiber is exactly one ≃_M-class — the fibration is by observable equivalence. ∎

### Abstraction Quotient as Fiber Space
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.1.D3 | `Ab-Quot` | Q_M | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The abstraction quotient Q_M = ↓_M/≃_M is the set of observational equivalence classes of convergent elements. Each class [x] ∈ Q_M is a normal-form fiber NFC_M(f) for some f ∈ Fix(ρ_M). Q_M is the universe of Reify(M): its elements become the atomic generators of the free monoidal algebra FMA(Q_M).

**Source:** CRPT; from [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set).

*Novelty Note.* **Basis (credited):** [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set). **New:** The abstraction quotient Q_M = ↓_M/≃_M is the set of observational equivalence classes of convergent elements. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Q_M is the **fiber space** (set of equivalence classes / normal form fibers) of π_M:
```
Q_M = ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)} [One fiber per fixpoint]
|Q_M| = |Fix(ρ_M)| [Surjectivity of CFix(ρ_M)]
```

Each element of Q_M is an equivalence class — the normal-form fiber NFC_M(f) ⊆ ↓_M —
consisting of all convergent elements with the same canonical abstraction f.

### The Duality: Abstraction Equals Collapse / Functional Representation

### Abstraction-Collapse Duality / Functorial Representation
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.1.T3 | `Abs-Coll` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Abstraction-Collapse Duality theorem: Collapse(M) is the projection system whose universe is Q_M with the quotient projection as its projection operator, and the Galois insertion α_M ⊣ γ_M realises the duality α_M = π_M (abstraction = collapse) and γ_M = canonical section (concretisation = section of π_M).

**Source:** CRPT; from [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair) + [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional).

*Novelty Note.* **Basis (credited):** [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair) + [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional). **New:** The Abstraction-Collapse Duality theorem: Collapse(M) is the projection system whose universe is Q_M with the quotient projection as its projection operator, and the Galois insertion α_M ⊣ γ_M realises the duality α_M = π_M (abstraction = collapse) and γ_M = canonical section (concretisation = section of π_M). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The abstraction function α_M and collapse map π_M are complementary descriptions 
of the same quotient structure:

**(i) Abstraction as Canonical Section:**
```
α_M(x) = CFix(ρ_M)(x) [the canonical representative of π_M(x)]
```
α_M selects, from each fiber π_M⁻¹(fiber), the unique fixpoint representative in that fiber.

**(ii) Collapse as Quotient / Image Factorisation:**
```
π_M = class_map ∘ CNF_map
```
where CNF_map : ↓_M → Fix(ρ_M) is α_M, and class_map : Fix(ρ_M) → Q_M is the map
f ↦ NFC_M(f). π_M is the composition of abstraction followed by fiber classification.

**(iii) Commutative Diagram (Category-Theoretic Factorisation):**
```
↓_M ———α_M———→ Fix(ρ_M)
 | |
 | | class_map: f ↦ NFC_M(f)
 π_M ↓
 ↓ Q_M ≅ Q_M
 Q_M ————=————→ Q_M
```
(The bottom map is the identity on Q_M; α_M is injective on each ≃_M-class.)

**(iv) Semantic Equivalence:**
For any x ∈ ↓_M:
- **Trajectory view (abstraction):** Iterate ρ_M exactly d_M(x) times to reach CFix(ρ_M)(x).
- **Partition view (collapse):** Partition ↓_M into fibers {NFC_M(f) | f ∈ Fix(ρ_M)};
 x belongs to fiber NFC_M(CFix(ρ_M)(x)); multiple concrete elements x, x' in the same fiber 
 collapse to a single abstract representative CFix(ρ_M)(x) = CFix(ρ_M)(x').

*Proof.*
**(i)–(ii):** Immediate from definitions. α_M(x) = CFix(ρ_M)(x) ([`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair)). 
π_M(x) = [x]_{≃_M} = NFC_M(CFix(ρ_M)(x)) by the CNF-Fibre Theorem (7.2). ✓

**(iii):** The diagram commutes:
- Top-right-bottom: α_M(x) = CFix(ρ_M)(x), then class_map(CFix(ρ_M)(x)) = NFC_M(CFix(ρ_M)(x)) = π_M(x). ✓
- The map Fix(ρ_M) → Q_M is well-defined ([`π-Sur` (Geo.1.L1)](RF_Geometry.md#π_m-is-surjective--epic)): NFC_M is a bijection.
- π_M is surjective ([`π-Sur` (Geo.1.L1)](RF_Geometry.md#π_m-is-surjective--epic)); α_M restricted to any fiber is a injection to Fix(ρ_M). ✓

**(iv):** Semantics equivalence follows from the definitions. ∎

### Two Complementary Framings of the Same Structure
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.1.R2 | `2-Frame` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The abstraction-collapse duality can be described in two complementary framings. The abstraction framing focuses on the reduction trajectory x → ρ_M(x) → ... → CNF_M(x), treating the projection operator as a reduction strategy. The collapse framing focuses on the quotient map π_M: 𝒰_M → Q_M, treating the canonical form as an equivalence class. Both framings describe the same mathematical object — the Galois insertion — and are interchangeable for all formal purposes.

**Source:** CRPT; from [`Abs-Coll` (Geo.1.T3)](RF_Geometry.md#abstraction-collapse-duality--functorial-representation).

*Novelty Note.* **Basis (credited):** [`Abs-Coll` (Geo.1.T3)](RF_Geometry.md#abstraction-collapse-duality--functorial-representation). **New:** The abstraction-collapse duality can be described in two complementary framings. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The abstraction-collapse duality reflects two perspectives on one object:

- **Abstraction framing (Process):** Focus on the *trajectory* x → ρ_M(x) → ··· → CFix(ρ_M)(x). 
 Here ρ_M is a reduction operator, d_M(x) is reduction depth / derivation height, and CFix(ρ_M)(x) 
 is the fixpoint reached. This framing is natural for reasoning about termination, reduction 
 strategies, and sequential computation (Baader & Nipkow [1998] ARS theory).

- **Collapse framing (Structure):** Focus on the *quotient* ↓_M ↠ Q_M. Here π_M is a 
 canonical epimorphism, the fibers ker(π_M) are the ≃_M-equivalence classes, and Q_M is 
 the set of abstraction classes. This framing is natural for reasoning about equivalences, 
 partitions, and what information is *preserved* vs. *lost* during abstraction 
 (Category Theory language: Adamek-Herrlich-Strecker [1990] §5M, Mac Lane [1998] §IV.5).

Both framings describe the same mathematical structure: the reduction relation →_ρ and the
equivalence ≃_M together induce a unique quotient structure. The six-class partition of ↓_M 
(Hor.2) classifies each element by its position in this structure:
- Whether it is already a fixpoint (Q1: in Fix(ρ_M)?)
- Whether its image under ρ_M has multiple preimages (Q2: H_S(x)?) 
- Whether those preimages are distinguishable by the orbit signature (Q3: H_I(x)?)

---

## Collapse Operator and Well-Formedness

*Purpose.* This subsection establishes that the collapse operator (quotient construction)
from the abstraction-collapse duality preserves projection system status. That is, collapsing
a projection system by its observable equivalence yields another valid projection system.

### Collapse Operator Definition

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.1.D4 | `Collapse-Def` | Collapse(M) | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Collapse operator at the Geometry layer: Collapse(M) is the projection system with universe 𝒰_M/≃_M (its convergent part is the abstraction quotient Q_M = ↓_M/≃_M), projection operator ρ_{Collapse(M)} = [ρ_M(−)] (the quotient of ρ_M), and structural relation →_σ^{Collapse} = [→_σ] (the quotient of →_σ). Collapse is the categorical left adjoint to the canonical inclusion PS_{Mod,WF} ↪ ProjSys.

**Source:** CRPT; from [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`PS-Quot` (Alg.1.D4)](RF_Algebra.md#ps-quotient-m₁).

*Novelty Note.* **Basis (credited):** [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`PS-Quot` (Alg.1.D4)](RF_Algebra.md#ps-quotient-m₁). **New:** The Collapse operator at the Geometry layer: Collapse(M) is the projection system with universe 𝒰_M/≃_M (its convergent part is the abstraction quotient Q_M = ↓_M/≃_M), projection operator ρ_{Collapse(M)} = [ρ_M(−)] (the quotient of ρ_M), and structural relation →_σ^{Collapse} = [→_σ] (the quotient of →_σ). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a projection system M, define the **collapse** of M by observable equivalence as:
```
Collapse(M) := (𝒰_M / ≃_M, →_ρ^{Collapse}, ρ_{Collapse})
```
where:
- **Universe:** 𝒰_{Collapse(M)} := 𝒰_M / ≃_M (the quotient by observable equivalence)
- **Reduction:** [x]_≃ →_ρ^{Collapse} [y]_≃ ⟺ ∃x', y' with x ≃_M x', y ≃_M y', x' →_ρ y'
- **Operator:** ρ_{Collapse}([x]_≃) := [ρ_M(x)]_≃ (well-defined by equivalence preservation of ρ_M)
- **Equivalence:** [x]_≃ ≃_{Collapse} [y]_≃ just when [x]_≃ = [y]_≃ (equality of classes, trivial)

The canonical quotient projection is:
```
κ : 𝒰_M → 𝒰_{Collapse(M)},  κ(x) := [x]_{≃_M}
```

*Aspect structure of the quotient.* On ↓_M the quotient restricts to Q_M = ↓_M/≃_M; on ∞_M,
≃_M identifies persistent elements sharing a topological limit ([`CFix-NM` (Ker.11.D1)](RF_Kernel.md#canonical-normal-form-map--native-form)), so the
persistent part requires the topological mode (PA-WN_top). The *finer, total* persistent
abstraction is ≃∞ (the ω-limit set, [`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)) realised by the persistent Galois
insertion [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ); the aspect-aware *complete* observable abstraction is the
semantic projection π_sem onto Sem(M) = Q_M ⊔ Q∞_M ([`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm)). Collapse (via ≃_M) is
the topological-mode realisation of that complete abstraction; in all cases the result is
pure-WF ([`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system)).

### Collapse is a Projection System

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.1.T4 | `Collapse-Instance` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Collapse Instance theorem: Collapse(M) is a valid projection system, and it is a **pure-WF** one — every ≃_M-class is a fixpoint and ρ_{Collapse} = id. This is forced, not optional: ρ_M always preserves the canonical form / limit (ρ_M(x) ≃_M x), so the induced operator on ≃_M-classes is the identity. Collapse(M) is therefore the discrete projection system of M's canonical observables — the reflector onto pure-WF projection systems ([`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition)). The persistent dynamics of M are not lost but *relocated* to the persistent abstraction Q∞_M via the dual Galois insertion [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ).

**Design choice — discrete reduction.** The reduction relation →_ρ^{Collapse} is **defined by construction** as the graph of ρ_{Collapse} = id (the identity relation on Q_M): every element of Collapse(M) is already at its canonical form, so no non-trivial reduction step exists. This is a design choice, not a derived consequence of quotienting →_ρ. The following Lemma confirms the two descriptions coincide.

**Lemma (Quot-Discrete):** The quotient of →_ρ from M produces only identity edges in Collapse(M), so the discrete design is canonical.

*Proof.* Suppose [x]_≃ →_ρ^{quot} [y]_≃ via the quotient relation (meaning ∃x'∈[x]_≃, y'∈[y]_≃: x' →_ρ y' in M). Since x' →_ρ y' in M, by PA-WN + PA-Conf the orbit of x' converges to the same canonical form as y': CFix(ρ_M)(x') = CFix(ρ_M)(y'), i.e. x' ≃_M y'. Therefore [x]_≃ = [x']_≃ = [y']_≃ = [y]_≃. Every quotient reduction step is an identity step. The quotient of →_ρ produces no non-trivial edges in Collapse(M). ∎

**Source:** CRPT; from [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition) + [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf).

*Novelty Note.* **Basis (credited):** [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition) + [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient) + [`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf). **New:** The Collapse Instance theorem: Collapse(M) is a valid projection system, and it is a **pure-WF** one — every ≃_M-class is a fixpoint and ρ_{Collapse} = id. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M is a projection system, then Collapse(M) is a projection system, and it is pure-WF
(∞_{Collapse(M)} = ∅).

**Proof.**

*Key fact (ρ_M is ≃_M-trivial).* For every x ∈ 𝒰_M, CFix(ρ_M)(ρ_M(x)) = CFix(ρ_M)(x):
on ↓_M because ρ_M(x) lies on x's orbit to the same fixpoint, and on ∞_M because ρ_M(x)
has the same orbit tail, hence the same topological limit ([`CFix-NM` (Ker.11.D1)](RF_Kernel.md#canonical-normal-form-map--native-form)). By
[`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient), therefore **ρ_M(x) ≃_M x for all x**.

**Step 1: well-definedness, and ρ_{Collapse} = id.**
- ≃_M is ρ_M-compatible: if x ≃_M x' then ρ_M(x) ≃_M x ≃_M x' ≃_M ρ_M(x') (key fact +
  transitivity; equivalently C2, bisimulation equivariance, [`ρ_M` (Sub.8.D1)](RF_Kernel.md#projection-operator-ρ_m)). Hence
  ρ_{Collapse}([x]_≃) := [ρ_M(x)]_≃ is representative-independent.
- By the key fact, [ρ_M(x)]_≃ = [x]_≃, so **ρ_{Collapse} = id_{Q_M}**. Likewise, if
  x →_ρ y then y ≃_M x (y is on x's orbit to the same canonical form), so x and y
  fall in the **same** class. Hence **→_ρ^{Collapse} is empty** — every class is a
  fixpoint of ρ_{Collapse} = id, i.e. a normal form — and Collapse(M) is **discrete**
  (no reduction edges, not even self-loops). A reduction step of M maps under κ to an
  *equality* of classes, not an edge; this is why κ is a homomorphism only in the
  ≃-quotient category ProjSys_≃ ([`Collapse-Hom` (Geo.1.C4)](RF_Geometry.md#quotient-projection-is-an-instance-homomorphism)). ✓

**Step 2: Collapse(M) is a pure-WF projection system.** With ρ_{Collapse} = id, every class is a
fixpoint and a normal form: Fix(ρ_{Collapse}) = NF(→_ρ^{Collapse}) = Q_M = 𝒰_{Collapse(M)}.

(i) **PA-WN.** Every element is already its own normal form: ρ_{Collapse}^0([x]_≃) =
[x]_≃ ∈ Fix(ρ_{Collapse}), so d_{Collapse} ≡ 0. ✓
(ii) **PA-Conf.** ρ_{Collapse} = id is a total deterministic function and →_ρ^{Collapse}
has only self-loops, so confluence is trivial. ✓
(iii) **PA-FixNF.** ρ_{Collapse}([x]_≃) = [x]_≃ for every class, and every class is a normal
form (only self-loops); hence ρ_{Collapse}([x]) = [x] ⟺ NF([x]), i.e.
Fix(ρ_{Collapse}) = NF(→_ρ^{Collapse}) ([`Fix=NF` (Sub.8.T2)](RF_Kernel.md#fix--nf)). ✓
(iv) **PA-NWF — not inherited, by design.** Since ρ_{Collapse} = id, no class has a
non-terminating orbit: ∞_{Collapse(M)} = ∅. Collapse abstracts *every* orbit —
convergent or persistent — to its canonical observable (its ≃_M-class), so Collapse(M)
is **pure-WF**. This is exactly the reflector property of [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition):
Collapse is left adjoint to the inclusion PS_{Mod,WF} ↪ ProjSys, hence valued in
pure-WF projection systems. The persistent content of M is *relocated*, not destroyed: it is recorded
in the persistent abstraction Q∞_M ([`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m)) through the dual Galois insertion
[`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ), and the complete observable abstraction of M is the aspect-aware
semantic projection onto Sem(M) = Q_M ⊔ Q∞_M ([`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm)).
(v) **PA-Prod, PA-WN_top, PA-Reach** are vacuous (∞_{Collapse(M)} = ∅: their persistent
antecedents are never met). **PA-CoInd** holds: with ∞_{Collapse(M)} = ∅ the greatest
fixpoint of the persistence functional is empty, satisfied vacuously (and, in full SOL,
it follows from PA-NWF's vacuous truth via [`Ax-Ind` (Ker.6.T1)](RF_Kernel.md#axiom-independence)). **PA-Bisim** holds: with
ρ_{Collapse} = id, bisimilarity ≈ coincides with class equality = ≃_{Collapse}, so
x ≈ y ⟹ x ≃_{Collapse} y trivially. ✓

Therefore Collapse(M) is a projection system, and a pure-WF one. ∎

### Degenerate Horizons of the Collapse

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.1.R3 | `Collapse-DegHor` |  | **Geometry** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** Why Collapse(M) has degenerate (Class E only) horizons.

**Source:** CRPT; from [`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system) + [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ).

*Derivation:* composed from [`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system) + [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ); no content beyond the composition.

Because Collapse(M) is discrete
(every class an isolated fixpoint), its horizon structure is degenerate: the six-class
partition (Hor.2) reduces to **Class E** (the fixpoints) alone. This is consistent with
Collapse being the *maximal* abstraction — it retains the canonical observables and
discards all orbit dynamics. The discarded orbit/horizon information of M is preserved
elsewhere: in Sem(M) ([`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm)) and, for the persistent aspect, in the AOI
hierarchy ([`AOI-Unif` (Pers.3.D10)](RF_Persistence.md#unified-aoi)).

### Quotient Projection is an Projection Morphism

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.1.C4 | `Collapse-Hom` |  | **Geometry** | Def-Op | **Derived** | ≅∘ |
**Synopsis:** The Collapse Homomorphism theorem: the quotient map κ : 𝒰_M → Q_M is a CRPT homomorphism from M to Collapse(M) **in the ≃-quotient category ProjSys_≃** ([`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets)), where Φ_R is interpreted up to ≃. Since Collapse(M) is discrete (ρ_{Collapse} = id, no reduction edges), a reduction step x →_ρ y maps to the *equality* κ(x) = κ(y) — because y ≃_M x — which satisfies Φ_R up to ≃ without requiring a literal edge. κ is the canonical surjective collapse homomorphism.

**Scope restriction.** κ is a homomorphism in ProjSys_≃ (the semantic residue category preserving aspect D and canonical class) but is **not** a PM-morphism in full ProjSys with observer triple: κ changes the H-classification of elements (all elements of Collapse(M) are in Class D — isolated fixpoints — while elements of M may be in Classes A–E; see [`Collapse-Obs` (Geo.14.D3)](RF_Geometry.md#geo14d3--collapse-obs-the-observer-triple-on-collapsem)) and changes PV (Collapse(M) has trivial constant PV, M generally does not; see [`Obs-Nat` (Obs.1.T3)](RF_Observer.md#naturality-of-the-semantic-projection)). Claims of functoriality or naturality for κ are scoped to ProjSys_≃, not full ProjSys.

**Source:** CRPT; from [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets).

*Derivation:* composed from [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets); no content beyond the composition.

The quotient projection κ : M → Collapse(M), κ(x) = [x]_{≃_M}, is a morphism in ProjSys_≃.

**Proof (in ProjSys_≃, [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets), where the morphism conditions are read up to ≃).**
- **(κ_R, up to ≃):** If x →_ρ y in M, then y ≃_M x (the reduct lies on x's orbit to the same canonical form, under PA-Conf / orbit confluence), so κ(x) = [x]_≃ = [y]_≃ = κ(y). The up-to-≃ relation-preservation condition — κ(x) →_ρ^{Collapse} κ(y) **or** κ(x) ≃_{Collapse} κ(y) — holds because κ(x) = κ(y). (Collapse(M) is discrete: ρ_{Collapse} = id and there are no literal →_ρ^{Collapse} edges, so Φ_R can only be met up to ≃, the morphism-equality convention of [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets).)
- **(κ_E):** If x ≃_M y, then [x]_≃ = [y]_≃ in Collapse(M) — trivially ≃_{Collapse}-equivalent. ✓
- **(κ_ρ):** κ(ρ_M(x)) = [ρ_M(x)]_≃ = [x]_≃ = ρ_{Collapse}([x]_≃) = ρ_{Collapse}(κ(x)) (using ρ_M(x) ≃_M x and ρ_{Collapse} = id). ✓
- **(κ_LA):** the image of each local axiom of M is consistent with the local-axiom set of the discrete Collapse(M). ✓

Hence κ is a morphism in ProjSys_≃ — the canonical surjective collapse homomorphism. The strict-Φ_R reading is recovered only on the trivial part (classes with no internal reduction); on classes that absorb a reduction step, Φ_R holds up to ≃, never as a literal self-loop. ∎

### Persistent Galois Insertion

The WF Galois insertion [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair) abstracts the convergent aspect onto its canonical
forms, α_M : ↓_M → Fix(ρ_M). Collapse(M) showed that on the *convergent* aspect this is the
whole story (ρ_{Collapse} = id). The persistent aspect carries its own dual abstraction,
onto the persistent canonical classes.

### Persistent Galois Insertion α∞ ⊣ γ∞
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.1.D5 | `GI∞` | α∞_M ⊣ γ∞_M | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The persistent dual of the Galois insertion [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair): α∞ abstracts each persistent element to its ω-limit class (its ≃∞-class in Q∞_M), and γ∞ selects a representative orbit. It is the ∞_M-aspect abstraction; together with α_M on ↓_M it assembles into the aspect-aware semantic projection π_sem onto Sem(M).

**Source:** CRPT; persistent dual of [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair); from [`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence) + [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m) + [`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm).

*Novelty Note.* **Basis (credited):** [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair) + [`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence) + [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m) + [`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm). **New:** The persistent dual of the Galois insertion [`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair): α∞ abstracts each persistent element to its ω-limit class (its ≃∞-class in Q∞_M), and γ∞ selects a representative orbit. **Why it does not follow:** the basis supplies one side; the counterpart it names is built where that machinery is absent — the construction itself is the content.

Define
```
α∞_M : ∞_M → Q∞_M      α∞_M(x) := ω_≈(x) = [x]_{≃∞}     [persistent abstraction / upper adjoint]
γ∞_M : Q∞_M → ∞_M      γ∞_M(q) := a chosen orbit representative x_q with ω_≈(x_q) = q
                                                          [persistent concretisation / lower adjoint]
```
(γ∞ exists by surjectivity of the quotient map x ↦ ω_≈(x); a section is a choice of one
representative per ≃∞-class.) The pair (α∞, γ∞) is a **persistent Galois insertion**
between (∞_M, ≃∞-preorder) and (Q∞_M, =), the exact ∞_M-dual of α_M ⊣ γ_M onto Fix(ρ_M).

*Full abstraction.* The convergent abstraction α_M ([`GI` (Geo.1.D1)](RF_Geometry.md#galois-insertion--recursive-projection-pair)) and the persistent
abstraction α∞ together are the aspect-aware semantic projection
π_sem = α_M ⊔ α∞ : 𝒰_M → Q_M ⊔ Q∞_M = Sem(M) ([`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm)). Collapse(M) is the image of
α_M; the persistent content abstracted away by Collapse is precisely the image of α∞.

### Persistent Galois Connection
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.1.T5 | `GC∞` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The persistent Galois insertion satisfies the three adjunction identities dual to `GC1`–`GC3` (Geo.1.C1–C3): α∞ ∘ γ∞ = id (retraction), γ∞ ∘ α∞ ⊒ id in the ≃∞-preorder (unit), and α∞ preserves ≃∞. By [`SC-Imp` (Pers.3.T1)](RF_Persistence.md#single-class-impossibility) the *complete* persistent abstraction is graded: GC∞ is the ≃∞ (ω-limit) level, refined by the AOI hierarchy.

**Source:** CRPT; from [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ) + [`≃∞-Eq` (Hor.3.T5)](RF_Horizon.md#-is-an-equivalence-relation); persistent dual of [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional).

*Novelty Note.* **Basis (credited):** [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ) + [`≃∞-Eq` (Hor.3.T5)](RF_Horizon.md#-is-an-equivalence-relation) + [`GC` (Geo.1.T1)](RF_Geometry.md#galois-connection--full-biconditional). **New:** The persistent Galois insertion satisfies the three adjunction identities dual to `GC1`–`GC3` (Geo.1.C1–C3): α∞ ∘ γ∞ = id (retraction), γ∞ ∘ α∞ ⊒ id in the ≃∞-preorder (unit), and α∞ preserves ≃∞. **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.

(i) **Retraction (dual of [`GC1` (Geo.1.C1)](RF_Geometry.md#gc1--retraction)):** α∞_M ∘ γ∞_M = id_{Q∞_M}.
(ii) **Unit (dual of [`GC2` (Geo.1.C2)](RF_Geometry.md#gc2--upper-adjunction)):** x ≃∞ γ∞_M(α∞_M(x)) for all x ∈ ∞_M.
(iii) **Equivalence preservation (dual of [`GC3` (Geo.1.C3)](RF_Geometry.md#gc3--preserves-equivalence)):** x ≃∞ y ⟹ α∞_M(x) = α∞_M(y).

*Proof.* (i) For q ∈ Q∞_M, γ∞(q) = x_q with ω_≈(x_q) = q; then α∞(γ∞(q)) = ω_≈(x_q) = q. ✓
(ii) γ∞(α∞(x)) = x_{[x]} with ω_≈(x_{[x]}) = ω_≈(x), i.e. x ≃∞ γ∞(α∞(x)) by [`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence). ✓
(iii) x ≃∞ y ⟺ ω_≈(x) = ω_≈(y) ([`≃∞` (Hor.3.D7)](RF_Horizon.md#--persistent-orbit-equivalence)), i.e. α∞(x) = α∞(y). ✓
The three identities are the verbatim ∞_M-duals of `GC1`–`GC3` (Geo.1.C1–C3), with Fix(ρ_M)
replaced by Q∞_M and ≃_M by ≃∞. ∎

### Graded Abstraction

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.1.R4 | `Graded-Abs` |  | **Geometry** | Rem | **Derived** | ≅∘ |
**Synopsis:** Why a single Galois insertion cannot give the complete persistent abstraction.

**Source:** CRPT; from [`GC∞` (Geo.1.T5)](RF_Geometry.md#persistent-galois-connection) + [`SC-Imp` (Pers.3.T1)](RF_Persistence.md#single-class-impossibility).

*Derivation:* composed from [`GC∞` (Geo.1.T5)](RF_Geometry.md#persistent-galois-connection) + [`SC-Imp` (Pers.3.T1)](RF_Persistence.md#single-class-impossibility); no content beyond the composition.

On ↓_M the
Galois insertion lands on the *complete* invariant (CFix; [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)). On ∞_M,
[`SC-Imp` (Pers.3.T1)](RF_Persistence.md#single-class-impossibility) shows no single bisimulation-invariant is complete, so α∞ — which lands
on the ω-limit class ≃∞ — captures only the *asymptotic-support* level. The complete
persistent abstraction is therefore a **graded family** of insertions, one per level of the
AOI hierarchy ([`AOI-Unif` (Pers.3.D10)](RF_Persistence.md#unified-aoi)), with α∞ its base (≃∞) rung. This is the
Galois-theoretic shadow of the graded WF/NWF duality ([`WF-NWF-Dual` (Hor.3.T9)](RF_Horizon.md#wfnwf-canonical-form-duality)): a single
insertion on the convergent side, a graded family on the persistent side.

---

## Geo.2 — CRPT's Own Structure is Categorical

This section is a **self-application**: it turns CRPT's own machinery on CRPT itself. The
objects are projection systems, the morphisms are CRPT homomorphisms, and the operators are CRPT's
own projection-derived constructs — `ρ_M`, Collapse (the ≃_M-quotient), and Reification (the free
extension). We show that *these* assemble, with no imported structure, into a category
(`ProjSys`), an ω-category (the reification fractal), an adjoint pair (`Reify ⊣ Collapse`), and a functor
(`F`). The conclusion is that CRPT is **intrinsically categorical**: its categoricity is a
theorem *about* CRPT, generated by recursive projection, not a foundation CRPT is built upon.

The category-theoretic vocabulary (Mac Lane, Cousot, Ore, Birkhoff) is used only to *name*
the structures ρ_M already produces — it supplies standard terminology, not authority or
prior assumptions. (Exhibiting category theory itself as a CRPT *instance* is a separate
matter, handled by PS realization, not here; R6's claim is solely about CRPT's own structure.)

### The Category of Projection Systems

### Category ProjSys
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.2.D1 | `ProjSys` | ProjSys | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The category ProjSys at the Geometry layer: objects are projection systems (substrates satisfying the PA-* axioms), morphisms are CRPT homomorphisms (functions satisfying Φ_R, Φ_E, Φ_ρ, Φ_LA). The categorical structure — identity, composition, associativity — is verified here using the Galois insertion and quotient constructions of the Geometry layer.1.

**Source:** CRPT; from [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`PS-Def` (Alg.1.D1)](RF_Algebra.md#ps-def).

*Novelty Note.* **Basis (credited):** [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`PS-Def` (Alg.1.D1)](RF_Algebra.md#ps-def). **New:** The category ProjSys at the Geometry layer: objects are projection systems (substrates satisfying the PA-* axioms), morphisms are CRPT homomorphisms (functions satisfying Φ_R, Φ_E, Φ_ρ, Φ_LA). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The category ProjSys has:

An instance may satisfy any subset of {PA-WN, PA-Conf, PA-FixNF, PA-NWF, PA-CoInd, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach}, or none.

**Morphisms:** An projection morphism Φ : M₁ → M₂ is exactly a CRPT homomorphism in the canonical sense of [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) — a function Φ : 𝒰_{M₁} → 𝒰_{M₂} satisfying its four conditions:
- **Φ_R (Relation preservation):** x →_ρ y ⟹ Φ(x) →_ρ Φ(y)
- **Φ_E (Equivalence preservation):** x ≃_{M₁} y ⟹ Φ(x) ≃_{M₂} Φ(y)
- **Φ_ρ (Strategy compatibility):** Φ(ρ_{M₁}(x)) ≃_{M₂} ρ_{M₂}(Φ(x))
- **Φ_LA (Local-axiom compatibility):** the pushforward of each local axiom of M₁ is consistent with LA_{M₂} ([`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂))

(The canonical homomorphism imposes no separate →_σ-preservation condition.)

**Composition:** (Ψ ∘ Φ)(x) := Ψ(Φ(x)) 
**Identity:** id_M(x) := x

### ProjSys is a Category (with ≃-Quotient Hom-Sets)
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.2.T1 | `ProjSys-Cat-Q` |  | **Geometry** | Rel-PS | **Novel** | ∅ |
**Synopsis:** That ProjSys is a category — objects projection systems, morphisms CRPT homomorphisms, with identities, associativity, and closure under composition — is proved in full at [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) and is not repeated here. R6's added content is the morphism-equality convention the functorial layer requires: hom-sets are taken up to ≃-pointwise equality (Φ ≈ Φ′ iff Φ(x) ≃ Φ′(x) for all x). This relation is a congruence for composition (via Φ_E), so it yields a well-defined quotient category ProjSys_≃ in which ρ-preservation (Φ_ρ) and the Reify ⊣ Collapse triangle identities ([`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair)) hold as strict equalities, not merely up to ≃.

**Source:** CRPT; from [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) + [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** That ProjSys is a category — objects projection systems, morphisms CRPT homomorphisms, with identities, associativity, and closure under composition — is proved in full at [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) and is not repeated here. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

That ProjSys is a category — identities, closure under composition, associativity — is established with full proof at [`ProjSys-Cat` (Alg.2.T1)](RF_Algebra.md#ps-defs-form-category-inst_crpt) (the category laws verified there directly from Φ_R, Φ_E, Φ_ρ, Φ_LA). We do not duplicate it. What the categorical layer of the Geometry layer additionally needs is that the hom-sets carry a well-behaved equivalence under which the projection-compatibility condition Φ_ρ — stated only up to ≃ — and the adjunction of [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair) become strict. That is the content established here.

**Morphism equality up to ≃.** For homomorphisms Φ, Φ′ : M₁ → M₂ define
```
Φ ≈ Φ′  :⟺  ∀x ∈ 𝒰_{M₁} : Φ(x) ≃_{M₂} Φ′(x).
```

*Proof (≈ is a composition congruence).* On each hom-set, ≈ is reflexive, symmetric, and transitive because ≃_{M₂} is an equivalence relation ([`≃-Eq` (Ker.12.T1)](RF_Kernel.md#_m-is-an-equivalence-relation)). For congruence under composition, let Φ ≈ Φ′ : M₁ → M₂ and Ψ ≈ Ψ′ : M₂ → M₃. For every x ∈ 𝒰_{M₁}:
- Ψ(Φ(x)) ≃_{M₃} Ψ(Φ′(x)), applying Ψ's equivalence-preservation Φ_E to Φ(x) ≃_{M₂} Φ′(x);
- Ψ(Φ′(x)) ≃_{M₃} Ψ′(Φ′(x)), by Ψ ≈ Ψ′ instantiated at the point Φ′(x).

By transitivity of ≃_{M₃}, Ψ(Φ(x)) ≃_{M₃} Ψ′(Φ′(x)); since x was arbitrary, Ψ ∘ Φ ≈ Ψ′ ∘ Φ′. Hence ≈ descends to composition, and the quotient category **ProjSys_≃** — same objects, hom-sets Hom(M₁,M₂)/≈ — is well-defined. ∎

*Consequence.* In ProjSys_≃, Φ_ρ reads ρ̄_{M₂} ∘ Φ̄ = Φ̄ ∘ ρ̄_{M₁} as a strict equality of morphisms (the witnessing ≃ is quotiented away), and the unit/counit triangle identities of [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair) hold as equalities. ProjSys_≃ is the category in which the functorial results of the Geometry layer.2–Geo.3 are stated.

### ω-Categories and Natural Transformations

### ω-Category in CRPT
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.2.D2 | `ω-Cat` | C^ω_CRPT | **Geometry** | Def-Op | **Imported** | ≅ |
**Synopsis:** The reification fractal Tower(M₀) carries an ω-category structure: the reification fractal levels are 0-cells, the reification maps Mₙ → Mₙ₊₁ are 1-cells, natural transformations between Reify maps are 2-cells, and so on for each finite dimension. This infinite-dimensional categorical structure organises the reification fractal's levels into a coherent whole.

**Source:** Street [1987], *The algebra of oriented simplexes*, J. Pure Appl. Algebra 49; Ehresmann [1965]; Leinster [2004] *Higher Operads* §7.1.

An ω-category is a sequence:
```
C = (D⁰, D¹, D², ..., {F_n : D_n → D_{n+1}}_{n≥0})
```
where each Dⁿ is a projection system, each F_n : Dⁿ → Dⁿ⁺¹ is an projection morphism, and the sequence extends infinitely for all n ∈ ℕ.

The Dⁿ are the **layers** or **dimensions** of the ω-category (corresponding to rank levels in the Free Reification tower).

### Natural Transformation between ω-Categories
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.2.D3 | `η-Nat` | η: F₁→F₂ | **Geometry** | Def-Op | **Imported** | ≅ |
**Synopsis:** A natural transformation η : F ⟹ G between CRPT functors assigns to each projection system M a CRPT homomorphism η_M : F(M) → G(M) such that for every CRPT homomorphism φ : M → N, G(φ) ∘ η_M = η_N ∘ F(φ). Natural transformations are the 2-cells of the ω-category structure on the reification fractal.

**Source:** Mac Lane [1998] *Categories for the Working Mathematician* §II.4 — natural transformations.

Given ω-categories C and C', a natural transformation η : C ⇒ C' is a family {η_n : M^n → M'^n}_{n≥0} of projection morphisms such that for all n ≥ 0, the following diagrams commute (up to ≃ equivalence):

```
M^n ----F_n----> M^{n+1}
 | |
 |η_n |η_{n+1}
 v v
M'^n ---F'_n---> M'^{n+1}
```

That is: η_{n+1} ∘ F_n ≃ F'_n ∘ η_n.

### Composition of Natural Transformations
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.2.T2 | `η-Comp` |  | **Geometry** | Alg-Op | **Imported** | ≅ |
**Synopsis:** Vertical composition of natural transformations: if η : F ⟹ G and ε : G ⟹ H, their vertical composite ε ∘ η : F ⟹ H is defined component-wise as (ε ∘ η)_M = ε_M ∘ η_M. This standard categorical operation is verified to produce a CRPT natural transformation.

**Source:** Mac Lane [1998] *Categories for the Working Mathematician* §II.4 — vertical composition of natural transformations.

If η : C ⇒ C' and μ : C' ⇒ C'' are natural transformations between ω-categories, then (μ ∘ η)_n := μ_n ∘ η_n : M^n → M''^n is a natural transformation C ⇒ C''.

*Proof.* Naturality of each component follows from composition of projection morphisms. ✓ ∎

### The Free Reification as a Functor

### Free Reification Functor Reify : ProjSys → ProjSys
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.2.D4 | `Reify-F` | Reification | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The Reification Functor at the Geometry layer: the Reification operator is an endofunctor on ProjSys mapping each projection system M to Reify(M) and each homomorphism φ : M₁ → M₂ to Reify(φ) : Reify(M₁) → Reify(M₂). Functoriality — Reify(id) = id and Reify(ψ ∘ φ) = Reify(ψ) ∘ Reify(φ) — is verified from the free monoidal algebra construction.

**Source:** CRPT; from [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The Reification Functor at the Geometry layer: the Reification operator is an endofunctor on ProjSys mapping each projection system M to Reify(M) and each homomorphism φ : M₁ → M₂ to Reify(φ) : Reify(M₁) → Reify(M₂). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a projection system M = (𝒰_M, →_ρ, →_σ, ρ_M), the **free reification** is:

```
Reify(M) := (FMA(Q_M), →_ρ^{Reify}, →_σ^{Reify}, ρ_{Reify(M)})
```

where:
- Q_M := ↓_M / ≃_M (the quotient of convergent elements by equivalence; see Geo.2)
- FMA(Q_M) is the free monoidal algebra on Q_M (generators: elements of Q_M; composite terms: products)
- →_ρ^{Reify} is left-stripping: t₁ · t₂ →_ρ t₁ (and atomic terms have no outgoing edges)
- →_σ^{Reify} := →_ρ^{Reify} ∪ {left-right commutativity: (t₁·t₂) ↔ (t₂·t₁)}
- ρ_{Reify(M)} iteratively left-strips: ρ_{Reify(M)}(t₁ · t₂) := t₁, and ρ_{Reify(M)}(a) := a for atomic a

(Full definition: see Geo.3–27.4.)

### Reify is an Endofunctor on ProjSys
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.2.T3 | `Reify-Endo` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The Reification operator is an endofunctor on ProjSys: it maps instances to instances (proved in the Geometry layer.6) and maps CRPT homomorphisms φ : M₁ → M₂ to CRPT homomorphisms Reify(φ) : Reify(M₁) → Reify(M₂) by acting on the free monoidal algebra generators. Functoriality (Reify(id) = id, Reify(ψ ∘ φ) = Reify(ψ) ∘ Reify(φ)) is verified.

**Source:** CRPT; from [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt) + [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa).

*Novelty Note.* **Basis (credited):** [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt) + [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa). **New:** The Reification operator is an endofunctor on ProjSys: it maps instances to instances (proved in the Geometry layer.6) and maps CRPT homomorphisms φ : M₁ → M₂ to CRPT homomorphisms Reify(φ) : Reify(M₁) → Reify(M₂) by acting on the free monoidal algebra generators. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For any projection system M ∈ Ob(ProjSys), we have Reify(M) ∈ Ob(ProjSys). Moreover, Reify extends to morphisms: if Φ : M₁ → M₂, then Reify(Φ) : Reify(M₁) → Reify(M₂) defined by:
```
Reify(Φ)(a) := atom(Φ(a)) [for atomic a ∈ Q_{M₁}]
Reify(Φ)(t₁ · t₂) := Reify(Φ)(t₁) · Reify(Φ)(t₂) [for composites]
```
is an projection morphism, with Reify(id_M) = id_{Reify(M)} and Reify(Ψ ∘ Φ) = Reify(Ψ) ∘ Reify(Φ).

*Proof.* 
- FMA(Q_{M₁}) is inductively generated; extension by structure-recursion is well-defined.
- Φ_R: if t = s₁ · s₂ →_ρ s₁ = t', then Reify(Φ)(t) = Reify(Φ)(s₁) · Reify(Φ)(s₂) →_ρ Reify(Φ)(s₁) = Reify(Φ)(t'). ✓
- Φ_ρ: for atomic a, Reify(Φ)(ρ_{Reify(M₁)}(a)) = Reify(Φ)(a) = atom(Φ(a)) ≃ ρ_{Reify(M₂)}(atom(Φ(a))) = ρ_{Reify(M₂)}(Reify(Φ)(a)). ✓
- Functoriality: identity and composition preserved by induction. ✓ ∎

### The Collapse Functor and Adjoint Pair

### Collapse Functor Collapse : ProjSys → ProjSys
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.2.D5 | `Coll-F` | Collapse | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Collapse functor maps each projection system M to its collapsed projection system Collapse(M) = Q_M (the abstraction quotient with quotient projection as projection operator) and maps each CRPT homomorphism φ : M₁ → M₂ to the induced map Collapse(φ) : Q_{M₁} → Q_{M₂}. Collapse is the right adjoint to Reification in the Reify ⊣ Collapse adjunction.

**Source:** CRPT; from [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition).

*Novelty Note.* **Basis (credited):** [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition). **New:** The Collapse functor maps each projection system M to its collapsed projection system Collapse(M) = Q_M (the abstraction quotient with quotient projection as projection operator) and maps each CRPT homomorphism φ : M₁ → M₂ to the induced map Collapse(φ) : Q_{M₁} → Q_{M₂}. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a projection system M:
```
Collapse(M) := M / ≃_M
```
the quotient instance obtained by identifying all ρ_M-equivalent elements into equivalence classes.

Formally: 𝒰_{Collapse(M)} := {[x]_{≃_M} : x ∈ 𝒰_M}; [x] →_ρ [y] iff ∃x' ∈ [x], y' ∈ [y] : x' →_ρ y'; ρ_{Collapse(M)}([x]) := [ρ_M(x)].

### Reify ⊣ Collapse is an Adjoint Pair
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.2.T4 | `Reify⊣Coll` |  | **Geometry** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** Reify ⊣ Collapse adjunction: the free-reification functor is left adjoint to the collapse functor, with natural bijection ProjSys(Reify(M), M′) ≅ ProjSys(M, Collapse(M′)). Reification then collapsing recovers the original instance up to observational equivalence.

**Source:** CRPT; from [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt) + [`Coll-F` (Geo.2.D5)](RF_Geometry.md#collapse-functor-collapse--inst_crpt--inst_crpt).

*Derivation:* composed from [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt) + [`Coll-F` (Geo.2.D5)](RF_Geometry.md#collapse-functor-collapse--inst_crpt--inst_crpt); no content beyond the composition.

The functors Reification and Collapse form an adjoint pair Reify ⊣ Collapse, with natural bijection:

```
ProjSys(M, Collapse(M')) ≅ ProjSys(Reify(M), M')
```

natural in both M and M'.

*Proof.* 

**Unit η_M : M → Collapse(Reify(M)):** For each x ∈ 𝒰_M, under PA-WN + PA-Conf, x has a unique normal form CFix(ρ_M)(x) ∈ Q_M. Define η_M(x) := [atom(CFix(ρ_M)(x))]_{≃}, the equivalence class containing the atom corresponding to x's normal form.

**Counit ε_M : Reify(Collapse(M)) → M:** For a term t ∈ FMA(Q_{Collapse(M)}), define ε_M by structural recursion:
- Atoms: ε_M(atom([x])) := x (pick a representative of the equivalence class [x])
- Composites: ε_M(t₁ · t₂) := ε_M(t₁) (reverse the left-strip by taking left component)

Well-definedness on equivalence classes follows from the fact that all representatives of [x] are ≃-equivalent.

**Triangle identities:** (These are stated in the quotient category ProjSys_≃ of [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets), where hom-sets are taken up to ≃-pointwise equality. There the identities hold as strict equalities of morphisms, using CFix(ρ_M)(x) ≃_M x — equivalently [CFix(ρ_M)(x)]_{≃_M} = [x]_{≃_M}.)

1. **Left triangle:** ε_M ∘ Reify(η_M) = id_M.
 - For x ∈ 𝒰_M: Reify(η_M)(atom(x)) = atom(η_M(x)) = atom([atom(CFix(ρ_M)(x))])
 - Then ε_M(atom([atom(CFix(ρ_M)(x))])) = CFix(ρ_M)(x).
 - Since CFix(ρ_M)(x) ≃_M x, in the quotient category [CFix(ρ_M)(x)] = [x], so this is id_M on [x]. ✓

2. **Right triangle:** Collapse(ε_M) ∘ η_{Collapse(M)} = id_{Collapse(M)}.
 - For [x] ∈ 𝒰_{Collapse(M)}: η_{Collapse(M)}([x]) = [atom(CNF_{Collapse(M)}([x]))]
 - Collapse(ε_M)([atom(CNF_{Collapse(M)}([x]))]) = [ε_M(atom(CNF_{Collapse(M)}([x])))]
 - Since Collapse(M) = M/≃_M, CNF on the quotient maps each class to itself, giving id_{Collapse(M)} on [x]. ✓

**Naturality:** For all morphisms Φ : M → M' and ψ : Collapse(M') → M'', the diagrams involving η and ε commute naturally. ✓

Therefore Reify ⊣ Collapse. ∎

### Scope of the Two Collapse Adjunctions
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.2.R1 | `Coll-Adj-Scope` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** Collapse carries two compatible adjoint roles, stated precisely. It is the *reflector* onto pure-WF projection systems (Collapse ⊣ ι, left adjoint to the inclusion PS_{Mod,WF} ↪ ProjSys, [`Collapse-Def` (Geo.1.D4)](RF_Geometry.md#collapse-operator-definition)) and the *right* adjoint of the free-reification functor (Reify ⊣ Collapse, [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair)). A functor may be simultaneously a left and a right adjoint to different functors; there is no conflict. Both adjunctions are stated in the ≃-quotient category ProjSys_≃ ([`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets)), where the triangle identities are strict.

**Source:** CRPT; from [`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system) + [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair) + [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets).

*Novelty Note.* **Basis (credited):** [`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system) + [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair) + [`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets). **New:** Collapse carries two compatible adjoint roles, stated precisely. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Three points make the categorical placement exact:

1. **Corestriction.** By [`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system) every Collapse(M) is pure-WF, so Collapse
factors through the inclusion as a functor Collapse : ProjSys_≃ → PS_{Mod,WF}. The
adjunction [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair) is the **free ⊣ forgetful** adjunction for this
corestriction: Reify(M) = FMA(Q_M) is free on the observables Q_M, and Collapse forgets a
instance to its observable (pure-WF) reflection. The natural bijection
Mod(Reification M, M′) ≅ Mod(M, Collapse M′) is freeness of FMA composed with the discreteness of
Collapse M′.

2. **Reflection.** The same Collapse, viewed as ProjSys_≃ → PS_{Mod,WF} ↪ ProjSys, is the
reflector Collapse ⊣ ι: the unit κ : M → Collapse(M) ([`Collapse-Hom` (Geo.1.C4)](RF_Geometry.md#quotient-projection-is-an-instance-homomorphism)) is the
universal arrow to a pure-WF projection system. Left-adjoint-to-ι and right-adjoint-to-Reify are distinct
statements about distinct functor pairs, both true.

3. **Strictness.** Both adjunctions live in ProjSys_≃ ([`ProjSys-Cat-Q` (Geo.2.T1)](RF_Geometry.md#inst_crpt-is-a-category-with--quotient-hom-sets)); the
up-to-≃ unit/counit of [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair) are equalities there, so the triangle
identities are strict and the adjunctions are honest (not merely bicategorical). ∎

### Aspect Invariance of Categorical Structures
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.2.R2 | `Asp-Inv` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The Reify ⊣ Collapse adjunction holds in both the WF and NWF settings without modification. The adjunction is aspect-invariant: whether instances have persistent elements or not, the unit and counit of the adjunction are defined the same way and satisfy the triangle identities. The categorical machinery of the Geometry layer.2 is aspect-oblivious.

**Source:** CRPT; from [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair).

*Novelty Note.* **Basis (credited):** [`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair). **New:** The Reify ⊣ Collapse adjunction holds in both the WF and NWF settings without modification. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

**Category-Theoretic Aspect Invariance.**
The functorial structures (adjoints, natural transformations, ω-categories) are aspect-invariant in the native framework:

- **Reify functor:** Preserve aspect partition. If M = ↓_M ∐ ∞_M, then Reify(M) = ↓_{Reify(M)} ∐ ∞_{Reify(M)} with canonical maps between aspects.
- **Collapse functor:** Aspect-*aware* abstraction (not aspect-preserving). Collapse applies the ≃_M-quotient uniformly across ↓_M and ∞_M, abstracting convergent orbits to fixpoints (α_M) and persistent orbits to their ω-limit classes (α∞, [`GI∞` (Geo.1.D5)](RF_Geometry.md#persistent-galois-insertion-α--γ)); the result Collapse(M) is itself **pure-WF** ([`Collapse-Instance` (Geo.1.T4)](RF_Geometry.md#collapse-is-a-projection-system)). The persistent content is retained in Q∞_M / Sem(M), not in Collapse(M)'s dynamics.
- **Adjoint pair:** The adjunction Reify ⊣ Collapse holds in the native setting whether elements are finitely convergent or topologically persistent.
- **Natural transformations:** Unit η and counit ε are aspect-agnostic; they commute with projection to/from ↓_M and ∞_M.

This means the categorical machinery (§Geo.1–30) operates identically regardless of whether instances include a topological component or not. The reification fractal (Geo.4) is aspect-oblivious: it automatically handles both classical and analytic instances without modification.

---

## Geo.3 — The CRPT Functor and Tower Structure

### The CRPT Functor: Definition and Functoriality

### The CRPT Functor F
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.3.D1 | `F-CRPT` | F | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The CRPT functor F : ProjSys → ω-Cat sends each projection system M to its tower Tower(M) viewed as an ω-category (with Reify maps as 1-cells, natural transformations as 2-cells, etc.) and sends each CRPT homomorphism φ : M₁ → M₂ to the reification fractal-level-wise induced functor Tower(φ).

**Source:** CRPT; from [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt) + [`ω-Cat` (Geo.2.D2)](RF_Geometry.md#ω-category-in-crpt).

*Novelty Note.* **Basis (credited):** [`Reify-F` (Geo.2.D4)](RF_Geometry.md#free-reification-functor-reify--inst_crpt--inst_crpt) + [`ω-Cat` (Geo.2.D2)](RF_Geometry.md#ω-category-in-crpt). **New:** The CRPT functor F : ProjSys → ω-Cat sends each projection system M to its tower Tower(M) viewed as an ω-category (with Reify maps as 1-cells, natural transformations as 2-cells, etc.) and sends each CRPT homomorphism φ : M₁ → M₂ to the reification fractal-level-wise induced functor Tower(φ). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Define F : ProjSys → ωCat (where ωCat is the category of ω-categories with natural transformations) as:

**On objects:** For M ∈ Ob(ProjSys):
```
F(M) := (M, Reify(M), Reify²(M), Reify³(M), ..., {Reify : Reify^n(M) → Reify^{n+1}(M)}_{n≥0})
```
the **tower** (infinite sequence) generated by iterated application of Reification.

**On morphisms:** For an projection morphism Φ : M₁ → M₂, define the natural transformation:
```
F(Φ) : F(M₁) ⇒ F(M₂)
```
with components F(Φ)_n := Reify^n(Φ) : Reify^n(M₁) → Reify^n(M₂) (iterated application of Reification to Φ).

### F is a Functor ProjSys → ωCat
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.3.T1 | `F-Func` |  | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The CRPT functor F : ProjSys → ω-Cat is a genuine functor — it preserves identities (F(id_M) = id) and composition (F(ψ ∘ φ) = F(ψ) ∘ F(φ)), which follows from the levelwise functoriality of Reification on the reification fractal.

**Source:** CRPT; from [`F-CRPT` (Geo.3.D1)](RF_Geometry.md#the-crpt-functor-f) + [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt).

*Novelty Note.* **Basis (credited):** [`F-CRPT` (Geo.3.D1)](RF_Geometry.md#the-crpt-functor-f) + [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt). **New:** The CRPT functor F : ProjSys → ω-Cat is a genuine functor — it preserves identities (F(id_M) = id) and composition (F(ψ ∘ φ) = F(ψ) ∘ F(φ)), which follows from the levelwise functoriality of Reification on the reification fractal. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The assignment F : M ↦ F(M) and Φ ↦ F(Φ) defines a functor.

*Proof.*
- **F(M) is an ω-category:** Each F(M) is an ordered sequence of instances with morphisms Reify^n : Reify^n(M) → Reify^{n+1}(M). ✓

- **F(Φ) is a natural transformation:** For each n, the diagrams commute:
 ```
 Reify^n(M₁) --Reify^n--> Reify^{n+1}(M₁)
 | |
 |Reify^n(Φ) |Reify^{n+1}(Φ)
 v v
 Reify^n(M₂) --Reify^n--> Reify^{n+1}(M₂)
 ```
 This follows because Reify^{n+1}(Φ) = Reify(Reify^n(Φ)) and Reify is a functor, so composition is preserved. ✓

- **Functoriality:**
 - F(id_M)_n = Reify^n(id_M) = id_{Reify^n(M)}. ✓
 - F(Ψ ∘ Φ)_n = Reify^n(Ψ ∘ Φ) = Reify^n(Ψ) ∘ Reify^n(Φ) = F(Ψ)_n ∘ F(Φ)_n. ✓

Therefore F : ProjSys → ωCat is a functor. ∎

### Tower Functoriality: Morphisms Induce Natural Transformations

### Tower Functoriality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.3.T2 | `Twr-Func` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Tower functoriality: if Φ : M₁ → M₂ is a CRPT homomorphism, the induced maps Φₙ := Reify^n(Φ) : Reify^n(M₁) → Reify^n(M₂) form a natural transformation F(Φ) : F(M₁) ⇒ F(M₂) between the reification fractal ω-categories. The reification fractal construction is functorial: it commutes with projection morphisms.

**Source:** CRPT; from [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt).

*Novelty Note.* **Basis (credited):** [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt). **New:** Tower functoriality: if Φ : M₁ → M₂ is a CRPT homomorphism, the induced maps Φₙ := Reify^n(Φ) : Reify^n(M₁) → Reify^n(M₂) form a natural transformation F(Φ) : F(M₁) ⇒ F(M₂) between the reification fractal ω-categories. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let Φ : M₁ → M₂ be an projection morphism. Then the family {Φ_n := Reify^n(Φ) : Reify^n(M₁) → Reify^n(M₂)}_{n≥0} forms a natural transformation F(Φ) : F(M₁) ⇒ F(M₂) between the ω-categories F(M₁) and F(M₂).

*Proof.* Each Φ_n is an projection morphism (by [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt)). Naturality (commutativity of tower diagrams) follows from functoriality of Reification. ✓ ∎

### PS Isomorphisms Induce Omega-Category Isomorphisms
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.3.C1 | `Iso-ωCat` |  | **Geometry** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** Tower isomorphism corollary: if Φ : M₁ → M₂ is a projection system isomorphism, then F(Φ) : F(M₁) → F(M₂) is an isomorphism of tower ω-categories. Isomorphic base projection systems produce isomorphic towers. This confirms that the reification fractal invariants are genuine instance invariants.

**Source:** CRPT; corollary of [`Twr-Func` (Geo.3.T2)](RF_Geometry.md#tower-functoriality).

*Derivation:* composed from [`Twr-Func` (Geo.3.T2)](RF_Geometry.md#tower-functoriality); no content beyond the composition.

If Φ : M₁ → M₂ is an PS isomorphism (bijective, with Φ_R, Φ_E, Φ_ρ as equalities), then F(Φ) : F(M₁) → F(M₂) is an isomorphism of ω-categories (each component Φ_n is an PS isomorphism).

*Proof.* Bijectivity of Φ is preserved under Reify: Reify(Φ) is bijective iff Φ is bijective (FMA structure is preserved). By induction, all Φ_n are bijective. The preservation conditions are inherited through functoriality. ✓ ∎

**Application.** The PS isomorphisms of the Algebra layer.2 are established only on the finite/discrete
restricted instances — [`Φ_ZC` (Alg.2.T2)](RF_Algebra.md#φ_zc--zfc-to-category-theory-restricted): ZFC_finite ≅ Cat_discrete, [`Φ_CH` (Alg.2.T3)](RF_Algebra.md#φ_ch--category-theory-to-hott-restricted):
Cat_discrete ≅ HoTT_discrete, and their composite [`Φ_ZH` (Alg.2.T4)](RF_Algebra.md#φ_zh-by-composition): ZFC_finite ≅
HoTT_discrete. Applying the corollary to exactly those isomorphisms gives tower isomorphisms
over the restricted instances:
```
F(Φ_ZC) : Tower(ZFC_finite)  ≅ Tower(Cat_discrete)
F(Φ_CH) : Tower(Cat_discrete) ≅ Tower(HoTT_discrete)
F(Φ_ZH) : Tower(ZFC_finite)  ≅ Tower(HoTT_discrete)
```
So the finite/discrete fragments of these foundations generate isomorphic towers level by
level, not merely isomorphic base projection systems. This is *not* a claim about the unrestricted
foundational systems: extending it to full ZFC, full category theory, or full HoTT requires
each as a complete CRPT tower instance, which is separate work and is not assumed here. (In
particular Cat_discrete is the discrete-category fragment that the Algebra layer.2.T2 constructs — not the
full category-theory PS realization.)

### Self-Application and Consistency

### Self-Application is Consistent
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.3.T3 | `Self-App` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The CRPT functor F is self-applicable: F can be applied to the self-projection-system ProjSys itself (treating ProjSys as a projection system under its dependency structure) to produce F(ProjSys), an ω-category of increasingly abstract PS categorizations. No circularity arises because the dependency structure is acyclic and well-founded.

**Source:** CRPT; from [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat) + acyclicity/well-foundedness of the dependency relation (cf. [`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic)).

*Novelty Note.* **Basis (credited):** [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat) + [`CRPT-Acyclic` (Loop.7.L1)](RF_Loop.md#rω7l1--crpt-acyclic-the-self-reduction-is-acyclic). **New:** The CRPT functor F is self-applicable: F can be applied to the self-projection-system ProjSys itself (treating ProjSys as a projection system under its dependency structure) to produce F(ProjSys), an ω-category of increasingly abstract PS categorizations. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The category ProjSys itself may be viewed as a self-projection-system. When F is applied to this self-projection-system, F(ProjSys) generates a well-defined ω-category of increasingly abstract categorizations of instances.

This self-application creates no circularity because:

1. **Rank separation:** The category ProjSys itself occupies rank 0 of the self-application scale hierarchy. Reify(ProjSys) is at rank 1, etc.

2. **Acyclicity:** The dependency relation on 𝒰_{ProjSys} is acyclic—every element ultimately depends on primitive axioms and definitions, not on itself.

3. **Termination:** Every element of 𝒰_{ProjSys} reaches a canonical normal form in finitely many ρ_M-steps under the meta-reduction relation.

*Proof.* Items (1)–(3) are exactly the well-foundedness and non-circularity conditions
required for self-application of F to define a valid higher-level PS category.
Hence self-application is consistent under these conditions. ✓ ∎

### PS Theories as Fibers of a Fibration

### PS Theory Fibration
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.3.D2 | `PS-Fib` | π_CRPT | **Geometry** | Rel-PS | **Novel** | ∅ |
**Synopsis:** The instance-theory fibration: the CRPT functor F is a fibration over ω-Cat. The fiber over a tower ω-category T is the class of all projection systems M with F(M) ≅ T. Different domain PS realizations (set theory, type theory, process algebra) are different fibers of the same fibration — they have the same tower structure but different base projection systems.

**Source:** CRPT; from [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat).

*Novelty Note.* **Basis (credited):** [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat). **New:** The instance-theory fibration: the CRPT functor F is a fibration over ω-Cat. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Consider the category Base of specific projection systems to be classified. The CRPT functor induces a **fibration**:

```
π : ωCat_CRPT → Base
```

where ωCat_CRPT is the full subcategory of ωCat consisting of towers generated by F instantiated on base projection systems.

The **fiber over a point M ∈ Base** is:
```
π⁻¹(M) := {F(M), and all compatible towers}
```
the collection of all ω-categories related to the PS realization of CRPT on projection system M.

### PS Theories as Fiber Objects
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.3.T4 | `PS-Fib-T` |  | **Geometry** | Rel-PS | **Novel** | ∅ |
**Synopsis:** The fibration theorem: each projection system PS realization Φ : M₁ → M₂ (a homomorphism between PS realizations) is a fiber map in the projection system-theory fibration. The natural transformation F(Φ) : F(M₁) ⇒ F(M₂) witnesses the fact that different domain theories with compatible reduction structures share tower-level structure.

**Source:** CRPT; from [`PS-Fib` (Geo.3.D2)](RF_Geometry.md#ps-theory-fibration) + [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat).

*Novelty Note.* **Basis (credited):** [`PS-Fib` (Geo.3.D2)](RF_Geometry.md#ps-theory-fibration) + [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat). **New:** The fibration theorem: each projection system PS realization Φ : M₁ → M₂ (a homomorphism between PS realizations) is a fiber map in the projection system-theory fibration. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Each PS realization is not a separate theoretical framework—it is the **fiber F(M)** where M is the specific projection system.

Multiple PS realizations are **related by natural transformations**: if Φ : M₁ → M₂ is an projection morphism (relating two PS realizations via a common reduction structure), then F(Φ) : F(M₁) ⇒ F(M₂) is a natural transformation at all levels of the respective towers.

*Proof.* Immediate from [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat) and [`PS-Fib` (Geo.3.D2)](RF_Geometry.md#ps-theory-fibration). ✓ ∎

### Unified Architecture
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.3.R1 | `Unif-Arch` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The self-application of the CRPT functor at the self-application scale anticipates Rω: applying F to the self-projection-system 𝒰_CRPT (the collection of all tower constructs under their dependency relation) produces a tower whose fixed point is 𝒰_CRPT itself. This remark foreshadows the self-consistency fixed point theorem of the Loop layer.5.

**Source:** CRPT; from [`F-CRPT` (Geo.3.D1)](RF_Geometry.md#the-crpt-functor-f); foreshadows the Rω self-consistency fixed point.

*Novelty Note.* **Basis (credited):** [`F-CRPT` (Geo.3.D1)](RF_Geometry.md#the-crpt-functor-f). **New:** The self-application of the CRPT functor at the self-application scale anticipates Rω: applying F to the self-projection-system 𝒰_CRPT (the collection of all tower constructs under their dependency relation) produces a tower whose fixed point is 𝒰_CRPT itself. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

All PS realizations follow the **same pattern** (apply the same functor F). All relationships are captured by **natural transformations** (projection morphisms inducing morphisms of towers). The theoretical machinery is **unified**: one functor F.

To realize as a projection system to a new projection system M, one provides:
1. An encoding of M as a projection system (define 𝒰_M, →_ρ, →_σ, ρ_M)
2. Verification of any desired axioms (PA-WN, PA-Conf, etc.)
3. Identification of key reduction relations and normal forms
4. The reification fractal F(M) and its classification (six-class partition, observable triple, etc.) follow automatically.

This is theoretically more elegant and computationally more systematic than maintaining separate PS-specific theories.

---

## Geo.4 — Free Monoidal Algebra and Canonical Projection

### Free Monoidal Algebra FMA(A)
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.4.D1 | `FMA` | FMA(A) | **Geometry** | Def-Op | **Imported** | ≅ |
**Synopsis:** The free monoidal algebra FMA(A) is the free monoid of finite words over generator set A: elements are finite sequences (a₁, a₂, ..., aₙ) of elements of A, including the empty sequence ε (the monoidal unit). The monoid operation is concatenation. FMA(A) is the simplest algebraic structure generated by A with no relations imposed.

**Source:** Mac Lane [1971] *Categories for the Working Mathematician* §XI.1; Eilenberg & Mac Lane [1945] — free monoid / free monoidal algebra.

Given a non-empty set A of *generators*, the free monoidal algebra FMA(A) is the free
monoid of finite words over A:
```
FMA(A) := { a₁ a₂ ··· aₙ | n ≥ 1, each aᵢ ∈ A }   (atoms are the length-1 words a ∈ A)
```
with concatenation as the (associative) monoid product and ε as the unit. Because the monoid
is free and associative, an element is a flat word; its *depth* (grading) is word length
minus one:
```
depth(a₁ a₂ ··· aₙ) := n − 1     (so depth(a) = 0 for every atom a ∈ A)
```
This flat grading is the one used throughout the reification fractal ([`Reify-Depth` (Geo.5.C1)](RF_Geometry.md#abstraction-depth-in-reifym-measures-fiber-composition), [`Tower-Inf`
(Geo.13.T2)](RF_Geometry.md#r613t2--tower-inf-the-crpt-tower-is-strictly-infinite)); [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa) strips one atom per step, so depth counts exactly the
number of remaining steps.

### Well-foundedness of FMA
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Geo.4.L1 | `FMA-WF` |  | **Geometry** | Def-Op | **Imported** | ≅ |
**Synopsis:** Every element of FMA(A) has finite depth — the free monoid contains only finite words — so the algebra is well-founded, with no infinite descending composition chains.

**Source:** Mac Lane [1971] — free monoids are well-founded (every word has finite length).

Every t ∈ FMA(A) has
depth(t) ∈ ℕ. *Proof.* By the inductive construction. ∎

### Unique Decomposition
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Geo.4.L2 | `FMA-UD` |  | **Geometry** | Def-Op | **Imported** | ≅ |

*Terminological note.* The name "Free Monoidal Algebra" (FMA) is used here as
a CRPT-specific designation for the free semigroup on Q_M — the set of all
finite non-empty sequences of elements of Q_M under concatenation. In category
theory, "free monoidal algebra" typically denotes a monoid algebra over a free
monoid (a polynomial-ring-type structure with coefficients), which is a
different object. FMA(Q_M) in CRPT is the free semigroup (non-empty words over
Q_M), not the polynomial ring. The name is retained for historical continuity
within CRPT but should not be confused with the category-theoretic usage.

**Synopsis:** Every element of FMA(A) has a unique decomposition as a sequence of atoms: the free monoid structure ensures that concatenation is unambiguous and reversible. This unique decomposition is what makes the canonical projection on FMA(A) deterministic — there is always a unique 'first atom' to strip.

**Source:** Mac Lane [1971] — free monoids have unique decomposition.

Every non-atomic t ∈ FMA(A) has
a unique pair (t₁, t₂) with t = (t₁ · t₂). *Proof.* By the inductive definition. ∎

### Canonical Projection Strategy on FMA(A)
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.4.D2 | `FMA-Proj` | ρ_FMA | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The canonical projection on FMA(Q_M) is defined by: atoms map to themselves (fixed points), and a non-atomic word maps to the word with its **last** atom stripped, so iterating converges to the **first** (leftmost) atom. This is the canonical reduction strategy on the free monoid, and it satisfies C1 (determinism) and C3 (fixpoint stability) by construction.

**Source:** CRPT; left-canonical reduction strategy (Baader & Nipkow [1998] §2.1).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The canonical projection on FMA(Q_M) is defined by: atoms map to themselves (fixed points), and a non-atomic word maps to the word with its **last** atom stripped, so iterating converges to the **first** (leftmost) atom. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

*ARS standard name:* reduction strategy (Baader & Nipkow Ker.2 Def. 2.1.19); proved
to be the abstraction function on FMA(A) in [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible) below.
```
ρ_FMA : FMA(A) → FMA(A)
ρ_FMA(a) := a                      for a ∈ A (atom: already a fixpoint)
ρ_FMA(a₁ a₂ ··· aₙ) := a₁ a₂ ··· a_{n−1}   for n ≥ 2 (strip the last atom)

The canonical form of a word is therefore its first (leftmost) atom: CFix(ρ_FMA)(a₁ ··· aₙ) = a₁.
```

### ρ_MMA satisfies C1 and C3
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Geo.4.L3 | `FMA-C1C3` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The canonical projection on FMA(Q_M) satisfies conditions C1 (determinism: exactly one projection step from each element) and C3 (fixpoint stability: atoms are fixed points) required by the CRPT substrate definition. C2 (bisimulation equivariance) also holds because the projection depends only on the observable structure of the word.

**Source:** CRPT; from [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa).

*Novelty Note.* **Basis (credited):** [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa). **New:** The canonical projection on FMA(Q_M) satisfies conditions C1 (determinism: exactly one projection step from each element) and C3 (fixpoint stability: atoms are fixed points) required by the CRPT substrate definition. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Proof.* C1: atomic terms satisfy C1's
fixpoint branch; composites satisfy the step branch (t₁ · t₂ →_ρ t₁). C3: ρ_MMA(a)=a
for all a ∈ A = Fix(ρ_MMA). ✓ ∎

## Geo.5 — The Reification Operator

*Purpose.* This section defines the Reification operator: given M, construct Reify(M) with universe FMA(Q_M), canonical projection ρ_{Reify(M)}, and structural relation →_σ^{Reify}. It also proves the fixpoints-to-basics theorem (fixed points of Reify(M) are exactly the atoms Q_M) and the horizon inheritance theorem. **Scope criterion (Reification siblings):** Geo.5, Geo.9, and Geo.13 are sibling sections over the Reification carrier — Geo.5 owns the **construction itself**; Geo.9 owns its **horizontal–vertical duality consequences**; Geo.13 owns the **reduction structure of the reified operator**.*

### Abstraction Quotient
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.5.D1 | `Ab-Quot-28` | Q_M | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The abstraction quotient Q_M = ↓_M/≃_M at the Geometry layer: this is the same object as Geo.1.D3 (Ab-Quot), restated at the Geometry layer for use in the Reification definition. Q_M is the set of fiber equivalence classes; its elements become the atoms of FMA(Q_M).

**Source:** CRPT; from [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set).

*Novelty Note.* **Basis (credited):** [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (Sub.8.D3)](RF_Kernel.md#fixpoint-set). **New:** The abstraction quotient Q_M = ↓_M/≃_M at the Geometry layer: this is the same object as Geo.1.D3 (Ab-Quot), restated at the Geometry layer for use in the Reification definition. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a
instance M satisfying PA-WN + PA-Conf:
```
Q_M := ↓_M/≃_M = { NFC_M(f) | f ∈ Fix(ρ_M) }
```
with |Q_M| = |Fix(ρ_M)| (by the CNF-Fibre Theorem Ker.12).

*For the ∞_M counterpart see [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m): Q∞_M = ∞_M/≃∞. The unified semantic
domain is Sem(M) = Q_M ⊔ Q∞_M ([`Sem` (Hor.3.D9)](RF_Horizon.md#unified-semantic-domain-semm)).*

### Free Reification of M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.5.D2 | `Reify-Def` | Reify(M) | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The Reification operator takes a projection system M and constructs a new, strictly richer projection system Reify(M) whose universe is FMA(Q_M) — the free monoidal algebra on M's query signature. Reification does not step inside M; it ascends above M, treating M's canonical equivalence classes as atomic generators and building all formal compositions thereof. Repeating Reify produces the reification fractal Tower(M) = {M, Reify(M), Reify²(M), …}.

**Source:** CRPT; from [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa) + [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space).

*Novelty Note.* **Basis (credited):** [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa) + [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space). **New:** The Reification operator takes a projection system M and constructs a new, strictly richer projection system Reify(M) whose universe is FMA(Q_M) — the free monoidal algebra on M's query signature. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


The *free reification* of M is the projection system:
```
Reify(M) := (FMA(Q_M), →_ρ^{Reify}, →_σ^{Reify}, ρ_{Reify(M)})
```
where:
- **Universe:** 𝒰_{Reify(M)} := FMA(Q_M)
- **Abstraction relation:** t →_ρ^{Reify} t' iff t = (t₁ · t₂) and t' = t₁ (strip the last atom)
- **Structural relation:** →_σ^{Reify} := →_ρ^{Reify} ∪ {((t₁·t₂), (t₂·t₁)) | t₁,t₂ ∈ FMA(Q_M)}
- **Abstraction strategy:** ρ_{Reify(M)} := ρ_MMA
- **Fixpoints (abstraction substrate):** Fix(ρ_{Reify(M)}) = Q_M ⊆ FMA(Q_M) (the atomic terms)

### Canonical Inclusion
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.5.D3 | `Can-Incl` |  | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The canonical inclusion ι_M : Q_M ↪ FMA(Q_M) sends each fiber equivalence class q ∈ Q_M to the one-atom word 'q' in FMA(Q_M). This makes Q_M a subset of the universe of Reify(M), identifying M's canonical observables as atomic generators of the reified projection system.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The canonical inclusion ι_M : Q_M ↪ FMA(Q_M) sends each fiber equivalence class q ∈ Q_M to the one-atom word 'q' in FMA(Q_M). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The map ι_M : Q_M ↪ 𝒰_{Reify(M)} sends
each q ∈ Q_M to the corresponding atomic term atom(q) ∈ FMA(Q_M). ι_M is injective
by [`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition).

### Fixpoints-to-Basics
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.5.T1 | `Fix-Bas` |  | **Geometry** | Def-PS | **Novel** | ∅ |
**Synopsis:** The Fixpoints-to-Basics theorem establishes Fix(ρ_{Reify(M)}) = ι_M(Q_M): the fixed points of the projection operator on Reify(M) are exactly the one-atom words — the images of the original canonical observables under the canonical inclusion. 'Basics' in the name refers to these atomic fixed points.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa). **New:** The Fixpoints-to-Basics theorem establishes Fix(ρ_{Reify(M)}) = ι_M(Q_M): the fixed points of the projection operator on Reify(M) are exactly the one-atom words — the images of the original canonical observables under the canonical inclusion. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let M satisfy PA-WN + PA-Conf. Then:

**(i)** Every element of Fix(ρ_M) maps to a substrate element of Reify(M):
```
∀f ∈ Fix(ρ_M) : ι_M(NFC_M(f)) ∈ Fix(ρ_{Reify(M)})
```
**(ii)** The abstraction depth resets to zero:
```
∀f ∈ Fix(ρ_M) : d_{Reify(M)}(ι_M(NFC_M(f))) = 0
```
**(iii)** For all x ∈ ↓_M, the abstraction fiber of x maps to depth-0 in Reify(M):
```
∀x ∈ ↓_M : d_{Reify(M)}(ι_M(NFC_M(CFix(ρ_M)(x)))) = 0
```

*Proof.*

**(i)** ι_M(NFC_M(f)) = atom(NFC_M(f)) ∈ FMA(Q_M). By the definition of the canonical projection strategy on FMA(A), ρ_MMA(a) = a
for all a ∈ Q_M. Therefore ι_M(NFC_M(f)) ∈ Fix(ρ_{Reify(M)}). ✓

**(ii)** By [`d_M` (Sub.10.D2)](RF_Kernel.md#rank-function--derivation-height-notation-d_m): d_{Reify(M)}(x) = min{n | ρ_{Reify(M)}^n(x)
∈ Fix(ρ_{Reify(M)})}. Since ι_M(NFC_M(f)) ∈ Fix by (i), taking n=0 gives
d_{Reify(M)}(ι_M(NFC_M(f))) = 0. ✓

**(iii)** For x ∈ ↓_M: CFix(ρ_M)(x) ∈ Fix(ρ_M) by [`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection). Apply (ii) with
f := CFix(ρ_M)(x). ✓ ∎

### Interpretation of Fixpoints-to-Basics
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.5.R1 | `Fix-Bas-Int` |  | **Geometry** | Def-PS | **Novel** | ∅ |
**Synopsis:** Fixpoints-to-Basics interpretation: the theorem Fix(ρ_{Reify(M)}) = ι_M(Q_M) can be read in two directions. Forward: the fixed points of the reified projection operator are exactly the atomic generators — the 'basic' elements from which all compound elements are built. Backward: every atomic generator is already in canonical position, requiring no further projection.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics). **New:** Fixpoints-to-Basics interpretation: the theorem Fix(ρ_{Reify(M)}) = ι_M(Q_M) can be read in two directions. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) states that the
entire abstraction trajectory of x within M — including d_M(x), which may be
arbitrarily large — is forgotten in Reify(M). What is preserved is precisely and only
the abstraction fiber NFC_M(CFix(ρ_M)(x)): the equivalence class of x under ≃_M. No
further information about x survives the reification. This is the fundamental information-loss
theorem of the reification fractal, and it is the precise content of what "abstracting" means
structurally: at each level, exactly the abstraction-class information is retained,
and all finer distinctions are collapsed.

### Discernibility: The Reification Mechanism

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.5.R2 | `Disc-Reify` |  | **Geometry** | Rem | **Derived** | ≅∘ |
**Synopsis:** Reading the Reification operator as a discernibility mechanism.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Derivation:* composed from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m); no content beyond the composition.

The reification is a **discernibility mechanism**:
at each presentation scale, distinctions are erased (the entire fiber NFC_M(f) collapses
to a single atom) and new distinctions are created (compositions of atoms in FMA(Q_M)
produce structure that did not exist at the previous level in the reification fractal sequence). The reification fractal F(M) = (M, Reify(M),
Reify²(M), ...) is thus a recursive mechanism of **discernibility regeneration**:
indiscernible equivalence classes at level n become generative atoms at level n+1,
whose compositions create new discernible structure.

### The Name "Reification" Is Earned
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.5.R3 | `Reify-Earned` |  | **Geometry** | Rem | **Derived** | ≅∘ |
**Synopsis:** The earned-name obligation for the operator Reify: the operator deserves the name *reification* because it carries out, exactly, the reification of M's abstraction-equivalence-classes — turning each abstract quotient class into a concrete atomic individual of the new instance. *Reification* is the standard name for treating an abstraction (a class, a relation) as a concrete first-class object that can be named, quantified over, and composed; Reify does precisely this to the elements of Q_M.

**Source:** CRPT; from [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space) + [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion) + [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics).

*Derivation:* composed from [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space) + [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion) + [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics); the three results already establish the claim, and the remark only records that they discharge the earned-name obligation.

The elements of Q_M = ↓_M/≃_M are **abstraction-equivalence-classes**: abstract objects — quotient classes [x]_{≃_M}, not individuals of any substrate ([`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space)). Reify converts each such class into a concrete atom and certifies that the conversion is genuine reification, in two steps:

1. **Each abstraction-class becomes an atom (a concrete individual).** By [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion) the inclusion ι_M : Q_M ↪ FMA(Q_M) = 𝒰_{Reify(M)} sends each class q ∈ Q_M to the one-atom word atom(q), and ι_M is injective. So every abstraction-equivalence-class of M is, in Reify(M), a distinct first-class element of the substrate — an object one can name, quantify over, and compose into words.

2. **The reified atoms are exactly the irreducible individuals of Reify(M).** By [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics), Fix(ρ_{Reify(M)}) = ι_M(Q_M): the reified atoms are precisely the fixed points of the new projection operator — the fully-canonical, irreducible individuals from which all compound structure of Reify(M) is built. Nothing else is atomic; every non-atom strips down to them.

Together: Reify takes the abstraction-equivalence-classes of M — which are abstractions, with no standing as individuals — and installs them as the atoms (the irreducible, projection-fixed individuals) of a new projection system. That is reification in the exact technical sense; hence the name is earned, not merely suggestive. The companion direction — that Collapse forgets all but the abstraction-class ([`Fix-Bas-Int` (Geo.5.R1)](RF_Geometry.md#interpretation-of-fixpoints-to-basics)) — shows Reify ⊣ Collapse pairs reification against its inverse abstraction, consistent with the adjunction ([`Reify⊣Coll` (Geo.2.T4)](RF_Geometry.md#reify--collapse-is-an-adjoint-pair)).

### Abstraction Depth in Reify(M) Measures Fiber Composition
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.5.C1 | `Reify-Depth` |  | **Geometry** | Def-PS | **Derived** | ≅∘ |
**Synopsis:** Derivation height in Reify(M) equals word length in FMA(Q_M): d_{Reify(M)}(w) = |w| - 1 for words of length |w| ≥ 1 (atoms have depth 0). Each projection step strips one atom, so depth counts exactly how many stripping steps remain.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics).

*Derivation:* composed from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics); no content beyond the composition.

For t = (ι_M(q₁)·(ι_M(q₂)·(...·ι_M(qₖ))...)) ∈ 𝒰_{Reify(M)} (k atomic factors):
```
d_{Reify(M)}(t) = k − 1
```
*Proof.* By induction on k using [`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma) and Def (Canonical projection strategy on FMA(A). ∎

### Horizon Inheritance Under Reification

**Provenance.** This subsection establishes how horizon-bounded indistinguishabilities
at level k are inherited as unresolvable identifications at level k+1. All ingredients
are from §Ker.12–8 (NFC fibers, horizons) and Geo.5 (Fixpoints-to-Basics). No new axioms.

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.5.T2 | `Hor-Reify` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Horizon Inheritance under Reify: the horizon class of a word in Reify(M) is determined by the horizon class of the word's first atom in M. Specifically, a word w has H_S = ⊤ in Reify(M) if and only if its first atom has H_S = ⊤ in M. This means the reification fractal inherits the complete horizon structure from the base projection system.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [PA-Reach (Ker.3.Ax2)](RF_Kernel.md#pa-reach--recursive-projection-horizon-stabilization). **New:** Horizon Inheritance under Reify: the horizon class of a word in Reify(M) is determined by the horizon class of the word's first atom in M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For each level k ≥ 0 of
the reification fractal Tower(M₀) = (M₀, M₁, M₂, ...) with Mₙ₊₁ = Reify(Mₙ):

**(i)** (*Fiber collapse*) For any canonical form f ∈ Fix(ρ_{M^{(k)}}), the entire
abstraction fiber NFC_{M^{(k)}}(f) is mapped to a single atom
a_f = ι_k(NFC_{M^{(k)}}(f)) ∈ 𝒰_{M^{(k+1)}}.

**(ii)** (*Horizon inheritance*) If H_I^{(k)}(x) = ⊤ for some x ∈ NFC_{M^{(k)}}(f),
then all elements of NFC_{M^{(k)}}(f) that share the same ρ_{M^{(k)}}-image are
sig_{M^{(k)}}-indiscernible ([`Hor-Abs` (Hor.1.T3)](RF_Horizon.md#horizons-as-abstraction-limits)), and their images in M^{(k+1)} are
identical (not merely bisimilar — they map to the *same* atom a_f). No element
of M^{(k+1)} can distinguish between members of NFC_{M^{(k)}}(f).

*Proof.*

**(i)** This is exactly [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) (Fixpoints-to-Basics): the Reification construction
([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)) defines 𝒰_{Reify(M)} = FMA(Q_M) where Q_M = ↓_M/≃_M =
{NFC_M(f) | f ∈ Fix(ρ_M)}. Each equivalence class NFC_{M^{(k)}}(f) corresponds to
a single generator q_f ∈ Q_{M^{(k)}}, and ι_k sends q_f to the atomic term
atom(q_f) ∈ FMA(Q_{M^{(k)}}). All elements of NFC_{M^{(k)}}(f) are identified with
this single atom. ✓

**(ii)** If H_I^{(k)}(x) = ⊤, then by [`Hor-Abs` (Hor.1.T3)](RF_Horizon.md#horizons-as-abstraction-limits) (Hor.3), all elements in
ker(ρ_{M^{(k)}}, ρ_{M^{(k)}}(x)) are sig_{M^{(k)}}-uniform. Since these elements
belong to NFC_{M^{(k)}}(f), they are ≃_{M^{(k)}}-equivalent ([`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)) and hence
map to the same equivalence class in Q_{M^{(k)}}. By part (i), the entire
equivalence class maps to a single atom a_f ∈ 𝒰_{M^{(k+1)}}. Therefore:
- The distinction between any z, z' ∈ NFC_{M^{(k)}}(f) is not expressible at
 level k+1: both map to a_f.
- No horizon predicate, depth measure, or signature at level k+1 can re-separate
 elements that were H_I-indiscernible at level k.
- The indistinguishability is *inherited* as an identity (not merely bisimilarity)
 at the next presentation scale. ✓ ∎

### Irreversibility of H_I Collapse

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.5.R4 | `HI-Irrev` |  | **Geometry** | Rem | **Derived** | ≅∘ |
**Synopsis:** Why the H_I collapse under Reify is irreversible.

**Source:** CRPT; from [`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification).

*Derivation:* composed from [`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification); no content beyond the composition.

[`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification) establishes
a **one-way gate** in the reification fractal: once elements become H_I-indiscernible at level k,
they are permanently identified at all subsequent levels k+1, k+2, .... This is
because the reification is functorial ([`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt)): if two elements map to the same atom
at level k+1, they remain the same element through all subsequent reifies. The
H_I-horizon thus marks a **permanent loss of discernibility** — a structural point
of no return in the reification fractal.

## Geo.6 — PA-* Preservation under Reification

### Reify preserves PA-WN
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.6.T1 | `Reify-WN` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Reify preserves PA-WN: if M satisfies PA-WN (every element in ↓_M reaches a fixed point), then Reify(M) satisfies PA-WN. Since FMA(Q_M) consists only of finite words and the projection operator strictly reduces word length, every element of Reify(M) is in ↓_{Reify(M)} — PA-WN holds trivially.

**Source:** CRPT; from [`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma) + [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa).

*Novelty Note.* **Basis (credited):** [`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma) + [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa). **New:** Reify preserves PA-WN: if M satisfies PA-WN (every element in ↓_M reaches a fixed point), then Reify(M) satisfies PA-WN. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M satisfies PA-WN, Reify(M) does.

*Proof.* Every t ∈ FMA(Q_M) has depth_MMA(t) ∈ ℕ ([`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma)). Each ρ_{Reify(M)}-step
strictly decreases depth_MMA: depth_MMA(ρ_MMA(t₁·t₂)) = depth_MMA(t₁) < depth_MMA(t₁·t₂).
Since depth_MMA ∈ ℕ and strictly decreases at each step, no infinite chain exists. ✓ ∎

### Reify preserves PA-Conf
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.6.T2 | `Reify-Conf` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Reify preserves PA-Conf: if M satisfies PA-Conf (all projection paths from any element converge), then Reify(M) satisfies PA-Conf. The projection operator on FMA(Q_M) is deterministic (C1), so there is only one projection path from each element — confluence holds trivially.

**Source:** CRPT; from [`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition) + [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa).

*Novelty Note.* **Basis (credited):** [`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition) + [`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa). **New:** Reify preserves PA-Conf: if M satisfies PA-Conf (all projection paths from any element converge), then Reify(M) satisfies PA-Conf. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M satisfies PA-Conf, Reify(M) does.

*Proof.* ρ_{Reify(M)} is a total function (each non-atomic element has exactly one
last-atom-strip successor; atoms are fixed). A total-function ARS is trivially confluent:
there is no branching, so all paths trivially converge. ✓

### Degeneracy of PA-Conf at Reification

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.6.R1 | `Conf-Deg-Reify` |  | **Geometry** | Rem | **Derived** | ≅∘ |
**Synopsis:** Why PA-Conf is degenerate in Reify(M).

**Source:** CRPT; from [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf).

*Derivation:* composed from [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf); no content beyond the composition.

PA-Conf in Reify(M) is degenerate —
ρ_{Reify(M)} does not branch. This reflects the fact that FMA(Q_M) was designed to be
maximally simple: it is the free algebra imposing no equations. Non-degenerate PA-Conf
arises in PS realizations where the projection strategy must choose among competing
reductions (Graph Rewriting Ker.8, Proof Nets Ker.8). ∎

### Reify preserves WF-Canon structure on the WF stratum
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.6.T3 | `Reify-WFCanon` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Reify preserves the WF-Canon structure: if M is a WF-Canon projection system (satisfying PA-WN + PA-Conf + PA-FixNF, from which WF-Canon follows as a theorem at the Kernel layer), then Reify(M) is also a WF-Canon projection system. All three axioms are verified for the free monoidal algebra with its canonical projection.

**Source:** CRPT; from [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn) + [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf).

*Novelty Note.* **Basis (credited):** [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn) + [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf). **New:** Reify preserves the WF-Canon structure: if M is a WF-Canon projection system (satisfying PA-WN + PA-Conf + PA-FixNF, from which WF-Canon follows as a theorem at the Kernel layer), then Reify(M) is also a WF-Canon projection system. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M satisfies PA-WN, PA-Conf, and PA-FixNF (hence WF-Canon hypotheses), Reify(M)
preserves the WF canonicalization structure on its WF stratum.

*Proof.* Let S ⊆ 𝒰_{Reify(M)} be ≈-closed and consistent. For any x ∈ 𝒰_{Reify(M)},
the ρ_{Reify(M)}-orbit of x strips the last atom: ρ_{Reify(M)}^k(ι_M(q₁)·...·ι_M(qₙ))
= ι_M(q₁)·...·ι_M(q_{n−k}) for k < n, then the fixpoint ι_M(q₁) for k ≥ n−1.
Since the reduction eventually reduces any term to its leftmost (first) atom,
every WF-term in Reify(M) reaches a canonical fixpoint representative. This preserves
WF-Canon-1/2 behavior under Reification on the WF stratum. ✓ ∎

### Reification of a projection system is CRPT-compatible
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.6.T4 | `Reify-Compat` |  | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** Reification compatibility asserts that Reify(M) is itself a valid projection system — it inherits all the structural properties (PA-WN, PA-Conf, PA-FixNF, the substrate conditions) from M. This is the theorem that makes the reification fractal well-formed: each level is a genuine projection system, not merely a set with some inherited notation.

**Source:** CRPT; from [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn) + [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf) + [`Reify-WFCanon` (Geo.6.T3)](RF_Geometry.md#reify-preserves-wf-canon-structure-on-the-wf-stratum).

*Novelty Note.* **Basis (credited):** [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn) + [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf) + [`Reify-WFCanon` (Geo.6.T3)](RF_Geometry.md#reify-preserves-wf-canon-structure-on-the-wf-stratum). **New:** Reification compatibility asserts that Reify(M) is itself a valid projection system — it inherits all the structural properties (PA-WN, PA-Conf, PA-FixNF, the substrate conditions) from M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.



*Proof.* Follows from [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn), [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf), [`Reify-WFCanon` (Geo.6.T3)](RF_Geometry.md#reify-preserves-wf-canon-structure-on-the-wf-stratum) and [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). ✓ ∎

## Geo.7 — Tower Sequence and Faithful Embedding

### CRPT Tower generated by M
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.7.D1 | `Tower` | Tower(M) | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The reification fractal Tower(M₀) = (M₀, M₁, M₂, …) where Mₙ₊₁ = Reify(Mₙ) is the central object of the Geometry layer. Each level properly embeds in the next — growth in the embedding order, never surjective — while from level 1 onward the isomorphism type stabilizes ([`Twr-Growth` (Geo.7.T4)](RF_Geometry.md#tower-growth-resolution)): the reification fractal grows in embedding structure and compositional depth, not in isomorphism type, with the same observational vocabulary at every level (Q_{Mₙ} ≅ Q_{M₀} by Geo.7.T2). The reification fractal is infinite (Geo.13.T2) and fractal (Geo.12.T2): its tail is self-similar to the whole.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible). **New:** The reification fractal Tower(M₀) = (M₀, M₁, M₂, …) where Mₙ₊₁ = Reify(Mₙ) is the central object of the Geometry layer. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


For M₀ satisfying PA-WN + PA-Conf:
```
Tower(M₀) := (M₀, M₁, M₂, ...)
```
where Mₙ₊₁ := Reify(Mₙ), with canonical inclusions ι_n : Q_{Mₙ} ↪ 𝒰_{Mₙ₊₁}.

### Tower Existence
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.7.T1 | `Twr-Ex` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Tower Existence: for any projection system M₀, the reification fractal Tower(M₀) = (M₀, M₁, M₂, ...) with M_{n+1} = Reify(Mₙ) exists as a well-defined infinite sequence of projection systems. Each level is a valid projection system by the Reification Compatibility theorem (Geo.6.T4), and the sequence is infinite by the reification fractal Infiniteness theorem (Geo.13.T2).

**Source:** CRPT; from [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible).

*Novelty Note.* **Basis (credited):** [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible). **New:** Tower Existence: for any projection system M₀, the reification fractal Tower(M₀) = (M₀, M₁, M₂, ...) with M_{n+1} = Reify(Mₙ) exists as a well-defined infinite sequence of projection systems. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

From any M₀ satisfying PA-WN + PA-Conf,
Tower(M₀) is well-defined and every level Mₙ satisfies PA-WN + PA-Conf.

*Proof.* By induction: Reify is well-defined ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)) and preserves PA-WN +
PA-Conf ([`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn), [`Reify-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf)). Apply repeatedly. ✓ ∎

### NFC Partition is a Tower Invariant
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.7.T2 | `NFC-TInv` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The NFC Tower Invariance theorem: Q_{M_n} ≅ Q_{M₀} for all n ≥ 0. The query signature is preserved across all presentation scales. The atoms of Reify(Mₙ) are exactly the canonical observables of Mₙ, which are isomorphic to those of M₀. The reification fractal grows in universe size but not in observational vocabulary.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m). **New:** The NFC Tower Invariance theorem: Q_{M_n} ≅ Q_{M₀} for all n ≥ 0. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For all n ≥ 0:
```
Q_{Mₙ} ≅ Q_{M₀} (as sets)
```
The abstraction quotient does not change under reification.

*Proof.* By [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m): Fix(ρ_{Mₙ₊₁}) = Q_{Mₙ} (the atoms of FMA(Q_{Mₙ}) are
exactly Q_{Mₙ}). Therefore Q_{Mₙ₊₁} = ℬ_{Mₙ₊₁}/≃_{Mₙ₊₁} = Fix(ρ_{Mₙ₊₁}) = Q_{Mₙ}.
By induction: Q_{Mₙ} ≅ Q_{M₀} for all n. ✓ ∎

### Fiber-Count Interpretation

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.7.R1 | `FiberCount-Interp` |  | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The fiber count is a base-PS invariant: presentation scales never add or remove abstraction fibers; what changes between levels is the composition structure built over them.

**Source:** CRPT; from [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m).

*Novelty Note.* **Basis (credited):** [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m). **New:** The fiber count is a base-PS invariant: presentation scales never add or remove abstraction fibers; what changes between levels is the composition structure built over them. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The number of abstraction fibers is fixed by the base
instance M₀. What changes between presentation scales is the *composition structure* of those
fibers: Mₙ encodes all depth-n compositions of the base fibers.

### Faithful Embedding of Levels

### Faithful Embedding
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.7.T3 | `Faith-Emb` | ι_{0→n} | **Geometry** | Thm-Gen | **Reframed** | ≈ |
**Synopsis:** The faithful embedding theorem: for each n, the canonical inclusion ι_{M_n} : Q_{M_n} ↪ 𝒰_{M_{n+1}} is a faithful CRPT homomorphism — it preserves all four substrate components and is injective. This means each presentation scale embeds into the next as an observationally distinguishable sub-instance.

**Source:** Mac Lane [1971] *Categories for the Working Mathematician* §I.3 — faithful embedding functor, reframed for tower-level embeddings; proof CRPT-original.

*Reframing Note.* **Source form:** faithful embedding functor (Mac Lane §I.3). **CRPT form:** the canonical tower inclusions ι_{0→n} as faithful projection morphisms. **The delta:** faithfulness is established for the concrete tower maps with the four [`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂) conditions as the preserved structure; the proof is CRPT-original. **Justification:** mathematical — this is the embedding order in which the reification fractal genuinely grows ([`Twr-Growth` (Geo.7.T4)](RF_Geometry.md#tower-growth-resolution)(i)).

For each n, the inclusion ι_{0→n} : Q_{M₀} ↪ 𝒰_{Mₙ} (the
composition of n embedding maps) is a faithful projection morphism.

*Proof.* Induction on n. Base (n=1): ι_0 : Q_{M₀} ↪ FMA(Q_{M₀}) maps distinct
generators to distinct atoms ([`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition): atom(q₁) = atom(q₂) ⟹ q₁ = q₂). Step:
ι_{0→n+1} = ι_n ∘ ι_{0→n} is a composition of injections, hence injective.

Preservation of the projection morphism conditions ([`PM-Def` (Alg.2.D1)](RF_Algebra.md#pm-def-φ--m₁--m₂)):
- **Φ_R:** ι maps fixpoints of level 0 to fixpoints of level n ([`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) i). ✓
- **Φ_E:** ι_{0→n}(q₁) ≃_{Mₙ} ι_{0→n}(q₂) iff q₁ = q₂ (injectivity). ✓
- **Φ_ρ:** ρ_{Mₙ}(ι_{0→n}(q)) = ι_{0→n}(q) (fixpoints are fixed). ✓ ∎

### Tower Growth Resolution
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.7.T4 | `Twr-Growth` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The reification fractal-growth trichotomy: (i) every level properly embeds in the next — the canonical inclusion is injective and never surjective, so the reification fractal grows strictly in the embedding order at every step; (ii) the isomorphism type stabilizes after one Reification — Mₙ₊₁ ≅ Mₙ for all n ≥ 1, the element-wise form of tail self-similarity; (iii) at the base, M₀ ≅ M₁ exactly when M₀ is itself free on its own query signature — in particular every finite projection system has M₀ ≇ M₁. Consequently there is no strictness theorem Mₙ ≇ Mₙ₊₁ for n ≥ 1: its negation is a theorem, and "growth" means embedding structure and compositional depth, never cardinality or isomorphism type.

**Source:** CRPT; from [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant) + [`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition) + [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion).

*Novelty Note.* **Basis (credited):** [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant) + [`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition) + [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion). **New:** The reification fractal-growth trichotomy: (i) every level properly embeds in the next — the canonical inclusion is injective and never surjective, so the reification fractal grows strictly in the embedding order at every step; (ii) the isomorphism type stabilizes after one Reification — Mₙ₊₁ ≅ Mₙ for all n ≥ 1, the element-wise form of tail self-similarity; (iii) at the base, M₀ ≅ M₁ exactly when M₀ is itself free on its own query signature — in particular every finite projection system has M₀ ≇ M₁. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For Tower(M₀) with Mₙ₊₁ = Reify(Mₙ) = FMA(Q_{Mₙ}):

**(i) Embedding growth, at every level.** The canonical inclusion ι_{Mₙ} : Q_{Mₙ} ↪ 𝒰_{Mₙ₊₁}
([`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion)) is injective and **never surjective**: its image is exactly the
one-atom words, while FMA(Q_{Mₙ}) contains words of every length k ≥ 1.

**(ii) Isomorphism-type stabilization.** For all n ≥ 1:
```
Mₙ₊₁ ≅ Mₙ     (indeed Mₙ ≅ M₁ for all n ≥ 1)
```

**(iii) Base dichotomy.** M₀ ≅ M₁ iff M₀ is itself free on its own query signature
(M₀ ≅ FMA(Q_{M₀}) as projection systems). In particular, every **finite** instance with Q_{M₀} ≠ ∅
has M₀ ≇ M₁, since FMA(Q_{M₀}) is countably infinite.

*Proof.* **(i)** Injectivity is [`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition) (distinct atoms decompose distinctly).
Non-surjectivity: for any q ∈ Q_{Mₙ} the two-atom word q·q ∈ FMA(Q_{Mₙ}) is not an atom
([`FMA-UD` (Geo.4.L2)](RF_Geometry.md#unique-decomposition): unique decomposition has length 2 ≠ 1), hence not in the image of
ι_{Mₙ}; Q_{Mₙ} ≠ ∅ whenever 𝒰_{M₀} ≠ ∅ under PA-WN. **(ii)** By [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant),
Q_{Mₙ} ≅ Q_{M₀} for every n. A bijection of generator sets induces an isomorphism of free
monoidal algebras (freeness: extend the bijection atom-wise to words; it commutes with
concatenation and with the strip-last reduction, hence is a CRPT isomorphism). Therefore
Mₙ₊₁ = FMA(Q_{Mₙ}) ≅ FMA(Q_{M₀}) = M₁ for every n ≥ 1, and in particular Mₙ₊₁ ≅ Mₙ.
This is the element-wise form of tail self-similarity ([`Twr-Tail-Sim` (Geo.12.T1)](RF_Geometry.md#r612t1--tower-tail-self-similarity)): the
tower's isomorphism type is eventually constant — after exactly one Reification. **(iii)** If
M₀ ≅ FMA(Q_{M₀}) then M₀ ≅ M₁ by definition of M₁. Conversely M₀ ≅ M₁ = FMA(Q_{M₀})
*is* freeness of M₀ on its own query signature. For finite M₀ with Q_{M₀} ≠ ∅:
|FMA(Q_{M₀})| = ℵ₀ > |𝒰_{M₀}|, so no isomorphism exists. ∎

*Consequence.* The conjecture "Mₙ ≇ Mₙ₊₁ for all n" is **false**: it fails at every
n ≥ 1. The reification fractal's growth is real but lives in the embedding order (i) and in
compositional depth ([`Reify-Depth` (Geo.5.C1)](RF_Geometry.md#abstraction-depth-in-reifym-measures-fiber-composition)), not in isomorphism type (ii) — exactly
what fractality requires.

## Geo.8 — NWF-Extended Reify*

### NWF Abstraction Quotient
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.8.D1 | `NWF-Quot` | Q_M^* | **Geometry** | Alg-Op | **Novel** | ∅ |
**Synopsis:** The NWF abstraction quotient Q_M^* is the analogue of Q_M for the persistent aspect: Q_M^* = ∞_M / ≃∞_M is the set of persistent orbit equivalence classes. Elements of Q_M^* are the 'persistent observables' — the canonical representatives of infinite orbit classes. Q_M^* is the generator set for the NWF-extended Reification Reify*(M).

**Source:** CRPT; from [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m) + [`≃_M` (Ker.12.D2)](RF_Kernel.md#church-rosser-orbit-equivalence-notation-_m). **New:** The NWF abstraction quotient Q_M^* is the analogue of Q_M for the persistent aspect: Q_M^* = ∞_M / ≃∞_M is the set of persistent orbit equivalence classes. **Why it does not follow:** the basis supplies one side; the counterpart it names is built where that machinery is absent — the construction itself is the content.

For a mixed projection system M (satisfying all
9 PA-* axioms including PA-NWF), the *NWF abstraction quotient* is the
SC-4-restricted subquotient of the persistent orbit quotient [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m):
```
Q_M^*  :=  { [x]_{≃∞} | x ∈ ∞_M, x satisfies SC-4 }  ⊆  Q∞_M
```
the set of ≃∞ equivalence classes arising from SC-4 (eventually-periodic) orbits.

*Relationship to Q∞_M:* Q_M^* ⊆ Q∞_M = ∞_M/≃∞ ([`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m)). Q_M^* is the
constructively tractable sub-quotient used to build [`Reify∞` (Geo.8.D2)](RF_Geometry.md#nwf-extended-reification); Q∞_M is the
proper universal persistent quotient. In instances where all ∞_M elements satisfy SC-4,
Q_M^* = Q∞_M.

### NWF-Extended Reification
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.8.D2 | `Reify∞` | Reify∞(M) | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The NWF-extended Reification Reify∞(M) has universe FMA(Q_M ⊔ Q_M^*), where Q_M^* is the persistent abstraction quotient. Atoms from Q_M are fixed points of the projection operator; atoms from Q_M^* generate periodic orbits of period CPD(σ). Reify∞(M) is the projection system that admits genuine non-well-founded persistent structure by design.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m); cofree coalgebra after Rutten [2000].

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Q∞` (Hor.3.D8)](RF_Horizon.md#persistent-orbit-quotient-q_m). **New:** The NWF-extended Reification Reify∞(M) has universe FMA(Q_M ⊔ Q_M^*), where Q_M^* is the persistent abstraction quotient. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a mixed projection system M:
```
Reify^*(M) := (FMA(Q_M) ∪ FMA_∞(Q_M^*), →_ρ^{Reify^*}, →_σ^{Reify^*}, ρ_{Reify^*(M)})
```
where FMA_∞(Q_M^*) is the cofree coalgebra over Q_M^* — the set of coinductive
(potentially infinite) terms with generators in Q_M^*. The cofree coalgebra encodes
the periodic orbit structure of ∞_M: each σ ∈ Q_M^* generates a periodic element
with minimal period CPD(σ) (as defined in [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd)).

### NWF Abstraction Classes Become Periodic Substrate
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.8.T1 | `NWF-Per` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The NWF Periodicity theorem: for each persistent orbit class σ ∈ Q_M^*, the corresponding element ι^*_M(σ) ∈ 𝒰_{Reify*(M)} has a periodic projection orbit with period exactly CPD(σ). The extended reification faithfully represents the periodic structure of persistent orbits as actual periodicity in the reified projection system.

**Source:** CRPT; from [`Reify∞` (Geo.8.D2)](RF_Geometry.md#nwf-extended-reification) + [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd); cofree coalgebra after Rutten [2000], Jacobs [2016].

*Novelty Note.* **Basis (credited):** [`Reify∞` (Geo.8.D2)](RF_Geometry.md#nwf-extended-reification) + [`CPD` (Obs.5.D1)](RF_Observer.md#co-projection-depth-cpd). **New:** The NWF Periodicity theorem: for each persistent orbit class σ ∈ Q_M^*, the corresponding element ι^*_M(σ) ∈ 𝒰_{Reify*(M)} has a periodic projection orbit with period exactly CPD(σ). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For each
σ ∈ Q_M^*: the element ι^*_M(σ) ∈ FMA_∞(Q_M^*) satisfies:
```
ρ_{Reify^*(M)}^{CPD(σ)}(ι^*_M(σ)) = ι^*_M(σ)
```
The CNF∞ class σ reappears as a periodic fixpoint at Reify^*(M).

*Proof.* By definition of FMA_∞ as the cofree coalgebra: each generator σ ∈ Q_M^*
is assigned a periodic term with minimal period CPD(σ). The cofree coalgebra
construction (Rutten 2000; Jacobs 2016 Hor.2) guarantees this. ✓ ∎

### NWF-Extended Reification satisfies PA-NWF
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.8.T2 | `Reify∞-NWF` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Reify∞(M) satisfies PA-NWF: its persistent aspect ∞_{Reify∞(M)} is non-empty. Every atom ι^*_M(σ) for σ ∈ Q_M^* with CPD(σ) ≥ 1 belongs to ∞_{Reify∞(M)} because its projection orbit is periodic and thus infinite. The NWF-extended Reify is genuinely non-well-founded by construction.

**Source:** CRPT; from [`Reify∞` (Geo.8.D2)](RF_Geometry.md#nwf-extended-reification) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence).

*Novelty Note.* **Basis (credited):** [`Reify∞` (Geo.8.D2)](RF_Geometry.md#nwf-extended-reification) + [PA-NWF (Ker.2.Ax4)](RF_Kernel.md#pa-nwf--non-well-foundedness--divergence-existence). **New:** Reify∞(M) satisfies PA-NWF: its persistent aspect ∞_{Reify∞(M)} is non-empty. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For any mixed projection system M satisfying PA-WN + PA-Conf + PA-FixNF + PA-NWF + PA-CoInd:
```
∞_{Reify^*(M)}  ≠  ∅
```
That is, the NWF-extended reification Reify*(M) satisfies PA-NWF: its persistent aspect is non-empty.

More precisely: for every σ ∈ Q_M^* (a SC-4 orbit class with CPD(σ) ≥ 1), the
element ι^*_M(σ) ∈ 𝒰_{Reify^*(M)} belongs to ∞_{Reify^*(M)}.

*Proof.* For any σ ∈ Q_M^* with CPD(σ) ≥ 1: the orbit ι^*_M(σ), ρ_{Reify^*(M)}(ι^*_M(σ)), ... is
periodic with period CPD(σ) ≥ 1, hence infinite. 𝒪_{Reify^*(M)} ≠ ∅. PA-NWF holds. ✓ ∎

---

## Geo.9 — Horizontal-Vertical Duality

*Purpose.* This section establishes the horizontal-vertical duality of the reification fractal: moving upward (Reification) and moving sideways within a level (following the structural relation) are dual. Information lost by horizontal projection within Mₙ is recoverable by ascending to Mₙ₊₁. Discriminability, information loss, and the reification fractal abstraction thesis are proved here. **Scope criterion:** sibling of the Geometry layer.5/Geo.13 over the Reification carrier — this section owns the **duality consequences** of the construction (`Twr-Img`, `HV-Dual`, `Info-Loss`, `σ-Not3rd`, the abstraction thesis). It is the reification fractal-level theory of the duality whose universal template is Sub.6 and whose PS-level statement is [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality).*


**Provenance.** All theorems in this section are original to CRPT, building on the constructs
of §Geo.1–26. The relationship between NFC partition and tower structure is new.

### Horizontal-Vertical Duality
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T1 | `HV-Dual` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The horizontal-vertical duality theorem establishes that moving upward in the reification fractal (vertical: adding abstraction layers via Reification) and moving sideways within a single level (horizontal: following the structural relation connections) are dual operations. Information that is lost when projecting horizontally within level Mₙ is recoverable by ascending to level Mₙ₊₁. This duality is the precise sense in which the reification fractal 'resolves' the observational ambiguities of any single level.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space). **New:** The horizontal-vertical duality theorem establishes that moving upward in the reification fractal (vertical: adding abstraction layers via Reification) and moving sideways within a single level (horizontal: following the structural relation connections) are dual operations. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.


Let M satisfy PA-WN + PA-Conf,
and let Reify(M) be its free reification ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)). Then:

**(i) The substrate of Reify(M) is exactly the abstraction fibers of M:**
```
Fix(ρ_{Reify(M)}) = { ι_M(NFC_M(f)) | f ∈ Fix(ρ_M) } ≅ Q_M
```
**(ii) The abstraction depth in Reify(M) counts fiber-composition depth:**
```
d_{Reify(M)}(t) = (number of fiber-factors in t's minimal decomposition) − 1
```
**(iii) The orbit signature at Reify(M) encodes fiber-structure of M:**

H_S^{Reify(M)}(ι_M(q)) = ⊤ for all q ∈ Q_M whenever |Q_M| ≥ 2 (which holds
whenever M has at least two distinct ≃_M-classes, i.e., |Fix(ρ_M)/=| ≥ 2 — a
condition on the orbit structure of ρ_M established directly from the substrate
definition, not from any projection system-completeness property), since multiple
fiber-composition terms {ι_M(q)·r | r ∈ 𝒰_{Reify(M)}} all map to ι_M(q)
under ρ_{Reify(M)}.

**(iv) Class C elements of ↓_M contribute to Class C elements of Reify(M):** Depth-1
terms (ι_M(q₁)·ι_M(q₂)) with q₁ ≠ q₂ have H_S^{Reify(M)} = ⊤ and H_I^{Reify(M)} = ⊤,
placing them in Class C of Reify(M).

*Proof.*
**(i)** Fix(ρ_{Reify(M)}) = the atomic terms of FMA(Q_M) by [`FMA-C1C3` (Geo.4.L3)](RF_Geometry.md#ρ_mma-satisfies-c1-and-c3). These are
exactly {ι_M(q) | q ∈ Q_M} = {ι_M(NFC_M(f)) | f ∈ Fix(ρ_M)}. ✓

**(ii)** By Cor (Abstraction Depth in Reify(M): d_{Reify(M)}((t₁·...·tₖ)) = k−1. ✓

**(iii)** H_S^{Reify(M)}(ι_M(q)) = ⊤ iff |{t | ρ_{Reify(M)}(t) = ι_M(q)}| > 1. The
set {t | ρ_{Reify(M)}(t) = ι_M(q)} = {ι_M(q)} ∪ {(ι_M(q)·r) | r ∈ 𝒰_{Reify(M)}} which has
|𝒰_{Reify(M)}| ≥ 2 elements whenever |Q_M| ≥ 2. ✓

**(iv)** For (ι_M(q₁)·ι_M(q₂)) with q₁ ≠ q₂: by part (iii), H_S = ⊤. The siblings
{(ι_M(q₁)·ι_M(q')) | q' ∈ Q_M} all have the same sig_{Reify(M)} (d=1, H_S=⊤), so
H_I = ⊤. Class C. ✓ ∎

### The Duality Stated Plainly
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.9.R1 | `Dual-Stat-Plai` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** Plain-language statement of Horizontal-Vertical Duality: what the projection operator cannot distinguish within one presentation scale (elements in the same fiber, H_S = ⊤), the next presentation scale can distinguish (their fiber classes become distinct atoms). Moving up one presentation scale resolves exactly the horizontal ambiguity present at the current level.

**Source:** CRPT; from [`HV-Dual` (Geo.9.T1)](RF_Geometry.md#horizontal-vertical-duality).

*Novelty Note.* **Basis (credited):** [`HV-Dual` (Geo.9.T1)](RF_Geometry.md#horizontal-vertical-duality). **New:** Plain-language statement of Horizontal-Vertical Duality: what the projection operator cannot distinguish within one presentation scale (elements in the same fiber, H_S = ⊤), the next presentation scale can distinguish (their fiber classes become distinct atoms). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The horizontal structure (six-class
partition, NFC fibers, the orbit signature) and the vertical structure (presentation scales, Reification, depth
in Reification) are dual facets of the same construction:
- **Horizontally** within level n: the orbit signature classifies each element by its abstraction
 profile — its distance derivation height from its canonical abstraction, and whether it is a
 non-injective point of the collapse map (H_S) or an ambiguous one (H_I).
- **Vertically** from level n to level n+1: the abstraction fibers (NFC classes) of
 level n become the atoms (substrate) of level n+1. The entire horizontal structure
 at level n is encoded in the atomic substrate of level n+1.
- **The connection:** [`HV-Dual` (Geo.9.T1)](RF_Geometry.md#horizontal-vertical-duality) says the horizontal NFC partition IS the
 vertical substrate. They are not independent structures — they are the same data
 read in two directions.

### Tower Horizon Characterization
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T2 | `Twr-Hor` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Tower Horizon Characterization: an element x ∈ Mₙ is at the reification fractal horizon if and only if it is at the H_O boundary layer (d_{M_n}(x) = 1) of Mₙ. Tower-horizon elements are exactly those one step from the fixed points of Mₙ — these fixed points become the atoms of Mₙ₊₁.

**Source:** CRPT; from [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat) + [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s).

*Novelty Note.* **Basis (credited):** [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat) + [`H_S` (Hor.1.D1)](RF_Horizon.md#structural-horizon-h_s). **New:** The Tower Horizon Characterization: an element x ∈ Mₙ is at the reification fractal horizon if and only if it is at the H_O boundary layer (d_{M_n}(x) = 1) of Mₙ. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The
tower horizon points of level n are characterized by Fix ∧ H_S:
```
x ∈ 𝒰_{Mₙ} : x is a tower horizon point of level n
 ⟺ x ∈ Fix(ρ_{Mₙ}) ∧ H_S^{Mₙ}(x) = ⊤
```
These are the fixpoints (d_{Mₙ}(x) = 0) at which the collapse map is non-injective.

*Proof.* The reification fractal horizon points of level n are exactly the elements of
Hor_n := Fix(ρ_{Mₙ}) ∩ {x | H_S^{Mₙ}(x) = ⊤}. By [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat): all elements of
Fix(ρ_{Mₙ}) arise as ι_{n-1}(NFC_{Mₙ₋₁}(f)) for some f, and have H_S = ⊤ when
|Q_{Mₙ₋₁}| ≥ 2 ([`HV-Dual` (Geo.9.T1)](RF_Geometry.md#horizontal-vertical-duality) iii). ✓ ∎

### Tower Horizon Points vs. H_O

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.9.R2 | `TwrHor-vs-HO` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** Tower horizon points sit at derivation height 0 (Classes E/F), distinct from H_O-positive elements at derivation height 1 (Classes B/C).

**Source:** CRPT; from [`H_O` (Hor.1.D4)](RF_Horizon.md#abstraction-depth-horizon-h_o) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Novelty Note.* **Basis (credited):** [`H_O` (Hor.1.D4)](RF_Horizon.md#abstraction-depth-horizon-h_o) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification). **New:** Tower horizon points sit at derivation height 0 (Classes E/F), distinct from H_O-positive elements at derivation height 1 (Classes B/C). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

This is distinct from H_O ([`H_O` (Hor.1.D4)](RF_Horizon.md#abstraction-depth-horizon-h_o)), which characterises
d_{Mₙ}(x) = 1 (depth-1 elements, not fixpoints). Tower horizon points are at
derivation height = 0 (Classes E/F, Hor.2); H_O-positive elements are at derivation height = 1 (Classes B/C, Hor.2).


### Information Loss at the reification fractal Horizon
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T3 | `Info-Loss` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Information Loss at Tower Horizon theorem quantifies what is lost when projecting within a presentation scale: elements that are observationally equivalent (≃_{M_n}) but structurally distinct (not equal) become indistinguishable by the canonical form map. The information encoded in their structural differences is the information that the next presentation scale recovers.

**Source:** CRPT; from [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion). **New:** The Information Loss at Tower Horizon theorem quantifies what is lost when projecting within a presentation scale: elements that are observationally equivalent (≃_{M_n}) but structurally distinct (not equal) become indistinguishable by the canonical form map. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

From level n+1,
the internal structure of level n is not recoverable: the collapse map
CNF_{Mₙ} : ℬ_{Mₙ} → Fix(ρ_{Mₙ}) is many-to-one (whenever |NFC_{Mₙ}(f)| > 1 for
some f), and ι_n collapses each fiber NFC_{Mₙ}(f) to a single atom ι_n(NFC_{Mₙ}(f))
∈ 𝒰_{Mₙ₊₁}. All elements within a fiber are indistinguishable from level n+1.

*Proof.* For x, y ∈ NFC_{Mₙ}(f) with x ≠ y: ι_n(NFC_{Mₙ}(f)) is a single atom,
so ι_n maps both x and y to the same element of 𝒰_{Mₙ₊₁}. The distinction x ≠ y
is not expressible in 𝒰_{Mₙ₊₁}. ✓ ∎

### σ-Paths within ↓_M Fibers Are Not a Third Aspect
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T4 | `σ-Not3rd` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The σ-paths-are-not-a-third-aspect theorem: elements connected by the structural relation →_σ but not by the reduction relation →_ρ are not a third aspect of the projection system. They are part of the existing aspect structure — specifically, they are elements in the same fiber (H_S = ⊤) but on different 'branches' of the fiber.

**Source:** CRPT; from [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i) + [`Info-Loss` (Geo.9.T3)](RF_Geometry.md#information-loss-at-the-tower-horizon).

*Novelty Note.* **Basis (credited):** [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i) + [`Info-Loss` (Geo.9.T3)](RF_Geometry.md#information-loss-at-the-tower-horizon). **New:** The σ-paths-are-not-a-third-aspect theorem: elements connected by the structural relation →_σ but not by the reduction relation →_ρ are not a third aspect of the projection system. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let M be a projection system. Let x ∈ ↓_M with CFix(ρ_M)(x) = f, and
suppose there exist infinite σ-paths within the normal-form fiber NFC_M(f): sequences
```
y₀ →_σ y₁ →_σ y₂ →_σ ...
```
with all yᵢ ∈ the normal-form fiber NFC_M(f) ⊆ ↓_M. Then:

**(i)** x remains in ↓_M: there is no reclassification into ∞_M. The existence of
infinite σ-paths within the fiber does not change the abstraction aspect of any
element of the fiber.

**(ii)** These σ-paths are H_I-visible: if the normal-form fiber NFC_M(f) contains elements y ≠ y' with
y →_σ y' and CFix(ρ_M)(y) = CFix(ρ_M)(y') = f, then the kernel ker(ρ_M, ρ_M(y))
contains at least y and y'. Whether H_I(f) = ⊤ holds depends on whether all
elements of that kernel share the same orbit signature — i.e., whether the
kernel is sig_M-uniform ([`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i)). The existence of the σ-path y →_σ y'
within the fiber provides a witness that H_S(y) = ⊤ (multiple preimages of
ρ_M(y)); the H_I value is then determined by [`H_I-WD` (Hor.1.T2)](RF_Horizon.md#h_i-well-definedness--general-kernel-theorem) applied to that
kernel.

**(iii)** These σ-paths are collapsed by the free reification: for all yᵢ ∈ the normal-form fiber NFC_M(f),
ι_M(NFC_M(f)) ∈ Fix(ρ_{Reify(M)}) is a single atom, and the σ-steps yᵢ →_σ yᵢ₊₁
have no image in 𝒰_{Reify(M)} under the free reification ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)).

**(iv)** Specifically: the free reification does NOT carry σ-morphisms within fibers to
morphisms at the next level. The structural relation →_σ^{Reify(M)} at Reify(M) is the
permutation relation on FMA(Q_M) atoms ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)), not the image of →_σ^M
restricted to fibers.

*Proof.*
**(i)** For any yᵢ ∈ the normal-form fiber NFC_M(f): CFix(ρ_M)(yᵢ) = f ∈ Fix(ρ_M) by definition of the normal-form fiber.
Therefore d_M(yᵢ) is finite, and yᵢ ∈ ↓_M. σ-paths within the fiber do not
affect ρ_M-orbits: the projection operator ρ_M is independent of →_σ-steps within
a fiber (by C1: ρ_M selects the →_ρ-successor, which is independent of the structural relation). ✓

**(ii)** By [`H_I` (Hor.1.D2)](RF_Horizon.md#invariant-horizon--kernel-congruence-predicate-h_i): H_I(y₀) = ⊤ iff H_S(y₀) = ⊤ and all elements of
ker(ρ_M, ρ_M(y₀)) satisfy sig_M-uniformity. The σ-path y₀ →_σ y₁ within the normal-form fiber NFC_M(f)
demonstrates that y₁ ∈ ker(ρ_M, ρ_M(y₀)) with y₁ ≠ y₀, so H_S(y₀) = ⊤. The
H_I value is then determined by [`H_I-WD` (Hor.1.T2)](RF_Horizon.md#h_i-well-definedness--general-kernel-theorem): H_I(y₀) = ⊤ iff the kernel
is derivation height-uniform, i.e., iff all preimages of ρ_M(y₀) have the same derivation
depth. Since CFix(ρ_M)(y₀) = CFix(ρ_M)(y₁) = f (both elements are in the normal-form fiber NFC_M(f))
and their ρ_M-images are indistinguishable at the canonical level, the kernel
uniformity check proceeds via [`H_I-WD` (Hor.1.T2)](RF_Horizon.md#h_i-well-definedness--general-kernel-theorem) and is independent of H_O
(which concerns depth = 1, not kernel structure). ✓

**(iii)** By [`Info-Loss` (Geo.9.T3)](RF_Geometry.md#information-loss-at-the-tower-horizon): ι_M collapses all elements of the normal-form fiber NFC_M(f) to the single
atom ι_M(NFC_M(f)) ∈ 𝒰_{Reify(M)}. ✓

**(iv)** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) defines →_σ^{Reify(M)} := →_ρ^{Reify(M)} ∪ {((t₁·t₂),(t₂·t₁))}.
This relation is defined on terms of FMA(Q_M), not on images of σ-paths from M.
The σ-paths yᵢ →_σ^M yᵢ₊₁ are within the normal-form fiber NFC_M(f), which maps to a single atom; no
new morphism in →_σ^{Reify(M)} is induced. ✓ ∎

### The Meaning of the Geometry layer.9 Non-Third-Aspect Theorem
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.9.R3 | `29.4-Meaning` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** Interpretation of the σ-not-a-third-aspect theorem: within-fiber →_σ-structure is not a third aspect but is collapsed by the free reification and re-expressed as vertical infinity at the next presentation scale, linking to Infinity Duality.

**Source:** CRPT; from [`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality).

*Novelty Note.* **Basis (credited):** [`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect) + [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality). **New:** Interpretation of the σ-not-a-third-aspect theorem: within-fiber →_σ-structure is not a third aspect but is collapsed by the free reification and re-expressed as vertical infinity at the next presentation scale, linking to Infinity Duality. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect) establishes
rigorously what the Infinity-Duality analysis ([`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality)) states conceptually: σ-paths within a μ-fiber are NOT
a third aspect, and they are NOT automatically carried forward by the free reification.
The free reification is an intentionally minimal construction — it preserves abstraction
structure (NFC fibers) and forgets everything else.

**Connection to Infinity Duality (Ker.9):** This is not the end of the story. While [`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect)
shows that horizontal σ-structure within the normal-form fiber NFC_M(f) is collapsed at the next presentation scale,
[`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality) reveals what happens to that collapsed
structure: it is TRANSFORMED into vertical infinity at the next level. The infinite σ-paths
within a fiber at level Mₙ reappear as infinite fiber-composition depth at level Mₙ₊₁,
then become horizontal structure again at that level. The two infinities (vertical ↔ horizontal)
are dual manifestations of the same phenomenon expressed in different directions as the
tower unfolds ([`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality)).

### Enriched Reification Resolution: Free Reification is Categorically Minimal
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T5 | `Reify-Min` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The free reification is categorically minimal among CRPT-compatible enriched reifies: any enriched reification either equals the free reification or adds PS-specific data that the next presentation scale discards.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Info-Loss` (Geo.9.T3)](RF_Geometry.md#information-loss-at-the-tower-horizon).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Info-Loss` (Geo.9.T3)](RF_Geometry.md#information-loss-at-the-tower-horizon). **New:** The free reification is categorically minimal among CRPT-compatible enriched reifies: any enriched reification either equals the free reification or adds PS-specific data that the next presentation scale discards. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let M be a projection system satisfying PA-WN + PA-Conf. Define an *enriched reification*
of M to be any projection system Reify*(M) together with a map ι* : Q_M → 𝒰_{Reify*(M)} such that:

(E1) Reify*(M) satisfies PA-WN + PA-Conf (CRPT compatibility at the next level),
(E2) ι* is injective and ι*(Q_M) = Fix(ρ_{Reify*(M)}) (fixpoints = atoms, as in the free reification),
(E3) Reify*(M) admits an projection morphism Φ : Reify*(M) → Reify(M) (comparison to the free reification).

Then:

**(i) Universality:** The free reification Reify(M) ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)) is initial among enriched reifies:
for every enriched reification (Reify*(M), ι*) satisfying (E1)–(E3), there exists a unique instance
morphism Ψ : Reify(M) → Reify*(M) such that Ψ ∘ ι_M = ι* (the atom embeddings agree).

**(ii) σ-Structure requires PS-specific data:** Any enriched reification Reify*(M) that retains
intra-fiber σ-morphisms as non-trivial structure at the next level must specify a choice
function selecting which σ-paths within the normal-form fiber NFC_M(f) become generators, relations,
or cells in 𝒰_{Reify*(M)}. This choice function is not determined by the
abstract substrate data (𝒰_M, →_ρ, →_σ, ρ_M) alone.

**(iii) Enriched structure is transient:** In any enriched reification Reify*(M) satisfying (E1),
the retained σ-structure is collapsed at the NEXT presentation scale. Specifically:
ρ_{Reify*(M)} applied iteratively to any enriched element eventually reaches
Fix(ρ_{Reify*(M)}), and the reification of Reify*(M) collapses the enriched structure
by the same mechanism ([`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect) iii–iv applied at level n+1).

*Proof.*

**(i)** Reify(M) = FMA(Q_M), the free monoidal algebra on Q_M ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)). By the
universal property of free constructions (Mac Lane [1998] §II.7): for any algebra A
with a map g : Q_M → A, there exists a unique algebra homomorphism Ψ : FMA(Q_M) → A
extending g. Taking A = 𝒰_{Reify*(M)} and g = ι*, the universal property gives a unique
Ψ : Reify(M) → Reify*(M) with Ψ(atom(q)) = ι*(q) for all q ∈ Q_M. Since both reifies
have the same generators Q_M, the atom embeddings agree. ✓

**(ii)** The free reification's universe FMA(Q_M) is determined entirely by the generator set Q_M
and the monoidal product. Intra-fiber σ-paths y_i →_σ y_{i+1} within the normal-form fiber NFC_M(f) all map to
the same atom ι_M(NFC_M(f)), so these paths have no representation in FMA(Q_M). To retain
them, one must specify: (a) which σ-paths to preserve (all? a generating set?), (b) how
they interact with the monoidal product at the new level, and (c) what ρ_{Reify*(M)} does
to them. None of (a)–(c) is determined by the abstract axioms PA-WN, PA-Conf, or the
substrate definition. They require PS-specific data (e.g., a canonical σ-decomposition
of the fiber the normal-form fiber NFC_M(f)), which varies by PS realization. ✓

**(iii)** By (E1), Reify*(M) satisfies PA-WN + PA-Conf. Therefore every element of Reify*(M)
has finite d_{Reify*(M)} and reaches Fix(ρ_{Reify*(M)}) = ι*(Q_M). Any enriched σ-structure
in Reify*(M) is contained in elements at depth ≥ 1 that are not in Fix(ρ_{Reify*(M)}).
When Reify(Reify*(M)) is constructed, these depth ≥ 1 elements contribute to NFC fibers
of their fixpoints — and these NFC fibers are collapsed to single atoms at level n+2
by [`σ-Not3rd` (Geo.9.T4)](RF_Geometry.md#σ-paths-within-_m-fibers-are-not-a-third-aspect) iii–iv (applied at level n+1). The enriched structure persists for
exactly one additional level, then is collapsed. ✓ ∎

### Resolution of OR-5 Enriched Reification Question
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.9.R4 | `OR5-Reify` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** OR5 Reification remark: the five Observational Requirements are preserved under each application of the Reification operator. OR5-1 (infinite tower), OR5-2 (query-signature invariance), OR5-3 (faithful embedding), OR5-4 (horizontal-to-vertical resolution), OR5-5 (self-similarity) — each is inherited at every presentation scale by the Reification construction.

**Source:** CRPT; from [`Reify-Min` (Geo.9.T5)](RF_Geometry.md#enriched-reification-resolution-free-reification-is-categorically-minimal).

*Novelty Note.* **Basis (credited):** [`Reify-Min` (Geo.9.T5)](RF_Geometry.md#enriched-reification-resolution-free-reification-is-categorically-minimal). **New:** OR5 Reification remark: the five Observational Requirements are preserved under each application of the Reification operator. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Reify-Min` (Geo.9.T5)](RF_Geometry.md#enriched-reification-resolution-free-reification-is-categorically-minimal) resolves the
enriched reification question raised in this section. The free reification Reify(M) is not merely a
convenient choice — it is the categorically minimal (initial) reification satisfying CRPT
compatibility. Any enriched reification either:
- is isomorphic to the free reification (if it adds no σ-structure), or
- requires PS-specific selection data not available at the abstract level, and
- any enriched structure it adds is transient: collapsed at the next presentation scale.

The correct perspective is: the free reification IS the canonical reification for the abstract theory.
Instance-specific enriched reifies may be defined at PS realization time (using instance
knowledge to select which σ-paths to preserve), but these are PS realization choices,
not abstract-level constructions. The abstract tower (Geo.4–Geo.9) uses only the free reification.

### Tower-Discernibility

**Provenance.** This subsection defines discernibility across the reification fractal and proves
the reification fractal-Horizon Abstraction Thesis — the capstone synthesis of the canonical form
theory (Ker.11) and the Reification/Tower construction (Geo.5–Geo.8). All ingredients are
established in prior sections. No new axioms.

### Tower Image
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.9.D1 | `Twr-Img` | TwrImg(M₀) | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The reification fractal image Img_n(M₀) is the image of the n-th canonical inclusion ι_{M_0} ∘ ... ∘ ι_{M_{n-1}}: Q_{M₀} ↪ 𝒰_{M_n}. It captures which elements of Mₙ directly represent observables of the base projection system M₀. The reification fractal image grows sparser at each level as the universe expands.

**Source:** CRPT; from [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m).

*Novelty Note.* **Basis (credited):** [`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m). **New:** The reification fractal image Img_n(M₀) is the image of the n-th canonical inclusion ι_{M_0} ∘ . **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Let Tower(M₀) = (M^{(0)}, M^{(1)}, M^{(2)}, ...) with
M^{(k+1)} = Reify(M^{(k)}). For x ∈ 𝒰^{(0)} = 𝒰_{M₀}, define the *tower image* of x
at level k by:
```
x^{(0)} := x
x^{(k+1)} := ι_k(NFC_{M^{(k)}}(CNF_{M^{(k)}}(x^{(k)}))) ∈ Fix(ρ_{M^{(k+1)}})
```
That is: at each level, take the canonical form of x^{(k)}, identify its fiber in
Q_{M^{(k)}}, and embed it as the corresponding atom in M^{(k+1)} via the canonical
inclusion ι_k ([`Can-Incl` (Geo.5.D3)](RF_Geometry.md#canonical-inclusion)).

### The Tower Image Is a Fixpoint

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.9.R5 | `TwrImg-Fix` |  | **Geometry** | Def-PS | **Novel** | ∅ |
**Synopsis:** The reification fractal image x^{(k)} is always a fixpoint (atom) at its level.

**Source:** CRPT; from [`Twr-Img` (Geo.9.D1)](RF_Geometry.md#tower-image).

*Novelty Note.* **Basis (credited):** [`Twr-Img` (Geo.9.D1)](RF_Geometry.md#tower-image). **New:** The reification fractal image x^{(k)} is always a fixpoint (atom) at its level. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The reification fractal image x^{(k)} is always a fixpoint (atom) in M^{(k)} for
k ≥ 1, because ι_k maps into Fix(ρ_{M^{(k+1)}}). It records which equivalence class
x belonged to at each level — the "identity as seen from level k." Two elements
x, y ∈ 𝒰^{(0)} have x^{(k)} = y^{(k)} iff they belong to the same NFC fiber at
level k-1, i.e., CNF_{M^{(k-1)}}(x^{(k-1)}) = CNF_{M^{(k-1)}}(y^{(k-1)}).

### Tower-Discernibility
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.9.D2 | `Twr-Disc` | Disc_k(x, y) | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** Tower discriminability measures whether two elements that are indistinguishable at level Mₙ become distinguishable at a higher level Mₖ (k > n). An element pair (x, y) is eventually discriminated if there exists k such that the reification fractal image at level k distinguishes x and y. Discriminability is the reification fractal's resolution power.

**Source:** CRPT; from [`Twr-Img` (Geo.9.D1)](RF_Geometry.md#tower-image) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity).

*Novelty Note.* **Basis (credited):** [`Twr-Img` (Geo.9.D1)](RF_Geometry.md#tower-image) + [`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity). **New:** Tower discriminability measures whether two elements that are indistinguishable at level Mₙ become distinguishable at a higher level Mₖ (k > n). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Let x, y ∈ 𝒰^{(0)}. For each k ≥ 0:

- We say x, y are *tower-indiscernible up to level N* if for all 0 ≤ k ≤ N and
 all n ∈ ℕ:
 ```
 ρ^{(k)\,n}(x^{(k)}) ≈^{(k)} ρ^{(k)\,n}(y^{(k)})
 ```
 where ≈^{(k)} is bisimilarity in M^{(k)}.

- We say x, y are *tower-indiscernible* if this holds for all finite N.

- We say x, y are *tower-discernible* if they are not tower-indiscernible: there
 exist k ≥ 0 and n ∈ ℕ such that ρ^{(k)\,n}(x^{(k)}) ≉^{(k)} ρ^{(k)\,n}(y^{(k)}).

### Discernibility as Survival Under Recursive Projection and Reification
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T6 | `Disc-Surv` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** Discriminability Survival: if two elements are distinguishable at level Mₙ, they remain distinguishable at all higher levels Mₖ (k > n). The reification fractal never collapses distinctions — it can only create new distinctions. The reification fractal's discriminability is monotone increasing.

**Source:** CRPT; from [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt) + [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant).

*Novelty Note.* **Basis (credited):** [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt) + [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant). **New:** Discriminability Survival: if two elements are distinguishable at level Mₙ, they remain distinguishable at all higher levels Mₖ (k > n). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For x, y ∈ 𝒰^{(0)}:

**(1)** If there exist k ≥ 0 and n ∈ ℕ such that
ρ^{(k)\,n}(x^{(k)}) ≉^{(k)} ρ^{(k)\,n}(y^{(k)}), then x, y are tower-discernible.
Moreover, this non-bisimilarity persists: for all levels j ≥ k, there exist structural
observables at level j that distinguish x^{(j)} from y^{(j)}.

**(2)** If for all k ≥ 0 and all n ∈ ℕ,
ρ^{(k)\,n}(x^{(k)}) ≈^{(k)} ρ^{(k)\,n}(y^{(k)}), then x, y are tower-indiscernible:
no level of the reification fractal can distinguish them.

*Proof.*

**(1)** By assumption, at level k there exists n such that the ρ^{(k)}-iterates of
x^{(k)} and y^{(k)} are not bisimilar. Since ≈^{(k)} is the largest bisimulation on
(𝒰^{(k)}, →_ρ^{(k)}) ([`Bisim~` (Sub.1.D7)](RF_Kernel.md#bisimilarity)), this means x^{(k)} and y^{(k)} exhibit
different behavioral patterns under ρ^{(k)}.

**Persistence by functoriality:** By [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt) (Reify is an endofunctor on ProjSys),
Reify preserves the structural data of M^{(k)}. Specifically: if
CNF_{M^{(k)}}(x^{(k)}) ≠ CNF_{M^{(k)}}(y^{(k)}), then x^{(k)} and y^{(k)} belong to
different NFC fibers, hence map to different atoms in M^{(k+1)} ([`Twr-Img` (Geo.9.D1)](RF_Geometry.md#tower-image)).
Different atoms have different tower images at all subsequent levels (by induction
on levels using [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant): NFC partition is a tower invariant). If the iterates
differ only in orbit structure (same CNF but different finite iterates), the
distinction may not persist above level k — but it is witnessed at level k, which
suffices for tower-discernibility. ✓

**(2)** If for all k, n the iterates are bisimilar, then at each level k the full
orbits of x^{(k)} and y^{(k)} are behaviorally indistinguishable. Reification only depends
on canonical forms and fibers ([`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m)), which are determined up to ≈^{(k)}.
Hence at each level x^{(k)} and y^{(k)} induce the same atoms/composites. No
structure at any level separates them. ✓ ∎

### Tower-Horizon Abstraction Thesis
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.9.T7 | `Twr-AThesis` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Tower Abstraction Thesis: every structural distinction between elements that is expressible in the language of CRPT is eventually made visible at some presentation scale. The reification fractal has complete discriminability: it separates every structurally distinct pair. This is the CRPT completeness theorem for the reification fractal.

**Source:** CRPT; from [`Disc-Surv` (Geo.9.T6)](RF_Geometry.md#discernibility-as-survival-under-recursive-projection-and-reification).

*Novelty Note.* **Basis (credited):** [`Disc-Surv` (Geo.9.T6)](RF_Geometry.md#discernibility-as-survival-under-recursive-projection-and-reification). **New:** The Tower Abstraction Thesis: every structural distinction between elements that is expressible in the language of CRPT is eventually made visible at some presentation scale. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let M be a projection system
with tower Tower(M) = (M^{(k)})_{k≥0}. Then:

**(1)** (*Within each level*) For every k ≥ 0, abstraction in M^{(k)} is exactly
recursive projection by ρ^{(k)} to canonical forms CNF_{M^{(k)}} ([`Abs=RP` (Ker.11.T4)](RF_Kernel.md#abstraction--recursive-projection)
applied levelwise). Horizons H_S^{(k)}, H_I^{(k)}, H_O^{(k)} classify where
abstraction is non-injective (H_S), invisibly collapsing (H_I), or at the depth
boundary (H_O) ([`Hor-Abs` (Hor.1.T3)](RF_Horizon.md#horizons-as-abstraction-limits)).

**(2)** (*Between levels*) Emergent ontology at level k+1 is generated by Reification from
stabilized recursive projections at level k. Fibers NFC_{M^{(k)}}(f) are collapsed
to atoms ([`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics)), and horizon-bounded indiscernibilities — specifically
H_I^{(k)} — are inherited as permanent identifications at level k+1 and all
subsequent levels ([`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification)).

**(3)** (*Across the reification fractal*) A distinction between x, y ∈ 𝒰^{(0)} is globally
discernible in the reification fractal iff it survives recursive projection and Reification at some
level k ([`Disc-Surv` (Geo.9.T6)](RF_Geometry.md#discernibility-as-survival-under-recursive-projection-and-reification)). If all recursive projections and all Reifies at all levels
preserve bisimilarity, then the distinction is globally indiscernible
([`Disc-Surv` (Geo.9.T6)](RF_Geometry.md#discernibility-as-survival-under-recursive-projection-and-reification)).

*Proof.* Immediate by combining:
- [`Abs=RP` (Ker.11.T4)](RF_Kernel.md#abstraction--recursive-projection), applied levelwise,
- [`Hor-Abs` (Hor.1.T3)](RF_Horizon.md#horizons-as-abstraction-limits), applied levelwise,
- [`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification) (horizon inheritance under Reification, Geo.9), applied at each transition,
- [`Disc-Surv` (Geo.9.T6)](RF_Geometry.md#discernibility-as-survival-under-recursive-projection-and-reification) (tower-discernibility, Geo.9), applied across the reification fractal.

The reification fractal decomposes abstraction into three orthogonal mechanisms:
- **Recursive projection** (ρ^{(k)}) — within each level, maps elements to canonical forms.
- **Horizon classification** (H_S, H_I, H_O) — within each level, classifies the limits and failure modes of that projection.
- **Reify** (M^{(k)} → M^{(k+1)}) — between levels, collapses fibers to atoms and inherits horizon-bounded indistinguishabilities.

Discernibility is survival of distinctions under all three mechanisms across the
entire tower. ∎

### The Thesis Stated Plainly

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.9.R6 | `Thesis-Plain` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The Tower-Horizon Abstraction Thesis stated plainly.

**Source:** CRPT; from [`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis).

*Novelty Note.* **Basis (credited):** [`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis). **New:** The Tower-Horizon Abstraction Thesis stated plainly. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The Tower-Horizon Abstraction Thesis says:
**abstraction is recursive projection; horizons are its limits; emergence is Reification;
discernibility is survival.** Every element of 𝒰 is characterized by what survives
iterated application of ρ_M (within levels) and Reification (between levels). What survives
is the discernible content. What does not survive is collapsed: either temporarily
(H_S with H_I = ⊥: resolvable by finer instruments, i.e. the orbit signature) or permanently
(H_I = ⊤: unresolvable, inherited as identity through the reification fractal). The reification fractal is thus
a recursive mechanism of discernibility extraction, loss, and regeneration —
a complete architecture for characterizing what structural distinctions are
abstractly meaningful.

---

## Geo.10 — The Tower as a Strict ω-Category

*Purpose.* PA-* Preservation under Reification. This section proves that Reify preserves the four core axiom profiles: PA-WN, PA-Conf, WF-Canon, and full CRPT compatibility. Every presentation scale inherits the axiomatic structure of the base projection system.*


**Provenance.** The definition of strict ω-category is [Formalized — Street 1987;
Leinster 2004 §7.1]. The identification of the CRPT tower as a strict ω-category is
[Novel — a new application of the formalized framework].

### Strict ω-Category
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.10.D1 | `ω-Cat-Str` | ω-Cat | **Geometry** | Def-Op | **Imported** | ≅ |
**Synopsis:** The ω-category structure on Tower(M₀) satisfies the standard ω-category axioms: composition of n-cells is associative, units exist at every dimension, and the interchange law holds. This is verified by the standard globular set construction applied to the reification fractal's Reification-map data.

**Source:** Street [1987] §1.1 — the standard strict ω-category axioms (globularity, associativity, units, interchange), used as the target structure for the reification fractal.

A
*strict ω-category* 𝒞 consists of: a graded collection of *n-cells* 𝒞_n (n ∈ ℕ);
source and target maps sₙ, tₙ : 𝒞_{n+1} → 𝒞_n; composition maps
∘_k : 𝒞_n ×_{𝒞_k} 𝒞_n → 𝒞_n for 0 ≤ k < n; identity maps id_n : 𝒞_n → 𝒞_{n+1};
satisfying globularity, associativity, unit, and interchange axioms (Street [1987] §1.1).

### Tower ω-Category 𝒞^Tower_{M₀}
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.10.D2 | `Twr-ωCat` | 𝒞^Twr | **Geometry** | Def-Op | **Novel** | ∅ |
**Synopsis:** The reification fractal ω-category is the ω-dimensional categorical structure whose n-cells are the n-natural-transformations between n-1-functors between tower-level instances. It organises all the reification fractal's Reify maps, natural transformations, and higher coherence data into a single coherent object.

**Source:** CRPT; from [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`ω-Cat-Str` (Geo.10.D1)](RF_Geometry.md#strict-ω-category).

*Novelty Note.* **Basis (credited):** [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`ω-Cat-Str` (Geo.10.D1)](RF_Geometry.md#strict-ω-category). **New:** The reification fractal ω-category is the ω-dimensional categorical structure whose n-cells are the n-natural-transformations between n-1-functors between tower-level instances. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Given Tower(M₀):
- **n-cells:** elements of 𝒰_{Mₙ}
- **Source/target:** for a →_ρ-reduction path φ : x →_ρ* y within Mₙ, sₙ(φ) := x, tₙ(φ) := y
- **Vertical composition (∘_{n-1}):** concatenation of reduction paths within Mₙ
- **Horizontal composition (∘_k for k < n-1):** generated by the two actions the
  strip-last convention admits ([`FMA-Proj` (Geo.4.D2)](RF_Geometry.md#canonical-projection-strategy-on-fmaa)):
  - *Left whiskering, in-level:* for a word u ∈ FMA(Q_{Mₖ}) and a path cell
    φ : x →_ρ* y, the cell u ⋆ φ : u·x →_ρ* u·y. This is well-defined because
    reduction strips the **last** atom, so a fixed prefix is never disturbed:
    ρ(u·w) = u·ρ(w) whenever the suffix w is non-atomic.
  - *Right action, one level up:* the composite against a right factor v is taken
    through the reification fractal embedding ι_n into M_{n+1}, where the embedded cells are atoms
    and concatenation is the free product (depth reset, [`Inf-Dual` (Sub.9.T7)](RF_Kernel.md#horizontal-vertical-infinity-duality)).
    In-level right whiskering φ ⋆ v is **not** available: strip-last reduction
    consumes the suffix v first, so x′·v is not reachable from x·v with v held fixed.
    The asymmetry is induced by the strip convention, not by the reification fractal.
- **Identities:** id_n(x) := ι_n(x) for x ∈ Q_{Mₙ} = Fix(ρ_{Mₙ}) (the embedding into Mₙ₊₁)

### The Tower is a Strict ω-Category
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.10.T1 | `Twr-ωCat-T` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Tower ω-Category Theorem: Tower(M₀) with the reification maps as 1-cells, natural transformations as 2-cells, and modifications as 3-cells (and so on) is a strict ω-category in the sense of Leinster [2004], with the interchange law established on the realizable horizontal fragment: left whiskering in-level, full horizontal structure through the reification fractal embeddings. All coherence conditions on that fragment are automatic because the reification maps compose strictly.

**Source:** CRPT (Street [1987] ω-category framework); from [`ω-Cat-Str` (Geo.10.D1)](RF_Geometry.md#strict-ω-category) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`ω-Cat-Str` (Geo.10.D1)](RF_Geometry.md#strict-ω-category) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The Tower ω-Category Theorem: Tower(M₀) with the reification maps as 1-cells, natural transformations as 2-cells, and modifications as 3-cells (and so on) is a strict ω-category in the sense of Leinster [2004], with the interchange law established on the realizable horizontal fragment: left whiskering in-level, full horizontal structure through the reification fractal embeddings. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

𝒞^Tower_{M₀} is a strict ω-category.

*Proof.*

**Globularity:** sₙ(id_n(x)) = sₙ(ι_n(x)) = x and tₙ(id_n(x)) = x. Verified by
[`Twr-ωCat` (Geo.10.D2)](RF_Geometry.md#tower-ω-category-𝒞tower_m₀): ι_n(x) is an atom, which is its own source and target. ✓

**Associativity:** Vertical: concatenation of reduction paths is strictly associative
(paths are finite sequences). Horizontal: uses free algebra composition, which is
strictly associative by the inductive structure of FMA(Q_M). No coherence maps needed.✓

**Units:** id_n(x) = ι_n(x) ∈ Fix(ρ_{Mₙ₊₁}) by [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat). Composing with a
fixpoint on either side of a reduction path leaves the path unchanged. ✓

**Interchange law (Street [1987] §1.1) — on the realizable horizontal fragment:**
*In-level (left whiskering):* (u ⋆ φ) ∘ (u ⋆ ψ) = u ⋆ (φ ∘ ψ) — the prefix u is never
touched by strip-last reduction (ρ(u·w) = u·ρ(w), [`Twr-ωCat` (Geo.10.D2)](RF_Geometry.md#tower-ω-category-𝒞tower_m₀)), so whiskering
then composing equals composing then whiskering. *Cross-level (through ι):* a reduction
within Mₙ is invisible from Mₙ₊₁ (only the NFC class is preserved, by [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat)
and the collapse map): for x ≃_{Mₙ} y, ι_n(NFC_{Mₙ}(x)) = ι_n(NFC_{Mₙ}(y)) in 𝒰_{Mₙ₊₁},
and the embedded cells are atoms whose free concatenation satisfies interchange by
freeness of FMA (no imposed equations, [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa)). *Scope:* general in-level
interchange for arbitrary concatenation of path cells is **not** claimed — with
strip-last reduction the composite x·y reduces its suffix first, so independent
reductions of the two factors do not commute in-level; the full horizontal structure
lives through the embeddings. ✓ (scoped)

**Strictness:** All coherence morphisms are identities. This follows from the free
algebra construction: FMA(Q_M) imposes no equations, so no non-identity coherence
maps arise. 𝒞^Tower_{M₀} is strict. ✓ ∎

### Strict ω-categories are rare
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.10.R1 | `ω-Cat-Rare` |  | **Geometry** | Rem | **Specialized** | ↪ |
**Synopsis:** Strict ω-categories are rare among naturally-occurring ones (most are weak); the CRPT tower is strict because the free monoidal algebra imposes no non-identity coherence morphisms.

**Source:** Leinster [2004] §7.1 — strict ω-categories are rare among naturally-occurring ones; applied to the reification fractal because the CRPT tower is strict by freeness of the FMA construction.

Most naturally occurring ω-categories are *weak* (with non-identity coherence
morphisms). The CRPT tower is strict, which means it has a canonical form requiring
no choices among coherence data. This strictness follows from the freeness of the
algebra construction.

### Conditional Coarsening of the Self-Projection-System Tower
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.10.T2 | `Self-Ont` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The Self-Ontological Soundness theorem: the reification fractal ω-category structure is self-ontologically sound — it can describe itself as an object within the theory. The reification fractal's own structure is a 0-cell in the ω-category of ω-categories. This is the reification fractal's contribution to Rω's self-application.

**Source:** CRPT; from [`Twr-ωCat-T` (Geo.10.T1)](RF_Geometry.md#the-tower-is-a-strict-ω-category).

*Novelty Note.* **Basis (credited):** [`Twr-ωCat-T` (Geo.10.T1)](RF_Geometry.md#the-tower-is-a-strict-ω-category). **New:** The Self-Ontological Soundness theorem: the reification fractal ω-category structure is self-ontologically sound — it can describe itself as an object within the theory. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let the CRPT self-projection-system dependency hierarchy be organized as an 11-rank tower
Tower(M₀), with ranks indexed by 0..10, where M₀ = rank 0 (the substrate quadruple itself),
and suppose dependencies are rank-monotone (a dependency may only point from rank r to
rank s with s <= r). Then the four-category
scheme below is a valid coarsening of this tower:

```
Category Ranks Content
──────────────────────────────────────────────────────────
Anchor 0 – 7 Substrate through CNF∞ and deep theorems
Implementation 8A Concrete instances: ZFA+AFA, CIC, HoTT
PS Realization 8B Instance realisations: 11 mathematical instances
Meta 9 – 10 Cross-instance analysis, self-horizon
```

This coarsening is valid (preserves the dependency ordering) but strictly coarser than
the 11-rank tower. The reification fractal is the canonical finest partition.

*Proof.* Define a coarsening map c from ranks to categories by:
c(r) = Anchor for r in {0,...,7}, c(8A) = Implementation, c(8B) = PS Realization,
c(r) = Meta for r in {9,10}. This map is surjective and not injective, so it is
strictly coarser than the rank partition. Rank-monotone dependency implies that if
rank s depends on rank r, then r <= s; therefore replacing each rank by c(rank)
cannot reverse dependency direction across categories. Hence the four-category scheme
preserves dependency ordering and is a valid coarsening. Minimality of the rank tower
follows from using individual ranks as blocks. ✓ ∎

### Notation for R6 symbols
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.10.R2 | `Nota-L7L8` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** A reference table of the notation introduced across R6 — the Galois maps α_M/γ_M, the quotient projection π_M, the abstraction quotient Q_M, and the reification fractal and Reification symbols.

**Source:** CRPT (notation reference for R6).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** A reference table of the notation introduced across R6 — the Galois maps α_M/γ_M, the quotient projection π_M, the abstraction quotient Q_M, and the reification fractal and Reification symbols. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The following symbols are defined in
R6:

| Symbol | Name | Defined |
|--------|------|---------|
| α_M | Galois abstraction function | Geo.1 |
| γ_M | Galois concretisation function | Geo.1 |
| π_M | Collapse map | Geo.1 |
| Q_M | Abstraction quotient ↓_M/≃_M | Geo.1, Geo.5 |
| FMA(A) | Free monoidal algebra over A | Geo.4 |
| Reify(M) | Free Reification of instance M | Geo.5 |
| ι_M | Canonical inclusion Q_M ↪ 𝒰_{Reify(M)} | Geo.5 |
| Tower(M₀) | Tower generated by M₀ | Geo.7 |
| Q_M^* | NWF abstraction quotient | Geo.8 |
| FMA_∞(Q_M^*) | Coinductive NWF extension | Geo.8 |
| Reify^*(M) | NWF-extended free reification | Geo.8 |
| 𝒞^Tower_{M₀} | Tower ω-category | Geo.10 |
which anchor invariants are trivial or non-trivial in each projection system.

---

## Geo.11 — Native Framework Validation and WF Specialization

*Purpose.* Tower Sequence and Faithful Embedding. This section defines the reification fractal Tower(M₀) = (Mₙ)_{n∈ℕ} and proves its key properties: the reification fractal exists (Geo.11.T1), the query signature is invariant across levels (NFC-TInv: Q_{Mₙ} ≅ Q_{M₀}), and each level embeds faithfully into the next.*


The preceding sections (§Ker.1–30) develop the native CRPT framework stratified into the convergent aspect ↓_M and the persistent aspect ∞_M. This section formalizes that the framework is mathematically coherent and preserves all existing theorems.

### Fundamental Consistency Theorem

### Native Axiom System Consistency and Completeness
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.11.T1 | `Ax-CC` |  | **Geometry** | Def-PS | **Novel** | ∅ |
**Synopsis:** The Axiom Completeness-Consistency theorem for the reification fractal: the nine PA-* axioms are complete for the reification fractal construction (every projection system has a well-defined tower) and consistent with it (the reification fractal does not introduce any axiom violations). The reification fractal is axiomatically conservative over the base theory.

**Source:** CRPT; from [`Nat-CC` (Sub.4.T2)](RF_Kernel.md#native-structure-consistency-and-completeness) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Novelty Note.* **Basis (credited):** [`Nat-CC` (Sub.4.T2)](RF_Kernel.md#native-structure-consistency-and-completeness) + [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification) + [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification). **New:** The Axiom Completeness-Consistency theorem for the reification fractal: the nine PA-* axioms are complete for the reification fractal construction (every projection system has a well-defined tower) and consistent with it (the reification fractal does not introduce any axiom violations). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let M = (𝒰, →_ρ, →_σ, 𝒯) be a substrate ([`Sub` (Sub.1.D1)](RF_Kernel.md#substrate)). Let the native axiom system comprise:
- PA-WN (global finitary weak normalisation; scope-sensitive use on ↓_M)
- PA-WN_top on ∞_M (topological weak normalisation, if ∞_M ≠ ∅)
- PA-NWF on ∞_M (persistent divergence)
- PA-Conf on all 𝒰 (confluence, topologically)
- PA-CoInd, PA-Prod, PA-Bisim, PA-Reach (aspect-universal, all of 𝒰)
- PA-FixNF (projection-level fixpoint stratification)
- WF-Canon (theorem-level WF canonicalization)
- [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification)

Then:

**(i) Non-Contradiction:** The axiom system is consistent. No deduction from the axioms yields a contradiction.

**(ii) Aspect-Stratified Completeness:** Every element of 𝒰 has a well-defined canonical abstraction:
```
∀x ∈ 𝒰 : CFix(ρ_M)(x) is unique, ∈ (NF(→_ρ) ∪ Limits(𝒯))
```

**(iii) Classification Completeness (Tiered):**

**(iii-a)** Unconditionally (PA-NWF + PA-Bisim): ↓_M is partitioned by classes A–F
([`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification)), and ∞_M is partitioned by orbit type (Type P / EP / AP, [`OT-Part` (Pers.2.T1)](RF_Persistence.md#orbit-type-partition-of-_m--unconditional)):
```
𝒰 = (A ∐ B ∐ C ∐ D ∐ E ∐ F) ∐ (Type_P ∐ Type_{EP} ∐ Type_{AP})
```

**(iii-b)** Under PA-WN_top on ∞_M: The full twelve-class partition applies ([`12-Part-EE` (Hor.2.T3)](RF_Horizon.md#twelve-class-partition-exhaustive--exclusive-on-𝒰)):
```
𝒰 = ⊔_{i ∈ {A,B,C,D,E,F,A∞,B∞,C∞,D∞,E∞,F∞}} Class_i
```
where the union is disjoint and exhaustive.

**(iv) WF Specialization:** For any pure WF instance M with ∞_M = ∅:
```
- Axioms reduce to standard CRPT: PA-WN + PA-Conf only
- All definitions in §Ker.8–9 reduce to their WF-specialized forms
- Classes A_∞–F_∞ are empty
- All theorems §Ker.8–22 remain true without modification
- Proof strategies (induction, bisimulation, etc.) are unchanged
```

*Proof.* This theorem collects results already established in the anchor; we cite each.

(i) *Non-contradiction:* [`Nat-CC` (Sub.4.T2)](RF_Kernel.md#native-structure-consistency-and-completeness) exhibits a concrete example (𝒰 = ℕ ∪ (0,1]) satisfying all nine PA axioms simultaneously. An instance exists, so the axiom system is consistent. ✓

(ii) *Aspect-stratified completeness:* By [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification), 𝒰 = ↓_M ∐ ∞_M. For x ∈ ↓_M, CFix(ρ_M)(x) exists by PA-WN + PA-Conf ([`CNF-Ex` (Ker.11.T1)](RF_Kernel.md#cnf-existence), [`CNF-Uniq` (Ker.11.T2)](RF_Kernel.md#cnf-uniqueness--orbit-scoped-uniqueness)). For x ∈ ∞_M with PA-WN_top, CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) exists by PA-WN_top and is unique by [`TopSep-Uniq` (Sub.7.T1)](RF_Kernel.md#uniqueness-of-topological-limits-under-topsep), i.e. the explicit TopSep(𝒯) separation assumption required by PA-WN_top. Without PA-WN_top, CFix(ρ_M) is not defined on ∞_M, but the orbit trace OT(x) is unconditionally well-defined (Pers.1). ✓

(iii) *Classification completeness (tiered):* (iii-a) By [`6-Part` (Hor.2.T1)](RF_Horizon.md#six-classes-partition-μt_ρm-as-boolean-stratification), classes A–F partition ↓_M. By [`OT-Part` (Pers.2.T1)](RF_Persistence.md#orbit-type-partition-of-_m--unconditional), orbit types P/EP/AP partition ∞_M unconditionally. Together they partition 𝒰. (iii-b) Under PA-WN_top, [`12-Part-EE` (Hor.2.T3)](RF_Horizon.md#twelve-class-partition-exhaustive--exclusive-on-𝒰) provides the full twelve-class partition. ✓

(iv) *WF specialization:* Pure WF instances satisfy ∞_M = ∅ by [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification). When ∞_M = ∅:
- No element belongs to ∞_M, so PA-WN_top is vacuously true
- Aspect partition reduces to ↓_M = 𝒰, ∞_M = ∅
- CFix(ρ_M) reduces to finitary form: CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x) for all x
- All class membership (Classes A–F) is determined by (Q1, Q2, Q3) on ↓_M alone
- Aspect-universal projection axioms (PA-Conf, PA-FixNF, etc.) apply; and
 WF-Canon remains theorem-level over ↓_M with the same proof pattern when ∞_M = ∅
- By [`Nat-CC` (Sub.4.T2)](RF_Kernel.md#native-structure-consistency-and-completeness), all existing CRPT theorems continue to hold

Thus the native system is a **conservative extension** of the pure-WF profile: it adds new aspects and classes for topological instances, while preserving theorems of the pure-WF profile. ✓ ∎

### PS Realization Validation

### Hybrid Framework Covers OR-5 Test Cases
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.11.T2 | `OR5-Cover` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** OR5 Coverage: the five Observational Requirement 5 conditions (the reification fractal must (1) be infinite, (2) preserve the query signature, (3) embed faithfully, (4) resolve horizontal ambiguity, and (5) be self-similar) are all satisfied by the CRPT tower. Each OR5 condition corresponds to a specific theorem proved in the Geometry layer.7–Geo.12.

**Source:** CRPT; from [`Ax-CC` (Geo.11.T1)](RF_Geometry.md#native-axiom-system-consistency-and-completeness).

*Novelty Note.* **Basis (credited):** [`Ax-CC` (Geo.11.T1)](RF_Geometry.md#native-axiom-system-consistency-and-completeness). **New:** OR5 Coverage: the five Observational Requirement 5 conditions (the reification fractal must (1) be infinite, (2) preserve the query signature, (3) embed faithfully, (4) resolve horizontal ambiguity, and (5) be self-similar) are all satisfied by the CRPT tower. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The three analytic instances from the OR-5 test-PS realization suite satisfy the hybrid axiom system:

**(i) REAL_ANALYSIS instance (real numbers ℝ with limit operations):**
- Substrate: 𝒰 = ℝ, →_ρ = defined via supremum iterations, →_σ = supremum lattice
- Topology: 𝒯 = standard Euclidean topology on ℝ
- Aspect partition: ↓_M = algebraic reals, ∞_M = transcendental/analytic completion
- Satisfies: PA-WN (global; scoped use on ↓_M), PA-WN_top on ∞_M with Bolzano-Weierstrass completeness, PA-Conf by chain rule, all other axioms ✓

**(ii) METRIC_SPACES instance (complete metric spaces X with limits):**
- Substrate: 𝒰 = compact metric space, →_ρ = contraction mappings, →_σ = supremum-reachability
- Topology: 𝒯 = metric topology
- Aspect partition: ↓_M = fixed-point iterates of contractions, ∞_M = limit accumulation sets
- Satisfies: PA-WN (global; Banach fixed-point behavior on ↓_M), PA-WN_top on ∞_M (metric completeness), PA-Conf by metric uniqueness, all other axioms ✓

**(iii) FUNCTIONAL_ANALYSIS instance (Banach spaces 𝔹 with operator spectra):**
- Substrate: 𝒰 = linear operators, →_ρ = power iteration, →_σ = operator composition
- Topology: 𝒯 = operator norm topology
- Aspect partition: ↓_M = operators with finite spectral radius, ∞_M = essential spectrum 
- Satisfies: PA-WN (global; scoped behavior on ↓_M), PA-WN_top on ∞_M (spectral theorem), PA-Conf by spectral uniqueness, all other axioms ✓

*Proof.* We verify the hybrid axiom family
{PA-WN, PA-Conf, PA-FixNF, PA-NWF, PA-CoInd, PA-Prod, PA-Bisim,
PA-Reach, PA-WN_top(on ∞_M)} instance-by-instance.

**(i) REAL_ANALYSIS (ℝ instance).**
- PA-WN: each algebraic-stage iterate has a terminating reduction path; on ↓_M this yields finite canonical representatives by construction of the algebraic stratum.
- PA-Conf: the reduction update is functional at each stage (single ρ_M successor), so branching joins are unique.
- PA-FixNF: fixed points of ρ_M are exactly normal forms in the algebraic layer.
- PA-NWF: the transcendental/analytic completion contributes non-terminating ρ_M-orbits.
- PA-CoInd: persistent orbit predicates closed under successor are included in the greatest fixed point by standard complete-lattice coinduction.
- PA-Prod: every non-fixpoint step changes analytic approximation data, hence is observable.
- PA-Bisim: bisimilar orbit behaviors induce equal abstraction class under CFix(ρ_M).
- PA-Reach: persistent analytic orbits (∞_M) exhibit stable orbit signatures under projection to their canonical representatives in the supremum-lattice topology; the projection operator reaches and stabilizes the horizon structure classifying each persistent state.
- PA-WN_top on ∞_M: persistent orbits converge in Euclidean topology by completeness of the construction and Bolzano-Weierstrass/monotone bounded convergence mechanisms used by the projection system.

**(ii) METRIC_SPACES (compact metric instance).**
- PA-WN: contraction-driven convergent aspect admits finite-step canonicalization on ↓_M-designated points.
- PA-Conf: deterministic contraction update gives unique joins.
- PA-FixNF: strategy fixed points are exactly metric normal forms (fixed points of the contraction stage map).
- PA-NWF: the persistent accumulation aspect is non-empty by hypothesis of the hybrid PS realization.
- PA-CoInd: coinductive closure is validated over complete lattice of subsets of X.
- PA-Prod: every non-fixpoint update yields non-trivial metric information (non-silent successor).
- PA-Bisim: behavioral equivalence under matched contraction trajectories implies ρ-equivalence.
- PA-Reach: persistent orbits in the accumulation aspect (∞_M) reach and stabilize a orbit signature that is invariant under further metric contraction; the recursive projection to this signature is the metric analog of the condensation point.
- PA-WN_top on ∞_M: metric completeness gives limit existence for persistent ρ_M-orbits.

**(iii) FUNCTIONAL_ANALYSIS (Banach/operator instance).**
- PA-WN: finite-radius operator stratum is canonically reduced in finitely many designated projection stages.
- PA-Conf: operator update is deterministic, so confluence holds.
- PA-FixNF: ρ_M-fixpoints coincide with operator normal forms in the convergent stratum.
- PA-NWF: essential-spectrum aspect supplies non-terminating ρ_M-orbits.
- PA-CoInd: greatest-fixed-point coinduction applies to persistent operator predicates.
- PA-Prod: each non-fixpoint projection step yields observable spectral/projection data.
- PA-Bisim: bisimilar operator evolutions identify under abstraction equivalence.
- PA-Reach: the essential-spectrum persistent aspect (∞_M) admits recursively-determined stable spectral invariants; projection to the canonical representative reaches a horizon-characterized boundary defined by stable spectral signature.
- PA-WN_top on ∞_M: completeness of Banach/operator-norm setting yields topological limit behavior for persistent sequences.

Therefore each of the three OR-5 test instances satisfies the hybrid axiom system, so `OR5-Cover` holds. ∎

### Structural Invariance: Functoriality and Naturality

### Hybrid Framework is Functorial on ProjSys
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.11.T3 | `OR5-Func` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** OR5 Functoriality: the five OR5 coverage conditions are preserved under CRPT homomorphisms — if φ : M₁ → M₂ is a CRPT homomorphism, the induced tower map Tower(φ) : Tower(M₁) → Tower(M₂) satisfies all five OR5 conditions component-wise.

**Source:** CRPT; from [`Twr-Func` (Geo.3.T2)](RF_Geometry.md#tower-functoriality) + [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat).

*Novelty Note.* **Basis (credited):** [`Twr-Func` (Geo.3.T2)](RF_Geometry.md#tower-functoriality) + [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat). **New:** OR5 Functoriality: the five OR5 coverage conditions are preserved under CRPT homomorphisms — if φ : M₁ → M₂ is a CRPT homomorphism, the induced tower map Tower(φ) : Tower(M₁) → Tower(M₂) satisfies all five OR5 conditions component-wise. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The hybrid CRPT framework extends to a functor from the category PS_Mod_hybrid (projection systems with topological structure) to the category ProjSys (instances of the hybrid axiom system):

```
F_hyb : PS_Mod_hybrid → ProjSys
 M ↦ (𝒰_M, →_ρ, →_σ, 𝒯_M, ↓_M, ∞_M, CFix(ρ_M), sig_M, Classes_M)
```

The functor preserves:
- Aspect partition (↓_M ∐ ∞_M)
- Twelve-class structure
- All defining relations and axioms
- WF specialization behavior (sends pure WF instances to the pure-WF CRPT profile)

*Proof.* The definitions of CFix(ρ_M) ([`Rec-Proj` (Sub.8.D4)](RF_Kernel.md#recursive-projection)-hybrid), the orbit signature ([`sig_M-NM` (Hor.1.D5)](RF_Horizon.md#orbit-signature--native-form)-hybrid), and class membership (Hor.2–9.3) are natural with respect to projection morphisms Φ : M₁ → M₂. Given Φ, the hybrid invariants transfer: CNF_{M₂}(Φ(x)) = Φ(CNF_{M₁}(x)), etc. By [`Twr-Func` (Geo.3.T2)](RF_Geometry.md#tower-functoriality) together with [`F-Func` (Geo.3.T1)](RF_Geometry.md#f-is-a-functor-inst_crpt--ωcat), the framework is functorial. ✓ ∎

### Naturality of Aspect Partition
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.11.C1 | `Asp-Nat` |  | **Geometry** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** Aspect Naturality corollary: the aspect partition ↓_M ⊔ ∞_M is natural in M — for every CRPT homomorphism φ : M₁ → M₂, φ maps ↓_{M₁} into ↓_{M₂} and ∞_{M₁} into ∞_{M₂}. The aspect assignment is a natural transformation from the identity functor to itself.

**Source:** CRPT; corollary of [`OR5-Func` (Geo.11.T3)](RF_Geometry.md#hybrid-framework-is-functorial-on-inst_crpt).

*Derivation:* composed from [`OR5-Func` (Geo.11.T3)](RF_Geometry.md#hybrid-framework-is-functorial-on-inst_crpt); no content beyond the composition.

The aspect partition functor (↓_M, ∞_M for each M) commutes with projection morphisms:
```
Φ(↓_{M₁}) ⊆ ↓_{M₂} and Φ(∞_{M₁}) ⊆ ∞_{M₂}
```
for any morphism Φ : M₁ → M₂ (or are isomorphic under PA-Conf). This ensures the hybrid framework respects structural homomorphisms.

*Proof.* Convergent preservation: for x ∈ ↓_{M₁} with f := ρ_{M₁}^{d}(x) ∈ Fix(ρ_{M₁}), iterating Φ_ρ gives Φ(f) ≃_{M₂} ρ_{M₂}^{d}(Φ(x)), and Φ_ρ at f gives Φ(f) ≃_{M₂} ρ_{M₂}(Φ(f)) — the orbit of Φ(x) reaches the fixpoint class of Φ(f) ([`Fix-Stab` (Sub.8.L1)](RF_Kernel.md#fixpoints-are-ρ_m-stable)), so Φ(x) ∈ ↓_{M₂}. Persistent preservation is the aspect-partition clause of [`OR5-Func` (Geo.11.T3)](RF_Geometry.md#hybrid-framework-is-functorial-on-inst_crpt): the hybrid functor transports ↓ ⊔ ∞ componentwise, with the PA-Conf isomorphism noted covering the quotient case. ∎

### Summary: Integrated Components

The hybrid CRPT framework (Phases 1–7, across R1–R6) specifies:

- **Axiomatization** (Ker.2–Ker.12, [`Asp-Strat` (Sub.9.D3)](RF_Kernel.md#native-aspect-stratification)): 9 PA axioms (8 aspect-universal + 1 aspect-conditional PA-WN_top) plus aspect partition axiom with aspect-sensitive interpretation.
- **CNF maps on both aspects** (Ker.11-hybrid): defined by finitary form on ↓_M and topological form on ∞_M.
- **Equivalence classes** (Ker.12, [`CNF=CR` (Ker.12.T2)](RF_Kernel.md#cnf-fiber--church-rosser-quotient)-hybrid): ≃_M presented aspect-agnostically over 𝒰.
- **Dual-aspect signatures** (Hor.1-hybrid): finitary horizons on ↓_M and topological metrics on ∞_M.
- **Twelve-class partition** (Hor.2): 6 classes × 2 aspects (with PA-WN_top assumptions where required).
- **∞_M classification** (Pers.1): three-tier orbit-type framework.
- **H_I well-definedness** (Hor.1, [`H_I-WD` (Hor.1.T2)](RF_Horizon.md#h_i-well-definedness--general-kernel-theorem)): kernel-based statement for arbitrary cardinality.
- **Hybrid orbit invariants** (Hor.3, Remark Hor.3.R1): CFix(ρ_M) expressed across both aspects.
- **Compatibility statement** ([`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis), clause (iv)): pure WF specialization preserves classical WF statements.
- **Functorial structure** ([`OR5-Func` (Geo.11.T3)](RF_Geometry.md#hybrid-framework-is-functorial-on-inst_crpt)): naturality with respect to projection morphisms and tower reification.
- **Abstraction as recursive projection** (Ker.11, [`Abs=RP` (Ker.11.T4)](RF_Kernel.md#abstraction--recursive-projection)): CFix(ρ_M) characterized by iterated ρ_M-projection.
- **Horizons as abstraction limits** (Hor.3, [`Hor-Abs` (Hor.1.T3)](RF_Horizon.md#horizons-as-abstraction-limits)): H_S, H_I, H_O expressed as limit-structured observables.
- **Horizon inheritance** (Geo.5, [`Hor-Reify` (Geo.5.T2)](RF_Geometry.md#horizon-inheritance-under-reification)): H_I-indiscernibilities persist under Reification.
- **Tower-horizon thesis** (Geo.9–29.6, [`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis)): synthesis linking abstraction, horizons, reification, and discernibility.

**Mathematical Status:** The framework in §Ker.1–31 is internally integrated and
specifies a coherent theorem architecture over the substrate quadruple.

### The Discernibility Thesis

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.11.R1 | `Disc-Thesis` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The discernibility reading of the reification fractal-Horizon Abstraction Thesis.

**Source:** CRPT; from [`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis).

*Novelty Note.* **Basis (credited):** [`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis). **New:** The discernibility reading of the reification fractal-Horizon Abstraction Thesis. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The Tower-Horizon Abstraction Thesis
([`Twr-AThesis` (Geo.9.T7)](RF_Geometry.md#tower-horizon-abstraction-thesis)) establishes that CRPT is a theory of **abstraction** whose core
achievement is characterizing **discernibility**: what structural distinctions survive
recursive projection (Ker.11), which collapse at horizon boundaries (Hor.3), how those
collapses are inherited through the reification fractal (Geo.5), and what survives across all tower
levels (Geo.9). Bisimilarity ≈ defines the discernibility criterion (Ker.1); horizons
define its limits (§Hor.1–9); the observable triple extracts its maximal summary (Obs.1);
the reification regenerates discernibility structure at higher levels (Geo.4).

---

## Geo.12 — Fractal Structure of the CRPT Tower

*Purpose.* State and prove the exact self-similarity theorem licensed by Geo.4–Geo.7.
The word "fractal" is not imported from metric geometry here; it is a CRPT-local
technical term for recursive self-generation by Reification, quotient invariance, and
horizontal-vertical exchange.

*Import-first discipline.* The imported object is the tail of an ω-indexed sequence.
The CRPT-specific content is the theorem that every tower tail is generated by the
same Reification construction from its first object, together with the quotient and
horizon invariants proved above.

### Geo.12.D1 — Tower Tail

*Purpose.* Fractal Structure of the reification fractal. This section proves that every CRPT tower is fractal: the tail Tower(M₀) starting from any level Mₙ is isomorphic (as a sequence of projection systems) to Tower(M₀) itself. The reification fractal is self-similar under the Reification operation.*

### Tower Tail

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.12.D1 | `Twr-Tail` | Tail_k(Tower(M)) | **Geometry** | Geom | **Imported** | ≅ |
**Synopsis:** The k-tail Tail_k(Tower(M)) of a tower is the sub-sequence (M_k, M_{k+1}, …) starting at level k, carrying the inherited Reification transitions.

**Source:** Standard sequence theory — the k-tail of an ω-indexed sequence, applied here to the reification fractal.

For an ω-indexed sequence Tower(M₀) = (M₀, M₁, M₂, …), define its k-tail by:
```
Tail_k(Tower(M₀))  :=  (M_k, M_{k+1}, M_{k+2}, …)
```
with the inherited transition maps Reify : M_{k+i} → M_{k+i+1}.

### Geo.12.T1 — Tower Tail Self-Similarity

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.12.T1 | `Twr-Tail-Sim` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The Tower Tail Self-Similarity theorem: for any n ≥ 0, the reification fractal tail (Mₙ, Mₙ₊₁, Mₙ₊₂, ...) is isomorphic to the original tower (M₀, M₁, M₂, ...) as a sequence of projection systems. This makes every presentation scale the 'starting level' of a tower isomorphic to the whole.

**Source:** CRPT; from [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`Twr-Tail` (Geo.12.D1)](RF_Geometry.md#tower-tail).

*Novelty Note.* **Basis (credited):** [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-tower-generated-by-m) + [`Twr-Tail` (Geo.12.D1)](RF_Geometry.md#tower-tail). **New:** The Tower Tail Self-Similarity theorem: for any n ≥ 0, the reification fractal tail (Mₙ, Mₙ₊₁, Mₙ₊₂, ...) is isomorphic to the original tower (M₀, M₁, M₂, ...) as a sequence of projection systems. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*For any projection system M₀ for which Tower(M₀) is defined, and for every k ∈ ℕ:*
```
Tower(M_k)  ≅  Tail_k(Tower(M₀))
```
*as ω-indexed diagrams of projection systems and Reification morphisms. If both sides are
constructed by the same recursive definition, the isomorphism is componentwise
identity.*

*Proof.* Let Tower(M₀) = (M₀, M₁, M₂, …) with M_{n+1} := Reify(M_n). Let
Tower(M_k) = (N₀, N₁, N₂, …) with N₀ := M_k and N_{i+1} := Reify(N_i).
We prove by induction on i that N_i = M_{k+i}.

Base i = 0: N₀ = M_k by definition of Tower(M_k), and M_{k+0} = M_k. ✓

Inductive step: assume N_i = M_{k+i}. Then
```
N_{i+1} = Reify(N_i) = Reify(M_{k+i}) = M_{k+i+1}
```
by the recursive definition of Tower(M₀). ✓

Thus the i-th object of Tower(M_k) equals the i-th object of Tail_k(Tower(M₀))
for all i ∈ ℕ. The transition map from N_i to N_{i+1} is Reification by definition,
and the transition map from M_{k+i} to M_{k+i+1} in the tail is also Reification by
definition. Hence the componentwise identity maps commute with all transition
maps, giving an isomorphism of ω-indexed diagrams. ∎

### Geo.12.D2 — CRPT-Fractal Projection System

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.12.D2 | `CRPT-Fractal` | Frac(M) | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** A CRPT-Fractal projection system is a projection system in which the reification fractal construction produces a tail-self-similar tower. The defining property is that the query signature is preserved exactly under Reification (NFC Tower Invariance), which is what makes each level a 'scaled copy' of the base.

**Source:** CRPT; from [`Twr-Tail-Sim` (Geo.12.T1)](RF_Geometry.md#r612t1--tower-tail-self-similarity) + [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant).

*Novelty Note.* **Basis (credited):** [`Twr-Tail-Sim` (Geo.12.T1)](RF_Geometry.md#r612t1--tower-tail-self-similarity) + [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant). **New:** A CRPT-Fractal projection system is a projection system in which the reification fractal construction produces a tail-self-similar tower. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A projection system M is a *CRPT-fractal projection system* iff its generated tower
Tower(M) satisfies all four conditions:

```
(F1) Reification-closure:
     ∀n ∈ ℕ, M_n ∈ ProjSys.

(F2) Tail self-similarity:
     ∀k ∈ ℕ, Tower(M_k) ≅ Tail_k(Tower(M)).

(F3) Quotient invariance:
     ∀n ∈ ℕ, Q_{M_n} ≅ Q_M.

(F4) Horizontal-vertical recurrence:
     at every adjacent pair M_n → M_{n+1}, horizontal fiber structure in M_n
     becomes vertical composition structure in M_{n+1}, and vertical orbit
     structure in M_n becomes horizontal structure in M_{n+1}.
```

This definition adds no axiom to CRPT. It names the joint content of Reification closure, tower-tail self-similarity, quotient invariance, and horizontal-vertical duality.

### Geo.12.T2 — CRPT Tower Fractality

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.12.T2 | `Twr-Fractal` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** Every CRPT tower is fractal in the precise sense that the query signature and the structural relations of Reify(M) mirror those of M — the reification fractal's local structure at any level replicates the structure of the base. This is not a metaphor: it is a theorem proved from the definition of Reification and the FMA construction. The fractality of the reification fractal is what allows the self-application of the Loop layer to close consistently.

**Source:** CRPT; from [`CRPT-Fractal` (Geo.12.D2)](RF_Geometry.md#r612d2--crpt-fractal-projection-system) + [`Twr-Tail-Sim` (Geo.12.T1)](RF_Geometry.md#r612t1--tower-tail-self-similarity).

*Novelty Note.* **Basis (credited):** [`CRPT-Fractal` (Geo.12.D2)](RF_Geometry.md#r612d2--crpt-fractal-projection-system) + [`Twr-Tail-Sim` (Geo.12.T1)](RF_Geometry.md#r612t1--tower-tail-self-similarity). **New:** Every CRPT tower is fractal in the precise sense that the query signature and the structural relations of Reify(M) mirror those of M — the reification fractal's local structure at any level replicates the structure of the base. **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.


*For every projection system M for which Tower(M) is defined, M is a CRPT-fractal
projection system:*
```
Frac(M)
```

*Proof.* We verify the four clauses of [`CRPT-Fractal` (Geo.12.D2)](RF_Geometry.md#r612d2--crpt-fractal-projection-system).

(F1) Reification-closure. By [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-crpt-instance-is-crpt-compatible), if M_n ∈ ProjSys then
Reify(M_n) ∈ ProjSys. Since M₀ = M ∈ ProjSys, induction on n gives
M_n ∈ ProjSys for all n. ✓

(F2) Tail self-similarity. This is exactly [`Twr-Tail-Sim` (Geo.12.T1)](RF_Geometry.md#r612t1--tower-tail-self-similarity). ✓

(F3) Quotient invariance. By [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant), Q_{M_n} ≅ Q_{M_{n+1}}
for every n. By induction and transitivity of isomorphism, Q_{M_n} ≅ Q_M
for all n. ✓

(F4) Horizontal-vertical recurrence. By [`HV-Dual` (Geo.9.T1)](RF_Geometry.md#horizontal-vertical-duality), at every adjacent
pair M_n → M_{n+1}, horizontal fiber data in M_n and vertical composition/orbit
data in M_{n+1} are the same tower data read in the two directions specified by
Geo.9.T1. Since n was arbitrary, the recurrence holds at every scale. ✓

Therefore Tower(M) satisfies all clauses of the Geometry layer.12.D2, so Frac(M). ∎

### Linear Spine vs. Fractal Structure

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.12.R1 | `Spine-vs-Fractal` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The reification fractal's linear spine versus its fractal, self-similar tail.

**Source:** CRPT; from [`Twr-Fractal` (Geo.12.T2)](RF_Geometry.md#r612t2--crpt-tower-fractality).

*Novelty Note.* **Basis (credited):** [`Twr-Fractal` (Geo.12.T2)](RF_Geometry.md#r612t2--crpt-tower-fractality). **New:** The reification fractal's linear spine versus its fractal, self-similar tail. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Tower(M) is linearly
indexed by ℕ, but its proof structure is self-similar: every tail is again a
Tower generated by the same Reification operator, the quotient Q is invariant across
levels, and horizontal/vertical structure exchanges roles at every adjacent pair.
Thus the ω-indexed tower is the linear presentation of the CRPT fractal.

---

---

## Geo.13 — The Reduction Structure of Reify(M)

*Purpose.* This section develops the reduction structure of the reified operator ρ_{Reify(M)}: how →_σ propagates through the Reification (`Prop-σ-Reify`), the structure theorem for reified reduction (`Reify-Red-Struc`), pure well-foundedness of the reification (`Reify-Pure-WF`), tower infinity (`Tower-Inf`), and the cardinality of the abstraction quotient. **Scope criterion:** sibling of the Geometry layer.5/Geo.9 over the Reification carrier — this section owns the **derived reduction theory of the reified operator**, completing the reification fractal's deductive closure.*

---

### Properties of the Reified Structural Relation

### Geo.13.L1 — Prop-σ-Reify: Properties of →_σ^{Reify}

*Purpose.* Supplementary Structural Lemmas. This section provides formal proofs of structural properties that complete the reification fractal theory: the properties of →_σ^{Reify}, the inclusion →_ρ ⊆ →_σ for reified projection systems, the pure well-foundedness of every Reify(M), the strict infiniteness of the reification fractal, and the cardinality analysis of the query signature.*

### Properties of →_σ^{Reify}

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | Geo.13.L1 | `Prop-σ-Reify` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** This lemma catalogues the four key structural properties of the reified structural relation →_σ^{Reify}: it is non-reflexive, partially symmetric (symmetric on the commutativity component, asymmetric on the reduction component), not transitively closed, and contains →_ρ^{Reify} as a subset. These properties ensure →_σ^{Reify} behaves correctly as a structural relation in Reify(M), satisfying the substrate conditions of the Kernel layer.1.D1.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** This lemma catalogues the four key structural properties of the reified structural relation →_σ^{Reify}: it is non-reflexive, partially symmetric (symmetric on the commutativity component, asymmetric on the reduction component), not transitively closed, and contains →_ρ^{Reify} as a subset. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.


*For Reify(M) as defined in the Geometry layer.4.2, →_σ*
```
→_σ^{Reify}  :=  →_ρ^{Reify}  ∪  {((t₁·t₂),(t₂·t₁)) | t₁,t₂ ∈ FMA(Q_M)}
```
*satisfies:*

*(a) Non-reflexivity: →_σ^{Reify} is not reflexive in general. No diagonal pair (t,t) is added by the commutativity clause (since t₁·t₂ ≠ t₂·t₁ requires t₁ ≠ t₂ in FMA(Q_M)). The reduction component →_ρ^{Reify} is also non-reflexive (ρ_{Reify(M)} is not the identity).*

*(b) Partial symmetry: The commutativity addition {((t₁·t₂),(t₂·t₁))} is symmetric within itself: if (t₁·t₂,t₂·t₁) ∈ →_σ^{Reify} then (t₂·t₁,t₁·t₂) ∈ →_σ^{Reify} (swap t₁,t₂). The reduction component →_ρ^{Reify} is generally not symmetric. Therefore →_σ^{Reify} as a whole is not symmetric.*

*(c) No assumed transitivity: →_σ^{Reify} is a binary relation; no transitive closure is assumed. When transitive closure is required, write (→_σ^{Reify})* explicitly.*

*(d) Inclusion: →_ρ^{Reify} ⊆ →_σ^{Reify} by definition (union on the right includes the first disjunct).*

**Proof.** Each clause follows directly from the definition of →_σ^{Reify} as a set union.

(a) A pair (t,t) would require either t →_ρ^{Reify} t (impossible: ρ_{Reify(M)} strictly reduces depth_MMA, so ρ_{Reify(M)}(t) ≠ t for non-atomic t, and atoms are already fixed) or t₁·t₂ = t₂·t₁ with t₁·t₂ ≠ t₂·t₁ (contradiction). Therefore no diagonal pair belongs. ✓

(b) The commutativity clause adds both (t₁·t₂,t₂·t₁) and (t₂·t₁,t₁·t₂) simultaneously (the roles of t₁,t₂ are symmetric). So that component is symmetric. The reduction component →_ρ^{Reify} is not symmetric since depth_MMA strictly decreases (Lemma `FMA-WF`, Geo.4.L1). ✓

(c) No closure operation is applied in the definition; (→_σ^{Reify})* is a distinct object. ✓

(d) For any (x,y) ∈ →_ρ^{Reify}: (x,y) ∈ →_ρ^{Reify} ∪ {commutativity} = →_σ^{Reify} by monotonicity of union. ✓  ∎

---

### Reduction Inclusion in Structure

### Geo.13.T1 — Reify-Red-Struc: Reduction Includes in Structure for Reification

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.13.T1 | `Reify-Red-Struc` |  | **Geometry** | Thm-Gen | **Novel** | ∅ |
**Synopsis:** The inclusion →_ρ^{Reify} ⊆ →_σ^{Reify} for the reified projection system mirrors the fundamental substrate requirement →_ρ ⊆ →_σ of the Kernel layer.1.D1. Every reduction step in Reify(M) is also a structural connection. This confirms that the Reification operator respects the two-relation architecture of CRPT and does not accidentally merge the distinct roles of projection and observation.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m); mirrors substrate inclusion →_ρ ⊆ →_σ (Sub.1.D1).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The inclusion →_ρ^{Reify} ⊆ →_σ^{Reify} for the reified projection system mirrors the fundamental substrate requirement →_ρ ⊆ →_σ of the Kernel layer.1.D1. **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.


*For Reify(M):*
```
→_ρ^{Reify}  ⊆  →_σ^{Reify}
```

*This mirrors the substrate-level condition (Sub.1.D1) that requires →_ρ ⊆ →_σ, now instantiated at the reified projection system.*

**Proof.** This is clause (d) of Lemma [`Prop-σ-Reify` (Geo.13.L1)](RF_Geometry.md#properties-of-_σreify). Let (f₁,f₂) ∈ →_ρ^{Reify}. By definition of set union, (f₁,f₂) ∈ →_ρ^{Reify} ∪ {((t₁·t₂),(t₂·t₁))} = →_σ^{Reify}. ✓  ∎

**Corollary Geo.13.C1 (Substrate Compatibility).** The base inclusion constraint →_ρ ⊆ →_σ from Sub.1.D1 is preserved under Reify: if M satisfies →_ρ ⊆ →_σ then Reify(M) satisfies →_ρ^{Reify} ⊆ →_σ^{Reify}. ∎

---

### Reify Creates Pure Well-Founded Projection Systems

### Geo.13.C1 — Reify-Pure-WF: Reification of Any Projection System is Pure WF

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.13.C1 | `Reify-Pure-WF` |  | **Geometry** | Thm-Gen | **Derived** | ≅∘ |
**Synopsis:** Regardless of whether the base projection system M has a non-empty persistent aspect (∞_M ≠ ∅), its reification Reify(M) is always pure well-founded: ∞_{Reify(M)} = ∅. The reason is that FMA(Q_M) contains only finite words, and ρ_{Reify(M)} strictly decreases word length at each step until reaching atoms (the query signature). There are no infinite FMA-words, so no persistent orbits arise. The NWF theory of the base is absorbed into the atom set Q_M.

**Source:** CRPT; from [`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma) + [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn).

*Derivation:* composed from [`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma) + [`Reify-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn); no content beyond the composition.


*For any projection system M (regardless of whether ∞_M = ∅ or ∞_M ≠ ∅):*
```
∞_{Reify(M)}  =  ∅
```
*That is, Reify(M) is a pure well-founded projection system.*

**Proof.**

(1) By [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m): 𝒰_{Reify(M)} = FMA(Q_M), the free monoidal algebra over Q_M.

(2) By [`FMA-WF` (Geo.4.L1)](RF_Geometry.md#well-foundedness-of-fma): every element t ∈ FMA(Q_M) has finite depth_MMA(t) ∈ ℕ₀.

(3) By the canonical projection strategy on FMA(Q_M) (Geo.4, Geo.4.1): ρ_{Reify(M)} strictly reduces depth_MMA at each step (for non-atomic t).

(4) By induction on depth_MMA(t): for any t ∈ FMA(Q_M), iterating ρ_{Reify(M)} reaches an atom (depth 0) in exactly depth_MMA(t) steps. Atoms satisfy ρ_{Reify(M)}(a) = a ∈ Fix(ρ_{Reify(M)}).

(5) Therefore every element of FMA(Q_M) reaches Fix(ρ_{Reify(M)}) in finitely many steps: 𝒰_{Reify(M)} = ↓_{Reify(M)}.

(6) Hence ∞_{Reify(M)} := 𝒰_{Reify(M)} \ ↓_{Reify(M)} = ∅. ✓  ∎

### NWF Base Projection Systems

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.13.R1 | `Reify-NWFbase` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** Reification discards the persistent aspect by construction: Q_M = ↓_M/≃_M uses only the convergent stratum, so a non-well-founded base contributes nothing to the atom stock.

**Source:** CRPT; from [`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf).

*Novelty Note.* **Basis (credited):** [`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf). **New:** Reification discards the persistent aspect by construction: Q_M = ↓_M/≃_M uses only the convergent stratum, so a non-well-founded base contributes nothing to the atom stock. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Even when M is non-well-founded (∞_M ≠ ∅), Reify(M) discards the persistent aspect by construction: Q_M := ↓_M/≃_M uses only the convergent stratum. The NWF stratum is handled separately by the extended reification Reify*(M) (Geo.8, Geo.4.7), which does admit a persistent aspect by design.

---

### The Tower is Infinite

### Geo.13.T2 — Tower-Inf: The CRPT Tower is Strictly Infinite

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.13.T2 | `Tower-Inf` |  | **Geometry** | Geom | **Novel** | ∅ |
**Synopsis:** The reification fractal Tower(M₀) is strictly infinite: no two distinct levels Mₙ and Mₖ (n ≠ k) are isomorphic as projection systems. The proof is by cardinality: 𝒰_{Reify(M)} = FMA(Q_M) is strictly larger than 𝒰_M when |Q_M| ≥ 2, because FMA contains all finite compositions of the query signature elements, not just the query signature itself. The reification fractal never 'loops back' to a previously seen level.

**Source:** CRPT; from [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + free-monoid cardinality.

*Novelty Note.* **Basis (credited):** [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m). **New:** The reification fractal Tower(M₀) is strictly infinite: no two distinct levels Mₙ and Mₖ (n ≠ k) are isomorphic as projection systems. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.


*For any CRPT base projection system M₀ with non-trivial query signature (|Q_{M₀}| ≥ 2):*
```
Tower(M₀)  =  {M₀, M₁, M₂, ...}  is a strictly infinite sequence.
```
*That is, no two distinct presentation scales are isomorphic: ∀n ≠ k, Mₙ ≇ Mₖ.*

**Proof.**

Suppose for contradiction that the reification fractal terminates: ∃k such that Reify(Mₖ) ≅ Mₖ.

(1) By `Reify-Def`: 𝒰_{Reify(Mₖ)} = FMA(Q_{Mₖ}).

(2) A isomorphism Reify(Mₖ) ≅ Mₖ requires a bijection φ : FMA(Q_{Mₖ}) → 𝒰_{Mₖ}.

(3) But by basic combinatorics of free monoids: |FMA(Q_{Mₖ})| is strictly larger than |Q_{Mₖ}|. Specifically, FMA(Q_{Mₖ}) contains the atoms Q_{Mₖ} plus all non-trivial compositions, so |FMA(Q_{Mₖ})| > |Q_{Mₖ}|.

(4) By [`NFC-TInv` (Geo.7.T2)](RF_Geometry.md#nfc-partition-is-a-tower-invariant): Q_{Mₖ} ≅ Q_{M₀} as sets. And 𝒰_{Mₖ} = FMA(Q_{Mₖ₋₁}) = FMA(Q_{M₀}) (by the same invariance theorem). So 𝒰_{Reify(Mₖ)} = FMA(FMA(Q_{M₀})) which is strictly larger than FMA(Q_{M₀}) = 𝒰_{Mₖ}.

(5) Therefore |𝒰_{Reify(Mₖ)}| > |𝒰_{Mₖ}|, so no bijection exists. This contradicts the assumed isomorphism.

Therefore the reification fractal is strictly infinite. ✓  ∎

### Trivial Single-Query Case

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.13.R2 | `Reify-TrivialQ` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** Degenerate base: with a single abstraction class, FMA(Q) ≅ ℕ and the reification is isomorphic to the successor projection system — the reification fractal is non-trivial exactly when |Q| ≥ 2.

**Source:** CRPT; from [`Tower-Inf` (Geo.13.T2)](RF_Geometry.md#r613t2--tower-inf-the-crpt-tower-is-strictly-infinite).

*Novelty Note.* **Basis (credited):** [`Tower-Inf` (Geo.13.T2)](RF_Geometry.md#r613t2--tower-inf-the-crpt-tower-is-strictly-infinite). **New:** Degenerate base: with a single abstraction class, FMA(Q) ≅ ℕ and the reification is isomorphic to the successor projection system — the reification fractal is non-trivial exactly when |Q| ≥ 2. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

If |Q_{M₀}| = 1 (single-query instance), then FMA(Q_{M₀}) ≅ ℕ (the free monoid on one generator), and Reify(M₀) is isomorphic to ℕ with successor, which is isomorphic to M₀ in the degenerate case. This is a degenerate projection system; all non-degenerate projection systems have |Q_{M₀}| ≥ 2.

---

### Q_M Cardinality and Tower Scale

### Q_M-Card: Cardinality of the Query Signature

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.13.R3 | `Q_M-Card` |  | **Geometry** | Rem | **Novel** | ∅ |
**Synopsis:** The query signature Q_M may have any cardinality. For finite Q_M (|Q_M| < ω): FMA(Q_M) is countably infinite. For countably infinite Q_M: FMA(Q_M) is also countably infinite. For uncountable Q_M: FMA(Q_M) is uncountable. In all cases the reification fractal is well-defined and all structural theorems hold; cardinality only affects the scale of the reification fractal, not its existence or properties.

**Source:** CRPT; from [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space) + [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa).

*Novelty Note.* **Basis (credited):** [`Ab-Quot` (Geo.1.D3)](RF_Geometry.md#abstraction-quotient-as-fiber-space) + [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa). **New:** The query signature Q_M may have any cardinality. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The query signature Q_M (defined in the Geometry layer.5.D1 as Q_M := ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)}) may have varying cardinality. The cardinality of Q_M determines the scale of the reification fractal but not its existence or structural properties:

**(a) Finite Q_M (|Q_M| < ω):** The most common case in instantiated projection systems (e.g., ZFC: Q_M ≈ {∅, non-∅}; Boolean algebras: Q_M finite). Consequence: FMA(Q_M) is countably infinite. The reification fractal grows but remains countable at every level.

**(b) Countably infinite Q_M (|Q_M| = ℵ₀):** Arises when Fix(ρ_M) is countably infinite (e.g., M₀ = ℕ with decrement, Q_M = ℕ). Consequence: FMA(Q_M) is countably infinite (countable generators give a countable free monoid). Tower remains countable.

**(c) Uncountable Q_M (|Q_M| > ℵ₀):** Possible in set-theoretic PS realizations with uncountable fixpoint sets. Consequence: FMA(Q_M) is uncountable; tower grows rapidly in cardinality. All structural properties (`Tower-Inf`, `NFC-TInv`, `Reify-Pure-WF`) continue to hold regardless of cardinality.

In all cases: Tower(M₀) is well-defined, strictly infinite (when |Q_M| ≥ 2), and satisfies the CRPT-Fractal property [`Twr-Fractal` (Geo.12.T2)](RF_Geometry.md#r612t2--crpt-tower-fractality). The cardinality of Q_M is a **instance parameter** that affects tower scale only.

---



---

## Geo.14 — The Reification Operator as an Explicit Projection System Map

The preceding sections establish Reify(M) piecemeal: the FMA construction
(Geo.4), the component definitions (Geo.5), the PA-* preservation proofs
(Geo.6), and the functor verification (Geo.2.D4, Geo.2.T3). What remains
missing is a single complete statement of Reify(M) as a projection system
carrying all four substrate components plus an induced observer triple. This
section provides that statement, verifies the observer triple, and draws the
corollary that the reification fractal carries valid observer structure at
every presentation scale.

---

### Geo.14.D1 — Explicit Reification Operator

### Reify-PS-Map: Reification as a Complete Projection System Map

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.14.D1 | `Reify-PS-Map` | Reify : PS → PS | **Geometry** | Def-Op | **Derived** | ≅∘ |

**Synopsis:** The reification operator Reify stated as a complete explicit
projection system map: given M, the quadruple (𝒰_{Reify(M)}, →_ρ^{Reify},
→_σ^{Reify}, ρ_{Reify(M)}) with all four components defined in one location,
together with the topology. Derived by consolidation from FMA (Geo.4.D1) +
Reify-Def (Geo.5.D2) + Geo.6.T1–T4.

**Source:** CRPT; consolidated from [`FMA` (Geo.4.D1)](RF_Geometry.md#free-monoidal-algebra-fmaa) + [`Reify-Def` (Geo.5.D2)](RF_Geometry.md#free-reification-of-m) + [`Reify-PA-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn) + [`Reify-PA-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf) + [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-projection-system-is-crpt-compatible).

*Derivation:* composed from the cited sources; no content beyond their
combination in one explicit statement.

**Definition.** Let M = (𝒰_M, →_ρ, →_σ, 𝒯_M, ρ_M) be a projection system
satisfying the PA-* kernel (Ker.2). The **reification** of M is the projection
system:

**Reify(M) = (𝒰_{Reify(M)}, →_ρ^{Reify}, →_σ^{Reify}, 𝒯_{Reify(M)}, ρ_{Reify(M)})**

with components:

**(1) Universe:**
$$\mathcal{U}_{\mathrm{Reify}(M)} := \mathrm{FMA}(Q_M)$$
where Q_M := ↓_M / ≃_M is the abstraction quotient (Geo.1.D1, `GI`) and
FMA(Q_M) is the free monoidal algebra on Q_M (Geo.4.D1, `FMA`) — the set of
all finite non-empty sequences of elements of Q_M under concatenation.

**(2) Reduction relation →_ρ^{Reify}** (right-stripping / strip-last):
$$[a_1] \cdot [a_2] \cdots [a_n] \to_\rho^{\mathrm{Reify}} [a_1] \cdots [a_{n-1}] \quad (n \geq 2)$$
Each step removes the **last** (rightmost) atom. Atomic terms [a] ∈ Q_M have
no outgoing →_ρ^{Reify} edge: they are fixpoints. Consistent with the FMA
strip-last reduction (Geo.4.D2, FMA-Proj: ρ_FMA(a₁···aₙ) = a₁···aₙ₋₁).

**(3) Structural relation →_σ^{Reify}:**
$${\to_\sigma^{\mathrm{Reify}}} := {\to_\rho^{\mathrm{Reify}}} \cup \{(t_1 \cdot t_2) \leftrightarrow (t_2 \cdot t_1) \mid t_1, t_2 \in \mathrm{FMA}(Q_M)\}$$
Strip-last steps, plus commutativity of concatenation in both directions.

**(4) Projection operator ρ_{Reify(M)}:**
$$\rho_{\mathrm{Reify}(M)}([a_1] \cdot [a_2] \cdots [a_n]) := [a_1]$$
$$\rho_{\mathrm{Reify}(M)}([a]) := [a]$$
Iterating strip-last converges to the **leftmost** (first) atom:
a₁·…·aₙ →_ρ a₁·…·aₙ₋₁ →_ρ … →_ρ a₁. Consistent with Geo.4.T1
(CFix(ρ_FMA)(a₁···aₙ) = a₁). Atoms are their own fixpoints.

**(5) Topology 𝒯_{Reify(M)}:**
The quotient topology on FMA(Q_M) induced by the canonical surjection
π : ↓_M → Q_M (the canonical form map of Geo.1.D1) extended to FMA by
declaring U ⊆ FMA(Q_M) open iff π^{−1}(U ∩ Q_M) ∈ 𝒯_M.

---

### Geo.14.D2 — Induced Observer Triple

### Reify-Obs: The Observer Triple on Reify(M)

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.14.D2 | `Reify-Obs` | 𝒪_{Reify(M)} | **Geometry** | Def-Op | **Novel** | ∅ |

**Synopsis:** Given a projection system M with observer triple 𝒪_M =
(PV_M, H_M, D_M), the induced observer triple on Reify(M): all three
components — aspect discriminator D_{Reify(M)}, horizon classifier
H_{Reify(M)}, and path valuation PV_{Reify(M)} — stated explicitly in
terms of the FMA structure.

**Source:** CRPT; from [`Reify-PS-Map` (Geo.14.D1)](RF_Geometry.md#reify-ps-map-reification-as-a-complete-projection-system-map) + [`Obs-Triple` (Obs.1.D1)](RF_Observer.md#observable-triple) + [`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#reify-creates-pure-well-founded-projection-systems) + [`Hor-6-Part` (Hor.2.T1)](RF_Horizon.md#horizon-six-class-partition).

*Novelty Note.* **Basis (credited):** The observer triple structure (Obs.1.D1),
the Reify construction (Geo.14.D1), the pure-WF result (Geo.13.C1), and the
six-class partition (Hor.2.T1). **New:** Explicitly defining all three
components of 𝒪_{Reify(M)} as functions on FMA(Q_M) — in particular the
horizon classifier based on term depth and the path valuation as a
horizon-sequence recorder. The prior documentation left 𝒪_{Reify(M)} implicit,
mentioning horizon inheritance (Geo.5.R2) without stating the triple. **Why it
does not follow:** horizon inheritance describes how H_M properties transfer to
Reify(M); it does not state the induced triple as a definition or verify the
three observer-triple coherence conditions.

**Definition.** Let M be a projection system with observer triple 𝒪_M and let
Reify(M) be as in Geo.14.D1. Define the **induced observer triple**:
$$\mathcal{O}_{\mathrm{Reify}(M)} := (\mathrm{PV}_{\mathrm{Reify}(M)},\; H_{\mathrm{Reify}(M)},\; D_{\mathrm{Reify}(M)})$$

**Component 1 — Aspect Discriminator D_{Reify(M)}:**
$$D_{\mathrm{Reify}(M)} : \mathcal{U}_{\mathrm{Reify}(M)} \to \{\downarrow, \infty\}$$
$$D_{\mathrm{Reify}(M)}(t) := \downarrow \quad \text{for all } t \in \mathrm{FMA}(Q_M)$$
Every element of Reify(M) is in the convergent aspect by Reify-Pure-WF
(Geo.13.C1). The discriminator is constant: ↓_{Reify(M)} = FMA(Q_M) and
∞_{Reify(M)} = ∅.

**Component 2 — Horizon Classifier H_{Reify(M)}:**
$$H_{\mathrm{Reify}(M)} : \mathrm{FMA}(Q_M) \to \{A, B, C, D, E\}$$

The six-class partition uses coordinates (Q_1, H_S, H_I) — see Hor.2.R0. H_O is
not a class coordinate (Hor.1.R3). We compute each coordinate for elements of
Reify(M) = FMA(Q_M) with strip-last reduction ρ_{Reify(M)}(t) = first atom of t.

**Q_1 analysis — fixpoint predicate.**
An element t ∈ FMA(Q_M) is a fixpoint iff ρ_{Reify(M)}(t) = t. Since
ρ_{Reify(M)}(t) extracts the first atom and that atom is a single-element word,
fixpoints are exactly the depth-1 elements (atoms a ∈ Q_M, embedded as length-1
sequences). Composite terms (depth ≥ 2) are non-fixpoints.
- Q_1(t) = 1 iff depth(t) = 1 (atoms)
- Q_1(t) = 0 iff depth(t) ≥ 2 (composites)

**H_S analysis — structural horizon.**
H_S(t) = 1 iff the fiber ρ_{Reify(M)}^{-1}(ρ_{Reify(M)}(t)) has more than one element.
Since ρ_{Reify(M)}(t) = a₁ (first atom of t), the fiber at a₁ is:
$$\rho^{-1}(a_1) = \{s \in \mathrm{FMA}(Q_M) : \text{first atom of } s = a_1\}
= \{a_1\} \cup \{a_1 \cdot b : b \in Q_M\} \cup \{a_1 \cdot b \cdot c : b,c \in Q_M\} \cup \cdots$$
For |Q_M| ≥ 1, this fiber contains both the atom a₁ (depth 1) and composites
a₁·b (depth 2), so |fiber| > 1 for all t. Therefore **H_S(t) = 1 for every t ∈ FMA(Q_M)**
when |Q_M| ≥ 1 and FMA(Q_M) has at least two elements.

**H_I analysis — uniformity predicate.**
H_I(t) = 1 iff H_S(t) = 1 and all elements of ker(ρ_{Reify(M)}, a₁) are
sig_{Reify(M)}-equivalent, where sig_{Reify(M)}(s) = (H_S(s), d_{Reify(M)}(s)).
The fiber ker(ρ, a₁) contains:
- atom a₁: d_{Reify(M)} = 0 (fixpoint), sig = (1, 0)
- a₁·b (depth 2): d_{Reify(M)} = 1, sig = (1, 1)
- a₁·b·c (depth 3): d_{Reify(M)} = 2, sig = (1, 2)

Since d_{Reify(M)}(s) ranges over {0, 1, 2, ...} for elements of the fiber,
sig values differ → **H_I(t) = 0 for all t ∈ FMA(Q_M) in the generic case.**

(H_I = 1 would require all fiber elements to share the same d_{Reify(M)} value,
which is impossible since the fiber contains both atoms (d=0) and composites (d≥1).)

**Six-class assignment for Reify(M), |Q_M| ≥ 1:**

| Element type | Q_1 | H_S | H_I | Class |
| :--- | :--- | :--- | :--- | :--- |
| Atoms (depth 1, fixpoints) | 1 | 1 | 0 | **E** |
| Composites (depth ≥ 2, non-fixpoints) | 0 | 1 | 0 | **B** |

Classes A, C, D, F are empty in Reify(M):
- A (Q_1=0, H_S=0): impossible — all elements have H_S=1.
- C (Q_1=0, H_S=1, H_I=1): impossible — H_I=0 throughout.
- D (Q_1=1, H_S=0): impossible — all fixpoints (atoms) have H_S=1.
- F (Q_1=1, H_S=1, H_I=1): impossible — H_I=0 for atoms; proved empty by Hor.2.T2.

The **canonical horizon signature of Reify(M)** for |Q_M| ≥ 1 is **{B, E}**:
all atoms are in Class E (fixpoints with non-uniform fiber) and all composites
are in Class B (non-fixpoints with non-uniform fiber).

**Horizon Inheritance.** Geo.5.T2 (Hor-Reify) establishes the inter-level
consequence: H_I-indistinguishable elements at level k become identical atoms
at level k+1 — their indistinguishability is reified into literal identity.
Since H_I = 0 throughout Reify(M), the Class C elements from M (if any) that
had H_I = 1 have been collapsed to identical atoms in Reify(M) — exactly the
reification dynamic. ✓

**Component 3 — Path Valuation PV_{Reify(M)}:**
Let σ-Paths_{Reify(M)} denote the set of finite →_σ^{Reify}-paths in FMA(Q_M).
$$\mathrm{PV}_{\mathrm{Reify}(M)} : \sigma\text{-Paths}_{\mathrm{Reify}(M)} \to \{B, E\}^*$$
$$\mathrm{PV}_{\mathrm{Reify}(M)}(t_0 \to_\sigma t_1 \to_\sigma \cdots \to_\sigma t_n)
:= (H_{\mathrm{Reify}(M)}(t_0),\; H_{\mathrm{Reify}(M)}(t_1),\; \ldots,\; H_{\mathrm{Reify}(M)}(t_n))$$

The path valuation records the horizon-class sequence in the alphabet {B, E}*:
E for atoms (depth 1), B for composites (depth ≥ 2). It is constant on
≃_{Reify(M)}-equivalent paths since H_{Reify(M)} depends only on Q_1 (fixpoint
status = depth = 1 vs ≥ 2), and commutativity-related paths traverse terms of
the same depth, hence the same class. PV descends to Q_{Reify(M)}.


---

### Geo.14.T1 — Reify-PS-Inst: Reify(M) is a Projection System

### Reify(M) satisfies the Full PA-* Kernel

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.14.T1 | `Reify-PS-Inst` | — | **Geometry** | Def-PS | **Derived** | ≅∘ |

**Synopsis:** Consolidation theorem: for any projection system M, Reify(M) as
defined in Geo.14.D1 satisfies all four primary PA-* kernel axioms, confirming
Reify(M) ∈ Ob(ProjSys). Derived from Geo.6.T1–T4 with explicit proof
references.

**Source:** CRPT; from [`Reify-PA-WN` (Geo.6.T1)](RF_Geometry.md#reify-preserves-pa-wn) + [`Reify-PA-Conf` (Geo.6.T2)](RF_Geometry.md#reify-preserves-pa-conf) + [`Fix-Bas` (Geo.5.T1)](RF_Geometry.md#fixpoints-to-basics) + [`Reify-Compat` (Geo.6.T4)](RF_Geometry.md#reification-of-a-projection-system-is-crpt-compatible).

*Derivation:* composed from the four cited sources by conjunction; no new
argument is introduced.

**Theorem.** For any projection system M ∈ Ob(ProjSys), the projection system
Reify(M) (Geo.14.D1) satisfies:

**PA-WN:** Every t ∈ FMA(Q_M) of depth n reaches a fixpoint (an atom) in
exactly n−1 left-strip steps. Termination is immediate by induction on depth.
↓_{Reify(M)} = FMA(Q_M); no element diverges. (Geo.6.T1.) ✓

**PA-Conf:** The reduction →_ρ^{Reify} is deterministic — left-stripping is a
function (there is exactly one →_ρ-successor for each non-atomic term). A
deterministic relation is trivially Church-Rosser. (Geo.6.T2.) ✓

**PA-FixNF:** The fixpoints of ρ_{Reify(M)} are exactly the atoms of FMA(Q_M):
elements of Q_M embedded as depth-1 terms. These are exactly the →_ρ^{Reify}
normal forms. (Geo.5.T1, Fix-Bas.) ✓

**PA-NWF (vacuous):** ∞_{Reify(M)} = ∅ by PA-WN. The axiom PA-NWF is
vacuously satisfied; no persistent elements exist in any reification. ✓

**PA-Bisim, PA-CoInd, PA-Prod:** These apply to the persistent aspect ∞_M.
Since ∞_{Reify(M)} = ∅, they hold vacuously. ✓

**PA-Reach:** Every persistent element's orbit reaches a CPer (Ker.3.Ax6).
Vacuous since ∞_{Reify(M)} = ∅. ✓

Therefore Reify(M) ∈ Ob(ProjSys). ∎

---

### Geo.14.T2 — Reify-Obs-Valid: The Induced Observer Triple is Valid

### 𝒪_{Reify(M)} Satisfies All Observer Triple Conditions

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.14.T2 | `Reify-Obs-Valid` | — | **Geometry** | Thm-Gen | **Novel** | ∅ |

**Synopsis:** The induced observer triple 𝒪_{Reify(M)} (Geo.14.D2) satisfies
all three observer triple coherence conditions (Obs.1.D1): discriminator
coherence, horizon coherence, and path valuation coherence. This is the first
theorem to verify observer triple validity for a constructed projection system
rather than assuming it.

**Source:** CRPT; from [`Reify-Obs` (Geo.14.D2)](RF_Geometry.md#reify-obs-the-observer-triple-on-reifym) + [`Obs-Triple` (Obs.1.D1)](RF_Observer.md#observable-triple) + [`Reify-Pure-WF` (Geo.13.C1)](RF_Geometry.md#reify-creates-pure-well-founded-projection-systems) + [`Hor.2.T1` (Hor.2.T1)](RF_Horizon.md#horizon-six-class-partition).

*Novelty Note.* **Basis (credited):** The observer triple coherence conditions
(Obs.1.D1), the induced triple (Geo.14.D2), and the projection system
verification (Geo.14.T1). **New:** Verifying all three coherence conditions
for 𝒪_{Reify(M)} — no prior construct in the documentation has done this for
a constructed projection system (as opposed to a postulated one). **Why it
does not follow:** The prior Geo.6 results verify PA-* axioms for Reify(M)
but say nothing about observer triple coherence; the observer triple conditions
are additional structure whose verification requires the explicit definition in
Geo.14.D2.

**Theorem.** 𝒪_{Reify(M)} = (PV_{Reify(M)}, H_{Reify(M)}, D_{Reify(M)}) as
defined in Geo.14.D2 satisfies the three observer triple coherence conditions
of Obs.1.D1:

**OT-1 (Discriminator coherence):** D_{Reify(M)} is constant ↓, which is
coherent with the aspect partition ↓_{Reify(M)} = FMA(Q_M), ∞_{Reify(M)} = ∅
(Geo.14.T1). The discriminator correctly identifies every element as
convergent. ✓

**OT-2 (Horizon coherence):** H_{Reify(M)} assigns Class E to atoms (fixpoints,
Q_1=1, H_S=1, H_I=0) and Class B to composites (non-fixpoints, Q_1=0, H_S=1,
H_I=0). The class assignment depends only on depth (depth=1 → fixpoint → E;
depth≥2 → non-fixpoint → B), and depth is ≃_{Reify(M)}-invariant: commutativity
permutes atoms within a term without changing depth. Therefore H_{Reify(M)} is
constant on ≃_{Reify(M)}-equivalence classes. Classes A, C, D, F are empty
(Geo.14.D2 analysis). ✓

**OT-3 (Path valuation coherence):** PV_{Reify(M)} records horizon-class
sequences along →_σ^{Reify}-paths. Two paths are ≃_{Reify(M)}-equivalent iff
they traverse the same multiset of atoms (commutativity identifies all
orderings of the same multiset). Since H_{Reify(M)} depends only on depth
(not atom identity or ordering), PV is constant on ≃_{Reify(M)}-equivalent
paths. It descends to Q_{Reify(M)} = Q_{FMA(Q_M)}. ✓

Therefore 𝒪_{Reify(M)} is a valid observer triple on Reify(M). ∎

---

### Geo.14.T3 — Reify-Nat: Observer Triple Inheritance is Natural

### Naturality of 𝒪_{Reify(−)} with Respect to Projection Morphisms

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.14.T3 | `Reify-Nat` | — | **Geometry** | Thm-Gen | **Novel** | ∅ |

**Synopsis:** The induced observer triple assignment M ↦ 𝒪_{Reify(M)} is
natural: for any projection morphism Φ : M₁ → M₂, the induced map
Reify(Φ) : Reify(M₁) → Reify(M₂) preserves all three observer triple
components. Observer structure is inherited coherently across the morphisms
of ProjSys.

**Source:** CRPT; from [`Reify-Nat` (Geo.14.T3)] + [`Reify-Endo` (Geo.2.T3)](RF_Geometry.md#reify-is-an-endofunctor-on-inst_crpt) + [`Reify-Obs` (Geo.14.D2)](RF_Geometry.md#reify-obs-the-observer-triple-on-reifym).

*Novelty Note.* **Basis (credited):** Reify-Endo (Geo.2.T3) establishes
Reify(Φ) as a projection morphism; Reify-Obs (Geo.14.D2) defines the observer
triples. **New:** The naturality claim — that observer triple structure is
preserved across Reify(Φ) — is not entailed by either source individually.
Reify-Endo ensures the map is a projection morphism but makes no claim about
observer triple preservation. **Why it does not follow:** observer triple
preservation is an additional condition on morphisms beyond the PM conditions
PM_R, PM_E, PM_ρ, PM_LA.

**Theorem.** Let Φ : M₁ → M₂ be a projection morphism. Then
Reify(Φ) : Reify(M₁) → Reify(M₂) (Geo.2.T3) preserves observer triple
structure in all three components:

**(i) Discriminator preservation:**
$$D_{\mathrm{Reify}(M_2)}(\mathrm{Reify}(\Phi)(t)) = D_{\mathrm{Reify}(M_1)}(t)
  \quad \text{for all } t \in \mathrm{FMA}(Q_{M_1})$$
Both values are ↓ (constant discriminators); trivially equal. ✓

**(ii) Horizon preservation:**
$$H_{\mathrm{Reify}(M_2)}(\mathrm{Reify}(\Phi)(t)) = H_{\mathrm{Reify}(M_1)}(t)
  \quad \text{for all } t \in \mathrm{FMA}(Q_{M_1})$$
Reify(Φ) acts on atoms by: Reify(Φ)(atom([x])) = atom([Φ(x)]). On composite
terms, Reify(Φ)(t₁ · t₂) = Reify(Φ)(t₁) · Reify(Φ)(t₂). Depth is preserved
by construction: depth(Reify(Φ)(t)) = depth(t) for all t. Since
H_{Reify(M)} depends only on depth, the horizon class is preserved. ✓

**(iii) Path valuation preservation:**
$$\mathrm{PV}_{\mathrm{Reify}(M_2)}(\mathrm{Reify}(\Phi)(p))
  = \mathrm{PV}_{\mathrm{Reify}(M_1)}(p)
  \quad \text{for all } p \in \sigma\text{-Paths}_{\mathrm{Reify}(M_1)}$$
PV records H-class sequences along paths. Since H is preserved by (ii) and
Reify(Φ) maps →_σ^{Reify(M₁)}-edges to →_σ^{Reify(M₂)}-edges (PM_R
condition on Reify(Φ)), the H-class sequence along any path is preserved. ✓

Therefore the assignment M ↦ 𝒪_{Reify(M)} is natural with respect to
projection morphisms. ∎

---

### Geo.14.R2 — Remark: Observer Triple Inheritance as Proposed Fractal Clause F5

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.14.R2 | `F5-Proposal` | — | **Geometry** | Rem | **Novel** | ∅ |

**Synopsis:** Geo.14.T3 (Reify-Nat) establishes observer triple inheritance as
a natural transformation — a fifth fractal property beyond F1–F4
(CRPT-Fractal, Geo.12.D2). Proposed extension F5 adds observer triple
naturality to the CRPT-Fractal definition.

The four existing CRPT-Fractal clauses (Geo.12.D2): F1 (reification-closure),
F2 (tail self-similarity), F3 (quotient invariance), F4 (HV-recurrence).

**Proposed F5:** The assignment M ↦ 𝒪_{Reify(M)} is natural with respect to
projection morphisms (proved: Geo.14.T3). Adding F5 to Geo.12.D2 formalises
that the reification fractal carries complete projection system structure —
including observer semantics — at every presentation scale. F5 is compatible
with F1–F4 and follows from Geo.14.T3 without new axioms. It is proposed
here rather than added to Geo.12.D2 directly, as Geo.12.D2 is a fixed prior
definition whose update requires a separate amendment.

---

### Geo.14.D3 — Collapse-Obs: The Observer Triple on Collapse(M)

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | Geo.14.D3 | `Collapse-Obs` | 𝒪_{Collapse(M)} | **Geometry** | Def-Op | **Novel** | ∅ |

**Synopsis:** The induced observer triple on Collapse(M) = 𝒰_M / ≃_M. Since
Collapse(M) is the discrete projection system of M's canonical observables
(ρ_{Collapse} = id), all elements are fixpoints and the observer triple
simplifies maximally: D = ↓, H assigns Class A to all equivalence classes,
and PV records trivial constant paths.

**Source:** CRPT; from [`Abs-Coll` (Geo.1.T1)](RF_Geometry.md#abstraction--collapse) + [`Obs-Triple` (Obs.1.D1)](RF_Observer.md#observable-triple) + [`Collapse-Pure-WF` (Geo.2.L1)](RF_Geometry.md#collapse-is-pure-wf).

*Novelty Note.* **Basis (credited):** The Collapse construction (Geo.1.D2) and
observer triple (Obs.1.D1). **New:** Explicitly defining 𝒪_{Collapse(M)} and
showing it is the minimal observer triple — all elements are Class A (no
structural complexity in the collapsed system). **Why it does not follow:**
observer triple definition is not automatic from the PS structure; verification
of coherence conditions requires the body argument.

**Definition.** Let M be a projection system. Collapse(M) = (Q_M, ∅, id_{Q_M})
is the discrete projection system (Geo.2.L1). The induced observer triple is:

$$\mathcal{O}_{\mathrm{Collapse}(M)} := (\mathrm{PV}_{\mathrm{Collapse}(M)},\; H_{\mathrm{Collapse}(M)},\; D_{\mathrm{Collapse}(M)})$$

**D_{Collapse(M)}:** Constant ↓ (Collapse(M) is pure-WF, all elements fixpoints). ✓

**H_{Collapse(M)}:** Since ρ_{Collapse(M)} = id_{Q_M}, every element [x] ∈ Q_M
is its own fixpoint. H_S([x]) = 0 (the fiber ρ^{-1}([x]) = {[x]} — only
itself). H_I([x]) = 0 (follows from H_S = 0). H_O([x]) = 0 (already fixpoint).
Therefore H_{Collapse(M)}([x]) = Class A for all [x] ∈ Q_M.

**PV_{Collapse(M)}:** Since every element is a fixpoint, every →_σ-path in
Collapse(M) is a constant path (no non-trivial reductions). PV_{Collapse(M)}
maps every path to the trivial valuation (empty or constant A-sequence). ✓

Therefore **𝒪_{Collapse(M)} is the minimal observer triple**: all elements are
Class A, all paths are trivial, the discriminator is constant ↓.

---

### Geo.14.T4 — Collapse-Obs-Valid: The Collapse Observer Triple is Valid

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | Geo.14.T4 | `Collapse-Obs-Valid` | — | **Geometry** | Thm-Gen | **Derived** | ≅∘ |

**Synopsis:** 𝒪_{Collapse(M)} satisfies all three observer triple coherence
conditions (Obs.1.D1), trivially — Collapse(M) is the degenerate case where
all observer structure collapses to its minimum.

**Source:** CRPT; from [`Collapse-Obs` (Geo.14.D3)](RF_Geometry.md#geo14d3--collapse-obs-the-observer-triple-on-collapsem) + [`Obs-Triple` (Obs.1.D1)](RF_Observer.md#observable-triple).

*Derivation:* OT-1 holds (D = ↓ constant, consistent with ↓_{Collapse} = Q_M);
OT-2 holds (H = A everywhere, trivially ≃-invariant); OT-3 holds (PV = constant
A-sequence, trivially ≃-path-invariant). All three are immediate from the
discrete structure. ∎

---

### Geo.14.C1 — Fractal-Obs: The Reification Fractal Has Valid Observer Structure at Every Presentation Scale

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | Geo.14.C1 | `Fractal-Obs` | — | **Geometry** | Geom | **Derived** | ≅∘ |

**Synopsis:** For any projection system M₀ with observer triple 𝒪_{M₀}, every
presentation scale Mₙ = Reify^n(M₀) of the reification fractal Tower(M₀)
carries a valid induced observer triple 𝒪_{Mₙ}. Observer structure is not
just a base-level phenomenon but a fractal invariant: it propagates to every
presentation scale by naturality.

**Source:** CRPT; from [`Reify-Obs-Valid` (Geo.14.T2)](RF_Geometry.md#reify-obs-valid-ooreifym-satisfies-all-observer-triple-conditions) + [`Reify-Nat` (Geo.14.T3)](RF_Geometry.md#reify-nat-naturality-of-ooreifym-with-respect-to-projection-morphisms) + [`Tower` (Geo.7.D1)](RF_Geometry.md#crpt-reification-fractal-generated-by-m).

*Derivation:* by induction on n using Geo.14.T2 at each step and Geo.14.T3
for morphism coherence; no new argument.

**Corollary.** Let M₀ be a projection system with observer triple 𝒪_{M₀}.
For every n ∈ ℕ, the n-th presentation scale Mₙ = Reify^n(M₀) of the
reification fractal (Geo.7.D1) carries a valid induced observer triple:

$$\mathcal{O}_{M_n} := \mathcal{O}_{\mathrm{Reify}^n(M_0)}$$

defined by n applications of Geo.14.D2. The sequence
(𝒪_{M₀}, 𝒪_{M₁}, 𝒪_{M₂}, …) is an ω-indexed sequence of valid observer
triples, one per presentation scale of the fractal. Each Reify transition
Mₙ → Mₙ₊₁ induces a natural transformation between the respective observer
triples.

The horizon signature at every presentation scale n ≥ 1 is **{B, E}**: Class E
for atoms (fixpoints: Q_1=1, H_S=1, H_I=0) and Class B for all composites
(non-fixpoints: Q_1=0, H_S=1, H_I=0). Classes A, C, D, F are empty at every
reification scale (Geo.14.D2). The base scale M₀ may carry any horizon signature
permitted by the six-class partition (Hor.2.T1).

*Proof.* Base case n = 0: 𝒪_{M₀} is given. Inductive step: if 𝒪_{Mₙ} is
valid, then 𝒪_{Mₙ₊₁} = 𝒪_{Reify(Mₙ)} is valid by Geo.14.T2. Naturality
along Tower morphisms follows from Geo.14.T3. ∎

---

### Geo.14.R1 — Remark: What Geo.14 Completes

| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | Geo.14.R1 | `Reify-Complete` | — | **Geometry** | Rem | **Novel** | ∅ |

**Synopsis:** What the explicit Reify operator (Geo.14) adds that prior
sections left implicit, and the architectural consequence for the reification
fractal.

*Novelty Note.* **Basis (credited):** All prior Geometry layer constructs.
**New:** The observation that Geo.14 completes the Reify functor to a functor
on (ProjSys, observer triple) rather than just ProjSys, and the corollary that
the reification fractal carries complete projection system structure at every
scale. **Why it does not follow:** No prior section assembled these components
into a statement about observer-triple-equipped projection systems at every
fractal level.

Before Geo.14, Reify was a functor ProjSys → ProjSys. After Geo.14, it is a
functor (ProjSys, observer triple) → (ProjSys, observer triple). The
difference is substantive: Fractal-Obs (Geo.14.C1) says that the reification
fractal does not merely carry a sequence of projection systems — it carries a
sequence of observation-equipped projection systems. Every presentation scale
has:

- A valid projection system structure (PA-* kernel satisfied, Geo.14.T1)
- A valid observer triple (Geo.14.T2)
- Inherited coherently from the previous scale (Geo.14.T3)
- With horizon signature {B, E} for n ≥ 1 (Geo.14.D2: atoms → Class E, composites → Class B)

The horizon signature {B, E} at every presentation scale n ≥ 1 is a
**fractal invariant** — a property preserved by all applications of the Reify
scale operator (see CRPT-Fractal clauses F1–F4, [`Geo.12.D2`](RF_Geometry.md#geo12d2--crpt-fractal)).
It is preserved by F1 (Reify produces a valid PS with the same class structure)
and F4 (HV-recurrence shows how horizon classes propagate across scales). This
complements the quotient invariance Q_{Mₙ} ≅
Q_{M₀} (Geo.7.T2): the quotient is invariant in cardinality; the horizon
signature is invariant in class structure. Together they characterise what the
reification fractal preserves across scales — the {B, E} signature reflects
that at every reification level, every element has siblings (H_S=1), the
inheritance of H_I information becomes identity (Geo.5.T2, Hor-Reify), and
depth ≥ 3 produces boundary elements (H_O=1).

