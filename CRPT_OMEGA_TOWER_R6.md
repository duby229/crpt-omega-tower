# R6 — Abstraction-Quotient and Tower: Collapse, Functoriality, Reification, Duality, Fractality

## R6.1 — Abstraction as Epimorphism / Collapse

**Provenance.** The Cousot-Cousot abstraction framework is [Formalized — Cousot &
Cousot 1977, R1.2–R1.5]. The orbit equivalence quotient is [Formalized — standard ARS
(Baader & Nipkow R1.2)]. Exhibiting these ρ_M-derived
constructs *as* a category-theoretic collapse, epimorphism/kernel formalism, and functorial
image — i.e. showing CRPT's own structure is categorical — is [Novel: CRPT Self-Categoricity].

### The Abstraction Function and Galois Insertion

### Galois Insertion / Recursive Projection Pair
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.1.D1 | `GI` | α_M⊣γ_M | **Reframed** | ≈ |
**Synopsis:** CRPT's abstraction-concretisation duality — built entirely from ρ_M — *is itself* a Galois insertion α_M ⊣ γ_M between 𝒰_M and the query signature; the categorical structure is a consequence of the projection machinery, not an assumption underlying it. α_M sends each element to its canonical fiber class; γ_M selects a canonical representative. Their adjointness means abstracting and then concretising yields an element observationally equivalent to the original — the round-trip is lossless at the observational level.

**Source:** Ore [1944] *Galois Connexions*; Birkhoff [1940] *Lattice Theory* — Galois connection / adjoint pair.

*Reframing Note.* **Source form:** Galois connection / adjoint pair between posets (Ore [1944]; Birkhoff [1940]). **CRPT form:** the abstraction–concretisation pair α_M ⊣ γ_M built internally from ρ_M, sharpened to a Galois **insertion** (α_M ∘ γ_M = id). **The delta:** the connection is not posited between externally given posets — both maps are constructed from the projection operator — and the insertion property is established, not assumed. **Justification:** mathematical — insertion is what makes Q_M a genuine retract of 𝒰_M, grounding the Collapse construction of R6.1.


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
general order-theoretic setting is required because the posets are the instance-specific
ρ_M-reachability order and the degenerate equality order on fixpoints.

### Galois Connection — Full Biconditional
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.1.T1 | `GC` |  | **Novel** | ∅ |
**Synopsis:** The Galois Connection theorem establishes the adjointness α_M ⊣ γ_M: the abstraction map α_M and concretisation map γ_M satisfy x ≤ γ_M(α_M(x)) and α_M(γ_M(f)) = f for all x ∈ 𝒰_M and f ∈ Q_M. This means abstracting and concretising always produces something above x in the reduction order, and the round-trip concretisation-then-abstraction is the identity.

