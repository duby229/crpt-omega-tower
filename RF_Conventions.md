> **Reification Fractal Port** | Layer: **Cross-cutting** | Code: `Conv`
>
> This document defines the naming conventions, classification header schema,
> and reframing notes for the RF port of CRPT. It is the authoritative
> reference for all naming decisions. Every decision satisfies the
> documentation's own provenance rigor requirements: each rename carries
> a Status and mandatory body obligation, the same as any mathematical construct.

---

# RF_Conventions — Naming Conventions and Reframing Notes

## §1 — Design Principle

Every named object has three things, all of which must be consistent:

**Name** — what you always call it in discourse, prose, and reference. Always
alphanumeric, always meaningful. "The Substrate layer," "the Horizon layer,"
"a projection morphism." Never a symbol alone.

**Notation** — the shorthand used in labels, tables, and formal expressions.
Must *connote or imply* the name's meaning, so the notation is legible rather
than arbitrary. `Sub` connotes Substrate. `Hor` connotes Horizon. A reader
seeing the notation should be able to infer the name.

**Symbol** — optional formal symbol for typesetting contexts. Can be Greek
or other, but only appears in mathematical expressions and header tables;
never substituted for the name in prose.

**The test:** if someone reads only the notation or symbol, can they recover
the name's meaning without a lookup table? If no, the notation is wrong.

**The prose rule** (applies to all RF documentation):

> Every object is referred to by its name in all prose contexts. Notations
> and symbols are used in labels, formal expressions, and header tables only.
> The name of a layer is its full alphanumeric name (Substrate, Kernel,
> Horizon, Observer, Algebra, Persistence, Geometry, Loop). The notation for
> a layer is its label abbreviation (Sub, Ker, Hor, Obs, Alg, Pers, Geo,
> Loop). The symbol for a layer (Σ, Κ, Η, Θ, Α, Π, Γ, Λ) may appear in
> formal index tables. In no case is a layer, construct, or object referred
> to solely by its symbol or notation abbreviation in discourse.

---

## §2 — Layer Schema

### §2.1 Complete Layer Table

| Name | Notation | Symbol | Contents | Source |
| :--- | :--- | :--- | :--- | :--- |
| **Substrate** | `Sub` | Σ | Substrate quadruple, topology, bisimilarity, projection operator, aspects, derivation height | R1 §§1,4,7,8,9,10 + R0 (preamble) |
| **Kernel** | `Ker` | Κ | PA-* axiom system, PS definition, axiom independence, canonical normal forms, Abs=RP, Church-Rosser | R1 §§2,3,5,6,11,12 |
| **Horizon** | `Hor` | Η | H_S, H_I, H_O, six-class partition, WF/NWF duality | R2 |
| **Observer** | `Obs` | Θ | Observable triple, path valuations, duality theorems, self-projection, perturbation | R3 |
| **Algebra** | `Alg` | Α | Projection algebra operations, ProjSys category, projection morphisms, fragment inter-PS morphisms, PS ordering | R4 |
| **Persistence** | `Pers` | Π | AOI hierarchy, orbit trace/spectrum/complexity, SC-Imp impossibility, NWF horizons | R5 |
| **Geometry** | `Geo` | Γ | Reification fractal, Galois insertion, Collapse, Reify ⊣ Collapse, ω-presentation, HV-duality | R6 |
| **Loop** | `Loop` | Λ | Self-projection-system, self-classification, fractal closure, fixed point, import substrate | Rω |

### §2.2 Layer Name Reframing Notes

**Substrate** — Status: **Specialized** (↪)
> *General form:* "substrate" — underlying structure on which further structure
> is built (standard in algebra and topology).
> *Restriction:* to the CRPT substrate quadruple (𝒰, →_ρ, →_σ, 𝒯) with the
> specific substrate conditions C1, C2 and bisimilarity ≈.

**Kernel** — Status: **Reframed** (≈)
> *Source form:* "kernel" — either the kernel of a morphism (algebra) or
> informally, a core/nucleus.
> *CRPT form:* "projection kernel" — the minimal axiomatic core (PA-* system)
> from which all projection properties are derived.
> *Delta:* Not the kernel of a morphism. Uses "kernel" in the sense of
> irreducible core. Ax-Ind (Ker.6.T1) proves independence; the kernel is
> genuinely minimal.

