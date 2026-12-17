# RF Port — Comprehensive Audit Report v2

*Incorporates findings from internal audit (v1) and external review assessment.*
*For each external finding: confirmed, partially confirmed, or contested.*

---

## On the External Review

The external review is a substantive and largely accurate assessment of the
pre-port CRPT architecture. Four of its six technical findings are confirmed
and incorporated below as new issues. One finding is confirmed but milder
than stated. One finding is contested on RF-port-specific grounds.

**Contested finding — R0 as "genuinely prior":**
The external review verdict: "R0 is a solid universal template; CRPT's
instantiation is faithful and you consistently respect the 'instance theorem'
framing."

This cannot be applied to the RF port. The RF port established, per
Conventions §5.2 and MAJOR-2/MAJOR-3 in this audit, that:
(a) R0's "genuinely prior" status was never proved — it was asserted;
(b) The meta-foundation framing ("precedes and grounds") was eliminated;
(c) "Instance theorem framing" and "instance" terminology were replaced
    throughout with "projection system."

The external review assessed the pre-port framing. Endorsing R0 as
"genuinely prior" in the RF port would reinstate MAJOR-3. The correct
RF-port framing: R0 content is motivating preamble for the Substrate
definition, not a proved foundational prior.

**Confirmed findings (new issues added below as NEW-1 through NEW-4):**
- Φ_LA under-specification (NEW-1)
- AOI Master Theorem uniqueness/minimality under-proved (NEW-2)
- AP-Irred proves wrong claim (NEW-3)
- Sig-Dep synopsis overstates minimality (NEW-4, updates MIN-3 in v1)

**Partially confirmed:**
- A-Iso categorical status: the external review says it is "only gestured at
  in synopsis, not fully proved." In fact A-Iso IS formally defined (Alg.2.D3),
  Iso-Sat (Alg.2.T7) proves its relationship to PS-Emb, and Iso-Dual
  (Alg.2.T8) proves its aspect duality. The remaining gap is the categorical
  structure (is it a subcategory of ProjSys? what are its morphisms?). This is
  narrower than described. Added as NEW-5.

**Consistent with v1:**
- Functorial language must stay in ProjSys_≃ (confirmed, already in v1 CRIT
  context and SIG-2)
- Tower-of-towers truncated in Loop (confirmed, already in v1 SIG context)
- External verdict "None of these gaps break the framework" — consistent with
  v1 conclusion that all identified issues are correctible.

---

## Summary Table

| ID | Severity | Source | Issue | Status |
| :--- | :--- | :--- | :--- | :--- |
| CRIT-1 | Critical | v1 | Geo.14.D2: H_I wrong; {A,D,E} wrong; ρ extracts last not first atom | Open |
| CRIT-2 | Critical | v1 | Hor.4.T1: P-F emptiness proof invalid | Open |
| MAJOR-1 | Major | v1 | Sub.1 label collision between RF_Substrate and RF_Kernel | Open |
| MAJOR-2 | Major | v1 | R0 formal status contradicts Conventions §5.2 | Open |
| MAJOR-3 | Major | v1 | Residual "precedes and grounds" meta-foundation in RF_Substrate line 21 | Open |
| SIG-1 | Significant | v1 | "Fractal spine" undefined RF terminology in Loop.10.R1 | Open |
| SIG-2 | Significant | v1 | Loop.10.C1: finite 8-term sequence ≠ infinite ω-presentation | Open |
| SIG-3 | Significant | v1 | Loop.10.D1: d_L values stated as fact, not conjecture | Open |
| SIG-4 | Significant | v1 | Sub.1.D1 misclassified as Class E; should be Class D | Open |
| NEW-1 | Significant | External | Φ_LA too weak for model-theoretic ambitions implied | Open |
| NEW-2 | Significant | External | AOI Master Theorem: uniqueness and minimality not proved | Open |
| NEW-3 | Significant | External | AP-Irred (Pers.2.T3): proves finite-impossibility, not first-order irreducibility | Open |
| NEW-4 | Minor | External | Sig-Dep synopsis overstates minimality vs theorem statement | Open |
| NEW-5 | Minor | External | A-Iso categorical status (subcategory?) not established | Open |
| MIN-1 | Minor | v1 | Observer triple on Collapse(M) not defined | Open |
| MIN-2 | Minor | v1 | F1-F4 fractal clauses not connected to Geo.14 observer inheritance | Open |
| MIN-3 | Minor | v1 | "fractal invariant" used informally without Geo.12.D2 reference | Open |
| MIN-4 | Minor | v1 | FMA: "free monoidal algebra" vs "free monoid" terminology | Open |