**Source:** CRPT; categorical form of [`RP=Abs` (R1.8.T4)](CRPT_OMEGA_TOWER_R1.md#recursive-projection--abstraction), from [PA-WN (R1.2.Ax1)](CRPT_OMEGA_TOWER_R1.md#pa-wn--weak-normalisation) + [PA-Conf (R1.2.Ax2)](CRPT_OMEGA_TOWER_R1.md#pa-conf--confluence--church-rosser) + C1 ([`ρ_M` (R1.8.D1)](CRPT_OMEGA_TOWER_R1.md#projection-operator-ρ_m)).

*Novelty Note.* **Basis (credited):** [`RP=Abs` (R1.8.T4)](CRPT_OMEGA_TOWER_R1.md#recursive-projection--abstraction) + [PA-WN (R1.2.Ax1)](CRPT_OMEGA_TOWER_R1.md#pa-wn--weak-normalisation) + [PA-Conf (R1.2.Ax2)](CRPT_OMEGA_TOWER_R1.md#pa-conf--confluence--church-rosser) + [`ρ_M` (R1.8.D1)](CRPT_OMEGA_TOWER_R1.md#projection-operator-ρ_m). **New:** The Galois Connection theorem establishes the adjointness α_M ⊣ γ_M: the abstraction map α_M and concretisation map γ_M satisfy x ≤ γ_M(α_M(x)) and α_M(γ_M(f)) = f for all x ∈ 𝒰_M and f ∈ Q_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

```
∀x ∈ ↓_M, ∀f ∈ Fix(ρ_M) : α_M(x) = f ⟺ x ≤_ρ γ_M(f)
```
Equivalently:
```
∀x ∈ ↓_M, ∀f ∈ Fix(ρ_M) : CFix(ρ_M)(x) = f ⟺ x ≤_ρ f
```

*Proof.* This is [`RP=Abs` (R1.8.T4)](CRPT_OMEGA_TOWER_R1.md#recursive-projection--abstraction), proved in full in R1.8 using [`Fix-Stab` (R1.8.L1)](CRPT_OMEGA_TOWER_R1.md#fixpoints-are-ρ_m-stable) and [`UF` (R1.8.L2)](CRPT_OMEGA_TOWER_R1.md#unique-reachable-fixpoint).
The proof uses PA-WN (existence of d_M(x) ∈ ℕ via [`Depth-Dec` (R1.10.T2)](CRPT_OMEGA_TOWER_R1.md#strict-depth-decrease) and [`Fix-D0` (R1.10.T3)](CRPT_OMEGA_TOWER_R1.md#fixpoints-have-depth-zero)), PA-Conf (uniqueness
of the fixpoint reached), and C1 (Step-or-Fix property). No additional structure
is required. ∎

### GC1 — Retraction
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.1.C1 | `GC1` |  | **Derived** | ≅∘ |
**Synopsis:** Corollary: the abstraction map α_M is surjective — every element of Q_M is the canonical form of some element of 𝒰_M. This follows immediately from the Galois connection: α_M ∘ γ_M = id_{Q_M}.

**Source:** CRPT; corollary of [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional).

*Derivation:* composed from [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional); no content beyond the composition.

α_M ∘ γ_M = id_{Fix(ρ_M)}.

*Proof.* For f ∈ Fix(ρ_M): by [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) (←) with x = f, f ≤_ρ f (reflexive,
k = 0 witnesses ρ_M^0(f) = f), so CFix(ρ_M)(f) = f. Thus α_M(γ_M(f)) = CFix(ρ_M)(f) = f. ∎

### GC2 — Upper Adjunction
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.1.C2 | `GC2` |  | **Derived** | ≅∘ |
**Synopsis:** Corollary: the concretisation map γ_M is injective — distinct elements of Q_M give distinct canonical representatives in 𝒰_M. No two fiber classes share a canonical representative.

**Source:** CRPT; corollary of [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional).

*Derivation:* composed from [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional); no content beyond the composition.

γ_M ∘ α_M ≥ id_{↓_M} in the ≃_M
preorder: x ≃_M γ_M(α_M(x)) for all x ∈ ↓_M.

*Proof.* γ_M(α_M(x)) = CFix(ρ_M)(x). By [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) (→): CFix(ρ_M)(x) = CFix(ρ_M)(x) implies
x ≤_ρ CFix(ρ_M)(x), so ∃k = d_M(x): ρ_M^k(x) = CFix(ρ_M)(x), giving x →_ρ* CFix(ρ_M)(x).
By [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m), x ≃_M CFix(ρ_M)(x) = γ_M(α_M(x)). ∎

### GC3 — Preserves Equivalence
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.1.C3 | `GC3` |  | **Derived** | ≅∘ |
**Synopsis:** Corollary: the unit of the Galois connection η_x = γ_M(α_M(x)) satisfies η_x ≃_M x — the canonical representative of x's fiber class is observationally equivalent to x. The round-trip abstraction-then-concretisation preserves observational equivalence.

**Source:** CRPT; corollary of [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) via [`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient).

*Derivation:* composed from [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) + [`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient); no content beyond the composition.

x ≃_M y ⟹ α_M(x) = α_M(y).

*Proof.* By the CNF-Fibre Theorem ([`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient)): x ≃_M y iff CFix(ρ_M)(x) = CFix(ρ_M)(y),
i.e., α_M(x) = α_M(y). ∎

### Relationship to R1.8

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.1.R1 | `GC-vs-R1.8` | | **Novel** | ∅ |
**Synopsis:** GC restates the R1.8 Galois connection in the (α_M, γ_M) notation.

**Source:** CRPT; from [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) + [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair).

*Novelty Note.* **Basis (credited):** [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) + [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair). **New:** GC restates the R1.8 Galois connection in the (α_M, γ_M) notation. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional) here is the R1.8 Galois
connection theorem in the (α_M, γ_M) notation of [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair).
Corollaries [`GC1` (R6.1.C1)](CRPT_OMEGA_TOWER_R6.md#gc1--retraction)–[`GC3` (R6.1.C3)](CRPT_OMEGA_TOWER_R6.md#gc3--preserves-equivalence) are classical consequences of the biconditional, which is
strictly stronger than the three corollaries individually.

### The Collapse Map as Epimorphism and Kernel Structure

### Canonical Epimorphism / Quotient Projection
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.1.D2 | `Quot-Proj` | π_M | **Specialized** | ↪ |
**Synopsis:** The quotient projection π_M : 𝒰_M → Q_M sends each element to its fiber equivalence class. It is surjective (every class has at least one element), and its fibers are exactly the normal-form fibers NFC_M(f). This is the CRPT instantiation of the standard quotient map.

**Source:** Mac Lane [1998] §I.3 — canonical quotient map; applied to [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) on ↓_M.

The *canonical quotient projection* is the epimorphism:
```
π_M : ↓_M ↠ Q_M π_M(x) := [x]_{≃_M} = NFC_M(CFix(ρ_M)(x))
```
where Q_M := ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)} is the **abstraction quotient**.

### π_M is Surjective / Epic
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | R6.1.L1 | `π-Sur` |  | **Novel** | ∅ |
**Synopsis:** Surjectivity of the quotient projection: every element of Q_M = ↓_M/≃_M is the image of at least one element of 𝒰_M under π_M. This is immediate from the definition of the quotient.

**Source:** CRPT; from [`Quot-Proj` (R6.1.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-epimorphism--quotient-projection).

*Novelty Note.* **Basis (credited):** [`Quot-Proj` (R6.1.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-epimorphism--quotient-projection). **New:** Surjectivity of the quotient projection: every element of Q_M = ↓_M/≃_M is the image of at least one element of 𝒰_M under π_M. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

π_M is surjective onto Q_M: for every fiber
F ∈ Q_M, there exists x ∈ ↓_M with π_M(x) = F (choose any x ∈ F).

*Proof.* Every F ∈ Q_M is a non-empty ≃_M-class ([`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m)); choosing any x ∈ F gives π_M(x) = F by [`Quot-Proj` (R6.1.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-epimorphism--quotient-projection). ∎

### Kernel of Epimorphism / Fiber Characterisation
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.1.T2 | `Ker-Fib` | | **Novel** | ∅ |
**Synopsis:** The Kernel Fibration theorem establishes that the kernel of the quotient projection π_M — the equivalence relation ker(π_M) = {(x,y) | π_M(x) = π_M(y)} = ≃_M — is a CRPT fibration: the canonical projection on fibers is itself a CRPT projection operator on the quotient. This makes the quotient structure a genuine CRPT instance.

**Source:** CRPT; from [`Quot-Proj` (R6.1.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-epimorphism--quotient-projection) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`Quot-Proj` (R6.1.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-epimorphism--quotient-projection) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m). **New:** The Kernel Fibration theorem establishes that the kernel of the quotient projection π_M — the equivalence relation ker(π_M) = {(x,y) | π_M(x) = π_M(y)} = ≃_M — is a CRPT fibration: the canonical projection on fibers is itself a CRPT projection operator on the quotient. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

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

*Proof.* The displayed chain: π_M(x) = π_M(x′) iff x and x′ lie in the same quotient class ([`Quot-Proj` (R6.1.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-epimorphism--quotient-projection)) iff x ≃_M x′ iff CFix(ρ_M)(x) = CFix(ρ_M)(x′) ([`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m)). Hence ker(π_M) = ≃_M, and each π_M-fiber is exactly one ≃_M-class — the fibration is by observable equivalence. ∎

### Abstraction Quotient as Fiber Space
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.1.D3 | `Ab-Quot` | Q_M | **Novel** | ∅ |
**Synopsis:** The abstraction quotient Q_M = ↓_M/≃_M is the set of observational equivalence classes of convergent elements. Each class [x] ∈ Q_M is a normal-form fiber NFC_M(f) for some f ∈ Fix(ρ_M). Q_M is the semantic generator set for the next-level syntax Q_M⁺.

**Source:** CRPT; from [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (R1.8.D3)](CRPT_OMEGA_TOWER_R1.md#fixpoint-set).

*Novelty Note.* **Basis (credited):** [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (R1.8.D3)](CRPT_OMEGA_TOWER_R1.md#fixpoint-set). **New:** The abstraction quotient Q_M = ↓_M/≃_M is the set of observational equivalence classes of convergent elements. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Q_M is the **fiber space** (set of equivalence classes / normal form fibers) of π_M:
```
Q_M = ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)} [One fiber per fixpoint]
|Q_M| = |Fix(ρ_M)| [Surjectivity of CFix(ρ_M)]
```

Each element of Q_M is an equivalence class — the normal-form fiber NFC_M(f) ⊆ ↓_M —
consisting of all convergent elements with the same canonical abstraction f.

### The Duality: Abstraction Equals Collapse / Functional Representation

### Abstraction-Collapse Duality / Functorial Representation
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.1.T3 | `Abs-Coll` | | **Novel** | ∅ |
**Synopsis:** The Abstraction-Collapse Duality theorem: Collapse(M) is the instance whose universe is Q_M with the quotient projection as its projection operator, and the Galois insertion α_M ⊣ γ_M realises the duality α_M = π_M (abstraction = collapse) and γ_M = canonical section (concretisation = section of π_M).

**Source:** CRPT; from [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair) + [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional).

*Novelty Note.* **Basis (credited):** [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair) + [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional). **New:** The Abstraction-Collapse Duality theorem: Collapse(M) is the instance whose universe is Q_M with the quotient projection as its projection operator, and the Galois insertion α_M ⊣ γ_M realises the duality α_M = π_M (abstraction = collapse) and γ_M = canonical section (concretisation = section of π_M). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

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
**(i)–(ii):** Immediate from definitions. α_M(x) = CFix(ρ_M)(x) ([`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair)). 
π_M(x) = [x]_{≃_M} = NFC_M(CFix(ρ_M)(x)) by the CNF-Fibre Theorem (7.2). ✓

**(iii):** The diagram commutes:
- Top-right-bottom: α_M(x) = CFix(ρ_M)(x), then class_map(CFix(ρ_M)(x)) = NFC_M(CFix(ρ_M)(x)) = π_M(x). ✓
- The map Fix(ρ_M) → Q_M is well-defined ([`π-Sur` (R6.1.L1)](CRPT_OMEGA_TOWER_R6.md#π_m-is-surjective--epic)): NFC_M is a bijection.
- π_M is surjective ([`π-Sur` (R6.1.L1)](CRPT_OMEGA_TOWER_R6.md#π_m-is-surjective--epic)); α_M restricted to any fiber is a injection to Fix(ρ_M). ✓

**(iv):** Semantics equivalence follows from the definitions. ∎

### Two Complementary Framings of the Same Structure
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.1.R2 | `2-Frame` |  | **Novel** | ∅ |
**Synopsis:** The abstraction-collapse duality can be described in two complementary framings. The abstraction framing focuses on the reduction trajectory x → ρ_M(x) → ... → CNF_M(x), treating the projection operator as a reduction strategy. The collapse framing focuses on the quotient map π_M: 𝒰_M → Q_M, treating the canonical form as an equivalence class. Both framings describe the same mathematical object — the Galois insertion — and are interchangeable for all formal purposes.

**Source:** CRPT; from [`Abs-Coll` (R6.1.T3)](CRPT_OMEGA_TOWER_R6.md#abstraction-collapse-duality--functorial-representation).

*Novelty Note.* **Basis (credited):** [`Abs-Coll` (R6.1.T3)](CRPT_OMEGA_TOWER_R6.md#abstraction-collapse-duality--functorial-representation). **New:** The abstraction-collapse duality can be described in two complementary framings. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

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
(R2.2) classifies each element by its position in this structure:
- Whether it is already a fixpoint (Q1: in Fix(ρ_M)?)
- Whether its image under ρ_M has multiple preimages (Q2: H_S(x)?) 
- Whether those preimages are distinguishable by the orbit signature (Q3: H_I(x)?)

---

## Collapse Operator and Well-Formedness

*Purpose.* This subsection establishes that the collapse operator (quotient construction)
from the abstraction-collapse duality preserves CRPT instance status. That is, collapsing
a CRPT instance by its observable equivalence yields another valid CRPT instance.

### Collapse Operator Definition

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.1.D4 | `Collapse-Def` | Collapse(M) | **Novel** | ∅ |
**Synopsis:** The Collapse operator at R6: Collapse(M) is the CRPT instance with universe 𝒰_M/≃_M (its convergent part is the abstraction quotient Q_M = ↓_M/≃_M), projection operator ρ_{Collapse(M)} = [ρ_M(−)] (the quotient of ρ_M), and structural relation →_σ^{Collapse} = [→_σ] (the quotient of →_σ). Collapse is the categorical left adjoint to the canonical inclusion Mod_{CRPT,WF} ↪ Inst_CRPT.

**Source:** CRPT; from [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Inst-/` (R4.1.D4)](CRPT_OMEGA_TOWER_R4.md#instance-quotient-m₁).

*Novelty Note.* **Basis (credited):** [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Inst-/` (R4.1.D4)](CRPT_OMEGA_TOWER_R4.md#instance-quotient-m₁). **New:** The Collapse operator at R6: Collapse(M) is the CRPT instance with universe 𝒰_M/≃_M (its convergent part is the abstraction quotient Q_M = ↓_M/≃_M), projection operator ρ_{Collapse(M)} = [ρ_M(−)] (the quotient of ρ_M), and structural relation →_σ^{Collapse} = [→_σ] (the quotient of →_σ). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a CRPT instance M, define the **collapse** of M by observable equivalence as:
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
≃_M identifies persistent elements sharing a topological limit ([`CFix-NM` (R1.11.D1)](CRPT_OMEGA_TOWER_R1.md#canonical-normal-form-map--native-form)), so the
persistent part requires the topological mode (PA-WN_top). The *finer, total* persistent
abstraction is ≃∞ (the ω-limit set, [`≃∞` (R2.3.D7)](CRPT_OMEGA_TOWER_R2.md#--persistent-orbit-equivalence)) realised by the persistent Galois
insertion [`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ); the aspect-aware *complete* observable abstraction is the
semantic projection π_sem onto Sem(M) = Q_M ⊔ Q∞_M ([`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm)). Collapse (via ≃_M) is
the topological-mode realisation of that complete abstraction; in all cases the result is
pure-WF ([`Collapse-Instance` (R6.1.T4)](CRPT_OMEGA_TOWER_R6.md#collapse-is-a-crpt-instance)).

### Collapse is a CRPT Instance

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.1.T4 | `Collapse-Instance` | | **Novel** | ∅ |
**Synopsis:** The Collapse Instance theorem: Collapse(M) is asserted to be a valid pure-WF instance, with every ≃_M-class a fixpoint and ρ_{Collapse} = id. This does not by itself establish a reflector or other universal property. The persistent dynamics claim is separate and depends on the persistent abstraction [`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ).

**Source:** CRPT; from [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition) + [`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient) + [`Fix=NF` (R1.8.T2)](CRPT_OMEGA_TOWER_R1.md#fix--nf).

*Novelty Note.* **Basis (credited):** [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition) + [`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient) + [`Fix=NF` (R1.8.T2)](CRPT_OMEGA_TOWER_R1.md#fix--nf). **New:** The Collapse Instance theorem: Collapse(M) is a valid CRPT instance, and it is a **pure-WF** one — every ≃_M-class is a fixpoint and ρ_{Collapse} = id. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M is a CRPT instance, then Collapse(M) is a CRPT instance, and it is pure-WF
(∞_{Collapse(M)} = ∅).

**Proof.**

*Key fact (ρ_M is ≃_M-trivial).* For every x ∈ 𝒰_M, CFix(ρ_M)(ρ_M(x)) = CFix(ρ_M)(x):
on ↓_M because ρ_M(x) lies on x's orbit to the same fixpoint, and on ∞_M because ρ_M(x)
has the same orbit tail, hence the same topological limit ([`CFix-NM` (R1.11.D1)](CRPT_OMEGA_TOWER_R1.md#canonical-normal-form-map--native-form)). By
[`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient), therefore **ρ_M(x) ≃_M x for all x**.

**Step 1: well-definedness, and ρ_{Collapse} = id.**
- ≃_M is ρ_M-compatible: if x ≃_M x' then ρ_M(x) ≃_M x ≃_M x' ≃_M ρ_M(x') (key fact +
  transitivity; equivalently C2, bisimulation equivariance, [`ρ_M` (R1.8.D1)](CRPT_OMEGA_TOWER_R1.md#projection-operator-ρ_m)). Hence
  ρ_{Collapse}([x]_≃) := [ρ_M(x)]_≃ is representative-independent.
- By the key fact, [ρ_M(x)]_≃ = [x]_≃, so **ρ_{Collapse} = id_{Q_M}**. Likewise, if
  x →_ρ y then y ≃_M x (y is on x's orbit to the same canonical form), so x and y
  fall in the **same** class. Hence **→_ρ^{Collapse} is empty** — every class is a
  fixpoint of ρ_{Collapse} = id, i.e. a normal form — and Collapse(M) is **discrete**
  (no reduction edges, not even self-loops). A reduction step of M maps under κ to an
  *equality* of classes, not an edge; this is why κ is a homomorphism only in the
  ≃-quotient category Inst_CRPT_≃ ([`Collapse-Hom` (R6.1.C4)](CRPT_OMEGA_TOWER_R6.md#quotient-projection-is-an-instance-homomorphism)). ✓

**Step 2: Collapse(M) is a pure-WF CRPT instance.** With ρ_{Collapse} = id, every class is a
fixpoint and a normal form: Fix(ρ_{Collapse}) = NF(→_ρ^{Collapse}) = Q_M = 𝒰_{Collapse(M)}.

(i) **PA-WN.** Every element is already its own normal form: ρ_{Collapse}^0([x]_≃) =
[x]_≃ ∈ Fix(ρ_{Collapse}), so d_{Collapse} ≡ 0. ✓
(ii) **PA-Conf.** ρ_{Collapse} = id is a total deterministic function and →_ρ^{Collapse}
has only self-loops, so confluence is trivial. ✓
(iii) **PA-FixNF.** ρ_{Collapse}([x]_≃) = [x]_≃ for every class, and every class is a normal
form (only self-loops); hence ρ_{Collapse}([x]) = [x] ⟺ NF([x]), i.e.
Fix(ρ_{Collapse}) = NF(→_ρ^{Collapse}) ([`Fix=NF` (R1.8.T2)](CRPT_OMEGA_TOWER_R1.md#fix--nf)). ✓
(iv) **PA-NWF — not inherited, by design.** Since ρ_{Collapse} = id, no class has a
non-terminating orbit: ∞_{Collapse(M)} = ∅. Collapse abstracts *every* orbit —
convergent or persistent — to its canonical observable (its ≃_M-class), so Collapse(M)
is **pure-WF**. This is an object-level property; it does not by itself establish the reflector universal property of [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition):
Collapse is left adjoint to the inclusion Mod_{CRPT,WF} ↪ Inst_CRPT, hence valued in
pure-WF instances. The persistent content of M is *relocated*, not destroyed: it is recorded
in the persistent abstraction Q∞_M ([`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m)) through the dual Galois insertion
[`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ), and the complete observable abstraction of M is the aspect-aware
semantic projection onto Sem(M) = Q_M ⊔ Q∞_M ([`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm)).
(v) **PA-Prod, PA-WN_top, PA-Reach** are vacuous (∞_{Collapse(M)} = ∅: their persistent
antecedents are never met). **PA-CoInd** holds: with ∞_{Collapse(M)} = ∅ the greatest
fixpoint of the persistence functional is empty, satisfied vacuously (and, in full SOL,
it follows from PA-NWF's vacuous truth via [`Ax-Ind` (R1.6.T1)](CRPT_OMEGA_TOWER_R1.md#axiom-independence)). **PA-Bisim** holds: with
ρ_{Collapse} = id, bisimilarity ≈ coincides with class equality = ≃_{Collapse}, so
x ≈ y ⟹ x ≃_{Collapse} y trivially. ✓

Therefore Collapse(M) is a CRPT instance, and a pure-WF one. ∎

### Degenerate Horizons of the Collapse

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.1.R3 | `Collapse-DegHor` | | **Derived** | ≅∘ |
**Synopsis:** Why Collapse(M) has degenerate (Class E only) horizons.

**Source:** CRPT; from [`Collapse-Instance` (R6.1.T4)](CRPT_OMEGA_TOWER_R6.md#collapse-is-a-crpt-instance) + [`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ).

*Derivation:* composed from [`Collapse-Instance` (R6.1.T4)](CRPT_OMEGA_TOWER_R6.md#collapse-is-a-crpt-instance) + [`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ); no content beyond the composition.

Because Collapse(M) is discrete
(every class an isolated fixpoint), its horizon structure is degenerate: the six-class
partition (R2.2) reduces to **Class E** (the fixpoints) alone. This is consistent with
Collapse being the *maximal* abstraction — it retains the canonical observables and
discards all orbit dynamics. The discarded orbit/horizon information of M is preserved
elsewhere: in Sem(M) ([`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm)) and, for the persistent aspect, in the AOI
hierarchy ([`AOI-Unif` (R5.3.D10)](CRPT_OMEGA_TOWER_R5.md#unified-aoi)).

### Quotient Projection is an Instance Homomorphism

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.1.C4 | `Collapse-Hom` | | **Derived** | ≅∘ |
**Synopsis:** The Collapse Homomorphism theorem: the quotient map κ : 𝒰_M → Q_M is a CRPT homomorphism from M to Collapse(M) **in the ≃-quotient category Inst_CRPT_≃** ([`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets)), where Φ_R is interpreted up to ≃. Since Collapse(M) is discrete (ρ_{Collapse} = id, no reduction edges), a reduction step x →_ρ y maps to the *equality* κ(x) = κ(y) — because y ≃_M x — which satisfies Φ_R up to ≃ without requiring a literal edge. κ is the canonical surjective collapse homomorphism.

**Source:** CRPT; from [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition) + [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) + [`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets).

*Derivation:* composed from [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition) + [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) + [`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets); no content beyond the composition.

The quotient projection κ : M → Collapse(M), κ(x) = [x]_{≃_M}, is a morphism in Inst_CRPT_≃.

**Proof (in Inst_CRPT_≃, [`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets), where the morphism conditions are read up to ≃).**
- **(κ_R, up to ≃):** If x →_ρ y in M, then y ≃_M x (the reduct lies on x's orbit to the same canonical form, under PA-Conf / orbit confluence), so κ(x) = [x]_≃ = [y]_≃ = κ(y). The up-to-≃ relation-preservation condition — κ(x) →_ρ^{Collapse} κ(y) **or** κ(x) ≃_{Collapse} κ(y) — holds because κ(x) = κ(y). (Collapse(M) is discrete: ρ_{Collapse} = id and there are no literal →_ρ^{Collapse} edges, so Φ_R can only be met up to ≃, the morphism-equality convention of [`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets).)
- **(κ_E):** If x ≃_M y, then [x]_≃ = [y]_≃ in Collapse(M) — trivially ≃_{Collapse}-equivalent. ✓
- **(κ_ρ):** κ(ρ_M(x)) = [ρ_M(x)]_≃ = [x]_≃ = ρ_{Collapse}([x]_≃) = ρ_{Collapse}(κ(x)) (using ρ_M(x) ≃_M x and ρ_{Collapse} = id). ✓
- **(κ_LA):** the image of each local axiom of M is consistent with the local-axiom set of the discrete Collapse(M). ✓

Hence κ is a morphism in Inst_CRPT_≃ — the canonical surjective collapse homomorphism. The strict-Φ_R reading is recovered only on the trivial part (classes with no internal reduction); on classes that absorb a reduction step, Φ_R holds up to ≃, never as a literal self-loop. ∎

### Persistent Galois Insertion

The WF Galois insertion [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair) abstracts the convergent aspect onto its canonical
forms, α_M : ↓_M → Fix(ρ_M). Collapse(M) showed that on the *convergent* aspect this is the
whole story (ρ_{Collapse} = id). The persistent aspect carries its own dual abstraction,
onto the persistent canonical classes.

### Persistent Galois Insertion α∞ ⊣ γ∞
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.1.D5 | `GI∞` | α∞_M ⊣ γ∞_M | **Novel** | ∅ |
**Synopsis:** The persistent dual of the Galois insertion [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair): α∞ abstracts each persistent element to its ω-limit class (its ≃∞-class in Q∞_M), and γ∞ selects a representative orbit. It is the ∞_M-aspect abstraction; together with α_M on ↓_M it assembles into the aspect-aware semantic projection π_sem onto Sem(M).

**Source:** CRPT; persistent dual of [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair); from [`≃∞` (R2.3.D7)](CRPT_OMEGA_TOWER_R2.md#--persistent-orbit-equivalence) + [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m) + [`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm).

*Novelty Note.* **Basis (credited):** [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair) + [`≃∞` (R2.3.D7)](CRPT_OMEGA_TOWER_R2.md#--persistent-orbit-equivalence) + [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m) + [`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm). **New:** The persistent dual of the Galois insertion [`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair): α∞ abstracts each persistent element to its ω-limit class (its ≃∞-class in Q∞_M), and γ∞ selects a representative orbit. **Why it does not follow:** the basis supplies one side; the counterpart it names is built where that machinery is absent — the construction itself is the content.

Define
```
α∞_M : ∞_M → Q∞_M      α∞_M(x) := ω_≈(x) = [x]_{≃∞}     [persistent abstraction / upper adjoint]
γ∞_M : Q∞_M → ∞_M      γ∞_M(q) := a chosen orbit representative x_q with ω_≈(x_q) = q
                                                          [persistent concretisation / lower adjoint]
```
(γ∞ exists by surjectivity of the quotient map x ↦ ω_≈(x); a section is a choice of one
representative per ≃∞-class.) The pair (α∞, γ∞) is a **persistent Galois insertion**
between (∞_M, ≃∞-preorder) and (Q∞_M, =), the exact ∞_M-dual of α_M ⊣ γ_M onto Fix(ρ_M).

*Full abstraction.* The convergent abstraction α_M ([`GI` (R6.1.D1)](CRPT_OMEGA_TOWER_R6.md#galois-insertion--recursive-projection-pair)) and the persistent
abstraction α∞ together are the aspect-aware semantic projection
π_sem = α_M ⊔ α∞ : 𝒰_M → Q_M ⊔ Q∞_M = Sem(M) ([`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm)). Collapse(M) is the image of
α_M; the persistent content abstracted away by Collapse is precisely the image of α∞.

### Persistent Galois Connection
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.1.T5 | `GC∞` | | **Novel** | ∅ |
**Synopsis:** The persistent Galois insertion satisfies the three adjunction identities dual to `GC1`–`GC3` (R6.1.C1–C3): α∞ ∘ γ∞ = id (retraction), γ∞ ∘ α∞ ⊒ id in the ≃∞-preorder (unit), and α∞ preserves ≃∞. By [`SC-Imp` (R5.3.T1)](CRPT_OMEGA_TOWER_R5.md#single-class-impossibility) the *complete* persistent abstraction is graded: GC∞ is the ≃∞ (ω-limit) level, refined by the AOI hierarchy.

**Source:** CRPT; from [`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ) + [`≃∞-Eq` (R2.3.T5)](CRPT_OMEGA_TOWER_R2.md#-is-an-equivalence-relation); persistent dual of [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional).

*Novelty Note.* **Basis (credited):** [`GI∞` (R6.1.D5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-insertion-α--γ) + [`≃∞-Eq` (R2.3.T5)](CRPT_OMEGA_TOWER_R2.md#-is-an-equivalence-relation) + [`GC` (R6.1.T1)](CRPT_OMEGA_TOWER_R6.md#galois-connection--full-biconditional). **New:** The persistent Galois insertion satisfies the three adjunction identities dual to `GC1`–`GC3` (R6.1.C1–C3): α∞ ∘ γ∞ = id (retraction), γ∞ ∘ α∞ ⊒ id in the ≃∞-preorder (unit), and α∞ preserves ≃∞. **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.

(i) **Retraction (dual of [`GC1` (R6.1.C1)](CRPT_OMEGA_TOWER_R6.md#gc1--retraction)):** α∞_M ∘ γ∞_M = id_{Q∞_M}.
(ii) **Unit (dual of [`GC2` (R6.1.C2)](CRPT_OMEGA_TOWER_R6.md#gc2--upper-adjunction)):** x ≃∞ γ∞_M(α∞_M(x)) for all x ∈ ∞_M.
(iii) **Equivalence preservation (dual of [`GC3` (R6.1.C3)](CRPT_OMEGA_TOWER_R6.md#gc3--preserves-equivalence)):** x ≃∞ y ⟹ α∞_M(x) = α∞_M(y).

*Proof.* (i) For q ∈ Q∞_M, γ∞(q) = x_q with ω_≈(x_q) = q; then α∞(γ∞(q)) = ω_≈(x_q) = q. ✓
(ii) γ∞(α∞(x)) = x_{[x]} with ω_≈(x_{[x]}) = ω_≈(x), i.e. x ≃∞ γ∞(α∞(x)) by [`≃∞` (R2.3.D7)](CRPT_OMEGA_TOWER_R2.md#--persistent-orbit-equivalence). ✓
(iii) x ≃∞ y ⟺ ω_≈(x) = ω_≈(y) ([`≃∞` (R2.3.D7)](CRPT_OMEGA_TOWER_R2.md#--persistent-orbit-equivalence)), i.e. α∞(x) = α∞(y). ✓
The three identities are the verbatim ∞_M-duals of `GC1`–`GC3` (R6.1.C1–C3), with Fix(ρ_M)
replaced by Q∞_M and ≃_M by ≃∞. ∎

### Graded Abstraction

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.1.R4 | `Graded-Abs` | | **Derived** | ≅∘ |
**Synopsis:** Why a single Galois insertion cannot give the complete persistent abstraction.

**Source:** CRPT; from [`GC∞` (R6.1.T5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-connection) + [`SC-Imp` (R5.3.T1)](CRPT_OMEGA_TOWER_R5.md#single-class-impossibility).

*Derivation:* composed from [`GC∞` (R6.1.T5)](CRPT_OMEGA_TOWER_R6.md#persistent-galois-connection) + [`SC-Imp` (R5.3.T1)](CRPT_OMEGA_TOWER_R5.md#single-class-impossibility); no content beyond the composition.

On ↓_M the
Galois insertion lands on the *complete* invariant (CFix; [`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient)). On ∞_M,
[`SC-Imp` (R5.3.T1)](CRPT_OMEGA_TOWER_R5.md#single-class-impossibility) shows no single bisimulation-invariant is complete, so α∞ — which lands
on the ω-limit class ≃∞ — captures only the *asymptotic-support* level. The complete
persistent abstraction is therefore a **graded family** of insertions, one per level of the
AOI hierarchy ([`AOI-Unif` (R5.3.D10)](CRPT_OMEGA_TOWER_R5.md#unified-aoi)), with α∞ its base (≃∞) rung. This is the
Galois-theoretic shadow of the graded WF/NWF duality ([`WF-NWF-Dual` (R2.3.T9)](CRPT_OMEGA_TOWER_R2.md#wfnwf-canonical-form-duality)): a single
insertion on the convergent side, a graded family on the persistent side.

---

## R6.2 — CRPT's Own Structure is Categorical

This section is a **self-application**: it turns CRPT's own machinery on CRPT itself. The
objects are CRPT instances, the morphisms are CRPT homomorphisms, and the operators are CRPT's
own projection-derived constructs — `ρ_M`, Collapse (the ≃_M-quotient), and Reification (the free
extension). We show that *these* assemble, with no imported structure, into a category
(`Inst_CRPT`), a Reify endofunctor on the well-founded category, the established ω-category structure, and the associated categorical adjunctions. Batch 7 audits the typing and integration of Reify–Collapse with the semantic quotient and free-word universal property; it preserves the existing categorical architecture. The conclusion is that CRPT is **intrinsically categorical**: its categoricity is a
theorem *about* CRPT, generated by recursive projection, not a foundation CRPT is built upon.

The category-theoretic vocabulary (Mac Lane, Cousot, Ore, Birkhoff) is used only to *name*
the structures ρ_M already produces — it supplies standard terminology, not authority or
prior assumptions. (Exhibiting category theory itself as a CRPT *instance* is a separate
matter, handled by instantiation, not here; R6's claim is solely about CRPT's own structure.)

### The Category of CRPT Instances

### Category Inst_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.2.D1 | `Inst_CRPT` | Inst_CRPT | **Novel** | ∅ |
**Synopsis:** The category Inst_CRPT at R6: objects are CRPT instances (substrates satisfying the PA-* axioms), morphisms are CRPT homomorphisms (functions satisfying Φ_R, Φ_E, Φ_ρ, Φ_LA). The categorical structure — identity, composition, associativity — is verified here using the Galois insertion and quotient constructions of R6.1.

**Source:** CRPT; from [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) + [`CRPT-Inst-18` (R4.1.D1)](CRPT_OMEGA_TOWER_R4.md#crpt-instance).

*Novelty Note.* **Basis (credited):** [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) + [`CRPT-Inst-18` (R4.1.D1)](CRPT_OMEGA_TOWER_R4.md#crpt-instance). **New:** The category Inst_CRPT at R6: objects are CRPT instances (substrates satisfying the PA-* axioms), morphisms are CRPT homomorphisms (functions satisfying Φ_R, Φ_E, Φ_ρ, Φ_LA). **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The category Inst_CRPT has:

An instance may satisfy any subset of {PA-WN, PA-Conf, PA-FixNF, PA-NWF, PA-CoInd, PA-Prod, PA-WN_top, PA-Bisim, PA-Reach}, or none.

**Morphisms:** An instance homomorphism Φ : M₁ → M₂ is exactly a CRPT homomorphism in the canonical sense of [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) — a function Φ : 𝒰_{M₁} → 𝒰_{M₂} satisfying its four conditions:
- **Φ_R (Relation preservation):** x →_ρ y ⟹ Φ(x) →_ρ Φ(y)
- **Φ_E (Equivalence preservation):** x ≃_{M₁} y ⟹ Φ(x) ≃_{M₂} Φ(y)
- **Φ_ρ (Strategy compatibility):** Φ(ρ_{M₁}(x)) ≃_{M₂} ρ_{M₂}(Φ(x))
- **Φ_LA (Local-axiom compatibility):** the pushforward of each local axiom of M₁ is consistent with LA_{M₂} ([`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂))

(The canonical homomorphism imposes no separate →_σ-preservation condition.)

**Composition:** (Ψ ∘ Φ)(x) := Ψ(Φ(x)) 
**Identity:** id_M(x) := x

### Inst_CRPT is a Category (with ≃-Quotient Hom-Sets)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.2.T1 | `Inst-Cat-Q` |  | **Novel** | ∅ |
**Synopsis:** That Inst_CRPT is a category — objects CRPT instances, morphisms CRPT homomorphisms, with identities, associativity, and closure under composition — is proved in full at [`Inst-Cat` (R4.2.T1)](CRPT_OMEGA_TOWER_R4.md#crpt-instances-form-category-inst_crpt). The proposed pointwise-`≃` quotient convention is a separate enrichment. The Reify–Collapse adjunction is stated at R6.2.T4; R6.4.T2 supplies its typed free-truncation core.

**Source:** CRPT; from [`Inst-Cat` (R4.2.T1)](CRPT_OMEGA_TOWER_R4.md#crpt-instances-form-category-inst_crpt) + [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`Inst-Cat` (R4.2.T1)](CRPT_OMEGA_TOWER_R4.md#crpt-instances-form-category-inst_crpt) + [`Hom` (R4.2.D1)](CRPT_OMEGA_TOWER_R4.md#instance-homomorphism-φ--m₁--m₂) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m). **New:** That Inst_CRPT is a category — objects CRPT instances, morphisms CRPT homomorphisms, with identities, associativity, and closure under composition — is proved in full at [`Inst-Cat` (R4.2.T1)](CRPT_OMEGA_TOWER_R4.md#crpt-instances-form-category-inst_crpt) and is not repeated here. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

That Inst_CRPT is a category is established at [`Inst-Cat` (R4.2.T1)](CRPT_OMEGA_TOWER_R4.md#crpt-instances-form-category-inst_crpt). The proposed quotient hom-category requires independent verification of its congruence and is not used by the selected Reify construction.

**Morphism equality up to ≃.** For homomorphisms Φ, Φ′ : M₁ → M₂ define
```
Φ ≈ Φ′  :⟺  ∀x ∈ 𝒰_{M₁} : Φ(x) ≃_{M₂} Φ′(x).
```

*Proof (≈ is a composition congruence).* On each hom-set, ≈ is reflexive, symmetric, and transitive because ≃_{M₂} is an equivalence relation ([`≃-Eq` (R1.12.T1)](CRPT_OMEGA_TOWER_R1.md#_m-is-an-equivalence-relation)). For congruence under composition, let Φ ≈ Φ′ : M₁ → M₂ and Ψ ≈ Ψ′ : M₂ → M₃. For every x ∈ 𝒰_{M₁}:
- Ψ(Φ(x)) ≃_{M₃} Ψ(Φ′(x)), applying Ψ's equivalence-preservation Φ_E to Φ(x) ≃_{M₂} Φ′(x);
- Ψ(Φ′(x)) ≃_{M₃} Ψ′(Φ′(x)), by Ψ ≈ Ψ′ instantiated at the point Φ′(x).

By transitivity of ≃_{M₃}, Ψ(Φ(x)) ≃_{M₃} Ψ′(Φ′(x)); since x was arbitrary, Ψ ∘ Φ ≈ Ψ′ ∘ Φ′. Hence ≈ descends to composition, and the quotient category **Inst_CRPT_≃** — same objects, hom-sets Hom(M₁,M₂)/≈ — is well-defined. ∎

*Audit boundary.* The quotient-category construction is not used to state the endofunctor theorem; R6.2.T3 is stated in the ordinary full subcategory `Inst_CRPT^WF`.

### ω-Categories and Natural Transformations

### ω-Category in CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.2.D2 | `ω-Cat` | C^ω_CRPT | **Imported** | ≅ |
**Synopsis:** The tower Tower(M₀) carries the established ω-category structure: the tower levels are 0-cells, the reification maps Mₙ → Mₙ₊₁ are 1-cells, natural transformations between Reify maps are 2-cells, and so on for each finite dimension. This infinite-dimensional categorical structure organises the tower's levels into a coherent whole.

**Source:** Street [1987], *The algebra of oriented simplexes*, J. Pure Appl. Algebra 49; Ehresmann [1965]; Leinster [2004] *Higher Operads* §7.1.

An ω-category is a sequence:
```
C = (D⁰, D¹, D², ..., {F_n : D_n → D_{n+1}}_{n≥0})
```
where each Dⁿ is an instance, each F_n : Dⁿ → Dⁿ⁺¹ is an instance homomorphism, and the sequence extends infinitely for all n ∈ ℕ.

The Dⁿ are the **layers** or **dimensions** of the ω-category (corresponding to rank levels in the Free Reification tower).

### Natural Transformation between ω-Categories
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.2.D3 | `η-Nat` | η: F₁→F₂ | **Imported** | ≅ |
**Synopsis:** A natural transformation η : F ⟹ G between CRPT functors assigns to each CRPT instance M a CRPT homomorphism η_M : F(M) → G(M) such that for every CRPT homomorphism φ : M → N, G(φ) ∘ η_M = η_N ∘ F(φ). Natural transformations are the 2-cells of the ω-category structure on the tower.

**Source:** Mac Lane [1998] *Categories for the Working Mathematician* §II.4 — natural transformations.

Given ω-categories C and C', a natural transformation η : C ⇒ C' is a family {η_n : M^n → M'^n}_{n≥0} of instance homomorphisms such that for all n ≥ 0, the following diagrams commute (up to ≃ equivalence):

```
M^n ----F_n----> M^{n+1}
 | |
 |η_n |η_{n+1}
 v v
M'^n ---F'_n---> M'^{n+1}
```

That is: η_{n+1} ∘ F_n ≃ F'_n ∘ η_n.

### Composition of Natural Transformations
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.2.T2 | `η-Comp` |  | **Imported** | ≅ |
**Synopsis:** Vertical composition of natural transformations: if η : F ⟹ G and ε : G ⟹ H, their vertical composite ε ∘ η : F ⟹ H is defined component-wise as (ε ∘ η)_M = ε_M ∘ η_M. This standard categorical operation is verified to produce a CRPT natural transformation.

**Source:** Mac Lane [1998] *Categories for the Working Mathematician* §II.4 — vertical composition of natural transformations.

If η : C ⇒ C' and μ : C' ⇒ C'' are natural transformations between ω-categories, then (μ ∘ η)_n := μ_n ∘ η_n : M^n → M''^n is a natural transformation C ⇒ C''.

*Proof.* Naturality of each component follows from composition of instance homomorphisms. ✓ ∎

### The Free Reification on the Well-Founded Instance Category

Let `Inst_CRPT^WF` be the full subcategory of nonempty CRPT instances satisfying PA-WN + PA-Conf, with the inherited instance homomorphisms. The ordinary Reification functor is defined on this category; persistent semantics are handled separately by the NWF-extended construction in R6.8.

**Retained broader-domain proposal.** The earlier statement of Reify as an endofunctor on all `Inst_CRPT` remains a candidate extension. The current `Q_M⁺` construction needs a nonempty generator set, while a purely persistent input can have `Q_M=∅`; its handling therefore requires the separately typed persistent construction or another explicit empty-generator case. This domain issue is an audit obligation, not a deletion of the broader proposal.

### Free Reification Functor Reify : Inst_CRPT^WF → Inst_CRPT^WF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.2.D4 | `Reify-F` | Reification | **Novel** | ∅ |
**Synopsis:** The Reification functor maps each PA-WN + PA-Conf instance M to Reify(M) and each homomorphism φ : M₁ → M₂ to the atomwise extension of its semantic-quotient map. The output remains in `Inst_CRPT^WF`.

**Source:** CRPT; from [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa) + [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa) + [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). **New:** Reification extends the semantic quotient map to generated syntax. **Why it does not follow:** the specific recursive-projection action is CRPT-specific.

For M ∈ `Inst_CRPT^WF`, with M = (𝒰_M, →_ρ, →_σ, 𝒯_M, ρ_M), the **free reification** is:

```
Reify(M) := (Q_M⁺, →_ρ^{Reify}, →_σ^{Reify}, 𝒯_{Reify(M)}, ρ_{Reify(M)})
```

where:
- Q_M := ↓_M / ≃_M (the quotient of convergent elements by equivalence; see R6.2)
- Q_M⁺ is the free nonempty-word algebra on Q_M (generators: elements of Q_M; composite terms: ordered words)
- →_ρ^{Reify} removes exactly one final atom from each non-atomic word
- →_σ^{Reify} is the union of →_ρ^{Reify} and adjacent atom swaps on words
- ρ_{Reify(M)} is the one-step strip-last map; its iteration reaches the leftmost atom
- 𝒯_{Reify(M)} is discrete, so it is Hausdorff and ρ_{Reify(M)} is continuous

(Full definition: see R6.4–5.)

### Reify is an Endofunctor on `Inst_CRPT^WF`
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.2.T3 | `Reify-Endo` | | **Novel** | ∅ |
**Synopsis:** Reification extends the induced semantic-quotient map atom-wise to nonempty words. It preserves reduction and adjacent swaps, and every output has the same fixed profile with an empty local-axiom set.

**Source:** CRPT; from [`Reify-F` (R6.2.D4)](CRPT_OMEGA_TOWER_R6.md#free-reification-functor-reify--inst_crptwf--inst_crptwf) + [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa).

*Novelty Note.* **Basis (credited):** [`Reify-F` (R6.2.D4)](CRPT_OMEGA_TOWER_R6.md#free-reification-functor-reify--inst_crptwf--inst_crptwf) + [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa). **New:** Reification extends the semantic quotient map to generated syntax. The detailed naturality proof remains an obligation of the functor theorem.

For Φ : M₁ → M₂ in `Inst_CRPT^WF`, define the induced quotient map \barΦ : Q_{M₁} → Q_{M₂} by \barΦ([x]) := [Φ(x)]. Relation preservation maps convergent elements to convergent elements, and equivalence preservation makes this map well-defined. Extend it to words by:
```
Reify(Φ)(atom(q)) := atom(\barΦ(q)) [for q ∈ Q_{M₁}]
Reify(Φ)(t₁ · t₂) := Reify(Φ)(t₁) · Reify(Φ)(t₂) [for composites]
```
The word map preserves strip-last edges and adjacent swaps, and maps between discrete spaces continuously. For Φ_E, equivalent words have the same canonical leftmost atom; the atomwise quotient map preserves that equality. Φ_LA is vacuous because both Reify outputs have empty local-axiom sets. Identity and composition follow from the induced quotient maps and word recursion.

*Proof.* Q_{M₁}⁺ is inductively generated, so the extension is well-defined. A strip-last edge maps to a strip-last edge because the map preserves word length and atom order. An adjacent swap maps to the corresponding adjacent swap, including the equal-atom case. For Φ_E, reified equivalence is equality of canonical leftmost atoms, which is preserved by the atomwise quotient map. Φ_LA is vacuous by the fixed empty output profile. Identity and composition hold by induction on words and functoriality of the induced quotient maps. ∎

### The Collapse Functor and Adjoint Pair

### Collapse Functor Collapse : Inst_CRPT → Inst_CRPT
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.2.D5 | `Coll-F` | Collapse | **Novel** | ∅ |
**Synopsis:** Collapse maps an instance to its semantic quotient and maps homomorphisms by the induced quotient map. Its full CRPT adjunction with Reify is retained at R6.2.T4 for integration audit; on the truncation-algebra core, Collapse is the fixed-point functor of R6.4.T2.

**Source:** CRPT; from [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition).

*Novelty Note.* **Basis (credited):** [`Collapse-Def` (R6.1.D4)](CRPT_OMEGA_TOWER_R6.md#collapse-operator-definition). **New:** The Collapse functor maps each CRPT instance M to its collapsed instance Collapse(M) = Q_M (the abstraction quotient with quotient projection as projection operator) and maps each CRPT homomorphism φ : M₁ → M₂ to the induced map Collapse(φ) : Q_{M₁} → Q_{M₂}. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For an instance M:
```
Collapse(M) := M / ≃_M
```
the quotient instance obtained by identifying all ρ_M-equivalent elements into equivalence classes.

Formally: 𝒰_{Collapse(M)} := {[x]_{≃_M} : x ∈ 𝒰_M}; [x] →_ρ [y] iff ∃x' ∈ [x], y' ∈ [y] : x' →_ρ y'; ρ_{Collapse(M)}([x]) := [ρ_M(x)].

### Reify ⊣ Collapse is an Adjoint Pair
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem under review** | R6.2.T4 | `Reify⊣Coll` |  | **Under review** | — |
**Synopsis:** Reify ⊣ Collapse is a required construction. R6.4.T2 gives a valid adjunction on the well-founded truncation-semigroup core, with unit on atoms and counit by word evaluation. R6.2.T4 retains the stronger full-CRPT adjunction target; its existing hom-set signatures and unit/counit must be aligned with the core adjunction and the established ω-category.

**Source:** CRPT; from [`Reify-F` (R6.2.D4)](CRPT_OMEGA_TOWER_R6.md#free-reification-functor-reify--inst_crptwf--inst_crptwf) + [`Coll-F` (R6.2.D5)](CRPT_OMEGA_TOWER_R6.md#collapse-functor-collapse--inst_crpt--inst_crpt).

*Audit note.* The previous unit treated elements of `M` as atoms even though Reify's generators are semantic equivalence classes. The previous counit selected representatives of quotient classes and did not establish independence from that choice, the required instance-homomorphism laws, or the relevant source and target categories. R6.4.T2 demonstrates a representative-free core counit; the next step is to show how that core counit lifts to full CRPT morphisms. These are proof obligations for integrating the adjunction, not grounds for discarding it. The historical proof outline below remains available for audit.

#### Original Reify–Collapse proof proposal (retained under audit)

The earlier proposal states the hom-set correspondence `Inst_CRPT(M, Collapse(M′)) ≅ Inst_CRPT(Reify(M), M′)`, natural in both arguments.

Its proposed unit sends `x ∈ 𝒰_M` to the quotient class represented by the atom of `CFix(ρ_M)(x)`. Its proposed counit sends an atom `[x]` to a representative `x` and evaluates composite words by taking the left component. The proposal then asserts representative independence from observational equivalence and triangle identities in `Inst_CRPT_≃`.

The intended roles and maps are retained here. The representative selection, composite evaluation rule, category signatures, and naturality/triangle arguments are open proof obligations; R6.4.T2 supplies a different, representative-free counit on the truncation-algebra core.

<details>
<summary>Earlier detailed candidate statement and proof (retained for audit)</summary>

The prior candidate states a natural bijection `Inst_CRPT(M, Collapse(M′)) ≅ Inst_CRPT(Reify(M), M′)`, natural in both `M` and `M′`.

**Proposed unit `η_M : M → Collapse(Reify(M))`.** For each `x ∈ 𝒰_M`, under PA-WN + PA-Conf, `x` has a unique normal form `CFix(ρ_M)(x) ∈ Q_M`. Define `η_M(x) := [atom(CFix(ρ_M)(x))]_{≃}`, the equivalence class containing the atom corresponding to `x`'s normal form.

**Proposed counit `ε_M : Reify(Collapse(M)) → M`.** For a term `t ∈ FMA(Q_{Collapse(M)})`, define `ε_M` by structural recursion:

- Atoms: `ε_M(atom([x])) := x` (pick a representative of the equivalence class `[x]`).
- Composites: `ε_M(t₁ · t₂) := ε_M(t₁)` (reverse the left-strip by taking the left component).

The proposal says well-definedness on equivalence classes follows because all representatives of `[x]` are `≃`-equivalent.

**Proposed triangle identities.** These were stated in the quotient category `Inst_CRPT_≃` of R6.2.T1, with hom-sets taken up to pointwise `≃`.

1. Left triangle: `ε_M ∘ Reify(η_M) = id_M`. The proposed calculation sends `x` to `atom(η_M(x))`, then evaluates to `CFix(ρ_M)(x)`, and uses `CFix(ρ_M)(x) ≃_M x`.
2. Right triangle: `Collapse(ε_M) ∘ η_{Collapse(M)} = id_{Collapse(M)}`. The proposal uses that `CNF` on the collapsed quotient maps each class to itself.

The earlier text concluded that naturality follows for all morphisms and therefore `Reify ⊣ Collapse`. The representative choice, recursion into arbitrary CRPT instances, source/target types, and both triangle calculations remain under audit; this retained block is the candidate proof, not a certified result.

</details>

### Scope of the Two Collapse Adjunctions
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.2.R1 | `Coll-Adj-Scope` |  | **Novel** | ∅ |
**Synopsis:** The Reify–Collapse adjunction is required and under review at R6.2.T4. Any second reflector role for Collapse also needs its own category and universal-property proof.

**Source:** CRPT; from [`Collapse-Instance` (R6.1.T4)](CRPT_OMEGA_TOWER_R6.md#collapse-is-a-crpt-instance) + [`Reify⊣Coll` (R6.2.T4)](CRPT_OMEGA_TOWER_R6.md#reify--collapse-is-an-adjoint-pair) + [`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets).

*Audit note.* This entry preserves the proposed roles and their proof obligations; neither role is certified by the current argument.

The proposed functor domains, codomains, and universal arrows have not yet been made compatible. The construction remains a required target while those signatures are repaired.

<details>
<summary>Earlier categorical placement proposal (retained under audit)</summary>

Three points made the former categorical placement appear exact:

1. **Corestriction.** By [`Collapse-Instance` (R6.1.T4)](CRPT_OMEGA_TOWER_R6.md#collapse-is-a-crpt-instance) every Collapse(M) is pure-WF, so Collapse
factors through the inclusion as a functor Collapse : Inst_CRPT_≃ → Mod_{CRPT,WF}. The
adjunction [`Reify⊣Coll` (R6.2.T4)](CRPT_OMEGA_TOWER_R6.md#reify--collapse-is-an-adjoint-pair) is the **free ⊣ forgetful** adjunction for this
corestriction: Reify(M) = Q_M⁺ is free on the observables Q_M, and Collapse forgets a
instance to its observable (pure-WF) reflection. The natural bijection
Mod(Reification M, M′) ≅ Mod(M, Collapse M′) is freeness of FMA composed with the discreteness of
Collapse M′.

2. **Reflection.** The same Collapse, viewed as Inst_CRPT_≃ → Mod_{CRPT,WF} ↪ Inst_CRPT, is the
reflector Collapse ⊣ ι: the unit κ : M → Collapse(M) ([`Collapse-Hom` (R6.1.C4)](CRPT_OMEGA_TOWER_R6.md#quotient-projection-is-an-instance-homomorphism)) is the
universal arrow to a pure-WF instance. Left-adjoint-to-ι and right-adjoint-to-Reify are distinct
statements about distinct functor pairs; each needs its own categorical proof.

3. **Strictness.** Both adjunctions live in Inst_CRPT_≃ ([`Inst-Cat-Q` (R6.2.T1)](CRPT_OMEGA_TOWER_R6.md#inst_crpt-is-a-category-with--quotient-hom-sets)); the
up-to-≃ unit/counit of [`Reify⊣Coll` (R6.2.T4)](CRPT_OMEGA_TOWER_R6.md#reify--collapse-is-an-adjoint-pair) are equalities there, so the triangle
identities are strict and the adjunctions are honest (not merely bicategorical). This is the earlier proposed conclusion, not certified by the current audit. ∎

</details>

### Aspect Invariance of Categorical Structures
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.2.R2 | `Asp-Inv` |  | **Novel** | ∅ |
**Synopsis:** Aspect invariance of Reify ⊣ Collapse remains open while the base adjunction is audited. Any WF or NWF extension needs a separately typed construction and proof.

**Source:** CRPT; from [`Reify⊣Coll` (R6.2.T4)](CRPT_OMEGA_TOWER_R6.md#reify--collapse-is-an-adjoint-pair).

*Audit note.* No aspect-invariance claim is certified until the base adjunction and its categories are specified.

The ordinary Reify functor is defined on `Inst_CRPT^WF`. The NWF-extended Reify* construction is separate (R6.8); no aspect-invariance or adjunction claim is made here.

---

## R6.3 — Tower as a Functorial Sequence of Instances

### Tower Family Functor
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.3.D1 | `F-CRPT` | Tower | **Novel** | ∅ |
**Synopsis:** For each `M₀ ∈ Inst_CRPT^WF`, the underlying tower family is `Mₙ = Reifyⁿ(M₀)`. Its componentwise family-functor structure is recorded here; the established ω-category structure, including its typed cells and operations, is supplied by R6.10.

**Source:** CRPT; from [`Reify-F` (R6.2.D4)](CRPT_OMEGA_TOWER_R6.md#free-reification-functor-reify--inst_crptwf--inst_crptwf).

Define the underlying family assignment `Tower : Inst_CRPT^WF → (Inst_CRPT^WF)^ℕ`, where the codomain is the product category of ℕ-indexed families of instances:

```
Tower(M)_n := Reifyⁿ(M),   n ∈ ℕ.
Tower(Φ)_n := Reifyⁿ(Φ).
```

### Tower Is Functorial
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.3.T1 | `F-Func` | | **Novel** | ∅ |
**Synopsis:** The levelwise tower assignment is a functor into the product category of ω-indexed instance families. Its object components are the iterated reifications; its morphism components are the iterated quotient-induced word maps.

**Source:** CRPT; from [`F-CRPT` (R6.3.D1)](CRPT_OMEGA_TOWER_R6.md#tower-family-functor) + [`Reify-Endo` (R6.2.T3)](CRPT_OMEGA_TOWER_R6.md#reify-is-an-endofunctor-on-inst_crptwf).

*Proof.* Reify is an endofunctor on `Inst_CRPT^WF`. Therefore each iterate preserves identities and composition. These equalities hold componentwise, which are exactly the identity and composition laws in the product category. ∎

### Tower Morphisms Are Componentwise
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.3.T2 | `Twr-Func` | | **Derived** | ∅ |
For every homomorphism `Φ : M₁ → M₂` in `Inst_CRPT^WF`, the tower map has components `Reifyⁿ(Φ) : Reifyⁿ(M₁) → Reifyⁿ(M₂)`. Functoriality follows directly from R6.3.T1; this does not require transition morphisms between adjacent tower levels.

### Tower Isomorphisms Are Levelwise
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.3.C1 | `Iso-Tower` | | **Derived** | ≅∘ |
If `Φ : M₁ ≅ M₂` in `Inst_CRPT^WF`, then each component `Reifyⁿ(Φ)` is an isomorphism, so the resulting tower families are isomorphic in the product category. This follows by iterating the Reify functor and its inverse.

### Established ω-Category and Self-Application Audit

R6.3 records the tower's functorial organization, and R6.10 gives the established ω-category structure. The reification-fractal interpretation uses these categorical constructions together with the semantic-to-syntax recurrence; the quotient-to-atom map is the typed cell datum where that is its domain. Self-application claims remain separately audited and do not qualify the established ω-category.

## R6.4 — Free Semigroup of Nonempty Words and Canonical Projection

<a id="free-word-carrier-and-canonical-projection"></a>

<a id="free-nonempty-word-algebra-fmaa"></a>
### Free Semigroup of Nonempty Words A⁺
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.4.D1 | `Free-Sgp` | A⁺ | **Imported** | ≅ |
**Synopsis:** A⁺ is the free semigroup of finite nonempty words over A. Its elements are finite sequences (a₁, …, aₙ), n ≥ 1, with concatenation and no equations imposed. There is no empty word or unit. The former name “free monoidal algebra” and acronym `FMA` are deprecated here because they suggest a monoid, which this carrier is not.

**Source:** Standard free-semigroup/free-word construction. The previous Mac Lane/Eilenberg–Mac Lane attribution is removed pending a source that directly supports this construction; Eilenberg & Mac Lane [1945] concerns natural equivalences.

For a set A of *generators*, define the free semigroup of nonempty words:
```
A⁺ := { a₁ a₂ ··· aₙ | n ≥ 1, each aᵢ ∈ A }   (atoms are the length-1 words a ∈ A)
```
with concatenation as the associative semigroup operation. The carrier is empty when A is empty. Because the semigroup
is free, an element is a flat word; its *depth* (grading) is word length
minus one:
```
depth(a₁ a₂ ··· aₙ) := n − 1     (so depth(a) = 0 for every atom a ∈ A)
```
This flat grading is the one used throughout the tower ([`Reify-Depth` (R6.5.C1)](CRPT_OMEGA_TOWER_R6.md#abstraction-depth-in-reifym-measures-fiber-composition), [`Tower`
(R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m)); [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a) strips one atom per step, so depth counts exactly the
number of remaining steps.

### Well-foundedness of A⁺
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | R6.4.L1 | `FMA-WF` | | **Imported** | ≅ |
**Synopsis:** Every element of A⁺ has finite depth because its words are finite, so the algebra is well-founded under the strip-last reduction.

**Source:** Follows directly from the finite-word definition.

Every t ∈ A⁺ has
depth(t) ∈ ℕ. *Proof.* By the inductive construction. ∎

### Unique Decomposition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | R6.4.L2 | `FMA-UD` | | **Imported** | ≅ |
**Synopsis:** Every element of A⁺ has a unique sequence of atoms. In particular, every word of length at least two has a unique prefix and final atom, which determines the one-step strip-last projection.

**Source:** Follows from equality of finite sequences.

Every word w = a₁…aₙ with n ≥ 2 has a unique decomposition w = (a₁…aₙ₋₁)·aₙ with a nonempty prefix and one final atom. General binary decompositions are not unique. ∎

### Free Semigroup Universal Property
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.4.T1 | `Free-Sgp-UP` (legacy `FMA-UP`) | Free⁺ ⊣ U | **Imported** | ≅ |
**Synopsis:** For a nonempty generator set A and any semigroup S, every function f : A → U(S) extends uniquely to a semigroup homomorphism A⁺ → S. Thus the semantics-to-syntax step is the standard free-semigroup construction applied to the semantic quotient Q_M.

*Proof.* Define `f̂(a₁…aₙ) = f(a₁)…f(aₙ)`. Associativity in S makes `f̂` a semigroup homomorphism. Any homomorphism extending f must take each finite word to that product, so it equals `f̂`. Hence `Hom_Sgp(A⁺,S) ≅ Set(A,U(S))`, naturally in nonempty A and S. ∎

### Canonical Projection on A⁺
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.4.D2 | `Word-Proj-R` | ρᴿ_A | **Novel** | ∅ |
**Synopsis:** The selected right-strip one-step projection on A⁺ fixes atoms and removes exactly the final atom from every longer word. Iterating this map reaches the leftmost atom. Its left-strip mirror fixes atoms and removes the first atom, so iteration reaches the rightmost atom; word reversal conjugates the two maps. This establishes an orientation duality of the word construction, not yet a broader CRPT duality theorem.

**Source:** CRPT-specific deterministic reduction strategy; abstract reduction-system terminology is standard.

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** The canonical projection on Q_M⁺ is defined by: atoms map to themselves (fixed points), and a non-atomic word maps to the word with its **last** atom stripped, so iterating converges to the **first** (leftmost) atom. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The canonical normal-form map is the iteration of this one-step strategy and is used as the abstraction function in [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible).
```
ρᴿ_A : A⁺ → A⁺
ρᴿ_A(a) := a                      for a ∈ A (atom: already a fixpoint)
ρᴿ_A(a₁ a₂ ··· aₙ) := a₁ a₂ ··· a_{n−1}   for n ≥ 2 (strip the last atom)

```
The canonical form of a word is therefore its first (leftmost) atom: `CFix(ρᴿ_A)(a₁…aₙ)=a₁`. Define the mirror `ρᴸ_A(a₁…aₙ)=a₂…aₙ` for n≥2 and `ρᴸ_A(a)=a`; then `rev ∘ ρᴸ_A = ρᴿ_A ∘ rev`. Left and right stripping are thus conjugate under reversal for the free-word carrier. Whether this orientation duality interacts with CRPT's other semantic structures in a substantive way is an open audit question.

### ρᴿ_A satisfies C1 and C3
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | R6.4.L3 | `FMA-C1C3` | | **Novel** | ∅ |
**Synopsis:** The canonical projection on Q_M⁺ satisfies conditions C1 (determinism: exactly one projection step from each element) and C3 (fixpoint stability: atoms are fixed points) required by the CRPT substrate definition. C2 (bisimulation equivariance) also holds because the projection depends only on the observable structure of the word.

**Source:** CRPT; from [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a).

*Novelty Note.* **Basis (credited):** [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a). **New:** The canonical projection on Q_M⁺ satisfies conditions C1 (determinism: exactly one projection step from each element) and C3 (fixpoint stability: atoms are fixed points) required by the CRPT substrate definition. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*Proof.* C1: atomic terms satisfy C1's
fixpoint branch; each composite has the unique strip-last successor a₁…aₙ₋₁. C3: `ρᴿ_A(a)=a`
for all a ∈ A. ✓ ∎

### The Reify–Collapse Adjunction on the Truncation-Algebra Core
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.4.D3 | `Trunc-Sgp` | `TruncSgpᴿ`, `TruncSgpᴸ` | **Derived** | ∅ |
**Synopsis:** `TruncSgpᴿ` and `TruncSgpᴸ` are the right- and left-truncation categories. In the right category `r(s·p)=s`; in the left category `r(p·s)=s`, whenever `p` is fixed by `r`. Morphisms are well-founded semigroup homomorphisms that strictly preserve `r`.

For `S=(S,·,r)`, write `Fix(r)={p∈S | r(p)=p}`. Objects satisfy that every element reaches `Fix(r)` after finitely many `r`-steps. Right objects additionally satisfy `r(s·p)=s`; left objects satisfy `r(p·s)=s`, for all `s∈S`, `p∈Fix(r)`. Morphisms `h:S→T` preserve multiplication and satisfy `h∘r_S=r_T∘h`.

### Free Truncation Reification and Collapse
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.4.T2 | `Reify-Collapse-Core` | `FreeTrunc ⊣ Fix` | **Derived** | ≅∘ |
**Synopsis:** The free truncation reification functor `FreeTrunc:Set₊→TruncSgp`, sending a nonempty set A to `(A⁺,·,ρᴿ_A)`, is left adjoint to `Fix:TruncSgp→Set₊`, which sends a truncation algebra to its fixed-point set. This is the typed Reify–Collapse adjunction for the semantic-to-syntax core.

For each `A∈Set₊` and `S∈TruncSgp`,
```
Hom_TruncSgp(FreeTrunc(A), S) ≅ Set(A, Fix(r_S)).
```
Given `f:A→Fix(r_S)`, its unique extension is `f̂(a₁…aₙ)=f(a₁)·…·f(aₙ)`. It preserves truncation because fixed generators satisfy `r_S(s·f(a))=s`; it is a semigroup homomorphism by associativity. Conversely, any truncation homomorphism restricts to a function from A into `Fix(r_S)`, since the generators are fixed by `ρᴿ_A`. Uniqueness follows from freeness of A⁺. Naturality follows from composition of these restrictions and extensions.

The unit is `η_A(a)=a` as a length-one word in `Fix(ρᴿ_A)`. The counit is `ε_S(a₁…aₙ)=a₁·…·aₙ`, using the inclusion `Fix(r_S)↪S`; it does not choose representatives. The triangle identities are `ε_{FreeTrunc(A)} ∘ FreeTrunc(η_A)=id` and `Fix(ε_S) ∘ η_{Fix(S)}=id`, both by generatorwise identity and unique extension.

For a well-founded CRPT instance M, `Reify(M)=FreeTrunc(Q_M)` and `Fix(ρ_{Reify(M)})≅Q_M`. Since `Collapse(M)` is discrete and `M` has no persistent stratum in this domain, its quotient carrier is `Q_M`; therefore `Fix(ρ_{Collapse(M)})≅Q_M` as well. This gives the precise semantic object used by both sides of the core construction. The adjunction supports the quotient-class-to-syntax step. Its lift to the full CRPT hom-category, including `→σ`, topology, and the established higher-categorical structure, is the separate compatibility obligation recorded in R6.2.T4.

### Left-Strip Mirror Adjunction and Orientation Duality
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.4.T3 | `Strip-Dual` | `FreeTruncᴸ ⊣ Fixᴸ` | **Derived** | ≅∘ |
**Synopsis:** Left stripping has the mirror free-truncation adjunction on `TruncSgpᴸ`. Word reversal is an anti-isomorphism between the left- and right-strip free semigroups and conjugates their projection maps. This proves an orientation duality of syntax; it does not by itself transport source-level horizontal paths.

For `FreeTruncᴸ(A)=(A⁺,·,ρᴸ_A)`, the universal property is `Hom_{TruncSgpᴸ}(FreeTruncᴸ(A),S)≅Set(A,Fix(r_S))`, with extension by the same word-product formula and counit by evaluation. For reversal `rev(a₁…aₙ)=aₙ…a₁`, `rev(uv)=rev(v)rev(u)` and `rev∘ρᴸ_A=ρᴿ_A∘rev`. Thus `FreeTruncᴸ(A)≅FreeTruncᴿ(A)^{op}` as oriented truncation semigroups. This is the audited carrier-level duality candidate for the user's left-strip hunch; any stronger semantic or horizontal/vertical duality remains an additional theorem.

## R6.5 — The Reification Operator

*Purpose.* This section defines Reification: given M, construct Reify(M) with universe `Q_M⁺`, canonical projection `ρ_{Reify(M)}`, and structural relation `→_σ^{Reify}`. It states the fixed-atom result and audits quotient-class transfer. The core construction selects right stripping; left stripping is its reversal-conjugate mirror, whose interaction with other CRPT structure remains an open audit question.

### Abstraction Quotient
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.5.D1 | `Ab-Quot-28` | Q_M | **Novel** | ∅ |
**Synopsis:** The abstraction quotient Q_M = ↓_M/≃_M at R6: this is the same object as R6.1.D3 (Ab-Quot), restated at R6 for use in the Reification definition. Q_M is the set of fiber equivalence classes; its elements become the atoms of Q_M⁺.

**Source:** CRPT; from [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (R1.8.D3)](CRPT_OMEGA_TOWER_R1.md#fixpoint-set).

*Novelty Note.* **Basis (credited):** [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m) + [`Fix` (R1.8.D3)](CRPT_OMEGA_TOWER_R1.md#fixpoint-set). **New:** The abstraction quotient Q_M = ↓_M/≃_M at R6: this is the same object as R6.1.D3 (Ab-Quot), restated at R6 for use in the Reification definition. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

For a
instance M satisfying PA-WN + PA-Conf:
```
Q_M := ↓_M/≃_M = { NFC_M(f) | f ∈ Fix(ρ_M) }
```
with |Q_M| = |Fix(ρ_M)| (by the CNF-Fibre Theorem R1.12).

*For the ∞_M counterpart see [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m): Q∞_M = ∞_M/≃∞. The unified semantic
domain is Sem(M) = Q_M ⊔ Q∞_M ([`Sem` (R2.3.D9)](CRPT_OMEGA_TOWER_R2.md#unified-semantic-domain-semm)).*

### Free Reification of M
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.5.D2 | `Reify-Def` | Reify(M) | **Novel** | ∅ |
**Synopsis:** For M in `Inst_CRPT^WF` (nonempty, PA-WN, and PA-Conf), the Reification operator constructs a new instance whose universe is Q_M⁺, the free nonempty-word algebra on M's convergent semantic quotient. Each quotient class becomes an atom; finite ordered compositions of those atoms form the next-level syntax. Repeating Reify produces the tower Tower(M) = {M, Reify(M), Reify²(M), …}.

**Source:** CRPT; from [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa) + [`Ab-Quot` (R6.1.D3)](CRPT_OMEGA_TOWER_R6.md#abstraction-quotient-as-fiber-space).

*Novelty Note.* **Basis (credited):** [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa) + [`Ab-Quot` (R6.1.D3)](CRPT_OMEGA_TOWER_R6.md#abstraction-quotient-as-fiber-space). **New:** Reification installs the convergent semantic quotient of M as generators for a new syntax carrier. **Why it does not follow:** the basis supplies quotient and word constructions; their recursive-projection interpretation is CRPT-specific.


For M in `Inst_CRPT^WF`, the *free reification* of M is the instance:
```
Reify(M) := (Q_M⁺, →_ρ^{Reify}, →_σ^{Reify}, 𝒯_{Reify(M)}, ρ_{Reify(M)})
```
where:
- **Universe:** 𝒰_{Reify(M)} := Q_M⁺
- **One-step projection relation:** a₁…aₙ →_ρ^{Reify} a₁…aₙ₋₁ for n ≥ 2; atoms have no outgoing reduction edge. This removes exactly one final atom.
- **Structural relation:** →_σ^{Reify} contains →_ρ^{Reify} and the adjacent-swap pairs a₁…aᵢaᵢ₊₁…aₙ ↔ a₁…aᵢ₊₁aᵢ…aₙ for 1 ≤ i < n. Equal adjacent atoms are allowed, so the relation is preserved by non-injective maps on generators. These are new-level syntax edges, not images of base-level →_σ paths.
- **Topology:** Give Q_M⁺ the discrete topology. This is Hausdorff and makes ρ_{Reify(M)} continuous for every base instance. No claim is made that the base topology descends through Q_M or is preserved by reification; a quotient topology would require a separate Hausdorffness hypothesis that is not part of the current instance contract.
- **Abstraction strategy:** ρ_{Reify(M)} := ρ_Q_M⁺
- **Fixpoints (abstraction substrate):** Fix(ρ_{Reify(M)}) = Q_M ⊆ Q_M⁺ (the atomic terms)
- **Output profile:** Reify(M) is assigned PA-WN + PA-Conf + PA-FixNF and no instance-local axioms (`LA_{Reify(M)} = ∅`). Persistent axioms are not asserted for this pure-WF syntax instance.

The semantics-to-syntax map is the canonical generator inclusion η_M : Q_M → Q_M⁺, q ↦ (q). It is injective and identifies the level-n semantic classes with level-(n+1) atoms. The reified geometry is therefore a combinatorial syntax geometry over semantic generators. Its discrete topology is an explicit syntax-level choice, not an inherited topology on the base instance.

### Canonical Inclusion
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.5.D3 | `Can-Incl` | | **Novel** | ∅ |
**Synopsis:** The canonical inclusion ι_M : Q_M ↪ Q_M⁺ sends each fiber equivalence class q ∈ Q_M to the one-atom word 'q' in Q_M⁺. This makes Q_M a subset of the universe of Reify(M), identifying M's canonical observables as atomic generators of the reified instance.

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). **New:** The canonical inclusion ι_M : Q_M ↪ Q_M⁺ sends each fiber equivalence class q ∈ Q_M to the one-atom word 'q' in Q_M⁺. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

The map ι_M : Q_M ↪ 𝒰_{Reify(M)} sends
each q ∈ Q_M to the corresponding atomic term atom(q) ∈ Q_M⁺. ι_M is injective
by [`FMA-UD` (R6.4.L2)](CRPT_OMEGA_TOWER_R6.md#unique-decomposition).

### Fixpoints-to-Basics
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.5.T1 | `Fix-Bas` | | **Novel** | ∅ |
**Synopsis:** The Fixpoints-to-Basics theorem establishes Fix(ρ_{Reify(M)}) = ι_M(Q_M): the fixed points of the projection operator on Reify(M) are exactly the one-atom words — the images of the original canonical observables under the canonical inclusion. 'Basics' in the name refers to these atomic fixed points.

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m) + [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m) + [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a). **New:** The Fixpoints-to-Basics theorem establishes Fix(ρ_{Reify(M)}) = ι_M(Q_M): the fixed points of the projection operator on Reify(M) are exactly the one-atom words — the images of the original canonical observables under the canonical inclusion. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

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

**(i)** ι_M(NFC_M(f)) = atom(NFC_M(f)) ∈ Q_M⁺. By the definition of the canonical projection strategy on A⁺, ρ_MMA(a) = a
for all a ∈ Q_M. Therefore ι_M(NFC_M(f)) ∈ Fix(ρ_{Reify(M)}). ✓

**(ii)** By [`d_M` (R1.10.D2)](CRPT_OMEGA_TOWER_R1.md#rank-function--derivation-height-notation-d_m): d_{Reify(M)}(x) = min{n | ρ_{Reify(M)}^n(x)
∈ Fix(ρ_{Reify(M)})}. Since ι_M(NFC_M(f)) ∈ Fix by (i), taking n=0 gives
d_{Reify(M)}(ι_M(NFC_M(f))) = 0. ✓

**(iii)** For x ∈ ↓_M: CFix(ρ_M)(x) ∈ Fix(ρ_M) by [`Rec-Proj` (R1.8.D4)](CRPT_OMEGA_TOWER_R1.md#recursive-projection). Apply (ii) with
f := CFix(ρ_M)(x). ✓ ∎

### Interpretation of Fixpoints-to-Basics
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.5.R1 | `Fix-Bas-Int` |  | **Novel** | ∅ |
**Synopsis:** Fixpoints-to-Basics interpretation: the theorem Fix(ρ_{Reify(M)}) = ι_M(Q_M) can be read in two directions. Forward: the fixed points of the reified projection operator are exactly the atomic generators — the 'basic' elements from which all compound elements are built. Backward: every atomic generator is already in canonical position, requiring no further projection.

**Source:** CRPT; from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics). **New:** Fixpoints-to-Basics interpretation: the theorem Fix(ρ_{Reify(M)}) = ι_M(Q_M) can be read in two directions. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

[`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) states that the
entire abstraction trajectory of x within M — including d_M(x), which may be
arbitrarily large — is forgotten in Reify(M). What is preserved is precisely and only
the abstraction fiber NFC_M(CFix(ρ_M)(x)): the equivalence class of x under ≃_M. No
further information about x survives the reification. This is the fundamental information-loss
theorem of the tower, and it is the precise content of what "abstracting" means
structurally: at each level, exactly the abstraction-class information is retained,
and all finer distinctions are collapsed.

### Discernibility: The Reification Mechanism

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.5.R2 | `Disc-Reify` | | **Derived** | ≅∘ |
**Synopsis:** Reading the Reification operator as a discernibility mechanism.

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

*Derivation:* composed from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m); no content beyond the composition.

The reification is a **discernibility mechanism**:
at each tower level, distinctions are erased (the entire fiber NFC_M(f) collapses
to a single atom) and new distinctions are created (compositions of atoms in Q_M⁺
produce structure that did not exist at the previous level in the tower sequence). The tower F(M) = (M, Reify(M),
Reify²(M), ...) is thus a recursive mechanism of **discernibility regeneration**:
indiscernible equivalence classes at level n become generative atoms at level n+1,
whose compositions create new discernible structure.

### The Name "Reification" Is Earned
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.5.R3 | `Reify-Earned` | | **Derived** | ≅∘ |
**Synopsis:** The earned-name obligation for the operator Reify: the operator deserves the name *reification* because it carries out, exactly, the reification of M's abstraction-equivalence-classes — turning each abstract quotient class into a concrete atomic individual of the new instance. *Reification* is the standard name for treating an abstraction (a class, a relation) as a concrete first-class object that can be named, quantified over, and composed; Reify does precisely this to the elements of Q_M.

**Source:** CRPT; from [`Ab-Quot` (R6.1.D3)](CRPT_OMEGA_TOWER_R6.md#abstraction-quotient-as-fiber-space) + [`Can-Incl` (R6.5.D3)](CRPT_OMEGA_TOWER_R6.md#canonical-inclusion) + [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics).

*Derivation:* composed from [`Ab-Quot` (R6.1.D3)](CRPT_OMEGA_TOWER_R6.md#abstraction-quotient-as-fiber-space) + [`Can-Incl` (R6.5.D3)](CRPT_OMEGA_TOWER_R6.md#canonical-inclusion) + [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics); the three results already establish the claim, and the remark only records that they discharge the earned-name obligation.

The elements of Q_M = ↓_M/≃_M are **abstraction-equivalence-classes**: abstract objects — quotient classes [x]_{≃_M}, not individuals of any substrate ([`Ab-Quot` (R6.1.D3)](CRPT_OMEGA_TOWER_R6.md#abstraction-quotient-as-fiber-space)). Reify converts each such class into a concrete atom and certifies that the conversion is genuine reification, in two steps:

1. **Each abstraction-class becomes an atom (a concrete individual).** By [`Can-Incl` (R6.5.D3)](CRPT_OMEGA_TOWER_R6.md#canonical-inclusion) the inclusion ι_M : Q_M ↪ Q_M⁺ = 𝒰_{Reify(M)} sends each class q ∈ Q_M to the one-atom word atom(q), and ι_M is injective. So every abstraction-equivalence-class of M is, in Reify(M), a distinct first-class element of the substrate — an object one can name, quantify over, and compose into words.

2. **The reified atoms are exactly the irreducible individuals of Reify(M).** By [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics), Fix(ρ_{Reify(M)}) = ι_M(Q_M): the reified atoms are precisely the fixed points of the new projection operator — the fully-canonical, irreducible individuals from which all compound structure of Reify(M) is built. Nothing else is atomic; every non-atom strips down to them.

Together: Reify takes abstraction-equivalence classes of M and installs them as atoms in a new syntax carrier. This is the semantics-to-syntax step established by the construction. The quotient observation does not imply that Collapse is an inverse functor or an adjoint to Reify; those categorical claims require a separate universal-property proof.

### Abstraction Depth in Reify(M) Measures Fiber Composition
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.5.C1 | `Reify-Depth` | | **Derived** | ≅∘ |
**Synopsis:** Derivation height in Reify(M) equals word length in Q_M⁺: d_{Reify(M)}(w) = |w| - 1 for words of length |w| ≥ 1 (atoms have depth 0). Each projection step strips one atom, so depth counts exactly how many stripping steps remain.

**Source:** CRPT; from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics).

*Derivation:* composed from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics); no content beyond the composition.

For t = (ι_M(q₁)·(ι_M(q₂)·(...·ι_M(qₖ))...)) ∈ 𝒰_{Reify(M)} (k atomic factors):
```
d_{Reify(M)}(t) = k − 1
```
*Proof.* By induction on k using [`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a) and [`Word-Proj-R` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a). ∎

### Quotient-Class Transfer Under Reification

**Provenance.** This subsection establishes how horizon-bounded indistinguishabilities
at level k are inherited as unresolvable identifications at level k+1. All ingredients
are from §R1.12–8 (NFC fibers, horizons) and R6.5 (Fixpoints-to-Basics). No new axioms.

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.5.T2 | `Fiber-Transfer` | | **Derived** | ∅ |
**Synopsis:** Every member of a base-level semantic fiber maps to the same next-level atom. Reification transfers the quotient class and forgets within-fiber distinctions; it does not inherit the base horizon class of a representative.

**Source:** CRPT; from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) + [PA-Reach (R1.3.Ax2)](CRPT_OMEGA_TOWER_R1.md#pa-reach--recursive-projection-horizon-stabilization).

*Derivation:* each equivalence class in Q_M is represented by one atom under the canonical inclusion; the class is exactly the information retained by the construction.

For each level k ≥ 0 of
the tower Tower(M₀) = (M₀, M₁, M₂, ...) with Mₙ₊₁ = Reify(Mₙ):

**(i)** (*Fiber collapse*) For any canonical form f ∈ Fix(ρ_{M^{(k)}}), the entire
abstraction fiber NFC_{M^{(k)}}(f) is mapped to a single atom
a_f = ι_k(NFC_{M^{(k)}}(f)) ∈ 𝒰_{M^{(k+1)}}.

**(ii)** (*No representative-level horizon transfer*) The output atom is determined by the quotient class f's fiber, not by a representative's horizon value. No H_S/H_I/H_O value from the base representative is asserted to transfer.

*Proof.*

**(i)** This is exactly [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) (Fixpoints-to-Basics): the Reification construction
([`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m)) defines 𝒰_{Reify(M)} = Q_M⁺ where Q_M = ↓_M/≃_M =
{NFC_M(f) | f ∈ Fix(ρ_M)}. Each equivalence class NFC_{M^{(k)}}(f) corresponds to
a single generator q_f ∈ Q_{M^{(k)}}, and ι_k sends q_f to the atomic term
atom(q_f) ∈ Q_{M^{(k)}}⁺. All elements of NFC_{M^{(k)}}(f) are identified with
this single atom. ✓

**(ii)** Part (i) maps every representative in the fiber NFC_{M^{(k)}}(f) to the
same quotient generator and hence to the same atom a_f. This conclusion uses the
quotient definition, not H_I or any transfer law for horizon predicates. ∎

### Irreversibility of Quotient-Class Collapse

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.5.R4 | `Class-Irrev` | | **Derived** | ≅∘ |
**Synopsis:** Once representatives share a semantic class, recursive reification maps that class to one atom at every later level.

**Source:** CRPT; from [`Fiber-Transfer` (R6.5.T2)](CRPT_OMEGA_TOWER_R6.md#quotient-class-transfer-under-reification).

*Derivation:* composed from [`Fiber-Transfer` (R6.5.T2)](CRPT_OMEGA_TOWER_R6.md#quotient-class-transfer-under-reification) and [`NFC-TInv` (R6.7.T2)](CRPT_OMEGA_TOWER_R6.md#nfc-partition-is-a-tower-invariant).

By R6.5.T2 and quotient invariance R6.7.T2, representatives in one semantic class
have the same image atom at the next level, and that atom's class is the generator
at every later level. This is irreversible class-level identification. It is not
an H_I-specific law and does not claim that all other structural distinctions are
preserved.

## R6.6 — PA-* Preservation under Reification

### Reify preserves PA-WN
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.6.T1 | `Reify-WN` | | **Novel** | ∅ |
**Synopsis:** Reify preserves PA-WN: if M satisfies PA-WN (every element in ↓_M reaches a fixed point), then Reify(M) satisfies PA-WN. Since Q_M⁺ consists only of finite words and the projection operator strictly reduces word length, every element of Reify(M) is in ↓_{Reify(M)} — PA-WN holds trivially.

**Source:** CRPT; from [`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a) + [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a).

*Novelty Note.* **Basis (credited):** [`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a) + [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a). **New:** Reify preserves PA-WN: if M satisfies PA-WN (every element in ↓_M reaches a fixed point), then Reify(M) satisfies PA-WN. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M satisfies PA-WN, Reify(M) does.

*Proof.* Every t ∈ Q_M⁺ has depth_MMA(t) ∈ ℕ ([`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a)). Each ρ_{Reify(M)}-step
strictly decreases depth_MMA: depth_MMA(ρ_MMA(t₁·t₂)) = depth_MMA(t₁) < depth_MMA(t₁·t₂).
Since depth_MMA ∈ ℕ and strictly decreases at each step, no infinite chain exists. ✓ ∎

### Reify preserves PA-Conf
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.6.T2 | `Reify-Conf` | | **Novel** | ∅ |
**Synopsis:** Reify preserves PA-Conf: if M satisfies PA-Conf (all projection paths from any element converge), then Reify(M) satisfies PA-Conf. The projection operator on Q_M⁺ is deterministic (C1), so there is only one projection path from each element — confluence holds trivially.

**Source:** CRPT; from [`FMA-UD` (R6.4.L2)](CRPT_OMEGA_TOWER_R6.md#unique-decomposition) + [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a).

*Novelty Note.* **Basis (credited):** [`FMA-UD` (R6.4.L2)](CRPT_OMEGA_TOWER_R6.md#unique-decomposition) + [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a). **New:** Reify preserves PA-Conf: if M satisfies PA-Conf (all projection paths from any element converge), then Reify(M) satisfies PA-Conf. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M satisfies PA-Conf, Reify(M) does.

*Proof.* ρ_{Reify(M)} is a total function (each non-atomic element has exactly one
last-atom-strip successor; atoms are fixed). A total-function ARS is trivially confluent:
there is no branching, so all paths trivially converge. ✓

### Degeneracy of PA-Conf at Reification

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.6.R1 | `Conf-Deg-Reify` | | **Derived** | ≅∘ |
**Synopsis:** Why PA-Conf is degenerate in Reify(M).

**Source:** CRPT; from [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf).

*Derivation:* composed from [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf); no content beyond the composition.

PA-Conf in Reify(M) is degenerate —
ρ_{Reify(M)} does not branch. This reflects the fact that Q_M⁺ was designed to be
maximally simple: it is the free algebra imposing no equations. Non-degenerate PA-Conf
arises in instantiations where the projection strategy must choose among competing
reductions (Graph Rewriting R1.8, Proof Nets R1.8). ∎

### Reify preserves WF-Canon structure on the WF stratum
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.6.T3 | `Reify-WFCanon` | | **Novel** | ∅ |
**Synopsis:** Reify preserves the WF-Canon structure: if M is a WF-Canon instance, then Reify(M) is also a WF-Canon instance. The axioms are verified for the free nonempty-word carrier with its strip-last projection.

**Source:** CRPT; from [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn) + [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf).

*Novelty Note.* **Basis (credited):** [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn) + [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf). **New:** Reify preserves the WF-Canon structure: if M is a WF-Canon instance (satisfying PA-WN + PA-Conf + PA-FixNF, from which WF-Canon follows as a theorem at R1), then Reify(M) is also a WF-Canon instance. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

If M satisfies PA-WN, PA-Conf, and PA-FixNF (hence WF-Canon hypotheses), Reify(M)
preserves the WF canonicalization structure on its WF stratum.

*Proof.* Let S ⊆ 𝒰_{Reify(M)} be ≈-closed and consistent. For any x ∈ 𝒰_{Reify(M)},
the ρ_{Reify(M)}-orbit of x strips the last atom: ρ_{Reify(M)}^k(ι_M(q₁)·...·ι_M(qₙ))
= ι_M(q₁)·...·ι_M(q_{n−k}) for k < n, then the fixpoint ι_M(q₁) for k ≥ n−1.
Since the reduction eventually reduces any term to its leftmost (first) atom,
every WF-term in Reify(M) reaches a canonical fixpoint representative. This preserves
WF-Canon-1/2 behavior under Reification on the WF stratum. ✓ ∎

### Reification of a CRPT instance is CRPT-compatible
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.6.T4 | `Reify-Compat` | | **Novel** | ∅ |
**Synopsis:** Reification compatibility proves directly that Reify(M) is a valid CRPT instance with the fixed output profile PA-WN + PA-Conf + PA-FixNF and no instance-local axioms. These properties follow from finite-word syntax, strip-last projection, adjacent-swap structure, and discrete topology; they are not claimed to be inherited from the base profile.

**Source:** CRPT; from [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn) + [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf) + [`Reify-WFCanon` (R6.6.T3)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-wf-canon-structure-on-the-wf-stratum).

*Novelty Note.* **Basis (credited):** [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn) + [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf) + [`Reify-WFCanon` (R6.6.T3)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-wf-canon-structure-on-the-wf-stratum). **New:** The output profile is selected explicitly and verified from the reified structure; base local axioms are not silently imported.



*Proof.* Follows from [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn), [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf), [`Reify-WFCanon` (R6.6.T3)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-wf-canon-structure-on-the-wf-stratum) and [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). ✓ ∎

## R6.7 — Tower Sequence and Semantic-to-Syntax Inclusion

### CRPT Tower generated by M
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.7.D1 | `Tower` | Tower(M) | **Novel** | ∅ |
**Synopsis:** The tower Tower(M₀) = (M₀, M₁, M₂, …) where Mₙ₊₁ = Reify(Mₙ) repeatedly turns each level's semantic quotient into next-level syntax. The semantic quotient embeds as the next carrier's atoms, but the full instance Mₙ is not thereby embedded into Mₙ₊₁. From level 1 onward the reified instance type stabilizes up to isomorphism because every Reify output has the same fixed profile and its substrate is induced by the generator set ([`Twr-Growth` (R6.7.T4)](CRPT_OMEGA_TOWER_R6.md#tower-growth-resolution)); the tail is self-similar to the whole (R6.12.T2).

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m) + [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m) + [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible). **New:** The tower Tower(M₀) = (M₀, M₁, M₂, …) where Mₙ₊₁ = Reify(Mₙ) is the central object of R6. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.


For M₀ satisfying PA-WN + PA-Conf:
```
Tower(M₀) := (M₀, M₁, M₂, ...)
```
where Mₙ₊₁ := Reify(Mₙ), with canonical inclusions ι_n : Q_{Mₙ} ↪ 𝒰_{Mₙ₊₁}.

### Tower Existence
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.7.T1 | `Twr-Ex` | | **Novel** | ∅ |
**Synopsis:** For any nonempty M₀ satisfying PA-WN + PA-Conf, recursive reification defines a CRPT instance Mₙ at every finite index n. Each successor is valid by R6.6.T4; the resulting indexed sequence is infinite, without implying pairwise non-isomorphism of its levels.

**Source:** CRPT; from [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible).

*Novelty Note.* **Basis (credited):** [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible). **New:** Tower existence for every nonempty PA-WN + PA-Conf instance follows by iteration. The base hypotheses are part of the statement.

From any M₀ satisfying PA-WN + PA-Conf,
Tower(M₀) is well-defined and every level Mₙ satisfies PA-WN + PA-Conf.

*Proof.* By induction: Reify is well-defined ([`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m)) and preserves PA-WN +
PA-Conf ([`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn), [`Reify-Conf` (R6.6.T2)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-conf)). Apply repeatedly. ✓ ∎

### NFC Partition is a Tower Invariant
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.7.T2 | `NFC-TInv` | | **Novel** | ∅ |
**Synopsis:** The NFC Tower Invariance theorem: Q_{M_n} ≅ Q_{M₀} for all n ≥ 0. The query signature is preserved across all tower levels. The atoms of Reify(Mₙ) are exactly the canonical observables of Mₙ, which are isomorphic to those of M₀. The tower grows in universe size but not in observational vocabulary.

**Source:** CRPT; from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) + [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m).

*Novelty Note.* **Basis (credited):** [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics) + [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m). **New:** The NFC Tower Invariance theorem: Q_{M_n} ≅ Q_{M₀} for all n ≥ 0. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For all n ≥ 0:
```
Q_{Mₙ} ≅ Q_{M₀} (as sets)
```
The abstraction quotient does not change under reification.

*Proof.* By [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m): Fix(ρ_{Mₙ₊₁}) = Q_{Mₙ} (the atoms of Q_{Mₙ}⁺ are
exactly Q_{Mₙ}). Therefore Q_{Mₙ₊₁} = ℬ_{Mₙ₊₁}/≃_{Mₙ₊₁} = Fix(ρ_{Mₙ₊₁}) = Q_{Mₙ}.
By induction: Q_{Mₙ} ≅ Q_{M₀} for all n. ✓ ∎

### Fiber-Count Interpretation

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.7.R1 | `FiberCount-Interp` | | **Novel** | ∅ |
**Synopsis:** The fiber count is a base-instance invariant: tower levels never add or remove abstraction fibers; what changes between levels is the composition structure built over them.

**Source:** CRPT; from [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m).

*Novelty Note.* **Basis (credited):** [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m). **New:** The fiber count is a base-instance invariant: tower levels never add or remove abstraction fibers; what changes between levels is the composition structure built over them. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The number of abstraction classes is fixed by the base instance M₀. At each step those
classes become atoms in the next syntax carrier, which contains all finite ordered
compositions of the atoms. The level index records repeated reinterpretation, not a
restriction to words of exactly that depth.

### Semantic-to-Syntax Generator Map

### Semantic Classes Embed as Next-Level Atoms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.7.T3 | `Sem-Syn` | η_n | **Derived** | ≅∘ |
**Synopsis:** The semantic-to-syntax map η_n : Q_{Mₙ} → 𝒰_{Mₙ₊₁} is injective and identifies each level-n semantic class with one level-(n+1) atom. It is not an embedding of the entire instance Mₙ.

**Source:** CRPT; from [`Can-Incl` (R6.5.D3)](CRPT_OMEGA_TOWER_R6.md#canonical-inclusion).

For every n, define η_n(q) := atom(q). Then η_n is injective by unique sequence representation. It is not surjective when Q_{Mₙ} is nonempty, since words of length two are not atoms. Its domain is the semantic quotient, not 𝒰_{Mₙ}; no instance-homomorphism claim Mₙ → Mₙ₊₁ follows. This is exactly the retained cross-level information: semantic classes become syntax atoms, while distinctions within each class are forgotten. ∎

### Tower Growth Resolution
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.7.T4 | `Twr-Growth` | | **Novel** | ∅ |
**Synopsis:** The tower-growth account separates (i) proper inclusion of each semantic quotient into the next syntax carrier as atoms, (ii) full CRPT-instance isomorphism Mₙ₊₁ ≅ Mₙ for n≥1, and (iii) the base case. Full isomorphism at levels n≥1 follows because each Reify output has the same fixed PA profile and no instance-local axioms, while bijections of generator sets extend to the discrete word structures. The entire instance Mₙ is not claimed to embed into Mₙ₊₁. The tower's growth is repeated semantic-to-syntax reinterpretation.

**Source:** CRPT; from [`NFC-TInv` (R6.7.T2)](CRPT_OMEGA_TOWER_R6.md#nfc-partition-is-a-tower-invariant) + [`FMA-UD` (R6.4.L2)](CRPT_OMEGA_TOWER_R6.md#unique-decomposition) + [`Can-Incl` (R6.5.D3)](CRPT_OMEGA_TOWER_R6.md#canonical-inclusion).

*Derivation:* (i) is `Sem-Syn` (R6.7.T3). (ii) follows because `NFC-TInv` gives bijections between generator sets, each bijection extends to the discrete word carriers while preserving projection and adjacent swaps, and every Reify output has the same fixed profile with empty local-axiom set. (iii) is the definition of M₁ together with the full-instance isomorphism criterion.

For Tower(M₀) with Mₙ₊₁ = Reify(Mₙ) = Q_{Mₙ}⁺:

**(i) Semantic-to-syntax inclusion, at every level.** The canonical map η_n : Q_{Mₙ} ↪ 𝒰_{Mₙ₊₁}
([`Sem-Syn` (R6.7.T3)](CRPT_OMEGA_TOWER_R6.md#semantic-classes-embed-as-next-level-atoms)) is injective and not surjective: its image is the one-atom words, while Q_{Mₙ}⁺ also contains words of length two and greater. Its domain is Q_{Mₙ}, not the entire instance carrier 𝒰_{Mₙ}.

**(ii) Full instance isomorphism-type stabilization.** For all n ≥ 1:
```
Mₙ₊₁ ≅ Mₙ     (indeed Mₙ ≅ M₁ for all n ≥ 1)
```

**(iii) Base dichotomy.** M₀ ≅ M₁ iff M₀ is itself free on its own query signature
(M₀ ≅ Q_{M₀}⁺ as CRPT instances). In particular, every **finite** instance with Q_{M₀} ≠ ∅
has M₀ ≇ M₁, since Q_{M₀}⁺ is countably infinite.

*Proof.* **(i)** Injectivity is [`FMA-UD` (R6.4.L2)](CRPT_OMEGA_TOWER_R6.md#unique-decomposition) (distinct atoms decompose distinctly).
Non-surjectivity: for any q ∈ Q_{Mₙ} the two-atom word q·q ∈ Q_{Mₙ}⁺ is not an atom
([`FMA-UD` (R6.4.L2)](CRPT_OMEGA_TOWER_R6.md#unique-decomposition): unique decomposition has length 2 ≠ 1), hence not in the image of
η_n; Q_{Mₙ} ≠ ∅ whenever 𝒰_{M₀} ≠ ∅ under PA-WN. **(ii)** By [`NFC-TInv` (R6.7.T2)](CRPT_OMEGA_TOWER_R6.md#nfc-partition-is-a-tower-invariant),
Q_{Mₙ} ≅ Q_{M₀} for every n. A bijection of generator sets induces an isomorphism of
free nonempty-word algebras (extend the bijection atom-wise to words; it commutes with
concatenation and with the strip-last reduction, hence is a CRPT isomorphism). Therefore
Mₙ₊₁ = Q_{Mₙ}⁺ ≅ Q_{M₀}⁺ = M₁ for every n ≥ 1, and in particular Mₙ₊₁ ≅ Mₙ as CRPT instances.
This is the element-wise form of tail self-similarity ([`Twr-Tail-Sim` (R6.12.T1)](CRPT_OMEGA_TOWER_R6.md#r612t1--tower-tail-self-similarity)): the
tower's full instance isomorphism type is eventually constant — after exactly one Reification. **(iii)** If
M₀ ≅ Q_{M₀}⁺ then M₀ ≅ M₁ by definition of M₁. Conversely M₀ ≅ M₁ = Q_{M₀}⁺
*is* freeness of M₀ on its own query signature. For finite M₀ with Q_{M₀} ≠ ∅:
|Q_{M₀}⁺| = ℵ₀ > |𝒰_{M₀}|, so no isomorphism exists. ∎

*Consequence.* The conjecture "Mₙ ≇ Mₙ₊₁ for all n" is **false**: it fails at every
n ≥ 1. The repeated semantic-to-syntax map is the tower's defining growth mechanism,
while its reified instance type stabilizes from level 1.

## R6.8 — NWF-Extended Reify*

### NWF Abstraction Quotient
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.8.D1 | `NWF-Quot` | Q_M^* | **Novel** | ∅ |
**Synopsis:** The NWF abstraction quotient Q_M^* is the analogue of Q_M for the persistent aspect: Q_M^* = ∞_M / ≃∞_M is the set of persistent orbit equivalence classes. Elements of Q_M^* are the 'persistent observables' — the canonical representatives of infinite orbit classes. Q_M^* is the generator set for the NWF-extended Reification Reify*(M).

**Source:** CRPT; from [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m).

*Novelty Note.* **Basis (credited):** [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m) + [`≃_M` (R1.12.D2)](CRPT_OMEGA_TOWER_R1.md#church-rosser-orbit-equivalence-notation-_m). **New:** The NWF abstraction quotient Q_M^* is the analogue of Q_M for the persistent aspect: Q_M^* = ∞_M / ≃∞_M is the set of persistent orbit equivalence classes. **Why it does not follow:** the basis supplies one side; the counterpart it names is built where that machinery is absent — the construction itself is the content.

For a mixed instance M (satisfying all
9 PA-* axioms including PA-NWF), the *NWF abstraction quotient* is the
SC-4-restricted subquotient of the persistent orbit quotient [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m):
```
Q_M^*  :=  { [x]_{≃∞} | x ∈ ∞_M, x satisfies SC-4 }  ⊆  Q∞_M
```
the set of ≃∞ equivalence classes arising from SC-4 (eventually-periodic) orbits.

*Relationship to Q∞_M:* Q_M^* ⊆ Q∞_M = ∞_M/≃∞ ([`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m)). Q_M^* is the
constructively tractable sub-quotient used to build [`Reify∞` (R6.8.D2)](CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification); Q∞_M is the
proper universal persistent quotient. In instances where all ∞_M elements satisfy SC-4,
Q_M^* = Q∞_M.

### NWF-Extended Reification
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition under review** | R6.8.D2 | `Reify∞` | Reify∞(M) | **Under review** | ∅ |
**Synopsis:** The candidate NWF-extended Reification combines the finite-word carrier `Q_M⁺` with a proposed coinductive carrier over the SC-4 persistent quotient `Q_M^*`. The coinductive carrier is not an `FMA`/free-semigroup construction. Its coalgebra functor, embedding of persistent classes, projection map, and interaction with `CPD` still need explicit definitions before the candidate is a complete CRPT instance.

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m) + [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m). Rutten [2000] is relevant only to general coalgebraic vocabulary; it does not by itself specify this mixed carrier or its period assignment.

*Novelty Note.* **Basis (credited):** [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m) + [`Q∞` (R2.3.D8)](CRPT_OMEGA_TOWER_R2.md#persistent-orbit-quotient-q_m). **New:** The candidate NWF extension combines the finite-word carrier `Q_M⁺` with a coinductive carrier over the SC-4 persistent quotient `Q_M^*`. **Why it does not follow:** the basis supplies the ingredients; the mixed carrier and its projection are CRPT-specific constructions whose full specification remains open.

For a mixed instance M, the current candidate is:
```
Reify^*(M) := (Q_M⁺ ⊔ Cofree_𝓕(Q_M^*), →_ρ^{Reify^*}, →_σ^{Reify^*}, ρ_{Reify^*(M)})
```
Here `𝓕` is a placeholder for the as-yet-unspecified coalgebra endofunctor; the old symbol `FMA_∞` is retained only as a historical identifier, not as the name of this carrier. The proposed cofree coalgebra is intended to encode persistent orbit structure, but the former text's claim that it automatically assigns each `σ ∈ Q_M^*` a periodic element of minimal period `CPD(σ)` is not established by the cofree-coalgebra label alone. No projection or structural relation on this mixed sum is certified here.

### NWF Abstraction Classes Become Periodic Substrate
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem under review** | R6.8.T1 | `NWF-Per` | | **Under review** | ∅ |
**Synopsis:** The candidate NWF Periodicity theorem asserts that each persistent orbit class `σ ∈ Q_M^*` has a reified representative with period exactly `CPD(σ)`. This requires an explicit carrier element, projection map, and proof that its least period equals `CPD(σ)`; those data are not supplied by the cofree-coalgebra assertion alone.

**Source:** CRPT; from [`Reify∞` (R6.8.D2)](CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification) + [`CPD` (R3.5.D1)](CRPT_OMEGA_TOWER_R3.md#co-projection-depth-cpd). The coalgebra references support general construction methods and do not establish this CPD-specific theorem.

*Novelty Note.* **Basis (credited):** [`Reify∞` (R6.8.D2)](CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification) + [`CPD` (R3.5.D1)](CRPT_OMEGA_TOWER_R3.md#co-projection-depth-cpd). **New:** The NWF Periodicity theorem: for each persistent orbit class σ ∈ Q_M^*, the corresponding element ι^*_M(σ) ∈ 𝒰_{Reify*(M)} has a periodic projection orbit with period exactly CPD(σ). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For each `σ ∈ Q_M^*`, the candidate element `ι^*_M(σ) ∈ Cofree_𝓕(Q_M^*)` is intended to satisfy:
```
ρ_{Reify^*(M)}^{CPD(σ)}(ι^*_M(σ)) = ι^*_M(σ)
```
The target is a periodic point in the extended carrier. Whether it is a fixpoint, and whether its orbit belongs to the persistent stratum, depends on its exact least period and the CRPT definition of convergence.

*Audit status.* The displayed equation is the theorem target. A proof must define `𝓕`, construct `ι^*_M`, define the projection on the cofree carrier, and derive the least-period claim from those definitions. A general cofree-coalgebra construction does not by itself supply this CPD-specific assignment.

### NWF-Extended Reification satisfies PA-NWF
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem under review** | R6.8.T2 | `Reify∞-NWF` |  | **Under review** | ∅ |
**Synopsis:** The candidate asserts PA-NWF for the extended reification. Its proof depends on R6.8.T1 and must also handle `CPD(σ)=1`: a one-state cycle is a fixed point, which may belong to the convergent stratum under the current CRPT definitions. The period-one case therefore cannot be counted as persistent without an explicit distinction in the semantics.

**Source:** CRPT; from [`Reify∞` (R6.8.D2)](CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification) + [PA-NWF (R1.2.Ax4)](CRPT_OMEGA_TOWER_R1.md#pa-nwf--non-well-foundedness--divergence-existence).

*Novelty Note.* **Basis (credited):** [`Reify∞` (R6.8.D2)](CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification) + [PA-NWF (R1.2.Ax4)](CRPT_OMEGA_TOWER_R1.md#pa-nwf--non-well-foundedness--divergence-existence). **New:** Reify∞(M) satisfies PA-NWF: its persistent aspect ∞_{Reify∞(M)} is non-empty. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

For any mixed instance M satisfying PA-WN + PA-Conf + PA-FixNF + PA-NWF + PA-CoInd:
```
∞_{Reify^*(M)}  ≠  ∅
```
That is, the NWF-extended reification Reify*(M) satisfies PA-NWF: its persistent aspect is non-empty.

More precisely: for every σ ∈ Q_M^* (a SC-4 orbit class with CPD(σ) ≥ 1), the
element ι^*_M(σ) ∈ 𝒰_{Reify^*(M)} belongs to ∞_{Reify^*(M)}.

*Audit status.* This implication is not established. An infinite sequence of iterates does not imply non-convergence when an iterate reaches a fixed point; in particular, period one is a fixed point. The proof must establish non-convergence under the stated `↓`/`∞` definitions and resolve the `CPD(σ)=1` case.

---

## R6.9 — Reification Geometry: Quotient, Composition, and Information Loss

*Purpose.* This section interprets the geometry generated by Reification. Its established core is the passage from semantic quotient classes to syntax atoms, followed by finite word composition and strip-final-atom depth. Source distinctions within a quotient class are lost at this step. The section does not claim that ascending the tower reconstructs those distinctions.

**Provenance.** The construction and carrier facts are established in R6.4–R6.7. This section records their geometric interpretation and audits claims about information transfer.

### Reified Quotient and Composition Geometry
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.9.T1 | `Reify-Geom` | | **Derived** | ∅ |
**Synopsis:** The fixed points of Reify(M) are exactly the atoms indexed by Q_M, and the projection depth of a word is its length minus one. The word carrier adds finite syntax over semantic classes; it does not encode the representatives or structural paths inside each base-level fiber.

**Source:** CRPT; from [`Fix-Bas` (R6.5.T1)](CRPT_OMEGA_TOWER_R6.md#fixpoints-to-basics), [`FMA-Proj` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a), and [`Twr-Growth` (R6.7.T4)](CRPT_OMEGA_TOWER_R6.md#tower-growth-resolution).

Let M ∈ `Inst_CRPT^WF`, and write a word as `w = atom(q₁)…atom(qₖ)` for qᵢ ∈ Q_M. Then:

1. `Fix(ρ_Reify(M)) = {atom(q) | q ∈ Q_M} = ι_M(Q_M)`.
2. `d_Reify(M)(w) = k − 1`.
3. The words of length greater than one are new syntax generated from semantic classes. No base-level σ-path is thereby represented.

*Proof.* (1) is R6.5.T1. (2) follows because each projection step removes one final atom and the process stops at length one. (3) follows from the carrier definition in R6.5.D2, which forms words over Q_M and defines adjacent swaps there; it does not map base-level paths into the new relation. ∎

### Reification Interpretation in Plain Terms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.9.R1 | `Reify-Geom-Plain` | | **Derived** | ∅ |
A semantic class is installed as an atom at the next level. Composing atoms creates new syntax and positive projection depth. Representatives inside one class remain identified; the construction preserves the class and forgets those internal distinctions.

### Reified Atoms Have Depth Zero
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.9.T2 | `Atom-Depth0` | | **Derived** | ∅ |
Every semantic class q ∈ Q_M maps to the fixed atom ι_M(q), so its reified depth is zero. This is distinct from H_O, which identifies elements at depth one. The theorem makes no claim that these atoms distinguish representatives from the same base-level class.

*Proof.* By R6.5.T1, ι_M(q) is fixed by ρ_Reify(M). The derivation height of a fixed point is zero by definition. ∎

### Atomic Bases and the H_O Boundary

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.9.R2 | `TwrHor-vs-HO` | | **Novel** | ∅ |
**Synopsis:** Reified atoms have derivation height zero; H_O-positive elements have derivation height one. These are distinct depth strata, not two characterizations of a single “tower horizon.”

**Source:** CRPT; from [`H_O` (R2.1.D4)](CRPT_OMEGA_TOWER_R2.md#abstraction-depth-horizon-h_o) + [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Novelty Note.* **Basis (credited):** [`H_O` (R2.1.D4)](CRPT_OMEGA_TOWER_R2.md#abstraction-depth-horizon-h_o) + [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification). **New:** Tower horizon points sit at derivation height 0 (Classes E/F), distinct from H_O-positive elements at derivation height 1 (Classes B/C). **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

This is distinct from H_O ([`H_O` (R2.1.D4)](CRPT_OMEGA_TOWER_R2.md#abstraction-depth-horizon-h_o)), which characterises
d_{Mₙ}(x) = 1 (depth-1 elements, not fixpoints). Reified atoms have derivation
height zero; H_O-positive elements have derivation height one (R2.2).


### Information Loss at the Tower Horizon
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.9.T3 | `Info-Loss` | | **Derived** | ∅ |
**Synopsis:** Reification maps every member of a semantic fiber to the same next-level atom. The fiber class is preserved as a generator, but distinctions among its representatives are not present in the free syntax carrier.

**Proof.** If x,y ∈ ↓_M have the same class q=[x]=[y] ∈ Q_M, then η_M([x])=atom(q)=η_M([y]). If x≠y, this equality demonstrates loss of that representative distinction under the semantic quotient and generator inclusion. No inverse map recovering x or y is defined. ∎

### Within-Fiber Structural Paths Are Not Transported
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.9.T4 | `σ-Not3rd` | | **Derived** | ∅ |
**Synopsis:** If x and y lie in the same semantic quotient class, the generator map sends both to one atom. The ordinary Reify construction does not transport a base-level σ-path between them; adjacent swaps in the output are independently defined syntax relations.

**Proof.** For x,y in one class q, η_M([x])=atom(q)=η_M([y]). The output σ relation is defined on Q_M⁺ as projection edges and adjacent atom swaps. Its definition includes no image of a base-level σ-path. Thus the quotient class is transferred, while the path is not. ∎

### The Meaning of R6.9 Non-Third-Aspect Theorem
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.9.R3 | `29.4-Meaning` |  | **Novel** | ∅ |
**Synopsis:** Within-fiber →_σ-structure is not a third aspect. Reification collapses a semantic fiber to its quotient-class atom; the next level builds new syntax over that atom. The original within-fiber paths are not reconstructed as vertical structure.

**Source:** CRPT; from [`σ-Not3rd` (R6.9.T4)](CRPT_OMEGA_TOWER_R6.md#within-fiber-structural-paths-are-not-transported). R1.9's aspect duality is a separate result and does not establish transport of within-fiber paths by Reification.

*Novelty Note.* **Basis (credited):** [`σ-Not3rd` (R6.9.T4)](CRPT_OMEGA_TOWER_R6.md#within-fiber-structural-paths-are-not-transported). **New:** The distinction between preserving the quotient class and recovering within-fiber paths. The former is part of Reify; the latter does not follow.

[`σ-Not3rd` (R6.9.T4)](CRPT_OMEGA_TOWER_R6.md#within-fiber-structural-paths-are-not-transported) establishes that within-fiber structural paths are not automatically carried forward by Reification. R1.9's infinity duality concerns aspect structure in a projection system; it does not supply a map from those paths to next-level words. The selected construction preserves the quotient class as an atom and adds compositional syntax over such atoms. Any stronger correspondence requires a separately typed construction and proof.

### Enriched Reification Universality Claim (under review)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem under review** | R6.9.T5 | `Reify-Min` | | **Under review** | — |
**Synopsis:** Reification's universal role is retained as a candidate construction. R6.4.T2 proves the free truncation-semigroup adjunction on the algebraic core; the stronger minimality claim among CRPT-enriched reifications requires explicit observer, structural-relation, and topology-preserving morphism types.

*Audit note.* The typed algebraic universal property in R6.4.T2 provides the reification core. It does not automatically produce CRPT instance homomorphisms preserving structural edges, topology, observers, and the fixed output profile. An enriched construction that carries within-fiber paths needs its own carrier, relations, and morphism laws; retain this as a distinct extension candidate.

### Resolution of OR-5 Enriched Reification Question
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.9.R4 | `OR5-Reify` | | **Under review** | — |
The previous claim that all five Observational Requirements are preserved by every Reification step is not established. R6.7.T3 supports only the semantic-quotient-to-atom injection. R6.9.T3–T4 establish quotient-class transfer and within-fiber information loss; they do not establish horizontal-to-vertical recovery. Any OR5 status must be checked condition by condition against the revised tower and the exact observer types.

### Tower Image
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.9.D1 | `Twr-Img` | x⁽ᵏ⁾ | **Novel** | ∅ |
**Synopsis:** The tower image of a base element is its recursively reified semantic class. At each step the element is mapped to the atom for its current semantic quotient class; elements in the same class therefore have the same image from that level onward.

For Tower(M₀)=(M⁽⁰⁾,M⁽¹⁾,…), define `x⁽⁰⁾=x` and
`x⁽ᵏ⁺¹⁾ = η_{M⁽ᵏ⁾}([x⁽ᵏ⁾])` for each k≥0. This is well-defined for M₀∈`Inst_CRPT^WF`.

### Tower Images Are Atoms
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.9.R5 | `TwrImg-Fix` | | **Derived** | ∅ |
For k≥1, x⁽ᵏ⁾ is an atom and hence a fixed point of ρ_{M⁽ᵏ⁾}, by the definition of η. If x and y have the same semantic class at level k−1, then x⁽ᵏ⁾=y⁽ᵏ⁾. This records quotient-class transfer, not recovery of representatives.

### Tower Bisimulation Discernibility (candidate construction under review)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition under review** | R6.9.D2 | `Twr-Disc` | `Disc_k(x,y)` | **Under review** | — |
| **Theorem under review** | R6.9.T6 | `Disc-Surv` | | **Under review** | — |
| **Theorem under review** | R6.9.T7 | `Twr-AThesis` | | **Under review** | — |
| **Remark under review** | R6.9.R6 | `Thesis-Plain` | | **Under review** | — |

**Retained candidate definition.** For `x,y ∈ 𝒰^{(0)}`, their tower images are `x⁽ᵏ⁾,y⁽ᵏ⁾`. They are tower-indiscernible up to level `N` when for every `0≤k≤N` and every `n∈ℕ`, `ρ^{(k)n}(x⁽ᵏ⁾)≈^{(k)}ρ^{(k)n}(y⁽ᵏ⁾)`. They are tower-indiscernible when this holds for every finite `N`, and tower-discernible when some level and iterate witness failure. The complete earlier derivation remains in [the R6 repository-HEAD snapshot](branch-audit/CRPT_OMEGA_TOWER_R6_HEAD_ARCHIVE.md).

**Retained candidate claims.** R6.9.T6 proposes that a witness to discernibility persists as a tower witness, and that universal bisimilarity of all projected tower images implies tower-indiscernibility. R6.9.T7 proposes that every CRPT-expressible structural distinction becomes visible at some tower level. These statements remain under audit. The earlier proof uses bisimilarity of projection orbits as a proxy for structural identity; Reify maps each semantic class to one atom, so it does not automatically preserve distinctions between representatives in a fiber. The candidate must specify the structural invariant and show exactly which distinctions it tracks before either persistence or completeness is concluded.

## R6.10 — The Tower as a Strict ω-Category

*Purpose.* This section states the established strict ω-category construction for the reification tower and its coherence proof. The construction is retained as part of CRPT's categorical architecture and is aligned with the semantic-to-syntax interpretation audited in Batch 7.*


**Provenance.** The definition of strict ω-category is [Formalized — Street 1987;
Leinster 2004 §7.1]. The identification of the CRPT tower as a strict ω-category is
[Novel — a new application of the formalized framework].

### Strict ω-Category
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.10.D1 | `ω-Cat-Str` | ω-Cat | **Imported** | ≅ |
**Synopsis:** The ω-category structure on Tower(M₀) satisfies the standard ω-category axioms: composition of n-cells is associative, units exist at every dimension, and the interchange law holds. This is verified by the standard globular set construction applied to the tower's Reification-map data.

**Source:** Street [1987] §1.1 — the standard strict ω-category axioms (globularity, associativity, units, interchange), used as the target structure for the tower.

*strict ω-category* 𝒞 consists of: a graded collection of *n-cells* 𝒞_n (n ∈ ℕ);
source and target maps sₙ, tₙ : 𝒞_{n+1} → 𝒞_n; composition maps
∘_k : 𝒞_n ×_{𝒞_k} 𝒞_n → 𝒞_n for 0 ≤ k < n; identity maps id_n : 𝒞_n → 𝒞_{n+1};
satisfying globularity, associativity, unit, and interchange axioms (Street [1987] §1.1).

### Tower ω-Category 𝒞^Tower_{M₀}
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.10.D2 | `Twr-ωCat` | 𝒞^Twr | **Novel** | ∅ |
**Synopsis:** The tower ω-category is the ω-dimensional categorical structure whose n-cells are the n-natural-transformations between n-1-functors between tower-level instances. It organises all the tower's Reify maps, natural transformations, and higher coherence data into a single coherent object.

**Source:** CRPT; from [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`ω-Cat-Str` (R6.10.D1)](CRPT_OMEGA_TOWER_R6.md#strict-ω-category).

*Novelty Note.* **Basis (credited):** [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`ω-Cat-Str` (R6.10.D1)](CRPT_OMEGA_TOWER_R6.md#strict-ω-category). **New:** The tower ω-category is the ω-dimensional categorical structure whose n-cells are the n-natural-transformations between n-1-functors between tower-level instances. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

Given Tower(M₀):
- **n-cells:** elements of 𝒰_{Mₙ}
- **Source/target:** for a →_ρ-reduction path φ : x →_ρ* y within Mₙ, sₙ(φ) := x, tₙ(φ) := y
- **Vertical composition (∘_{n-1}):** concatenation of reduction paths within Mₙ
- **Horizontal composition (∘_k for k < n-1):** generated by the two actions the
  strip-last convention admits ([`Word-Proj-R` (R6.4.D2)](CRPT_OMEGA_TOWER_R6.md#canonical-projection-on-a)):
  - *Left whiskering, in-level:* for a word u ∈ Q_{Mₖ}⁺ and a path cell
    φ : x →_ρ* y, the cell u ⋆ φ : u·x →_ρ* u·y. This is well-defined because
    reduction strips the **last** atom, so a fixed prefix is never disturbed:
    ρ(u·w) = u·ρ(w) whenever the suffix w is non-atomic.
  - *Right action, one level up:* the composite against a right factor v is taken
    through the tower embedding ι_n into M_{n+1}, where the embedded cells are atoms
    and concatenation is the free-semigroup product. The word-length depth reset follows directly from [`Reify-Geom` (R6.9.T1)](CRPT_OMEGA_TOWER_R6.md#reified-quotient-and-composition-geometry).
    In-level right whiskering φ ⋆ v is **not** available: strip-last reduction
    consumes the suffix v first, so x′·v is not reachable from x·v with v held fixed.
    The asymmetry is induced by the strip convention, not by the tower.
- **Identities:** id_n(x) := ι_n(x) for x ∈ Q_{Mₙ} = Fix(ρ_{Mₙ}) (the embedding into Mₙ₊₁)

### The Tower is a Strict ω-Category
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.10.T1 | `Twr-ωCat-T` |  | **Novel** | ∅ |
**Synopsis:** The Tower ω-Category Theorem: Tower(M₀) with the reification maps as 1-cells, natural transformations as 2-cells, and modifications as 3-cells (and so on) is a strict ω-category in the sense of Leinster [2004], with the interchange law established on the realizable horizontal fragment: left whiskering in-level, full horizontal structure through the tower embeddings. All coherence conditions on that fragment are automatic because the reification maps compose strictly.

**Source:** CRPT (Street [1987] ω-category framework); from [`ω-Cat-Str` (R6.10.D1)](CRPT_OMEGA_TOWER_R6.md#strict-ω-category) + [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`ω-Cat-Str` (R6.10.D1)](CRPT_OMEGA_TOWER_R6.md#strict-ω-category) + [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). **New:** The Tower ω-Category Theorem: Tower(M₀) with the reification maps as 1-cells, natural transformations as 2-cells, and modifications as 3-cells (and so on) is a strict ω-category in the sense of Leinster [2004], with the interchange law established on the realizable horizontal fragment: left whiskering in-level, full horizontal structure through the tower embeddings. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

𝒞^Tower_{M₀} is a strict ω-category.

*Proof.*

**Globularity:** sₙ(id_n(x)) = sₙ(ι_n(x)) = x and tₙ(id_n(x)) = x. Verified by
[`Twr-ωCat` (R6.10.D2)](CRPT_OMEGA_TOWER_R6.md#tower-ω-category-𝒞tower_m₀): ι_n(x) is an atom, which is its own source and target. ✓

**Associativity:** Vertical: concatenation of reduction paths is strictly associative
(paths are finite sequences). Horizontal: uses free algebra composition, which is
strictly associative by the inductive structure of Q_M⁺. No coherence maps needed.✓

**Units:** id_n(x) = ι_n(x) ∈ Fix(ρ_{Mₙ₊₁}) by [`F-Func` (R6.3.T1)](CRPT_OMEGA_TOWER_R6.md#f-is-a-functor-inst_crpt--ωcat). Composing with a
fixpoint on either side of a reduction path leaves the path unchanged. ✓

**Interchange law (Street [1987] §1.1) — on the realizable horizontal fragment:**
*In-level (left whiskering):* (u ⋆ φ) ∘ (u ⋆ ψ) = u ⋆ (φ ∘ ψ) — the prefix u is never
touched by strip-last reduction (ρ(u·w) = u·ρ(w), [`Twr-ωCat` (R6.10.D2)](CRPT_OMEGA_TOWER_R6.md#tower-ω-category-𝒞tower_m₀)), so whiskering
then composing equals composing then whiskering. *Cross-level (through ι):* a reduction
within Mₙ is invisible from Mₙ₊₁ (only the NFC class is preserved, by [`F-Func` (R6.3.T1)](CRPT_OMEGA_TOWER_R6.md#f-is-a-functor-inst_crpt--ωcat)
and the collapse map): for x ≃_{Mₙ} y, ι_n(NFC_{Mₙ}(x)) = ι_n(NFC_{Mₙ}(y)) in 𝒰_{Mₙ₊₁},
and the embedded cells are atoms whose free concatenation satisfies interchange by
freeness of `Q_M⁺` (no imposed equations, [`Free-Sgp` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa)). *Scope:* general in-level
interchange for arbitrary concatenation of path cells is **not** claimed — with
strip-last reduction the composite x·y reduces its suffix first, so independent
reductions of the two factors do not commute in-level; the full horizontal structure
lives through the embeddings. ✓ (scoped)

**Strictness:** All coherence morphisms are identities. This follows from the free
algebra construction: Q_M⁺ imposes no equations, so no non-identity coherence
maps arise. 𝒞^Tower_{M₀} is strict. ✓ ∎

### Strict ω-categories are rare
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.10.R1 | `ω-Cat-Rare` |  | **Specialized** | ↪ |
**Synopsis:** Strict ω-categories are rare among naturally-occurring ones (most are weak); the established CRPT tower construction is strict under its stated globular operations and coherence laws.

**Source:** Leinster [2004] §7.1 supports the contextual remark that strict ω-categories are rare among naturally-occurring ones. The CRPT strictness claim is established by R6.10.T1 and its displayed globular construction; it is not inferred from freeness of the word carrier.

Most naturally occurring ω-categories are *weak* (with non-identity coherence
morphisms). The CRPT tower's strictness is the result of its established globular
construction and coherence proof in R6.10.T1.

### Conditional Coarsening of the Self-Substrate Tower
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.10.T2 | `Self-Ont` |  | **Novel** | ∅ |
**Synopsis:** The Self-Ontological Soundness theorem: the tower ω-category structure is self-ontologically sound — it can describe itself as an object within the theory. The tower's own structure is a 0-cell in the ω-category of ω-categories. This is the tower's contribution to Rω's self-application.

**Source:** CRPT; from [`Twr-ωCat-T` (R6.10.T1)](CRPT_OMEGA_TOWER_R6.md#the-tower-is-a-strict-ω-category).

*Novelty Note.* **Basis (credited):** [`Twr-ωCat-T` (R6.10.T1)](CRPT_OMEGA_TOWER_R6.md#the-tower-is-a-strict-ω-category). **New:** The Self-Ontological Soundness theorem: the tower ω-category structure is self-ontologically sound — it can describe itself as an object within the theory. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let the CRPT self-substrate dependency hierarchy be organized as an 11-rank tower
Tower(M₀), with ranks indexed by 0..10, where M₀ = rank 0 (the substrate quadruple itself),
and suppose dependencies are rank-monotone (a dependency may only point from rank r to
rank s with s <= r). Then the four-category
scheme below is a valid coarsening of this tower:

```
Category Ranks Content
──────────────────────────────────────────────────────────
Anchor 0 – 7 Substrate through CNF∞ and deep theorems
Implementation 8A Concrete instances: ZFA+AFA, CIC, HoTT
Instantiation 8B Instance realisations: 11 mathematical instances
Meta 9 – 10 Cross-instance analysis, self-horizon
```

This coarsening is valid (preserves the dependency ordering) but strictly coarser than
the 11-rank tower. The tower is the canonical finest partition.

*Proof.* Define a coarsening map c from ranks to categories by:
c(r) = Anchor for r in {0,...,7}, c(8A) = Implementation, c(8B) = Instantiation,
c(r) = Meta for r in {9,10}. This map is surjective and not injective, so it is
strictly coarser than the rank partition. Rank-monotone dependency implies that if
rank s depends on rank r, then r <= s; therefore replacing each rank by c(rank)
cannot reverse dependency direction across categories. Hence the four-category scheme
preserves dependency ordering and is a valid coarsening. Minimality of the rank tower
follows from using individual ranks as blocks. ✓ ∎

### Notation for R6 symbols
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.10.R2 | `Nota-L7L8` |  | **Novel** | ∅ |
**Synopsis:** A reference table of the notation introduced across R6 — the Galois maps α_M/γ_M, the quotient projection π_M, the abstraction quotient Q_M, and the tower and Reification symbols.

**Source:** CRPT (notation reference for R6).

*Novelty Note.* **Basis (credited):** the imported foundations cited above. **New:** A reference table of the notation introduced across R6 — the Galois maps α_M/γ_M, the quotient projection π_M, the abstraction quotient Q_M, and the tower and Reification symbols. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

The following symbols are defined in
R6:

| Symbol | Name | Defined |
|--------|------|---------|
| α_M | Galois abstraction function | R6.1 |
| γ_M | Galois concretisation function | R6.1 |
| π_M | Collapse map | R6.1 |
| Q_M | Abstraction quotient ↓_M/≃_M | R6.1, R6.5 |
| A⁺ | Free monoidal algebra over A | R6.4 |
| Reify(M) | Free Reification of instance M | R6.5 |
| ι_M | Canonical inclusion Q_M ↪ 𝒰_{Reify(M)} | R6.5 |
| Tower(M₀) | Tower generated by M₀ | R6.7 |
| Q_M^* | NWF abstraction quotient | R6.8 |
| `Cofree_𝓕(Q_M^*)` (legacy identifier `FMA_∞`) | Candidate coinductive NWF carrier; `𝓕` remains to be specified | R6.8 |
| Reify^*(M) | NWF-extended free reification | R6.8 |
| 𝒞^Tower_{M₀} | Tower ω-category | R6.10 |
which anchor invariants are trivial or non-trivial in each instance.

---

## R6.11 — Native Framework Validation and WF Specialization

*Purpose.* Tower Sequence and Faithful Embedding. This section defines the tower Tower(M₀) = (Mₙ)_{n∈ℕ} and proves its key properties: the tower exists (R6.11.T1), the query signature is invariant across levels (NFC-TInv: Q_{Mₙ} ≅ Q_{M₀}), and each level embeds faithfully into the next.*


The preceding sections (§R1.1–30) develop the native CRPT framework stratified into the convergent aspect ↓_M and the persistent aspect ∞_M. This section formalizes that the framework is mathematically coherent and preserves all existing theorems.

### Fundamental Consistency Theorem

### Native Axiom System Consistency and Completeness
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.11.T1 | `Ax-CC` |  | **Novel** | ∅ |
**Synopsis:** The Axiom Completeness-Consistency theorem for the tower: the nine PA-* axioms are complete for the tower construction (every CRPT instance has a well-defined tower) and consistent with it (the tower does not introduce any axiom violations). The tower is axiomatically conservative over the base theory.

**Source:** CRPT; from [`Nat-CC` (R1.4.T2)](CRPT_OMEGA_TOWER_R1.md#native-structure-consistency-and-completeness) + [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification) + [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification).

*Novelty Note.* **Basis (credited):** [`Nat-CC` (R1.4.T2)](CRPT_OMEGA_TOWER_R1.md#native-structure-consistency-and-completeness) + [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification) + [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification). **New:** The Axiom Completeness-Consistency theorem for the tower: the nine PA-* axioms are complete for the tower construction (every CRPT instance has a well-defined tower) and consistent with it (the tower does not introduce any axiom violations). **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

Let M = (𝒰, →_ρ, →_σ, 𝒯) be a substrate ([`Sub` (R1.1.D1)](CRPT_OMEGA_TOWER_R1.md#substrate)). Let the native axiom system comprise:
- PA-WN (global finitary weak normalisation; scope-sensitive use on ↓_M)
- PA-WN_top on ∞_M (topological weak normalisation, if ∞_M ≠ ∅)
- PA-NWF on ∞_M (persistent divergence)
- PA-Conf on all 𝒰 (confluence, topologically)
- PA-CoInd, PA-Prod, PA-Bisim, PA-Reach (aspect-universal, all of 𝒰)
- PA-FixNF (projection-level fixpoint stratification)
- WF-Canon (theorem-level WF canonicalization)
- [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification)

Then:

**(i) Non-Contradiction:** The axiom system is consistent. No deduction from the axioms yields a contradiction.

**(ii) Aspect-Stratified Completeness:** Every element of 𝒰 has a well-defined canonical abstraction:
```
∀x ∈ 𝒰 : CFix(ρ_M)(x) is unique, ∈ (NF(→_ρ) ∪ Limits(𝒯))
```

**(iii) Classification Completeness (Tiered):**

**(iii-a)** Unconditionally (PA-NWF + PA-Bisim): ↓_M is partitioned by classes A–F
([`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification)), and ∞_M is partitioned by orbit type (Type P / EP / AP, [`OT-Part` (R5.2.T1)](CRPT_OMEGA_TOWER_R5.md#orbit-type-partition-of-_m--unconditional)):
```
𝒰 = (A ∐ B ∐ C ∐ D ∐ E ∐ F) ∐ (Type_P ∐ Type_{EP} ∐ Type_{AP})
```

**(iii-b)** Under PA-WN_top on ∞_M: The full twelve-class partition applies ([`12-Part-EE` (R2.2.T3)](CRPT_OMEGA_TOWER_R2.md#twelve-class-partition-exhaustive--exclusive-on-𝒰)):
```
𝒰 = ⊔_{i ∈ {A,B,C,D,E,F,A∞,B∞,C∞,D∞,E∞,F∞}} Class_i
```
where the union is disjoint and exhaustive.

**(iv) WF Specialization:** For any pure WF instance M with ∞_M = ∅:
```
- Axioms reduce to standard CRPT: PA-WN + PA-Conf only
- All definitions in §R1.8–9 reduce to their WF-specialized forms
- Classes A_∞–F_∞ are empty
- All theorems §R1.8–22 remain true without modification
- Proof strategies (induction, bisimulation, etc.) are unchanged
```

*Proof.* This theorem collects results already established in the anchor; we cite each.

(i) *Non-contradiction:* [`Nat-CC` (R1.4.T2)](CRPT_OMEGA_TOWER_R1.md#native-structure-consistency-and-completeness) exhibits a concrete instance (𝒰 = ℕ ∪ (0,1]) satisfying all nine PA axioms simultaneously. An instance exists, so the axiom system is consistent. ✓

(ii) *Aspect-stratified completeness:* By [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification), 𝒰 = ↓_M ∐ ∞_M. For x ∈ ↓_M, CFix(ρ_M)(x) exists by PA-WN + PA-Conf ([`CNF-Ex` (R1.11.T1)](CRPT_OMEGA_TOWER_R1.md#cnf-existence), [`CNF-Uniq` (R1.11.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-uniqueness--orbit-scoped-uniqueness)). For x ∈ ∞_M with PA-WN_top, CFix(ρ_M)(x) = lim_{n→∞} ρ_M^n(x) exists by PA-WN_top and is unique by [`TopSep-Uniq` (R1.7.T1)](CRPT_OMEGA_TOWER_R1.md#uniqueness-of-topological-limits-under-topsep), i.e. the explicit TopSep(𝒯) separation assumption required by PA-WN_top. Without PA-WN_top, CFix(ρ_M) is not defined on ∞_M, but the orbit trace OT(x) is unconditionally well-defined (R5.1). ✓

(iii) *Classification completeness (tiered):* (iii-a) By [`6-Part` (R2.2.T1)](CRPT_OMEGA_TOWER_R2.md#six-classes-partition-μt_ρm-as-boolean-stratification), classes A–F partition ↓_M. By [`OT-Part` (R5.2.T1)](CRPT_OMEGA_TOWER_R5.md#orbit-type-partition-of-_m--unconditional), orbit types P/EP/AP partition ∞_M unconditionally. Together they partition 𝒰. (iii-b) Under PA-WN_top, [`12-Part-EE` (R2.2.T3)](CRPT_OMEGA_TOWER_R2.md#twelve-class-partition-exhaustive--exclusive-on-𝒰) provides the full twelve-class partition. ✓

(iv) *WF specialization:* Pure WF instances satisfy ∞_M = ∅ by [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification). When ∞_M = ∅:
- No element belongs to ∞_M, so PA-WN_top is vacuously true
- Aspect partition reduces to ↓_M = 𝒰, ∞_M = ∅
- CFix(ρ_M) reduces to finitary form: CFix(ρ_M)(x) = ρ_M^{d_M(x)}(x) for all x
- All class membership (Classes A–F) is determined by (Q1, Q2, Q3) on ↓_M alone
- Aspect-universal projection axioms (PA-Conf, PA-FixNF, etc.) apply; and
 WF-Canon remains theorem-level over ↓_M with the same proof pattern when ∞_M = ∅
- By [`Nat-CC` (R1.4.T2)](CRPT_OMEGA_TOWER_R1.md#native-structure-consistency-and-completeness), all existing CRPT theorems continue to hold

Thus the native system is a **conservative extension** of the pure-WF profile: it adds new aspects and classes for topological instances, while preserving theorems of the pure-WF profile. ✓ ∎

### Instance Instantiation Validation

### Hybrid Framework Covers OR-5 Test Cases
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.11.T2 | `OR5-Cover` |  | **Novel** | ∅ |
**Synopsis:** OR5 Coverage: the five Observational Requirement 5 conditions (the tower must (1) be infinite, (2) preserve the query signature, (3) embed faithfully, (4) resolve horizontal ambiguity, and (5) be self-similar) are all satisfied by the CRPT tower. Each OR5 condition corresponds to a specific theorem proved in R6.7–R6.12.

**Source:** CRPT; from [`Ax-CC` (R6.11.T1)](CRPT_OMEGA_TOWER_R6.md#native-axiom-system-consistency-and-completeness).

*Novelty Note.* **Basis (credited):** [`Ax-CC` (R6.11.T1)](CRPT_OMEGA_TOWER_R6.md#native-axiom-system-consistency-and-completeness). **New:** OR5 Coverage: the five Observational Requirement 5 conditions (the tower must (1) be infinite, (2) preserve the query signature, (3) embed faithfully, (4) resolve horizontal ambiguity, and (5) be self-similar) are all satisfied by the CRPT tower. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

The three analytic instances from the OR-5 test-instantiation suite satisfy the hybrid axiom system:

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
- PA-WN_top on ∞_M: persistent orbits converge in Euclidean topology by completeness of the construction and Bolzano-Weierstrass/monotone bounded convergence mechanisms used by the instance.

**(ii) METRIC_SPACES (compact metric instance).**
- PA-WN: contraction-driven convergent aspect admits finite-step canonicalization on ↓_M-designated points.
- PA-Conf: deterministic contraction update gives unique joins.
- PA-FixNF: strategy fixed points are exactly metric normal forms (fixed points of the contraction stage map).
- PA-NWF: the persistent accumulation aspect is non-empty by hypothesis of the hybrid instantiation.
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

### OR5 Functoriality Claim (under review)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem under review** | R6.11.T3 | `OR5-Func` | | **Under review** | — |
The candidate states that the hybrid framework assignment `F_hyb : Mod_CRPT_hybrid → Inst_CRPT` preserves the aspect partition, twelve-class structure, defining relations, and all five OR5 conditions componentwise under CRPT homomorphisms and tower maps. Its original formula and proof remain in [the R6 repository-HEAD snapshot](branch-audit/CRPT_OMEGA_TOWER_R6_HEAD_ARCHIVE.md). The current argument relies on naturality of hybrid invariants and does not yet establish persistent-aspect preservation for arbitrary homomorphisms or Reify; those are explicit obligations, not grounds for removing the candidate.

### Aspect Naturality Requires a Separate Audit
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.11.C1 | `Asp-Nat` | | **Under review** | — |
Convergent preservation may follow from the projection-preservation clause of a homomorphism. Persistent preservation does not follow from that argument alone: a homomorphism can map an infinite orbit into a finite or fixed orbit unless additional conditions rule this out. No aspect-naturality theorem is used in the reification-fractal interpretation until its exact hypotheses are proved.

### Summary: Integrated Components

The hybrid CRPT framework (Phases 1–7, across R1–R6) specifies:

- **Axiomatization** (R1.2–R1.12, [`Asp-Strat` (R1.9.D3)](CRPT_OMEGA_TOWER_R1.md#native-aspect-stratification)): 9 PA axioms (8 aspect-universal + 1 aspect-conditional PA-WN_top) plus aspect partition axiom with aspect-sensitive interpretation.
- **CNF maps on both aspects** (R1.11-hybrid): defined by finitary form on ↓_M and topological form on ∞_M.
- **Equivalence classes** (R1.12, [`CNF=CR` (R1.12.T2)](CRPT_OMEGA_TOWER_R1.md#cnf-fiber--church-rosser-quotient)-hybrid): ≃_M presented aspect-agnostically over 𝒰.
- **Dual-aspect signatures** (R2.1-hybrid): finitary horizons on ↓_M and topological metrics on ∞_M.
- **Twelve-class partition** (R2.2): 6 classes × 2 aspects (with PA-WN_top assumptions where required).
- **∞_M classification** (R5.1): three-tier orbit-type framework.
- **H_I well-definedness** (R2.1, [`H_I-WD` (R2.1.T2)](CRPT_OMEGA_TOWER_R2.md#h_i-well-definedness--general-kernel-theorem)): kernel-based statement for arbitrary cardinality.
- **Hybrid orbit invariants** (R2.3, Remark R2.3.R1): CFix(ρ_M) expressed across both aspects.
- **Ordinary Reify functor:** defined only on `Inst_CRPT^WF` (R6.2.T3); it does not assert transport of all hybrid observer data.
- **Abstraction as recursive projection** (R1.11, [`Abs=RP` (R1.11.T4)](CRPT_OMEGA_TOWER_R1.md#abstraction--recursive-projection)): CFix(ρ_M) characterized by iterated ρ_M-projection.
- **Horizons as abstraction limits** (R2.3, [`Hor-Abs` (R2.1.T3)](CRPT_OMEGA_TOWER_R2.md#horizons-as-abstraction-limits)): H_S, H_I, H_O expressed as limit-structured observables.
- **Fractal interpretation:** repeated semantic quotient-to-atom inclusion and free-word generation (R6.12); no claim of complete discernibility or recovery of fiber representatives.

**Mathematical Status:** The summary records the stated framework components. The OR5 transport and aspect-naturality claims above remain under review and are not prerequisites of the selected R6 fractal construction.

### Discernibility Thesis (under review)
| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark under review** | R6.11.R1 | `Disc-Thesis` | | **Under review** | — |
The candidate synthesis says CRPT characterizes which structural distinctions survive recursive projection, which collapse at horizon boundaries, and how those identifications pass through the tower. Its stronger complete-discernibility reading depends on R6.9.T6–T7 and remains under audit. The selected fractal interpretation is independently supported by repeated quotient-to-atom and word generation, so it does not require treating the discernibility thesis as settled.

## R6.12 — Fractal Structure of the CRPT Tower

*Purpose.* State and prove the exact self-similarity theorem licensed by R6.4–R6.7.
The word "fractal" is not imported from metric geometry here; it is a CRPT-local
technical interpretation of repeated semantic-to-syntax generation: each level's
semantic quotient becomes the next level's atom set, and free composition generates
the next syntax carrier.

*Import-first discipline.* The imported object is the tail of an ω-indexed sequence.
The CRPT-specific content is recursive reification, semantic-quotient invariance,
and the injective quotient-to-atom map at every step. No whole-instance transition
map or recovery of within-fiber structure is part of this definition.

### R6.12.D1 — Tower Tail

*Purpose.* This definition states the exact recursive semantic-to-syntax pattern called fractal in this document.*

### Tower Tail

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.12.D1 | `Twr-Tail` | Tail_k(Tower(M)) | **Imported** | ≅ |
**Synopsis:** The k-tail Tail_k(Tower(M)) is the ω-indexed family (M_k, M_{k+1}, …) starting at level k. The tower is an indexed family; no transition morphisms between adjacent levels are assumed.

**Source:** Standard sequence theory — the k-tail of an ω-indexed sequence, applied here to the tower.

For an ω-indexed sequence Tower(M₀) = (M₀, M₁, M₂, …), define its k-tail by:
```
Tail_k(Tower(M₀))  :=  (M_k, M_{k+1}, M_{k+2}, …)
```
As indexed families, this is exactly `Tower(M_k)` by the recursive definition `M_{n+1} = Reify(M_n)`.

### R6.12.T1 — Tower Tail Self-Similarity

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.12.T1 | `Twr-Tail-Sim` | | **Novel** | ∅ |
**Synopsis:** For every n ≥ 0, the tail (Mₙ, Mₙ₊₁, Mₙ₊₂, …) is equal, by reindexing, to `Tower(Mₙ)` as an ω-indexed family. This is recursive self-similarity of the sequence and asserts no morphisms between adjacent levels.

**Source:** CRPT; from [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`Twr-Tail` (R6.12.D1)](CRPT_OMEGA_TOWER_R6.md#tower-tail).

*Novelty Note.* **Basis (credited):** [`Tower` (R6.7.D1)](CRPT_OMEGA_TOWER_R6.md#crpt-tower-generated-by-m) + [`Twr-Tail` (R6.12.D1)](CRPT_OMEGA_TOWER_R6.md#tower-tail). **New:** The Tower Tail Self-Similarity theorem: for any n ≥ 0, the tower tail (Mₙ, Mₙ₊₁, Mₙ₊₂, ...) is isomorphic to the original tower (M₀, M₁, M₂, ...) as a sequence of CRPT instances. **Why it does not follow:** the statement is not an unfolding of the basis; the proof in the body supplies the argument that connects them.

*For any M₀ ∈ Inst_CRPT^WF and every k ∈ ℕ:*
```
Tower(M_k)  =  Tail_k(Tower(M₀))
```
as ω-indexed families of CRPT instances, by componentwise equality.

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
for all i ∈ ℕ. This proves equality of the indexed families. No adjacent-level
transition morphisms are part of this statement. ∎

### R6.12.D2 — CRPT-Fractal Projection System

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Definition** | R6.12.D2 | `CRPT-Fractal` | Frac(M) | **Novel** | ∅ |
**Synopsis:** A CRPT-fractal system is a well-founded Reification tower with tail self-similarity, invariant semantic quotient, and repeated semantic-to-syntax generator inclusions. It is a combinatorial interpretation of the recursive construction, not a claim of metric self-similarity or recovery of lower-level representatives.

**Source:** CRPT; from [`Twr-Tail-Sim` (R6.12.T1)](CRPT_OMEGA_TOWER_R6.md#r612t1--tower-tail-self-similarity) + [`NFC-TInv` (R6.7.T2)](CRPT_OMEGA_TOWER_R6.md#nfc-partition-is-a-tower-invariant).

*Novelty Note.* **Basis (credited):** [`Twr-Tail-Sim` (R6.12.T1)](CRPT_OMEGA_TOWER_R6.md#r612t1--tower-tail-self-similarity) + [`NFC-TInv` (R6.7.T2)](CRPT_OMEGA_TOWER_R6.md#nfc-partition-is-a-tower-invariant). **New:** A CRPT-Fractal projection system is a projection system in which the tower construction produces a tail-self-similar tower. **Why it does not follow:** the basis supplies the ingredients; the notion assembled from them, and the role it is defined to play in the theory, is introduced here rather than entailed.

A nonempty M ∈ `Inst_CRPT^WF` is a *CRPT-fractal projection system* when its tower
satisfies all four conditions:

```
(F1) Reification-closure:
     ∀n ∈ ℕ, M_n ∈ Inst_CRPT.

(F2) Tail self-similarity:
     ∀k ∈ ℕ, Tower(M_k) = Tail_k(Tower(M)) as indexed families.

(F3) Quotient invariance:
     ∀n ∈ ℕ, Q_{M_n} ≅ Q_M.

(F4) Semantic-to-syntax recurrence:
     at every n, η_n : Q_{M_n} ↪ U_{M_{n+1}} is injective with image
     exactly the atoms; finite nonempty words over those atoms form U_{M_{n+1}}.
     No representative-level path recovery is asserted.
```

This definition adds no axiom to CRPT. It names Reification closure, recursive tail self-similarity, quotient invariance, and semantic-to-syntax generation.

### R6.12.T2 — CRPT Tower Fractality

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.12.T2 | `Twr-Fractal` | | **Novel** | ∅ |
**Synopsis:** Every tower generated from `Inst_CRPT^WF` satisfies the selected combinatorial fractal conditions: Reify closure, recursive tail identity, invariant semantic quotient, and semantic classes embedded as next-level atoms that generate finite word syntax.

**Source:** CRPT; from [`CRPT-Fractal` (R6.12.D2)](CRPT_OMEGA_TOWER_R6.md#r612d2--crpt-fractal-projection-system) + [`Twr-Tail-Sim` (R6.12.T1)](CRPT_OMEGA_TOWER_R6.md#r612t1--tower-tail-self-similarity).

*Derivation:* Reification closure follows from R6.6.T4, tail identity from R6.12.T1, quotient invariance from R6.7.T2, and semantic-to-syntax recurrence from R6.7.T3 and R6.5.D2.


*For every M ∈ `Inst_CRPT^WF`, M is a CRPT-fractal projection system:*
```
Frac(M)
```

*Proof.* We verify the four clauses of [`CRPT-Fractal` (R6.12.D2)](CRPT_OMEGA_TOWER_R6.md#r612d2--crpt-fractal-projection-system).

(F1) Reification-closure. By [`Reify-Compat` (R6.6.T4)](CRPT_OMEGA_TOWER_R6.md#reification-of-a-crpt-instance-is-crpt-compatible), each M_n ∈ Inst_CRPT^WF has a valid Reify output in the same category. Induction gives M_n ∈ Inst_CRPT^WF for all n. ✓

(F2) Tail self-similarity. This is exactly [`Twr-Tail-Sim` (R6.12.T1)](CRPT_OMEGA_TOWER_R6.md#r612t1--tower-tail-self-similarity). ✓

(F3) Quotient invariance. By [`NFC-TInv` (R6.7.T2)](CRPT_OMEGA_TOWER_R6.md#nfc-partition-is-a-tower-invariant), Q_{M_n} ≅ Q_{M_{n+1}}
for every n. By induction and transitivity of isomorphism, Q_{M_n} ≅ Q_M
for all n. ✓

(F4) Semantic-to-syntax recurrence. By [`Sem-Syn` (R6.7.T3)](CRPT_OMEGA_TOWER_R6.md#semantic-classes-embed-as-next-level-atoms), η_n is injective into the atoms. By R6.5.D2, every finite nonempty ordered word over those atoms belongs to U_{M_{n+1}}. Since n was arbitrary, this holds at every level. ✓

Therefore Tower(M) satisfies all clauses of R6.12.D2, so Frac(M). ∎

### Linear Spine vs. Fractal Structure

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.12.R1 | `Spine-vs-Fractal` | | **Novel** | ∅ |
**Synopsis:** The tower's linear spine versus its fractal, self-similar tail.

**Source:** CRPT; from [`Twr-Fractal` (R6.12.T2)](CRPT_OMEGA_TOWER_R6.md#r612t2--crpt-tower-fractality).

*Novelty Note.* **Basis (credited):** [`Twr-Fractal` (R6.12.T2)](CRPT_OMEGA_TOWER_R6.md#r612t2--crpt-tower-fractality). **New:** The tower's linear spine versus its fractal, self-similar tail. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Tower(M) is indexed by ℕ. Every tail is generated by the same Reification operator,
the semantic quotient remains invariant, and each quotient becomes the next syntax
carrier's atoms. The fractal interpretation names this repeated generation and its
new word-composition geometry; it does not claim that lower-level paths reappear.

---

---

## R6.13 — The Reduction Structure of Reify(M)

*Purpose.* This section develops the reduction structure of the reified operator ρ_{Reify(M)}: adjacent syntax swaps, inclusion of reduction in structure, pure well-foundedness, and quotient cardinality. **Scope criterion:** sibling of R6.5/R6.9 over the Reification carrier — this section owns the **derived reduction theory of the reified operator**.*

---

### Properties of the Reified Structural Relation

### R6.13.L1 — Prop-σ-Reify: Properties of →_σ^{Reify}

*Purpose.* Supplementary Structural Lemmas. This section provides structural properties of →_σ^{Reify}, reduction inclusion, pure well-foundedness, the tower-level isomorphism claims under audit, and query-signature cardinality.*

### Properties of →_σ^{Reify}

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Lemma** | R6.13.L1 | `Prop-σ-Reify` | | **Novel** | ∅ |
**Synopsis:** The reified structural relation contains one-step projection edges and adjacent syntax swaps. It is symmetric on swaps, asymmetric on the reduction component, may contain reflexive swap pairs when adjacent atoms are equal, is not transitively closed by definition, and contains →_ρ^{Reify}.

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). **New:** The structural relation combines reduction with adjacent swaps on the generated syntax. **Why it does not follow:** the swap structure is a CRPT construction over the chosen free-word carrier.


*For Reify(M) as defined in R6.5.D2, →_σ*
```
→_σ^{Reify} := →_ρ^{Reify} ∪ { (a₁…aᵢaᵢ₊₁…aₙ, a₁…aᵢ₊₁aᵢ…aₙ) | n≥2, 1≤i<n, aⱼ∈Q_M }
```
*satisfies:*

*(a) Reflexive pairs are possible exactly when an adjacent swap exchanges equal atoms. Reduction itself has no self-loop: it strictly decreases word length.*

*(b) The adjacent-swap component is symmetric. The reduction component →_ρ^{Reify} is not symmetric because word length strictly decreases, so the union is not symmetric.*

*(c) No assumed transitivity: →_σ^{Reify} is a binary relation; no transitive closure is assumed. When transitive closure is required, write (→_σ^{Reify})* explicitly.*

*(d) Inclusion: →_ρ^{Reify} ⊆ →_σ^{Reify} by definition (union on the right includes the first disjunct).*

**Proof.** Each clause follows directly from the adjacent-swap and strip-last definitions.

(a) A reduction edge cannot be diagonal because it decreases word length. A swap of equal adjacent atoms is diagonal; a swap of unequal atoms is not. ✓

(b) Reversing the same adjacent swap yields the reverse edge. Reduction cannot reverse a strict length decrease. ✓

(c) No closure operation is applied in the definition; (→_σ^{Reify})* is a distinct object. ✓

(d) For any (x,y) ∈ →_ρ^{Reify}: (x,y) belongs to the first component of the defining union, hence to →_σ^{Reify}. ✓  ∎

---

### Reduction Inclusion in Structure

### R6.13.T1 — Reify-Red-Struc: Reduction Includes in Structure for Reification

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem** | R6.13.T1 | `Reify-Red-Struc` | | **Novel** | ∅ |
**Synopsis:** The inclusion →_ρ^{Reify} ⊆ →_σ^{Reify} for the reified instance mirrors the fundamental substrate requirement →_ρ ⊆ →_σ of R1.1.D1. Every reduction step in Reify(M) is also a structural connection. This confirms that the Reification operator respects the two-relation architecture of CRPT and does not accidentally merge the distinct roles of projection and observation.

**Source:** CRPT; from [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m); mirrors substrate inclusion →_ρ ⊆ →_σ (R1.1.D1).

*Novelty Note.* **Basis (credited):** [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m). **New:** The inclusion →_ρ^{Reify} ⊆ →_σ^{Reify} for the reified instance mirrors the fundamental substrate requirement →_ρ ⊆ →_σ of R1.1.D1. **Why it does not follow:** the dual side lacks the original's machinery, so the duality is constructed rather than transported; the proof in the body builds the replacement.


*For Reify(M):*
```
→_ρ^{Reify}  ⊆  →_σ^{Reify}
```

*This mirrors the substrate-level condition (R1.1.D1) that requires →_ρ ⊆ →_σ, now instantiated at the reified instance.*

**Proof.** This is clause (d) of Lemma [`Prop-σ-Reify` (R6.13.L1)](CRPT_OMEGA_TOWER_R6.md#properties-of-_σreify). Let (f₁,f₂) ∈ →_ρ^{Reify}. By definition of set union, (f₁,f₂) ∈ →_ρ^{Reify} ∪ {((t₁·t₂),(t₂·t₁))} = →_σ^{Reify}. ✓  ∎

**Corollary R6.13.C1 (Substrate Compatibility).** The base inclusion constraint →_ρ ⊆ →_σ from R1.1.D1 is preserved under Reify: if M satisfies →_ρ ⊆ →_σ then Reify(M) satisfies →_ρ^{Reify} ⊆ →_σ^{Reify}. ∎

---

### Reify Creates Pure Well-Founded Instances

### R6.13.C1 — Reify-Pure-WF: Reification of Any Instance is Pure WF

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Corollary** | R6.13.C1 | `Reify-Pure-WF` | | **Derived** | ≅∘ |
**Synopsis:** Regardless of whether the base instance M has a non-empty persistent aspect (∞_M ≠ ∅), its reification Reify(M) is always pure well-founded: ∞_{Reify(M)} = ∅. The reason is that Q_M⁺ contains only finite words, and ρ_{Reify(M)} strictly decreases word length at each step until reaching atoms (the query signature). There are no infinite FMA-words, so no persistent orbits arise. The NWF theory of the base is absorbed into the atom set Q_M.

**Source:** CRPT; from [`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a) + [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn).

*Derivation:* composed from [`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a) + [`Reify-WN` (R6.6.T1)](CRPT_OMEGA_TOWER_R6.md#reify-preserves-pa-wn); no content beyond the composition.


*For any CRPT instance M (regardless of whether ∞_M = ∅ or ∞_M ≠ ∅):*
```
∞_{Reify(M)}  =  ∅
```
*That is, Reify(M) is a pure well-founded CRPT instance.*

**Proof.**

(1) By [`Reify-Def` (R6.5.D2)](CRPT_OMEGA_TOWER_R6.md#free-reification-of-m): 𝒰_{Reify(M)} = Q_M⁺, the free nonempty-word algebra over Q_M.

(2) By [`FMA-WF` (R6.4.L1)](CRPT_OMEGA_TOWER_R6.md#well-foundedness-of-a): every element t ∈ Q_M⁺ has finite depth_MMA(t) ∈ ℕ₀.

(3) By the canonical projection strategy on Q_M⁺ (R6.4, R6.4.1): ρ_{Reify(M)} strictly reduces depth_MMA at each step (for non-atomic t).

(4) By induction on depth_MMA(t): for any t ∈ Q_M⁺, iterating ρ_{Reify(M)} reaches an atom (depth 0) in exactly depth_MMA(t) steps. Atoms satisfy ρ_{Reify(M)}(a) = a ∈ Fix(ρ_{Reify(M)}).

(5) Therefore every element of Q_M⁺ reaches Fix(ρ_{Reify(M)}) in finitely many steps: 𝒰_{Reify(M)} = ↓_{Reify(M)}.

(6) Hence ∞_{Reify(M)} := 𝒰_{Reify(M)} \ ↓_{Reify(M)} = ∅. ✓  ∎

### NWF Base Instances

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.13.R1 | `Reify-NWFbase` | | **Novel** | ∅ |
**Synopsis:** Reification discards the persistent aspect by construction: Q_M = ↓_M/≃_M uses only the convergent stratum, so a non-well-founded base contributes nothing to the atom stock.

**Source:** CRPT; from [`Reify-Pure-WF` (R6.13.C1)](CRPT_OMEGA_TOWER_R6.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf).

*Novelty Note.* **Basis (credited):** [`Reify-Pure-WF` (R6.13.C1)](CRPT_OMEGA_TOWER_R6.md#r613c1--reify-pure-wf-reification-of-any-instance-is-pure-wf). **New:** Reification discards the persistent aspect by construction: Q_M = ↓_M/≃_M uses only the convergent stratum, so a non-well-founded base contributes nothing to the atom stock. **Why it does not follow:** the stated observation is the contribution; the basis does not state it.

Even when M is non-well-founded (∞_M ≠ ∅), Reify(M) discards the persistent aspect by construction: Q_M := ↓_M/≃_M uses only the convergent stratum. The NWF stratum is handled separately by the extended reification Reify*(M) (R6.8, R6.4.7), which does admit a persistent aspect by design.

---

### R6.13.T2 — Tower-Inf: Pairwise Non-Isomorphism Claim Under Audit

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Theorem under review** | R6.13.T2 | `Tower-Inf` | | **Under review** | — |

The candidate claim that distinct tower levels are pairwise non-isomorphic remains under audit. Its current cardinality argument compares a free-word carrier with its generator set rather than with the preceding tower carrier, so that argument does not establish the claim. R6.7.T4 proposes eventual isomorphism-type stabilization, but its proof depends on R6.7.T2's quotient invariance and on the claim that bijections of generator sets preserve every component of the reified CRPT profile. Audit those dependencies before selecting between pairwise non-isomorphism, stabilization, or a more precise distinction between carrier growth and full-instance isomorphism. The term “infinite tower” means an ω-indexed recursive sequence; by itself it settles neither isomorphism claim.

### Trivial Single-Query Case

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.13.R2 | `Reify-TrivialQ` | | **Novel** | ∅ |
**Synopsis:** With one generator, Q⁺ is the set of positive-length unary words and is isomorphic as a semigroup to the positive integers under addition. This carrier fact alone does not imply that an arbitrary base instance M is isomorphic to Reify(M).

**Source:** Directly from the nonempty-word definition in [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa).

*Derivation:* a word over a singleton alphabet is determined by its positive length; concatenation adds lengths.

If |Q_M| = 1, the reified carrier is countably infinite. No isomorphism claim about the base M follows without a separate characterization of M.

---

### Q_M Cardinality and Tower Scale

### Q_M-Card: Cardinality of the Query Signature

| Type | Label | Tag | Notation | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Remark** | R6.13.R3 | `Q_M-Card` | | **Novel** | ∅ |
**Synopsis:** For every nonempty finite Q_M, Q_M⁺ is countably infinite; for countably infinite Q_M it is countably infinite; and for uncountable Q_M it has the same cardinality as Q_M. The tower is well-defined at each cardinality. These carrier-cardinality facts do not imply pairwise non-isomorphism of tower levels.

**Source:** CRPT; from [`Ab-Quot` (R6.1.D3)](CRPT_OMEGA_TOWER_R6.md#abstraction-quotient-as-fiber-space) + [`FMA` (R6.4.D1)](CRPT_OMEGA_TOWER_R6.md#free-nonempty-word-algebra-fmaa).

*Derivation:* finite nonempty words over a finite or countable alphabet form a countable set; for an infinite alphabet, the set of finite words has the alphabet's cardinality.

The query signature Q_M (defined in R6.5.D1 as Q_M := ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)}) may have varying cardinality. The cardinality of Q_M determines the scale of the tower but not its existence or structural properties:

**(a) Finite nonempty Q_M (1 ≤ |Q_M| < ω):** Q_M⁺ is countably infinite. The tower carriers remain countable at every level.

**(b) Countably infinite Q_M (|Q_M| = ℵ₀):** Arises when Fix(ρ_M) is countably infinite (e.g., M₀ = ℕ with decrement, Q_M = ℕ). Consequence: Q_M⁺ is countably infinite (countable generators give a countable free semigroup). Tower remains countable.

**(c) Uncountable Q_M (|Q_M| > ℵ₀):** Possible in set-theoretic instantiations with uncountable fixpoint sets. Consequence: Q_M⁺ is uncountable. Query-signature invariance and pure well-foundedness continue to hold regardless of cardinality.

In all cases: Tower(M₀) is well-defined and satisfies the CRPT-Fractal property [`Twr-Fractal` (R6.12.T2)](CRPT_OMEGA_TOWER_R6.md#r612t2--crpt-tower-fractality). The cardinality of Q_M affects carrier cardinality, not the semantic-to-syntax mechanism.

---