**Horizon** — Status: **Novel** (∅) for the layer designation
> *Basis:* the horizon predicates H_S, H_I, H_O are Novel constructs already
> established. The layer name inherits their novelty by naming the layer after
> its primary technical vocabulary.

**Observer** — Status: **Reframed** (≈)
> *Source form:* "observer" — standard in physics and measurement theory.
> *CRPT form:* "projection observer" — the agent whose observable triple
> 𝒪 = (PV, H, D) defines what can be distinguished within a projection system.
> *Delta:* Not an agent in any physical or epistemic sense; a formal structure
> determining what features of a PS are observable.
> *Notation note:* `Obs`/Θ chosen to avoid clash with Φ_R, Φ_E, Φ_ρ, Φ_LA
> (morphism conditions) and Φ_ZC, Φ_CH, Φ_ZH (fragment inter-PS morphisms).

**Algebra** — Status: **Reframed** (≈)
> *Source form:* "algebra" — the system of algebraic structure theory, the
> theory of operations on a class of objects.
> *CRPT form:* "projection algebra" — the system of operations on projection
> systems: composition, product, quotient, union, intersection, identity PS,
> zero PS.
> *Delta:* "Instance algebra" framed the algebra as being about objects that
> instantiate CRPT. "Projection algebra" names the algebra by what it operates
> on — the projection systems themselves.

**Persistence** — Status: **Specialized** (↪)
> *General form:* "persistence" — standard in dynamical systems for properties
> of asymptotic behaviour.
> *Restriction:* to persistent orbits in the ∞_M aspect of a projection system,
> classified by the AOI hierarchy (OT, OS, OC) and three orbit types (periodic,
> eventually periodic, aperiodic).
> *Notation note:* Π as layer symbol is uppercase; distinct from lowercase π_M
> (collapse map) throughout the Geometry layer.

**Geometry** — Status: **Novel** (∅) for this specific combination
> *Basis:* "geometry" in the sense of the shape and structure of a mathematical
> object; the reification fractal (Novel, see §3.2) as the primary geometric object.
> *What is new:* Treating the Galois insertion, Collapse, Reify ⊣ Collapse,
> ω-presentation, and HV-duality as constituting the *geometry* of projection —
> the spatial/structural account of what abstraction looks like.
> *Why it does not follow:* These constructs are individually provable from
> earlier layers; calling their collection the "geometry of projection" is a
> Novel interpretive claim, not a theorem.

**Loop** — Status: **Novel** (∅)
> *Basis:* "loop" in the category-theoretic sense of a morphism from an object
> to itself; also the sense of a computation that re-enters its own context.
> *What is new:* Naming the self-application layer "Loop" to capture that
> CRPT's machinery is applied at one more presentation scale with CRPT itself
> as the projection system, without implying an external position (which "meta"
> does) or an ordinal height (which "ω" does).

### §2.3 Presentation Order Note

Layers are presented in dependency order for accessibility:
Sub → Ker → Hor → Obs → Alg → Pers → Geo → Loop.
This is a **reading order**, not a claim about emergence or hierarchy.
Layers represent projection roles, not a directed tower of ascent.

---

## §3 — Core Object Naming Decisions

### §3.1 Projection System

**"instance" → "projection system"** — Status: **Reframed** (≈)

> *Source form:* "instance" in the model-theoretic sense — an object satisfying
> a theory's axioms, framing CRPT as the theory and the object as its model.
> *CRPT form:* "projection system" — the substrate quadruple (𝒰, →_ρ, →_σ, 𝒯)
> equipped with projection operator ρ_M satisfying the PA-* kernel.
> *Delta:* The mathematical object is unchanged. The ontological framing is
> inverted: the projection system is primary and CRPT is the theory *about* it,
> not the theory it is a model of.
> *Justification:* Abs=RP (Ker.11.T4) establishes abstraction as recursive
> projection from PA-WN + PA-Conf alone. The object should be named by its
> constitutive primitive, not by its relationship to the theory that studies it.

**"instance homomorphism" → "projection morphism"** — Status: **Specialized** (↪)

