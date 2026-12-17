> **Reification Fractal Port** | Projection System realization
>
> This file documents a domain-specific projection system realization.
> See RF_Conventions.md for the complete naming conventions.

---

# CRPT ω-Tower — Instances (Instantiations of the Tower)

This folder holds **instances**: rigorous instantiations of the CRPT ω-Tower to
specific subjects (λ-calculus, ZFC, QED, …). Each instance is an **extension of the
specification** and follows the omega-tower documents' conventions *exactly*.

**Terminology (strict).** These are **instances** (or **instantiations**) — the general
term. The word **model** is reserved for the *correspondence* case only: an instance
becomes a *model* exactly where `Mod-Corr` (Alg.3.T1) certifies it satisfies the theory
`T_CRPT`. So this folder is `instances/`, the files are `CRPT_INST_*`, and "model" appears
only inside an instance's model-correspondence section. (Not "domains.")

These are **redesigned from scratch**, not ported. The legacy instantiations
(`…/2_instantiation/`) target the old 2-part anchor (`CRPT_ABSTRACT_ANCHOR.md §§`), use
retired terminology (`regime`, `Lift`), and contain incomplete or wrong assumptions. Each
instance here is re-derived for the current 8-rank tower, choosing the most mathematically
and structurally correct formulation.

## What an instance is

An instance exhibits a concrete subject as a **projection system** (`CRPT-Inst`, R1.5.D4) —
a substrate `(𝒰, →_ρ, →_σ, 𝒯)` (`Sub`, R1.1.D1: universe, reduction relation `→_ρ`,
structural relation `→_σ`, topology `𝒯`; the projection operator `ρ_M` is *derived*,
R1.8.D1) together with an **axiom profile** `Profile(M) = (PA-Profile_M, LA_M)`
(`Ax-Profile`, R1.5.D3) recording which of the nine PA-* axioms hold and at what **scope**
(`Ax-Scope`, R1.5.D1: Global / Scoped(S)) plus any instance-local axioms (`LA_M`, R1.5.D2).
The nine PA-* axioms are PA-WN, PA-Conf, PA-Fix, PA-NWF, PA-CoInd, PA-Prod (R1.2),
PA-Bisim, PA-Reach (R1.3), and PA-WN_top (R1.7). The instance then specializes the
universal constructs (aspects, horizons, six/twelve-class, observer, `Reify`-tower) to its
substrate. Where the instance is shown to satisfy the theory `T_CRPT`, the
model-correspondence (`Mod-Corr`, Alg.3.T1) lets us also call it a **model** — and only there.

## Conventions (identical to the omega-tower docs)

- **One file per instance**, `instances/<category>/CRPT_INST_<NAME>.md`, mirroring the
  category folders. Every labelled item gets its own subsection.
- **Construct tables**: `| Type | Label | Tag | Notation | Status | Sameness |`, with
  **Synopsis / Source / (Novelty|Reframing Note | Derivation) / body+proof**, exactly as
  the omega-tower documents.
- **Provenance is the backbone.** Most instance constructs are **Specialized** (a universal
  tower construct restricted to this instance — Sameness ↪) or **Imported** (a classical
  result, e.g. Church–Rosser — ≅) or **Derived** (≅∘) or **Novel** (∅). Every `Source`
  line cites the omega-tower construct it instantiates, by R-label and hyperlink into
  `../CRPT_OMEGA_TOWER_R*.md`.
- **Each instance IS a full reification fractal.** An instance document mirrors the universal
  specification's **rank progression — R0 → R1 → R2 → R3 → R4 → R5 → R6 → Rω — in order**,
  with constructs presented in **rank/label order** exactly as the tower files. It is not a
  custom skeleton; it is the tower, realized for this subject. Each rank instantiates the
  corresponding universal rank; constructs with no instance-specific content are recorded as
  inherited (cite the universal construct, Sameness ↪) rather than omitted, so the rank/label
  spine stays complete.
- **Labels mirror the universal coordinate**: `<TAG>.<rank>.<section>.<kind><n>`, i.e. the
  universal label with its leading `R` replaced by the instance tag. So Λ's realization of
  `R1.1.D1` is **`Λ.1.1.D1`**, of `R1.8.D3` is **`Λ.1.8.D3`**, of `Hor.2.T1` is **`Λ.2.2.T1`**,
  of `Rω.1.T1` is **`Λ.ω.1.T1`**. Every instance construct therefore sits in exact rank/label
  order against the universal construct it instantiates, and the correspondence is read off the
  label directly.
- **Tags**: instance-prefixed, e.g. `Λ-Sub`, `Λ-Conf` (β-confluence = Church–Rosser).
- **No retired terms**: aspect (not regime), `Reify` (not Lift), instance (not "domain"),
  rank (not level); "model" only in the `Mod-Corr` correspondence section.

## Document structure (per instance) — the reification fractal ranks, in order

The instance walks the universal ranks in sequence, instantiating each:

- **R0 — Pre-substrate / projection-system layer**: the bare projection system, fibers,
  aspects, horizons, Boolean stratification, SOL ledger, as they specialize to the subject.
- **R1 — Substrate, axioms, operator, canonical form**: `Sub` (R1.1.D1) `(𝒰, →_ρ, →_σ, 𝒯)`;
  the derived `ρ_M` (R1.8.D1); the **axiom profile** `Profile(M) = (PA-Profile_M, LA_M)`
  (`Ax-Profile` R1.5.D3) with each PA-* axiom's scope (`Ax-Scope` R1.5.D1) — including whether
  **PA-FixNF** (R1.2.Ax3) is declared — and any `LA_M` (R1.5.D2); aspects (`Asp-Strat` R1.9.D3);
  `CNF` (R1.11); plus the `CRPT-Inst` (R1.5.D4) consistency/witness check.