---

## CRITICAL — Mathematical Errors

---

### CRIT-1: Geo.14.D2 — H_I horizon classifier wrong; ρ_{Reify(M)} extracts last not first atom; horizon signature is {A,B,E} not {A,D,E}

**Location:** RF_Geometry.md, Geo.14.D1 (ρ definition) and Geo.14.D2
(H_I claim, class table, horizon signature). Also Geo.14.C1, Geo.14.R1.

**Error 1 — ρ_{Reify(M)} definition:**
Geo.14.D1 states: ρ_{Reify(M)}([a₁]·[a₂]·…·[aₙ]) := [a₁] (first atom).
But left-stripping removes the FIRST atom at each step:
  a₁·a₂·…·aₙ →_ρ a₂·…·aₙ →_ρ … →_ρ aₙ
The fixpoint reached by iterating is the LAST atom aₙ, not the first.
Therefore ρ_{Reify(M)}(a₁·a₂·…·aₙ) = aₙ.

**Error 2 — H_I claim:**
The claim "H_I(t) = 1 iff depth(t) ≥ 2" is wrong. The actual H_I definition
(Hor.1.D2): H_I(x) = ⊤ iff H_S(x) = ⊤ AND |ker(ρ_M, ρ_M(x)) / ≡_{sig_M}| = 1.

For Reify(M) with corrected ρ_{Reify(M)}(t) = aₙ (last atom):
ker(ρ_{Reify(M)}, aₙ) = {t ∈ FMA(Q_M) : last atom of t is aₙ}
  = {aₙ} ∪ {b₁·…·bₖ·aₙ for any bᵢ, k ≥ 1}

This kernel contains aₙ (depth 1, orbit length 1) and b·aₙ (depth 2,
orbit length 2) and b·c·aₙ (depth 3, orbit length 3), etc. Elements at
different depths have different orbit lengths and thus different orbit
signatures. Therefore |ker / ≡_{sig_M}| > 1 for any depth-2+ term
whose kernel contains elements of multiple depths.

H_I(b·aₙ) = ⊥ in the generic case, because aₙ ∈ ker(ρ_{Reify(M)}, aₙ)
has orbit signature (A) while b·aₙ has orbit signature (class(b·aₙ), A)
— different signatures, breaking kernel uniformity.

**Error 3 — Class table and horizon signature:**
The claim "Classes B, C, F are empty in Reify(M)" is wrong. Class B
(H_S=1, H_I=0, H_O=0) is the GENERIC class for depth-2 terms, not empty.

Correct class table for Reify(M) in the generic case (|Q_M| ≥ 2):
| depth(t) | H_S | H_I | H_O | Class |
| 1 (atomic) | 0 | 0 | 0 | A |
| 2 | 1 | 0 | 0 | B |
| ≥ 3 | 1 | 0 | 1 | E |

Correct horizon signature: {A, B, E}, not {A, D, E}.
(Class D requires H_I=1; H_I=1 for depth-2 terms requires the kernel to
be sig_M-uniform, which fails when the kernel spans multiple depths.)

**Argument that was wrong:**
"Commutativity forces H_I = 1 because H_S = 1 forces H_I = 1" — wrong.
Commutativity changes atom ordering; ρ_{Reify(M)} extracts the last atom.
Two permutations have different last atoms in the generic case, so they
have different ρ values and are NOT ≃_{Reify(M)}-equivalent. Commutativity
does not create ≃-equivalences between terms with distinct last atoms.

**Downstream corrections needed:**
- Geo.14.D1: ρ_{Reify(M)} extracts last atom (aₙ), not first.
- Geo.14.D2: H_I table: class B for depth-2, class E for depth-3+.
- Geo.14.T2 OT-2: rephrase to use depth-based invariance (correct) without
  the H_I=D claim (incorrect).
- Geo.14.C1 and Geo.14.R1: update "{A, D, E}" to "{A, B, E}" throughout.

---

### CRIT-2: Hor.4.T1 — P-F emptiness proof is invalid

**Location:** RF_Horizon.md, Hor.4.T1, P-F emptiness proof.

**The invalid argument:**
"An aperiodic orbit cannot be a simple cycle (the orbit never closes).
Therefore H_S^∞ = 0 is impossible for aperiodic orbits — every aperiodic
orbit has structural ramification (the non-closing transient)."