> *General form:* homomorphism between algebraic structures (Mac Lane [1998]
> §I.3; universal algebra standard).
> *Restriction:* to the category of projection systems, where morphisms must
> satisfy the four PM conditions: PM_R (reduction preservation), PM_E
> (equivalence preservation), PM_ρ (strategy compatibility), PM_LA
> (local-axiom compatibility).
> *Abbreviation:* PM-morphism in compact contexts; `PM-Def` as tag.

**"instance algebra" → "projection algebra"** — Status: **Reframed** (≈)

> *Source form:* "instance algebra" framed the algebra as being about objects
> that instantiate CRPT.
> *CRPT form:* "projection algebra" names the algebra by what it operates on
> — the projection systems themselves.
> *Delta:* "Instance algebra" implied that the objects were models of CRPT.
> "Projection algebra" places the objects (projection systems) as primary.
> *Justification:* All operations are defined directly on the substrate quadruple
> and ρ_M; no reference to CRPT-as-theory is required in the definitions.

**"Inst_CRPT" → "ProjSys"** — Status: **Reframed** (≈)

> *Source form:* Inst_CRPT — the category of CRPT instances with instance
> homomorphisms.
> *CRPT form:* ProjSys — the category of projection systems with projection
> morphisms.
> *Delta:* Name change reflecting the core object rename. Categorical structure
> (objects, morphisms, composition, identities, associativity) is unchanged
> and proved in Alg.2.T1 (ProjSys-Cat).

---

## §4 — The Reification Fractal

### §4.1 Primary/Secondary Hierarchy

**"ω-tower" → "reification fractal" (primary)** — Status: **Novel** (∅)

> *Maximal imported basis:* (1) self-similar sequence — standard notion from
> sequence theory (tail of an ω-indexed sequence isomorphic to the whole);
> (2) fractal — informal: self-similarity under a scale operator; formal anchor:
> CRPT-Fractal (Geo.12.D2) defined by four clauses.
> *What is new:* The specific four-clause combination:
> — Reification-closure (Geo.6.T4)
> — Tail self-similarity (Geo.12.T1)
> — Quotient invariance (Geo.7.T2 — Q_{Mₙ} ≅ Q_{M₀} for all n)
> — HV-recurrence (Geo.9.T1 — horizontal fiber structure at scale n becomes
>   vertical atom at scale n+1)
> The last two clauses have no prior form in the standard theory.
> *Why it does not follow:* Standard fractal/self-similarity definitions require
> only tail isomorphism. Quotient invariance and HV-recurrence are
> CRPT-specific, not entailed by any standard self-similarity definition.

**"ω-tower" → "ω-presentation" (secondary)** — Status: **Reframed** (≈)

> *Source form:* "ω-tower" — an ω-indexed sequence of objects with connecting
> morphisms, standard in category theory.
> *CRPT form:* "ω-presentation" — the same mathematical object reconceptualized
> as a coordinate system for the reification fractal, not the primary structure.
> *Delta:* The mathematical object M₀, M₁, M₂, … with Reify transitions is
> unchanged. The ontological status changes from primary structure to
> presentation of the reification fractal.
> *Justification:* Twr-Growth (Geo.7.T4) establishes Mₙ₊₁ ≅ Mₙ for all
> n ≥ 1, showing the isomorphism type is flat beyond level 1. The interesting
> structure is fractal (scale-invariant), not sequential (height-indexed).

**"tower level" / "rank" → "presentation scale"** — Status: **Reframed** (≈)

> *Source form:* "level" and "rank" implying height in a directed hierarchy.
> *CRPT form:* "presentation scale" — the index n at which the reification
> fractal is presented as Mₙ.
> *Delta:* Eliminates the directional/hierarchical connotation. Scale is
> non-directional; any presentation scale generates the same fractal structure
> forward (Twr-Tail-Sim, Geo.12.T1).

**"Reify" (formal) / "scale operator" (prose)** — Status: **Reframed** (≈)

