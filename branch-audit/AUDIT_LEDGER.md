# CRPT Branch Audit Ledger

## What Typechecking Establishes

A successful compile/typecheck means only that the proof term is accepted by that checker for the encoded definitions and assumptions in that source file. It does **not** by itself establish that the encoding matches CRPT's intended calculus, that assumptions are justified, that the theorem states the intended claim, or that the result is mathematically correct for the project. Audit each proof against its source specification, definitions, hypotheses, imports/axioms, and intended semantics; treat checker success as necessary evidence, never as the correctness verdict.

## Scope and Method

The audit distinguishes three experimental snapshots:

| Branch | Commit | Role under review |
| --- | --- | --- |
| RC8 (`main`) | `8b35222` | Released baseline |
| RC9 (`feat/rc9-import-substrate`) | `dba4b76` | Experimental mathematical revisions |
| RF (`feat/reification-fractal-port`) | `6abc13c` | Experimental operational/fractal interpretation |

CRPT is framed as compositional recursive projection calculus, with semantics at level `n` becoming syntax at level `n+1`. Its categorical nature is part of the already-defined theory, and the tower's ω-category is an established construction. Batch 7 audits how the RF reification-fractal interpretation integrates with those structures; it does not reopen their foundational status. Coalgebraic extensions and other individual theorems retain their own proof obligations. No branch is presumed correct, and proof files are evidence to audit rather than conclusions by themselves.

**Preservation record:** The repository-HEAD R6 document used as the audit baseline is retained verbatim at [CRPT_OMEGA_TOWER_R6_HEAD_ARCHIVE.md](CRPT_OMEGA_TOWER_R6_HEAD_ARCHIVE.md). Candidate constructions and earlier proof proposals from that baseline remain available there and, where relevant, are represented as under-review items in the current R6 document.

Status labels:

- **Text-confirmed:** a contradiction, tautology, or scope statement is visible in the cited source text.
- **Candidate correction:** a branch proposes a change that still needs mathematical review.
- **Unverified:** requires checking proof-engine output or a derivation/counterexample.
- **Deferred:** the source itself explicitly leaves the result for another rank or later work.

## Environment and Proof Status

- Clean local worktrees are in `branch-audit/rc8`, `branch-audit/rc9`, and `branch-audit/rf`.
- RC9 proof source files are checked in temporary copies under WSL, not in the branch worktrees. Lean 4.29.0 completed with no errors (two linter warnings); Agda 2.8.0 exited successfully in safe mode. Agda 2.8.0 is newer than the README pin 2.6.4.3. These establish checker acceptance only, not mathematical correctness or fidelity to CRPT.
- Rocq 9.2.1 with Rocq stdlib 9.2.0 compiled the RC9 `.v` file successfully; its `Print Assumptions` output repeatedly reported “Closed under the global context.” This is likewise checker acceptance for the encoded source, not a correctness verdict.
- **Not checked:** RF's copied proof files against RF's changed specifications; the three checkers are not independent validations of the same theorem because their source formalizations may differ.
- RC9 `proofs/README.md` describes three formalizations, but its explicit completion bullet certifies R0.1 only and names R1 instance bridges as deferred. The proof source files contain further deferred-by-nature registries.
- RF `proofs/README.md` explicitly says its three proof files are copied from the omega-tower source and are not updated for RF. They cannot certify RF-specific claims as written.
- **Unverified:** the completeness, soundness, and scope of all proof-engine results, including RC9's claims that later ranks compiled green. Reproduce each engine run in a compatible environment and match each theorem to the exact branch specification before upgrading its status.

## Batch 1: Projection and Reification Horizons

### B1-01 — RF one-step reduction versus canonical projection

**Status:** Text-confirmed inconsistency; corrected horizon consequences unverified.

RF's FMA definition removes the last atom in one step, while its canonical form is obtained by iterating that step to the first atom. Geo.14 later describes `rho_Reify(M)(t)` as the first atom in one step. These are distinct maps. If `rho` is the one-step rewrite operator, the Geo.14 fiber and depth calculations must be redone from the prefix-after-removing-last definition; if it is the normal-form projection, Geo.14 must distinguish that map from one-step reduction and recompute its fixpoints/axioms accordingly.

