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

CRPT is treated as a compositional recursive projection calculus presented as a rewriting system. Categorical and coalgebraic structures, and the reification-fractal geometry, are claims or interpretations induced by that calculus; they are not assumed foundations. No branch is presumed correct. Proof files are evidence to audit, not conclusions by themselves.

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

## Next Audit Batches

1. The core rewrite calculus and RF reification/tower construction.
2. Categorical and coalgebraic structures claimed to be induced by the calculus.
3. Proof-file/spec alignment, deferred items, and reproducible engine runs.

Each batch should add short entries here with source anchors, a counterexample/proof obligation, status, and next check. Do not mark a result “proved” until its assumptions match and its cited proof is checked.