> *Source form:* Reify as defined in Reify-Def (Geo.5.D2), named in
> Reify-Earned (Geo.5.R3).
> *CRPT form:* "scale operator" used in fractal-framing prose to name Reify's
> geometric role.
> *Delta:* Formal name Reify is preserved per Reify-Earned. "Scale operator"
> is a prose descriptor in fractal contexts only, not a replacement formal name.

---

## §5 — Meta-Foundation Elimination

### §5.1 What Was Never Proved

The following claims were asserted in the original omega-tower documentation
but are **not supported by the proof record**:

1. CRPT grounds other foundational theories — not proved.
2. CRPT subsumes ZFC, HoTT, and category theory — not proved; the full
   systems were explicitly excluded from proof scope.
3. R0 is an external meta-foundation — not proved; R0 is pre-formal motivation.
4. The Loop layer makes claims from an external meta-level — contradicted by
   Self-PS-Inst (Loop.1.T1), which proceeds entirely within CRPT's machinery.
5. CRPT's self-consistency establishes foundational completeness — not proved;
   Self-Cons-Not-Gen (Loop.5.R1) explicitly says the opposite.

### §5.2 Reframing Notes

**"meta-foundation" → eliminated** — Status: **Reframed** (≈), result: elimination

> *Source form:* "meta-foundation" — framing ZFC, HoTT, category theory as
> foundational substrates on which CRPT rests.
> *CRPT form:* eliminated. ZFC, HoTT, and category theory are projection
> systems if and only if they satisfy the PA-* kernel — which is an open
> question for the full systems. Partial results (finite/discrete fragments)
> are inter-PS morphisms, not foundational derivations.
> *Delta:* No mathematical object is removed. The framing of these objects as
> privileged foundations is dropped because it is inconsistent with the
> fragment inter-PS morphisms (Alg.2.T2-T4) treating them as inter-PS
> morphisms with explicitly restricted scope.

**"foundational morphisms" → "fragment inter-PS morphisms"** — Status: **Reframed** (≈)

> *Source form:* "foundational morphisms" Φ_ZC, Φ_CH, Φ_ZH.
> *CRPT form:* "fragment inter-PS morphisms" — projection system isomorphisms
> between ZFC_finite, Cat_discrete, and HoTT_discrete.
> *Delta:* The name "foundational" implies scope over the full theories.
> The theorems themselves (Alg.2.T2-T4) explicitly restrict to finite/discrete
> fragments and state that extension to full systems is "separate work not
> assumed here." The name contradicts the explicit scope restriction.
> *New tags:* `PS-Mor-ZC`, `PS-Mor-CH`, `PS-Mor-ZH`

**"R0 as external meta-foundation" → "Substrate layer Pre.x constructs"** — Status: **Reframed** (≈)

> *Source form:* R0 as "the Universal Projection Framework that CRPT
> instantiates" — an external meta-foundation independent of and prior to CRPT.
> *CRPT form:* R0 content is redistributed to the Substrate layer as formally
> labelled constructs with the Pre.x label prefix (Pre.1.D1, Pre.2.T1, etc.).
> R0 has substantive mathematical content — the static HV-duality, universal
> orbit classification, fiber structure — that warrants formal tracking. The
> "meta-foundation" framing is dropped; the mathematical content is retained.
> *Delta:* The mathematical objects in R0 are genuine constructs. What is
> dropped is the foundational priority claim ("precedes and grounds"). R0
> content is prior in the sense of being presupposed by the Kernel definitions,
> but it is not a proved foundational prior in any privileged sense.
> *Label convention:* All R0 constructs use the prefix Pre (for Pre-formal):
> Pre.1.D1, Pre.2.T1, etc. This distinguishes them from the formal Sub.x
> constructs (which begin with R1 section 1 content: Sub.1.D1 = the substrate
> quadruple from Ker/Sub layer).
> *Justification:* Sub.1.D1 (the substrate quadruple, from Sub.1.D1 in
> RF_Kernel.md) is the unique fixed point of ρ_CRPT (Loop.7.T2). R0 constructs
> (Pre.x) are presuppositions, not the fixed point itself.

**"meta-level" → "self-application scale"** — Status: **Reframed** (≈)