- **R2 — Horizons & six-class; persistent canonical form**: `H_S`/`H_I`/`H_O` (Hor.1, kernel
  reading), `6-Part` (Hor.2.T1) occupied classes, `CNF∞` (Hor.3).
- **R3 — Observer**: the observable triple (`Behav-F`/`PV-Obs`/`HC-Obs`/`AD-Obs`, Obs.1); `CPD`
  (Obs.5).
- **R4 — Instance algebra, homomorphisms, T_CRPT**: placement in `ProjSys`; `Inst-Emb`
  (Alg.2.D4); `Mod-Corr` (Alg.3.T1) — the **model** certificate.
- **R5 — Persistent invariants**: AOI / spectrum (R5), where `∞ ≠ ∅`.
- **R6 — Reify tower**: `Reify-Def` (Geo.5.D2), the `Reify ⊣ Collapse` placement (Geo.2.T4).
- **Rω — Self-application** (where the subject supports it): the instance's own self-tower.

The instance closes with a **rank-coverage map** (instantiated vs inherited-wholesale per rank, the
latter citing the universal construct) so the rank/label spine is provably complete — no rank is
silently omitted — and an **instance & model certificate**: the subject is a projection system
(`CRPT-Inst` R1.5.D4; in the algebra `CRPT-Inst-18` Alg.1.D1), faithfully embedded (`Inst-Emb`
Alg.2.D4), and — via `Mod-Corr` (Alg.3.T1) — a model of `T_CRPT`.

## Status

Conventions fixed; build underway. Each instance is CRPT *genuinely applied* (its real structure
read off, not template-filled), specified as a complete rank/label-ordered reification fractal, audited
(anchors/labels/Status↔Sameness; no open questions).

**Built (5):**
- [`computational/CRPT_INST_LAMBDA`](computational/CRPT_INST_LAMBDA.md) — untyped λ-calculus.
  **Mixed**; the **PA-FixNF fork** (Ω): Λ_lab (Ω persistent, F\*) vs Λ_raw (Ω convergent, E), both
  proved. Church–Rosser in full; corrected kernel six-class E/B/C.
- [`type_theoretic/CRPT_INST_STLC`](type_theoretic/CRPT_INST_STLC.md) — simply-typed λ→.
  **Pure-WF** (SN); PA-FixNF *forced true* (fork collapses, Ω untypable); ∞ = ∅; self-application
  obstructed (no polymorphism).
- [`physical/CRPT_INST_SHIFT`](physical/CRPT_INST_SHIFT.md) — the full shift (symbolic dynamics).
  **Mixed, persistent-dominant**; PA-FixNF *forced absent* (constants are unavoidable self-loops);
  NWF class **C\*** (F\* empty) — the mirror of λ; self-similar self-application.
- [`mathematical/CRPT_INST_GROBNER`](mathematical/CRPT_INST_GROBNER.md) — polynomial reduction mod a
  Gröbner basis. **Pure-WF** with rich canonical forms (class E = the quotient ring R/I); **PA-Conf is
  the characteristic axiom** (⟺ Gröbner, Buchberger), and the **scoped-confluence** option makes
  Buchberger's algorithm a confluence completion.
- [`mathematical/CRPT_INST_COLLATZ`](mathematical/CRPT_INST_COLLATZ.md) — the Collatz map.
  **Pure-NWF** with **Fix = ∅** (PA-FixNF vacuous, no period-1); CRPT *locates the open Collatz
  conjecture* as "Pers is uniformly Tier-2 SC-4 with CPD 3, attractor [1-2-4]" (unconditional vs
  conjecture-conditional facts flagged throughout).
- [`categorical/CRPT_INST_LOCALIZATION`](categorical/CRPT_INST_LOCALIZATION.md) — reflective
  localization (L ⊣ ι). **Pure-WF, depth ≤ 1** ("boundary-only" tower, classes **E + B only, no C**);
  the projection operator **is an idempotent reflector**, and the instance's adjunction **coincides
  with the tower's Reify ⊣ Collapse** (Loc.6). Examples: Ab⊂Grp, Sh⊂PSh.
- [`set_theoretic/CRPT_INST_AFA`](set_theoretic/CRPT_INST_AFA.md) — non-well-founded sets (Aczel).
  **Pure-WF under bisimulation collapse**; **PA-Bisim is the identity** (anti-foundation, replaces
  extensionality) and **PA-CoInd is load-bearing** (the solution lemma) — the first instance where
  both are central; non-well-foundedness lives in the *objects* (Ω = {Ω}), not the dynamics.

These span the **profile space** — pure-WF (λ→, GB, Loc, AFA), Mixed (λ), persistent-dominant (shift),
pure-NWF (Col) — all **PA-FixNF** modalities (forced-true / choice / forced-absent / vacuous), and put
*different axioms in the lead*: PA-WN (λ→), PA-Conf (GB, + scoped confluence), PA-NWF (Col), **PA-Bisim
& PA-CoInd** (AFA), and the **projection-as-adjunction** (Loc). Categories covered: categorical,
computational, mathematical, physical, set_theoretic, type_theoretic (**6 of 7**).

**Remaining category:** cognitive (e.g. a Bayesian predictive-processing / free-energy model — belief
states projecting toward equilibrium, with limit-cycle persistence). Further candidates: well-founded
ZFC, Turing machines (undecidable aspects), final coalgebras / process calculi.

Legacy source (read-only reference, do not port):
`/home/duby229/Documents/CRPT/crpt-2/crpt/2_instantiation/`.
