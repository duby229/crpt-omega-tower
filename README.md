# CRPT ω-Tower

A self-contained formal development of **CRPT** (Compositional Recursive Projection Theory):
a projection-axiom framework over a two-aspect substrate (convergent ↓_M and persistent
∞_M), with canonical-form theory, horizon classification, an observer architecture, instance
algebra, a categorical self-structure, the Reification/Tower construction, and a self-application
level (Rω) in which the theory is applied to itself.

## Status

**v1.0.0-rc7** — release candidate. rc7 resolves the external-review findings: the tower-growth trichotomy (`Twr-Growth`), the completed axiom matrix, the repaired instance algebra (partial meet; honest product; composition deleted), the scoped observer naturality with its preservation profile, the five-status provenance system, the PA-namespace discipline, the rank stratification and the ranks-versus-levels duality (`Rank-vs-Level`), and the text-artifact repairs (mojibake, tildes, R0 anchors). rc6: The projection-axiom basis, the WF/NWF duality, and the
categorical self-structure are audited for internal consistency (cross-references, labelling,
axiom-count, and proof rigor). rc6 applies CRPT to its own specification: the new
Self-Sectioning theory (Rω.8) reads the spec as a pure-WF CRPT instance whose sections are
fibers of the Source-anchor projection, with boundary soundness decided by the theory's own
horizon predicates and reprise sections emptied by `F=∅`; the section set is re-drawn
accordingly (new topology-interface section R1.7; R3.8 retired; R4.5's category laws proved;
Reification-sibling criteria stated), labels are normalized to the fiber structure, every
cross-reference is a validated hyperlink, and a final correctness audit supplied all missing
proofs, sources, and synopses. rc4 derived the observation labelling from PA-Prod, restated
PA-Reach as its meaning with realization theorems, and resolved the two-mode question. rc3
and rc2 established the labelled bisimilarity, aspect-aware equivalences, rendering, and the
instance-neutral, legacy-free, engine-free presentation.

## Reading order

Start with the front matter, then the ranks in order:

1. [Preface](CRPT_OMEGA_TOWER_PREFACE.md) — informal orientation
2. [Reading Guide](CRPT_OMEGA_TOWER_READING_GUIDE.md) — suggested paths by background
3. [Index](CRPT_OMEGA_TOWER_INDEX.md) · [Global Map](CRPT_OMEGA_TOWER_GLOBAL_MAP.md) · [Common Pitfalls](CRPT_OMEGA_TOWER_COMMON_PITFALLS.md)
4. Ranks: [R0](CRPT_OMEGA_TOWER_R0.md) · [R1](CRPT_OMEGA_TOWER_R1.md) · [R2](CRPT_OMEGA_TOWER_R2.md) · [R3](CRPT_OMEGA_TOWER_R3.md) · [R4](CRPT_OMEGA_TOWER_R4.md) · [R5](CRPT_OMEGA_TOWER_R5.md) · [R6](CRPT_OMEGA_TOWER_R6.md) · [Rω](CRPT_OMEGA_TOWER_Rω.md)

## Reference

- [Theorem & Definition Index](CRPT_OMEGA_TOWER_THEOREM_INDEX.md) — every labelled item by level, with tags
- [Definitions Index](CRPT_OMEGA_TOWER_DEFINITIONS_INDEX.md)
- [Release Notes](CRPT_OMEGA_TOWER_RELEASE_NOTES.md)

## Conventions

Every formal item carries a stable label `L⟨level⟩.⟨section⟩.⟨kind⟩⟨n⟩` (e.g. `R1.2.Ax1`,
`R2.3.T9`) and a short tag (e.g. `` `PA-WN` ``, `` `WF-NWF-Dual` ``). Cross-references cite
both, as `` `Tag` (Label) ``, and every cross-reference is a **hyperlink** to the cited
construct's subsection (projection axioms are cited without backticks, `PA-X (Label)`,
likewise hyperlinked). Labels are placed by the fiber discipline of [`Self-Sect` (Rω.8.T1)](CRPT_OMEGA_TOWER_Rω.md#sections-are-fibers):
a construct lives in the section of its primary Source anchor, and the section map
(CRPT_OMEGA_TOWER_SECTION_MAP.md) records the resulting census. Every construct carries
one of five provenance **statuses** ([`Status` (Rω.8.D3)](CRPT_OMEGA_TOWER_Rω.md#the-status-classification)) — Imported (exact transport),
Specialized (import restricted to a CRPT domain), Reframed (maximal import + minimal
stated delta, with a Reframing Note), Derived (composition of priors, with its chain),
Novel (genuinely new, with a Novelty Note crediting its basis) — each with a mandatory
body obligation, auditable by census. The PA-* tag namespace is reserved for the nine
projection axioms ([`Ax-NS` (R1.2.R2)](CRPT_OMEGA_TOWER_R1.md#pa-namespace-discipline)).