Non-closure (aperiodicity, H_O^∞=1) does NOT imply branching (H_S^∞=1).
A counterexample: x₀ →_σ x₁ →_σ x₂ →_σ … where each xₙ has exactly one
→_σ successor in the orbit. This orbit is aperiodic (never returns) and
unbranched (no element has multiple →_σ successors within the orbit).
Such orbits are realizable in projection systems with deterministic
→_σ restricted to the orbit. Class P-F is realizable.

**P-G emptiness status (separately valid):**
The P-G argument (H_O^∞=1 implies H_I^∞=0) is separately valid. If
ρ_M^m(x) ≃_M ρ_M^n(x) for m≠n, then by PA-Bisim and CPer-Exist the orbit
is eventually periodic, contradicting aperiodicity. P-G remains provably empty.

**Recommended correction:**
Either:
(a) Add a sufficient condition that closes P-F: e.g. PA-σBranch ("every
    non-fixpoint persistent element has multiple →_σ successors in its
    orbit"), stated explicitly as an additional assumption not in the
    standard PA-* kernel; or
(b) Correct Hor.4.T1 to: the persistent partition has at most six non-empty
    classes under the standard PA-* kernel (P-F may be non-empty); exactly
    five when the σ-branching condition holds.
Update Hor.4.T2 (Full-WF-NWF-Dual) accordingly: at most twelve classes.

---

## MAJOR — Structural Errors

---

### MAJOR-1: Label collision — Sub.1 in RF_Substrate.md and RF_Kernel.md

**Location:** Both files, sections 1+.

**Collision:**
RF_Substrate.md Sub.1.D1 = abstract Projection System Π = (𝒰, π, →_σ) [R0]
RF_Kernel.md Sub.1.D1 = CRPT Substrate (𝒰, →_ρ, →_σ, 𝒯) [R1.1]
Both Sub.1.D2, Sub.1.D3, Sub.1.R1, Sub.1.T1 also collide.

**Root cause:** Transformation script mapped both R0→Sub and R1.sect1→Sub,
assigning the same label prefix to different constructs.

**Recommended correction:**
Assign R0 constructs the prefix "Pre" (Pre.1.D1, etc.) or strip formal
labels from R0 content (consistent with Conventions §5.2 declaring it
motivating preamble). The canonical Sub.1.D1 is the R1.1.D1 substrate
quadruple definition in RF_Kernel.md.

---

### MAJOR-2: R0 constructs carry full formal status despite Conventions §5.2

**Location:** RF_Substrate.md (all sections) vs. RF_Conventions.md §5.2.

**Contradiction:**
Conventions §5.2: R0 "contains no construct tables satisfying documentation
standards — no Novelty Notes, no Status fields, no cross-references."
RF_Substrate.md: contains complete construct header tables with Status,
Novelty Notes, Sameness codes for all constructs (Sub.1.D1 through Sub.10.T2).

**Recommended resolution:**
Option A (preferred): Correct the Conventions to say "R0 content is
redistributed to the Substrate layer with its existing formal status,
labelled Pre.x." R0 has substantive mathematical content (static HV-duality,
universal orbit classification) that warrants formal tracking.
Option B: Strip formal headers from RF_Substrate.md, leaving prose only.

---

### MAJOR-3: Residual meta-foundation language in RF_Substrate.md

**Location:** RF_Substrate.md, line 21.

**Text:** "R0 precedes and grounds all other levels."
**Required correction:** Replace with: "This section provides the pre-formal
motivation for the Substrate definition. It does not claim foundational
priority over other layers."

---

## SIGNIFICANT — Conceptual/Framing Issues

---

### SIG-1: "Fractal spine" is undefined RF terminology

**Location:** RF_Loop.md, Loop.10.R1, heading, tag Fractal-Spine, body.

Not in RF_Conventions.md naming schema. Established terms are: reification
fractal (primary object), ω-presentation (coordinate system), presentation
scale (index). Replace "fractal spine" with "ω-presentation" throughout.
Tag Fractal-Spine → Self-Omega-Pres.

---

### SIG-2: Loop.10.C1 equates a finite 8-term sequence with an infinite ω-presentation

**Location:** RF_Loop.md, Loop.10.C1.

Tower(M_CRPT) is infinite (Twr-Inf). The 8-layer sequence is finite.
By Twr-Growth (Geo.7.T4), all scales beyond M₁ are isomorphic, so the
8 layers correspond to the 7 distinct isomorphism types plus the ω-limit.