> *Source form:* "meta-level" — a position external to the theory from which
> CRPT observes itself.
> *CRPT form:* "self-application scale" — the presentation scale at which
> CRPT's machinery is applied to CRPT-as-projection-system.
> *Delta:* Self-PS-Inst (Loop.1.T1) establishes that the machinery applies
> from entirely within CRPT. No external position is required or used in the
> proof.

**"self-substrate" → "self-projection-system"** — Status: **Reframed** (≈)

> *Source form:* "self-substrate" — 𝒰_CRPT as the raw substrate quadruple
> before axiom verification.
> *CRPT form:* "self-projection-system" — 𝒰_CRPT after Self-PS-Inst
> (Loop.1.T1) has established it satisfies all PA-* axioms.
> *Delta:* "Substrate" names the pre-verification quadruple. "Projection
> system" names the post-verification object. Using "self-substrate" in Loop
> conflated the definition (Loop.1.D1) with its verification theorem
> (Loop.1.T1).

### §5.3 The Corrected Positive Statement

> CRPT is a theory of projection systems. Its subject matter is any
> mathematical structure equipped with a projection operator satisfying the
> Kernel axioms (PA-WN and PA-Conf minimally). Within any such structure,
> abstraction is recursive projection (Abs=RP, Ker.11.T4). The geometry of
> iterated abstraction is the reification fractal (Geo.12.T2). The
> finite/discrete fragments of ZFC, HoTT, and category theory are mutually
> isomorphic projection systems (Fragment Inter-PS Morphisms, Alg.2.T2-T4).
> CRPT is itself a projection system (Self-PS-Inst, Loop.1.T1) whose
> self-classification is self-consistent (Self-FP, Loop.5.T1).
>
> No claim is made that CRPT grounds, precedes, or subsumes any foundational
> theory. The relationship between CRPT and any foundational theory is: if
> that theory satisfies the Kernel axioms, it is a projection system, and CRPT
> characterizes its abstraction structure.

---

## §6 — Classification Header Schema

### §6.1 Full Header Format

```
| Type | Label | Tag | Notation | Layer | Role | Status | Sameness |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
```

**Type** — full word: Definition, Axiom, Theorem, Lemma, Corollary, Remark.
Axiom is now a first-class type (formerly folded into Definition).

**Label** — format: `[LayerCode].[Section].[TypeCode][Number]`
Layer codes: Sub, Ker, Hor, Obs, Alg, Pers, Geo, Loop
Type codes: D (Definition), Ax (Axiom), T (Theorem), L (Lemma), C (Corollary), R (Remark)
Example: `Geo.1.D1`, `Ker.2.Ax1`, `Pers.3.T1`

**Tag** — short alphanumeric identifier connoting the referent.
Must be self-connoting: `PM-Def` connotes Projection Morphism Definition;
`ProjSys-Cat` connotes Projection System Category; `H_S` connotes the H_S
horizon predicate. Never purely ordinal (e.g., not `Alg.2.D1` as a tag).

**Notation** — the formal mathematical symbol or expression.

**Layer** — full layer name in bold: **Substrate**, **Kernel**, **Horizon**,
**Observer**, **Algebra**, **Persistence**, **Geometry**, **Loop**.
Never the symbol or notation alone.

**Role** — the projection-theoretic function of the construct:

| Role Code | Meaning | Examples |
| :--- | :--- | :--- |
| Def-PS | Defines projection system structure | Sub.1.D1, Ker.5.D1 |
| Def-Op | Defines an operator | ρ_M, CFix, Reify |
| Char-Op | Characterizes an operator property | PA-* axioms |
| Class-El | Classifies elements of a PS | H_S, six-class partition, AOI |
| Rel-PS | Relates projection systems | Morphisms, functors |
| Geom | Geometric property of the fractal | HV-duality, fractal clauses |
| Alg-Op | Algebraic operation on PSs | Composition, product, quotient |
| Self-PS | Self-application construct | Loop layer |
| Thm-Gen | General theorem | Other theorems |
| Rem | Remark | All Remark-type entries |

**Status** — Imported, Specialized, Reframed, Derived, Novel. Unchanged.

**Sameness** — ≅, ↪, ≈, ≅∘, ∅. Unchanged.

### §6.2 Example Entry