Evidence: [RF_Geometry.md](rf/RF_Geometry.md#L1072), [RF_Geometry.md](rf/RF_Geometry.md#L3023), [RF_AUDIT_v2.md](rf/RF_AUDIT_v2.md#L84).

**Next check:** choose and state the intended one-step operator and normal-form map separately; derive their fibers, fixed points, orbit depth, `H_S`, `H_I`, and classes for the smallest alphabets (one atom and two atoms), then verify the claims independently.

### B1-02 — RC9 separates fiber and one-step horizons

**Status:** Candidate correction; not independently proved in this audit.

RC9 distinguishes total-canonical-fiber ramification `H_S` from one-step-kernel ramification `H_K`, then bases the invariant horizon and class partition on `H_K`. This distinction appears relevant to RF because the RF reification argument moves between a one-step rewrite and its iterated normal form. It should be evaluated against the intended CRPT calculus, not copied solely because it is newer.

Evidence: [RC9 CRPT_OMEGA_TOWER_R0.md](rc9/CRPT_OMEGA_TOWER_R0.md#L351).

**Next check:** construct finite countermodels for the proposed implication/refinement claims, including a non-idempotent projection and a linear orbit with no one-step sibling.

### B1-03 — RF `Sig-Dep` as stated

**Status:** Text-confirmed tautology; intended stronger claim unverified.

RF states that equal orbit signatures imply equal derivation heights while explicitly including derivation height as a component of that signature. The displayed implication follows by tuple equality and does not establish a derived invariant. Its novelty note describes a different claim about determining `H_I`; that claim needs its own exact statement and proof.

Evidence: [RF_Horizon.md](rf/RF_Horizon.md#L252) and [RF_AUDIT_v2.md](rf/RF_AUDIT_v2.md#L394).

## Batch 2: Persistence and CPEP

### B2-01 — Persistent witnesses must not be projection fixpoints

**Status:** RC9 identifies a real RC8 witness defect; full witness validity unverified.

RC8's `M_cohere`/`M_absorb` examples call `ρ`-fixed elements persistent, although persistence is defined by never reaching a projection fixpoint. RC9 replaces these with 2-cycles, which avoids that direct contradiction and is the right kind of candidate witness. This local repair does not establish that either example satisfies all the PA-* assumptions or the revised CPEP definition.

Evidence: [RC8 R3.7](rc8/CRPT_OMEGA_TOWER_R3.md#L1167), [RC9 R3.7](rc9/CRPT_OMEGA_TOWER_R3.md#L1189).

**Next check:** verify each example against the exact projection/reduction/structural-relation axioms, bisimulation, orbit-invariant definition, and permitted finite-support perturbations. In particular, verify the required relation inclusion and that changing the projection at the chosen point preserves every stated instance condition.

### B2-02 — RC9 changes the meaning of CPEP

**Status:** Text-confirmed semantic change; intended property unresolved.

RC8 describes CPEP as stability under **every** perturbation. RC9 instead requires that **each convergent non-fixpoint admit some coherent perturbation** into the persistent aspect with a matching canonical destination. Those quantifiers and obligations are not equivalent. The cycle repair cannot by itself justify changing the definition; determine which property matches CRPT's intended operational meaning, then state and assess it consistently across prose and formalizations.

Evidence: [RC8 CPEP](rc8/CRPT_OMEGA_TOWER_R3.md#L1144), [RC9 CPEP](rc9/CRPT_OMEGA_TOWER_R3.md#L1164).

### B2-03 — CPEP independence is deferred by the proof sources

**Status:** Text-confirmed deferral; theorem unverified.

RC9 states `CPEP-Ind` in the specification, but each of its Lean, Rocq, and Agda deferred-item registries lists the independence theorem and its two witness instances as deferred. The R3.7 formalized core defines perturbations/CPEP and proves the reflective/absorbing implications; those implications do not prove independence. Thus this is an open proof obligation, not three independent machine-checked confirmations.

Evidence: [Lean deferred registry](rc9/proofs/CRPT_OMEGA_TOWER.lean#L3186), [Rocq deferred registry](rc9/proofs/CRPT_OMEGA_TOWER.v#L2846), [Agda deferred registry](rc9/proofs/CRPT_OMEGA_TOWER.agda#L2696).

## Batch 3: Persistent Class Partition

### B3-01 — Distinguish logical exhaustiveness from class inhabitation

**Status:** Text-confirmed proof-scope gap; the intended theorem reading needs clarification.

RC9's formal `nwfSixClass_exhaustive` is a case split on three predicates plus `H_I* -> H_S*`; `classFstar_empty` separately rules out `F*`. This establishes a partition and excludes one combination. It does not construct models witnessing that each of `A*`–`E*` is achievable. The specification synopsis says “Five non-empty classes remain,” while its table describes non-empty conditions. If that means five *possible* classes, provide a witness for each; if it means five inhabited classes in every substrate, that is a stronger claim and appears inconsistent with the conditional table.

Evidence: [RC9 R5.4 partition synopsis](rc9/CRPT_OMEGA_TOWER_R5.md#L2184), [RC9 Lean proof/status](rc9/proofs/CRPT_OMEGA_TOWER.lean#L4641), [RC9 Lean status registry](rc9/proofs/CRPT_OMEGA_TOWER.lean#L4688).

**Next check:** state whether the theorem is (a) a per-substrate exhaustive partition, (b) a count of logically possible classes, or (c) a realizability result across the class of substrates. Prove only that statement; for (c), give separate explicit models satisfying the required axioms for each inhabited class.

### B3-02 — RF's `D*` argument changes the periodicity notion mid-proof

**Status:** Text-confirmed inconsistency; corrected classification unverified.

RF first describes `D*` using an actual period-`p ≥ 2` orbit, then observes that points in the same orbit share a destination and may be co-siblings. It subsequently considers assigning those points distinct orbital-position depths to place them in `E*`. This conflicts with earlier statements that co-derivation-height is zero on the cycle, and the supposed `D*` witness is conditional on excluding orbit-mates that the preceding construction makes co-siblings. The proposed class occupancy therefore cannot be accepted until `CPer`, co-fiber membership, and `d_M^∞` are defined consistently.

Evidence: [RF Hor.4.T1](rf/RF_Horizon.md#L2177), [RF D* discussion](rf/RF_Horizon.md#L2185), [RF proposed resolution](rf/RF_Horizon.md#L2205).

**Next check:** choose whether periodicity means an actual cycle or a period-1 cycle in the bisimulation quotient; define the canonical destination and co-depth for cycle points and transient points; enumerate finite quotient examples and recompute `H_S*`, `H_I*`, and `H_O*` directly.

## Batch 4: Substrate and Projection-System Types

### B4-01 — RF swaps the substrate topology for the projection operator

**Status:** Text-confirmed type inconsistency; intended representation unresolved.

RF defines `Sub` as `(𝒰, →_ρ, →_σ, 𝒯)`, with the fourth component a topology. Its Kernel `PS-Def` then says a projection system is a substrate `(𝒰_M, →_ρ, →_σ, ρ_M)`. The Algebra-layer `PS-Def` repeats that tuple, despite its synopsis still describing the topology-bearing substrate. Geo.5 defines `Reify(M)` using the same operator-in-fourth-slot tuple. As written, these tuples do not satisfy the stated substrate type; the reification also has no topology component even though topology is used elsewhere for persistent-limit claims. RC9 keeps the substrate and projection operator distinct: R1.8 adds `ρ_M` to a fixed substrate.

Evidence: [RF substrate definition](rf/RF_Kernel.md#L34), [RF Kernel PS-Def](rf/RF_Kernel.md#L1264), [RF Algebra PS-Def](rf/RF_Algebra.md#L40), [RF Reify definition](rf/RF_Geometry.md#L1128), [RC9 operator introduction](rc9/CRPT_OMEGA_TOWER_R1.md#L1956).

**Next check:** decide whether a projection system consists of a topology-bearing substrate plus a separate `ρ_M`, or whether RF intentionally removes/replaces `𝒯`. Then repair the type signatures and audit all theorems that rely on topology, limits, or persistent destinations. Do not treat the tuple change as merely notation.

### B4-02 — Reification carrier is non-empty words, not a monoid as stated

**Status:** Text-confirmed specification inconsistency shared by RC9 and RF; intended algebra unresolved.

RC9's universal `TowerReify` and RF's FMA set-builder both use words of length `n ≥ 1`. That carrier under concatenation is a free semigroup, with no empty word/unit. RF's FMA synopsis nevertheless explicitly includes the empty word `ε`, while its set-builder excludes it and a later terminology note calls the actual carrier a free semigroup. This affects any use of a monoidal unit, unit laws, the stated free-monoid universal property, and the grading `depth = n−1` if `n=0` is admitted.

Evidence: [RC9 TowerReify carrier](rc9/CRPT_OMEGA_TOWER_R0.md#L749), [RF FMA synopsis](rf/RF_Geometry.md#L1006), [RF FMA semigroup note](rf/RF_Geometry.md#L1042), [RF FMA projection](rf/RF_Geometry.md#L1072).

**Next check:** choose explicitly between the free semigroup of non-empty words and the free monoid including `ε`. For a monoid, define the projection, fixed-point status, depth, and structural relation on `ε`; for a semigroup, remove unit/monoid claims and audit any categorical construction that requires a unit.

### B4-03 — RC9 and RF choose opposite strip directions

**Status:** Text-confirmed branch divergence; mathematical consequences require separate proofs.

RC9's universal reification removes the first atom (`a₁a₂…aₙ ↦ a₂…aₙ`), so its iterated normal form is the last atom. RF removes the last atom (`a₁…aₙ ↦ a₁…aₙ₋₁`), so its normal form is the first atom. Both are candidate deterministic rewrite strategies, but they induce different canonical forms, fibers, horizons, and structural relations. RF must not inherit RC9 reification or horizon theorems solely by naming the construction `Reify`.

Evidence: [RC9 left-strip operator](rc9/CRPT_OMEGA_TOWER_R0.md#L752), [RF strip-last operator](rf/RF_Geometry.md#L1072), [RF first-atom normal form](rf/RF_Geometry.md#L1074).

**Next check:** formalize both choices on words of lengths 1–3, compute iterates/fixpoints/normal forms and fibers, and re-prove the RF-specific horizon and tower properties for the chosen direction.

### B4-04 — RF's Reify functor applies an underlying map to quotient atoms

**Status:** Missing well-definedness construction; functor claim not yet established as written.

RF defines a projection morphism's underlying function as `Φ_U : 𝒰_{M₁} → 𝒰_{M₂}`. It separately defines `Q_M = ↓_M/≃_M`, then states `Reify(Φ)(a) := atom(Φ(a))` for `a ∈ Q_{M₁}`. In the displayed types, `a` is an equivalence class, not an element of `𝒰_{M₁}`, and no induced map on quotient classes is defined. A lift such as `[x] ↦ [Φ_U(x)]` would need proofs that it is representative-independent and that its image belongs to `Q_{M₂}`; the current functor proof does not show those obligations.

Evidence: [RF PM-Def underlying-map type](rf/RF_Algebra.md#L213), [RF quotient map](rf/RF_Geometry.md#L147), [RF Reify map on atoms](rf/RF_Geometry.md#L678).

**Next check:** define the induced quotient map explicitly and prove convergence/image closure plus representative independence from PM-Def. Then prove preservation of the reification reduction and projection, followed by identity/composition on the quotient map.

## Batch 5: Core Quotient and Reification Semantics

### B5-01 — RC9 local observability does not establish global quotient factorization

**Status:** Text-confirmed scope gap; the three formalizations establish only the local fiber statement.

RC9 defines observability at a particular `x` as constancy on `L_π(x)`. R0.1.T1(c) then says this is equivalent to `I` factoring through the quotient `𝒰/≃_π`. A function on `𝒰` factors through the quotient only when it is constant on every equivalence class in the quotient domain; constancy on the one fiber of `x` is insufficient. For example, an invariant can be constant on `x`'s fiber and vary within a different fiber. The quotient also needs to be understood over `Conv(π)`, where `≃_π` is an equivalence relation, or explicitly as a quotient of the PER.

The proof text jumps from constancy on `[x]` to factorization through the whole quotient. RC9's Lean, Rocq, and Agda statements formalize only `Observable(I,x) ↔ I is constant on L_π(x)`; none establishes the global factorization claim. This is a spec-scope issue rather than a checker failure.

Evidence: [RC9 theorem statement](rc9/CRPT_OMEGA_TOWER_R0.md#L116), [RC9 theorem proof](rc9/CRPT_OMEGA_TOWER_R0.md#L134), [Lean statement](rc9/proofs/CRPT_OMEGA_TOWER.lean#L233), [Rocq statement](rc9/proofs/CRPT_OMEGA_TOWER.v#L228), [Agda statement](rc9/proofs/CRPT_OMEGA_TOWER.agda#L308).

**Next check:** decide whether R0.1.T1(c) is only a local constancy theorem or a global quotient-factorization theorem. For a global result, require constancy on every fiber in the quotient domain and state the quotient domain precisely; then align all three formalizations with the chosen statement.

### B5-02 — RF's reified reduction relation removes arbitrary suffixes

**Status:** Text-confirmed mismatch between the relation definition, the stated one-atom strategy, and the claimed unique split.

RF says every non-atomic word has a unique pair `(t₁,t₂)` with `t = t₁·t₂`, then defines `t →_ρ^Reify t'` when `t = t₁·t₂` and `t' = t₁`, describing this as stripping the last atom. In the free semigroup, a length-three word `abc` has at least two non-empty splits: `a·bc` and `ab·c`. As written, the relation therefore includes both `abc → a` and `abc → ab`. The separately defined function `ρ_FMA` removes exactly one final atom, yielding `ab`. Thus the relation is not the claimed single-atom deletion relation, and `FMA-UD`'s unique-pair claim is false as stated. C1 only requires the selected operator step to be present; it does not make the relation deterministic, despite the nearby “exactly one projection step” description.

Evidence: [RF FMA-UD](rf/RF_Geometry.md#L1036), [unique-pair statement](rf/RF_Geometry.md#L1054), [one-atom `ρ_FMA`](rf/RF_Geometry.md#L1072), [C1/C3 proof description](rf/RF_Geometry.md#L1088), [Reify relation definition](rf/RF_Geometry.md#L1132).

**Next check:** define `→_ρ^Reify` directly as deletion of exactly the final atom if that is intended, and replace the arbitrary unique-split claim with the canonical prefix/last-atom decomposition. If arbitrary suffix deletion is intended instead, revise the strip-one-step and determinism descriptions and recheck the reduction, horizon, and confluence results against that relation.

### B5-03 — RC9 universal infinity duality maps persistent points into a convergent quotient

**Status:** Text-confirmed domain gap in the definition and proof; the universal duality theorem is not established as written.

RC9 defines the reified generators as `𝒰/≃_π`, where `≃_π` is reflexive only on `Conv(π)` and persistent elements have empty fibers. In `Inf-Dual-U` (b), however, a persistent `y` and every point in its non-terminating orbit are sent through `ι : 𝒰 → 𝒰/≃_π` as fiber classes. That map has no defined value on those elements under the preceding quotient definition. Part (a)'s proof also says distinct elements of one fiber yield distinct quotient atoms, although quotienting by `≃_π` identifies all elements of that fiber. Its unbounded-depth conclusion may have another route (repeating a single generator), but the displayed proof does not provide it.

Evidence: [RC9 reification carrier](rc9/CRPT_OMEGA_TOWER_R0.md#L749), [persistent-domain claim](rc9/CRPT_OMEGA_TOWER_R0.md#L775), [map `ι` and proof](rc9/CRPT_OMEGA_TOWER_R0.md#L784), [partial-equivalence domain](rc9/CRPT_OMEGA_TOWER_R0.md#L59).

**Next check:** define the quotient domains explicitly: convergent fiber classes for `Q`, and a separate persistent orbit quotient if persistent trajectories are to be represented. Give the structural map on that domain, then re-prove each direction of the duality. For horizontal-to-vertical, state whether unbounded depth follows from repeated generators or from a different carrier construction.

### B5-04 — RF's decrement example does not have a countable query signature

**Status:** Text-confirmed example error.

RF states that `M₀ = ℕ` with decrement has `Q_M = ℕ`, as an example of a countably infinite query signature. But the RF kernel gives the decrement operator as `ρ_M(n) = max(n−1, 0)`. Its only fixpoint is `0`; under RF's own identity `|Q_M| = |Fix(ρ_M)|`, this instance has a one-element query signature. The cardinality claim about free words may be correct for a countably infinite generator set, but this cited instance does not supply one.

Evidence: [RF query-signature/fixpoint identity](rf/RF_Geometry.md#L202), [RF countable-signature example](rf/RF_Geometry.md#L2898), [RF decrement definition](rf/RF_Kernel.md#L1028).

**Next check:** replace the example with an explicitly defined instance having countably many fixed points (for example, identity projection on `ℕ`, if it satisfies the intended instance profile), or compute and report the actual `Q_M` for the chosen decrement model.

### B5-05 — RF's strict-tower cardinality proof fails at successive levels

**Status:** Text-confirmed proof gap; strict non-isomorphism of the tower remains unverified.

Geo.13.T2 claims `FMA(FMA(Q))` is strictly larger than `FMA(Q)` and uses that inequality to rule out an isomorphism between successive tower levels. The same file states that FMA over any finite non-empty generator set is countably infinite, and FMA over a countably infinite generator set is also countably infinite. Therefore, for finite or countably infinite `Q`, both successive universes have cardinality `ℵ₀`; for infinite `Q` more generally, finite words have the same cardinality as `Q`. Cardinality does not rule out the asserted bijection. This does not establish that the levels are isomorphic; it means the stated proof has not excluded it. The theorem also concludes that no two levels `Mₙ` and `Mₖ` are isomorphic, while the contradiction argument only addresses an adjacent-level isomorphism.

Evidence: [RF Tower-Inf claim](rf/RF_Geometry.md#L2837), [successive-level cardinality step](rf/RF_Geometry.md#L2860), [finite and countable FMA cardinalities](rf/RF_Geometry.md#L2896), [non-adjacent theorem statement](rf/RF_Geometry.md#L2848).

**Next check:** replace the cardinality argument with a structural invariant that is proved to differ between levels, or weaken the claim to the actual scope that can be established. Treat non-adjacent non-isomorphism separately and show how it follows from the invariant.

### B5-06 — RF's single-query reification is not a successor projection system

**Status:** Text-confirmed operator-direction and scope gap.

For one generator `q`, the RF word carrier is `{q, q², q³, …}` and the stated `ρ_FMA` strips the last atom, so `q` is fixed and each longer word maps to the preceding length. This is a predecessor-with-a-fixedpoint system (isomorphic to `n ↦ max(n−1,0)` under a suitable indexing), not the successor map `n ↦ n+1`, which has no fixed point. Also, `|Q_{M₀}| = 1` alone does not imply `M₀` is isomorphic to that word system: many distinct elements may share the same canonical class, so the base carrier and its relations need not match the reified carrier.

Evidence: [RF one-generator word projection](rf/RF_Geometry.md#L1072), [RF single-query isomorphism claim](rf/RF_Geometry.md#L2877), [RF use of `n ↦ n+1` as persistent](rf/RF_Persistence.md#L2037).

**Next check:** define the intended one-generator base instance and the indexing bijection explicitly. Prove operator and relation preservation for that instance; do not infer an isomorphism for all bases from `|Q_M| = 1` alone.

## RF2 Resolution Review

These are repair options, not edits to the specifications. The selected directions below remain candidates until their effects on dependent theorems and all three proof files have been checked.

### B5-01 — Local and global quotient claims

- **Option A:** Keep `Observable(I,x) ↔ I is constant on Lπ(x)` as the local theorem, and state quotient factorization separately as a global theorem over `Conv(π)`.
- **Option B:** Strengthen R0.1.T1(c) so its hypothesis says `I` is constant on every convergent fiber; conclude global factorization.
- **Option C:** Retain a local factorization claim, but explicitly factor the restriction `I|Lπ(x)` through the single quotient class `[x]`, rather than the whole quotient.

**Preferred direction:** A plus C: preserve the useful local equivalence, make its quotient reading local, and add a separate global universal-property theorem. Formalize the global map through the canonical-form representatives of `Conv(π)` and state their bijection with the quotient classes. This keeps the local theorem proved in all three existing files while making the broader claim explicit and testable.

**RF2 status:** The spec revision narrows T1(c) to the local theorem and adds T4 for global factorization through canonical-form representatives. Lean, Rocq, and Agda statements are synchronized in their monolithic files. The Lean and Agda checkers and Rocq 9.2.1 all completed successfully on the RF2 proof files after correcting the Agda pair projection name.

### B5-02 — RF reified reduction

- **Option A:** Define the reduction edge as deletion of exactly one final atom, matching `ρ_FMA` and the stated word depth.
- **Option B:** Keep the current all-proper-prefix relation; describe it as arbitrary nonempty suffix deletion, drop the unique binary split and one-step determinism claims, and recheck confluence and all horizon results.
- **Option C:** Keep the binary concatenation definition but constrain `t₂` to be exactly one atom; this is equivalent to Option A and supplies a unique prefix/last-atom split.

**Preferred direction:** A, with C as its explicit decomposition form. The port consistently describes one atom removed per projection step, so the relation should say that directly. Re-prove the relation-level axioms after the change; do not assume that matching the total operator alone is enough.

### B5-03 — Persistent trajectories in reification

- **Option A:** Restrict the universal theorem to convergent elements and remove the persistent-orbit encoding claim.
- **Option B:** Add a distinct persistent orbit quotient `Q∞` with an explicit equivalence and map, then define how `Q∞` participates in the reified carrier and structural relation.
- **Option C:** Use raw persistent states as generators. This preserves pointwise trajectory data but changes the quotient-based abstraction semantics.
- **For part (a):** either derive unbounded word depth from a repeated nonempty generator, or redesign the generator carrier if distinct members of a single fiber are intended to remain distinct atoms.

**Preferred direction:** Keep `Q` for convergent canonical classes and investigate Option B for persistent trajectories, since RF already introduces a separate persistent orbit quotient. Do not accept the current `ι(y)` claim until the quotient, equivalence, and induced structural map are fully defined. The claimed horizontal-to-vertical mechanism remains open because quotienting a fiber removes distinctions among its members.

### B5-04 — Countable query-signature example

- **Option A:** Replace the decrement example with the identity operator on `ℕ` and an empty reduction relation, so each element takes C1's fixed-normal-form branch. Under the PA-WN/PA-Conf scope used for Reify, its fixed points and query classes are countable.
- **Option B:** Keep decrement and correct its query signature to a singleton, placing the example under the finite case.
- **Option C:** Supply another explicit projection with countably many fixed points and verify its declared profile.

**Preferred direction:** A if the example is meant only to witness a countably infinite `Q_M`; B if the decrement model itself is the point. State its axiom profile alongside the example.

### B5-05 — Strict tower claim

- **Option A:** Prove a structural invariant that distinguishes every pair of levels, including non-adjacent levels.
- **Option B:** Weaken the theorem to existence of the iterated sequence and separately state only those growth properties that can be proved.
- **Option C:** Restrict to cases where a verified invariant distinguishes levels; cardinality alone cannot establish the general claim after the first construction.

**Disposition:** No choice yet. Audit candidate invariants and test the one-generator and finite-generator cases before retaining any strict non-isomorphism claim.

### B5-06 — Single-query tower

- **Option A:** Correct “successor” to the predecessor-with-a-fixedpoint operator induced by strip-last; state an isomorphism only for a specifically defined base model.
- **Option B:** Change the RF operator to successor. This would remove the fixed atom and conflict with the stated terminating reification behavior, so it is not currently viable under the existing design.
- **Option C:** Keep only the cardinality fact `FMA({q})` is countably infinite and remove the projection-system isomorphism claim.

**Preferred direction:** A, with C as the minimum claim if no matching base model is intended. Verify all maps preserve the projection and structural relations before asserting an isomorphism.

## Batch 6: Current RF2 Reconciliation

The preliminary batch file was checked against the current RF2 specification, not adopted wholesale. Entries B6-01–B6-09 below preserve the preliminary numbering and record whether its claims survive that check. The preliminary file is now superseded by these dispositions.

### B6-01 — Persistent co-sibling degeneracy

**Status:** Partially confirmed; the preliminary conclusion about `H_I*` is too broad.

Current R5.4.D1 defines `H_S*(x)` using `ρ(y) ≃∞ ρ(x)` and excludes only `y ≈ x`. Since `≃∞` is invariant under finite shifts, a non-co-fixpoint `x` has `ρ(x) ≃∞ ρ(ρ(x))`; taking `y = ρ(x)` witnesses `H_S*(x)` when `ρ(x) ≉ x`. This confirms the structural degeneracy for non-co-fixpoints. It does **not** force `H_I*(x)=⊥` uniformly: R5.4.D2 compares `(H_S*, d*_M)`, and `d*_M` is undefined on period-at-least-two tails, while finite pre-co-fixpoint depth can distinguish transient members. The class occupancy conclusions in the preliminary item therefore do not follow as stated.

Evidence: [R5.4.D1–D2](../CRPT_OMEGA_TOWER_R5.md#h_s--structural-co-horizon), [co-depth definition](../CRPT_OMEGA_TOWER_R5.md#h_i--invariant-co-horizon).

**Next check:** Make the signature total or state equality for partial values; then calculate `H_S*`, `H_I*`, and class membership on period-1, period-2, and transient-to-cofixpoint examples.

### B6-02 — AOI₁ classifier kernel

**Status:** Confirmed direction error in the proposed kernel equality.

AOI₁ is the tail-equivalence class of the bisimulation-class orbit trace. Current R2.3.D7 defines `≃∞` by equality of ω-limit sets, and R2.3 explicitly says AOI₁ equality implies `≃∞`, while AOI₁ refines it. Thus `ker(AOI₁)=≃∞` is not justified and is generally too coarse a kernel claim: equal ω-limit support need not give equal tail traces. This is independent of the RF2 quotient-factorization result in B5-01.

Evidence: [AOI₁ definition](../CRPT_OMEGA_TOWER_R5.md#asymptotic-orbit-invariant--level-1), [AOI₁/≃∞ relation](../CRPT_OMEGA_TOWER_R2.md#persistent-orbit-equivalence).

**Next check:** State the classifier codomain and prove the exact relation it classifies; use a pair with equal ω-limit set and unequal trace tails to refute the reverse inclusion.

### B6-03 — AOI refinement order

**Status:** Confirmed specification conflict; strict hierarchy remains unproved.

The body proves AOI₁ equality implies equal OS when both spectra exist. It then claims OS determines OC, but explicitly admits that the Cantor–Bendixson-rank step “requires” a proof and supplies an unsupported appeal to frequency measures. The master synopsis and unified-AOI prose call the levels strictly refining, while the construction also describes later data as computable from AOI₁. These claims cannot all be accepted without precise typed maps and separating witnesses. Stream/classifier equality also does not by itself produce a representative element, as the preliminary note observes.

Evidence: [AOI refinement body](../CRPT_OMEGA_TOWER_R5.md#refinement), [AOI master theorem](../CRPT_OMEGA_TOWER_R5.md#aoi-master-theorem), [unified AOI](../CRPT_OMEGA_TOWER_R5.md#unified-aoi).

**Next check:** Separate functional dependence, injectivity, strict refinement, and representative existence; repair or defer the claimed OS-to-OC implication.

### B6-04 — Horizontal/vertical recovery overclaim

**Status:** Confirmed synopsis/body mismatch and unsupported recovery claim.

R6.5.T2's synopsis says a word's `H_S` is equivalent to the first atom's `H_S` and concludes that the tower inherits the complete horizon structure. Its formal body states fiber collapse and an `H_I` claim; it does not state or prove the synopsis's first-atom equivalence or complete inheritance. R6.9's section purpose explicitly says information lost by horizontal projection is recoverable by ascending, while R6.9.T3 (`Info-Loss`) says the internal structure of a fiber is not recoverable at level n+1 and proves both source elements map to the same atom. R6.9.T1 and R6.9.R1 say the fiber classes become atoms; this preserves distinctions between different fibers, not distinctions within a fiber. R6.9.T7 only defines discernibility in terms of survival under the recursive projection and reification maps. The text supplies no general inverse map reconstructing a source element from its reified image. R6.5.T2(ii) also moves from one kernel's `sig`-uniformity to claims about an entire canonical fiber; those are different domains.

Evidence: [Hor-Reify synopsis and body](../CRPT_OMEGA_TOWER_R6.md#horizon-inheritance-under-reification), [R6.9 purpose and scope](../CRPT_OMEGA_TOWER_R6.md#horizontal-vertical-duality), [Twr-AThesis](../CRPT_OMEGA_TOWER_R6.md#tower-horizon-abstraction-thesis), [Info-Loss](../CRPT_OMEGA_TOWER_R6.md#information-loss-at-the-tower-horizon).

**Next check:** Replace “recoverable” with the exact invariant-preservation/reflection statement intended, or exhibit typed maps and prove source reconstruction under explicit hypotheses. Reprove Hor-Reify's whole-fiber clause from its actual hypotheses.

### B6-05 — Observer triple and invariance

**Status:** Confirmed synopsis/body mismatch; unrestricted invariance is false as written.

R3.1.D5 synopsis names `(O_M, Gate_M, orbit signature)`, while its formal body gives `𝒪(x)=(PV(orbit(x)), H(x), D(x))`. The body also asserts bisimilarity invariance, but its displayed persistent clause weakens equality to an asymptotic comparison and does not supply a relation proving the stated triple invariance. It expressly says only `D` is `≃_M`-invariant and gives examples where `PV` and `H` vary within one `≃_M` class. The synopsis and invariance claims need componentwise types and equivalence domains.

Evidence: [R3.1.D5](../CRPT_OMEGA_TOWER_R3.md#coalgebraic-observable-triple), [PV and horizon variation within a class](../CRPT_OMEGA_TOWER_R3.md#coalgebraic-observable-triple).

**Next check:** Reconcile the triple components and state separate WF/NWF observer codomains and invariance relations.

### B6-06 — WF depth-one horizon boundary

**Status:** Preliminary correction confirmed; full occupancy not audited here.

A fixed point `f` with a depth-one predecessor `a` (`ρ(f)=f`, `ρ(a)=f`) gives `H_S(a)=⊤` because the fiber over `ρ(a)=f` contains both `a` and `f`. Their depths differ, so the stated signature-based `H_I` can be false at `a`; Class B is therefore not ruled out by the depth argument. The stronger claim that all depth-at-least-two cases are uniform needs the exact `H_I` signature and all members of each kernel checked.

Evidence: [H_S and H_I definitions](../CRPT_OMEGA_TOWER_R2.md#structural-horizon-h_s), [class definitions](../CRPT_OMEGA_TOWER_R2.md#independent-boolean-predicates).

**Next check:** Enumerate fibers at depths 0, 1, and at least 2, including fixpoints and branching, and derive each predicate directly.

### B6-07 — Import-first mathematical fidelity

**Status:** Adopted audit constraint; not a theorem finding.

For each RF2 construct, record whether it is Imported, Specialized, Reframed, Derived, or Novel; preserve established names, hypotheses, interpretations, and attribution when semantics are unchanged. A project label is a cross-reference, not a replacement for provenance. Checker acceptance alone does not establish specification fidelity. This constraint governs subsequent batches and does not certify any individual import.

### B6-08 — RF layer order versus dependency order

**Status:** Preliminary graph-based criticism withdrawn; semantic-to-syntax orientation confirmed as the intended construction.

The user's clarification is that the central relation is **semantics at level n becomes syntax at level n+1**. The next-level syntax names quotient classes as generators and composes those generators; it need not retain or expose the lower-level semantic detail inside a class. Consequently, a citation from a universal semantic statement to the later reification syntax can explain or instantiate the analogy without making that syntax a conceptual foundation of the semantics. My scan of labelled `Source:` lines found 27 higher-rank references, but that is only a citation scan and does not establish mathematical dependency, a cycle, or a violation of the intended direction. The preliminary eight-layer claim also does not map directly to this checkout's R0–R6/Rω organization.

The distinction to audit is now: **semantic construction dependency** (what data at n determines the syntax at n+1) versus **proof/presentation reference** (a later encoding that names or illustrates that construction). R6.5's `Reify` and R0.5's universal reification theorem should be read against that distinction. The information-loss result is then expected: syntax at n+1 preserves which semantic equivalence class generated an atom, while forgetting distinctions within that class. A theorem claiming reconstruction of the forgotten internal detail would need an additional structure or map and does not follow from the analogy.

Evidence: [R0 preface](../CRPT_OMEGA_TOWER_R0.md#r0--universal-projection-framework), [R0.5](../CRPT_OMEGA_TOWER_R0.md#r05--universal-inf-dual-reification-and-tower-meta-theorem), [Reify-Def and Fix-Bas](../CRPT_OMEGA_TOWER_R6.md#the-reification-operator), [R6.9](../CRPT_OMEGA_TOWER_R6.md#horizontal-vertical-duality).

**Next check:** Rewrite the dependency diagram as a level transition: semantic quotient/data at n → generators and syntax at n+1. Label any citations to later reification definitions as formalization or instantiation unless their proof genuinely needs them as premises; do not infer a conceptual order from rank labels alone.

### B6-09 — Infinity duality and information types

**Status:** Confirmed domain error and false proof step in R0.5.T1; R6.8 has a separate type/codomain inconsistency.

R0.1.D2 defines `≃_π` as a partial equivalence relation reflexive exactly on `Conv(π)`, with persistent elements having empty fibers. Nevertheless R0.5.T1(b) applies `ι : 𝒰 → 𝒰/≃_π` to a persistent `y` and its whole non-terminating orbit. This map has no quotient-class value there under the preceding definition. Part (a)'s proof also says distinct elements of one fiber give distinct quotient atoms, although `≃_π` identifies all members of that fiber. Its unbounded-depth conclusion may be repaired using arbitrarily long repetitions of one generator, but that is not the proof given. Separately, R6.8's earlier mixed-carrier synopsis and `FMA_∞` name have since been corrected in B7-12; the coinductive carrier, projection, and CPD map remain under specification audit.

The examples establish independence of three notions: `π(n)=0` on `ℕ` has an infinite fiber and every point converges; `π(n)=n+1` has singleton fibers and every point persists. Neither infinite fiber nor persistent orbit alone implies the other. A single nonempty generator in `FMA` can still yield unbounded finite word depth, so that conclusion must be proved by repetition, not distinct fiber atoms.

Evidence: [PER/fiber domain](../CRPT_OMEGA_TOWER_R0.md#fiber-and-observable-equivalence), [Inf-Dual-U](../CRPT_OMEGA_TOWER_R0.md#universal-inf-dual), [Reify∞ carrier](../CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification), [Q_M*](../CRPT_OMEGA_TOWER_R6.md#nwf-abstraction-classes-become-periodic-substrate).

**Next check:** Give R0.5(b) a separately typed persistent quotient and induced structural map, or restrict the theorem to `Conv(π)`. Normalize the R6.8 carrier notation and prove the constructors/maps on the stated coproduct or union.

## Batch 7: Porting the Reification-Fractal Interpretation

**Purpose:** Reconcile the RF branch's interpretation with RF2's formalization. RF is an interpretation of the geometry produced by compositional recursive projection; this audit is not a branch merge. The organizing transition is semantic quotient/data at level `n` becoming generators and compositional syntax at level `n+1`. The next-level syntax preserves class identity and composition while omitting internal distinctions within a class.

**Organization:** Items proceed from the semantic input, through syntax and its projection, to repeated reification and the geometric interpretation. Evidence labels identify the RF source branch `feat/reification-fractal-port` and current RF2 files. Batch 7 is an audit record; it does not itself revise the specifications.

### B7-01 — Semantic quotient becomes next-level syntax

**Status:** Core interpretation ports directly; scope and information boundary must stay explicit.

RF Geo.5.D1–D2 defines `Q_M = ↓_M/≃_M = {NFC_M(f) | f ∈ Fix(ρ_M)}` and sets the next carrier to `FMA(Q_M)`. Its prose explicitly says reification does not step inside `M`: canonical equivalence classes become atomic generators and the new carrier consists of their formal compositions. RF2 R6.5.D1–D2 retains the same quotient-to-generator construction. This is the central semantics-at-`n`/syntax-at-`n+1` interpretation, and it is compatible with RF2's compositional recursive projection framing when the quotient is treated as data supplied to the new syntax, not as a claim that the new syntax contains the full lower-level semantics.

**Classification:** `Q_M` as a quotient is Imported/Specialized; the free construction is Imported; interpreting iteration as reification-fractal geometry is Reframed/Derived. Confirm source attribution at the construct headers during the port.

Evidence: RF `RF_Geometry.md`, Geo.5.D1–D2 on `feat/reification-fractal-port`; [RF2 quotient and reification](../CRPT_OMEGA_TOWER_R6.md#the-reification-operator).

**Port rule:** A class `q ∈ Q_M` maps to one atom `ι_M(q)`. Distinct representatives within that class are not separately encoded by that atom. Composition in `FMA(Q_M)` adds syntax over classes; it does not reconstruct omitted representatives.

### B7-02 — Free algebra and one-step projection

**Status:** Formalization mismatch found and resolved in the current R6 amendment.

RF Geo.4.D1's synopsis calls `FMA(A)` a free monoid including the empty word, but its displayed carrier uses word lengths `n ≥ 1`. RF Geo.4.L2 adds a terminology note that the CRPT carrier is the free **semigroup** of nonempty words, while its later claim that every non-atomic word has a unique binary split is false: a word of length at least three has multiple nonempty prefix/suffix splits. RF Geo.4.D2's operator strips exactly the final atom. The relation form in RF Geo.5.D2, `t=t₁·t₂ → t₁`, permits arbitrary nonempty `t₂` unless its type is further restricted, so it allows arbitrary suffix deletion and does not express the one-atom step.

RF2 R6.4.D1 had the same carrier ambiguity: the synopsis said free monoid with unit, but the displayed set used `n ≥ 1`; R6.4.D2 described last-atom deletion while R6.5.D2 gave the unrestricted binary concatenation relation. The carrier is now denoted `A⁺` and identified as the free semigroup of nonempty words. Right-strip and left-strip are both well-defined one-step projections. Iterating right-strip yields the leftmost atom; iterating left-strip yields the rightmost atom.

**Classification:** The free semigroup is Imported mathematics; the nonempty-word carrier and oriented strip maps are Specialized/Derived design choices. The legacy name “FMA” is deprecated because it denotes neither a monoid nor the canonical carrier name.

Evidence: RF `RF_Geometry.md`, Geo.4.D1–D2 and Geo.4.L2, Geo.5.D2 on `feat/reification-fractal-port`; [RF2 free-word carrier and projection](../CRPT_OMEGA_TOWER_R6.md#free-word-carrier-and-canonical-projection), [RF2 Reify definition](../CRPT_OMEGA_TOWER_R6.md#free-reification-of-m).

**Decision:** Use nonempty words and one-atom right-strip reduction in the current Reify core because RF defines that orientation. Keep left-strip as the formally conjugate mirror under word reversal. Reject an empty word because no unit behavior belongs to current projection semantics; reject arbitrary binary deletion because it is not a one-step projection. The conjectured CRPT-level duality remains unproved.

### B7-03 — Fractal growth versus isomorphism growth

**Status:** The semantic-to-syntax growth interpretation is retained. The pairwise non-isomorphism and eventual-stabilization claims remain under audit until their quotient and profile premises are compared.

RF Geo.7.T4 says the semantic quotient embeds as next-level atoms, then distinguishes that proper generator inclusion from object isomorphism-type stabilization (`Mₙ₊₁ ≅ Mₙ` for n≥1) and the base-to-first-step case. RF2 R6.7.T3's map has domain `Q_{Mₙ}`, so it establishes the semantic-to-syntax injection and does not itself provide a whole-instance embedding. R6.13.T2's pairwise non-isomorphism claim and R6.7.T4's stabilization claim are retained as competing audit targets. R6.12.T1 remains the separate recursive sequence-tail identity.

This is a key interpretation port: “fractal growth” names repeated semantic-to-syntax interpretation and the proper inclusion of semantic classes among next-level atoms. It does not settle whole-level embedding or pairwise isomorphism types. R6.7.T1/D1 define an infinite indexed sequence; the relation between its levels is audited separately.

**Classification:** Iterated reification and the quotient-to-atom injection are Derived; tail identity follows from recursive definition; the reification-fractal reading is Reframed. A whole-instance embedding is not part of the selected interpretation.

Evidence: RF `RF_Geometry.md`, Geo.7.T4 on `feat/reification-fractal-port`; [RF2 tail self-similarity](../CRPT_OMEGA_TOWER_R6.md#r612t1--tower-tail-self-similarity), [RF2 pairwise non-isomorphism claim under audit](../CRPT_OMEGA_TOWER_R6.md#r613t2--tower-inf-pairwise-non-isomorphism-claim-under-audit), [B5-05](#b5-05--strict-tower-claim).

**Next check:** Re-audit R6.7.T4's isomorphism and base-case claims against all CRPT structure components. Keep the generator inclusion distinct from an instance embedding.

### B7-04 — Horizontal/vertical exchange and information loss

**Status:** Interpretation conflict confirmed; recovery remains a candidate claim with explicit construction options under audit.

RF Geo.9's synopsis says horizontal information loss is recoverable by ascending. Its Info-Loss theorem says elements in one semantic fiber map to the same atom. The distinction preserved by core Reify is therefore the quotient **class**, and word composition creates new syntax over those class atoms. The core carrier alone does not give an inverse for source representatives or a path map. This is a constraint on how the recovery claim can be implemented, not an instruction to delete it.

Viable repairs are: (1) formulate “recovery” as class-level correspondence and new composition; (2) enrich the quotient generator with a typed trace/path observer while keeping the class itself as the atom; (3) define a path-enriched reification carrier and prove its projection, CRPT morphism laws, and universal property; or (4) establish a separate orientation/duality map connecting source path structure to word-depth structure. Option 1 is the selected core because it matches `Q_M⁺` and `FreeTrunc ⊣ Fix`; options 2–4 remain compatible extensions. R1.9's proposed infinity duality remains under review and is not replaced by word reversal.

Evidence: RF `RF_Geometry.md`, Geo.9.T1 and Geo.9.T3 on `feat/reification-fractal-port`; [RF2 reified quotient and composition](../CRPT_OMEGA_TOWER_R6.md#reified-quotient-and-composition-geometry), [RF2 information loss](../CRPT_OMEGA_TOWER_R6.md#information-loss-at-the-tower-horizon), [B6-04](#b6-04--horizontalvertical-recovery-overclaim).

**Next check:** Specify the exact observer/path data of the RF interpretation and test options 2–4 against the adjunction and established ω-category. Keep class-level correspondence as the proven core while those additional constructions are audited.

### B7-05 — Persistent quotient and NWF-extended syntax

**Status:** The SC-4 scope is now stated explicitly and R6.8's carrier naming has been corrected; the mixed construction and its period map remain under review.

RF Geo.8.D1's synopsis calls `Q_M*` the full persistent quotient `∞_M/≃∞`; its body restricts it to classes represented by SC-4 orbits. RF2 R6.8 makes that restriction explicit: the current domain is the SC-4 subquotient, not all persistent semantics. Thus arbitrary aperiodic persistent behavior is outside this candidate's scope unless separately encoded.

RF's two Geo.8.D2 presentations still need reconciliation. In RF2, B7-12 replaces the misleading `FMA_∞` wording with `Cofree_𝓕(Q_M^*)`, where the endofunctor placeholder makes the missing type visible. The cofree carrier still needs an explicit functor, projection, carrier injection, and proof of the exact `CPD(σ)` period; the name “cofree coalgebra” alone does not provide them.

**Classification:** Persistent orbit equivalence and its quotient are Specialized from the stated orbit semantics; SC-4 restriction is a scope choice; the mixed finite/coinductive carrier and cycle encoding are Novel constructions unless a standard construction with matching semantics is identified.

Evidence: RF `RF_Geometry.md`, Geo.8.D1–D2 and Geo.8.T1 on `feat/reification-fractal-port`; [RF2 Q_M* and Reify∞](../CRPT_OMEGA_TOWER_R6.md#nwf-extended-reification), [RF2 periodicity claim](../CRPT_OMEGA_TOWER_R6.md#nwf-abstraction-classes-become-periodic-substrate), [SC-4](../CRPT_OMEGA_TOWER_R2.md#sc-4-finite-symbolic-orbit-bounded-ω-limit-set), [B6-09](#b6-09--infinity-duality-and-information-types).

**Next check:** Define the SC-4 domain, its equivalence classes, and `CPD` codomain; specify a carrier with separate finite and periodic constructors, maps for each constructor, and the reified projection on each. State explicitly that aperiodic persistent classes are out of scope unless they receive a separate encoding.

### B7-06 — Reified structural relation and loss of horizontal paths

**Status:** The earlier relation conflated new syntax adjacency with transport of base-level structure; the amended R6 definition distinguishes them.

RF Geo.5.D2 and the prior RF2 R6.5.D2 define new structural edges on reified syntax; neither maps base `→σ` edges or preserves horizontal paths inside a lower-level fiber. R6.9.T4 states that within-fiber paths have no image because every point of that fiber maps to one atom. R6.5.D2 now names adjacent swaps as new-level syntax edges. Words remain ordered syntax and are not quotiented by those swaps. Equal-atom swaps may be reflexive, which allows the relation to remain preserved under non-injective maps of generators.

The prior reduction component used arbitrary binary decomposition while FMA-Proj stripped one final atom. R6.5.D2 now uses the unique strip-last edge, aligning the relation with the one-step operator.

**Classification:** The relation on reified syntax is Novel/Derived from the construction. Free-monoid or free-semigroup structure is Imported, but permutation adjacency, commutativity closure, and transport of base `σ` are separate mathematical choices and must not be conflated.

Evidence: RF `RF_Geometry.md`, Geo.5.D2 and Geo.9.T4 on `feat/reification-fractal-port`; [RF2 Reify definition](../CRPT_OMEGA_TOWER_R6.md#the-reification-operator), [RF2 structural relation](../CRPT_OMEGA_TOWER_R6.md#r613l1--prop-σ-reify-properties-of---σreify), [RF2 FMA projection](../CRPT_OMEGA_TOWER_R6.md#canonical-projection-strategy-on-fmaa), [B7-02](#b7-02--free-algebra-and-one-step-projection).

**Decision:** Keep ordered words as syntax and add adjacent-swap edges to projection edges. Do not identify words modulo swaps and do not claim recovery of base structural paths. The quotient-class generator is retained; distinctions within each source fiber are forgotten.

### B7-07 — What “fractal” self-similarity asserts

**Status:** RF2 has a valid recursive tail identity, but its stronger fractal definition relies on the unresolved horizontal/vertical clause.

RF Geo.12.T1 and RF2 R6.12.T1 prove `Tower(M_k) = Tail_k(Tower(M_0))` by unfolding the same recursive definition. This is a valid sequence-level identity and is appropriately distinguished in RF from the stronger claim that level objects stabilize up to CRPT isomorphism. RF Geo.12.D2/T2 additionally defines fractality through reification closure, tail self-similarity, quotient invariance, and horizontal/vertical recurrence. RF2 R6.12.D2/T2 repeats this package, but its recurrence clause depends on R6.9's recovery language, which conflicts with the explicit within-fiber information loss recorded in B7-04. Thus the local technical use of “fractal” is coherent only after F4 is stated in class-level terms.

The imported sequence-theoretic object is the tail of an ω-indexed sequence. The claim that this construction is a “fractal” is a CRPT-specific interpretation, not a metric/geometric fractal theorem. Keep that boundary explicit in provenance and novelty labels.

**Classification:** Tail is Imported; recursive tower formation is Derived; quotient invariance is a theorem obligation; “fractal” as the package of repeated reification and invariants is Reframed/Novel terminology.

Evidence: RF `RF_Geometry.md`, Geo.12.D1/T1/D2/T2 on `feat/reification-fractal-port`; [RF2 fractal definition and theorem](../CRPT_OMEGA_TOWER_R6.md#r612--fractal-structure-of-the-crpt-tower), [R6.9 recurrence](../CRPT_OMEGA_TOWER_R6.md#horizontal-vertical-duality), [B7-04](#b7-04--horizontalvertical-exchange-and-information-loss).

**Next check:** Keep sequence-tail identity separate from object-level isomorphism and from the fractal package. Rewrite the recurrence condition as preservation of quotient-class structure and compositional depth, then establish it directly from the typed maps.

### B7-08 — RF-to-RF2 coverage and provenance map

**Status:** Core section mapping is established; construct-level provenance is mixed and several labels need correction or a proof review.

Scope for this map is the RF reification-fractal interpretation and direct support for it. The table maps RF Geometry section families to RF2; it does not claim that unrelated RF specifications or every theorem in the mapped sections have been independently verified.

| RF source family (`feat/reification-fractal-port`) | RF2 destination | Provenance/status reading for the port |
| --- | --- | --- |
| Geo.1: Galois insertion, quotient projection, abstraction quotient, Collapse | R6.1 | Galois connection/insertion and quotient maps are established mathematics (Ore/Birkhoff; Mac Lane). Their application to CRPT projection/canonical fibers is Specialized/Reframed; the concrete Collapse construction is CRPT-specific. Preserve the source forms and the exact restricted domains. |
| Geo.2–3: `ProjSys`, Reify/Collapse functors and adjunction, tower functor | R6.2–3; supporting morphisms in R4 | Categories, functors, natural transformations, and adjunctions are Imported vocabulary/constructions. The CRPT instance category, specific Reify/Collapse maps, and tower action are Specialized/Derived or Novel. The concrete hom-set bijection and unit/counit still need proof audit; the label “Derived” does not certify them. |
| Geo.4: FMA, decomposition, canonical projection | R6.4 | Free-word algebra and finite-sequence decomposition are Imported; the actual carrier is a free semigroup of nonempty words. R6.4 now aligns its one-step strip-last operator with a unique prefix-plus-final-atom decomposition. See B7-02. |
| Geo.5–6: quotient generators, Reify, canonical inclusion, fixpoints, depth, axiom preservation | R6.5–6 | The quotient and free algebra supply the basis; Reify and its concrete structure maps are Novel/Derived CRPT constructions. PA preservation claims are CRPT theorems, not imported consequences of the word “free.” Horizon inheritance has the synopsis/body and whole-fiber gaps recorded in B6-04. |
| Geo.7: tower, quotient invariance, semantic-to-syntax injection, growth | R6.7 | Sequence iteration and quotient-to-atom injection are Derived. The quotient-to-atom map's domain is the semantic quotient, so it does not by itself establish a whole-instance embedding. R6.7.T4 and R6.13.T2 retain the competing stabilization and pairwise non-isomorphism claims under audit (B7-03). |
| Geo.8: persistent quotient and NWF extension | R6.8 | Persistent orbit quotient is Specialized; SC-4 restriction and periodic encoding are scope/construction choices. Rutten/Jacobs are cited for coalgebra, but do not by citation alone establish this custom mixed carrier or exact-CPD cycles. See B7-05. |
| Geo.9: horizontal/vertical claims, information loss, discernibility | R6.9 | These are CRPT-specific claims, marked Novel in RF and RF2. The quotient-to-atom correspondence is supported by Reify; general recovery of within-fiber representatives is contradicted by Info-Loss. See B7-04. |
| Geo.10: strict ω-category and tower structure | R6.10; related vocabulary in R6.2 | The CRPT ω-category is an established construction in this theory. Its R6.10 definitions and proof remain active; this port audit checks alignment with the selected word carrier and strip convention and does not reopen the categorical foundation. |
| Geo.11: native framework and validation | R6.11 | Mostly instance-validation/scope material rather than the geometric core. Imported axiom names retain their original source; CRPT satisfaction claims are specialized and require instance-by-instance hypotheses. |
| Geo.12: tower tail and “CRPT-Fractal” | R6.12 | Sequence tails are Imported standard sequence structure. Tail identity follows from recursive definition. “CRPT-Fractal” is expressly a CRPT-local Reframing/Novel package, not a metric-fractal theorem; its nontrivial recurrence and quotient clauses remain theorem obligations. See B7-07. |
| Geo.13: reified relation and tower infinity | R6.13 | The relation is a Novel construction over the free-word carrier. RF2 specifies adjacent syntax swaps. Pairwise non-isomorphism and eventual isomorphism stabilization remain competing claims under audit; the latter depends on quotient invariance and profile-preservation details. Self-application is audited separately from the established R6.10 ω-category. |
| Geo.14: explicit projection-system map and observer | Core tuple in R6.5–6; no observer-triple section | RF2 now includes the topology component with a discrete syntax topology. Geo.14.D2/T2/T3 and the Collapse observer items have no direct RF2 counterpart. See B7-09. |

RF Algebra Alg.2's projection morphisms correspond chiefly to RF2 R4.2 and R6.2. Alg.3's model-theoretic signature/theory material is not direct support for the reification-fractal interpretation and is outside this batch's core mapping. RF `Status` labels are evidence of how that branch classifies an item, not a verification of the classification; RF2's `Status`/`Sameness` columns are not interchangeable with the Imported/Specialized/Reframed/Derived/Novel audit classification.

**Attribution findings:** RF's free-word synopsis cites Mac Lane/Eilenberg as free-monoid foundations even though its actual carrier is a nonempty free semigroup. RF2 now corrects the carrier and removes those attributions pending a direct source. The cited Eilenberg–Mac Lane 1945 paper is *General Theory of Natural Equivalences*, which supports category/functor/naturality vocabulary rather than, on the citation as given, the free-monoid construction. Mac Lane's cited edition/section must be checked against the exact free-algebra claim before restoring an attribution. For free algebra decomposition, unique sequence decomposition is standard, while a unique arbitrary binary split is false. For FMA-Proj, abstract reduction-strategy terminology is standard; the exact strip-last operator is a CRPT specialization. Tower tail is standard sequence structure; tail identity follows from recursion. The cofree coalgebra citations in Geo.8/R6.8 support general coalgebraic construction theory, but do not by themselves establish the custom mixed carrier or exact-CPD cycles.

**Next check:** B7-09 records the construct-level Geo.14 trace. Remaining work is proof/specification alignment for the open items in B7-01–B7-09; do not treat the coverage matrix or provenance labels as proof validation.

### B7-09 — Geo.14 explicit operator and observer port

**Status:** The operator is only partially represented in RF2; the observer interpretation is not ported as an explicit structure.

| RF Geo.14 item | RF2 counterpart | Audit result |
| --- | --- | --- |
| D1 `Reify-PS-Map` | R6.5.D2, R6.6.T4 | RF2 now gives the full tuple, including topology. The selected topology is discrete, so the reified substrate meets Hausdorffness and projection continuity without claiming that base topology descends to the quotient. RF Geo.14's topology formula remains ill-typed as written. One-step strip-last and the iterated leftmost-atom normal form are distinguished. |
| T1 `Reify-PS-Inst` | R6.6.T1–T4 and R6.13.C1 | Discrete topology supplies the topological substrate conditions. The remaining PA preservation claims retain their existing proof obligations. |
| D2 `Reify-Obs` | None | Unmapped. RF defines `D`, `H`, and `PV` on reified words. In particular its `PV` records horizon-class sequences along structural paths; this is not the base observer's weighted trajectory valuation by definition. Port it under a distinct type/name or prove an equivalence before identifying them. The claimed fiber calculations and six-class assignments also need validation against the actual observer definitions, not only depth intuition. |
| T2 `Reify-Obs-Valid` | None | Unmapped theorem obligation. No RF2 observer triple is defined on `FMA(Q_M)`, so there is no RF2 target for the three coherence conditions. |
| T3 `Reify-Nat` | R6.2 functoriality / R6.6 compatibility, but not observer naturality | Unmapped observer theorem. A projection morphism is not automatically observer-preserving, and `PM_R` alone does not establish preservation of `→σ`. Under the selected RF2 relation, adjacent swaps are preserved by atomwise maps because equal-atom swaps are allowed; the proof should show this directly rather than cite `PM_R`. |
| R2 `F5-Proposal`, C1 `Fractal-Obs`, R1 `Reify-Complete` | None | Unmapped. These extend the fractal package with observer validity/naturality at every scale; they are not consequences of tower functoriality alone. They depend on D2/T2/T3 being well-defined and proved. |
| D3/T4 `Collapse-Obs` / validity | R6.1 Collapse; no observer structure | Unmapped. RF2 defines Collapse as a quotient/discrete object but does not assign its observer triple or prove the three observer conditions. |

**Port interpretation:** Geo.14's observer layer remains a candidate for a separate RF2 section. Its path recorder is a new observer type; it must not be identified with the existing weighted path valuation until an equivalence is proved. The core operator, one-step projection, syntax-edge relation, and topology choices are now specified in R6.

**Classification:** Explicit observer maps and their coherence/naturality are Novel CRPT constructions in RF. Standard category terminology is Imported, while the particular assignment `M ↦ O_Reify(M)`, its F5 extension, and the Collapse observer are not imported consequences of that terminology. The RF2 gap is therefore conceptual and specification-level, not just missing prose.

**Evidence:** RF `RF_Geometry.md`, Geo.14.D1–D3, T1–T4, R1–R2 and C1 on `feat/reification-fractal-port`; RF2 R6.1, R6.2, R6.5–6, R6.13. B7-02, B7-04, and B7-06 record interacting operator, path, and structural-relation issues.

### B7-10 — Selected RF2 interpretation and implementation contract

**Status:** Design choice selected and implemented in the R6 specification.

The intended chain is: recursive projection at level `n` yields a convergent semantic quotient `Qₙ`; the canonical generator map embeds each class as an atom in `FMA(Qₙ)`; finite ordered words form level `n+1` syntax; strip-last projection iterates to the leftmost atom. Repeating this construction produces the tower. The reification-fractal reading interprets this repeated semantic-to-syntax geometry; it is not the definition of recursive projection itself.

| Design question | Viable options | Selected solution and reason |
| --- | --- | --- |
| Word carrier | Free monoid with empty word; free semigroup of nonempty words | Nonempty words, canonically denoted `A⁺` (or `Q_M⁺` for Reify). Deprecate “free monoidal algebra” and `FMA` as mathematical names because this carrier has no unit. Keep old tags only as cross-reference identifiers during migration. |
| Projection | Arbitrary split deletion; one-atom suffix strip; one-atom prefix strip | Select right-strip for the current core because it matches RF's one-step definition; document left-strip as its mirror. Word reversal conjugates the two. This carrier-level symmetry is proved; a CRPT-level horizontal/vertical duality remains open. |
| Topology | Quotient topology propagated to words; require a Hausdorff quotient; discrete syntax topology | Keep discrete syntax topology as a valid independent choice. Semantic independence means users can use next-level syntax without source-semantic access; it does not force a topology inherited from the source. A quotient-derived topology remains a viable optional refinement only after its quotient and Hausdorff conditions are specified. |
| Structural edges | Block swaps; adjacent atom swaps; transported base `→σ` | Adjacent swaps plus projection edges. They are new-level syntax structure, not recovered base paths. Keep words ordered and do not quotient by swaps. Equal-atom swaps are allowed so non-injective generator maps preserve the relation. |
| Observer extension | Conflate RF's path recorder with existing path valuation; define a distinct observer; leave outside core reification | Leave it outside the core. Geo.14's path recorder is new observer structure; an equivalence to weighted trajectory valuation has not been proved. |
| Reified instance profile | Inherit all source axioms; assign a fixed output profile | Assign every Reify output PA-WN + PA-Conf + PA-FixNF and `LA=∅`. The word carrier is pure well-founded syntax; base-specific axioms are not silently assumed to transfer. |
| Tower growth | Pairwise non-isomorphic levels; whole-instance embeddings; quotient-to-atom inclusions plus eventual isomorphism stabilization | Keep the quotient-to-atom inclusion. Audit the competing level-isomorphism claims against the quotient invariant and every CRPT structure component. The quotient map alone does not establish a whole-instance embedding. “Infinite” means an ω-indexed recursive sequence. |
| Universal property and category scope | original endofunctor adjunction; free semigroup `Set↔Sgp`; truncation-algebra adjunction | Keep the established ω-category and CRPT categorical architecture. Add the typed core adjunction `FreeTrunc ⊣ Fix` on `Set₊ ↔ TruncSgp`, with `Reify(M)=FreeTrunc(Q_M)` and `Fix(Reify(M))≅Q_M`. Keep R6.2.T4 as the full CRPT-level adjunction target under integration audit; the old displayed unit/counit need repair, not deletion. |

**Due diligence checks behind the selection:**

1. **Generator domain.** PA-WN guarantees a nonempty convergent aspect under the scoped CRPT convention, so `Qₙ` is nonempty for inputs in `Inst_CRPT^WF`. It does not say every element of a possibly mixed base instance converges. The one-generator case gives words `a, aa, aaa, …`; strip-last has the fixed atom `a` and countably many words, so it directly rules out a general “every level has a new isomorphism type” claim.
2. **Projection shape.** A final-atom strip has a unique prefix/final-atom decomposition and decreases word length by one. A general suffix strip does not have a unique step decomposition; a direct first-atom map would be the normal-form function, not the local recursive step. Keep the two operations distinct.
3. **Morphism stability.** The induced quotient map extends atomwise to words. It preserves strip-last and adjacent swaps even when two generators collapse to one image; equal-atom swap pairs make that boundary case valid. This is why swaps remain relations on syntax rather than a quotient of the carrier.
4. **Topology.** The quotient topology is usable only with a proof that the semantic equivalence quotient is Hausdorff. That is not part of the current instance hypotheses. Discrete syntax topology establishes the CRPT output contract, while all intended fractal geometry is carried by the explicitly defined projection and structural relations. A topology-preserving refinement remains conditional on a separate quotient theorem.
5. **Categorical scope.** The established ω-category is part of the user's existing theory and remains in scope. The old R6.2 adjunction's displayed hom-set expression does not match its declared endofunctors, and its counit selects quotient representatives. A viable repair is the free truncation-algebra adjunction `FreeTrunc ⊣ Fix`: morphisms strictly preserve the semigroup operation and strip map; `Fix` returns the atom set. Its counit evaluates words and requires no representatives. The CRPT quotient functor `Q` feeds semantic classes into this adjunction, so `Reify=FreeTrunc∘Q`. This directly supports semantic classes becoming syntax and preserves the adjunction purpose. A full `Inst_CRPT` adjunction is a separate lift, not silently identified with this core adjunction.

This combination implements the stated analogy without adding assumptions: quotienting forgets distinctions inside a semantic fiber; the class survives as a generator; the free truncation-algebra adjunction says exactly how an assignment of semantic classes to fixed syntax points extends uniquely to a projection-compatible word homomorphism; new distinctions arise from the expressly defined word syntax and adjacent-swap geometry. The next level's `σ` structure is constructed over semantic atoms, not treated as a hidden encoding of every lower-level path. Discrete topology is an independent syntax-level choice, not a claim that source topology must be preserved.

**Implemented:** R6.2 preserves the Reify–Collapse theorem as an integration target and restores the established ω-category definitions and proof in R6.10. R6.4 introduces canonical `A⁺` notation, records the legacy `FMA` name, and adds the typed `FreeTrunc ⊣ Fix` core adjunction with unit, counit, and triangle-identity description. Right-strip and its reversal-conjugate left-strip mirror are distinguished. The observer extension remains separate because its types and coherence laws require their own audit.

**Remaining audit boundary:** Migrate downstream statements from the deprecated `FMA` name to `A⁺`/`Q_M⁺` and check dependent constructions, especially NWF mixed carriers and instance examples. Verify the naturality square relating the CRPT semantic quotient functor to `FreeTrunc ⊣ Fix`, then align the full R6.2 adjunction's domains, codomains, unit, and counit without replacing the established ω-category proof. Check the ω-category proof's uses of strip orientation against the canonical `A⁺` notation. Formulate any stronger CRPT-level horizontal/vertical duality beyond the proved word-reversal conjugacy.

### B7-11 — Strip orientation, carrier naming, and cross-document integration

**Status:** The core carrier name is corrected and word-orientation symmetry is proved. Full integration of the adjunction, observer structure, and downstream claims remains under audit.

The carrier formerly called “FMA” is the free semigroup `A⁺` of finite nonempty words, with concatenation and no empty word or unit. R6.4 uses `A⁺` canonically. Historical theorem tags such as `FMA-WF` remain stable identifiers; they are not expanded into a mathematical name. Any separate construction that is genuinely monoidal must specify its unit and laws.

For a word `a₁…aₙ`, right-strip sends it to `a₁…aₙ₋₁` and left-strip sends it to `a₂…aₙ`, with either map fixing atoms. Word reversal satisfies `rev ∘ ρᴸ = ρᴿ ∘ rev`, proving conjugacy on the free-word carrier. This gives a precise carrier-level orientation duality. It does not establish transport of source-level horizontal paths; that needs its own typed map and preservation proof.

The `FreeTrunc ⊣ Fix` adjunction is the proved typed core supporting semantic classes becoming syntax. The full Reify–Collapse adjunction remains required and under audit at R6.2.T4. Its full-CRPT lift must account for the existing categories, structural relation, topology, and the role of the established ω-category; the core result is not silently substituted for that lift. The RF observer extension also remains distinct until its types and coherence laws are proved.

The pairwise non-isomorphism claim and the eventual-stabilization claim remain competing audit targets. R6.7.T4's stabilization argument depends on R6.7.T2 quotient invariance and preservation of the complete reified profile by generator bijections. The former cardinality argument does not decide this question. Keep the claims and compare their exact hypotheses and maps before selecting a conclusion.

**Next check:** Audit R6.7.T2 and T4 line-by-line, then compare both tower-isomorphism claims against the established R6.10 globular maps. Complete the remaining `FMA`/`A⁺` migration, including the separately typed NWF mixed carrier, and audit every dependent instance claim.

### B7-12 — Persistent carrier naming and exact-period semantics

**Status:** The NWF extension is preserved as a candidate; its carrier and period map are not yet fully specified.

R6.8.D2's earlier `FMA_∞` name conflated a cofree coalgebra with the finite free semigroup `A⁺`. The current text records the cofree carrier as `Cofree_𝓕(Q_M^*)` with an explicit placeholder for its still-unspecified coalgebra endofunctor. This corrects what the notation claims while preserving the construction and its intended role. `Q_M^*` is the SC-4 restricted persistent quotient, so the output's exact scope must remain visible.

Two viable carrier choices serve different purposes:

| Candidate | What it can encode | What still needs proof/specification |
| --- | --- | --- |
| Cofree/coinductive orbit carrier | Potentially an entire infinite trace, including transient and recurrent behavior | Specify the endofunctor, carrier, cofree structure, map from each orbit class, projection, and how a CPD value determines a least period |
| Explicit cycle carrier indexed by `(σ, CPD(σ))` | A finite periodic skeleton with the requested least period when `CPD(σ) ≥ 2` | Define its CRPT structure and relation to the original orbit; a one-state cycle is a fixed point and does not establish PA-NWF |

The selected next step is to retain the coinductive carrier as the candidate for full persistent trajectories and treat exact-period cycles as a possible derived representation of the recurrent quotient. Do not identify these carriers until a map and preservation theorem connect them. In particular, R6.8.T1 needs an explicit `ι*_M` and projection before its least-period equation is a theorem; R6.8.T2 must distinguish infinite iteration from failure to reach a fixed point and resolve `CPD(σ)=1`.

**Next check:** Define which persistent information `Q_M^*` is intended to retain (whole trajectory, eventual cycle, or orbit class), then choose the corresponding coinductive type and specify its projection. Prove the CPD-period map on that type and check the period-one case against `↓_M` and `∞_M` before claiming PA-NWF.

### B7-13 — Reify–Collapse adjunction and the full CRPT category

**Status:** The truncation-algebra adjunction is specified as the core; the full CRPT lift remains a required theorem under review.

R6.4.T2 now gives the natural hom-set bijection `Hom_TruncSgp(FreeTrunc(A), S) ≅ Set(A, Fix(S))`, with explicit unit, evaluation counit, and triangle identities. For well-founded M, both `Reify(M)` and `Collapse(M)` expose `Q_M` as their fixed-point set, so the core adjunction is tied to the actual semantic quotient used by CRPT.

The current ordinary `Inst_CRPT` category does not give every target object a semigroup operation for evaluating words. Thus the core counit cannot be treated as a morphism into an arbitrary existing CRPT instance by itself. Viable extensions are:

| Option | Result | Cost / obligation |
| --- | --- | --- |
| Keep only `Set₊ ↔ TruncSgp` | Exact free-truncation Reify–Collapse adjunction over semantic classes | Does not claim a full `Inst_CRPT` hom-set adjunction |
| Enrich the CRPT category with a compatible semigroup/truncation operation | A full Reify–Collapse candidate with word evaluation as counit | Define the enriched objects and morphisms, plus compatibility with projection, `→σ`, topology, and the established ω-category; then prove naturality and both triangle identities |
| Repair the old representative-based counit inside ordinary `Inst_CRPT` | Would preserve the original category signatures if successful | Must show evaluation is representative-independent and that the target has enough structure to evaluate arbitrary words; those data are not present in the current signature |

Select the first as the proved core and the second as the viable full-lift direction. Keep R6.2.T4 and its historical construction in place as an under-review target; do not identify the core with a theorem about the un-enriched `Inst_CRPT` category. The third remains a candidate only if its missing evaluation structure can be derived from existing CRPT data without adding assumptions.

**Next check:** Specify the enriched CRPT category's carrier-level operations and morphism laws, then test whether the existing Reify relation, discrete syntax topology, and ω-category maps are functorial under it. State the resulting hom-set bijection and naturality square before claiming the full adjunction.

## Next Audit Batches

1. Align downstream R6 theorem statements and proof files with B7-10, including induced maps on semantic quotients, structural-edge preservation, and stale free-monoid/strict-tower references.
2. Audit R6.7.T2 and T4's quotient invariance and profile-preservation premises before choosing between the pairwise non-isomorphism and stabilization claims.
3. Keep the established R6.10 globular construction and check its strip orientation and word-carrier notation against the selected R6.4 definitions.
4. If desired as a subsequent interpretation layer, specify Geo.14's observer triple and prove its coherence conditions before adding the F5 naturality claim.
5. Reproduce checker runs only after statements, hypotheses, and semantics align; checker acceptance is not the audit verdict.
6. Complete vocabulary migration in theorem indexes, release notes, model profiles, and instance synopses; preserve historical tags as aliases and keep every distinct construction explicit.
7. Specify the R6.8 coinductive carrier and audit the CPD map, its least period, and the PA-NWF period-one case (B7-12).
8. Specify the enriched CRPT category needed to lift the typed Reify–Collapse core and prove the full hom-set bijection (B7-13).

Each entry records source anchors, classification, status, and remaining obligations. Do not mark a result proved solely because a proof assistant accepts an encoding.