**Correction:** The 8-layer sequence is the representative skeleton of the
ω-presentation's distinct isomorphism types, not the full infinite sequence.
Revise Loop.10.C1 to say "representative skeleton" explicitly.

---

### SIG-3: d_L values in Loop.10.D1 stated as established fact without proof

**Location:** RF_Loop.md, Loop.10.D1 layer sequence table.

The table asserting d_Sub=0, d_Ker=1, d_Hor=2, etc. is conjectured from
intuitive dependency ordering. Computing d_CRPT(c) for every construct is
a substantial verification not done here. Flag the table as conjectural
with explicit note: "to be verified; see Loop.10.T2 precision note."

---

### SIG-4: Sub.1.D1 misclassified as Class E in Loop.1

**Location:** RF_Loop.md, Loop.1 Self-Horizon Classification (~line 189).

"The substrate definition Sub.1.D1 is Class E (unique fixed point with
siblings)." Class E requires H_O=1 (boundary position, not yet at fixpoint).
But Sub.1.D1 IS the fixpoint — its derivation height is 0, making H_O=0.
Sub.1.D1 should be Class D (H_S=1, H_I=1, H_O=0): structurally ramified
(many constructs depend on it, giving many σ-neighbors) and kernel-uniform
(all those σ-neighbors project to Sub.1.D1 under ρ_CRPT), but at depth 0
(already the fixpoint, so H_O=0).

---

### NEW-1: Φ_LA semantics too weak for model-theoretic ambitions

**Location:** RF_Algebra.md, Alg.2.D1 (PM-Def) and surrounding Φ_LA remark.
**Source:** External review, confirmed by file read.

Φ_LA is defined as a compatibility condition: the image of each LA_{M₁}^i
is *satisfiable* in M₂ (not a theorem there). The documentation itself
states "Full transport (Φ_U(LA_{M₁}^i) ⊢ LA_{M₂}) is a strictly stronger
condition" — this is honest.

The gap: several results in the Algebra layer and the categorical treatment
of PS_{Mod,WF} implicitly assume stronger preservation. Any result that
requires LA-conditions to be inherited (not just compatible) through
a composition of morphisms needs either:
(a) A strengthened Φ_LA condition (satisfaction-preservation, not just
    satisfiability), or
(b) Explicit scope restrictions noting that the result holds only for
    morphisms satisfying the stronger condition.

This becomes critical when the adjunction Reify ⊣ Collapse is extended to
model-theoretic settings. The counit ε_M : Reify(Collapse(M)) → M needs
LA-condition transport, not just compatibility.

**Recommended correction:**
Introduce Φ_LA^+ (strong Φ_LA, satisfaction-preservation) as a separate
definition; clearly scope which theorems require Φ_LA vs Φ_LA^+. Mark
theorems about PS_{Mod,WF} adjunctions as requiring Φ_LA^+ unless proved
otherwise.

---

### NEW-2: AOI Master Theorem — uniqueness and minimality not proved

**Location:** RF_Persistence.md, Pers.3.T15 (AOI-Mast-21B).
**Source:** External review, confirmed by proof read.

**Synopsis claims:** "(AOI₁, OS_M, OC_M) is the unique minimal hierarchy."
**Proof establishes:** The triple satisfies three conditions (Kernel:
bisimulation-invariant; Horizon: extends CNF∞; Observer: constructive).

**What is not proved:**
*Uniqueness:* For any other bisimulation-invariant hierarchy satisfying
(Kernel), (Horizon), (Observer), it is equivalent to (AOI₁, OS_M, OC_M).
The proof does not show any competing hierarchy must reduce to this one.

*Minimality:* Each level is strictly necessary:
- AOI₁ necessary: SC-Imp (Pers.3.T1) establishes a single level is
  insufficient. ✓ (proved)
- OS_M necessary: There must exist orbits distinguished by OS_M but not
  by AOI₁ alone. ✓ (AOI-Ref, Pers.3.T14 shows strict refinement)
- OC_M necessary: There must exist orbits distinguished by OC_M but not
  by (AOI₁, OS_M). This is gestured at but not formally proved for the
  general aperiodic case.

*Termination:* "No fourth level adds power" — not formally proved. The claim
requires showing that OC_M already captures all bisimulation-invariant
distinctions among persistent orbits, which is not established.