```
| Type       | Label      | Tag      | Notation         | Layer    | Role   | Status    | Sameness |
| :---       | :---       | :---     | :---             | :---     | :---   | :---      | :---     |
| Definition | Alg.2.D1   | PM-Def   | Φ : PS₁ → PS₂  | Algebra  | Rel-PS | Reframed  | ≈        |
```

**Synopsis:** A projection morphism is a function between projection systems
satisfying PM_R (reduction preservation), PM_E (equivalence preservation),
PM_ρ (strategy compatibility), PM_LA (local-axiom compatibility).

**Reframing Note.**
> *Source form:* instance homomorphism Φ : M₁ → M₂ (Hom, Alg.2.D1).
> *CRPT form:* projection morphism Φ : PS₁ → PS₂ — same function, same four
> conditions, renamed PM_R, PM_E, PM_ρ, PM_LA for consistency.
> *Delta:* Name only. Mathematical content unchanged.
> *Justification:* Consistency with the projection system rename (Alg.1.D1).

---

## §7 — Complete Tag Update Table

All tags containing "Inst" or "inst" renamed. All others confirmed unchanged.

| Name | New tag | Prior tag | Status |
| :--- | :--- | :--- | :--- |
| Projection System Definition | `PS-Def` | `CRPT-Inst` | Reframed |
| ProjSys Category | `ProjSys-Cat` | `Inst-Cat` | Reframed |
| ProjSys Category (quotient hom-sets) | `ProjSys-Cat-Q` | `Inst-Cat-Q` | Reframed |
| Projection Morphism Definition | `PM-Def` | `Hom` | Reframed |
| PS Isomorphism | `PS-Iso` | `Iso` | Specialized |
| PS Embedding | `PS-Emb` | `Inst-Emb` | Specialized |
| PS Quotient | `PS-Quot` | `Inst-/` | Reframed |
| PS Fibration | `PS-Fib` | `Inst-Fib` | Reframed |
| PS Fibration Theorem | `PS-Fib-T` | `Inst-Fib-T` | Reframed |
| Self-Projection-System | `Self-PS` | `U_CRPT` | Reframed |
| Self-PS Instantiation | `Self-PS-Inst` | `Self-Model` | Reframed |
| Fragment Inter-PS Morphism (ZFC↔Cat) | `PS-Mor-ZC` | — | Reframed |
| Fragment Inter-PS Morphism (Cat↔HoTT) | `PS-Mor-CH` | — | Reframed |
| Fragment Inter-PS Morphism (ZFC↔HoTT) | `PS-Mor-ZH` | — | Reframed |

---
| R0 pre-formal constructs | `Pre.x` prefix | — | Reframed (retained with Pre labels) |

Tags confirmed **unchanged** (already self-connoting):
`GI`, `GC`, `GC1`, `GC2`, `GC3`, `HV-Dual`, `Abs-Coll`, `Reify-Def`,
`Reify-Compat`, `RF`, `Self-FP`, `Anchor-Fractal`, all `PA-*` tags,
`H_S`, `H_I`, `H_O`, `6-Part`, `Bool-Pred`, `F-Empty`, `OT`, `OS`, `OC`,
`SC-Imp`, `AOI`, `Twr-Fractal`, `CRPT-Fractal`, `Tower-Inf`.

---

## §8 — What Is Unchanged

Mathematical content: every definition, axiom, theorem, proof body.
Status taxonomy: Imported / Specialized / Reframed / Derived / Novel.
Sameness codes: ≅ / ↪ / ≈ / ≅∘ / ∅.
Construct types: Definition / Axiom / Theorem / Lemma / Corollary / Remark.
PA-* axiom names: PA-WN, PA-Conf, PA-NWF, PA-CoInd, PA-Prod, PA-WN_top,
PA-Bisim, PA-Reach, PA-FixNF — all name properties, not objects.
Most tags: see §7 for the confirmed-unchanged list.
Formal notation: ρ_M, ↓_M, ∞_M, ≃_M, Q_M, FMA, CFix, ℱ, π_M, α_M, γ_M —
all unchanged.

---

*RF_Conventions.md — Version 1.0 (RF port, feat-rc9-import-substrate)*
*Status: Novel (∅) — no prior form. This document is introduced by the RF port.*
