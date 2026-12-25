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

## Next Audit Batches

1. The core rewrite calculus and RF reification/tower construction.
2. Categorical and coalgebraic structures claimed to be induced by the calculus.
3. Proof-file/spec alignment, deferred items, and reproducible engine runs.

Each batch should add short entries here with source anchors, a counterexample/proof obligation, status, and next check. Do not mark a result “proved” until its assumptions match and its cited proof is checked.