**Recommended correction:**
Either (a) add formal proofs of uniqueness (requires characterizing all
competing hierarchies and showing AOI-equivalence), minimality of OC_M
(requires an explicit orbit where OC_M distinguishes but nothing coarser
does), and termination (requires a completeness argument); or (b) downgrade
the synopsis from "unique minimal" to "a minimal bisimulation-invariant
hierarchy satisfying (Kernel), (Horizon), (Observer); uniqueness and
termination are conjectured."

---

### NEW-3: AP-Irred (Pers.2.T3) proves finite-classification impossibility, not first-order irreducibility

**Location:** RF_Persistence.md, Pers.2.T3.
**Source:** External review, confirmed by proof read.

**Synopsis claims:** "Type AP elements cannot be further decomposed by any
bisimulation-invariant first-order property."
**Proof establishes (part ii):** "No finite partition of Type_AP into classes
determined by a tuple of finitely many Boolean or natural-number invariants
is both exhaustive and bisimulation-invariant" — established by a cardinality
argument.

**The gap:** Finite-classification impossibility ≠ first-order irreducibility.
First-order bisimulation-invariant properties can capture distinctions within
Type_AP beyond finite partitions — for example, "the orbit trace has property
P" where P is first-order definable over the bisimulation quotient. The proof's
cardinality argument rules out finite partitions into finitely many classes,
but not all first-order properties.

A proper first-order irreducibility argument would require: for any first-order
sentence φ over the signature of the bisimulation quotient, if φ is
bisimulation-invariant and holds for some AP element, then it holds for all
AP elements (or: no first-order φ separates any pair of Type-AP elements).
This is a substantially harder result, related to Scott ranks and
back-and-forth systems for AP orbits.

**Recommended correction:**
Downgrade the synopsis to: "Type AP elements cannot be further decomposed by
any finite bisimulation-invariant classification using finitely many
Boolean/natural-number invariants" — which is what is actually proved.
The stronger first-order irreducibility claim should either be proved properly
(likely requiring results from descriptive set theory) or removed.

---

## MINOR — Consistency and Gaps

---

### NEW-4: Sig-Dep synopsis overstates minimality

**Location:** RF_Horizon.md, Hor.1.T1.
**Source:** External review, confirmed.

**Synopsis:** "sig_M(x) = (H_S(x), d_M(x)) is the minimal signature needed
to determine H_I: two elements sharing the same orbit signature are
necessarily in the same H_I class. No coarser signature suffices."

**Theorem proves:** sig_M(x) = sig_M(y) ⟹ d_M(x) = d_M(y).
This is a direction: same signature implies same depth. It does not prove:
(a) that sig_M suffices to determine H_I (the other direction); or
(b) that no coarser function of H_S and d_M determines H_I.

**Correction:** Revise synopsis to match theorem: "sig_M(x) = (H_S(x), d_M(x))
is sufficient to determine derivation height d_M(x); equal signatures imply
equal depth. The minimality claim (no coarser signature suffices) is
conjectured but not proved here."

---

### NEW-5: A-Iso categorical structure not established

**Location:** RF_Algebra.md, Alg.2.D3 (A-Iso) and surrounding theorems.
**Source:** External review (partially confirmed — milder than described).

A-Iso is formally defined (Alg.2.D3), its relationship to PS-Emb is proved
(Iso-Sat, Alg.2.T7), and its aspect duality is proved (Iso-Dual, Alg.2.T8).
The external review overstates the gap by saying it's "only gestured at."

What IS genuinely missing: the categorical structure of A-Isos as a
subcategory (or relation type) within ProjSys. A-Isos are defined as
maps between specific strata (ℬ_M), not between full projection systems.
The question of whether aspect-restricted isomorphisms form a subcategory
of ProjSys (with appropriate domain/codomain restrictions), and how this
subcategory interacts with PS-Emb (which maps full projection systems),
is not addressed. The relationship is characterized for specific morphisms
(Φ_ZC etc.) but not as a general categorical statement.

**Recommended addition:** A definition of the category A-Iso (objects: pairs
(M, ℬ_M), morphisms: A-Iso maps) and a theorem relating it to the full
ProjSys category via a forgetful functor.

---

### MIN-1: Observer triple on Collapse(M) not defined

**Location:** RF_Geometry.md (gap after Geo.14).

Geo.14 defines 𝒪_{Reify(M)} but not 𝒪_{Collapse(M)}. The adjunction
Reify ⊣ Collapse needs both sides equipped with observer triples for the
unit/counit to be observer-triple-preserving maps. Flagged for future
addition as Geo.14.D3 (Collapse-Obs) and Geo.14.T4 (Collapse-Obs-Valid).

---

### MIN-2: F1-F4 fractal clauses not connected to observer triple inheritance

**Location:** RF_Geometry.md, Geo.14.

Observer triple inheritance (Geo.14.T3) is a fractal property not captured
by F1-F4 (Geo.12.D2). Either add as F5 or explicitly frame as a consequence.

---

### MIN-3: "fractal invariant" used informally in Geo.14.R1 and Geo.14.C1

**Location:** RF_Geometry.md, Geo.14.R1, Geo.14.C1.

Informal use should reference the CRPT-Fractal clauses (Geo.12.D2) explicitly,
or define "fractal invariant" formally as "a property preserved by all
applications of the Reify scale operator."

---

### MIN-4: FMA "free monoidal algebra" vs "free monoid" terminology

**Location:** RF_Geometry.md, Geo.4.D1 and throughout Geo.14.

"Free monoidal algebra" in category theory denotes a monoid algebra over a
free monoid (polynomial-ring structure), not the free monoid (non-empty
words) itself. The operational definition matches the free semigroup on Q_M
(non-empty words under concatenation). Clarify in Geo.4.D1 whether this
is intended as a CRPT-specific name or as the standard category-theoretic
term, and add a Novelty Note if the former.

---

## Fix Priority

**Before any new additions (critical mathematical errors):**
1. CRIT-1: Correct ρ_{Reify(M)} → last atom; correct H_I → ⊥ for depth-2;
   update class table to {A, B, E}; propagate to Geo.14.T2, Geo.14.C1,
   Geo.14.R1.
2. CRIT-2: Correct P-F argument; restate Hor.4.T1 with correct class count.

**Before next release (major structural and significant):**
3. MAJOR-1: Resolve Sub.1 label collision (rename R0 → Pre.x).
4. MAJOR-2: Reconcile R0 formal status vs. Conventions §5.2.
5. MAJOR-3: Remove "precedes and grounds" from RF_Substrate.md.
6. SIG-1: Replace "fractal spine" with "ω-presentation" in Loop.10.R1.
7. SIG-2: Revise Loop.10.C1 to "representative skeleton."
8. SIG-3: Mark d_L table in Loop.10.D1 as conjectural.
9. SIG-4: Reclassify Sub.1.D1 as Class D in Loop.1.
10. NEW-1: Introduce Φ_LA^+ for satisfaction-preservation; scope adjunction
    results accordingly.
11. NEW-2: Downgrade AOI Master uniqueness/minimality to conjecture or prove.
12. NEW-3: Downgrade AP-Irred to finite-classification impossibility; remove
    first-order irreducibility claim or prove it properly.
13. NEW-4: Revise Sig-Dep synopsis to match theorem.

**Next additions:**
14. NEW-5: Add A-Iso categorical structure (subcategory definition).
15. MIN-1: Define Collapse-Obs (Geo.14.D3/T4).
16. MIN-2: Connect observer triple inheritance to fractal clauses (F5 or note).
17. MIN-3: Add Geo.12.D2 reference for "fractal invariant."
18. MIN-4: Clarify FMA terminology in Geo.4.D1.

---

## Reification Fractal Framing — Updated Assessment

**The external review's R0 verdict is the single largest framing risk.**
Treating R0 as "genuinely prior" and endorsing "instance theorem framing"
would undo the most significant conceptual work of the RF port. The external
reviewer assessed pre-port framing; the RF port resolved this correctly by
treating R0 as motivating preamble and projection systems as primary objects.
Maintaining the RF port framing on R0 is essential to the integrity of
Conventions §5 and the Loop layer's self-application argument.

**All other framing issues are correctible without architectural change.**
The reification fractal / ω-presentation / presentation scale hierarchy
is correctly implemented throughout, with the specific exceptions noted
in SIG-1, SIG-2, and the downstream corrections from CRIT-1 (horizon
signature {A,B,E} not {A,D,E}).

**The architecture is sound.** Both assessments agree: the vertical stack
(Substrate → Kernel → Horizon → Observer → Algebra → Persistence →
Geometry → Loop) is non-circular, each layer genuinely depends on the
previous, and the self-application in Loop is not decorative but a
verified PS-Def check. None of the identified gaps break the framework.

---

*RF_AUDIT_v2.md — Version 2.0*
*v1 (internal) + external review assessment incorporated.*
