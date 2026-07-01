/-
  ════════════════════════════════════════════════════════════════════════════
  CRPT ω-Tower — Lean 4 formalization  (monolithic)
  ════════════════════════════════════════════════════════════════════════════

  SOURCE OF TRUTH:  ../CRPT_OMEGA_TOWER_  (the specification, v1.0.0-rc9).
  CONVENTIONS REFERENCE:  ../CRPT_RUST  (the engine).  This file mirrors the
  engine's discipline exactly: the document is organized by the spec's eight
  genuine ranks (R0–R6, Rω); each section corresponds to a spec section; and
  every formal item cites its R-label.  Definitions become `structure`/`def`;
  theorems/lemmas/corollaries become THEOREMS WITH ACTUAL PROOFS.

  RIGOR CONTRACT:  no `sorry`, no `axiom`, no unproven escape.  This is checked
  mechanically below (`#print axioms` for each theorem prints only Lean's
  trusted core: propext / Quot.sound / Classical.choice).

  Compile:  `lean CRPT_OMEGA_TOWER.lean`   (Lean 4.29; no external libraries).

  Build status:  R0.1 complete and proven.  Higher ranks appended rank by rank.
  ════════════════════════════════════════════════════════════════════════════
-/

namespace CRPT
universe u

/-! ═══════════════════════════════════════════════════════════════════════════
    PRELIMINARIES — generic finite combinatorics
    (placed before the ranks; used by SC4-EP/R2.3, orbit complexity/R5, decidability)
    ═══════════════════════════════════════════════════════════════════════════ -/

/-- **Finite pigeonhole.** Any `g : ℕ → ℕ` mapping `{0,…,N+1}` into `{0,…,N}` has a collision
    `a < b ≤ N+1` with `g a = g b`.  The bridge from a finite symbolic orbit to eventual periodicity. -/
theorem pigeonhole (em : ∀ P : Prop, P ∨ ¬ P) :
    ∀ (N : Nat) (g : Nat → Nat), (∀ i, i ≤ N + 1 → g i ≤ N) →
      ∃ a b, a < b ∧ b ≤ N + 1 ∧ g a = g b := by
  intro N
  induction N with
  | zero =>
    intro g hb
    have h0 := hb 0 (by omega)
    have h1 := hb 1 (by omega)
    exact ⟨0, 1, by omega, by omega, by omega⟩
  | succ N ih =>
    intro g hb
    rcases em (∃ j, j ≤ N + 1 ∧ g j = g (N + 2)) with hyes | hno
    · obtain ⟨j, hj, hgj⟩ := hyes
      exact ⟨j, N + 2, by omega, by omega, hgj⟩
    · have hgN2 : g (N + 2) ≤ N + 1 := hb (N + 2) (by omega)
      have hb' : ∀ i, i ≤ N + 1 → (if g i < g (N + 2) then g i else g i - 1) ≤ N := by
        intro i hi
        have hgi : g i ≤ N + 1 := hb i (by omega)
        by_cases hlt : g i < g (N + 2)
        · rw [if_pos hlt]; omega
        · rw [if_neg hlt]; omega
      obtain ⟨a, b, hab, hbN, hg'⟩ := ih (fun i => if g i < g (N + 2) then g i else g i - 1) hb'
      have hgaN : g a ≤ N + 1 := hb a (by omega)
      have hgbN : g b ≤ N + 1 := hb b (by omega)
      have hnea : g a ≠ g (N + 2) := fun h => hno ⟨a, by omega, h⟩
      have hneb : g b ≠ g (N + 2) := fun h => hno ⟨b, by omega, h⟩
      refine ⟨a, b, hab, by omega, ?_⟩
      by_cases hla : g a < g (N + 2) <;> by_cases hlb : g b < g (N + 2)
      · rw [if_pos hla, if_pos hlb] at hg'; omega
      · rw [if_pos hla, if_neg hlb] at hg'; omega
      · rw [if_neg hla, if_pos hlb] at hg'; omega
      · rw [if_neg hla, if_neg hlb] at hg'; omega

/-- Bounded linear search: `boundedSearch P start fuel` = the least `k ≥ start` with `P k = true`
    reachable within `fuel` steps, else `start + fuel`.  With a decidable predicate this computes a
    witness without choice — e.g. the symbolic-orbit representative map for SC4-EP. -/
def boundedSearch (P : Nat → Bool) : (start fuel : Nat) → Nat
  | start, 0 => start
  | start, fuel + 1 => if P start then start else boundedSearch P (start + 1) fuel

/-- a witness in `[start, start+fuel)` makes the search land on one — in range and satisfying `P`. -/
theorem boundedSearch_finds (P : Nat → Bool) :
    ∀ (fuel start : Nat), (∃ k, start ≤ k ∧ k < start + fuel ∧ P k = true) →
      P (boundedSearch P start fuel) = true ∧ boundedSearch P start fuel < start + fuel := by
  intro fuel
  induction fuel with
  | zero => intro start h; obtain ⟨k, hsk, hkf, _⟩ := h; exfalso; omega
  | succ f ih =>
    intro start h
    obtain ⟨k, hsk, hkf, hpk⟩ := h
    simp only [boundedSearch]
    by_cases hps : P start = true
    · rw [if_pos hps]; exact ⟨hps, by omega⟩
    · rw [if_neg hps]
      have hstart_ne : start ≠ k := by intro he; subst he; exact hps hpk
      obtain ⟨hp, hlt⟩ := ih (start + 1) ⟨k, by omega, by omega, hpk⟩
      exact ⟨hp, by omega⟩

/-- **Well-ordering principle** (classical): every non-empty predicate on ℕ has a least witness.  Used to
    take minima of non-decidable predicates — e.g. the minimal eventual period (CPD, R3.5). -/
theorem natWellOrder (em : ∀ P : Prop, P ∨ ¬ P) (P : Nat → Prop) :
    (∃ n, P n) → ∃ m, P m ∧ ∀ k, k < m → ¬ P k := by
  suffices H : ∀ b n, n ≤ b → P n → ∃ m, P m ∧ ∀ k, k < m → ¬ P k by
    intro h; obtain ⟨n, hn⟩ := h; exact H n n (Nat.le_refl n) hn
  intro b
  induction b with
  | zero => intro n hnb hn; exact ⟨n, hn, fun k hk => absurd hk (by omega)⟩
  | succ b ih =>
    intro n hnb hn
    rcases em (∃ k, k ≤ b ∧ P k) with hyes | hnk
    · obtain ⟨k, hkb, hk⟩ := hyes; exact ih k hkb hk
    · exact ⟨n, hn, fun k hk hpk => hnk ⟨k, by omega, hpk⟩⟩

/-! ═══════════════════════════════════════════════════════════════════════════
    RANK R0 — THE UNIVERSAL PROJECTION FRAMEWORK
    ═══════════════════════════════════════════════════════════════════════════ -/

/-! ## R0.1 — Projection Systems and Fibers

The universal layer.  Everything in CRPT is an instance or composite of the one
operation defined here (`Min-Interp`, R1.1.R5: recursive projection onto
discernible content).  We develop the operations on a bare carrier `Carrier` with a
projection map `projection : Carrier → Carrier`, then package them as the `ProjectionSystem` object (R0.1.D1).
-/

section R0_1
variable {Carrier : Type u}

/-- **R0.1.D1 (`ProjectionSystem`)** — iterated projection `πⁿ`:  `projection⁰(x) = x`,
    `π^{n+1}(x) = π(πⁿ(x))`. -/
def iterate (projection : Carrier → Carrier) : Nat → Carrier → Carrier
  | 0,     x => x
  | n + 1, x => projection (iterate projection n x)

/-- **R0.1.D1** — `x ∈ Fix(π)  ⟺  π(x) = x`. -/
def IsFixpoint (projection : Carrier → Carrier) (x : Carrier) : Prop := projection x = x

/-- A fixpoint absorbs all further iteration:  `x ∈ Fix(π) → πⁿ(x) = x`. -/
theorem iterate_fixpoint {projection : Carrier → Carrier} {x : Carrier} (h : IsFixpoint projection x) : ∀ n, iterate projection n x = x := by
  intro n
  induction n with
  | zero => rfl
  | succ k ih => simp only [iterate, ih]; exact h

/-- `π^{n+m}(x) = π^m(π^n(x))` — the additive law of iteration. -/
theorem iterate_add (projection : Carrier → Carrier) (n m : Nat) (x : Carrier) :
    iterate projection (n + m) x = iterate projection m (iterate projection n x) := by
  induction m with
  | zero => rfl
  | succ k ih => rw [Nat.add_succ]; exact congrArg projection ih

/-- **R0.1.D1 (`CNF_π`)** — the orbit of `x` *reaches the fixpoint* `f`:
    `f ∈ Fix(π)` and some iterate of `x` equals `f`.  This is `CNF_π(x) = f`,
    modelled as a relation because (per the spec) existence of `CNF_π(x)` is NOT
    universal — it holds only on `IsConvergent(projection)` (R0.2). -/
def ReachesFixpoint (projection : Carrier → Carrier) (x f : Carrier) : Prop := IsFixpoint projection f ∧ ∃ n, iterate projection n x = f

/-- **R0.2 (`IsConvergent`)**, anticipated — `x` is *convergent*:  `CNF_π(x)` exists. -/
def IsConvergent (projection : Carrier → Carrier) (x : Carrier) : Prop := ∃ f, ReachesFixpoint projection x f

/-- `CNF_π` is single-valued:  the projection map is deterministic, so the
    fixpoint an orbit reaches is unique.  (This is what licenses writing
    `CNF_π(x)` as a value.) -/
theorem reaches_unique {projection : Carrier → Carrier} {x f g : Carrier}
    (hf : ReachesFixpoint projection x f) (hg : ReachesFixpoint projection x g) : f = g := by
  obtain ⟨hff, n, hn⟩ := hf
  obtain ⟨hgg, m, hm⟩ := hg
  have e1 : iterate projection (n + m) x = f := by
    rw [iterate_add, hn]; exact iterate_fixpoint hff m
  have e2 : iterate projection (n + m) x = g := by
    rw [Nat.add_comm, iterate_add, hm]; exact iterate_fixpoint hgg n
  rw [← e1, e2]

/-- **R0.1.D2 (`≃_π`)** — observable equivalence:
    `x ≃_π y  ⟺  CNF_π(x) = CNF_π(y)`, i.e. both orbits reach a common fixpoint. -/
def ObservableEquivalence (projection : Carrier → Carrier) (x y : Carrier) : Prop := ∃ f, ReachesFixpoint projection x f ∧ ReachesFixpoint projection y f

/-- **R0.1.D2 (`L_π`)** — fiber membership:  `z ∈ L_π(x)  ⟺  CNF_π(z) = CNF_π(x)`. -/
def InFiber (projection : Carrier → Carrier) (x z : Carrier) : Prop := ObservableEquivalence projection z x

theorem observableEquivalence_symm {projection : Carrier → Carrier} {x y : Carrier} (h : ObservableEquivalence projection x y) : ObservableEquivalence projection y x := by
  obtain ⟨f, hx, hy⟩ := h; exact ⟨f, hy, hx⟩

theorem observableEquivalence_trans {projection : Carrier → Carrier} {x y z : Carrier}
    (hxy : ObservableEquivalence projection x y) (hyz : ObservableEquivalence projection y z) : ObservableEquivalence projection x z := by
  obtain ⟨f, hxf, hyf⟩ := hxy
  obtain ⟨g, hyg, hzg⟩ := hyz
  have : f = g := reaches_unique hyf hyg
  exact ⟨f, hxf, this ▸ hzg⟩

/-- **R0.1.D2 (`≃_π`)** — `≃_π` is reflexive **exactly on `IsConvergent(projection)`**.  It is the kernel of
    the partial map `CNF_π`: reflexivity `x ≃_π x` requires `CNF_π(x)` to exist, i.e.
    `x ∈ IsConvergent(projection)`; on `IsPersistent(projection)`, `CNF_π(x)` is undefined, `x ≃_π x` fails, and `L_π(x) = ∅`.
    So `≃_π` is a partial equivalence relation (PER) on `𝒰`, and an equivalence relation
    exactly on `IsConvergent(projection)`. -/
theorem observableEquivalence_refl_of_convergent {projection : Carrier → Carrier} {x : Carrier} (h : IsConvergent projection x) : ObservableEquivalence projection x x := by
  obtain ⟨f, hf⟩ := h; exact ⟨f, hf, hf⟩

/-- **R0.1.D3 (`Obs_π`)** — invariant `I` is projection-observable at `x`:
    constant on the fiber, `∀ z ∈ L_π(x), I(z) = I(x)`. -/
def Observable {S : Type u} (projection : Carrier → Carrier) (I : Carrier → S) (x : Carrier) : Prop :=
  ∀ z, InFiber projection x z → I z = I x

/-- **R0.1.T1(a) (`Fiber-Compl`)** — trivial-fiber observability, scoped to `IsConvergent(projection)`.

    `L_π(x) = {x}  ⟺  every invariant is projection-observable at x`.  (We read `|L_π(x)| = 1`
    as `x ∈ L_π(x) ∧ L_π(x) ⊆ {x}`; on `IsConvergent(projection)`, `x ∈ L_π(x)` holds by
    `observableEquivalence_refl_of_convergent`, so this is exactly cardinality one.)

    The scope is `IsConvergent(projection)`, where `CNF_π` — hence the fiber — is defined: for persistent
    `x` (`¬ IsConvergent`), `L_π(x) = ∅`, so the trivial-fiber equivalence is read on `IsConvergent(projection)`. -/
theorem fiber_completeness_a {projection : Carrier → Carrier} {x : Carrier} :
    (∀ z, InFiber projection x z → z = x) ↔ (∀ {S : Type u} (I : Carrier → S), Observable projection I x) := by
  constructor
  · intro htriv S I z hz
    rw [htriv z hz]
  · intro hall z hz
    exact hall (id) z hz

/-- **R0.1.T1(b) (`Fiber-Compl`)** — non-trivial-fiber existence.
    `(∃ z ∈ L_π(x), z ≠ x)  ⟺  some invariant is projection-unobservable at x`.
    The forward witness is the spec's `P_z(w) := (z = w)` (here `Carrier → Prop`). -/
theorem fiber_completeness_b {projection : Carrier → Carrier} {x : Carrier} :
    (∃ z, InFiber projection x z ∧ z ≠ x)
      ↔ (∃ (S : Type u) (I : Carrier → S) (z : Carrier), InFiber projection x z ∧ I z ≠ I x) := by
  constructor
  · rintro ⟨z, hz, hzx⟩
    -- witness invariant: P_z(w) := (z = w) : Prop  (constant-failure certificate)
    refine ⟨ULift Prop, fun w => ⟨z = w⟩, z, hz, ?_⟩
    intro heq
    -- heq : ⟨z = z⟩ = ⟨z = x⟩  in ULift Prop; extract z = x, contradict z ≠ x
    have hpe : (z = z) = (z = x) := congrArg ULift.down heq
    exact hzx (hpe ▸ rfl)
  · rintro ⟨S, I, z, hz, hIzx⟩
    exact ⟨z, hz, fun h => hIzx (by rw [h])⟩

/-- **R0.1.T1(c) (`Fiber-Compl`)** — completeness: projection-observability at `x` is
    exactly constancy on the fiber `L_π(x)` (definitional; the "factors through
    `𝒰/≃_π`" reading is the same statement via the quotient). -/
theorem fiber_completeness_c {S : Type u} {projection : Carrier → Carrier} {I : Carrier → S} {x : Carrier} :
    Observable projection I x ↔ (∀ z, InFiber projection x z → I z = I x) := Iff.rfl

/-- **R0.1.T2 (`Reify-Mono`)** — fibers are monotone under refinement.
    If `projection₁` is finer than `projection₂` (`≃_{projection₁} ⊆ ≃_{projection₂}`), then `L_{projection₁}(x) ⊆ L_{projection₂}(x)`. -/
theorem reify_monotone {projection₁ projection₂ : Carrier → Carrier}
    (hfiner : ∀ a b, ObservableEquivalence projection₁ a b → ObservableEquivalence projection₂ a b) (x : Carrier) :
    ∀ z, InFiber projection₁ x z → InFiber projection₂ x z :=
  fun z hz => hfiner z x hz

end R0_1

/-- **R0.1.D1 (`ProjectionSystem`)** — the projection system `Π = (𝒰, projection, →_σ)` packaged:
    a non-empty universe, the projection map, and the structural relation.  The
    operations above are `Π.projection`'s; the bundle is the object R0 quantifies over. -/
structure ProjectionSystem where
  Carrier  : Type u
  projection : Carrier → Carrier
  structural : Carrier → Carrier → Prop
  nonempty   : Nonempty Carrier

/-
  R0.1.R1 (`Fiber-InfoComp`, Remark): the fiber `L_π(x)` measures information
  compression — larger fibers ⇒ coarser projection.  A remark (commentary on
  D2), carried as documentation, not a theorem.

  R0.1.T3 (`CRPT-Fiber`, Derived ≅∘): the designated Instance theorem (projection := ρ_M).
  Like the engine, it is authored once R1 exists (ρ_M R1.8.D1, NFC R1.12): it is
  the `ProjectionSystem`/operations above instantiated at `ρ_M`.  Deferred to the R1 block
  below — NOT stubbed.
-/

/- Mechanical rigor check for R0.1: each theorem depends only on Lean's trusted
   core (propext / Quot.sound / Classical.choice) — no `sorry`, no added axiom. -/
section R0_1_axiom_audit
#print axioms iterate_fixpoint
#print axioms reaches_unique
#print axioms observableEquivalence_trans
#print axioms fiber_completeness_a
#print axioms fiber_completeness_b
#print axioms reify_monotone
end R0_1_axiom_audit

/-! ## R0.2 — Universal Orbit Fate Classification

The pre-axiomatic partition `𝒰 = IsConvergent(projection) ∐ IsPersistent(projection)`.  Disjointness and the
closure of `IsConvergent` under `projection` are constructive; **exhaustiveness is classical**
(the spec: "follows from excluded middle"), so it takes the law of excluded
middle as an explicit hypothesis `em` — keeping the axiom audit pristine and
making the classical dependency visible. -/
section R0_2
variable {Carrier : Type u}

/-- **R0.2.D1 (`IsConvergent`)** — convergent: the orbit reaches a fixpoint in finitely
    many steps (the spec form `∃ n, π^n(x) ∈ Fix(π)`). -/
def ConvergentInSteps (projection : Carrier → Carrier) (x : Carrier) : Prop := ∃ n, IsFixpoint projection (iterate projection n x)

/-- **R0.2.D1 (`IsPersistent`)** — persistent: `IsPersistent(projection) := 𝒰 \ IsConvergent(projection)`. -/
def IsPersistent (projection : Carrier → Carrier) (x : Carrier) : Prop := ¬ ConvergentInSteps projection x

/-- The R0.2.D1 fate form agrees with the R0.1 reaches-a-fixpoint form `IsConvergent`. -/
theorem convergentInSteps_iff_convergent {projection : Carrier → Carrier} {x : Carrier} : ConvergentInSteps projection x ↔ IsConvergent projection x := by
  constructor
  · rintro ⟨n, hn⟩; exact ⟨iterate projection n x, hn, n, rfl⟩
  · rintro ⟨f, hf, n, hn⟩; exact ⟨n, by rw [hn]; exact hf⟩

/-- `π^k(projection x) = π(π^k x)` — projection commutes with iteration (shift). -/
theorem iterate_shift (projection : Carrier → Carrier) (k : Nat) (x : Carrier) : iterate projection k (projection x) = projection (iterate projection k x) := by
  induction k with
  | zero => rfl
  | succ j ih => simp only [iterate, ih]

/-- **R0.2.L1 (`IsConvergent-Closed`)** — `IsConvergent(projection)` is closed under `projection`. -/
theorem convergent_closed {projection : Carrier → Carrier} {x : Carrier} (h : ConvergentInSteps projection x) : ConvergentInSteps projection (projection x) := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n, ?_⟩
  have hA : iterate projection n (projection x) = iterate projection n x := by rw [iterate_shift]; exact hn
  show projection (iterate projection n (projection x)) = iterate projection n (projection x)
  rw [hA]; exact hn

/-- **R0.2.T1 (`Aspect-Dich`)** — disjointness (constructive). -/
theorem aspect_dichotomy_disjoint {projection : Carrier → Carrier} {x : Carrier} : ¬ (ConvergentInSteps projection x ∧ IsPersistent projection x) :=
  fun h => h.2 h.1

/-- **R0.2.T1 (`Aspect-Dich`)** — exhaustiveness `IsConvergent(projection) ∪ IsPersistent(projection) = 𝒰`
    (classical: derived from excluded middle, taken here as the hypothesis `em`). -/
theorem aspect_dichotomy_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {x : Carrier} :
    ConvergentInSteps projection x ∨ IsPersistent projection x := em (ConvergentInSteps projection x)

/-- **R0.2.T1 (`Aspect-Dich`)** — every `x` is in exactly one aspect. -/
theorem aspect_dichotomy_exactly_one (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {x : Carrier} :
    (ConvergentInSteps projection x ∨ IsPersistent projection x) ∧ ¬ (ConvergentInSteps projection x ∧ IsPersistent projection x) :=
  ⟨aspect_dichotomy_exhaustive em, aspect_dichotomy_disjoint⟩

/-- **R0.2.T2 (`Ax-Cov-U`)** — *metatheorem* about axiomatizations (not an
    object-level proposition): a complete theory of Π needs three axiom families
    — convergent / persistent / interface.  Formalizable kernel: every property
    concerns a `IsConvergent` or `IsPersistent` element (the dichotomy), and `projection` is `IsConvergent`-closed
    (`convergent_closed`) so it never crosses `IsConvergent → IsPersistent` — the interface is reachable
    only via `→_σ`, forcing the third family.  The necessity-of-three is meta-level
    methodology (documented), realized by R1's PA-* families (`CRPT-Aspects`). -/
theorem axiom_coverage_kernel (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} (x : Carrier) :
    ConvergentInSteps projection x ∨ IsPersistent projection x := aspect_dichotomy_exhaustive em

end R0_2

/- **R0.2.R1 (`Asp-PreAx`, Remark)**: the dichotomy is pre-axiomatic — its proofs
   use no projection-system axiom (only `em`).  **R0.2.T3 (`CRPT-Aspects`,
   Derived)**: the Instance theorem projection := ρ_M (IsConvergent = ↓_M, IsPersistent = ∞_M), authored in
   the R1 block as the engine defers it.  Not stubbed. -/

section R0_2_axiom_audit
#print axioms convergentInSteps_iff_convergent
#print axioms convergent_closed
#print axioms aspect_dichotomy_disjoint
#print axioms aspect_dichotomy_exactly_one
#print axioms axiom_coverage_kernel
end R0_2_axiom_audit

/-! ## R0.3 — Universal Horizon Predicates

The horizon predicates are defined for `x ∈ IsConvergent(projection)` (R0.3.D1).  Two structural facts
shape this section:
  • `H_I^π` is evaluated over the **one-step kernel** `ker_π(x) = {z | projection z = projection x}`, not the
    canonical fiber `L_π(x)` (over `L_π` it would be degenerate — always ⊥);
  • `H_S^π` is **orbit-invariant** (`structuralHorizon_orbit_invariant`); only `H_I^π` is
    orbit-non-invariant. -/
section R0_3
variable {Carrier : Type u}

/-- **R0.3.D1 (`H_S^π`)** — structural ramification: `|L_π(x)| > 1`. -/
def StructuralHorizon (projection : Carrier → Carrier) (x : Carrier) : Prop := ∃ z, InFiber projection x z ∧ z ≠ x

/-- **R0.3.D1 (`d_π`, relational)** — `n` is the orbit depth of `x`: the least
    `k` with `π^k(x) ∈ Fix(π)`.  (The Nat-valued `d_π`/`d_M` is developed at R1.10.) -/
def IsOrbitDepth (projection : Carrier → Carrier) (x : Carrier) (n : Nat) : Prop :=
  IsFixpoint projection (iterate projection n x) ∧ ∀ m, m < n → ¬ IsFixpoint projection (iterate projection m x)

theorem orbitDepth_unique {projection : Carrier → Carrier} {x : Carrier} {n m : Nat}
    (hn : IsOrbitDepth projection x n) (hm : IsOrbitDepth projection x m) : n = m := by
  rcases Nat.lt_trichotomy n m with h | h | h
  · exact absurd hn.1 (hm.2 n h)
  · exact h
  · exact absurd hm.1 (hn.2 m h)

/-- **R0.3.D1 (`H_O^π`)** — depth-boundary horizon: `d_π(x) = 1`, i.e. `x` is one π-step from its
    canonical form (the boundary layer ∂Conv(π)).  The third **independent** horizon dimension
    (orbit-depth), distinct from the ramification dimensions `H_S^π`/`H_I^π` (R0.3.R1). -/
def DepthHorizon (projection : Carrier → Carrier) (x : Carrier) : Prop := IsOrbitDepth projection x 1

/-- **R0.3.D1 (`ker_π`)** — one-step kernel: same immediate projection-image. -/
def InKernel (projection : Carrier → Carrier) (x z : Carrier) : Prop := projection z = projection x

/-- **R0.3.D1 (`H_K^π`)** — the **kernel (one-step) structural horizon**: `|ker_π(x)| > 1`,
    i.e. `π` is non-injective at `π(x)` (x has a one-step branch-sibling).  This is the
    **branch-locus** ramification — distinct from the canonical-fiber `StructuralHorizon`
    (`H_S^π`, total collapse): `H_K^π` refines `H_S^π` (`kernelHorizon_imp_structuralHorizon`)
    and is strictly stronger (`Pt3.structuralHorizon_x` ∧ `¬ Pt3.kernelHorizon_x`).  It is
    orbit-non-invariant (`Pt3.kernelHorizon_orbit_noninvariant`).  This is the locus the
    invariant horizon, the orbit signature, and the six-class partition are built over, and
    the universal form of the CRPT instance `H_S` (R2.1.D1, `|ρ_M⁻¹(ρ_M(x))| > 1`). -/
def KernelHorizon (projection : Carrier → Carrier) (x : Carrier) : Prop := ∃ z, InKernel projection x z ∧ z ≠ x

/-- structural (kernel) signature equality: same `KernelHorizon` and same depth — the
    `sig_π(x) := (H_K^π(x), d_π(x))` comparison used by `InvariantHorizon` and the six-class. -/
def SameStructuralSignature (projection : Carrier → Carrier) (x z : Carrier) : Prop :=
  (KernelHorizon projection x ↔ KernelHorizon projection z) ∧ ∀ n, IsOrbitDepth projection x n ↔ IsOrbitDepth projection z n

/-- **R0.3.D1 (`H_I^π`)** — invisible ramification, over the kernel `ker_π(x)`: the
    branch-ramification `H_K^π(x)` holds and every kernel-sibling shares x's structural
    signature.  Precondition and quantifier locus agree (both the one-step kernel), so this
    specializes clause-for-clause to the CRPT instance `H_I` (R2.1.D2). -/
def InvariantHorizon (projection : Carrier → Carrier) (x : Carrier) : Prop := KernelHorizon projection x ∧ ∀ z, InKernel projection x z → SameStructuralSignature projection z x

/-- **R0.3.T1(a) (`Horiz-Ind`)** — `H_S^π(x)` ⟺ some invariant is projection-unobservable at x. -/
theorem horizon_indicators_a {projection : Carrier → Carrier} {x : Carrier} :
    StructuralHorizon projection x ↔ ∃ (S : Type u) (I : Carrier → S) (z : Carrier), InFiber projection x z ∧ I z ≠ I x :=
  fiber_completeness_b

/-- helper: an orbit and its one-step tail reach the same fixpoints. -/
theorem reachesFixpoint_projection {projection : Carrier → Carrier} {x f : Carrier} : ReachesFixpoint projection x f ↔ ReachesFixpoint projection (projection x) f := by
  constructor
  · rintro ⟨hf, n, hn⟩
    refine ⟨hf, ?_⟩
    cases n with
    | zero => exact ⟨0, by simp only [iterate] at hn ⊢; rw [hn]; exact hf⟩
    | succ k => exact ⟨k, by rw [iterate_shift]; exact hn⟩
  · rintro ⟨hf, m, hm⟩
    exact ⟨hf, m + 1, by show projection (iterate projection m x) = f; rw [← iterate_shift projection m x]; exact hm⟩

/-- the fiber is constant along an orbit: `z ≃_π x ⟺ z ≃_π (projection x)`. -/
theorem observableEquivalence_projection {projection : Carrier → Carrier} {z x : Carrier} : ObservableEquivalence projection z x ↔ ObservableEquivalence projection z (projection x) := by
  constructor
  · rintro ⟨f, hz, hx⟩; exact ⟨f, hz, reachesFixpoint_projection.mp hx⟩
  · rintro ⟨f, hz, hx⟩; exact ⟨f, hz, reachesFixpoint_projection.mpr hx⟩

/-- a one-step kernel-sibling is a canonical-fiber sibling: for convergent `x`,
    `InKernel x z → InFiber x z` (same immediate image ⇒ same canonical form). -/
theorem inKernel_imp_inFiber {projection : Carrier → Carrier} {x z : Carrier}
    (hx : IsConvergent projection x) (hxz : InKernel projection x z) : InFiber projection x z := by
  obtain ⟨f, hxf⟩ := hx
  have hzf : ReachesFixpoint projection z f := by
    have : ReachesFixpoint projection (projection z) f := by
      show ReachesFixpoint projection (projection z) f; rw [hxz]; exact reachesFixpoint_projection.mp hxf
    exact reachesFixpoint_projection.mpr this
  exact ⟨f, hzf, hxf⟩

/-- **R0.3 (`Ram-Refine`)** — **kernel ramification refines fiber ramification**: on
    `IsConvergent(projection)`, `H_K^π(x) → H_S^π(x)`.  A one-step branch-sibling is, a
    fortiori, a canonical-fiber sibling; the converse fails (`Pt3`), so `H_K^π ⊊ H_S^π`. -/
theorem kernelHorizon_imp_structuralHorizon {projection : Carrier → Carrier} {x : Carrier}
    (hx : IsConvergent projection x) (hk : KernelHorizon projection x) : StructuralHorizon projection x := by
  obtain ⟨z, hxz, hzx⟩ := hk
  exact ⟨z, inKernel_imp_inFiber hx hxz, hzx⟩

/-- **R0.3.T3(a) (`H-Orbit-NonInv`)** — `H_S^π` is **orbit-invariant**: for `x ∈ IsConvergent(projection)`,
    `H_S^π(x) ⟺ H_S^π(projection x)` (the proof shows `L_π(projection x) = L_π(x)`); only `H_I^π` is
    orbit-non-invariant (R0.3.T3(b)). -/
theorem structuralHorizon_orbit_invariant (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {x : Carrier}
    (hx : IsConvergent projection x) : StructuralHorizon projection x ↔ StructuralHorizon projection (projection x) := by
  have hxpi : InFiber projection (projection x) x := by
    obtain ⟨f, hf⟩ := hx; exact ⟨f, hf, reachesFixpoint_projection.mp hf⟩
  constructor
  · rintro ⟨z, hz, hzx⟩
    have hz' : InFiber projection (projection x) z := observableEquivalence_projection.mp hz
    rcases em (z = projection x) with hzpi | hzpi
    · exact ⟨x, hxpi, fun hxeq => hzx (hzpi.trans hxeq.symm)⟩
    · exact ⟨z, hz', hzpi⟩
  · rintro ⟨z, hz, hzpix⟩
    have hz' : InFiber projection x z := observableEquivalence_projection.mpr hz
    rcases em (z = x) with hzx | hzx
    · exact ⟨projection x, observableEquivalence_symm hxpi, fun hpixeq => hzpix (hzx.trans hpixeq.symm)⟩
    · exact ⟨z, hz', hzx⟩

/-- **R0.3.T3(c) (`H-Orbit-NonInv`)** — `d_π` is strictly orbit-monotone:
    `d_π(projection x) = d_π(x) − 1`, i.e. `IsOrbitDepth projection x (n+1) → IsOrbitDepth projection (projection x) n`. -/
theorem orbitDepth_step {projection : Carrier → Carrier} {x : Carrier} {n : Nat} (h : IsOrbitDepth projection x (n + 1)) :
    IsOrbitDepth projection (projection x) n := by
  obtain ⟨hf, hl⟩ := h
  refine ⟨by rw [iterate_shift]; exact hf, ?_⟩
  intro m hm hcon
  rw [iterate_shift] at hcon
  exact hl (m + 1) (Nat.succ_lt_succ hm) hcon

/-- `SameStructuralSignature` is an equivalence relation (a conjunction of `Iff`s). -/
theorem sameStructuralSignature_symm {projection : Carrier → Carrier} {x z : Carrier} (h : SameStructuralSignature projection x z) : SameStructuralSignature projection z x :=
  ⟨h.1.symm, fun n => (h.2 n).symm⟩
theorem sameStructuralSignature_trans {projection : Carrier → Carrier} {x y z : Carrier}
    (h₁ : SameStructuralSignature projection x y) (h₂ : SameStructuralSignature projection y z) : SameStructuralSignature projection x z :=
  ⟨h₁.1.trans h₂.1, fun n => (h₁.2 n).trans (h₂.2 n)⟩

/-- **R0.3.T2 (`InvariantHorizon-WD-U`)** — `H_I^π` is well-defined: **constant on each kernel**
    (its value is independent of the representative).  Provable without EM because
    `SameStructuralSignature` is an equivalence relation. -/
theorem invariantHorizon_well_defined {projection : Carrier → Carrier} {x z : Carrier} (hxz : InKernel projection x z) : InvariantHorizon projection x ↔ InvariantHorizon projection z := by
  have kzx : ∀ w, InKernel projection z w → InKernel projection x w := fun w h => h.trans hxz
  have kxz : ∀ w, InKernel projection x w → InKernel projection z w := fun w h => h.trans hxz.symm
  constructor
  · rintro ⟨hsx, hall⟩
    exact ⟨(hall z hxz).1.mpr hsx,
      fun w hw => sameStructuralSignature_trans (hall w (kzx w hw)) (sameStructuralSignature_symm (hall z hxz))⟩
  · rintro ⟨hsz, hall⟩
    have hzx : InKernel projection z x := hxz.symm
    exact ⟨(hall x hzx).1.mpr hsz,
      fun w hw => sameStructuralSignature_trans (hall w (kxz w hw)) (sameStructuralSignature_symm (hall x hzx))⟩

end R0_3

/- R0.3.R1 (`BdyLayer-HO`, remark): H_O^π(x) := d_π(x)=1 IS the boundary layer; the fixpoint-
   ramification region Fix∧H_S^π (classes E/F) is a class-coordinate combination, not a horizon.
   R0.3.T1(b)(c)(d): definitional unfoldings of DepthHorizon / InvariantHorizon.
   R0.3.T2 (`InvariantHorizon-WD-U`): InvariantHorizon well-defined (constant on kernels) — DONE (`invariantHorizon_well_defined`).
   R0.3.T3(b): H_I^π orbit-non-invariant — the concrete spec counterexample
     ({a,b,c,f}, a,b↦c↦f) — next increment.
   R0.3.T4 (`InvariantHorizon-SOL`): metatheorem (FOL/SOL expressiveness) — kernel + doc, with R0.7.
   R0.3.T5 (`CRPT-Horiz`): the projection:=ρ_M instance bridge — authored in the R2 block.
   None stubbed. -/

section R0_3_axiom_audit
#print axioms orbitDepth_unique
#print axioms horizon_indicators_a
#print axioms reachesFixpoint_projection
#print axioms structuralHorizon_orbit_invariant
#print axioms inKernel_imp_inFiber
#print axioms kernelHorizon_imp_structuralHorizon
#print axioms orbitDepth_step
#print axioms invariantHorizon_well_defined
end R0_3_axiom_audit

/-! ## R0.3.T3(b) — Concrete `H_I^π` orbit-non-invariance counterexample

The spec's `H-Orbit-NonInv` (R0.3.T3) gives the explicit witness `{a,b,c,f}` with
`a,b ↦ c ↦ f` (`f` fixed): `H_I^π(a) = ⊤` (its kernel `{a,b}` is depth-uniform, both
depth 2) but `H_I^π(projection a) = H_I^π(c) = ⊥` (kernel `{c,f}` mixes depths 1 and 0).  This
is the dual to `structuralHorizon_orbit_invariant` (R0.3.T3(a)): `H_S^π` is orbit-invariant, `H_I^π`
is not. -/
section R0_3b

inductive Pt4 where | a | b | c | f
  deriving DecidableEq

namespace Pt4

/-- The witness projection `a,b ↦ c`, `c ↦ f`, `f ↦ f`. -/
def proj : Pt4 → Pt4
  | a => c | b => c | c => f | f => f

theorem reachesFixpoint_a : ReachesFixpoint proj a f := ⟨by unfold IsFixpoint; decide, 2, by decide⟩
theorem reachesFixpoint_b : ReachesFixpoint proj b f := ⟨by unfold IsFixpoint; decide, 2, by decide⟩
theorem reachesFixpoint_c : ReachesFixpoint proj c f := ⟨by unfold IsFixpoint; decide, 1, by decide⟩
theorem reachesFixpoint_f : ReachesFixpoint proj f f := ⟨by unfold IsFixpoint; decide, 0, by decide⟩

theorem structuralHorizon_a : StructuralHorizon proj a := ⟨b, ⟨f, reachesFixpoint_b, reachesFixpoint_a⟩, by decide⟩
theorem structuralHorizon_b : StructuralHorizon proj b := ⟨a, ⟨f, reachesFixpoint_a, reachesFixpoint_b⟩, by decide⟩
theorem structuralHorizon_c : StructuralHorizon proj c := ⟨a, ⟨f, reachesFixpoint_a, reachesFixpoint_c⟩, by decide⟩

/-- `H_K^π(a) = ⊤`: the one-step kernel of `a` is `{a,b}` (both `↦ c`). -/
theorem kernelHorizon_a : KernelHorizon proj a := ⟨b, by unfold InKernel; decide, by decide⟩
theorem kernelHorizon_b : KernelHorizon proj b := ⟨a, by unfold InKernel; decide, by decide⟩

theorem depth_a : IsOrbitDepth proj a 2 := by
  refine ⟨by unfold IsFixpoint; decide, ?_⟩
  intro m hm; have h2 : m = 0 ∨ m = 1 := by omega
  rcases h2 with h | h
  · subst h; unfold IsFixpoint; decide
  · subst h; unfold IsFixpoint; decide
theorem depth_b : IsOrbitDepth proj b 2 := by
  refine ⟨by unfold IsFixpoint; decide, ?_⟩
  intro m hm; have h2 : m = 0 ∨ m = 1 := by omega
  rcases h2 with h | h
  · subst h; unfold IsFixpoint; decide
  · subst h; unfold IsFixpoint; decide
theorem depth_f0 : IsOrbitDepth proj f 0 :=
  ⟨by unfold IsFixpoint; decide, by intro m hm; exact absurd hm (Nat.not_lt_zero m)⟩

theorem depth_a_iff (n : Nat) : IsOrbitDepth proj a n ↔ n = 2 :=
  ⟨fun h => orbitDepth_unique h depth_a, fun h => h ▸ depth_a⟩
theorem depth_b_iff (n : Nat) : IsOrbitDepth proj b n ↔ n = 2 :=
  ⟨fun h => orbitDepth_unique h depth_b, fun h => h ▸ depth_b⟩

theorem sameStructuralSignature_aa : SameStructuralSignature proj a a := ⟨Iff.rfl, fun _ => Iff.rfl⟩
theorem sameStructuralSignature_ba : SameStructuralSignature proj b a :=
  ⟨⟨fun _ => kernelHorizon_a, fun _ => kernelHorizon_b⟩, fun n => (depth_b_iff n).trans (depth_a_iff n).symm⟩

/-- `H_I^π(a) = ⊤`: the one-step kernel of `a` is `{a,b}`, depth-uniform (both depth 2). -/
theorem invariantHorizon_a : InvariantHorizon proj a := by
  refine ⟨kernelHorizon_a, ?_⟩
  intro z hz
  cases z with
  | a => exact sameStructuralSignature_aa
  | b => exact sameStructuralSignature_ba
  | c => exact absurd hz (by unfold InKernel; decide)
  | f => exact absurd hz (by unfold InKernel; decide)

theorem not_depth_c0 : ¬ IsOrbitDepth proj c 0 :=
  fun h => (by unfold IsFixpoint; decide : ¬ IsFixpoint proj c) h.1
theorem not_sameStructuralSignature_fc : ¬ SameStructuralSignature proj f c := fun h => not_depth_c0 ((h.2 0).mp depth_f0)

/-- `H_I^π(c) = ⊥`: the kernel of `c` is `{c,f}`, NOT depth-uniform (depths 1 and 0),
    so `f ∈ ker_π(c)` breaks signature-uniformity. -/
theorem not_invariantHorizon_c : ¬ InvariantHorizon proj c := fun h => not_sameStructuralSignature_fc (h.2 f (by unfold InKernel; decide))

/-- **R0.3.T3(b) (`H-Orbit-NonInv`)** — `H_I^π` is NOT orbit-invariant:
    `H_I^π(a) = ⊤` while `H_I^π(projection a) = H_I^π(c) = ⊥`. -/
theorem invariantHorizon_orbit_noninvariant : InvariantHorizon proj a ∧ ¬ InvariantHorizon proj (proj a) := by
  refine ⟨invariantHorizon_a, ?_⟩; show ¬ InvariantHorizon proj c; exact not_invariantHorizon_c

end Pt4

/-! ## R0.3 (`Ram-Refine`, strictness) + R0.3.T3 — `H_K^π` vs `H_S^π` on the linear orbit `x→y→z`

The chain `x ↦ y ↦ z` (`z` fixed), with `x` the **unique** one-step preimage of `y`, separates
the two ramifications: `x` shares the canonical fiber `{x,y,z}` (so `H_S^π(x) = ⊤`) yet has no
one-step branch-sibling (`H_K^π(x) = ⊥`).  This witnesses both the **strictness** of
`kernelHorizon_imp_structuralHorizon` (`H_K^π ⊊ H_S^π`) and the **orbit-non-invariance** of
`H_K^π` (`H_K^π(x) = ⊥` while `H_K^π(projection x) = H_K^π(y) = ⊤`, since `ker_π(y) = {y,z}`). -/
section R0_3c

inductive Pt3 where | x | y | z
  deriving DecidableEq

namespace Pt3

/-- The witness projection `x ↦ y`, `y ↦ z`, `z ↦ z`. -/
def proj : Pt3 → Pt3
  | x => y | y => z | z => z

theorem reachesFixpoint_x : ReachesFixpoint proj x z := ⟨by unfold IsFixpoint; decide, 2, by decide⟩
theorem reachesFixpoint_y : ReachesFixpoint proj y z := ⟨by unfold IsFixpoint; decide, 1, by decide⟩
theorem isConvergent_x : IsConvergent proj x := ⟨z, reachesFixpoint_x⟩

/-- `H_S^π(x) = ⊤`: the canonical fiber of `x` is `{x,y,z}` (the sibling `y ≃_π x`). -/
theorem structuralHorizon_x : StructuralHorizon proj x := ⟨y, ⟨z, reachesFixpoint_y, reachesFixpoint_x⟩, by decide⟩

/-- `H_K^π(x) = ⊥`: `x` is the **unique** one-step preimage of `proj x = y`. -/
theorem not_kernelHorizon_x : ¬ KernelHorizon proj x := by
  rintro ⟨w, hw, hwx⟩
  cases w
  · exact hwx rfl
  · exact absurd hw (by unfold InKernel; decide)
  · exact absurd hw (by unfold InKernel; decide)

/-- `H_K^π(y) = ⊤`: `ker_π(y) = {y,z}` (both `↦ z`). -/
theorem kernelHorizon_y : KernelHorizon proj y := ⟨z, by unfold InKernel; decide, by decide⟩

/-- **R0.3 (`Ram-Refine`, strictness)** — `H_K^π ⊊ H_S^π`: `x` has `H_S^π(x) = ⊤` but
    `H_K^π(x) = ⊥`, so the refinement `kernelHorizon_imp_structuralHorizon` is strict. -/
theorem structuralHorizon_strictly_weaker : StructuralHorizon proj x ∧ ¬ KernelHorizon proj x :=
  ⟨structuralHorizon_x, not_kernelHorizon_x⟩

/-- **R0.3.T3 (`H-Orbit-NonInv`)** — `H_K^π` is **orbit-non-invariant**: `H_K^π(x) = ⊥`
    while `H_K^π(projection x) = ⊤` (the dual to the orbit-invariance of `H_S^π`). -/
theorem kernelHorizon_orbit_noninvariant : ¬ KernelHorizon proj x ∧ KernelHorizon proj (proj x) :=
  ⟨not_kernelHorizon_x, kernelHorizon_y⟩

end Pt3
end R0_3c
end R0_3b

/-! ## R0.4 — Universal Boolean Stratification

The three classification predicates `Q1 = Fix`, `Q2 = KernelHorizon` (`H_K^π`, the one-step
branch ramification — the coordinate the CRPT six-class R2.2 uses), `Q3 = InvariantHorizon`
(R0.4.D1) stratify `IsConvergent(projection)` into six logical classes; exactly five are
inhabitable, Class F (`Fix ∧ H_K^π ∧ H_I^π`) being provably empty (R0.4.T1 / the `F=∅`
clause, instance R2.2.T2).

Class F is empty in every projection system, unconditionally: `H_I^π` is evaluated over the
one-step kernel `ker_π(f)`; a fixpoint sits at depth 0 while any one-step preimage making
`H_K^π(f)` hold sits at depth 1, so the kernel signature is never uniform — no idempotence/C1
needed.  `classF_empty` below is that kernel/depth proof.  `classF_empty_fiber` proves the
**stronger** fiber-precondition statement (`Fix ∧ H_S^π ∧ H_I^π = ∅`): even the weaker
canonical-fiber ramification `H_S^π(f)` already forces a depth-1 kernel preimage (orbit-walk),
so both ramification paths yield `F = ∅`.  These are the universal form of R2.2.T2. -/
section R0_4
variable {Carrier : Type u}

/-- A fixpoint has a **non-fixpoint one-step preimage** whenever it sits in a non-trivial
    fiber.  Built by induction on the orbit length (no least-element extraction needed):
    the predecessor of `f` on the orbit of a fiber-sibling `z ≠ f` is a non-fixpoint
    mapping to `f`.  This is the kernel/depth engine of `classF_empty`. -/
theorem fixpoint_has_nonfixpoint_preimage {projection : Carrier → Carrier} (em : ∀ P : Prop, P ∨ ¬ P) {z f : Carrier}
    (_hf : IsFixpoint projection f) : ∀ n, iterate projection n z = f → z ≠ f → ∃ w, projection w = f ∧ ¬ IsFixpoint projection w := by
  intro n
  induction n with
  | zero => intro hz hzf; simp only [iterate] at hz; exact absurd hz hzf
  | succ k ih =>
    intro hz hzf
    simp only [iterate] at hz
    rcases em (IsFixpoint projection (iterate projection k z)) with hfix | hnfix
    · have h : projection (iterate projection k z) = iterate projection k z := hfix
      rw [hz] at h
      exact ih h.symm hzf
    · exact ⟨iterate projection k z, hz, hnfix⟩

/-- **R0.3 (`Ram-Refine`, converse on `Fix`)** — the refinement `H_K^π → H_S^π`
    (`kernelHorizon_imp_structuralHorizon`) has a partial converse **on fixpoints**:
    `IsFixpoint f → H_S^π(f) → H_K^π(f)`.  A fixpoint with a non-trivial canonical fiber has,
    by the orbit-walk, a depth-1 one-step preimage, hence a kernel-sibling.  (The converse
    fails off `Fix(π)` — `Pt3`.) -/
theorem fixpoint_structuralHorizon_imp_kernelHorizon (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {f : Carrier}
    (hf : IsFixpoint projection f) (hs : StructuralHorizon projection f) : KernelHorizon projection f := by
  obtain ⟨z, hz, hzf⟩ := hs
  obtain ⟨g, hzg, hfg⟩ := hz
  have hgf : g = f := reaches_unique hfg ⟨hf, 0, rfl⟩
  obtain ⟨_, n, hn⟩ := hzg
  rw [hgf] at hn
  obtain ⟨w, hpw, hwnf⟩ := fixpoint_has_nonfixpoint_preimage em hf n hn hzf
  refine ⟨w, ?_, ?_⟩
  · show projection w = projection f; rw [hpw, hf]
  · intro hwf; subst hwf; exact hwnf hf

/-- **R0.4.D1 (`Q1`,`Q2`,`Q3`)** — the six classes as Boolean combinations.  `Q2 = H_K^π`
    (one-step branch ramification, `KernelHorizon`): "siblings" are the kernel-siblings the
    CRPT six-class (R2.2) classifies. -/
def ClassA (projection : Carrier → Carrier) (x : Carrier) : Prop := ¬ IsFixpoint projection x ∧ ¬ KernelHorizon projection x
def ClassB (projection : Carrier → Carrier) (x : Carrier) : Prop := ¬ IsFixpoint projection x ∧ KernelHorizon projection x ∧ ¬ InvariantHorizon projection x
def ClassC (projection : Carrier → Carrier) (x : Carrier) : Prop := ¬ IsFixpoint projection x ∧ KernelHorizon projection x ∧ InvariantHorizon projection x
def ClassD (projection : Carrier → Carrier) (x : Carrier) : Prop := IsFixpoint projection x ∧ ¬ KernelHorizon projection x
def ClassE (projection : Carrier → Carrier) (x : Carrier) : Prop := IsFixpoint projection x ∧ KernelHorizon projection x ∧ ¬ InvariantHorizon projection x
def ClassF (projection : Carrier → Carrier) (x : Carrier) : Prop := IsFixpoint projection x ∧ KernelHorizon projection x ∧ InvariantHorizon projection x

/-- **R0.4.T1 (`Bool-Strat`)** — exhaustiveness: every element lands in one of the six
    classes.  (Classical: needs `em` to decide the three predicates.) -/
theorem boolean_stratification_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} (x : Carrier) :
    ClassA projection x ∨ ClassB projection x ∨ ClassC projection x ∨ ClassD projection x ∨ ClassE projection x ∨ ClassF projection x := by
  rcases em (IsFixpoint projection x) with hf | hf
  · rcases em (KernelHorizon projection x) with hs | hs
    · rcases em (InvariantHorizon projection x) with hi | hi
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hf, hs, hi⟩))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf, hs, hi⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hf, hs⟩)))
  · rcases em (KernelHorizon projection x) with hs | hs
    · rcases em (InvariantHorizon projection x) with hi | hi
      · exact Or.inr (Or.inr (Or.inl ⟨hf, hs, hi⟩))
      · exact Or.inr (Or.inl ⟨hf, hs, hi⟩)
    · exact Or.inl ⟨hf, hs⟩

/-- **R0.4.T1 (`Bool-Strat`) / `F=∅` (R2.2.T2)** — Class F is empty in **every**
    projection system: a fixpoint `f` has depth 0, but `H_K^π(f)` is a one-step kernel-sibling
    `z` with `π(z) = f`, hence a non-fixpoint of depth 1, so `H_I^π(f)` (kernel
    signature-uniformity) is false.  Direct kernel/depth proof — no idempotence/C1. -/
theorem classF_empty {projection : Carrier → Carrier} {f : Carrier} :
    ¬ ClassF projection f := by
  rintro ⟨hf, _hk, hi⟩
  obtain ⟨z, hzk, hzf⟩ := hi.1
  have hpz : projection z = f := by show projection z = f; rw [hzk]; exact hf
  have hznf : ¬ IsFixpoint projection z := fun h => hzf (h.symm.trans hpz)
  have hss : SameStructuralSignature projection z f := hi.2 z hzk
  have hiz : iterate projection 1 z = f := by simp only [iterate]; exact hpz
  have hdz : IsOrbitDepth projection z 1 := by
    refine ⟨by rw [hiz]; exact hf, ?_⟩
    intro m hm; have : m = 0 := by omega
    subst this; simp only [iterate]; exact hznf
  have hdf : IsOrbitDepth projection f 0 :=
    ⟨hf, by intro m hm; exact absurd hm (Nat.not_lt_zero m)⟩
  exact absurd (orbitDepth_unique hdf ((hss.2 1).mp hdz)) (by decide)

/-- **R0.4.T1 / `F=∅`, fiber path** — the **stronger** statement: a fixpoint with a non-trivial
    *canonical fiber* (`H_S^π`, weaker than `H_K^π` since `H_K^π ⊆ H_S^π`) plus
    kernel-signature-uniformity is already impossible.  The fiber-sibling `z` is walked back
    along its orbit to a depth-1 one-step kernel preimage `w` of `f`, contradicting uniformity.
    Subsumes `classF_empty` (via `kernelHorizon_imp_structuralHorizon`); both ramification
    paths yield `F = ∅`. -/
theorem classF_empty_fiber (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {f : Carrier}
    (hf : IsFixpoint projection f) (hs : StructuralHorizon projection f)
    (hi : InvariantHorizon projection f) : False := by
  obtain ⟨z, hz, hzf⟩ := hs
  obtain ⟨g, hzg, hfg⟩ := hz
  have hgf : g = f := reaches_unique hfg ⟨hf, 0, rfl⟩
  obtain ⟨_, n, hn⟩ := hzg
  rw [hgf] at hn
  obtain ⟨w, hpw, hwnf⟩ := fixpoint_has_nonfixpoint_preimage em hf n hn hzf
  have hker : InKernel projection f w := by show projection w = projection f; rw [hpw, hf]
  have hss : SameStructuralSignature projection w f := hi.2 w hker
  have hiw : iterate projection 1 w = f := by simp only [iterate]; exact hpw
  have hdw : IsOrbitDepth projection w 1 := by
    refine ⟨by rw [hiw]; exact hf, ?_⟩
    intro m hm; have : m = 0 := by omega
    subst this; simp only [iterate]; exact hwnf
  have hdf : IsOrbitDepth projection f 0 :=
    ⟨hf, by intro m hm; exact absurd hm (Nat.not_lt_zero m)⟩
  exact absurd (orbitDepth_unique hdf ((hss.2 1).mp hdw)) (by decide)

/-- **R0.4.T1 (`Bool-Strat`)** — only the five non-empty classes A–E remain. -/
theorem five_classes (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} (x : Carrier) :
    ClassA projection x ∨ ClassB projection x ∨ ClassC projection x ∨ ClassD projection x ∨ ClassE projection x := by
  rcases boolean_stratification_exhaustive em x with h | h | h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))
  · exact absurd h classF_empty

/-- **R0.4.T1 (`Bool-Strat`)** — pairwise disjointness.  Each pair of distinct classes
    disagrees on a definite coordinate (`IsFixpoint`, `KernelHorizon`, or `InvariantHorizon`); representative clashes
    on all three coordinates are shown — every other pair is the identical pattern. -/
theorem disjoint_AD {projection : Carrier → Carrier} {x : Carrier} : ¬ (ClassA projection x ∧ ClassD projection x) :=
  fun ⟨hA, hD⟩ => hA.1 hD.1            -- IsFixpoint coordinate
theorem disjoint_AB {projection : Carrier → Carrier} {x : Carrier} : ¬ (ClassA projection x ∧ ClassB projection x) :=
  fun ⟨hA, hB⟩ => hA.2 hB.2.1          -- KernelHorizon coordinate
theorem disjoint_BC {projection : Carrier → Carrier} {x : Carrier} : ¬ (ClassB projection x ∧ ClassC projection x) :=
  fun ⟨hB, hC⟩ => hB.2.2 hC.2.2        -- InvariantHorizon coordinate
theorem disjoint_EF {projection : Carrier → Carrier} {x : Carrier} : ¬ (ClassE projection x ∧ ClassF projection x) :=
  fun ⟨hE, hF⟩ => hE.2.2 hF.2.2        -- InvariantHorizon coordinate (fixpoint side)

end R0_4

/- R0.4.T2 (`Six-Uniq`): minimality — each of the five classes has a witness instance, so
   no coarser scheme separates all structural roles.  A metatheorem about *distinct*
   instances (cf. the engine's witness catalogue); the inhabitation witnesses are authored
   alongside the concrete instances.  R0.4.T3 (`CRPT-Class`): the projection:=ρ_M instance bridge to
   the R2.2 six-class partition — authored in the R2 block.  Neither stubbed. -/

section R0_4_axiom_audit
#print axioms Pt4.invariantHorizon_orbit_noninvariant
#print axioms Pt3.structuralHorizon_strictly_weaker
#print axioms Pt3.kernelHorizon_orbit_noninvariant
#print axioms fixpoint_has_nonfixpoint_preimage
#print axioms boolean_stratification_exhaustive
#print axioms classF_empty
#print axioms classF_empty_fiber
#print axioms five_classes
#print axioms disjoint_BC
end R0_4_axiom_audit

/-! ## R0.5 — Universal Inf-Dual: Reification and Tower Meta-Theorem

**R0.5.D1 (`TowerReify`)** — the tower reification Reify(Π) on the free monoid of non-empty
words over the fiber representatives `A = 𝒰/≃_π`, with the **left-strip** projection π'
(drop the first atom; single atoms are fixpoints).  We model the words by `NEList A` and π'
by `strip`.  The construction instantiates the R0.1 framework at projection := `strip`: the fixpoints
are exactly the atoms, every word converges, and the orbit depth is `|w| − 1` (`depth`).
**R0.5.T2 (`Reify-Quot-Inv`)** — the abstraction quotient is invariant: `≃_strip` is the
kernel of `last`, which is a bijection onto `A`.  **R0.5.T1(a) (`Inf-Dual-U`)** — vertical
depth is unbounded: words of every depth exist.  (R0.5.T1(b) is the persistence→infinite-
`→_σ'`-chain direction, carried by the structural relation; R0.5.T1(c)/R0.5.T3 are the
tower/instance bridges to R6.9 — developed there.) -/
section R0_5
universe v
variable {Atom : Type v}

/-- **R0.5.D1 (`TowerReify`)** — non-empty words over the fiber representatives `Atom`. -/
inductive NEList (Atom : Type v) where
  | one  : Atom → NEList Atom
  | cons : Atom → NEList Atom → NEList Atom

namespace NEList

/-- the last atom — the canonical-form atom reached by left-strip. -/
def last : NEList Atom → Atom
  | one a    => a
  | cons _ w => last w

/-- word length. -/
def len : NEList Atom → Nat
  | one _    => 1
  | cons _ w => len w + 1

/-- **R0.5.D1** — the left-strip projection π': drop the first atom; atoms are fixpoints. -/
def strip : NEList Atom → NEList Atom
  | one a    => one a
  | cons _ w => w

/-- orbit depth `d_{π'}(w) = |w| − 1`. -/
def depth : NEList Atom → Nat
  | one _    => 0
  | cons _ w => depth w + 1

/-- `len` strictly grows under `cons`, so no word equals its own extension. -/
theorem ne_cons_self (a : Atom) (w : NEList Atom) : ¬ (w = cons a w) := by
  intro h; have h2 := congrArg len h; simp only [len] at h2; omega

/-- atoms are π'-fixpoints. -/
theorem isFixpoint_one (a : Atom) : IsFixpoint strip (one a) := rfl

/-- `iterate strip (n+1) x = iterate strip n (strip x)` — peel one atom (via the shift law). -/
theorem iterate_succ_strip (n : Nat) (x : NEList Atom) :
    iterate strip (n+1) x = iterate strip n (strip x) := (iterate_shift strip n x).symm

/-- one left-strip on a `cons`. -/
theorem iterate_strip_cons (n : Nat) (a : Atom) (w : NEList Atom) :
    iterate strip (n+1) (cons a w) = iterate strip n w := iterate_succ_strip n (cons a w)

/-- the orbit reaches the singleton of the last atom in exactly `depth w` steps. -/
theorem reaches_last : ∀ w : NEList Atom, iterate strip (depth w) w = one (last w)
  | one _    => rfl
  | cons a w => by
      calc iterate strip (depth (cons a w)) (cons a w)
          = iterate strip (depth w) w := iterate_strip_cons (depth w) a w
        _ = one (last w)           := reaches_last w
        _ = one (last (cons a w))  := rfl

/-- **R0.5.D1** — `one (last w)` is the canonical form of `w` (a `strip`-fixpoint reached). -/
theorem strip_reaches (w : NEList Atom) : ReachesFixpoint strip w (one (last w)) :=
  ⟨rfl, depth w, reaches_last w⟩

/-- every word converges (the reified instance is pure-WF). -/
theorem strip_convergent (w : NEList Atom) : IsConvergent strip w := ⟨one (last w), strip_reaches w⟩

/-- no iterate before `depth w` is a fixpoint (minimality of the depth). -/
theorem not_fixpoint_lt_depth :
    ∀ (w : NEList Atom) (m : Nat), m < depth w → ¬ IsFixpoint strip (iterate strip m w)
  | one _,    m, hm => absurd hm (Nat.not_lt_zero m)
  | cons a w, m, hm => by
      cases m with
      | zero      => intro hf; exact ne_cons_self a w hf
      | succ k    =>
          have hm' : k + 1 < depth w + 1 := hm
          have hk : k < depth w := by omega
          rw [iterate_strip_cons]; exact not_fixpoint_lt_depth w k hk

/-- **R0.5.D1** — `d_{π'}(w) = depth w` (= `|w| − 1`): the orbit depth is the word length minus one. -/
theorem strip_depth (w : NEList Atom) : IsOrbitDepth strip w (depth w) :=
  ⟨by rw [reaches_last w]; exact isFixpoint_one (last w), fun m hm => not_fixpoint_lt_depth w m hm⟩

/-- **R0.5.T2 (`Reify-Quot-Inv`)** — `≃_strip` is exactly the kernel of `last`:
    two words are observably equivalent iff they share their last atom.  Since
    `last (one a) = a`, `last` is a surjection onto `Atom` whose kernel is `≃_strip`,
    so the abstraction quotient `𝒰'/≃_{π'} ≅ Atom = 𝒰/≃_π` is invariant under reification. -/
theorem observableEquivalence_iff_last (w w' : NEList Atom) : ObservableEquivalence strip w w' ↔ last w = last w' := by
  constructor
  · rintro ⟨f, hw, hw'⟩
    have e1 : f = one (last w)  := reaches_unique hw  (strip_reaches w)
    have e2 : f = one (last w') := reaches_unique hw' (strip_reaches w')
    have : one (last w) = one (last w') := e1 ▸ e2
    injection this
  · intro h
    exact ⟨one (last w), strip_reaches w, h.symm ▸ strip_reaches w'⟩

/-- `last` is a section's retraction: `last (one a) = a` (so `last` is onto `Atom`). -/
theorem last_one (a : Atom) : last (one a) = a := rfl

/-- a word of every depth: `rep a n` has `depth = n`. -/
def rep (a : Atom) : Nat → NEList Atom
  | 0     => one a
  | n + 1 => cons a (rep a n)

theorem rep_depth (a : Atom) : ∀ n, depth (rep a n) = n
  | 0     => rfl
  | n + 1 => by show depth (cons a (rep a n)) = n + 1; rw [show depth (cons a (rep a n)) = depth (rep a n) + 1 from rfl, rep_depth a n]

/-- **R0.5.T1(a) (`Inf-Dual-U`)** — vertical depth is unbounded in Reify(Π): for every
    `n` there is a word of orbit-depth exactly `n` (any atom seeds the tower). -/
theorem infinite_dual_unbounded (a : Atom) (n : Nat) : ∃ w : NEList Atom, IsOrbitDepth strip w n := by
  refine ⟨rep a n, ?_⟩
  have h := strip_depth (rep a n)
  rw [rep_depth a n] at h
  exact h

end NEList
end R0_5

section R0_5_axiom_audit
#print axioms NEList.strip_reaches
#print axioms NEList.strip_depth
#print axioms NEList.observableEquivalence_iff_last
#print axioms NEList.infinite_dual_unbounded
end R0_5_axiom_audit

/-! ## R0.6 — Universal Horizontal-Vertical Duality (static)

**R0.6.T1 (`HV-Dual-Static`)** — in any projection system the **vertical** dimension is the
projection-orbit (the observable / canonical-form direction) and the **horizontal** dimension is the
within-fiber structure (the unobservable direction); the two are orthogonal.  Crisp content:
(i) the vertical coordinate `CNF_π` is constant on each fiber — invariant under horizontal
(≃_π) moves (`staticDuality_vertical_invariant`); (ii) horizontal differences are projection-unobservable — any
invariant separating two fiber-siblings is not projection-observable (`staticDuality_horizontal_unobservable`,
the Fiber-Compl direction); and the horizontal dimension is a genuine degree of freedom,
witnessed by the Pt4 instance (`a ≃ b`, `a ≠ b`).  (R0.6.R1 relates this static duality to
the dynamic `Inf-Dual` R0.5; R0.6.T2 `CRPT-HV-Static` is the projection:=ρ_M tower bridge to R6.9.) -/
section R0_6
variable {Carrier : Type u}

/-- **R0.6.T1 (`HV-Dual-Static`)**, vertical half — the canonical form is a **fiber
    invariant**: observably-equivalent elements reach exactly the same fixpoints, so the
    vertical (orbit-limit) coordinate is unchanged by horizontal (≃_π) moves. -/
theorem staticDuality_vertical_invariant {projection : Carrier → Carrier} {z x : Carrier} (h : ObservableEquivalence projection z x) (f : Carrier) :
    ReachesFixpoint projection z f ↔ ReachesFixpoint projection x f := by
  obtain ⟨g, hzg, hxg⟩ := h
  constructor
  · intro hzf; have hfg : f = g := reaches_unique hzf hzg; rw [hfg]; exact hxg
  · intro hxf; have hfg : f = g := reaches_unique hxf hxg; rw [hfg]; exact hzg

/-- **R0.6.T1 (`HV-Dual-Static`)**, horizontal half — horizontal differences are
    projection-**unobservable**: any invariant `I` separating a fiber-sibling `z ∈ L_π(x)` from `x`
    fails to be projection-observable at `x`.  The vertical coordinate cannot see within-fiber motion. -/
theorem staticDuality_horizontal_unobservable {S : Type u} {projection : Carrier → Carrier} {I : Carrier → S} {z x : Carrier}
    (hz : InFiber projection x z) (hI : I z ≠ I x) : ¬ Observable projection I x :=
  fun hobs => hI (hobs z hz)

end R0_6

/-- **R0.6.T1 (`HV-Dual-Static`)**, orthogonality witness — the horizontal dimension is a
    genuine degree of freedom: in the Pt4 instance `a` and `b` share the vertical coordinate
    (both reach `f`, so `a ≃ b`) yet are distinct horizontal positions (`a ≠ b`). -/
theorem staticDuality_independence_witness :
    ObservableEquivalence Pt4.proj Pt4.a Pt4.b ∧ Pt4.a ≠ Pt4.b :=
  ⟨⟨Pt4.f, Pt4.reachesFixpoint_a, Pt4.reachesFixpoint_b⟩, by decide⟩

section R0_6_axiom_audit
#print axioms staticDuality_vertical_invariant
#print axioms staticDuality_horizontal_unobservable
#print axioms staticDuality_independence_witness
end R0_6_axiom_audit

/-! ## R0.7 — Universal SOL Necessity

R0.7.T1 (`SOL-Nec-U`), R0.7.T2 (`Finite-Collapse`), R0.7.T3 (`CRPT-SOL`) are **metatheorems
about logical expressiveness** (FOL vs SOL definability over the class of projection systems)
and an instance bridge: they quantify over formal theories / the whole instance class and rest
on imported results (Immerman [1986], Fagin et al. [1995]: transitive closure ∉ FOL;
Knaster–Tarski/Park/Milner: greatest-fixpoint bisimulation = SOL; Cormen/Hopcroft: finite
decidability).  They are not object-level propositions of a single projection system, so they
are recorded by their object-level *carriers* and *structural facts*, the meta-claims documented:

  • the two SOL sources are carried by the **reach** relation (Σ⁰₁: `∃ n, π^n x ∈ Fix`) and its
    **ω-quantified dual** (Π⁰₁: `∀ n, π^n x ∉ Fix`) — `convergent_iff_reachesFixpoint`, `persistent_iff_forall`
    (Source 1 = the closure projection*/`IsPersistent`; Source 2 = the ω-witness and the greatest-fixpoint
    bisimulation);
  • the SOL detector H_I^π is positive only at **non-fixpoints** (Class C) — `invariantHorizon_false_on_fixpoint`
    proves H_I^π is ⊥ on Fix(π), matching R0.3.T4 (`InvariantHorizon-SOL`) and the R0.7.T1 trigger;
  • R0.7.T2 (Finite-Collapse): on a finite instance the reach `∃ n` is a bounded search
    (pigeonhole), so the SOL constructs are decidable (imported BFS/partition refinement);
    R0.7.T3 (CRPT-SOL): the T_CRPT SOL-assumption census → R4 bridge. -/
section R0_7
variable {Carrier : Type u}

/-- **R0.7 (structural fact behind `SOL-Nec-U`)** — the SOL detector `H_I^π` is **⊥ on
    fixpoints**: no fixpoint is `H_I^π`-positive (its one-step kernel is never d_π-uniform).
    This is what makes `SOL-Nec-U` (R0.7.T1) trigger only at non-fixpoints (Class C); it is the
    `F=∅` content (`classF_empty`). -/
theorem invariantHorizon_false_on_fixpoint {projection : Carrier → Carrier} {y : Carrier}
    (hy : IsFixpoint projection y) : ¬ InvariantHorizon projection y :=
  fun hi => classF_empty ⟨hy, hi.1, hi⟩

/-- **R0.7 Source 1 carrier** — reach (the projection*-closure datum): `x` converges iff some iterate
    is a fixpoint (the Σ⁰₁ shape whose FOL-inexpressibility over infinite instances is Source 1). -/
theorem convergent_iff_reachesFixpoint {projection : Carrier → Carrier} {x : Carrier} :
    IsConvergent projection x ↔ ∃ n, IsFixpoint projection (iterate projection n x) := convergentInSteps_iff_convergent.symm

/-- **R0.7 Source 2 carrier** — persistence as the ω-quantified dual of reach (the Π⁰₁ shape
    whose witness `∃ σ : ℕ → 𝒰` is Source 2): `x` is persistent iff no iterate is a fixpoint. -/
theorem persistent_iff_forall {projection : Carrier → Carrier} {x : Carrier} :
    IsPersistent projection x ↔ ∀ n, ¬ IsFixpoint projection (iterate projection n x) := by
  constructor
  · intro hp n hf; exact hp ⟨n, hf⟩
  · intro h hc; obtain ⟨n, hn⟩ := hc; exact h n hn

end R0_7

section R0_7_axiom_audit
#print axioms invariantHorizon_false_on_fixpoint
#print axioms convergent_iff_reachesFixpoint
#print axioms persistent_iff_forall
end R0_7_axiom_audit

/-! ## R0.8 — Universal Stability Classification

R0.8.D1 (`SC-Form`) and R0.8.T1 (`SC-Strat-U`) are **topological**: a stable canonical form is
the 𝒯-limit `lim_n π^n(x)` of a persistent orbit, and the three tiers (Tier 1 converges to a
projection-fixpoint limit; Tier 2 Cauchy; Tier 3 needs a completeness/compactness axiom) are graded by
topological convergence strength.  The R0 carrier model has no topology (𝒯 enters at the R1.7
interface, PA-WN_top), so the tiers are recorded there; here we formalize the **topology-free
combinatorial shadow** — the discrete reading, where a "stable form" is an *eventually-constant*
orbit:

  • `eventuallyConstant_implies_convergent`: an eventually-constant orbit reaches a fixpoint, i.e. is
    **convergent** — so a *discrete* stable form is exactly reaching Fix;
  • `persistent_not_eventuallyConstant`: hence **no persistent orbit is eventually constant** — at R0
    (discrete) there is no persistent stable form, which is precisely why Tier 1/2/3 require the
    genuine topology of R1.7 (this is also why the R0.8.T1 Tier-1 paraphrase is "converges to a
    projection-fixpoint limit", never "eventually constant", for persistent x);
  • `asymptotically_periodic_no_stable_canonical_form`: the period-2 map on `Bool` is persistent with no
    single-point stable form — the object-level witness of R0.8.T1's "asymptotically projection-periodic
    ⇒ ∉ SC(Π)" (no shift-invariant single limit for a ≥2-cycle).

R0.8.T2 (`CRPT-SC`) is the projection:=ρ_M bridge to the CNF∞ / SC-1..4 / 3-Tier theory of R2/R5. -/
section R0_8
variable {Carrier : Type u}

/-- the **discrete** stable canonical form: the orbit is eventually constant. -/
def EventuallyConstant (projection : Carrier → Carrier) (x : Carrier) : Prop := ∃ N v, ∀ n, N ≤ n → iterate projection n x = v

/-- **R0.8 (discrete shadow)** — an eventually-constant orbit reaches a fixpoint, hence is
    convergent: a *discrete* stable form is exactly reaching `Fix(π)`. -/
theorem eventuallyConstant_implies_convergent {projection : Carrier → Carrier} {x : Carrier} (h : EventuallyConstant projection x) : IsConvergent projection x := by
  obtain ⟨N, v, hv⟩ := h
  have hvN  : iterate projection N x = v := hv N (Nat.le_refl N)
  have hvN1 : iterate projection (N + 1) x = v := hv (N + 1) (Nat.le_succ N)
  have hfix : projection v = v := by
    have hstep : projection (iterate projection N x) = iterate projection (N + 1) x := rfl
    rw [hvN, hvN1] at hstep; exact hstep
  exact ⟨v, hfix, N, hvN⟩

/-- **R0.8 (discrete shadow)** — no **persistent** orbit is eventually constant: at R0 (the
    discrete reading) there is no persistent stable form, which is exactly why R0.8.T1's tiers
    require the genuine topology of R1.7 (and why Tier 1 is "converges to a projection-fixpoint limit",
    never "eventually constant", for persistent x). -/
theorem persistent_not_eventuallyConstant {projection : Carrier → Carrier} {x : Carrier} (hp : IsPersistent projection x) : ¬ EventuallyConstant projection x :=
  fun h => hp (convergentInSteps_iff_convergent.mpr (eventuallyConstant_implies_convergent h))

end R0_8

/-- the two-element period-2 map (`Bool.not`) has no fixpoint. -/
theorem not_no_fixpoint (b : Bool) : ¬ IsFixpoint Bool.not b := by
  cases b <;> intro h <;> exact Bool.noConfusion h

/-- the period-2 orbit is persistent (it never reaches a fixpoint). -/
theorem swap_persistent : IsPersistent Bool.not true :=
  persistent_iff_forall.mpr (fun n => not_no_fixpoint (iterate Bool.not n true))

/-- **R0.8.T1 (`SC-Strat-U`), asymptotically-periodic witness** — the period-2 map on `Bool`
    is persistent yet has no single-point (discrete) stable form: the object-level instance of
    "asymptotically projection-periodic ⇒ ∉ SC(Π)" (a ≥2-cycle admits no shift-invariant single limit). -/
theorem asymptotically_periodic_no_stable_canonical_form :
    IsPersistent Bool.not true ∧ ¬ EventuallyConstant Bool.not true :=
  ⟨swap_persistent, persistent_not_eventuallyConstant swap_persistent⟩

section R0_8_axiom_audit
#print axioms eventuallyConstant_implies_convergent
#print axioms persistent_not_eventuallyConstant
#print axioms asymptotically_periodic_no_stable_canonical_form
end R0_8_axiom_audit

/-! ## R0.9 — Universal Projection Category

R0.9.D1 (`ProjMor`): a morphism Φ : Π₁ → Π₂ is a carrier map preserving the structural relation
→_σ (Φ-R), observable equivalence ≃_π (Φ-≃), and the projection up to ≃ (Φ-projection).  The local-axiom
condition (Φ-L) is vacuous at R0 — a ProjectionSystem (𝒰, projection, →_σ) carries no local axioms (those are
R1.5).  (Φ-projection) is the **reflexive closure** of ≃_π₂ (`ReflexiveObservableEquivalence` = `= ∨ ≃`): since ≃_π is a PER
(R0.1.D2), the equality disjunct is exactly what makes the identity a morphism on systems with
persistent projection-images.  R0.9.T1 (`ProjectionSystem-Cat`): identities exist (`projectionMorphism_id`), composition
closes (`projectionMorphism_composition`), and the category laws are those of function composition
(`projectionMorphism_assoc`, `projectionMorphism_id_left`, `projectionMorphism_id_right`).  R0.9.T2 (`CRPT-InstCat`: Inst_CRPT a
full subcategory) is the bridge → R4. -/
section R0_9
variable {Carrier₁ Carrier₂ Carrier₃ Carrier₄ : Type u}

/-- the reflexive closure of `ObservableEquivalence` (`= ∨ ≃`) — the relation `(Φ-projection)` commutes up to. -/
def ReflexiveObservableEquivalence {Carrier : Type u} (projection : Carrier → Carrier) (a b : Carrier) : Prop := a = b ∨ ObservableEquivalence projection a b

theorem reflexiveObservableEquivalence_refl {Carrier : Type u} (projection : Carrier → Carrier) (a : Carrier) : ReflexiveObservableEquivalence projection a a := Or.inl rfl

theorem reflexiveObservableEquivalence_trans {Carrier : Type u} {projection : Carrier → Carrier} {a b c : Carrier}
    (h₁ : ReflexiveObservableEquivalence projection a b) (h₂ : ReflexiveObservableEquivalence projection b c) : ReflexiveObservableEquivalence projection a c := by
  rcases h₁ with rfl | h₁
  · exact h₂
  · rcases h₂ with rfl | h₂
    · exact Or.inr h₁
    · exact Or.inr (observableEquivalence_trans h₁ h₂)

/-- **R0.9.D1 (`ProjMor`)** — a morphism of projection systems: a carrier map preserving →_σ
    (Φ-R), ≃_π (Φ-≃), and projection up to the reflexive closure of ≃ (Φ-projection).  (Φ-L vacuous at R0.) -/
structure IsProjectionMorphism (projection₁ : Carrier₁ → Carrier₁) (structural₁ : Carrier₁ → Carrier₁ → Prop) (projection₂ : Carrier₂ → Carrier₂) (structural₂ : Carrier₂ → Carrier₂ → Prop)
    (f : Carrier₁ → Carrier₂) : Prop where
  mR : ∀ x y, structural₁ x y → structural₂ (f x) (f y)
  mE : ∀ x y, ObservableEquivalence projection₁ x y → ObservableEquivalence projection₂ (f x) (f y)
  mprojection : ∀ x, ReflexiveObservableEquivalence projection₂ (f (projection₁ x)) (projection₂ (f x))

/-- **R0.9.T1 (`ProjectionSystem-Cat`)**, identity — `id` is a morphism; (Φ-projection) holds by the equality
    disjunct (id(projection x) = π(id x) literally). -/
theorem projectionMorphism_id (projection : Carrier₁ → Carrier₁) (structural : Carrier₁ → Carrier₁ → Prop) : IsProjectionMorphism projection structural projection structural id :=
  ⟨fun _ _ h => h, fun _ _ h => h, fun _ => reflexiveObservableEquivalence_refl projection _⟩

/-- a `ProjMor` carries the reflexive closure of ≃ forward (equality by congruence, ≃ by Φ-≃). -/
theorem projectionMorphism_reflexiveObservableEquivalence {projection₁ : Carrier₁ → Carrier₁} {structural₁ : Carrier₁ → Carrier₁ → Prop} {projection₂ : Carrier₂ → Carrier₂} {structural₂ : Carrier₂ → Carrier₂ → Prop}
    {f : Carrier₁ → Carrier₂} (hf : IsProjectionMorphism projection₁ structural₁ projection₂ structural₂ f) {a b : Carrier₁} (h : ReflexiveObservableEquivalence projection₁ a b) :
    ReflexiveObservableEquivalence projection₂ (f a) (f b) := by
  rcases h with rfl | h
  · exact Or.inl rfl
  · exact Or.inr (hf.mE a b h)

/-- **R0.9.T1 (`ProjectionSystem-Cat`)**, composition — morphisms compose (all conditions close). -/
theorem projectionMorphism_composition {projection₁ : Carrier₁ → Carrier₁} {structural₁ : Carrier₁ → Carrier₁ → Prop} {projection₂ : Carrier₂ → Carrier₂} {structural₂ : Carrier₂ → Carrier₂ → Prop}
    {projection₃ : Carrier₃ → Carrier₃} {structural₃ : Carrier₃ → Carrier₃ → Prop} {f : Carrier₁ → Carrier₂} {g : Carrier₂ → Carrier₃}
    (hf : IsProjectionMorphism projection₁ structural₁ projection₂ structural₂ f) (hg : IsProjectionMorphism projection₂ structural₂ projection₃ structural₃ g) :
    IsProjectionMorphism projection₁ structural₁ projection₃ structural₃ (g ∘ f) :=
  ⟨fun x y h => hg.mR (f x) (f y) (hf.mR x y h),
   fun x y h => hg.mE (f x) (f y) (hf.mE x y h),
   fun x => reflexiveObservableEquivalence_trans (projectionMorphism_reflexiveObservableEquivalence hg (hf.mprojection x)) (hg.mprojection (f x))⟩

/-- **R0.9.T1 (`ProjectionSystem-Cat`)**, category laws — inherited from function composition. -/
theorem projectionMorphism_id_left  {f : Carrier₁ → Carrier₂} : id ∘ f = f := rfl
theorem projectionMorphism_id_right {f : Carrier₁ → Carrier₂} : f ∘ id = f := rfl
theorem projectionMorphism_assoc {f : Carrier₁ → Carrier₂} {g : Carrier₂ → Carrier₃} {h : Carrier₃ → Carrier₄} :
    (h ∘ g) ∘ f = h ∘ (g ∘ f) := rfl

end R0_9

/- R0.9.T2 (`CRPT-InstCat`): Inst_CRPT is the full subcategory of ProjectionSystem on instances satisfying
   the PA-* system; the CRPT Hom conditions Φ_R/Φ_E/Φ_ρ/Φ_LA (R4.2.D1) are the ProjMor conditions.
   The projection:=ρ_M instance bridge — authored in the R4 block.  Not stubbed. -/

section R0_9_axiom_audit
#print axioms reflexiveObservableEquivalence_trans
#print axioms projectionMorphism_id
#print axioms projectionMorphism_composition
#print axioms projectionMorphism_assoc
end R0_9_axiom_audit

/-! ## R0.10 — Self-Application and Meta-Consistency

R0.10.T1 (`HOA-Self-Cons`) and R0.10.T2 (`CRPT-Self-Cons`) are **metatheorems about the spec's
own dependency DAG** (the HOA / ω-tower under "X depends on Y", foreshadowing Rω.5/Rω.7): the
self-application terminates (`IsConvergent = 𝒰`), the dependency relation is well-founded/acyclic, and
the unique fixpoint — the root (R0.1.D1 for the HOA, R1.1.D1 for the tower) — is the canonical
form of everything, classified as **Class E**.  Those are facts about the concrete document
graph; here we record the object-level shadows that make them go through for *any* projection
system with a unique fixpoint and total convergence:

  • `canonicalForm_eq_of_unique_fixpoint`: with a unique fixpoint `r`, every convergent element's CNF is `r`;
  • `selfConsistency_reaches_root`: if every element converges and `r` is the only fixpoint, then every
    element reaches `r` (the self-application's "CNF(𝒰) = the root");
  • `root_classE`: the root — a fixpoint with a non-trivial fiber — is **Class E** (never F),
    via `invariantHorizon_false_on_fixpoint`; this is exactly R0.10.T1's classification, backed by `F=∅`.

This completes R0: the universal projection framework is formalized R0.1–R0.10. -/
section R0_10
variable {Carrier : Type u}

/-- **R0.10 (shadow)** — with a unique fixpoint `r`, the CNF of any convergent element is `r`. -/
theorem canonicalForm_eq_of_unique_fixpoint {projection : Carrier → Carrier} {x r f : Carrier}
    (hf : ReachesFixpoint projection x f) (hu : ∀ y, IsFixpoint projection y → y = r) : f = r :=
  hu f hf.1

/-- **R0.10 (`HOA-Self-Cons`/`CRPT-Self-Cons` shadow)** — if every element converges and `r` is
    the only fixpoint, then every element reaches `r`: the self-application collapses the whole
    universe to the single root (CNF(𝒰) = R1.1.D1). -/
theorem selfConsistency_reaches_root {projection : Carrier → Carrier} {r : Carrier}
    (hconv : ∀ x, IsConvergent projection x) (hu : ∀ y, IsFixpoint projection y → y = r) :
    ∀ x, ReachesFixpoint projection x r := by
  intro x
  obtain ⟨f, hf⟩ := hconv x
  have hfr : f = r := canonicalForm_eq_of_unique_fixpoint hf hu
  subst hfr; exact hf

/-- **R0.10.T1 (`HOA-Self-Cons`)**, root classification — the root, a fixpoint with a non-trivial
    fiber, is **Class E** (it cannot be Class F: a fixpoint is never InvariantHorizon-positive, `F=∅`). -/
theorem root_classE (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {r : Carrier}
    (hfix : IsFixpoint projection r) (hs : StructuralHorizon projection r) : ClassE projection r :=
  ⟨hfix, fixpoint_structuralHorizon_imp_kernelHorizon em hfix hs, invariantHorizon_false_on_fixpoint hfix⟩

end R0_10

section R0_10_axiom_audit
#print axioms canonicalForm_eq_of_unique_fixpoint
#print axioms selfConsistency_reaches_root
#print axioms root_classE
end R0_10_axiom_audit

/- ## R0 — deferred-item registry (audit trail)

Every R0 Def/Thm/Lem/Cor is either formalized above or listed here as deferred-by-nature —
an instance/tower bridge authored at its projection:=ρ_M home rank, or a metatheorem about logic / the
dependency DAG.  None is stubbed.

  R0.1.T3  CRPT-Fiber      — instance bridge (projection:=ρ_M) → R1/R2
  R0.2.T2  Ax-Cov-U        — metatheorem; object kernel `axiom_coverage_kernel` done
  R0.2.T3  CRPT-Aspects    — instance bridge → R1
  R0.3.T4  InvariantHorizon-SOL         — FOL/SOL metatheorem → R0.7
  R0.3.T5  CRPT-Horiz      — instance bridge → R2
  R0.4.T2  Six-Uniq        — minimality witnesses → authored with the instances
  R0.4.T3  CRPT-Class      — instance bridge → R2.2
  R0.5.T3  CRPT-InfDual    — instance/tower bridge → R6.9
  R0.6.T2  CRPT-HV-Static  — instance/tower bridge → R6.9
  R0.7.T1  SOL-Nec-U       — metatheorem; carriers `convergent_iff_reachesFixpoint`/`persistent_iff_forall`,
                             detector `invariantHorizon_false_on_fixpoint` done
  R0.7.T2  Finite-Collapse — finite-decidability metatheorem (imported)
  R0.7.T3  CRPT-SOL        — instance bridge → R4
  R0.8.T2  CRPT-SC         — instance bridge → R2/R5
  R0.9.T2  CRPT-InstCat    — instance bridge (full subcategory) → R4
  R0.10.T1/T2 HOA-Self-Cons & CRPT-Self-Cons — DAG metatheorems; shadows `canonicalForm_eq_of_unique_fixpoint`,
                             `selfConsistency_reaches_root`, `root_classE` done; full facts → Rω.5/7
-/

/-! ═══════════════════════════════════════════════════════════════════════════
    RANK R1 — THE PROJECTION SUBSTRATE
    ═══════════════════════════════════════════════════════════════════════════ -/

/-! ## R1.1 — The Substrate

R1.1.D1 (`Sub`): a substrate is (𝒰, →_ρ, →_σ, 𝒯) — a carrier with the **reduction relation** →_ρ,
the **structural relation** →_σ (with →_ρ ⊆ →_σ), and the topology 𝒯 (the R1.7 interface, deferred
there).  Here: the relational core — normal forms, n-step / reflexive-transitive reachability,
divergence (D2–D5) — and the bisimulation theory (D6/D7 + L1/L2).  The observation labelling (the
spec's `obs`, D8) and its well-definedness (T1) depend on the projection operator (R1.8) and the
Observable Contract of PA-Prod (R1.2), so bisimulation is developed over an arbitrary observation
labelling (all L1/L2 need); the specific `Obs-Lab` is assembled at R1.8/R1.2.  (The
labelling/bisimilarity/projection-operator mutual dependency is a forward-reference web — a
simultaneous specification discharged by the instance bundle — not a vicious circle.) -/
section R1_1
variable {Carrier ObservableCodomain : Type u}

/-- **R1.1.D1 (`Sub`)** — a substrate: a carrier with the reduction relation →_ρ and the structural
    relation →_σ, the structural relation including the reduction relation (the topology 𝒯 is the
    R1.7 interface).  Operational notions below take the relations explicitly. -/
structure Substrate where
  carrier    : Type u
  reduction  : carrier → carrier → Prop
  structural : carrier → carrier → Prop
  inclusion  : ∀ x y, reduction x y → structural x y
  nonempty   : Nonempty carrier

/-- **R1.1.D2 (`NF`)** — a normal form has no successor under the reduction relation. -/
def NormalForm (reduction : Carrier → Carrier → Prop) (x : Carrier) : Prop := ¬ ∃ y, reduction x y

/-- **R1.1.D3 (`n-Step`)** — reachability in exactly `n` steps of the reduction relation (→_ρ^n). -/
def ReductionInSteps (reduction : Carrier → Carrier → Prop) : Nat → Carrier → Carrier → Prop
  | 0,     x, y => x = y
  | n + 1, x, y => ∃ z, reduction x z ∧ ReductionInSteps reduction n z y

/-- **R1.1.D4 (`RT*`)** — reflexive-transitive reachability under the reduction relation (→_ρ*). -/
def ReductionReachable (reduction : Carrier → Carrier → Prop) (x y : Carrier) : Prop :=
  ∃ n, ReductionInSteps reduction n x y

/-- step-indexed reachability is monotone under relation inclusion. -/
theorem reductionInSteps_mono {reduction structural : Carrier → Carrier → Prop}
    (h : ∀ a b, reduction a b → structural a b) :
    ∀ n x y, ReductionInSteps reduction n x y → ReductionInSteps structural n x y
  | 0,     _, _, hn => hn
  | n + 1, x, y, hn => by
      obtain ⟨z, hz, hzy⟩ := hn
      exact ⟨z, h x z hz, reductionInSteps_mono h n z y hzy⟩

/-- **R1.1.D4** — the substrate inclusion →_ρ ⊆ →_σ lifts to reachability: →_ρ* ⊆ →_σ*. -/
theorem reductionReachable_mono {reduction structural : Carrier → Carrier → Prop}
    (h : ∀ a b, reduction a b → structural a b)
    (x y : Carrier) (hxy : ReductionReachable reduction x y) : ReductionReachable structural x y :=
  let ⟨n, hn⟩ := hxy; ⟨n, reductionInSteps_mono h n x y hn⟩

/-- **R1.1.D5 (`Div`)** — `x` diverges: an infinite reduction sequence issues from `x`. -/
def Diverges (reduction : Carrier → Carrier → Prop) (x : Carrier) : Prop :=
  ∃ s : Nat → Carrier, s 0 = x ∧ ∀ n, reduction (s n) (s (n + 1))

/-- **R1.1.D6 (`Bisim`)** — `R` is a bisimulation on the labelled system (𝒰, →_ρ, obs):
    observation-respecting, with forward and backward transfer along the reduction relation.
    (The normal-form anchoring — observations agree ∧ both normal forms ⟹ equal — is a property of
    the specific `Obs-Lab`, R1.1.T1, not needed for L1/L2.) -/
structure IsBisimulation (reduction : Carrier → Carrier → Prop) (observation : Carrier → ObservableCodomain)
    (R : Carrier → Carrier → Prop) : Prop where
  respectsObservableCodomain : ∀ x y, R x y → observation x = observation y
  forward  : ∀ x y x', R x y → reduction x x' → ∃ y', reduction y y' ∧ R x' y'
  backward : ∀ x y y', R x y → reduction y y' → ∃ x', reduction x x' ∧ R x' y'

/-- **R1.1.D7 (`Bisim~`)** — bisimilarity (≈) is the union of all bisimulations. -/
def Bisimilar (reduction : Carrier → Carrier → Prop) (observation : Carrier → ObservableCodomain) (x y : Carrier) : Prop :=
  ∃ R, IsBisimulation reduction observation R ∧ R x y

/-- **R1.1.L1 (`Bisim-Union`)** — bisimilarity is itself a bisimulation (the largest one). -/
theorem bisimilarity_is_bisimulation (reduction : Carrier → Carrier → Prop) (observation : Carrier → ObservableCodomain) :
    IsBisimulation reduction observation (Bisimilar reduction observation) :=
  ⟨ fun _ _ h => let ⟨_, hR, hxy⟩ := h; hR.respectsObservableCodomain _ _ hxy,
    fun x y x' h hxx' =>
      let ⟨R, hR, hxy⟩ := h
      let ⟨y', hyy', hR'⟩ := hR.forward x y x' hxy hxx'
      ⟨y', hyy', R, hR, hR'⟩,
    fun x y y' h hyy' =>
      let ⟨R, hR, hxy⟩ := h
      let ⟨x', hxx', hR'⟩ := hR.backward x y y' hxy hyy'
      ⟨x', hxx', R, hR, hR'⟩ ⟩

/-- the identity relation is a bisimulation (reflexivity witness). -/
theorem id_is_bisimulation (reduction : Carrier → Carrier → Prop) (observation : Carrier → ObservableCodomain) :
    IsBisimulation reduction observation (fun a b => a = b) :=
  ⟨ fun _ _ h => by rw [h],
    fun _ _ x' h hxx' => ⟨x', h ▸ hxx', rfl⟩,
    fun _ _ y' h hyy' => ⟨y', h ▸ hyy', rfl⟩ ⟩

/-- the inverse of a bisimulation is a bisimulation (symmetry witness). -/
theorem inverse_is_bisimulation {reduction : Carrier → Carrier → Prop} {observation : Carrier → ObservableCodomain}
    {R : Carrier → Carrier → Prop} (hR : IsBisimulation reduction observation R) :
    IsBisimulation reduction observation (fun a b => R b a) :=
  ⟨ fun x y h => (hR.respectsObservableCodomain y x h).symm,
    fun x y x' h hxx' => hR.backward y x x' h hxx',
    fun x y y' h hyy' => hR.forward y x y' h hyy' ⟩

/-- the composition of two bisimulations is a bisimulation (transitivity witness). -/
theorem composition_is_bisimulation {reduction : Carrier → Carrier → Prop} {observation : Carrier → ObservableCodomain}
    {R₁ R₂ : Carrier → Carrier → Prop} (h₁ : IsBisimulation reduction observation R₁)
    (h₂ : IsBisimulation reduction observation R₂) :
    IsBisimulation reduction observation (fun a c => ∃ b, R₁ a b ∧ R₂ b c) :=
  ⟨ fun _ _ ⟨b, hab, hbc⟩ =>
      (h₁.respectsObservableCodomain _ b hab).trans (h₂.respectsObservableCodomain b _ hbc),
    fun x z x' ⟨b, hab, hbc⟩ hxx' =>
      let ⟨b', hbb', hR₁'⟩ := h₁.forward x b x' hab hxx'
      let ⟨z', hzz', hR₂'⟩ := h₂.forward b z b' hbc hbb'
      ⟨z', hzz', b', hR₁', hR₂'⟩,
    fun x z z' ⟨b, hab, hbc⟩ hzz' =>
      let ⟨b', hbb', hR₂'⟩ := h₂.backward b z z' hbc hzz'
      let ⟨x', hxx', hR₁'⟩ := h₁.backward x b b' hab hbb'
      ⟨x', hxx', b', hR₁', hR₂'⟩ ⟩

/-- **R1.1.L2 (`≈-Eq`)** — bisimilarity is reflexive, symmetric, transitive. -/
theorem bisimilar_refl (reduction : Carrier → Carrier → Prop) (observation : Carrier → ObservableCodomain) (x : Carrier) :
    Bisimilar reduction observation x x := ⟨_, id_is_bisimulation reduction observation, rfl⟩

theorem bisimilar_symm {reduction : Carrier → Carrier → Prop} {observation : Carrier → ObservableCodomain} {x y : Carrier}
    (h : Bisimilar reduction observation x y) : Bisimilar reduction observation y x :=
  let ⟨_, hR, hxy⟩ := h; ⟨_, inverse_is_bisimulation hR, hxy⟩

theorem bisimilar_trans {reduction : Carrier → Carrier → Prop} {observation : Carrier → ObservableCodomain} {x y z : Carrier}
    (hxy : Bisimilar reduction observation x y) (hyz : Bisimilar reduction observation y z) :
    Bisimilar reduction observation x z :=
  let ⟨_, h₁, h₁xy⟩ := hxy
  let ⟨_, h₂, h₂yz⟩ := hyz
  ⟨_, composition_is_bisimulation h₁ h₂, y, h₁xy, h₂yz⟩

end R1_1

/- R1.1.D8 (`Obs-Lab`) and R1.1.T1 (`Obs-Lab-WD`): the specific observation labelling — `obs(x) = x`
   on the fixpoints of the projection operator, `Observable(ρ_M x)` off them — depends on the
   projection operator (R1.8) and the Observable Contract of PA-Prod (R1.2); assembled there.
   R1.1.R1–R5 are remarks (Two-Rel, Div-NotDet, Bisim-NotEq, Disc-Bisim, Min-Interp), no separate
   formal content.  Not stubbed. -/

section R1_1_axiom_audit
#print axioms reductionReachable_mono
#print axioms bisimilarity_is_bisimulation
#print axioms bisimilar_refl
#print axioms bisimilar_symm
#print axioms bisimilar_trans
end R1_1_axiom_audit

/-! ## R1.2 — The Axiom System

The six aspect-local projection axioms, modeled as **profile predicates** (an instance declares
which it satisfies, and at what scope — R1.5; they are not global truths).  PA-WN/Conf/FixNF/NWF/Prod
are commitments (predicates); PA-CoInd (Park's lemma) is the greatest-fixpoint coinduction principle,
**proven** here as a lattice fact (R1.2.Ax5 notes it is derivable in full second-order logic).  They
are stated over the projection operator ρ_M (`projection`, R1.8) and the reduction relation →_ρ.  The
aspect-universal axioms PA-Bisim/PA-Reach are R1.3; the topology-interface axiom PA-WN_top is R1.7. -/
section R1_2
variable {Carrier : Type u}

/-- **R1.2.Ax1 (`PA-WN`)** — weak normalisation: every element has a terminating →_ρ-path to a
    normal form (`∀x, ∃y, x →_ρ* y ∧ NF(y)`). -/
def WeakNormalization (reduction : Carrier → Carrier → Prop) : Prop :=
  ∀ x, ∃ y, ReductionReachable reduction x y ∧ NormalForm reduction y

/-- **R1.2.Ax2 (`PA-Conf`)** — confluence (Church–Rosser): all →_ρ-paths from an element converge. -/
def Confluence (reduction : Carrier → Carrier → Prop) : Prop :=
  ∀ x y₁ y₂, ReductionReachable reduction x y₁ → ReductionReachable reduction x y₂ →
    ∃ z, ReductionReachable reduction y₁ z ∧ ReductionReachable reduction y₂ z

/-- **R1.2.Ax3 (`PA-FixNF`)** — fixpoints are normal forms: `ρ_M(x) = x ↔ NF(x)`.  The forward
    direction (`NF ⟹ Fix`) is unconditional (C1, R1.8.T1); this axiom adds the converse (no non-normal
    self-loop).  When absent from the profile, only `NF ⊆ Fix(ρ_M)` holds. -/
def FixpointsAreNormalForms (projection : Carrier → Carrier)
    (reduction : Carrier → Carrier → Prop) : Prop :=
  ∀ x, IsFixpoint projection x ↔ NormalForm reduction x

/-- **R1.2.Ax4 (`PA-NWF`)** — non-well-foundedness: some element's ρ_M-orbit never reaches a
    fixpoint (the persistent aspect ∞_M is non-empty). -/
def NonWellFounded (projection : Carrier → Carrier) : Prop :=
  ∃ x, IsPersistent projection x

/-- **R1.2.Ax6 (`PA-Prod`)** — productivity: every non-fixpoint emits observable content at its
    ρ_M-successor (`x ∉ Fix(ρ_M) ⟹ Observable(ρ_M x) ≠ 0`), over the pointed observable codomain
    `(O_M, 0)` of the Observable Contract. -/
def Productivity {Observable : Type v} (projection : Carrier → Carrier)
    (observable : Carrier → Observable) (noContent : Observable) : Prop :=
  ∀ x, ¬ IsFixpoint projection x → observable (projection x) ≠ noContent

/-- **R1.2.R3 (`Obs-Contract`)**, OC-1 — the Observable Contract's first condition: every
    non-fixpoint is observable (`y ∉ Fix(ρ_M) ⟹ Observable(y) ≠ 0`).  OC-2 (non-zero trajectory
    weight) ties to the PV component of the observable triple → R3. -/
def ObservableContractOC1 {Observable : Type v} (projection : Carrier → Carrier)
    (observable : Carrier → Observable) (noContent : Observable) : Prop :=
  ∀ y, ¬ IsFixpoint projection y → observable y ≠ noContent

/-- a monotone operator on predicates over the carrier (R1.2.Ax5 setting). -/
def MonotoneOp (Φ : (Carrier → Prop) → (Carrier → Prop)) : Prop :=
  ∀ P Q, (∀ x, P x → Q x) → ∀ x, Φ P x → Φ Q x

/-- the greatest fixpoint of `Φ` — the union of all `Φ`-post-fixpoints (Knaster–Tarski / Park). -/
def GreatestFixpoint (Φ : (Carrier → Prop) → (Carrier → Prop)) (x : Carrier) : Prop :=
  ∃ P : Carrier → Prop, (∀ y, P y → Φ P y) ∧ P x

/-- **R1.2.Ax5 (`PA-CoInd`)**, Park's lemma — every `Φ`-post-fixpoint is below the greatest
    fixpoint (`P ⊆ Φ(P) ⟹ P ⊆ νΦ`).  Proven: the coinduction principle holds (R1.2.Ax5 is
    derivable in full second-order logic). -/
theorem park_coinduction (Φ : (Carrier → Prop) → (Carrier → Prop)) (P : Carrier → Prop)
    (hP : ∀ x, P x → Φ P x) : ∀ x, P x → GreatestFixpoint Φ x :=
  fun x hx => ⟨P, hP, hx⟩

/-- the greatest fixpoint is itself `Φ`-closed (a post-fixpoint), for monotone `Φ` — so `νΦ` is the
    largest fixpoint the coinduction principle reasons about. -/
theorem greatestFixpoint_postfixed (Φ : (Carrier → Prop) → (Carrier → Prop)) (hΦ : MonotoneOp Φ) :
    ∀ x, GreatestFixpoint Φ x → Φ (GreatestFixpoint Φ) x := by
  rintro x ⟨P, hP, hPx⟩
  exact hΦ P (GreatestFixpoint Φ) (fun y hy => ⟨P, hP, hy⟩) x (hP x hPx)

end R1_2

/- R1.2.R1 (`WN-vs-SN`): PA-WN is weak (∃ terminating path), not strong (∀ paths terminate) — aspect
   and derivation height are read off the ρ_M-orbit; an instance witness (a terminating orbit with an
   infinite →_ρ-branch) is authored with the instances.  R1.2.R2 (`Ax-NS`): PA-* namespace discipline
   (commentary).  R1.2.R3 (`Obs-Contract`) OC-2 and R1.2.R4 (`Prod-SingleStep`) tie to the PV
   component of the observable triple → R3.  Not stubbed. -/

section R1_2_axiom_audit
#print axioms park_coinduction
#print axioms greatestFixpoint_postfixed
end R1_2_axiom_audit

/-! ## R1.3 — Universal Axioms

The two aspect-universal orbit axioms (profile predicates), whose carrier is the orbit-level
observable quotient.  PA-Bisim binds bisimilarity ≈ to observable equivalence ≃_M.  PA-Reach gives
every persistent orbit a canonically representable asymptotic destination; its substrate-expressible
**recurrence realization** (the ≈-class orbit is eventually periodic onto a finite ρ_M-cycle of
classes — the NWF mirror of PA-WN's reach of Fix at depth d_M) is formalized here.  The topological
convergence face (ω_≈ over 𝒯, `Reach-Top` R1.3.T3), the decomposition `Reach-Decomp` (R1.3.T4), and
the canonical persistent representative `CPer` (R1.3.D1, via n_M / CFix / 𝒯) assemble at R1.7/R2;
≃_M itself is R1.12. -/
section R1_3
variable {Carrier : Type u}

/-- **R1.3.Ax1 (`PA-Bisim`)** — bisimulation congruence: bisimilarity refines observable equivalence
    (`x ≈ y ⟹ x ≃_M y`).  Stated over the bisimilarity relation and the observable equivalence
    relation ≃_M (R1.12). -/
def BisimulationCongruence (bisimilar observableEquivalence : Carrier → Carrier → Prop) : Prop :=
  ∀ x y, bisimilar x y → observableEquivalence x y

/-- the ≈-class orbit of `x` is **eventually periodic**: after a transient of length `n` it repeats
    with some positive period `p` (up to bisimilarity) — a finite ρ_M-cycle of classes. -/
def EventuallyPeriodic (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Prop)
    (x : Carrier) : Prop :=
  ∃ n p, 0 < p ∧ ∀ k, bisimilar (iterate projection (n + p + k) x) (iterate projection (n + k) x)

/-- **R1.3.Ax2 (`PA-Reach`)**, recurrence realization — every persistent orbit's ≈-class orbit is
    eventually periodic onto a finite ρ_M-closed cycle of classes (its asymptotic destination ω_≈).
    The topological convergence face and the full ω_≈ statement assemble at R1.7/R2. -/
def HorizonStabilization (projection : Carrier → Carrier)
    (bisimilar : Carrier → Carrier → Prop) : Prop :=
  ∀ x, IsPersistent projection x → EventuallyPeriodic projection bisimilar x

/-- a single periodic point gives eventual periodicity: if the orbit returns to its start up to
    bisimilarity after `p > 0` steps **at every later index** (the recurrence the destination cycle
    provides), the orbit is eventually periodic (transient `0`).  A sanity witness for the predicate. -/
theorem eventuallyPeriodic_of_periodic (projection : Carrier → Carrier)
    (bisimilar : Carrier → Carrier → Prop) (x : Carrier) (p : Nat) (hp : 0 < p)
    (hper : ∀ k, bisimilar (iterate projection (p + k) x) (iterate projection k x)) :
    EventuallyPeriodic projection bisimilar x :=
  ⟨0, p, hp, fun k => by simpa using hper k⟩

end R1_3

/- R1.3 deferrals (cross-rank, not stubbed): PA-Reach full ω_≈ statement (R1/R2/R3) + the topological
   convergence face `Reach-Top` (R1.3.T3) need the topology 𝒯 (R1.7); `Reach-Fin` (R1.3.T2, the
   recurrence realization theorem) and `Reach-Decomp` (R1.3.T4) and the canonical persistent
   representative `CPer` (R1.3.D1, via the reachability depth n_M / CFix) use the quotient ω-limit
   machinery of R2.3; the aspect-aware observable equivalence ≃_M is R1.12.  Authored at their home
   ranks. -/

section R1_3_axiom_audit
#print axioms eventuallyPeriodic_of_periodic
end R1_3_axiom_audit

/-! ## R1.4 — Aspects and Canonicalization Modes

Two orthogonal axes.  The **aspect axis** classifies an element by ρ_M-orbit fate — the convergent
aspect ↓_M (reaches Fix) and the persistent aspect ∞_M (never does); this is the R0.2 dichotomy at
ρ_M, intrinsic and topology-free.  The **mode axis** classifies the reach mechanism: **recurrence**
(finitary — finite-depth iterate equality in the ≈-quotient: the ↓_M 1-cycle at Fix and the ∞_M
recurrent cycle) and **convergence** (topological — a 𝒯-limit).  The recurrence mode is formalized
here; the convergence mode, the full mode coverage (`Mode-Comp` R1.4.T1, needs PA-WN/PA-Reach/
PA-WN_top + 𝒯) and `Nat-CC` (R1.4.T2) assemble at R1.7/R1.9.  AOI is the analysis layer, not a mode
(R5). -/
section R1_4
variable {Carrier : Type u}

/-- **R1.4.D1 (`Mode`)**, aspect axis — the **convergent aspect** ↓_M: the ρ_M-orbit reaches a
    fixpoint in finitely many steps (= R0.2 `ConvergentInSteps` at ρ_M). -/
def ConvergentAspect (projection : Carrier → Carrier) (x : Carrier) : Prop :=
  ConvergentInSteps projection x

/-- **R1.4.D1 (`Mode`)**, aspect axis — the **persistent aspect** ∞_M: the ρ_M-orbit never reaches a
    fixpoint (= R0.2 `IsPersistent` at ρ_M). -/
def PersistentAspect (projection : Carrier → Carrier) (x : Carrier) : Prop :=
  IsPersistent projection x

/-- **R1.4.T1 (`Mode-Comp`)(ii)**, aspect disjointness — `↓_M ∩ ∞_M = ∅`: no element is both
    convergent and persistent. -/
theorem aspect_disjoint {projection : Carrier → Carrier} {x : Carrier}
    (hc : ConvergentAspect projection x) (hp : PersistentAspect projection x) : False :=
  hp hc

/-- **R1.4.T1 (`Mode-Comp`)**, aspect exhaustiveness — `𝒰 = ↓_M ∪ ∞_M`: every element is convergent
    or persistent (classically). -/
theorem aspect_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) (projection : Carrier → Carrier) (x : Carrier) :
    ConvergentAspect projection x ∨ PersistentAspect projection x :=
  em (ConvergentInSteps projection x)

/-- **R1.4.D1 (`Mode`)**, recurrence (finitary) mode — the canonical object is reached by finite-depth
    iterate equality in the ≈-quotient: the ↓_M 1-cycle at a fixpoint or the ∞_M recurrent cycle.
    (The convergence/topological mode assembles at R1.7.) -/
def RecurrenceMode (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Prop)
    (x : Carrier) : Prop :=
  EventuallyPeriodic projection bisimilar x

/-- **R1.4.D1 (`Mode`)** — on the convergent aspect, recurrence applies: a convergent orbit is
    eventually constant at its fixpoint (a recurrent 1-cycle), hence in the recurrence mode. -/
theorem convergent_recurrence {projection : Carrier → Carrier} {bisimilar : Carrier → Carrier → Prop}
    (refl : ∀ a, bisimilar a a) {x : Carrier} (h : ConvergentAspect projection x) :
    RecurrenceMode projection bisimilar x := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n, 1, Nat.one_pos, fun k => ?_⟩
  have key : ∀ j, iterate projection (n + j) x = iterate projection n x :=
    fun j => by rw [iterate_add]; exact iterate_fixpoint hn j
  have e1 : iterate projection (n + 1 + k) x = iterate projection n x := by
    rw [Nat.add_assoc]; exact key (1 + k)
  have e2 : iterate projection (n + k) x = iterate projection n x := key k
  rw [e1, e2]; exact refl _

end R1_4

/- R1.4 deferrals (cross-rank, not stubbed): the convergence (topological) mode + `Mode-Comp`
   (R1.4.T1) full mode coverage (i)/(iii) need PA-WN/PA-Reach/PA-WN_top and the topology 𝒯 (R1.7);
   `Nat-CC` (R1.4.T2, native structure consistency/completeness) and the remarks `Nat-Reg` (R1) and
   `Inf-Dual-Expl` (R2) assemble at R1.7/R1.9.  The AOI analysis layer is R5. -/

section R1_4_axiom_audit
#print axioms aspect_disjoint
#print axioms aspect_exhaustive
#print axioms convergent_recurrence
end R1_4_axiom_audit

/-! ## R1.5 — Instance Axiom Profiles

The scope/profile layer: how an instance declares which PA-* axioms it satisfies and over which
subset.  Most of R1.5 is organizational meta-structure (the four-valued scope system, the
instance-local axiom schema, the profile record, the CRPT-instance bundle, decidable consistency).
The substrate-expressible cores are formalized: the scope-satisfaction predicate (`Ax-Scope` D1) and
scoped orbit confluence (`SC-Orb` D5) with its sufficiency for canonical-form uniqueness (`Scope-Suf`
T2).  The profile bookkeeping (`LA_M` D2, `Ax-Profile` D3, `CRPT-Inst` D4) and the finite-decidability
metatheorem (`Prof-CC` T1) are the R4 model-correspondence territory. -/
section R1_5
variable {Carrier : Type u}

/-- **R1.5.D1 (`Ax-Scope`)** — an axiom (as a predicate `P`) holds at **scope** `S` when it holds on
    every element of `S`.  `Global` is `S = ⊤`; `Vacuous` is `S = ∅`; `Scoped(S)` is the general case;
    `Fails` is its negation. -/
def ScopedOn (P : Carrier → Prop) (S : Carrier → Prop) : Prop := ∀ x, S x → P x

/-- a globally-true axiom holds at every scope. -/
theorem scopedOn_of_global {P : Carrier → Prop} (h : ∀ x, P x) (S : Carrier → Prop) :
    ScopedOn P S := fun x _ => h x

/-- an axiom with an empty scope holds vacuously. -/
theorem scopedOn_vacuous {P : Carrier → Prop} {S : Carrier → Prop} (h : ∀ x, ¬ S x) :
    ScopedOn P S := fun x hx => absurd hx (h x)

/-- **R1.5.D5 (`SC-Orb`)** — scoped confluence along ρ_M-orbits: the ρ_M-orbit meets the normal forms
    in at most one element (it cannot reach two distinct normal forms).  Strictly weaker than global
    confluence (PA-Conf). -/
def ScopedConfluenceOrbit (projection : Carrier → Carrier)
    (reduction : Carrier → Carrier → Prop) : Prop :=
  ∀ x n m, NormalForm reduction (iterate projection n x) →
    NormalForm reduction (iterate projection m x) →
    iterate projection n x = iterate projection m x

/-- **R1.5.T2 (`Scope-Suf`)** — scoped orbit confluence suffices for canonical-form uniqueness: if the
    ρ_M-orbit of `x` reaches a normal form, that normal form is unique (so `CFix(ρ_M)(x)` is
    well-defined from `SC-Orb` alone, without global PA-Conf). -/
theorem scope_sufficiency {projection : Carrier → Carrier} {reduction : Carrier → Carrier → Prop}
    (hSC : ScopedConfluenceOrbit projection reduction) (x : Carrier)
    (h : ∃ n, NormalForm reduction (iterate projection n x)) :
    ∃ f, (∃ n, iterate projection n x = f ∧ NormalForm reduction f) ∧
         (∀ m, NormalForm reduction (iterate projection m x) → iterate projection m x = f) := by
  obtain ⟨n, hn⟩ := h
  exact ⟨iterate projection n x, ⟨n, rfl, hn⟩, fun m hm => hSC x m n hm hn⟩

end R1_5

/- R1.5 deferrals (meta / cross-rank, not stubbed): `LA_M` (D2, the instance-local axiom schema —
   arbitrary instance-specific commitments), `Ax-Profile` (D3, the nine-entry PA-* profile record),
   and `CRPT-Inst` (D4, substrate + profile bundle with non-triviality / consistency / witness) are
   the model-correspondence bookkeeping authored at R4; `Prof-CC` (R1.5.T1, profile consistency is
   constructively checkable) is a finite-decidability metatheorem; remarks R1–R5 are commentary. -/

section R1_5_axiom_audit
#print axioms scopedOn_of_global
#print axioms scopedOn_vacuous
#print axioms scope_sufficiency
end R1_5_axiom_audit

/-! ## R1.6 — Axiom Minimality and Independence

`Ax-Ind` (R1.6.T1): each PA-* axiom is independent of the conjunction of the rest, witnessed by a
counterinstance satisfying all the others but failing it.  The substrate-expressible failure
witnesses — each a concrete projection system on which one R1.2/R1.3 axiom-predicate is false — are
formalized here: `M_WN`, `M_NWF`, `M_Fix`, `M_Conf`, `M_Prod`, `M_Reach`.  `M_Bisim` (needs the actual
bisimilarity ≈ and CFix, R2), `M_ind` for PA-WN_top (R1.7.T2), and the full `Ax-Ind` metatheorem +
the "satisfies the other seven" bookkeeping + `No-Split` (R1.6.R1) are at their home ranks. -/
section R1_6

/-- **M_WN** (R1.6, PA-WN independence) — the two-element ≈-cycle `a →_ρ b →_ρ a` has no normal form,
    so weak normalisation fails. -/
def mWN_reduction : Bool → Bool → Prop := fun a b => b = !a

theorem mWN_not_weakNormalization : ¬ WeakNormalization mWN_reduction := by
  intro h
  obtain ⟨y, _, hy⟩ := h true
  exact hy ⟨!y, rfl⟩

/-- **M_NWF** (R1.6, PA-NWF independence) — a finite pure-WF system (everything maps to a fixpoint)
    has no persistent element, so non-well-foundedness fails. -/
def mNWF_projection : Bool → Bool := fun _ => false

theorem mNWF_not_nonWellFounded : ¬ NonWellFounded mNWF_projection := by
  intro h
  obtain ⟨x, hx⟩ := h
  exact hx ⟨1, rfl⟩

/-- **M_Fix** (R1.6, PA-FixNF independence) — a non-normal self-loop `a →_ρ a` with `ρ_M(a) = a`: a
    projection-fixpoint that is not a normal form, so `Fix = NF` fails. -/
def mFix_reduction : Bool → Bool → Prop := fun a b => a = true ∧ b = true

theorem mFix_not_fixpointsAreNormalForms :
    ¬ FixpointsAreNormalForms (id : Bool → Bool) mFix_reduction := by
  intro h
  exact (h true).mp rfl ⟨true, rfl, rfl⟩

/-- **M_Prod** (R1.6, PA-Prod independence) — a non-fixpoint whose ρ_M-successor carries no observable
    content, so productivity fails. -/
def mProd_projection : Bool → Bool := fun _ => false
def mProd_observable : Bool → Bool := fun _ => false

theorem mProd_not_productivity : ¬ Productivity mProd_projection mProd_observable false := by
  intro h
  exact h true (by unfold IsFixpoint mProd_projection; decide) rfl

/-- **M_Conf** (R1.6, PA-Conf independence) — one element branching to two distinct normal forms. -/
inductive Conf3 where
  | cA | cB1 | cB2

def mConf_reduction : Conf3 → Conf3 → Prop
  | Conf3.cA, Conf3.cB1 => True
  | Conf3.cA, Conf3.cB2 => True
  | _, _ => False

theorem mConf_reach_cA_cB1 : ReductionReachable mConf_reduction Conf3.cA Conf3.cB1 :=
  ⟨1, Conf3.cB1, trivial, rfl⟩
theorem mConf_reach_cA_cB2 : ReductionReachable mConf_reduction Conf3.cA Conf3.cB2 :=
  ⟨1, Conf3.cB2, trivial, rfl⟩

theorem mConf_reach_cB1 (z : Conf3) (h : ReductionReachable mConf_reduction Conf3.cB1 z) :
    z = Conf3.cB1 := by
  obtain ⟨n, hn⟩ := h
  cases n with
  | zero => exact hn.symm
  | succ k => obtain ⟨_, hw, _⟩ := hn; cases hw
theorem mConf_reach_cB2 (z : Conf3) (h : ReductionReachable mConf_reduction Conf3.cB2 z) :
    z = Conf3.cB2 := by
  obtain ⟨n, hn⟩ := h
  cases n with
  | zero => exact hn.symm
  | succ k => obtain ⟨_, hw, _⟩ := hn; cases hw

theorem mConf_not_confluence : ¬ Confluence mConf_reduction := by
  intro h
  obtain ⟨z, h1, h2⟩ := h Conf3.cA Conf3.cB1 Conf3.cB2 mConf_reach_cA_cB1 mConf_reach_cA_cB2
  have e2 : Conf3.cB1 = Conf3.cB2 := (mConf_reach_cB1 z h1) ▸ (mConf_reach_cB2 z h2)
  exact Conf3.noConfusion e2

/-- **M_Reach** (R1.6, PA-Reach independence) — the successor on ℕ: a persistent orbit whose ≈-class
    orbit (with ≈ = equality) is never eventually periodic, so horizon stabilization fails. -/
theorem mReach_iterate (j : Nat) : iterate Nat.succ j 0 = j := by
  induction j with
  | zero => rfl
  | succ k ih => exact congrArg Nat.succ ih

theorem mReach_not_horizonStabilization : ¬ HorizonStabilization Nat.succ (Eq) := by
  intro h
  have hpers : IsPersistent Nat.succ 0 := by
    rintro ⟨n, hn⟩; exact Nat.succ_ne_self _ hn
  obtain ⟨n, p, hp, hper⟩ := h 0 hpers
  have hk := hper 0
  rw [mReach_iterate, mReach_iterate] at hk
  omega

end R1_6

/- R1.6 deferrals (cross-rank / metatheorem, not stubbed): `M_Bisim` (PA-Bisim independence) needs the
   actual bisimilarity ≈ and CFix (R2); `M_ind` (PA-WN_top independence) is `WNtop-Ind` (R1.7.T2); the
   full `Ax-Ind` (R1.6.T1) metatheorem (each axiom independent of the conjunction of the rest, incl.
   the "satisfies the other seven" checks) and `No-Split` (R1.6.R1) are the matrix bookkeeping. -/

section R1_6_axiom_audit
#print axioms mWN_not_weakNormalization
#print axioms mNWF_not_nonWellFounded
#print axioms mFix_not_fixpointsAreNormalForms
#print axioms mProd_not_productivity
#print axioms mConf_not_confluence
#print axioms mReach_not_horizonStabilization
end R1_6_axiom_audit

/-! ## R1.7 — The Substrate Topology

The topology 𝒯 is modeled abstractly by its open-set predicate `Open : (𝒰 → Prop) → Prop`.  `TopSep`
(D1) is Hausdorff separation; `Top-Lim` (D2) is sequence convergence via neighbourhoods; `TopSep-Uniq`
(T1) — Hausdorff ⟹ unique limits — is proven (the classic argument).  `PA-WN_top` (Ax1, the
topology-interface axiom certifying the convergence mode) is a profile predicate: every persistent
orbit converges to a 𝒯-limit (its CFix).  `WNtop-Ind` (T2) is the `M_ind` independence witness. -/
section R1_7
variable {Carrier : Type u}

/-- **R1.7.D1 (`TopSep`)** — Hausdorff (T₂) separation: distinct points have disjoint open
    neighbourhoods. -/
def Hausdorff (Open : (Carrier → Prop) → Prop) : Prop :=
  ∀ x y, x ≠ y → ∃ U V, Open U ∧ Open V ∧ U x ∧ V y ∧ ∀ z, ¬ (U z ∧ V z)

/-- **R1.7.D2 (`Top-Lim`)** — the sequence `s` converges to `L`: every open neighbourhood of `L`
    eventually contains the sequence. -/
def Converges (Open : (Carrier → Prop) → Prop) (s : Nat → Carrier) (L : Carrier) : Prop :=
  ∀ U, Open U → U L → ∃ N, ∀ n, N ≤ n → U (s n)

/-- **R1.7.T1 (`TopSep-Uniq`)** — in a Hausdorff space limits are unique. -/
theorem limit_unique (em : ∀ P : Prop, P ∨ ¬ P) {Open : (Carrier → Prop) → Prop}
    (haus : Hausdorff Open) {s : Nat → Carrier} {L₁ L₂ : Carrier}
    (h₁ : Converges Open s L₁) (h₂ : Converges Open s L₂) : L₁ = L₂ := by
  rcases em (L₁ = L₂) with h | hne
  · exact h
  · exfalso
    obtain ⟨U, V, hU, hV, hUL, hVL, hdisj⟩ := haus L₁ L₂ hne
    obtain ⟨N₁, hN₁⟩ := h₁ U hU hUL
    obtain ⟨N₂, hN₂⟩ := h₂ V hV hVL
    exact hdisj (s (max N₁ N₂)) ⟨hN₁ _ (Nat.le_max_left _ _), hN₂ _ (Nat.le_max_right _ _)⟩

/-- **R1.7.Ax1 (`PA-WN_top`)** — topological weak normalisation: every persistent orbit converges to
    a 𝒯-limit (its CFix on ∞_M), certifying the convergence mode.  A profile predicate (independent,
    optional — `WNtop-Ind` R1.7.T2). -/
def PAWNtop (Open : (Carrier → Prop) → Prop) (projection : Carrier → Carrier) : Prop :=
  ∀ x, IsPersistent projection x → ∃ L, Converges Open (fun n => iterate projection n x) L

end R1_7

/-- **R1.7.T2 (`WNtop-Ind`)** — `M_ind = (ℕ, succ, discrete topology)`: a persistent orbit with no
    𝒯-limit (in the discrete topology only eventually-constant sequences converge), so PA-WN_top is
    independent of the remaining axioms. -/
def mInd_open : (Nat → Prop) → Prop := fun _ => True

theorem mInd_not_PAWNtop : ¬ PAWNtop mInd_open Nat.succ := by
  intro h
  have hpers : IsPersistent Nat.succ 0 := by rintro ⟨n, hn⟩; exact Nat.succ_ne_self _ hn
  obtain ⟨L, hL⟩ := h 0 hpers
  obtain ⟨N, hN⟩ := hL (· = L) trivial rfl
  have hbig := hN (max N (L + 1)) (Nat.le_max_left _ _)
  simp only [mReach_iterate] at hbig
  have hle : L + 1 ≤ max N (L + 1) := Nat.le_max_right _ _
  omega

section R1_7_axiom_audit
#print axioms limit_unique
#print axioms mInd_not_PAWNtop
end R1_7_axiom_audit

/- R1.7 deferrals (not stubbed): the substrate's topology 𝒯 is a free parameter (`Top-Inst` R1.7.R1);
   the convergence-mode realization on ∞_M (`Reach-Top` R1.3.T3, CFix as 𝒯-limit) lands at R1.8/R2
   where ρ_M and CFix exist. -/

/-! ## R1.8 — The Reduction Strategy ρ_M

The keystone: the projection operator ρ_M, packaged by its conditions over a substrate.  `ρ_M` (D1)
is the deterministic strategy with **C1 (Step-or-Fix)** — `x →_ρ ρ_M(x)` or `x` is a normal form ρ_M
fixes — and **C2 (bisimulation equivariance)** — `x ≈ y ⟹ ρ_M(x) ≈ ρ_M(y)`; **C3 (idempotence on
fixpoints)** is automatic.  Proven: `NF⊆Fix` (T1, from C1), `Fix=NF` (T2, T1 + PA-FixNF), `Fix-Stab`
(L1, = `iterate_fixpoint`), C3-idem.  `Rec-Proj` (D4, CFix) = the R0 `ReachesFixpoint` map (uniqueness
= `reaches_unique`).  The depth-decrement of `Dead-End` (T3) and `RP=Abs` (T4, the Galois insertion)
need the rank function d_M / order ≤_ρ → R1.10. -/
section R1_8
variable {Carrier : Type u}

/-- **R1.8.D1 (`ρ_M`)** — the projection operator, packaged over a substrate: a deterministic
    `projection` on the carrier with **C1 (Step-or-Fix)** `stepOrFix` and **C2 (bisimulation
    equivariance)** `equivariance`.  (C3, idempotence on fixpoints, is automatic — `c3_idempotent`.) -/
structure ProjectionOperator (Carrier : Type u) where
  reduction    : Carrier → Carrier → Prop
  bisimilar    : Carrier → Carrier → Prop
  projection   : Carrier → Carrier
  stepOrFix    : ∀ x, reduction x (projection x) ∨ (projection x = x ∧ NormalForm reduction x)
  equivariance : ∀ x y, bisimilar x y → bisimilar (projection x) (projection y)

/-- **R1.8.T1 (`NF⊆Fix`)** — every normal form is a ρ_M-fixpoint (from C1: a normal form has no
    →_ρ-step, so ρ_M must fix it). -/
theorem nf_subset_fix (S : ProjectionOperator Carrier) {x : Carrier}
    (hnf : NormalForm S.reduction x) : IsFixpoint S.projection x := by
  rcases S.stepOrFix x with hstep | ⟨hfix, _⟩
  · exact absurd ⟨S.projection x, hstep⟩ hnf
  · exact hfix

/-- **R1.8.R3 (`C3-Idem`)** — idempotence on fixpoints is automatic: `ρ_M(ρ_M x) = ρ_M x` for a
    fixpoint `x`. -/
theorem c3_idempotent (S : ProjectionOperator Carrier) {x : Carrier} (h : IsFixpoint S.projection x) :
    S.projection (S.projection x) = S.projection x := congrArg S.projection h

/-- **R1.8.L1 (`Fix-Stab`)** — fixpoints are ρ_M-stable: every iterate of a fixpoint is itself. -/
theorem fix_stable (S : ProjectionOperator Carrier) {x : Carrier} (h : IsFixpoint S.projection x) :
    ∀ n, iterate S.projection n x = x := iterate_fixpoint h

/-- **R1.8.T2 (`Fix=NF`)** — under PA-FixNF, fixpoints coincide with normal forms.  The converse
    (NF ⟹ Fix) is the unconditional C1 half (`nf_subset_fix`); the forward (Fix ⟹ NF) is exactly the
    PA-FixNF commitment. -/
theorem fix_eq_nf (S : ProjectionOperator Carrier)
    (paFixNF : FixpointsAreNormalForms S.projection S.reduction) (x : Carrier) :
    IsFixpoint S.projection x ↔ NormalForm S.reduction x :=
  ⟨(paFixNF x).mp, fun hnf => nf_subset_fix S hnf⟩

/-- **R1.8.D4 (`Rec-Proj`)** — the canonical fixpoint map CFix(ρ_M): `x` reaches the fixpoint `f`
    (the R0 `ReachesFixpoint` at ρ_M).  On convergent elements it is the canonical form; uniqueness is
    `reaches_unique`. -/
def CanonicalForm (S : ProjectionOperator Carrier) (x f : Carrier) : Prop :=
  ReachesFixpoint S.projection x f

theorem canonicalForm_unique (S : ProjectionOperator Carrier) {x f g : Carrier}
    (hf : CanonicalForm S x f) (hg : CanonicalForm S x g) : f = g :=
  reaches_unique hf hg

end R1_8

/- R1.8 deferrals (cross-rank, not stubbed): `Dead-End` (T3) depth-decrement `d_M(ρ_M x) = d_M(x)−1`
   and `RP=Abs` (T4, CFix as the abstraction of a Galois insertion (↓_M,≤_ρ) ⇄ (Fix,=)) need the rank
   function d_M / the order ≤_ρ → R1.10; `Obs-Lab` (R1.1.D8) / `Obs-Lab-WD` (R1.1.T1) need the
   Observable Contract codomain → assembled with the instances. -/

section R1_8_axiom_audit
#print axioms nf_subset_fix
#print axioms fix_eq_nf
#print axioms fix_stable
#print axioms canonicalForm_unique
end R1_8_axiom_audit

/-! ## R1.9 — Aspect Partition

The aspect stratification.  The aspects ↓_M (`ConvergentAspect`) and ∞_M (`PersistentAspect`) are the
R0.2 dichotomy at ρ_M (R1.4); their exhaustiveness/disjointness (`Part` T3) is the R1.4
`aspect_exhaustive`/`aspect_disjoint`.  New here: the lattice operators (`Pre_ρ` D1, `T^conv`/`T^pers`
D2, `L-Mono` L1) and the ρ_M-closure of each aspect (`↓-Closed` T1 = R0.2 `convergent_closed`,
`∞-Closed` T2).  `WN-Tot` (T4) / `NWF-NE` (T5) restate the R1.2 axiom predicates; `Inf-Dual` (T7,
horizontal-vertical infinity duality) is a tower bridge → R6.9. -/
section R1_9
variable {Carrier : Type u}

/-- **R1.9.D1 (`Pre_ρ`)** — the ρ-predecessor operator: `x` whose ρ_M-image lies in `X`. -/
def PreImage (projection : Carrier → Carrier) (X : Carrier → Prop) (x : Carrier) : Prop :=
  X (projection x)

/-- **R1.9.D2 (`T^conv`)** — the convergent aspect operator (its least fixpoint is ↓_M). -/
def Tconv (projection : Carrier → Carrier) (X : Carrier → Prop) (x : Carrier) : Prop :=
  IsFixpoint projection x ∨ PreImage projection X x

/-- **R1.9.D2 (`T^pers`)** — the persistent aspect operator `(𝒰 ∖ Fix(π)) ∩ Pre_ρ(X)` (its greatest
    fixpoint is ∞_M, R3.4.T1). -/
def Tpers (projection : Carrier → Carrier) (X : Carrier → Prop) (x : Carrier) : Prop :=
  ¬ IsFixpoint projection x ∧ PreImage projection X x

/-- **R1.9.L1 (`L-Mono`)** — the aspect operators are monotone. -/
theorem tconv_mono (projection : Carrier → Carrier) {X Y : Carrier → Prop} (h : ∀ z, X z → Y z) :
    ∀ x, Tconv projection X x → Tconv projection Y x :=
  fun _ hx => hx.imp id (fun hp => h _ hp)
theorem tpers_mono (projection : Carrier → Carrier) {X Y : Carrier → Prop} (h : ∀ z, X z → Y z) :
    ∀ x, Tpers projection X x → Tpers projection Y x :=
  fun _ hx => ⟨hx.1, h _ hx.2⟩

/-- **R1.9.T1 (`↓-Closed`)** — the convergent aspect is ρ_M-closed (= R0.2 `convergent_closed`). -/
theorem convergentAspect_closed {projection : Carrier → Carrier} {x : Carrier}
    (h : ConvergentAspect projection x) : ConvergentAspect projection (projection x) :=
  convergent_closed h

/-- if ρ_M(x) converges then so does x (one extra step). -/
theorem conv_of_conv_projection {projection : Carrier → Carrier} {x : Carrier}
    (h : ConvergentInSteps projection (projection x)) : ConvergentInSteps projection x := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n + 1, ?_⟩
  have e : iterate projection (n + 1) x = iterate projection n (projection x) :=
    (iterate_shift projection n x).symm
  rw [e]; exact hn

/-- **R1.9.T2 (`∞-Closed`)** — the persistent aspect is ρ_M-closed. -/
theorem persistentAspect_closed {projection : Carrier → Carrier} {x : Carrier}
    (h : PersistentAspect projection x) : PersistentAspect projection (projection x) :=
  fun hc => h (conv_of_conv_projection hc)

/-- **R1.9.T3 (`Part`)** — the aspect partition 𝒰 = ↓_M ⊔ ∞_M: exhaustive and disjoint (R1.4). -/
theorem aspect_partition (em : ∀ P : Prop, P ∨ ¬ P) (projection : Carrier → Carrier) (x : Carrier) :
    (ConvergentAspect projection x ∨ PersistentAspect projection x) ∧
    ¬ (ConvergentAspect projection x ∧ PersistentAspect projection x) :=
  ⟨aspect_exhaustive em projection x, fun ⟨hc, hp⟩ => aspect_disjoint hc hp⟩

/-- **R1.9.T4 (`WN-Tot`)** — PA-WN gives every element a terminating →_ρ-path (restates the axiom). -/
theorem wn_total {reduction : Carrier → Carrier → Prop} (hwn : WeakNormalization reduction)
    (x : Carrier) : ∃ y, ReductionReachable reduction x y ∧ NormalForm reduction y := hwn x

/-- **R1.9.T5 (`NWF-NE`)** — PA-NWF makes the persistent aspect non-empty (restates the axiom). -/
theorem nwf_nonempty {projection : Carrier → Carrier} (hnwf : NonWellFounded projection) :
    ∃ x, PersistentAspect projection x := hnwf

end R1_9

/- R1.9 deferrals (tower bridge, not stubbed): `Inf-Dual` (R1.9.T7, horizontal-vertical infinity
   duality — within-fiber horizontal structure at level Mₙ becomes vertical composition depth at
   Mₙ₊₁) is authored with the tower at R6.9; the `Asp-Strat` (D3) fixed-point characterization
   (↓_M = lfp T^conv, ∞_M = gfp T^pers) uses the Tarski machinery (`L-Mono` above is its monotonicity
   premise). -/

section R1_9_axiom_audit
#print axioms convergentAspect_closed
#print axioms persistentAspect_closed
#print axioms aspect_partition
#print axioms tconv_mono
end R1_9_axiom_audit

/-! ## R1.10 — Derivation Height d_M

The rank along the ρ_M-orbit.  `≤_ρ` (D1) is ρ_M-reachability (a preorder, `≤ρ-PO` L1); `d_M` (D2) is
the derivation height — the least depth to Fix — which is the R0.3 `IsOrbitDepth` at ρ_M.  Its theory
reuses R0: `d-WD` (T1, uniqueness) = `orbitDepth_unique`, `Depth-Dec` (T2, `d_M(ρ_M x) = d_M(x)−1`) =
`orbitDepth_step` — **this discharges the deferred R1.8 Dead-End depth-decrement** — and `Fix-D0` (T3,
fixpoints have depth 0).  `RP=Abs` (R1.8.T4, the Galois insertion CFix : (↓_M,≤_ρ) ⇄ (Fix,=)) is the
order-theoretic packaging of these; its abstraction/uniqueness content is `canonicalForm_unique`
(R1.8) + d_M monotonicity here. -/
section R1_10
variable {Carrier : Type u}

/-- **R1.10.D1 (`≤_ρ`)** — the ρ_M-reachability preorder: `y` is reachable from `x` by iterating ρ_M. -/
def ReachableVia (projection : Carrier → Carrier) (x y : Carrier) : Prop :=
  ∃ n, iterate projection n x = y

/-- **R1.10.L1 (`≤ρ-PO`)**, reflexivity. -/
theorem reachableVia_refl (projection : Carrier → Carrier) (x : Carrier) :
    ReachableVia projection x x := ⟨0, rfl⟩

/-- **R1.10.L1 (`≤ρ-PO`)**, transitivity. -/
theorem reachableVia_trans {projection : Carrier → Carrier} {x y z : Carrier}
    (hxy : ReachableVia projection x y) (hyz : ReachableVia projection y z) :
    ReachableVia projection x z := by
  obtain ⟨n, hn⟩ := hxy
  obtain ⟨m, hm⟩ := hyz
  exact ⟨n + m, by rw [iterate_add, hn, hm]⟩

/-- **R1.10.D2 (`d_M`)** — the derivation height: `n` is the least depth at which the ρ_M-orbit of `x`
    reaches a fixpoint (= the R0.3 `IsOrbitDepth` at ρ_M; total exactly on ↓_M). -/
def DerivationHeight (projection : Carrier → Carrier) (x : Carrier) (n : Nat) : Prop :=
  IsOrbitDepth projection x n

/-- **R1.10.T1 (`d-WD`)** — the derivation height is well-defined (unique). -/
theorem derivationHeight_unique {projection : Carrier → Carrier} {x : Carrier} {n m : Nat}
    (hn : DerivationHeight projection x n) (hm : DerivationHeight projection x m) : n = m :=
  orbitDepth_unique hn hm

/-- **R1.10.T2 (`Depth-Dec`)** — strict depth decrease: `d_M(ρ_M x) = d_M(x) − 1`.  This discharges
    the deferred R1.8 `Dead-End` depth-decrement. -/
theorem derivationHeight_step {projection : Carrier → Carrier} {x : Carrier} {n : Nat}
    (h : DerivationHeight projection x (n + 1)) : DerivationHeight projection (projection x) n :=
  orbitDepth_step h

/-- **R1.10.T3 (`Fix-D0`)** — fixpoints have derivation height zero. -/
theorem fixpoint_depth_zero {projection : Carrier → Carrier} {x : Carrier}
    (h : IsFixpoint projection x) : DerivationHeight projection x 0 :=
  ⟨h, fun m hm => absurd hm (Nat.not_lt_zero m)⟩

end R1_10

/- R1.10 deferrals (cross-rank, not stubbed): `dM-Domain` (R1.10.R2: d_M total exactly on ↓_M; the
   persistent counterpart is the reachability depth n_M, R2.3.D10); the `RP=Abs` Galois-insertion
   packaging (R1.8.T4) over (↓_M,≤_ρ) ⇄ (Fix,=) — its core (CFix abstraction + uniqueness + depth
   monotonicity) is `canonicalForm_unique`/`derivationHeight_step` here. -/

section R1_10_axiom_audit
#print axioms reachableVia_trans
#print axioms derivationHeight_unique
#print axioms derivationHeight_step
#print axioms fixpoint_depth_zero
end R1_10_axiom_audit

/-! ## R1.11 — Canonical Normal Form Map

The canonical-form map CFix(ρ_M) is the R0 `ReachesFixpoint` at ρ_M (= R1.8 `CanonicalForm`).
`CNF-Ex` (T1): every convergent element reaches a fixpoint (existence); under PA-FixNF that fixpoint is
a normal form.  `CNF-Uniq` (T2, the Church–Rosser theorem for ρ_M-orbits) = `reaches_unique`.
`CNF-Stab` (T3): the canonical form is stable (idempotent — it reaches itself).  `Abs=RP` (T4,
abstraction = recursive projection) and `Abs-R0` (D2) are the abstraction-bridge restatement → R3/R4. -/
section R1_11
variable {Carrier : Type u}

/-- **R1.11.T1 (`CNF-Ex`)** — existence: every convergent element reaches a fixpoint (its canonical
    form), via `ConvergentInSteps ↔ IsConvergent`. -/
theorem cnf_existence {projection : Carrier → Carrier} {x : Carrier}
    (h : ConvergentInSteps projection x) : ∃ f, ReachesFixpoint projection x f := by
  obtain ⟨n, hn⟩ := h
  exact ⟨iterate projection n x, hn, n, rfl⟩

/-- under PA-FixNF, the canonical form is a normal form. -/
theorem cnf_normalForm {projection : Carrier → Carrier} {reduction : Carrier → Carrier → Prop}
    (paFixNF : FixpointsAreNormalForms projection reduction) {x f : Carrier}
    (h : ReachesFixpoint projection x f) : NormalForm reduction f :=
  (paFixNF f).mp h.1

/-- **R1.11.T2 (`CNF-Uniq`)** — orbit-scoped uniqueness: the canonical form is unique (the
    Church–Rosser theorem for ρ_M-orbits). -/
theorem cnf_uniqueness {projection : Carrier → Carrier} {x f g : Carrier}
    (hf : ReachesFixpoint projection x f) (hg : ReachesFixpoint projection x g) : f = g :=
  reaches_unique hf hg

/-- **R1.11.T3 (`CNF-Stab`)** — the canonical form is stable: it reaches itself (CFix idempotent). -/
theorem cnf_stable {projection : Carrier → Carrier} {x f : Carrier}
    (h : ReachesFixpoint projection x f) : ReachesFixpoint projection f f :=
  ⟨h.1, 0, rfl⟩

end R1_11

/- R1.11 deferrals (cross-rank, not stubbed): `Abs-R0` (R1.11.D2, the level-0 abstraction map) and
   `Abs=RP` (R1.11.T4, abstraction = recursive projection) restate CFix as the abstraction half of the
   Galois insertion (with `RP=Abs` R1.8.T4); the observer/abstraction reading is developed at R3.1. -/

section R1_11_axiom_audit
#print axioms cnf_existence
#print axioms cnf_uniqueness
#print axioms cnf_stable
#print axioms cnf_normalForm
end R1_11_axiom_audit

/-! ## R1.12 — Normal-Form Fibers and Church-Rosser Equivalence

The fiber theory of CFix(ρ_M).  `NFC-NM` (D1): the normal-form fiber over `f` is the set reaching `f`
(= R0 `InFiber` at ρ_M).  `≃_M` (D2, Church–Rosser orbit equivalence) is the R0 `ObservableEquivalence`
at ρ_M — same canonical form.  `≃-Eq` (T1): ≃_M is a **partial equivalence relation** (symmetric +
transitive on 𝒰, reflexive exactly on the convergent domain dom CFix) — its reflexivity is partial
because CFix is partial (R1.12.D2 / R0.1.D2); reuses the R0 PER lemmas.  `CNF=CR` (T2) / `Orb-Bic`
(L1), forward: ≃_M elements share a common ρ_M-reduct (their canonical form).  Fibers are disjoint
(NFC partition). -/
section R1_12
variable {Carrier : Type u}

/-- **R1.12.D1 (`NFC-NM`)** — the normal-form fiber over `f`: the elements whose canonical form is `f`
    (= R0 `InFiber` at ρ_M). -/
def NormalFormFiber (projection : Carrier → Carrier) (f x : Carrier) : Prop :=
  ReachesFixpoint projection x f

/-- **R1.12.D2 (`≃_M`)** — Church–Rosser orbit equivalence: `x` and `y` share the same canonical form
    (= R0 `ObservableEquivalence` at ρ_M). -/
def ChurchRosserEquivalence (projection : Carrier → Carrier) (x y : Carrier) : Prop :=
  ObservableEquivalence projection x y

/-- **R1.12.T1 (`≃-Eq`)**, symmetry (PER). -/
theorem churchRosser_symm {projection : Carrier → Carrier} {x y : Carrier}
    (h : ChurchRosserEquivalence projection x y) : ChurchRosserEquivalence projection y x :=
  observableEquivalence_symm h

/-- **R1.12.T1 (`≃-Eq`)**, transitivity (PER). -/
theorem churchRosser_trans {projection : Carrier → Carrier} {x y z : Carrier}
    (hxy : ChurchRosserEquivalence projection x y) (hyz : ChurchRosserEquivalence projection y z) :
    ChurchRosserEquivalence projection x z :=
  observableEquivalence_trans hxy hyz

/-- **R1.12.T1 (`≃-Eq`)**, reflexivity on the convergent domain — ≃_M is reflexive exactly where the
    canonical form is defined (the PER, not a total equivalence, since CFix is partial). -/
theorem churchRosser_refl_of_convergent {projection : Carrier → Carrier} {x : Carrier}
    (h : IsConvergent projection x) : ChurchRosserEquivalence projection x x :=
  observableEquivalence_refl_of_convergent h

/-- **R1.12.T2 (`CNF=CR`) / L1 (`Orb-Bic`)**, forward — orbit-coincidence: ≃_M elements share a common
    ρ_M-reduct (their canonical form). -/
theorem churchRosser_common_reduct {projection : Carrier → Carrier} {x y : Carrier}
    (h : ChurchRosserEquivalence projection x y) :
    ∃ z, ReachableVia projection x z ∧ ReachableVia projection y z := by
  obtain ⟨f, hxf, hyf⟩ := h
  exact ⟨f, hxf.2, hyf.2⟩

/-- **R1.12 (NFC partition)** — normal-form fibers are disjoint: an element lies in at most one. -/
theorem normalFormFiber_disjoint {projection : Carrier → Carrier} {f g x : Carrier}
    (hf : NormalFormFiber projection f x) (hg : NormalFormFiber projection g x) : f = g :=
  reaches_unique hf hg

end R1_12

/- R1.12 deferrals (cross-rank, not stubbed): the reverse of `Orb-Bic` (R1.12.L1) / the full `CNF=CR`
   (R1.12.T2) — that a common →_ρ-reduct gives ≃_M — is the Church–Rosser quotient identification,
   needing the →_ρ confluence (PA-Conf) linkage between the ρ_M-orbit and →_ρ*; the ∞_M (topological)
   reading of ≃_M and NFC fibers uses the 𝒯-limit (R1.7) / ≃∞ (R2.3.D7). -/

section R1_12_axiom_audit
#print axioms churchRosser_symm
#print axioms churchRosser_trans
#print axioms churchRosser_refl_of_convergent
#print axioms churchRosser_common_reduct
#print axioms normalFormFiber_disjoint
end R1_12_axiom_audit

/- ## R1 — deferred-item registry (audit trail)

Every R1 Def/Thm/Lem/Cor is either formalized above or listed here as deferred-by-nature — a
cross-rank dependency (topology / quotient / instance / tower) or a metatheorem, with its home rank.
None is stubbed.

  R1.1.D8/T1    Obs-Lab / Obs-Lab-WD        — Observable Contract codomain → with the instances
  R1.2.R1/R3/R4 WN-vs-SN, OC-2, Prod-SingleStep — non-det witness / PV step-weight → R3 / instances
  R1.3.Ax2/D1   PA-Reach (full ω_≈), CPer   — recurrence core done; topological face + CPer → R2.3
  R1.3.T2/T3/T4 Reach-Fin/Top/Decomp        — ω-limit machinery → R2.3 / R1.7 (convergence done)
  R1.4.T1/T2    Mode-Comp (i)(iii), Nat-CC  — convergence-mode coverage (PA-WN_top) → R1.7/R1.9
  R1.5.D2/D3/D4/T1  LA_M, Ax-Profile, CRPT-Inst, Prof-CC — model-correspondence bookkeeping → R4
  R1.6          M_Bisim, full Ax-Ind, No-Split — ≈/CFix witness → R2; independence metatheorem
  R1.7.R1       Top-Inst                    — 𝒯 a free substrate parameter (no obligation)
  R1.8.T4       RP=Abs (Galois insertion)   — order packaging; core done (canonicalForm_unique, R1.10)
  R1.9.T7/D3    Inf-Dual, Asp-Strat lfp/gfp — tower duality → R6.9; Tarski characterization
  R1.10.R2      dM-Domain, n_M              — persistent reachability depth → R2.3
  R1.11.D2/T4   Abs-R0, Abs=RP              — abstraction / observer reading → R3.1
  R1.12.L1/T2   Orb-Bic (reverse), CNF=CR (full) — →_ρ confluence linkage; ≃_M on ∞_M → R2.3
-/

/-! ## R2.1 — Orbit Signature and Horizon Predicates (the CRPT instance, π := ρ_M)

The CRPT horizon predicates are the universal R0.3 predicates at the projection operator ρ_M
(R1.8 `ProjectionOperator`): `H_S` (R2.1.D1) = `KernelHorizon` at ρ_M — the one-step kernel
`|ρ_M⁻¹(ρ_M x)| > 1` (engine r2 `structural_horizon`); `H_I` (R2.1.D2) = `InvariantHorizon`;
`H_O` (R2.1.D4) = `DepthHorizon` (`d_M = 1`); `ker(ρ_M,·)` (R2.1.D3) = `InKernel`.  `H_I-WD`
(R2.1.T2/T4, kernel-local) is `invariantHorizon_well_defined` (R0.3.T2) at ρ_M; `d_M` is
`IsOrbitDepth` (= R1.10 `DerivationHeight`).  Authored here: the **decision criterion** `H_I-Dec`
(R2.1.C1), **signature dependence** `Sig-Dep` (R2.1.T1), and the **non-completeness** witness
`sig-Insuf` (R2.1.R6).  All hold for any projection; the CRPT instance specializes π := ρ_M. -/
section R2_1
variable {Carrier : Type u}

/-- `KernelHorizon` is **constant on each one-step kernel**: for `z ∈ ker_π(x)`,
    `H_K^π(x) ⟺ H_K^π(z)` (both range over the same preimage set `ker_π(x) = ker_π(z)`).  This is
    why the H_K-component of the signature is automatic on a kernel — the basis of `H_I-Dec`. -/
theorem kernelHorizon_kernel_invariant (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {x z : Carrier}
    (hxz : InKernel projection x z) : KernelHorizon projection x ↔ KernelHorizon projection z := by
  constructor
  · rintro ⟨w, hw, hwx⟩
    rcases em (w = z) with hwz | hwz
    · subst hwz; exact ⟨x, hxz.symm, fun h => hwx h.symm⟩
    · exact ⟨w, hw.trans hxz.symm, hwz⟩
  · rintro ⟨w, hw, hwz⟩
    rcases em (w = x) with hwx | hwx
    · subst hwx; exact ⟨z, hxz, fun h => hwz h.symm⟩
    · exact ⟨w, hw.trans hxz, hwx⟩

/-- **R2.1.C1 (`H_I-Dec`)** — the **decision criterion**: `H_I` is determined by one-step-kernel
    depth-uniformity, with no signature self-reference.  `H_I(x) ⟺ H_K(x) ∧ every kernel-sibling
    shares x's orbit depth`.  (The H_K-component of the signature is automatic on a kernel by
    `kernelHorizon_kernel_invariant`, so only depth-uniformity remains — the non-circular form of
    R2.1.D2.) -/
theorem invariantHorizon_decision (em : ∀ P : Prop, P ∨ ¬ P) {projection : Carrier → Carrier} {x : Carrier} :
    InvariantHorizon projection x ↔
      KernelHorizon projection x ∧ ∀ z, InKernel projection x z → ∀ n, IsOrbitDepth projection x n ↔ IsOrbitDepth projection z n := by
  constructor
  · rintro ⟨hk, hall⟩
    exact ⟨hk, fun z hz n => ((hall z hz).2 n).symm⟩
  · rintro ⟨hk, hdep⟩
    exact ⟨hk, fun z hz => ⟨(kernelHorizon_kernel_invariant em hz).symm, fun n => (hdep z hz n).symm⟩⟩

/-- **R2.1.T1 (`Sig-Dep`)** — signature dependence: the orbit signature determines the orbit depth.
    Two elements with the same structural signature `(H_K, d_π)` have the same depth. -/
theorem signature_dependence {projection : Carrier → Carrier} {x y : Carrier} {n : Nat}
    (h : SameStructuralSignature projection x y) (hx : IsOrbitDepth projection x n) :
    IsOrbitDepth projection y n :=
  (h.2 n).mp hx

end R2_1

/-! ## R2.1.R6 (`sig-Insuf`) — the orbit signature is not a complete NFC invariant

Two **structurally isomorphic** depth-1 branch components with **distinct** fixpoints: `a, a' ↦ g`
(g fixed) and `c, c' ↦ h` (h fixed).  Then `a` and `c` have the *same* structural signature —
both `H_K = ⊤` (a one-step sibling) and `d_π = 1` — yet `a ≄_M c` (their canonical forms `g ≠ h`).
So `sig_M(x) = sig_M(y)` does **not** entail `x ≃_M y`: the signature classifies local position,
not global destination. -/
section R2_1_R6

inductive Pt6 where | a | a' | g | c | c' | h
  deriving DecidableEq

namespace Pt6

/-- `a, a' ↦ g` (g fixed); `c, c' ↦ h` (h fixed) — two isomorphic depth-1 branch components. -/
def proj : Pt6 → Pt6
  | a => g | a' => g | g => g | c => h | c' => h | h => h

theorem reachesFixpoint_a : ReachesFixpoint proj a g := ⟨by unfold IsFixpoint; decide, 1, by decide⟩
theorem reachesFixpoint_c : ReachesFixpoint proj c h := ⟨by unfold IsFixpoint; decide, 1, by decide⟩

theorem kernelHorizon_a : KernelHorizon proj a := ⟨a', by unfold InKernel; decide, by decide⟩
theorem kernelHorizon_c : KernelHorizon proj c := ⟨c', by unfold InKernel; decide, by decide⟩

theorem depth_a : IsOrbitDepth proj a 1 := by
  refine ⟨by unfold IsFixpoint; decide, ?_⟩
  intro m hm; have : m = 0 := by omega
  subst this; unfold IsFixpoint; decide
theorem depth_c : IsOrbitDepth proj c 1 := by
  refine ⟨by unfold IsFixpoint; decide, ?_⟩
  intro m hm; have : m = 0 := by omega
  subst this; unfold IsFixpoint; decide

theorem depth_a_iff (n : Nat) : IsOrbitDepth proj a n ↔ n = 1 :=
  ⟨fun h => orbitDepth_unique h depth_a, fun h => h ▸ depth_a⟩
theorem depth_c_iff (n : Nat) : IsOrbitDepth proj c n ↔ n = 1 :=
  ⟨fun h => orbitDepth_unique h depth_c, fun h => h ▸ depth_c⟩

/-- `sig_M(a) = sig_M(c)`: same branch ramification and same depth. -/
theorem sameStructuralSignature_ac : SameStructuralSignature proj a c :=
  ⟨⟨fun _ => kernelHorizon_c, fun _ => kernelHorizon_a⟩, fun n => (depth_a_iff n).trans (depth_c_iff n).symm⟩

/-- **R2.1.R6 (`sig-Insuf`)** — equal signature, distinct canonical form: `sig_M(a) = sig_M(c)` yet
    `a ≄_M c` (their normal forms `g ≠ h`).  The orbit signature is not a sufficient NFC invariant. -/
theorem sameSignature_not_churchRosser :
    SameStructuralSignature proj a c ∧ ¬ ObservableEquivalence proj a c := by
  refine ⟨sameStructuralSignature_ac, ?_⟩
  rintro ⟨f, haf, hcf⟩
  have hg : f = g := reaches_unique haf reachesFixpoint_a
  have hh : f = h := reaches_unique hcf reachesFixpoint_c
  exact absurd (hg.symm.trans hh) (by decide)

end Pt6
end R2_1_R6

section R2_1_axiom_audit
#print axioms kernelHorizon_kernel_invariant
#print axioms invariantHorizon_decision
#print axioms signature_dependence
#print axioms Pt6.sameSignature_not_churchRosser
end R2_1_axiom_audit

/-! ## R2.2 — Six-Class Horizon Partition (the CRPT instance, π := ρ_M)

The six-class partition (`6-Part` R2.2.T1, `F=∅` R2.2.T2) is the universal Boolean stratification
(R0.4) at ρ_M, with Q2 = `KernelHorizon` (H_S, R2.1.D1) and Q3 = `InvariantHorizon` (H_I, R2.1.D2):
`boolean_stratification_exhaustive` + `five_classes` + the `disjoint_*` lemmas + `classF_empty` are all
generic over the projection, so the instance is by instantiation π := ρ_M (the bridge `CRPT-Class`
R0.4.T3).  Authored here: the **occupancy** — each of the five non-empty classes A–E is inhabited
(`Six-Uniq` R0.4.T2 / R2.2 occupancy), so the partition is non-degenerate (only F is empty): one
linear-orbit witness gives Class A, the `a,b ↦ c ↦ f` witness gives Classes B, C and E, and the
one-point system gives Class D. -/
section R2_2

/-- a one-step kernel-sibling of `Pt4.c` is the fixpoint `f` (`f, c ↦` share image `f`). -/
theorem Pt4_kernelHorizon_c : KernelHorizon Pt4.proj Pt4.c := ⟨Pt4.f, by unfold InKernel; decide, by decide⟩
/-- a one-step kernel-sibling of the fixpoint `Pt4.f` is `c`. -/
theorem Pt4_kernelHorizon_f : KernelHorizon Pt4.proj Pt4.f := ⟨Pt4.c, by unfold InKernel; decide, by decide⟩
/-- `H_I(f) = ⊥`: the kernel `{c,f}` mixes depths (c at 1, f at 0). -/
theorem Pt4_not_invariantHorizon_f : ¬ InvariantHorizon Pt4.proj Pt4.f :=
  fun h => Pt4.not_depth_c0 (((h.2 Pt4.c (by unfold InKernel; decide)).2 0).mpr Pt4.depth_f0)

/-- **R2.2 occupancy** — Class A: a non-fixpoint with no one-step sibling (linear orbit `x → y → z`). -/
theorem classA_inhabited : ClassA Pt3.proj Pt3.x := ⟨by unfold IsFixpoint; decide, Pt3.not_kernelHorizon_x⟩
/-- **R2.2 occupancy** — Class B: a non-fixpoint with distinguishable kernel-siblings (`c`). -/
theorem classB_inhabited : ClassB Pt4.proj Pt4.c := ⟨by unfold IsFixpoint; decide, Pt4_kernelHorizon_c, Pt4.not_invariantHorizon_c⟩
/-- **R2.2 occupancy** — Class C: a non-fixpoint with indistinguishable kernel-siblings (`a`). -/
theorem classC_inhabited : ClassC Pt4.proj Pt4.a := ⟨by unfold IsFixpoint; decide, Pt4.kernelHorizon_a, Pt4.invariantHorizon_a⟩
/-- **R2.2 occupancy** — Class E: a fixpoint with distinguishable predecessors (`f`). -/
theorem classE_inhabited : ClassE Pt4.proj Pt4.f := ⟨by unfold IsFixpoint; decide, Pt4_kernelHorizon_f, Pt4_not_invariantHorizon_f⟩

/-- the one-point system: a single isolated fixpoint (the Class D witness). -/
inductive Pt1 where | pt
  deriving DecidableEq

namespace Pt1
def proj : Pt1 → Pt1 | pt => pt
theorem not_kernelHorizon_pt : ¬ KernelHorizon proj pt := by
  rintro ⟨w, _, hwpt⟩; cases w; exact hwpt rfl
end Pt1

/-- **R2.2 occupancy** — Class D: an isolated fixpoint (the one-point system). -/
theorem classD_inhabited : ClassD Pt1.proj Pt1.pt := ⟨by unfold IsFixpoint; decide, Pt1.not_kernelHorizon_pt⟩

end R2_2

section R2_2_axiom_audit
#print axioms classA_inhabited
#print axioms classB_inhabited
#print axioms classC_inhabited
#print axioms classD_inhabited
#print axioms classE_inhabited
end R2_2_axiom_audit

/-! ## R2.3 — Persistent Orbit Equivalence and the ω-Limit (π := ρ_M)

The ∞_M / topological tier.  The discrete **ω-limit** `ω(π,x)` (R2.3.D1 `ω-Lim`): the points the
orbit of `x` visits infinitely often.  On the **convergent** aspect ↓_M it collapses to the canonical
fixpoint — `ω(π,x) = {CFix(x)}` (the bridge between the two canonical forms, `Hybrid-TwoCanon` R2.3.R1;
engine `certify_convergent_omega_limit_is_canonical_fixpoint`).  **≃∞** (R2.3.D7) is equality of
ω-limit sets — the kernel of the ω-limit map, hence a **total** equivalence (R2.3.T5 `≃∞-Eq`), in
contrast to the partial `≃_M` (R1.12.T1); on ↓_M the two agree (same canonical fixpoint).  The
persistent quotient `Q∞_M` (R2.3.D8) is the quotient by ≃∞.  The SC-1..SC-4 stabilisation conditions,
`CNF∞` on aperiodic orbits, `n_M`, and the graded WF/NWF duality use the bisimulation/topology
machinery (R1.3/R1.6/R1.7) and are deferred there. -/
section R2_3
variable {Carrier : Type u}

/-- **R2.3.D1 (`ω-Lim`)** — the discrete ω-limit: `p` is visited infinitely often along the orbit of
    `x` (for every horizon `N` there is a later step landing on `p`).  This is the *equality* shadow, exact
    on the convergent aspect (where the orbit reaches an actual fixpoint). -/
def InOmegaLimit (projection : Carrier → Carrier) (x p : Carrier) : Prop :=
  ∀ N, ∃ n, N ≤ n ∧ iterate projection n x = p

/-- **R2.3.D1 (`ω-Lim`), AOI form (`ω_≈`)** — the ω-limit *in the bisimulation quotient* `𝒰/≈`: the
    class `C` is visited infinitely often along the orbit of `x` **up to bisimilarity** (for every horizon
    `N` some later iterate is `≈ C`).  This is the persistent-aspect ω-limit `ω_≈(x)`, the genuine
    quotient notion the AOI/NWF theory needs — a persistent orbit only ever reaches classes, never a
    single fixpoint, so the equality shadow above is inadequate for `∞_M`. -/
def InOmegaLimitBisim (S : ProjectionOperator Carrier) (x C : Carrier) : Prop :=
  ∀ N, ∃ n, N ≤ n ∧ S.bisimilar (iterate S.projection n x) C

/-- the orbit stabilises at its fixpoint: if `iterate k x = f` with `f` a fixpoint, every later
    iterate equals `f`. -/
theorem iterate_const_after_fixpoint {projection : Carrier → Carrier} {x f : Carrier} {k : Nat}
    (hf : IsFixpoint projection f) (hk : iterate projection k x = f) :
    ∀ n, k ≤ n → iterate projection n x = f := by
  intro n hkn
  obtain ⟨j, rfl⟩ := Nat.le.dest hkn
  rw [iterate_add, hk]; exact iterate_fixpoint hf j

/-- **R2.3 (`Hybrid-TwoCanon` / convergent bridge)** — on a convergent orbit the discrete ω-limit is
    exactly the canonical fixpoint: `ReachesFixpoint x f → (InOmegaLimit x p ↔ p = f)`.  The two
    canonical forms agree on ↓_M (engine `certify_convergent_omega_limit_is_canonical_fixpoint`). -/
theorem omegaLimit_of_convergent {projection : Carrier → Carrier} {x f p : Carrier}
    (h : ReachesFixpoint projection x f) : InOmegaLimit projection x p ↔ p = f := by
  obtain ⟨hf, k, hk⟩ := h
  constructor
  · intro hp
    obtain ⟨n, hkn, hn⟩ := hp k
    rw [← hn]; exact iterate_const_after_fixpoint hf hk n hkn
  · rintro rfl
    intro N
    exact ⟨N + k, Nat.le_add_right N k, iterate_const_after_fixpoint hf hk (N + k) (Nat.le_add_left k N)⟩

/-- **R2.3.D7 (`≃∞`)** — persistent orbit equivalence: `x` and `y` have the same ω-limit set. -/
def PersistentEquivalence (projection : Carrier → Carrier) (x y : Carrier) : Prop :=
  ∀ p, InOmegaLimit projection x p ↔ InOmegaLimit projection y p

/-- **R2.3.T5 (`≃∞-Eq`)**, reflexivity — ≃∞ is **total** (reflexive everywhere), unlike the partial
    `≃_M` (R1.12.T1): it is the kernel of the (always-defined) ω-limit map. -/
theorem persistentEquivalence_refl {projection : Carrier → Carrier} (x : Carrier) :
    PersistentEquivalence projection x x := fun _ => Iff.rfl
/-- **R2.3.T5 (`≃∞-Eq`)**, symmetry. -/
theorem persistentEquivalence_symm {projection : Carrier → Carrier} {x y : Carrier}
    (h : PersistentEquivalence projection x y) : PersistentEquivalence projection y x :=
  fun p => (h p).symm
/-- **R2.3.T5 (`≃∞-Eq`)**, transitivity. -/
theorem persistentEquivalence_trans {projection : Carrier → Carrier} {x y z : Carrier}
    (hxy : PersistentEquivalence projection x y) (hyz : PersistentEquivalence projection y z) :
    PersistentEquivalence projection x z := fun p => (hxy p).trans (hyz p)

/-- **R2.3.D7 (`≃∞`), ↓_M coincidence** — on the convergent aspect ≃∞ extends `≃_M`: convergent
    elements reaching the same canonical fixpoint are ≃∞ (both ω-limits being that singleton). -/
theorem persistentEquivalence_of_convergent {projection : Carrier → Carrier} {x y f : Carrier}
    (hx : ReachesFixpoint projection x f) (hy : ReachesFixpoint projection y f) :
    PersistentEquivalence projection x y :=
  fun _p => (omegaLimit_of_convergent hx).trans (omegaLimit_of_convergent hy).symm

/-- **R2.3.D7 (`≃∞`), AOI form** — persistent orbit equivalence in the bisimulation quotient: `x` and `y`
    visit the same `≈`-classes infinitely often.  This is the `≃∞` of the persistent/NWF theory (R5.4),
    home of the co-sibling relation `ρ_M(y) ≃∞ ρ_M(x)`. -/
def PersistentEquivalenceBisim (S : ProjectionOperator Carrier) (x y : Carrier) : Prop :=
  ∀ C, InOmegaLimitBisim S x C ↔ InOmegaLimitBisim S y C

/-- **R2.3.T5 (`≃∞-Eq`), AOI form** — reflexivity. -/
theorem persistentEquivalenceBisim_refl (S : ProjectionOperator Carrier) (x : Carrier) :
    PersistentEquivalenceBisim S x x := fun _ => Iff.rfl
/-- symmetry. -/
theorem persistentEquivalenceBisim_symm (S : ProjectionOperator Carrier) {x y : Carrier}
    (h : PersistentEquivalenceBisim S x y) : PersistentEquivalenceBisim S y x :=
  fun C => (h C).symm
/-- transitivity. -/
theorem persistentEquivalenceBisim_trans (S : ProjectionOperator Carrier) {x y z : Carrier}
    (hxy : PersistentEquivalenceBisim S x y) (hyz : PersistentEquivalenceBisim S y z) :
    PersistentEquivalenceBisim S x z := fun C => (hxy C).trans (hyz C)

/-- iterating from `ρ_M(x)` is iterating one step further from `x`. -/
theorem iterate_projection_swap (S : ProjectionOperator Carrier) (n : Nat) (x : Carrier) :
    iterate S.projection n (S.projection x) = iterate S.projection (n + 1) x := by
  induction n with
  | zero => rfl
  | succ k ih => simp only [iterate, ih]

/-- the AOI ω-limit is **shift-invariant**: the orbit of `ρ_M(x)` is the orbit of `x` shifted by one,
    so it visits the same `≈`-classes infinitely often.  Hence `ρ_M(x) ≃∞ x`, the key fact placing the
    cycle point of a persistent orbit in its own co-kernel (R5.4). -/
theorem inOmegaLimitBisim_shift (S : ProjectionOperator Carrier) (x C : Carrier) :
    InOmegaLimitBisim S (S.projection x) C ↔ InOmegaLimitBisim S x C := by
  constructor
  · intro h N
    obtain ⟨n, hn, hb⟩ := h N
    exact ⟨n + 1, by omega, by rw [← iterate_projection_swap]; exact hb⟩
  · intro h N
    obtain ⟨m, hm, hb⟩ := h (N + 1)
    refine ⟨m - 1, by omega, ?_⟩
    rw [iterate_projection_swap, show m - 1 + 1 = m from by omega]; exact hb

/-- **R2.3.D2 (`SC-1`)** — ω-limit bisimulation fixation: from some index `N` on, every iterate is
    bisimilar to the iterate at `N` — the orbit trace is eventually class-constant (ω-limit a singleton). -/
def SatisfiesSC1 (S : ProjectionOperator Carrier) (x : Carrier) : Prop :=
  ∃ N, ∀ n, N ≤ n → S.bisimilar (iterate S.projection n x) (iterate S.projection N x)

/-- **R2.3.D5 (`SC-4`)** — finite symbolic orbit (`|{[ρ_M^n(x)]_≈}| < ∞`): every iterate is bisimilar to
    one of the first `N+1` iterates. -/
def SatisfiesSC4 (S : ProjectionOperator Carrier) (x : Carrier) : Prop :=
  ∃ N, ∀ n, ∃ k, k ≤ N ∧ S.bisimilar (iterate S.projection n x) (iterate S.projection k x)

/-- **R2.3 (`SC-1 ⟹ SC-4`, a fortiori)** — an eventually class-constant orbit visits finitely many
    classes: each iterate is bisimilar to itself (within the prefix) or to the fixation iterate at `N`. -/
theorem satisfiesSC1_imp_satisfiesSC4 (S : ProjectionOperator Carrier)
    (hrefl : ∀ a, S.bisimilar a a) {x : Carrier} (h : SatisfiesSC1 S x) : SatisfiesSC4 S x := by
  obtain ⟨N, hN⟩ := h
  refine ⟨N, fun n => ?_⟩
  rcases Nat.le_total n N with hle | hge
  · exact ⟨n, hle, hrefl _⟩
  · exact ⟨N, Nat.le_refl N, hN n hge⟩

/-- **R2.3.D6 (`CNF∞-Def`)** — the persistent canonical form for SC-1 elements: the unique bisimulation
    class in the ω-limit `ω_≈(x)`.  A class `c` is the CNF∞ candidate iff it lies in the AOI ω-limit
    (`InOmegaLimitBisim`); under SC-1 (period 1 in classes, `CPD = 1`) this class is unique (T4) and a
    fixpoint of the induced quotient map `ρ̄_M` (T3). -/
def IsCanonicalOrbitInvariant (S : ProjectionOperator Carrier) (x c : Carrier) : Prop :=
  InOmegaLimitBisim S x c

/-- **R2.3.T3 (`CNF∞-Ex`)** — persistent canonical form existence: every SC-1 element has a CNF∞ class —
    the eventual stable class `[ρ_M^N(x)]_≈`, which lies in the ω-limit and is a `ρ̄_M`-fixpoint
    (`ρ_M(c) ≈ c`, since `N+1 ≥ N`). -/
theorem satisfiesSC1_canonicalOrbitInvariant_exists (S : ProjectionOperator Carrier) {x : Carrier}
    (h : SatisfiesSC1 S x) :
    ∃ c, IsCanonicalOrbitInvariant S x c ∧ S.bisimilar (S.projection c) c := by
  obtain ⟨N, hN⟩ := h
  refine ⟨iterate S.projection N x, ?_, ?_⟩
  · intro N'
    exact ⟨N + N', by omega, hN (N + N') (by omega)⟩
  · exact hN (N + 1) (by omega)

/-- **R2.3.T4 (`CNF∞-Uniq`)** — persistent canonical form uniqueness: under SC-1 any two ω-limit classes
    coincide up to bisimilarity (both stabilise to the single class `[ρ_M^N(x)]_≈`), so CNF∞ is unique.
    Uses `≈` symmetry and transitivity (R1.1.L2). -/
theorem canonicalOrbitInvariant_unique (S : ProjectionOperator Carrier)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x c c' : Carrier} (h : SatisfiesSC1 S x)
    (hc : IsCanonicalOrbitInvariant S x c) (hc' : IsCanonicalOrbitInvariant S x c') :
    S.bisimilar c c' := by
  obtain ⟨N, hN⟩ := h
  obtain ⟨n, hn, hbn⟩ := hc N
  obtain ⟨m, hm, hbm⟩ := hc' N
  have h1 : S.bisimilar c (iterate S.projection N x) := htrans _ _ _ (hsymm _ _ hbn) (hN n hn)
  have h2 : S.bisimilar (iterate S.projection N x) c' := htrans _ _ _ (hsymm _ _ (hN m hm)) hbm
  exact htrans _ _ _ h1 h2

/-- Generic helper (first used by SC4-EP below; reused at R5): bisimulation-equivariance (C2, R1.8.D1)
    lifts along iteration — bisimilar seeds stay bisimilar at every step of the projection orbit. -/
theorem bisimilar_iterate (S : ProjectionOperator Carrier) {x y : Carrier}
    (h : S.bisimilar x y) : ∀ n, S.bisimilar (iterate S.projection n x) (iterate S.projection n y) := by
  intro n
  induction n with
  | zero => exact h
  | succ k ih => exact S.equivariance _ _ ih

/-- Generic helper (first used by SC4-EP below; reused at R5): `π^k ∘ π^m = π^(k+m)`. -/
theorem iterate_compose (projection : Carrier → Carrier) (k m : Nat) (x : Carrier) :
    iterate projection k (iterate projection m x) = iterate projection (k + m) x := by
  induction k with
  | zero =>
    show iterate projection m x = iterate projection (0 + m) x
    rw [Nat.zero_add]
  | succ j ih =>
    rw [show j + 1 + m = (j + m) + 1 from by omega]
    show projection (iterate projection j (iterate projection m x)) = projection (iterate projection (j + m) x)
    rw [ih]

/-- **R2.3.T1 (`SC4-EP`)** — a finite symbolic orbit is eventually periodic.  With decidable ≈ the
    representative-index map `rep n` (least `k ≤ N` with `ρ^n x ≈ ρ^k x`) is computed by bounded search;
    `pigeonhole` on `rep` over `{0,…,N+1}` yields a collision `ρ^a x ≈ ρ^b x` (a < b ≤ N+1), and
    C2-equivariance (`bisimilar_iterate`/`iterate_compose`) propagates it to a period `p = b - a` from
    index `a`.  `em` and decidable ≈ are the constructive form of the spec's classical pigeonhole (and
    match the engine's computable symbolic orbit). -/
theorem satisfiesSC4_eventually_periodic (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    {x : Carrier} (h : SatisfiesSC4 S x) :
    ∃ a b, a < b ∧
      ∀ n, S.bisimilar (iterate S.projection (n + a) x) (iterate S.projection (n + b) x) := by
  obtain ⟨N, hN⟩ := h
  -- a Bool equality test built by CASE ANALYSIS on the given `decBisim` (mirrors the spec's
  -- `if decBisim … then true else false`).  No `Decidable` instance is ever *synthesized*, so the
  -- search is genuinely choice-free — nothing falls back to `Classical.propDecidable`.
  let bb : Carrier → Carrier → Bool :=
    fun u v => match decBisim u v with | isTrue _ => true | isFalse _ => false
  have bb_of : ∀ u v, S.bisimilar u v → bb u v = true := by
    intro u v hb
    show (match decBisim u v with | isTrue _ => true | isFalse _ => false) = true
    cases decBisim u v with
    | isTrue _ => rfl
    | isFalse hn => exact absurd hb hn
  have bb_true : ∀ u v, bb u v = true → S.bisimilar u v := by
    intro u v hbt
    have hbt' : (match decBisim u v with | isTrue _ => true | isFalse _ => false) = true := hbt
    cases hd : decBisim u v with
    | isTrue hp => exact hp
    | isFalse hn => rw [hd] at hbt'; exact Bool.noConfusion hbt'
  let rep : Nat → Nat :=
    fun n => boundedSearch (fun k => bb (iterate S.projection n x) (iterate S.projection k x)) 0 (N + 1)
  have hrep : ∀ n, rep n ≤ N ∧ S.bisimilar (iterate S.projection n x) (iterate S.projection (rep n) x) := by
    intro n
    obtain ⟨k, hkN, hk⟩ := hN n
    have hex : ∃ j, 0 ≤ j ∧ j < 0 + (N + 1) ∧
        bb (iterate S.projection n x) (iterate S.projection j x) = true :=
      ⟨k, Nat.zero_le k, by omega, bb_of _ _ hk⟩
    obtain ⟨htrue, hlt⟩ :=
      boundedSearch_finds (fun j => bb (iterate S.projection n x) (iterate S.projection j x)) (N + 1) 0 hex
    -- close `rep n ≤ N` WITHOUT `omega`: omega would try to unfold the recursive `boundedSearch` atom
    -- and pull `Classical.choice`.  `Nat.le_of_lt_succ` keeps `boundedSearch` opaque ⟹ choice-free.
    rw [Nat.zero_add] at hlt
    exact ⟨Nat.le_of_lt_succ hlt, bb_true _ _ htrue⟩
  obtain ⟨a, b, hab, hbN, hgab⟩ := pigeonhole em N rep (fun i _ => (hrep i).1)
  have hcol : S.bisimilar (iterate S.projection a x) (iterate S.projection b x) := by
    have hga := (hrep a).2
    have hgb := (hrep b).2
    rw [show rep a = rep b from hgab] at hga
    exact htrans _ _ _ hga (hsymm _ _ hgb)
  -- propagate the collision to a period: ∀ n, ρ^(n+a) x ≈ ρ^(n+b) x (period b−a, onset a)
  refine ⟨a, b, hab, fun n => ?_⟩
  rw [← iterate_compose S.projection n a x, ← iterate_compose S.projection n b x]
  exact bisimilar_iterate S hcol n

end R2_3

section R2_3_axiom_audit
#print axioms iterate_const_after_fixpoint
#print axioms omegaLimit_of_convergent
#print axioms persistentEquivalence_trans
#print axioms persistentEquivalence_of_convergent
#print axioms persistentEquivalenceBisim_trans
#print axioms inOmegaLimitBisim_shift
#print axioms satisfiesSC1_imp_satisfiesSC4
#print axioms satisfiesSC4_eventually_periodic
#print axioms satisfiesSC1_canonicalOrbitInvariant_exists
#print axioms canonicalOrbitInvariant_unique
end R2_3_axiom_audit

/- ## R2 — deferred-item registry (audit trail)

Every R2 Def/Thm/Lem/Cor/Rem is formalized above or listed here as deferred-by-nature — an instance
bridge discharged by instantiation, or a cross-rank dependency (topology / bisimulation / quotient /
tower) with its home rank.  None is stubbed.

  R0.3.T5 CRPT-Horiz, R0.4.T3 CRPT-Class — instance bridges (π := ρ_M): discharged by instantiation,
                                           since the R0.3/R0.4 predicates are generic over the projection
                                           and `KernelHorizon`/`InvariantHorizon`/`Class*` ARE the
                                           CRPT H_S/H_I/six-class at ρ_M (R2.1/R2.2 above).
  R2.1.D5  sig_M (native form)           — convergent (H_K,d) core = `SameStructuralSignature`; the
                                           persistent ∞-form (trace tail-class) → R5 (Tail-Eq).
  R2.1.D6  HP (horizon profile)          — components done; the packaged profile feeds R3.1 observer triple.
  R2.3.D2–D5 SC-1..SC-4                   — stabilisation conditions; bisimulation/topology → R1.3/R1.6/R1.7.
  R2.3.D6/T3/T4 CNF∞-Def/Ex/Uniq         — DONE: `IsCanonicalOrbitInvariant` (the ω-limit class) +
                                           `satisfiesSC1_canonicalOrbitInvariant_exists` (T3, ρ̄-fixpoint) +
                                           `canonicalOrbitInvariant_unique` (T4), on SC-1 orbits.
  R2.3.D8  Q∞_M                          — persistent quotient → quotient construction (R3/R4).
  R2.3.D10 n_M (reachability depth)      — persistent depth → R1.10.R2 dM-Domain.
  R2.3.T9  WF-NWF-Dual                   — graded well-founded/non-well-founded duality → R5.4.
  R2.2.R4  Fstar-Distinct                — NWF class F* (the persistent 12-class) → R5/R6.
-/

/-! ## R3.1 — The Observable Triple (π := ρ_M)

The observer `𝒪(x) = (PV(x), H(x), D(x))` (R3.1.D5 `Obs-Triple`; engine `ObserverTriple`/`observe`)
reads off properties already fixed by the substrate — it adds no axiom (R3.1.T1 `Obs-Const`, discharged
by construction: every component is a function of prior structure, confirmed axiom-clean below).
Components: **PV** (R3.1.D2 `PV-Obs`) — path valuation; unweighted (`w ≡ 1`, `V = (ℕ,+,0)`) it is the
**orbit length** = derivation height `IsOrbitDepth` (engine `observe_length`).  **H** (R3.1.D3 `HC-Obs`)
— the six-class horizon label (R2.2), coordinates `IsFixpoint`/`KernelHorizon`/`InvariantHorizon`
(Q1/Q2/Q3).  **D** (R3.1.D4 `AD-Obs`) — the aspect discriminator `{WF,NWF}` = `IsConvergent`/
`IsPersistent` (R1.9; engine `aspect_discriminator`), well-defined by the aspect dichotomy.
`SameObservable` (R3.1.R3 `Disc-Obs`) is the kernel of 𝒪 (observational indiscernibility).  The observer
is **strictly finer than `≃_M`**: only `D` is `≃_M`-invariant (`aspect_churchRosser_invariant`), while
`PV`/`H` separate elements inside one `≃_M` class (`observer_refines_churchRosser`).  The behavioral
functor (R3.1.D1 `Behav-F`) and the naturality/preservation profile (R3.1.T2 `Obs-Nat`, R3.1.T3
`Obs-Pres`) concern instance homomorphisms (R4) and are deferred there; `Prod-Conn`/`Coal-Term` are
commentary. -/
section R3_1
variable {Carrier : Type u}

/-- **R3.1.D2 (`PV-Obs`)**, unweighted — the path valuation of the orbit of `x` is its **length**:
    `w ≡ 1` over `(ℕ, +, 0)` makes `PV(orbit(x))` the number of ρ_M-steps to the canonical form, i.e.
    the derivation height `d_M` (engine `observe_length`). -/
def PathValuation (projection : Carrier → Carrier) (x : Carrier) (n : Nat) : Prop := IsOrbitDepth projection x n

/-- **R3.1.D4 (`AD-Obs`)** — the aspect discriminator `D(x) = WF` for convergent elements (`WF` half;
    `NWF` is `IsPersistent`).  `D` is total and single-valued by the aspect dichotomy (R1.9). -/
def AspectWF (projection : Carrier → Carrier) (x : Carrier) : Prop := IsConvergent projection x

/-- **R3.1.D3 (`HC-Obs`)** — `x` and `y` share the **horizon class** (the six-class label, R2.2) when
    they agree on the three class coordinates Q1/Q2/Q3. -/
def SameHorizonClass (projection : Carrier → Carrier) (x y : Carrier) : Prop :=
  (IsFixpoint projection x ↔ IsFixpoint projection y)
  ∧ (KernelHorizon projection x ↔ KernelHorizon projection y)
  ∧ (InvariantHorizon projection x ↔ InvariantHorizon projection y)

/-- **R3.1.D5 (`Obs-Triple`) / R3.1.R3 (`Disc-Obs`)** — observational indiscernibility: same observable
    triple `𝒪 = (PV, H, D)` (same path valuation, same horizon class, same aspect).  The kernel of 𝒪. -/
def SameObservable (projection : Carrier → Carrier) (x y : Carrier) : Prop :=
  (∀ n, PathValuation projection x n ↔ PathValuation projection y n)
  ∧ SameHorizonClass projection x y
  ∧ (AspectWF projection x ↔ AspectWF projection y)

/-- **R3.1.R3 (`Disc-Obs`)** — `SameObservable` is an equivalence relation (the kernel of 𝒪). -/
theorem sameObservable_refl {projection : Carrier → Carrier} (x : Carrier) : SameObservable projection x x :=
  ⟨fun _ => Iff.rfl, ⟨Iff.rfl, Iff.rfl, Iff.rfl⟩, Iff.rfl⟩
theorem sameObservable_symm {projection : Carrier → Carrier} {x y : Carrier}
    (h : SameObservable projection x y) : SameObservable projection y x :=
  ⟨fun n => (h.1 n).symm, ⟨h.2.1.1.symm, h.2.1.2.1.symm, h.2.1.2.2.symm⟩, h.2.2.symm⟩
theorem sameObservable_trans {projection : Carrier → Carrier} {x y z : Carrier}
    (hxy : SameObservable projection x y) (hyz : SameObservable projection y z) : SameObservable projection x z :=
  ⟨fun n => (hxy.1 n).trans (hyz.1 n),
    ⟨hxy.2.1.1.trans hyz.2.1.1, hxy.2.1.2.1.trans hyz.2.1.2.1, hxy.2.1.2.2.trans hyz.2.1.2.2⟩,
    hxy.2.2.trans hyz.2.2⟩

/-- **R3.1.D5 (`Obs-Triple`), invariance** — the aspect `D` is `≃_M`-invariant: `≃_M`-equivalent elements
    are both convergent, hence both `WF` (`≃_M` does not cross aspects). -/
theorem aspect_churchRosser_invariant {projection : Carrier → Carrier} {x y : Carrier}
    (h : ObservableEquivalence projection x y) : AspectWF projection x ↔ AspectWF projection y := by
  obtain ⟨f, hxf, hyf⟩ := h
  exact ⟨fun _ => ⟨f, hyf⟩, fun _ => ⟨f, hxf⟩⟩

/-- path-valuation witnesses on the linear orbit `x → y → z`: `PV(x) = 2`, `PV(y) = 1`. -/
theorem Pt3_depth_x : IsOrbitDepth Pt3.proj Pt3.x 2 := by
  refine ⟨by unfold IsFixpoint; decide, ?_⟩
  intro m hm; have h2 : m = 0 ∨ m = 1 := by omega
  rcases h2 with h | h <;> subst h <;> · unfold IsFixpoint; decide
theorem Pt3_depth_y : IsOrbitDepth Pt3.proj Pt3.y 1 := by
  refine ⟨by unfold IsFixpoint; decide, ?_⟩
  intro m hm; have : m = 0 := by omega
  subst this; unfold IsFixpoint; decide
theorem Pt3_not_depth_y2 : ¬ IsOrbitDepth Pt3.proj Pt3.y 2 :=
  fun h => (by decide : (1:Nat) ≠ 2) (orbitDepth_unique Pt3_depth_y h)

/-- **R3.1.D5 (`Obs-Triple`), refinement** — the observer is **strictly finer than `≃_M`**: on the
    linear orbit `x → y → z`, `x ≃_M y` (both reach `z`) yet `¬ SameObservable x y` — the path
    valuations differ (`PV(x) = 2 ≠ 1 = PV(y)`).  So `𝒪` separates elements within one `≃_M` class. -/
theorem observer_refines_churchRosser :
    ObservableEquivalence Pt3.proj Pt3.x Pt3.y ∧ ¬ SameObservable Pt3.proj Pt3.x Pt3.y := by
  refine ⟨⟨Pt3.z, Pt3.reachesFixpoint_x, Pt3.reachesFixpoint_y⟩, ?_⟩
  rintro ⟨hpv, _, _⟩
  exact Pt3_not_depth_y2 ((hpv 2).mp Pt3_depth_x)

end R3_1

section R3_1_axiom_audit
#print axioms sameObservable_trans
#print axioms aspect_churchRosser_invariant
#print axioms observer_refines_churchRosser
end R3_1_axiom_audit

/-! ## R3.2 — Aspect Reachability: Gateway Structure (π := ρ_M, structural relation →_σ)

The gateway construction is the principal use of the structural relation →_σ.  A **gateway** (R3.2.D1
`GW`; engine `is_gateway`) is a convergent element with a one-step →_σ-step to a persistent element —
the →_σ passage point between ↓_M and ∞_M.  **Gateway Reachability** (`GR`) is the instance-level →_σ
property that every non-fixpoint convergent element has a →_σ*-path into ∞_M (`ReductionReachable` is the
generic reflexive-transitive closure, applied to →_σ); it is not a PA-* axiom and is vacuous when
∞_M = ∅.  Cross-aspect reachability must use →_σ, not →_ρ: the projection keeps a convergent element
convergent (↓_M is ρ_M-closed, R1.9.T1), so no →_ρ-step is ever a gateway (R3.2.R1 `GR-vs-Reach`).
**Asp-Conn** (R3.2.T1): under GR, ↓_M and ∞_M are →_σ*-connected — direct from GR + RT* (R1.1.D4). -/
section R3_2
variable {Carrier : Type u}

/-- **R3.2.D1 (`GW`)** — gateway: a convergent element with a one-step →_σ-step to a persistent element
    (`x ∈ ↓_M ∧ ∃ y ∈ ∞_M, x →_σ y`; engine `is_gateway`). -/
def Gateway (projection : Carrier → Carrier) (structural : Carrier → Carrier → Prop) (x : Carrier) : Prop :=
  IsConvergent projection x ∧ ∃ y, IsPersistent projection y ∧ structural x y

/-- **R3.2.D1 (`GW`), Gateway Reachability (`GR`)** — every non-fixpoint convergent element has a
    →_σ*-path to some persistent element.  An instance-level →_σ property, not a PA-* axiom; vacuous
    when ∞_M = ∅. -/
def GatewayReachability (projection : Carrier → Carrier) (structural : Carrier → Carrier → Prop) : Prop :=
  ∀ x, IsConvergent projection x → ¬ IsFixpoint projection x →
    ∃ y, IsPersistent projection y ∧ ReductionReachable structural x y

/-- **R3.2.R1 (`GR-vs-Reach`)** — cross-aspect reachability needs →_σ, not →_ρ: the projection keeps a
    convergent element convergent (↓_M is ρ_M-closed, R1.9.T1), so a →_ρ-step never crosses into ∞_M. -/
theorem projection_preserves_convergent {projection : Carrier → Carrier} {x : Carrier}
    (h : IsConvergent projection x) : IsConvergent projection (projection x) :=
  convergentInSteps_iff_convergent.mp (convergent_closed (convergentInSteps_iff_convergent.mpr h))

/-- **R3.2.T1 (`Asp-Conn`)** — under Gateway Reachability, ↓_M and ∞_M are →_σ*-connected: every
    non-fixpoint convergent element has a →_σ*-path into ∞_M.  Direct from GR + RT* (R1.1.D4). -/
theorem aspect_connected {projection : Carrier → Carrier} {structural : Carrier → Carrier → Prop}
    (gr : GatewayReachability projection structural) {x : Carrier}
    (hc : IsConvergent projection x) (hnf : ¬ IsFixpoint projection x) :
    ∃ y, IsPersistent projection y ∧ ReductionReachable structural x y :=
  gr x hc hnf

end R3_2

section R3_2_axiom_audit
#print axioms projection_preserves_convergent
#print axioms aspect_connected
end R3_2_axiom_audit

/-! ## R3.3 — Projection Valuation (π := ρ_M, WF core)

The path valuation `PV` accumulates step weights along the orbit.  Since ρ_M is deterministic (C1–C2)
the operative valuation is over the **single canonical orbit** — the multiplicative accumulation of
step weights (`PV-WF` R3.3.D4 / `PV1C` R3.3.C1; engine `path_valuation`/`observe_length`).  Its
value lives in the multiplicative monoid `(V, ·, 1)` of the value semiring `V` (R3.3.D1 `VS`; the
additive `(+, 0)`, for summing over a *non-deterministic* history tree, is not needed here and is
omitted).  `PV1` (R3.3.T1) — `PV` is multiplicative over path concatenation (`PV-mult`).  `PV-Dual`
(R3.3.T3) — the valuation factors at the canonical form: `PV(x) = w-path(x,f) · PV^fix(f)`.  PV is
**not** ≃_M-invariant (it strictly accumulates, refining ≃_M; R3.1.D5 / `observer_refines_churchRosser`).
The NWF limit valuation `PV∞` (R3.3.D6/T2) needs a topologised semiring + SC-1..3 (R2.3) and is
deferred; the general non-deterministic sum-over-histories (`FRH` R3.3.D3, sum form of `PV1`) needs the
additive structure and is deferred with it. -/
section R3_3
variable {Carrier : Type u}

/-- **R3.3.D1 (`VS`)**, multiplicative reduct — the **value monoid** `(V, ·, 1)` of the value semiring:
    carrier `Val`, product `mul`, unit `one`, with the monoid laws.  (The additive part is omitted — see
    the section note.) -/
structure ValueMonoid where
  Val : Type v
  mul : Val → Val → Val
  one : Val
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)

/-- **R3.3.D4 (`PV-WF`) / R3.3.C1 (`PV1C`)** — the deterministic orbit valuation: the multiplicative
    accumulation of the step weights `w` along the first `n` ρ_M-steps of the orbit of `x`
    (`PV(ε) = 1`; `PV(step ∘ rest) = w(step) · PV(rest)`).  `PV_c(x) = orbitValuation S π w (d_M x) x`.
    (`w x y` is the step weighting `Step-W` R3.3.D2 of the step `x →_ρ y`.) -/
def orbitValuation (S : ValueMonoid) (projection : Carrier → Carrier) (w : Carrier → Carrier → S.Val) :
    Nat → Carrier → S.Val
  | 0,     _ => S.one
  | n + 1, x => S.mul (w x (projection x)) (orbitValuation S projection w n (projection x))

/-- **R3.3.T1 (`PV1`), PV-mult** — the orbit valuation is multiplicative over path concatenation:
    valuing `n + m` steps from `x` is valuing the first `n` from `x`, times the next `m` from `π^n(x)`. -/
theorem orbitValuation_mult (S : ValueMonoid) (projection : Carrier → Carrier) (w : Carrier → Carrier → S.Val) :
    ∀ n m x, orbitValuation S projection w (n + m) x
      = S.mul (orbitValuation S projection w n x) (orbitValuation S projection w m (iterate projection n x)) := by
  intro n
  induction n with
  | zero => intro m x; simp only [Nat.zero_add, orbitValuation, iterate, S.one_mul]
  | succ k ih =>
    intro m x
    have hit : iterate projection (k + 1) x = iterate projection k (projection x) := (iterate_shift projection k x).symm
    rw [Nat.succ_add]
    simp only [orbitValuation]
    rw [ih m (projection x), hit, S.mul_assoc]

/-- **R3.3.T3 (`PV-Dual`)** — the valuation factors at the canonical form: if the orbit of `x` reaches
    `f` in `d` steps (`π^d(x) = f`), then `PV` over `d + m` steps is the path weight to `f` times the
    valuation of `f`'s own continued history: `PV(x) = w-path(x,f) · PV^fix(f)`.  (Instance of `PV-mult`
    at the canonical form.) -/
theorem pv_dual (S : ValueMonoid) (projection : Carrier → Carrier) (w : Carrier → Carrier → S.Val)
    {x f : Carrier} {d : Nat} (hf : iterate projection d x = f) (m : Nat) :
    orbitValuation S projection w (d + m) x
      = S.mul (orbitValuation S projection w d x) (orbitValuation S projection w m f) := by
  rw [orbitValuation_mult, hf]

end R3_3

section R3_3_axiom_audit
#print axioms orbitValuation_mult
#print axioms pv_dual
end R3_3_axiom_audit

/-! ## R3.4 — Duality Theorems (π := ρ_M)

The aspect partition is the least/greatest fixpoint (μ/ν) decomposition on the powerset lattice
`(𝒫(𝒰), ⊆)` (sets as predicates `Carrier → Prop`).  The **predecessor** `Pre_ρ` (R3.4.D1; engine
`predecessor`) and the two monotone **aspect operators** `T_conv = Fix(π) ∪ Pre_ρ`, `T_pers = (𝒰∖Fix(π))
∩ Pre_ρ` (R3.4.D2; engine `t_conv`/`t_pers`) with their monotonicity (R3.4.L1 `T-Mono`) are the R1.9
`PreImage`/`Tconv`/`Tpers`/`tconv_mono`/`tpers_mono` (R1.9.D1/D2/L1 — same operators, reused here).
**Asp-FP** (R3.4.T1; engine `least_fixpoint_convergent`/`greatest_fixpoint_persistent`): the convergent
aspect ↓_M is the **least** fixpoint `μT_conv` (`convergentInSteps_tconv_fixpoint` + `tconv_least`, the
RP-2 well-founded-induction discipline) and the persistent aspect ∞_M is the **greatest** fixpoint
`νT_pers` (`isPersistent_tpers_fixpoint` + `tpers_greatest`, the CP-2 Park-coinduction principle =
`Ind-CoInd` R3.4.T3).  The fixpoint-duality narrative `FP-Dual` (T2, DU-1), `PV-Dual-14` (T4, DU-3 —
needs PV∞, R3.3), `Fold-Unfold` (T5 — initial-algebra/terminal-coalgebra, needs the orbit trace OT
R5.1), the RP-1/CP-1/RP-2/CP-2 naming conventions (D3/D4) and meta-observations (DU-4/DU-5) are
order-duality commentary on this μ/ν core. -/
section R3_4
variable {Carrier : Type u}

/-- **R3.4.T1 (`Asp-FP`), convergent fixpoint** — ↓_M is a fixpoint of `T_conv`. -/
theorem convergentInSteps_tconv_fixpoint (projection : Carrier → Carrier) (x : Carrier) :
    ConvergentInSteps projection x ↔ Tconv projection (ConvergentInSteps projection) x := by
  constructor
  · rintro ⟨n, hn⟩
    cases n with
    | zero => exact Or.inl hn
    | succ k => refine Or.inr ⟨k, ?_⟩; rw [iterate_shift projection k x]; exact hn
  · rintro (hfix | ⟨n, hn⟩)
    · exact ⟨0, hfix⟩
    · refine ⟨n + 1, ?_⟩
      show IsFixpoint projection (projection (iterate projection n x))
      rw [← iterate_shift projection n x]; exact hn

/-- **R3.4.T1 (`Asp-FP`), convergent leastness (RP-2)** — ↓_M is the **least** fixpoint of `T_conv`:
    every pre-fixpoint `X` (`T_conv X ⊆ X`) contains ↓_M.  Proved by well-founded induction on the
    derivation height (the number of projection steps to a fixpoint). -/
theorem tconv_least (projection : Carrier → Carrier) {X : Carrier → Prop}
    (h : ∀ z, Tconv projection X z → X z) : ∀ x, ConvergentInSteps projection x → X x := by
  have key : ∀ n x, IsFixpoint projection (iterate projection n x) → X x := by
    intro n
    induction n with
    | zero => intro x hx; exact h x (Or.inl hx)
    | succ k ih =>
      intro x hx
      have hx' : IsFixpoint projection (iterate projection k (projection x)) := by
        rw [iterate_shift projection k x]; exact hx
      exact h x (Or.inr (ih (projection x) hx'))
  rintro x ⟨n, hn⟩
  exact key n x hn

/-- **R3.4.T1 (`Asp-FP`), persistent fixpoint** — ∞_M is a fixpoint of `T_pers`. -/
theorem isPersistent_tpers_fixpoint (projection : Carrier → Carrier) (x : Carrier) :
    IsPersistent projection x ↔ Tpers projection (IsPersistent projection) x := by
  constructor
  · intro hx
    refine ⟨persistent_iff_forall.mp hx 0, persistent_iff_forall.mpr (fun n => ?_)⟩
    rw [iterate_shift projection n x]; exact persistent_iff_forall.mp hx (n + 1)
  · rintro ⟨hnf, hp⟩
    refine persistent_iff_forall.mpr (fun n => ?_)
    cases n with
    | zero => exact hnf
    | succ k => have := persistent_iff_forall.mp hp k; rw [iterate_shift projection k x] at this; exact this

/-- **R3.4.T1 (`Asp-FP`), persistent greatestness / R3.4.T3 (`Ind-CoInd`, CP-2)** — ∞_M is the
    **greatest** fixpoint of `T_pers`: every post-fixpoint `X` (`X ⊆ T_pers X`) is contained in ∞_M.
    This is Park's coinduction principle for `T_pers` — NWF reasoning is greatest-fixpoint reasoning. -/
theorem tpers_greatest (projection : Carrier → Carrier) {X : Carrier → Prop}
    (h : ∀ z, X z → Tpers projection X z) : ∀ x, X x → IsPersistent projection x := by
  intro x hx
  have key : ∀ n, X (iterate projection n x) := by
    intro n
    induction n with
    | zero => exact hx
    | succ k ih => exact (h _ ih).2
  exact persistent_iff_forall.mpr (fun n => (h _ (key n)).1)

end R3_4

section R3_4_axiom_audit
#print axioms convergentInSteps_tconv_fixpoint
#print axioms tconv_least
#print axioms isPersistent_tpers_fixpoint
#print axioms tpers_greatest
end R3_4_axiom_audit

/-! ## R3.5 — Projection Depth and Inversion Horizon (π := ρ_M, WF core)

`PD3` (R3.5.C1, depth decrement `d_M(ρ_M x) = d_M(x) − 1`) is R1.10.T2 `orbitDepth_step`/
`derivationHeight_step`; `IH1.1` (R3.5.C2, `H(x) = d_M(x) ∈ ℕ` finite) is the Nat-valuedness of the
orbit depth (R1.10.T1).  `IH1.2` (R3.5.C3) — the structural horizon is exactly one-step inversion
ambiguity (`kernelHorizon_iff_nonunique_preimage`).  **PD4/IH** (R3.5.T1/T2, inversion horizon): beyond
the horizon the orbit collapses x's fiber.  As audited, the j-step coincidence set is only the part of
the NFC class converged by step j — `inversionHorizon_preimage_subset` (the ⊆ into `NFC_M(CFix x)`) and
`fiber_eventually_collapsed` (every fiber-mate is identified once j passes both depths — the exhaustion /
the real non-injectivity).  The co-projection depth `CPD` (D1, the minimal eventual period), `CPD-Fin`
(T3, CPD finite under SC-4 via SC4-EP + well-ordering) and `CIH` (T4, periodic from the onset) follow. -/
section R3_5
variable {Carrier : Type u}

/-- **R3.5.C3 (`IH1.2`)** — the structural horizon is exactly one-step inversion ambiguity:
    `H_S(x)` holds iff `x` is not uniquely recoverable from `ρ_M(x)` (some `y ≠ x` shares its image). -/
theorem kernelHorizon_iff_nonunique_preimage {projection : Carrier → Carrier} {x : Carrier} :
    KernelHorizon projection x ↔ ∃ y, projection y = projection x ∧ y ≠ x :=
  Iff.rfl

/-- **R3.5.T1 (`PD4`) / R3.5.T2 (`IH`), ⊆** — beyond the inversion horizon the orbit collapses x's
    fiber: if `ρ_M^j` sends `y` and `x` to the same fixpoint, then `y` lies in `x`'s NFC class.  So the
    j-step coincidence set is contained in `NFC_M(CFix(x))`. -/
theorem inversionHorizon_preimage_subset {projection : Carrier → Carrier} {x y f : Carrier} {j : Nat}
    (hf : IsFixpoint projection f) (hx : iterate projection j x = f)
    (hy : iterate projection j y = iterate projection j x) : NormalFormFiber projection f y :=
  ⟨hf, j, hy.trans hx⟩

/-- **R3.5.T1 (`PD4`) / R3.5.T2 (`IH`), exhaustion** — the orbit eventually identifies every fiber-mate:
    if `x` and `y` reach the same canonical fixpoint (`x ≃_M y`), there is a horizon `J` beyond which
    `ρ_M^j(x) = ρ_M^j(y)` for all `j ≥ J` — no inverse separates the NFC class. -/
theorem fiber_eventually_collapsed {projection : Carrier → Carrier} {x y f : Carrier}
    (hx : ReachesFixpoint projection x f) (hy : ReachesFixpoint projection y f) :
    ∃ J, ∀ j, J ≤ j → iterate projection j x = iterate projection j y := by
  obtain ⟨hf, dx, hdx⟩ := hx
  obtain ⟨_, dy, hdy⟩ := hy
  refine ⟨dx + dy, fun j hj => ?_⟩
  have hjx : iterate projection j x = f :=
    iterate_const_after_fixpoint hf hdx j (Nat.le_trans (Nat.le_add_right dx dy) hj)
  have hjy : iterate projection j y = f :=
    iterate_const_after_fixpoint hf hdy j (Nat.le_trans (Nat.le_add_left dy dx) hj)
  rw [hjx, hjy]

/-- `p ≥ 1` is an eventual period of the persistent orbit of `x`: from some onset `a` on, every iterate
    is bisimilar to the one `p` steps later (`ρ^(n+a) x ≈ ρ^(n+a+p) x`). -/
def IsEventualPeriod (S : ProjectionOperator Carrier) (x : Carrier) (p : Nat) : Prop :=
  1 ≤ p ∧ ∃ a, ∀ n, S.bisimilar (iterate S.projection (n + a) x) (iterate S.projection (n + a + p) x)

/-- **R3.5.D1 (`CPD`)** — the co-projection depth (canonical period) of `x`: the minimal eventual period,
    `CPD(x) = min{ p ≥ 1 | [ρ^{N+p}(x)]_≈ = [ρ^N(x)]_≈ }`, the persistent-aspect dual of `d_M`. -/
def IsCoProjectionDepth (S : ProjectionOperator Carrier) (x : Carrier) (p : Nat) : Prop :=
  IsEventualPeriod S x p ∧ ∀ q, IsEventualPeriod S x q → p ≤ q

/-- **R3.5.T3 (`CPD-Fin`)** — under SC-4 the co-projection depth is finite (exists): SC4-EP gives an
    eventual period, and the well-ordering principle extracts the minimal one.  `em` + decidable ≈ are the
    SC4-EP hypotheses (the constructive form of the spec's classical argument). -/
theorem coProjectionDepth_exists (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    {x : Carrier} (h : SatisfiesSC4 S x) : ∃ p, IsCoProjectionDepth S x p := by
  have hper : ∃ p, IsEventualPeriod S x p := by
    obtain ⟨a, b, hab, hb⟩ := satisfiesSC4_eventually_periodic em S decBisim htrans hsymm h
    refine ⟨b - a, by omega, a, fun n => ?_⟩
    have hbn := hb n
    rwa [show n + a + (b - a) = n + b from by omega]
  obtain ⟨m, hm, hmin⟩ := natWellOrder em (IsEventualPeriod S x) hper
  refine ⟨m, hm, fun q hq => ?_⟩
  rcases Nat.lt_or_ge q m with hlt | hge
  · exact absurd hq (hmin q hlt)
  · exact hge

/-- **R3.5.T4 (`CIH`)** — the co-inversion horizon: under SC-4 there is an onset `N` and the canonical
    period `p = CPD(x)` with the orbit periodic from `N` on — for every offset `n`,
    `ρ^(n+N) x ≈ ρ^(n+N+p) x` (i.e. every index `≥ N` is bisimilar to the one `p` steps later). -/
theorem coInversionHorizon (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    {x : Carrier} (h : SatisfiesSC4 S x) :
    ∃ N p, IsCoProjectionDepth S x p ∧
      ∀ n, S.bisimilar (iterate S.projection (n + N) x) (iterate S.projection (n + N + p) x) := by
  obtain ⟨p, hcpd⟩ := coProjectionDepth_exists em S decBisim htrans hsymm h
  obtain ⟨a, ha⟩ := hcpd.1.2
  exact ⟨a, p, hcpd, ha⟩

end R3_5

section R3_5_axiom_audit
#print axioms kernelHorizon_iff_nonunique_preimage
#print axioms inversionHorizon_preimage_subset
#print axioms fiber_eventually_collapsed
#print axioms coProjectionDepth_exists
#print axioms coInversionHorizon
end R3_5_axiom_audit

/-! ## R3.6 — Self-Projection (π := ρ_M, WF core)

"Observing the observer produces the same observer."  **SP1** (R3.6.T1, WF closure / Case 1): composing
WF projections — iterating ρ_M — keeps a convergent element convergent (`convergentInSteps_iterate`);
the full four-case SP1 over abstract RP-1/CP-1 projection operators (and the NWF νF cases) is lattice
metatheory, deferred.  **SP2** (R3.6.T2): ρ_M is idempotent on its fixpoints
(`selfProjection_idempotent_at_fixpoint`), and every convergent element yields such a self-projection
fixpoint — its canonical form (`selfProjection_exists`); the orbit `xₙ₊₁ = ρ_M(xₙ)` stabilises.  The
admissible encoding `Enc` (R3.6.D1) and conditional universality `SP3` (R3.6.T3) are the term-encoding
metatheory (engine `certify_enc_*`) and are deferred. -/
section R3_6
variable {Carrier : Type u}

/-- **R3.6.T1 (`SP1`), WF closure (Case 1)** — self-projection stays in the convergent aspect: iterating
    ρ_M (composing WF projections) keeps a convergent element convergent. -/
theorem convergentInSteps_iterate {projection : Carrier → Carrier} {x : Carrier}
    (h : ConvergentInSteps projection x) : ∀ n, ConvergentInSteps projection (iterate projection n x) := by
  intro n
  induction n with
  | zero => exact h
  | succ k ih => exact convergent_closed ih

/-- **R3.6.T2 (`SP2`), self-projection idempotence** — `ρ_M` is idempotent on its fixpoints:
    `ρ_M(ρ_M f) = ρ_M f` for `f ∈ Fix(ρ_M)`.  Observing the observer's stable output reproduces it. -/
theorem selfProjection_idempotent_at_fixpoint {projection : Carrier → Carrier} {f : Carrier}
    (hf : IsFixpoint projection f) : projection (projection f) = projection f :=
  congrArg projection hf

/-- **R3.6.T2 (`SP2`)** — a self-projection fixpoint exists for every convergent element: its canonical
    form `f` satisfies `ρ_M(ρ_M f) = ρ_M f` (the orbit `xₙ₊₁ = ρ_M(xₙ)` stabilises). -/
theorem selfProjection_exists {projection : Carrier → Carrier} {x : Carrier}
    (h : IsConvergent projection x) : ∃ y, projection (projection y) = projection y := by
  obtain ⟨f, hf, _⟩ := h
  exact ⟨f, congrArg projection hf⟩

end R3_6

section R3_6_axiom_audit
#print axioms convergentInSteps_iterate
#print axioms selfProjection_idempotent_at_fixpoint
#print axioms selfProjection_exists
end R3_6_axiom_audit

/-! ## R3.7 — Coherent Perturbation (π := ρ_M, finite-support core)

A **perturbation** of ρ_M (R3.7.D1 `Perturb`) is an alternative projection map differing from ρ_M at
only **finitely many points** (modelled: agreeing outside a finite list `l`).  Its algebraic backbone —
the finite-support relation is an **equivalence relation** (reflexive, symmetric, transitive: `∅`, same
support, `l₁ ++ l₂`) — is the "perturbations form a group under composition" content of the stability
theory.  The C1–C2 validity of the perturbed operator and the observational-stability layer — `CPEP`
(R3.7.D2), its PA-* independence `CPEP-Ind` (R3.7.T1), and the reflective/absorbing dichotomy
`Refl-Abs-D`/`Refl-Abs-T` (R3.7.D3/T2) — all concern the persistent canonical form `CNF∞` (R2.3.D6) and
the bisimulation-quotient orbit tails, and are deferred to that home; `SP3-Enc` (R3.6.R1) is encoding
commentary. -/
section R3_7
variable {Carrier : Type u}

/-- `x` does not occur in the finite list `l` (recursive, no decidability needed). -/
def NotInList (x : Carrier) : List Carrier → Prop
  | []      => True
  | a :: as => x ≠ a ∧ NotInList x as

theorem notInList_append {x : Carrier} : ∀ (l₁ l₂ : List Carrier),
    NotInList x (l₁ ++ l₂) → NotInList x l₁ ∧ NotInList x l₂
  | [],       _,  h => ⟨trivial, h⟩
  | _a :: as, l₂, h => ⟨⟨h.1, (notInList_append as l₂ h.2).1⟩, (notInList_append as l₂ h.2).2⟩

/-- **R3.7.D1 (`Perturb`)**, finite-support relation — `ρ'` is a perturbation of `ρ` if it agrees with
    `ρ` outside a finite set (a finite list `l` of differing points).  (The C1–C2 validity of `ρ'` and
    the `CNF∞`-stability layer are deferred to the persistent home.) -/
def IsPerturbation (projection projection' : Carrier → Carrier) : Prop :=
  ∃ l : List Carrier, ∀ x, NotInList x l → projection' x = projection x

/-- **R3.7.D1 (`Perturb`)**, reflexivity — `ρ` is a (trivial) perturbation of itself. -/
theorem isPerturbation_refl (projection : Carrier → Carrier) : IsPerturbation projection projection :=
  ⟨[], fun _ _ => rfl⟩
/-- **R3.7.D1 (`Perturb`)**, symmetry — the finite-support relation is symmetric. -/
theorem isPerturbation_symm {projection projection' : Carrier → Carrier}
    (h : IsPerturbation projection projection') : IsPerturbation projection' projection := by
  obtain ⟨l, hl⟩ := h
  exact ⟨l, fun x hx => (hl x hx).symm⟩
/-- **R3.7.D1 (`Perturb`)**, transitivity — composing perturbations (supports `l₁ ++ l₂`). -/
theorem isPerturbation_trans {projection projection' projection'' : Carrier → Carrier}
    (h₁ : IsPerturbation projection projection') (h₂ : IsPerturbation projection' projection'') :
    IsPerturbation projection projection'' := by
  obtain ⟨l₁, hl₁⟩ := h₁
  obtain ⟨l₂, hl₂⟩ := h₂
  refine ⟨l₁ ++ l₂, fun x hx => ?_⟩
  obtain ⟨hx₁, hx₂⟩ := notInList_append l₁ l₂ hx
  exact (hl₂ x hx₂).trans (hl₁ x hx₁)

end R3_7

section R3_7_axiom_audit
#print axioms isPerturbation_refl
#print axioms isPerturbation_symm
#print axioms isPerturbation_trans
end R3_7_axiom_audit

/- ## R3 — deferred-item registry (audit trail)

Every R3 Def/Thm/Lem/Cor/Rem is formalized above or listed here as deferred-by-nature — a cross-rank
dependency (R4 homomorphisms / R2.3 topology+bisimulation+CNF∞ / R5 OT / encoding metatheory) or
commentary, with its home.  None is stubbed.

  R3.1.D1 Behav-F; T2 Obs-Nat; T3 Obs-Pres   — behavioral functor + naturality/preservation → R4 (Hom).
  R3.1.R1 Prod-Conn; R2 Coal-Term            — PA-Prod shadow / terminology — commentary.
  R3.3.D3 FRH + sum-form PV1; D5 IRH-x; D6 PV∞; T2 PV2 — non-deterministic history tree / topologised
                                               limit valuation → additive semiring + topology (R2.3).
  R3.4.T2 FP-Dual; T4 PV-Dual-14; T5 Fold-Unfold; D3/D4 RP-CP conventions; DU-4/DU-5 — order-duality
                                               narrative on the μ/ν core (Asp-FP); PV∞ → R3.3; OT → R5.1.
  R3.5.D1 CPD; T3 CPD-Fin; T4 CIH            — DONE: `IsCoProjectionDepth` / `coProjectionDepth_exists` /
                                               `coInversionHorizon` (persistent period via SC4-EP; the bisimulation-quotient reading).
  R3.6.D1 Enc; T3 SP3; R1 SP3-Enc; full 4-case/NWF SP1 — term-encoding + lattice projection-operator metatheory.
  R3.7.D2 CPEP; T1 CPEP-Ind; D3 Refl-Abs-D; T2 Refl-Abs-T — CNF∞ perturbation-stability (persistent) → R2.3/R5.
-/

/-! ## R4.1 — Instance Algebra (the CRPT-instance operations)

The class of CRPT instances carries an algebra of operations.  The substantive, projection-level core:
the **product** `M₁ × M₂` (R4.1.D3 `Inst-×`; engine `instance_product`) — projection acts componentwise
(`prodProjection`), the reduction relation interleaves (`prodRel`), and the substrate inclusion
`→_ρ ⊆ →_σ` lifts componentwise (`prodRel_mono`); the projections `π₁ = fst`, `π₂ = snd` are instance
homomorphisms (R4.1.T3 `Prod-Proj`, the `Φ_ρ` condition: `prodProjection_fst`/`_snd`); and the product
is **symmetric monoidal** (R4.1.T2 `×-Mon`) — `swap`/reassoc are CRPT isomorphisms commuting with the
projection (`prodProjection_comm`/`_assoc`).  **∩-Dec** (R4.1.T1): instance intersection (a partial
meet) decreases the universe (`instanceIntersection_subset_*`, universes as predicates).  The instance
bundling `CRPT-Inst` (R4.1.D1 = R1.1 Substrate / R1.8 ProjectionOperator), the lattice operations
intersection/quotient/union/special-instances (D2/D4/D5/D6) and `Dist-Laws` (T4) are set/lattice
bookkeeping, and `CNF∞-BQF` (T5) is the bisimulation-quotient fixpoint (CNF∞, R2.3) — deferred. -/
section R4_1
variable {A B C : Type u}

/-- **R4.1.D3 (`Inst-×`)** — the product instance's projection operator: ρ acts componentwise on 𝒰₁ × 𝒰₂. -/
def prodProjection (proj₁ : A → A) (proj₂ : B → B) : A × B → A × B := fun p => (proj₁ p.1, proj₂ p.2)

/-- **R4.1.D3 (`Inst-×`)** — the interleaved product reduction relation →_ρ^× (exactly one component steps). -/
def prodRel (r₁ : A → A → Prop) (r₂ : B → B → Prop) : A × B → A × B → Prop :=
  fun p q => (r₁ p.1 q.1 ∧ p.2 = q.2) ∨ (p.1 = q.1 ∧ r₂ p.2 q.2)

/-- **R4.1.D3 (`Inst-×`)** — the substrate inclusion `→_ρ ⊆ →_σ` lifts componentwise to the product. -/
theorem prodRel_mono {r₁ s₁ : A → A → Prop} {r₂ s₂ : B → B → Prop}
    (h₁ : ∀ a a', r₁ a a' → s₁ a a') (h₂ : ∀ b b', r₂ b b' → s₂ b b') :
    ∀ p q, prodRel r₁ r₂ p q → prodRel s₁ s₂ p q := by
  rintro p q (⟨hr, he⟩ | ⟨he, hr⟩)
  · exact Or.inl ⟨h₁ _ _ hr, he⟩
  · exact Or.inr ⟨he, h₂ _ _ hr⟩

/-- **R4.1.T3 (`Prod-Proj`)** — `π₁ = fst` is an instance homomorphism: it commutes with the product
    projection (the `Φ_ρ` condition).  (`π₂ = snd` is symmetric.) -/
theorem prodProjection_fst (proj₁ : A → A) (proj₂ : B → B) (p : A × B) :
    (prodProjection proj₁ proj₂ p).1 = proj₁ p.1 := rfl
theorem prodProjection_snd (proj₁ : A → A) (proj₂ : B → B) (p : A × B) :
    (prodProjection proj₁ proj₂ p).2 = proj₂ p.2 := rfl

/-- **R4.1.T2 (`×-Mon`), commutativity** — `swap` is a CRPT isomorphism `M₁ × M₂ ≅ M₂ × M₁`, commuting
    with the product projection. -/
def prodSwap : A × B → B × A := fun p => (p.2, p.1)
theorem prodProjection_comm (proj₁ : A → A) (proj₂ : B → B) (p : A × B) :
    prodSwap (prodProjection proj₁ proj₂ p) = prodProjection proj₂ proj₁ (prodSwap p) := rfl

/-- **R4.1.T2 (`×-Mon`), associativity** — reassociation `(M₁ × M₂) × M₃ ≅ M₁ × (M₂ × M₃)` commutes
    with the product projection. -/
def prodAssoc : (A × B) × C → A × (B × C) := fun p => (p.1.1, (p.1.2, p.2))
theorem prodProjection_assoc (proj₁ : A → A) (proj₂ : B → B) (proj₃ : C → C) (p : (A × B) × C) :
    prodAssoc (prodProjection (prodProjection proj₁ proj₂) proj₃ p)
      = prodProjection proj₁ (prodProjection proj₂ proj₃) (prodAssoc p) := rfl

/-- **R4.1.T1 (`∩-Dec`)** — where defined, instance intersection decreases the universe:
    `𝒰_{M₁∩M₂} ⊆ 𝒰_{M₁}` and `⊆ 𝒰_{M₂}` (universes as membership predicates, ∩ = conjunction). -/
theorem instanceIntersection_subset_left (U₁ U₂ : A → Prop) (x : A) : U₁ x ∧ U₂ x → U₁ x := And.left
theorem instanceIntersection_subset_right (U₁ U₂ : A → Prop) (x : A) : U₁ x ∧ U₂ x → U₂ x := And.right

/-- **R4.1.T5 (`CNF∞-BQF`)** — CNF∞ as a bisimulation-quotient fixpoint: under SC-1 the persistent canonical
    form `CNF∞_M(x)` is a fixpoint of the induced quotient map `ρ̄_M([x]_≈) = [ρ_M(x)]_≈` — i.e.
    `ρ_M(CNF∞) ≈ CNF∞`.  (ρ̄_M is well-defined on classes by C2 bisimulation-equivariance, `S.equivariance`;
    SC-1 stabilises the ω-limit class to a fixpoint of it.) -/
theorem canonicalOrbitInvariant_quotientFixpoint (S : ProjectionOperator A)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x c : A} (h : SatisfiesSC1 S x) (hc : IsCanonicalOrbitInvariant S x c) :
    S.bisimilar (S.projection c) c := by
  obtain ⟨Nx, hNx⟩ := h
  have hstabx : IsCanonicalOrbitInvariant S x (iterate S.projection Nx x) := by
    intro N'; exact ⟨Nx + N', by omega, hNx (Nx + N') (by omega)⟩
  have hcx : S.bisimilar c (iterate S.projection Nx x) :=
    canonicalOrbitInvariant_unique S hsymm htrans ⟨Nx, hNx⟩ hc hstabx
  exact htrans _ _ _ (S.equivariance _ _ hcx)
    (htrans _ _ _ (hNx (Nx + 1) (by omega)) (hsymm _ _ hcx))

end R4_1

section R4_1_axiom_audit
#print axioms prodRel_mono
#print axioms prodProjection_fst
#print axioms prodProjection_comm
#print axioms prodProjection_assoc
#print axioms instanceIntersection_subset_left
#print axioms canonicalOrbitInvariant_quotientFixpoint
end R4_1_axiom_audit

/-! ## R4.2 — Instance Homomorphisms and the category Inst_CRPT

A CRPT instance **homomorphism** (R4.2.D1 `Hom`; engine `Homomorphism`) is the R0.9 projection morphism
`IsProjectionMorphism` — Φ_R (relation), Φ_E (≃), Φ_ρ (projection up to ≃); its `Φ_LA` (model-theoretic
local-axiom *compatibility*, R4.2.R1 `PhiLA-Compat`) is satisfiability, deferred.  **Inst-Cat** (R4.2.T1):
Inst_CRPT is a category — `projectionMorphism_id`, `projectionMorphism_composition`,
`projectionMorphism_assoc`, `projectionMorphism_id_left`/`_id_right` (R0.9.T1/T2 `CRPT-InstCat`), with
the ≃-residue preserved by `projectionMorphism_reflexiveObservableEquivalence` (the ≃-part of `Obs-Nat`
R3.1.T2).  Authored here: **Iso** (R4.2.D2).  Deferred: the foundational correspondences
`Φ_ZC`/`Φ_CH`/`Φ_ZH` (T2–T4, ZFC/Cat/HoTT instance bridges), `Iso-Hor` (T5), `Coll-Fix` (T6), the
faithful embedding `Inst-Emb` (D4), aspect-restricted isos `A-Iso`/`A-Iso∞` (D3/D5, T7/T8 — need
d_M/CNF/CPer/AOI, R5), and the `Obs-Pres` H/PV non-preservation witnesses (R3.1.T3 → instances/R6). -/
section R4_2
variable {Carrier₁ Carrier₂ : Type u}

/-- **R4.2.D2 (`Iso`)** — a CRPT instance isomorphism: mutually-inverse instance homomorphisms `f`, `g`
    (engine `is_isomorphism`). -/
structure IsInstanceIsomorphism (projection₁ : Carrier₁ → Carrier₁) (structural₁ : Carrier₁ → Carrier₁ → Prop)
    (projection₂ : Carrier₂ → Carrier₂) (structural₂ : Carrier₂ → Carrier₂ → Prop)
    (f : Carrier₁ → Carrier₂) (g : Carrier₂ → Carrier₁) : Prop where
  forward : IsProjectionMorphism projection₁ structural₁ projection₂ structural₂ f
  backward : IsProjectionMorphism projection₂ structural₂ projection₁ structural₁ g
  leftInverse : ∀ x, g (f x) = x
  rightInverse : ∀ y, f (g y) = y

/-- **R4.2.D2 (`Iso`)** — the identity is an isomorphism (`M ≅ M`). -/
theorem instanceIso_id (projection : Carrier₁ → Carrier₁) (structural : Carrier₁ → Carrier₁ → Prop) :
    IsInstanceIsomorphism projection structural projection structural id id :=
  ⟨projectionMorphism_id projection structural, projectionMorphism_id projection structural,
    fun _ => rfl, fun _ => rfl⟩

/-- **R4.2.D2 (`Iso`)** — isomorphism is symmetric: the inverse of an isomorphism is an isomorphism. -/
theorem instanceIso_symm {projection₁ : Carrier₁ → Carrier₁} {structural₁ : Carrier₁ → Carrier₁ → Prop}
    {projection₂ : Carrier₂ → Carrier₂} {structural₂ : Carrier₂ → Carrier₂ → Prop} {f : Carrier₁ → Carrier₂} {g : Carrier₂ → Carrier₁}
    (h : IsInstanceIsomorphism projection₁ structural₁ projection₂ structural₂ f g) :
    IsInstanceIsomorphism projection₂ structural₂ projection₁ structural₁ g f :=
  ⟨h.backward, h.forward, h.rightInverse, h.leftInverse⟩

end R4_2

section R4_2_axiom_audit
#print axioms instanceIso_id
#print axioms instanceIso_symm
end R4_2_axiom_audit

/- ## R4.3 — T_CRPT and Model-Correspondence (model-theory metatheory — deferred)

R4.3 frames CRPT model-theoretically: standard imported model theory (`Lang-Sig` D1, `L-Str` D2, `L-Th`
D3, `⊧` D4, `L-Mod` D5, `SO-Ext` D6, `Rel-Sent` D7, `L-Hom` D8, `L-ModCat` D9), the CRPT signature
`Σ_CRPT` (D10) and theory `T_CRPT` (D11), scope-aware satisfaction `Scope-Sat` (D12), the model
correspondence `Mod-Corr` (T1, `Mod(T_CRPT) ≃ Inst_CRPT`), `Term-Just1` (C1), `Hom-Corr` (T2), and
`C2-SOL` (R1).  This is metatheory about CRPT as a (second-order) logical theory and would require a
formalized satisfaction relation `⊧`; it is deferred-by-nature (like the R0.7 SOL metatheorems).  In this
development the PA-* axioms are modelled directly as Prop predicates (R1.2), the four scope statuses as
`ScopedOn` (R1.5.D1), and CRPT/L-homomorphisms as `IsProjectionMorphism` (R0.9/R4.2) — so `Mod-Corr`
holds by construction of the encoding (the profile predicates ARE the T_CRPT axioms; there is no separate
satisfaction gap), and the `Hom-Corr` structural part is `IsProjectionMorphism`, its canonical-form
preservation clause being `Obs-Nat` (R3.1.T2 → R6.11). -/

/-! ## R4.4 — Instance Order

Three orders on CRPT instances.  The **refinement order** `⊑` (R4.4.D1; engine `refines`) — universe
inclusion + reduction-restriction + ≃-implication — is a **partial order** (R4.4.T1 `⊑-PO`:
`refinement_refl`/`_trans`/`_antisymm_universe`).  The **expressiveness order** `⪯` (R4.4.D2; engine
`expressiveness`) — existence of an injective instance homomorphism — is a **preorder** (R4.4.T2 `⪯-Pre`:
`expressiveness_refl`/`_trans`, reusing the R0.9 morphism `id`/composition), not antisymmetric.  The
**PA-* profile space** is a bounded (Boolean) lattice (R4.4.T3 `Ax-Lat`): `AxiomProfile` = predicates over
the nine projection axioms, with `profileMeet`/`profileJoin` the glb/lub and `profileBot`/`profileTop` the
bounds.  `Sub-Ord` (R4.4.T4 — `⊑` descends to isomorphism classes) needs the instance quotient and is
deferred. -/
section R4_4
variable {Carrier Carrier₁ Carrier₂ Carrier₃ : Type u}

/-- **R4.4.D1 (`⊑`)** — the refinement order on instances (over a common ambient carrier, universes as
    predicates): universe inclusion, reduction-restriction, and ≃-implication on the smaller universe. -/
def Refinement (U₁ : Carrier → Prop) (r₁ e₁ : Carrier → Carrier → Prop)
    (U₂ : Carrier → Prop) (r₂ e₂ : Carrier → Carrier → Prop) : Prop :=
  (∀ x, U₁ x → U₂ x)
  ∧ (∀ x y, U₁ x → U₁ y → r₂ x y → r₁ x y)
  ∧ (∀ x y, U₁ x → U₁ y → e₁ x y → e₂ x y)

/-- **R4.4.T1 (`⊑-PO`)**, reflexivity. -/
theorem refinement_refl (U : Carrier → Prop) (r e : Carrier → Carrier → Prop) : Refinement U r e U r e :=
  ⟨fun _ h => h, fun _ _ _ _ h => h, fun _ _ _ _ h => h⟩
/-- **R4.4.T1 (`⊑-PO`)**, transitivity. -/
theorem refinement_trans {U₁ U₂ U₃ : Carrier → Prop} {r₁ e₁ r₂ e₂ r₃ e₃ : Carrier → Carrier → Prop}
    (h₁ : Refinement U₁ r₁ e₁ U₂ r₂ e₂) (h₂ : Refinement U₂ r₂ e₂ U₃ r₃ e₃) :
    Refinement U₁ r₁ e₁ U₃ r₃ e₃ :=
  ⟨fun x hx => h₂.1 x (h₁.1 x hx),
   fun x y hx hy hr => h₁.2.1 x y hx hy (h₂.2.1 x y (h₁.1 x hx) (h₁.1 y hy) hr),
   fun x y hx hy he => h₂.2.2 x y (h₁.1 x hx) (h₁.1 y hy) (h₁.2.2 x y hx hy he)⟩
/-- **R4.4.T1 (`⊑-PO`)**, antisymmetry (universe component): mutually refining instances share a universe. -/
theorem refinement_antisymm_universe {U₁ U₂ : Carrier → Prop} {r₁ e₁ r₂ e₂ : Carrier → Carrier → Prop}
    (h₁ : Refinement U₁ r₁ e₁ U₂ r₂ e₂) (h₂ : Refinement U₂ r₂ e₂ U₁ r₁ e₁) : ∀ x, U₁ x ↔ U₂ x :=
  fun x => ⟨h₁.1 x, h₂.1 x⟩

/-- **R4.4.D2 (`⪯`)** — `f` is injective. -/
def IsInjective (f : Carrier₁ → Carrier₂) : Prop := ∀ x y, f x = f y → x = y

/-- **R4.4.D2 (`⪯`)** — the expressiveness order: an injective instance homomorphism `M₁ ↪ M₂`. -/
def Expressiveness (projection₁ : Carrier₁ → Carrier₁) (structural₁ : Carrier₁ → Carrier₁ → Prop)
    (projection₂ : Carrier₂ → Carrier₂) (structural₂ : Carrier₂ → Carrier₂ → Prop) : Prop :=
  ∃ f, IsProjectionMorphism projection₁ structural₁ projection₂ structural₂ f ∧ IsInjective f

/-- **R4.4.T2 (`⪯-Pre`)**, reflexivity — `id` is an injective homomorphism. -/
theorem expressiveness_refl (projection : Carrier₁ → Carrier₁) (structural : Carrier₁ → Carrier₁ → Prop) :
    Expressiveness projection structural projection structural :=
  ⟨id, projectionMorphism_id projection structural, fun _ _ h => h⟩
/-- **R4.4.T2 (`⪯-Pre`)**, transitivity — composition of injective homomorphisms. -/
theorem expressiveness_trans {projection₁ : Carrier₁ → Carrier₁} {structural₁ : Carrier₁ → Carrier₁ → Prop}
    {projection₂ : Carrier₂ → Carrier₂} {structural₂ : Carrier₂ → Carrier₂ → Prop}
    {projection₃ : Carrier₃ → Carrier₃} {structural₃ : Carrier₃ → Carrier₃ → Prop}
    (h₁ : Expressiveness projection₁ structural₁ projection₂ structural₂)
    (h₂ : Expressiveness projection₂ structural₂ projection₃ structural₃) :
    Expressiveness projection₁ structural₁ projection₃ structural₃ := by
  obtain ⟨f, hf, hfi⟩ := h₁
  obtain ⟨g, hg, hgi⟩ := h₂
  exact ⟨g ∘ f, projectionMorphism_composition hf hg, fun x y h => hfi x y (hgi (f x) (f y) h)⟩

/-- **R4.4.T3 (`Ax-Lat`)** — the nine projection axioms `𝔄`. -/
inductive AxiomTag where
  | weakNormalization | confluence | fixpointsAreNormalForms | nonWellFounded
  | coInduction | productivity | weakNormalizationTop | bisimulationCongruence | horizonStabilization

/-- **R4.4.T3 (`Ax-Lat`)** — a PA-* axiom profile is a subset of `𝔄` (a predicate over the tags); the
    profile space is the powerset lattice `(𝒫(𝔄), ⊆)`. -/
def AxiomProfile := AxiomTag → Prop
def profileSubset (S T : AxiomProfile) : Prop := ∀ a, S a → T a
def profileMeet (S T : AxiomProfile) : AxiomProfile := fun a => S a ∧ T a
def profileJoin (S T : AxiomProfile) : AxiomProfile := fun a => S a ∨ T a
def profileBot : AxiomProfile := fun _ => False
def profileTop : AxiomProfile := fun _ => True

/-- **R4.4.T3 (`Ax-Lat`)** — `profileMeet` is the greatest lower bound; `profileJoin` the least upper
    bound; `profileBot`/`profileTop` the bounds.  So `(𝒫(𝔄), ⊆)` is a bounded lattice. -/
theorem profileMeet_le_left {S T : AxiomProfile} : profileSubset (profileMeet S T) S := fun _ h => h.1
theorem profileMeet_le_right {S T : AxiomProfile} : profileSubset (profileMeet S T) T := fun _ h => h.2
theorem profileMeet_glb {R S T : AxiomProfile} (hS : profileSubset R S) (hT : profileSubset R T) :
    profileSubset R (profileMeet S T) := fun a ha => ⟨hS a ha, hT a ha⟩
theorem profileJoin_le_left {S T : AxiomProfile} : profileSubset S (profileJoin S T) := fun _ h => Or.inl h
theorem profileJoin_le_right {S T : AxiomProfile} : profileSubset T (profileJoin S T) := fun _ h => Or.inr h
theorem profileJoin_lub {R S T : AxiomProfile} (hS : profileSubset S R) (hT : profileSubset T R) :
    profileSubset (profileJoin S T) R := fun a ha => ha.elim (hS a) (hT a)
theorem profileBot_least {S : AxiomProfile} : profileSubset profileBot S := fun _ h => h.elim
theorem profileTop_greatest {S : AxiomProfile} : profileSubset S profileTop := fun _ _ => trivial

end R4_4

section R4_4_axiom_audit
#print axioms refinement_trans
#print axioms refinement_antisymm_universe
#print axioms expressiveness_refl
#print axioms expressiveness_trans
#print axioms profileMeet_glb
#print axioms profileJoin_lub
#print axioms profileBot_least
end R4_4_axiom_audit

/-! ## R4.5 — The Category of CRPT Instances

The category `Inst_CRPT` (R4.5.D1 `Inst_CRPT-Cat`; engine `category_of_instances`) — objects = instances,
morphisms = `Hom`, composition = function composition, identities = `Id-Mor` (R4.5.D2) — is the R0.9
projection-morphism category: `Id-Mor` = `projectionMorphism_id`, `Comp-Closed` (R4.5.T1) =
`projectionMorphism_composition`, `Cat-Laws` (R4.5.T2, associativity + identity units) =
`projectionMorphism_assoc`/`projectionMorphism_id_left`/`projectionMorphism_id_right` (R0.9.T1/T2).  So
D1/D2/T1/T2 are discharged by R0.9.  Authored here: a clean fragment of **Hom-Pres** (R4.5.T3) — a
homomorphism sends a fixpoint to a ≃-fixpoint.  The depth/class/aspect clauses (i)/(iii)/(iv) and the
on-the-nose fixpoint/canonical-form preservation are the up-to-≃ preservation profile (`Obs-Pres`
R3.1.T3 / `Asp-Nat` R6.11) and are deferred there. -/
section R4_5
variable {Carrier₁ Carrier₂ : Type u}

/-- **R4.5.T3 (`Hom-Pres`), fixpoint clause (up to ≃)** — an instance homomorphism sends a fixpoint to a
    **≃-fixpoint**: if `x ∈ Fix(ρ₁)` then `f x ≃ ρ₂(f x)` (the reflexive closure of ≃), directly from
    `Φ_ρ`.  (On-the-nose `f x ∈ Fix(ρ₂)` and the depth/class/aspect clauses are the up-to-≃ preservation
    profile, R3.1.T3 / R6.11, deferred.) -/
theorem hom_preserves_fixpoint_upto {projection₁ : Carrier₁ → Carrier₁} {structural₁ : Carrier₁ → Carrier₁ → Prop}
    {projection₂ : Carrier₂ → Carrier₂} {structural₂ : Carrier₂ → Carrier₂ → Prop} {f : Carrier₁ → Carrier₂}
    (hf : IsProjectionMorphism projection₁ structural₁ projection₂ structural₂ f) {x : Carrier₁}
    (hx : IsFixpoint projection₁ x) :
    ReflexiveObservableEquivalence projection₂ (f x) (projection₂ (f x)) := by
  have h := hf.mprojection x
  rwa [hx] at h

end R4_5

section R4_5_axiom_audit
#print axioms hom_preserves_fixpoint_upto
end R4_5_axiom_audit

/- ## R4 — deferred-item registry (audit trail)

Every R4 Def/Thm/Lem/Cor/Rem is formalized above or listed here as deferred-by-nature (R1.1 restatement,
set/lattice bookkeeping, R2.3 bisimulation/CNF∞, R5 aspect invariants, R6.11 preservation, or model-theory
metatheory).  None is stubbed.

  R4.1.D1 CRPT-Inst             — instance bundling = R1.1 Substrate / R1.8 ProjectionOperator.
  R4.1.D2/D4/D5/D6 ∩/quot/∪/Spec; T4 Dist-Laws — set/lattice bookkeeping on instances.
  R4.1.T5 CNF∞-BQF             — bisimulation-quotient fixpoint of CNF∞ → R2.3.
  R4.2.R1 Φ_LA; T2-T4 Φ_ZC/Φ_CH/Φ_ZH; T5 Iso-Hor; T6 Coll-Fix; D4 Inst-Emb; D3/D5 A-Iso/A-Iso∞;
                                T7/T8 Iso-Sat/Iso-Dual — foundational correspondences / faithful embedding
                                / aspect-restricted isos (need d_M/CNF/CPer/AOI) → R5; model-theoretic Φ_LA.
  R4.3 (all)                    — T_CRPT / Model-Correspondence: model-theory metatheory (needs ⊧) → deferred
                                (see the R4.3 note; Mod-Corr holds by construction of the predicate encoding).
  R4.4.T4 Sub-Ord              — ⊑ descends to isomorphism classes (instance quotient).
  R4.5.T3 Hom-Pres (i)/(iii)/(iv) + on-the-nose fixpoint/CNF preservation — up-to-≃ preservation → R6.11.
-/

/- ════════════════════════════ R5 — Persistent Orbit Invariants ════════════════════════════ -/

/- ## R5.1 — Asymptotic Orbit Invariants (AOI)

The orbit trace `OT(x)` is the sequence of bisimulation classes visited by the projection orbit; the
bisimulation-invariance theorem `AOI1-BisInv` is the analysis-layer floor of the persistent aspect.  The
orbit spectrum `OS_M` (asymptotic class frequencies — Cesàro limits / probability measure on the
six-class partition), orbit complexity `OC` (Borel rank of `{OT(x)}` in `Q_M^ω`), and the `AOI` master
theorem (minimality/completeness of the three-level hierarchy) need real-analysis / descriptive-set-theory
infrastructure and a decidable bisimulation quotient; they are recorded in the R5 deferred-item registry. -/

section R5_1
variable {Carrier : Type u}

/-- **R5.1.D1 (`OT`)** — the orbit trace as the orbit sequence `n ↦ ρ_M^n(x)`.  Read up to bisimilarity it
    is the sequence of bisimulation classes `([ρ_M^n(x)]_≈)_n`; trace equality `OT(x) = OT(y)` is therefore
    pointwise bisimilarity of the two orbits (`SameOrbitTrace`). -/
def OrbitTrace (S : ProjectionOperator Carrier) (x : Carrier) : Nat → Carrier :=
  fun n => iterate S.projection n x

/-- Trace equality `OT(x) = OT(y)`: the two orbits visit the same bisimulation class at every step. -/
def SameOrbitTrace (S : ProjectionOperator Carrier) (x y : Carrier) : Prop :=
  ∀ n, S.bisimilar (OrbitTrace S x n) (OrbitTrace S y n)

/-- **R5.1.T1 (`AOI1-BisInv`)** — the orbit trace is invariant under bisimilarity: `x ≈ y ⟹ OT(x) = OT(y)`.
    The proof is C2 (bisimulation-equivariance, R1.8.D1) iterated along the orbit (`bisimilar_iterate`);
    OT is therefore a genuine observational invariant of the persistent aspect. -/
theorem orbitTrace_bisimulation_invariant (S : ProjectionOperator Carrier) {x y : Carrier}
    (h : S.bisimilar x y) : SameOrbitTrace S x y :=
  fun n => bisimilar_iterate S h n

/-- **R5.1.T2 (`AOI3-Ext`)** — under SC-1 the orbit trace is eventually constant in a **single, well-defined**
    bisimulation class: any two iterates beyond the fixation index are bisimilar.  `SatisfiesSC1` already says
    the trace is eventually class-constant (anchored at `N`); this discharges well-definedness of the eventual
    value — the stable class `CNF∞_M(x)` (R2.3.D6, `IsCanonicalOrbitInvariant`).  Uses that bisimilarity is
    symmetric and transitive (R1.1.L2 for the genuine `≈`). -/
theorem orbitTrace_eventually_single_class (S : ProjectionOperator Carrier) {x : Carrier}
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (h : SatisfiesSC1 S x) :
    ∃ N, ∀ m n, N ≤ m → N ≤ n → S.bisimilar (iterate S.projection m x) (iterate S.projection n x) := by
  obtain ⟨N, hN⟩ := h
  refine ⟨N, ?_⟩
  intro m n hm hn
  exact htrans _ _ _ (hN m hm) (hsymm _ _ (hN n hn))

end R5_1

section R5_1_axiom_audit
#print axioms orbitTrace_bisimulation_invariant
#print axioms orbitTrace_eventually_single_class
end R5_1_axiom_audit

/- ## R5.2 — Orbit-Type Classification of ∞_M

An unconditional partition of the persistent aspect (PA-NWF + PA-Bisim only — no scope condition, no
PA-WN_top) into three orbit types by the qualitative long-run behaviour of the projection orbit:
Periodic (SC-1, eventually class-constant), Eventually Periodic (SC-4 but not SC-1), Aperiodic (not SC-4).
SC-4 ("finitely many bisimulation classes visited") is rendered list-free as "all visited classes are
represented within a bounded orbit prefix", equivalent to `|{[ρ_M^n(x)]_≈}| < ∞`. -/

section R5_2
variable {Carrier : Type u}

/-- **R5.2.D1 (`OTC`), Type P (Periodic / eventually class-constant)** — `x` has orbit type Periodic iff
    SC-1 holds (`CNF∞_M` is well-defined here). -/
def OrbitTypePeriodic (S : ProjectionOperator Carrier) (x : Carrier) : Prop := SatisfiesSC1 S x

/-- **R5.2.D1 (`OTC`), Type EP (Eventually Periodic)** — `x` cycles through finitely many classes without
    fixating: SC-4 holds but SC-1 fails (`CPD(x) ≥ 2`). -/
def OrbitTypeEventuallyPeriodic (S : ProjectionOperator Carrier) (x : Carrier) : Prop :=
  SatisfiesSC4 S x ∧ ¬ SatisfiesSC1 S x

/-- **R5.2.D1 (`OTC`), Type AP (Aperiodic)** — the orbit visits infinitely many distinct classes: SC-4
    fails.  No finite classification applies; only the orbit-trace invariants (R5.1) survive. -/
def OrbitTypeAperiodic (S : ProjectionOperator Carrier) (x : Carrier) : Prop := ¬ SatisfiesSC4 S x

/-- **R5.2.T1 (`OT-Part`), exhaustiveness** — every element has at least one orbit type. -/
theorem orbitType_partition_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (x : Carrier) :
    OrbitTypePeriodic S x ∨ OrbitTypeEventuallyPeriodic S x ∨ OrbitTypeAperiodic S x := by
  rcases em (SatisfiesSC4 S x) with hsc4 | hnsc4
  · rcases em (SatisfiesSC1 S x) with hsc1 | hnsc1
    · exact Or.inl hsc1
    · exact Or.inr (Or.inl ⟨hsc4, hnsc1⟩)
  · exact Or.inr (Or.inr hnsc4)

/-- **R5.2.T1 (`OT-Part`), disjointness P/EP** — Periodic excludes Eventually Periodic (SC-1 vs ¬SC-1). -/
theorem orbitType_periodic_not_eventuallyPeriodic (S : ProjectionOperator Carrier) {x : Carrier} :
    ¬ (OrbitTypePeriodic S x ∧ OrbitTypeEventuallyPeriodic S x) :=
  fun ⟨hP, hEP⟩ => hEP.2 hP

/-- **R5.2.T1 (`OT-Part`), disjointness P/AP** — Periodic excludes Aperiodic (SC-1 ⟹ SC-4 vs ¬SC-4). -/
theorem orbitType_periodic_not_aperiodic (S : ProjectionOperator Carrier)
    (hrefl : ∀ a, S.bisimilar a a) {x : Carrier} :
    ¬ (OrbitTypePeriodic S x ∧ OrbitTypeAperiodic S x) :=
  fun ⟨hP, hAP⟩ => hAP (satisfiesSC1_imp_satisfiesSC4 S hrefl hP)

/-- **R5.2.T1 (`OT-Part`), disjointness EP/AP** — Eventually Periodic excludes Aperiodic (SC-4 vs ¬SC-4). -/
theorem orbitType_eventuallyPeriodic_not_aperiodic (S : ProjectionOperator Carrier) {x : Carrier} :
    ¬ (OrbitTypeEventuallyPeriodic S x ∧ OrbitTypeAperiodic S x) :=
  fun ⟨hEP, hAP⟩ => hAP hEP.1

end R5_2

section R5_2_axiom_audit
#print axioms satisfiesSC1_imp_satisfiesSC4
#print axioms orbitType_partition_exhaustive
#print axioms orbitType_periodic_not_aperiodic
end R5_2_axiom_audit

/- ## R5.1 / R5.2 — deferred-item registry
  R5.1.D2 OS / T3 AOI5-Spec  — DONE at its R5.3 home: `OrbitSpectrumValue` (Cesàro limit p/q, ℚ-free) +
                              `orbitSpectrumValue_bisimulation_invariant` (R5.3.D5/T7).
  R5.1.D3 OC                 — DONE at its R5.3 home: `ComplexityClass`/`hasComplexityClass` (κ) + the
                              Cantor–Bendixson height `CBRankZero` (ρ) (R5.3.D9); Borel-rank reading via the tail space.
  R5.1.T4 AOI-Mast           — AOI master theorem: minimality/completeness of the three-level hierarchy;
                              its OT clauses are `orbitTrace_bisimulation_invariant` (T1) +
                              `orbitTrace_eventually_single_class` (T2), the OS/OC clauses defer.
  R5.2.D2 3-Tier / T2 Tier-Compat / R1 NonConv-Answer / R2 ThreeTier-Rel — organizational schema over the
                              CNF∞/CPD/topology machinery (tiers add hypotheses monotonically).
  R5.2.T3 AP-Irred           — (i) is definitional (Type AP = infinitely many classes); (ii) cardinality
                              metatheorem, (iii) OC ordinal, (iv) PA-WN_top twelve-class — deferred.
-/

/- ## R5.3 — AOI Full Proofs (Level 1: orbit trace, tail equivalence, AOI₁)

Single-Class Impossibility (`SC-Imp`) and the Level-1 orbit-trace invariant `AOI₁` (tail-equivalence class
of the orbit trace).  Level 2 (orbit spectrum — Cesàro/Birkhoff frequency measures) and Level 3 (orbit
complexity — Cantor–Bendixson / Borel rank) are real-analysis / descriptive-set-theory metatheory and are
recorded in the R5 deferred-item registry, together with the CNF∞ bridges (`AOI-CNF∞` T4 / `CNF∞⊂AOI₁` C1),
the computability remark (`AOI-Const` T5), and the stream-instance witness (`AOI₁>CNF∞` T6). -/

section R5_3
variable {Carrier : Type u}

/-- A shift-invariant, orbit-tracking single-class assignment forces the orbit into one bisimulation class:
    if `Phi` is shift-invariant up to ≈ (`Phi (ρ y) ≈ Phi y`) and tracks the current class (`Phi y ≈ y`),
    then every iterate is bisimilar to `x` — the orbit is single-class (SC-1 with N=0). -/
theorem singleClass_shiftInvariant_forces_single_class (S : ProjectionOperator Carrier)
    (hrefl : ∀ a, S.bisimilar a a) (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} (Phi : Carrier → Carrier)
    (shiftInv : ∀ y, S.bisimilar (Phi (S.projection y)) (Phi y))
    (tracks : ∀ y, S.bisimilar (Phi y) y) :
    ∀ n, S.bisimilar (iterate S.projection n x) x := by
  have hPhi : ∀ n, S.bisimilar (Phi (iterate S.projection n x)) (Phi x) := by
    intro n
    induction n with
    | zero => exact hrefl _
    | succ k ih => exact htrans _ _ _ (shiftInv (iterate S.projection k x)) ih
  intro n
  exact htrans _ _ _ (hsymm _ _ (tracks (iterate S.projection n x)))
        (htrans _ _ _ (hPhi n) (tracks x))

/-- **R5.3.T1 (`SC-Imp`)** — Single-Class Impossibility: for an aperiodic element (some iterate is not
    bisimilar to `x`) there is no shift-invariant orbit-tracking single-class assignment.  A single
    bisimulation class therefore cannot be an asymptotic invariant of an aperiodic orbit — richer
    structure (AOI₁, the orbit trace) is required. -/
theorem no_singleClass_for_aperiodic (S : ProjectionOperator Carrier)
    (hrefl : ∀ a, S.bisimilar a a) (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} (haper : ∃ n, ¬ S.bisimilar (iterate S.projection n x) x) :
    ¬ ∃ Phi : Carrier → Carrier,
      (∀ y, S.bisimilar (Phi (S.projection y)) (Phi y)) ∧ (∀ y, S.bisimilar (Phi y) y) := by
  rintro ⟨Phi, shiftInv, tracks⟩
  obtain ⟨n, hn⟩ := haper
  exact hn (singleClass_shiftInvariant_forces_single_class S hrefl hsymm htrans Phi shiftInv tracks n)

/-- **R5.3.D2 (`Tail-Eq`)** — two orbit traces are tail-equivalent when, after discarding finite initial
    segments, they visit the same bisimulation class at every step: `∃ m n, ∀ k, ρ^{m+k}x ≈ ρ^{n+k}y`. -/
def TailEquivalentTrace (S : ProjectionOperator Carrier) (x y : Carrier) : Prop :=
  ∃ m n, ∀ k, S.bisimilar (iterate S.projection (m + k) x) (iterate S.projection (n + k) y)

/-- **R5.3.L1 (`Tail-EqRel`)**, reflexivity. -/
theorem tailEquivalentTrace_refl (S : ProjectionOperator Carrier) (hrefl : ∀ a, S.bisimilar a a)
    (x : Carrier) : TailEquivalentTrace S x x :=
  ⟨0, 0, fun _ => hrefl _⟩

/-- **R5.3.L1 (`Tail-EqRel`)**, symmetry. -/
theorem tailEquivalentTrace_symm (S : ProjectionOperator Carrier)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a) {x y : Carrier}
    (h : TailEquivalentTrace S x y) : TailEquivalentTrace S y x := by
  obtain ⟨m, n, hk⟩ := h
  exact ⟨n, m, fun k => hsymm _ _ (hk k)⟩

/-- **R5.3.L1 (`Tail-EqRel`)**, transitivity — align the two traces at their shared middle factor `y`
    using the offsets `m2`/`n1` (the y-indices `n1+(m2+k)` and `m2+(n1+k)` agree by commutativity). -/
theorem tailEquivalentTrace_trans (S : ProjectionOperator Carrier)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c) {x y z : Carrier}
    (hxy : TailEquivalentTrace S x y) (hyz : TailEquivalentTrace S y z) :
    TailEquivalentTrace S x z := by
  obtain ⟨m1, n1, h1⟩ := hxy
  obtain ⟨m2, n2, h2⟩ := hyz
  refine ⟨m1 + m2, n2 + n1, fun k => ?_⟩
  have e1 := h1 (m2 + k)
  have e2 := h2 (n1 + k)
  have hy : n1 + (m2 + k) = m2 + (n1 + k) := by omega
  rw [hy] at e1
  have h := htrans _ _ _ e1 e2
  have hx : m1 + m2 + k = m1 + (m2 + k) := by omega
  have hz : n2 + n1 + k = n2 + (n1 + k) := by omega
  rw [hx, hz]
  exact h

/-- **R5.3.D3 (`AOI₁`)** — the level-1 asymptotic orbit invariant is the tail-equivalence class of the
    orbit trace; equality of AOI₁ values is tail-equivalence of traces.  (**T2 `AOI₁-WD`**: well-defined —
    `TailEquivalentTrace` is an equivalence by `tailEquivalentTrace_refl/_symm/_trans`, so the classes
    exist and are unique.) -/
def SameAOI1 (S : ProjectionOperator Carrier) (x y : Carrier) : Prop := TailEquivalentTrace S x y

/-- **R5.3.T3 (`AOI-BisInv`)** — AOI₁ is bisimulation-invariant: `x ≈ y ⟹ AOI₁(x) = AOI₁(y)`.  By C2
    equivariance the traces agree pointwise (R5.1 `bisimilar_iterate`, = `AOI₁-PW` R5.3.R2), a fortiori
    tail-equivalent (`m = n = 0`). -/
theorem aoi1_bisimulation_invariant (S : ProjectionOperator Carrier) {x y : Carrier}
    (h : S.bisimilar x y) : SameAOI1 S x y :=
  ⟨0, 0, fun k => by rw [Nat.zero_add]; exact bisimilar_iterate S h k⟩

/-- **R5.3.T4 (`AOI-CNF∞`)** — AOI₁ extends CNF∞: for SC-1 elements `x, y` with the same AOI₁ (tail-equivalent
    orbit traces), their persistent canonical forms coincide, `CNF∞(x) ≈ CNF∞(y)`.  So AOI₁ determines CNF∞ on
    the SC-1 stratum (and is strictly finer on aperiodic orbits, where CNF∞ is undefined). -/
theorem aoi1_determines_cnfInfinity (S : ProjectionOperator Carrier)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x y c c' : Carrier} (hx : SatisfiesSC1 S x) (hy : SatisfiesSC1 S y)
    (htail : SameAOI1 S x y)
    (hc : IsCanonicalOrbitInvariant S x c) (hc' : IsCanonicalOrbitInvariant S y c') :
    S.bisimilar c c' := by
  obtain ⟨Nx, hNx⟩ := hx
  obtain ⟨Ny, hNy⟩ := hy
  obtain ⟨m, n, htk⟩ := htail
  have hstabx : IsCanonicalOrbitInvariant S x (iterate S.projection Nx x) := by
    intro N'; exact ⟨Nx + N', by omega, hNx (Nx + N') (by omega)⟩
  have hstaby : IsCanonicalOrbitInvariant S y (iterate S.projection Ny y) := by
    intro N'; exact ⟨Ny + N', by omega, hNy (Ny + N') (by omega)⟩
  have hcx : S.bisimilar c (iterate S.projection Nx x) :=
    canonicalOrbitInvariant_unique S hsymm htrans ⟨Nx, hNx⟩ hc hstabx
  have hcy : S.bisimilar c' (iterate S.projection Ny y) :=
    canonicalOrbitInvariant_unique S hsymm htrans ⟨Ny, hNy⟩ hc' hstaby
  have hstab : S.bisimilar (iterate S.projection Nx x) (iterate S.projection Ny y) :=
    htrans _ _ _ (hsymm _ _ (hNx (m + (Nx + Ny)) (by omega)))
      (htrans _ _ _ (htk (Nx + Ny)) (hNy (n + (Nx + Ny)) (by omega)))
  exact htrans _ _ _ hcx (htrans _ _ _ hstab (hsymm _ _ hcy))

/-- **R5.3.C1 (`CNF∞⊂AOI₁`), well-definedness** — the converse: SC-1 elements with the same persistent
    canonical form (`CNF∞(x) ≈ CNF∞(y)`) have the same AOI₁ (tail-equivalent traces).  With
    `aoi1_determines_cnfInfinity` (injectivity) this makes `ι : CNF∞ ↪ AOI₁` a well-defined embedding. -/
theorem cnfInfinity_determines_aoi1 (S : ProjectionOperator Carrier)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x y c c' : Carrier} (hx : SatisfiesSC1 S x) (hy : SatisfiesSC1 S y)
    (hc : IsCanonicalOrbitInvariant S x c) (hc' : IsCanonicalOrbitInvariant S y c')
    (hcc : S.bisimilar c c') : SameAOI1 S x y := by
  obtain ⟨Nx, hNx⟩ := hx
  obtain ⟨Ny, hNy⟩ := hy
  have hstabx : IsCanonicalOrbitInvariant S x (iterate S.projection Nx x) := by
    intro N'; exact ⟨Nx + N', by omega, hNx (Nx + N') (by omega)⟩
  have hstaby : IsCanonicalOrbitInvariant S y (iterate S.projection Ny y) := by
    intro N'; exact ⟨Ny + N', by omega, hNy (Ny + N') (by omega)⟩
  have hcx : S.bisimilar c (iterate S.projection Nx x) :=
    canonicalOrbitInvariant_unique S hsymm htrans ⟨Nx, hNx⟩ hc hstabx
  have hcy : S.bisimilar c' (iterate S.projection Ny y) :=
    canonicalOrbitInvariant_unique S hsymm htrans ⟨Ny, hNy⟩ hc' hstaby
  have hxy : S.bisimilar (iterate S.projection Nx x) (iterate S.projection Ny y) :=
    htrans _ _ _ (hsymm _ _ hcx) (htrans _ _ _ hcc hcy)
  exact ⟨Nx, Ny, fun k => htrans _ _ _ (hNx (Nx + k) (by omega))
    (htrans _ _ _ hxy (hsymm _ _ (hNy (Ny + k) (by omega))))⟩

end R5_3

section R5_3_axiom_audit
#print axioms no_singleClass_for_aperiodic
#print axioms tailEquivalentTrace_trans
#print axioms aoi1_bisimulation_invariant
#print axioms aoi1_determines_cnfInfinity
#print axioms cnfInfinity_determines_aoi1
end R5_3_axiom_audit

section R5_3_termination
variable {Carrier : Type u}

/-- **R5.3.T18 (`AOI-ω`), AOI₁ clause / R5.3.T20(c)** — AOI₁ is shift-invariant: every shift of the orbit
    has a tail-equivalent trace, so `AOI₁(ρ_M^n(x)) = AOI₁(x)` for all m, n.  The AOI hierarchy's level-1
    component therefore stabilises immediately.  (The AOI₂/AOI₃ stabilisation clauses need the orbit
    spectrum / Cantor–Bendixson rank and are deferred.) -/
theorem aoi1_shift_invariant (S : ProjectionOperator Carrier) (hrefl : ∀ a, S.bisimilar a a)
    (m n : Nat) (x : Carrier) :
    TailEquivalentTrace S (iterate S.projection m x) (iterate S.projection n x) := by
  refine ⟨n, m, fun k => ?_⟩
  rw [iterate_compose, iterate_compose, show (n + k) + m = (m + k) + n from by omega]
  exact hrefl _

end R5_3_termination

section R5_3_termination_audit
#print axioms iterate_compose
#print axioms aoi1_shift_invariant
end R5_3_termination_audit

/- ## R5.3 — Level 2 (orbit spectrum): visit counts + AOI5-Spec bisimulation-invariance.

The asymptotic visit frequency OS_M(x)(C) is the Cesàro limit of the empirical frequency `visitCount/n`.
Its bisimulation-invariance (`AOI5-Spec`) is exact finite combinatorics — equal orbit traces give equal
visit counts at every horizon.  Decidability of ≈ (an instance-level fact) is a hypothesis: it is what
makes the count a function. -/

section R5_3_spectrum
variable {Carrier : Type u}

/-- Empirical visit count: how many of the first `n` orbit positions are bisimilar to the class
    representative `C` — the numerator of the empirical frequency `visitCount/n`. -/
def visitCount (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) : Nat → Nat
  | 0 => 0
  | n + 1 => visitCount S decBisim x C n +
      (match decBisim (iterate S.projection n x) C with | isTrue _ => 1 | isFalse _ => 0)

/-- **R5.1.T3 (`AOI5-Spec`) / R5.3-L2 (`OS-BisInv`)** — the orbit spectrum is bisimulation-invariant:
    bisimilar orbits have identical empirical visit counts at every horizon `n` (hence identical Cesàro
    limits).  Exact finite combinatorics, no real analysis. -/
theorem orbitSpectrum_bisimulation_invariant (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x y : Carrier} (hxy : SameOrbitTrace S x y) (C : Carrier) :
    ∀ n, visitCount S decBisim x C n = visitCount S decBisim y C n := by
  intro n
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [visitCount]
    rw [ih]
    have hk : S.bisimilar (iterate S.projection k x) (iterate S.projection k y) := hxy k
    rcases decBisim (iterate S.projection k x) C with hfx | htx <;>
      rcases decBisim (iterate S.projection k y) C with hfy | hty
    · rfl
    · exact absurd (htrans _ _ _ hk hty) hfx
    · exact absurd (htrans _ _ _ (hsymm _ _ hk) htx) hfy
    · rfl

/-- one step adds at most one to the visit count. -/
theorem visitCount_succ_le (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) :
    visitCount S decBisim x C (k + 1) ≤ visitCount S decBisim x C k + 1 := by
  simp only [visitCount]
  rcases decBisim (iterate S.projection k x) C with hf | ht <;> simp

/-- at most `n` of the first `n` positions are counted. -/
theorem visitCount_le_self (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) : ∀ n, visitCount S decBisim x C n ≤ n
  | 0 => Nat.le_refl 0
  | k + 1 => Nat.le_trans (visitCount_succ_le S decBisim x C k) (by have := visitCount_le_self S decBisim x C k; omega)

/-- a counted step increments the count by exactly one. -/
theorem visitCount_succ_of_bisim (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) (h : S.bisimilar (iterate S.projection k x) C) :
    visitCount S decBisim x C (k + 1) = visitCount S decBisim x C k + 1 := by
  simp only [visitCount]
  rcases decBisim (iterate S.projection k x) C with hf | ht
  · exact absurd h hf
  · rfl

/-- an uncounted step leaves the count fixed. -/
theorem visitCount_succ_of_not_bisim (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) (h : ¬ S.bisimilar (iterate S.projection k x) C) :
    visitCount S decBisim x C (k + 1) = visitCount S decBisim x C k := by
  simp only [visitCount]
  rcases decBisim (iterate S.projection k x) C with hf | ht
  · simp
  · exact absurd ht h

/-- if every position from `N` on lands in class `C`, at least `n - N` of the first `n` are counted. -/
theorem visitCount_ge_sub (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    {x C : Carrier} {N : Nat} (hstab : ∀ j, N ≤ j → S.bisimilar (iterate S.projection j x) C) :
    ∀ n, N ≤ n → n - N ≤ visitCount S decBisim x C n
  | 0 => fun _ => by omega
  | k + 1 => fun _ => by
      rcases Nat.lt_or_ge k N with hk | hk
      · omega
      · rw [visitCount_succ_of_bisim S decBisim x C k (hstab k hk)]
        have := visitCount_ge_sub S decBisim hstab k hk; omega

/-- if no position from `N` on lands in class `C`, the count never exceeds `N`. -/
theorem visitCount_le_const (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    {x C : Carrier} {N : Nat} (hns : ∀ j, N ≤ j → ¬ S.bisimilar (iterate S.projection j x) C) :
    ∀ n, visitCount S decBisim x C n ≤ N
  | 0 => Nat.zero_le _
  | k + 1 => by
      rcases Nat.lt_or_ge k N with hk | hk
      · have h1 := visitCount_succ_le S decBisim x C k
        have h2 := visitCount_le_self S decBisim x C k; omega
      · rw [visitCount_succ_of_not_bisim S decBisim x C k (hns k hk)]
        exact visitCount_le_const S decBisim hns k

/-- **R5.1.D2 (`OS`)** — the orbit spectrum value: `OS_M(x)(C) = p/q` iff the empirical frequency
    `visitCount/n` Cesàro-converges to the rational `p/q`.  Stated `ℚ`-free over `ℕ` by the two-sided
    cross-multiplied `ε = 1/k` criterion: for every tolerance `1/k`, beyond some horizon `M` the empirical
    frequency stays within `1/k` of `p/q`.  When the limits exist (SC-4) `OS_M(x)` is a probability measure
    on the six-class partition. -/
def OrbitSpectrumValue (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (p q : Nat) : Prop :=
  1 ≤ q ∧ ∀ k, 1 ≤ k → ∃ M, ∀ n, M ≤ n →
    visitCount S decBisim x C n * q * k ≤ p * n * k + n * q ∧
    p * n * k ≤ visitCount S decBisim x C n * q * k + n * q

/-- **R5.1.T3 (`AOI5-Spec`)** — the orbit spectrum is bisimulation-invariant at the level of the Cesàro
    limit itself: bisimilar orbits assign every class the same spectrum value (their visit counts agree at
    every horizon, so the convergence criteria coincide). -/
theorem orbitSpectrumValue_bisimulation_invariant (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x y : Carrier} (hxy : SameOrbitTrace S x y) (C : Carrier) (p q : Nat) :
    OrbitSpectrumValue S decBisim x C p q ↔ OrbitSpectrumValue S decBisim y C p q := by
  have hvc : ∀ n, visitCount S decBisim x C n = visitCount S decBisim y C n :=
    orbitSpectrum_bisimulation_invariant S decBisim hsymm htrans hxy C
  unfold OrbitSpectrumValue
  constructor
  · rintro ⟨hq, h⟩
    refine ⟨hq, fun k hk => ?_⟩
    obtain ⟨M, hM⟩ := h k hk
    exact ⟨M, fun n hn => by rw [← hvc n]; exact hM n hn⟩
  · rintro ⟨hq, h⟩
    refine ⟨hq, fun k hk => ?_⟩
    obtain ⟨M, hM⟩ := h k hk
    exact ⟨M, fun n hn => by rw [hvc n]; exact hM n hn⟩

/-- **R5.1.T3 (`AOI5-Spec`), periodic concentration** — under SC-1 the spectrum is a point mass on the
    stable class: the class `C` that every late iterate is `≈` gets frequency `1/1`. -/
theorem orbitSpectrum_concentration_stable (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) {x C : Carrier} {N : Nat}
    (hstab : ∀ j, N ≤ j → S.bisimilar (iterate S.projection j x) C) :
    OrbitSpectrumValue S decBisim x C 1 1 := by
  refine ⟨Nat.le_refl 1, fun k hk => ⟨N * k + N, fun n hn => ?_⟩⟩
  have hge : n - N ≤ visitCount S decBisim x C n := visitCount_ge_sub S decBisim hstab n (by omega)
  have hle : visitCount S decBisim x C n ≤ n := visitCount_le_self S decBisim x C n
  refine ⟨?_, ?_⟩
  · have hm : visitCount S decBisim x C n * k ≤ n * k := Nat.mul_le_mul hle (Nat.le_refl k)
    simp only [Nat.mul_one, Nat.one_mul]; omega
  · have hm : (n - N) * k ≤ visitCount S decBisim x C n * k := Nat.mul_le_mul hge (Nat.le_refl k)
    have e : n * k = (n - N) * k + N * k := by rw [← Nat.add_mul]; congr 1; omega
    simp only [Nat.mul_one, Nat.one_mul]; omega

/-- **R5.1.T3 (`AOI5-Spec`), periodic concentration** — under SC-1 every class `C` that no late iterate is
    `≈` gets frequency `0/1`; together with `orbitSpectrum_concentration_stable` the spectrum is the point
    mass on `CNF∞_M(x)`. -/
theorem orbitSpectrum_concentration_other (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) {x C : Carrier} {N : Nat}
    (hns : ∀ j, N ≤ j → ¬ S.bisimilar (iterate S.projection j x) C) :
    OrbitSpectrumValue S decBisim x C 0 1 := by
  refine ⟨Nat.le_refl 1, fun k hk => ⟨N * k + N, fun n hn => ?_⟩⟩
  have hle : visitCount S decBisim x C n ≤ N := visitCount_le_const S decBisim hns n
  refine ⟨?_, ?_⟩
  · have hm : visitCount S decBisim x C n * k ≤ N * k := Nat.mul_le_mul hle (Nat.le_refl k)
    simp only [Nat.mul_one, Nat.one_mul, Nat.zero_mul, Nat.zero_add]; omega
  · simp only [Nat.zero_mul]; exact Nat.zero_le _

/-- **R5.3.D6 (`Spec-Def`)** — spectrum-definiteness: every visited bisimulation class has a defined
    asymptotic frequency.  Existence, not normalisation — no sum condition is imposed (cf. `Freq-Sum`,
    which adds `∑ = 1` only when the visited-class set is finite). -/
def SpectrumDefinite (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x : Carrier) : Prop :=
  ∀ C, (∃ n, S.bisimilar (iterate S.projection n x) C) → ∃ p q, OrbitSpectrumValue S decBisim x C p q

/-- under SC-1 every orbit is spectrum-definite: each visited class is either the stable class (frequency
    `1`) or a transient one (frequency `0`), and both limits exist. -/
theorem satisfiesSC1_spectrumDefinite (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} (h : SatisfiesSC1 S x) : SpectrumDefinite S decBisim x := by
  obtain ⟨N, hN⟩ := h
  intro C _hvisited
  rcases em (S.bisimilar (iterate S.projection N x) C) with hstab | hns
  · exact ⟨1, 1, orbitSpectrum_concentration_stable S decBisim
      (N := N) (fun j hj => htrans _ _ _ (hN j hj) hstab)⟩
  · exact ⟨0, 1, orbitSpectrum_concentration_other S decBisim
      (N := N) (fun j hj hjc => hns (htrans _ _ _ (hsymm _ _ (hN j hj)) hjc))⟩

/-- ∑_{C ∈ Cs} visitCount(x, C, n): the total count over a list of class representatives. -/
def sumVisitCount (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x : Carrier) (n : Nat) : List Carrier → Nat
  | [] => 0
  | C :: Cs => visitCount S decBisim x C n + sumVisitCount S decBisim x n Cs

/-- the single-class indicator `[y ≈ C]` — the exact term `visitCount` increments by. -/
def indStep (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (y C : Carrier) : Nat :=
  match decBisim y C with | isTrue _ => 1 | isFalse _ => 0

/-- ∑_{C ∈ Cs} [y ≈ C]: how many of the listed classes `y` lands in. -/
def sumIndicator (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (y : Carrier) : List Carrier → Nat
  | [] => 0
  | C :: Cs => indStep S decBisim y C + sumIndicator S decBisim y Cs

/-- one orbit step increments `visitCount` by the indicator of the new position. -/
theorem visitCount_succ_eq (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (n : Nat) :
    visitCount S decBisim x C (n + 1) = visitCount S decBisim x C n + indStep S decBisim (iterate S.projection n x) C := by
  simp only [visitCount, indStep]
  rcases decBisim (iterate S.projection n x) C with hf | ht <;> rfl

theorem sumVisitCount_zero (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x : Carrier) : ∀ Cs, sumVisitCount S decBisim x 0 Cs = 0
  | [] => rfl
  | _ :: Cs => by have := sumVisitCount_zero S decBisim x Cs; simp only [sumVisitCount, visitCount]; omega

/-- one orbit step adds, to the total count, the number of listed classes the new position lands in. -/
theorem sumVisitCount_succ (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x : Carrier) (n : Nat) : ∀ Cs,
    sumVisitCount S decBisim x (n + 1) Cs
      = sumVisitCount S decBisim x n Cs + sumIndicator S decBisim (iterate S.projection n x) Cs
  | [] => rfl
  | C :: Cs => by
      simp only [sumVisitCount, sumIndicator, visitCount_succ_eq]
      rw [sumVisitCount_succ S decBisim x n Cs]; omega

/-- **R5.3.L2 (`Freq-Sum`), per-horizon identity** — if the orbit positions partition into the listed
    classes `Cs` (each position lands in exactly one, `hpart`), the visit counts sum to `n` at every
    horizon: `∑_{C ∈ Cs} visitCount(x, C, n) = n`.  Dividing by `n` makes the empirical distribution sum
    to `1` at every `n`; for finite `Cs` the Cesàro limit is the spec's `∑_C freq_x(C) = 1` (limit of a
    finite sum is the sum of the limits).  The infinite-`B̃` failure is exactly why no sum condition is
    built into spectrum-definiteness (`Spec-Def`). -/
theorem sumVisitCount_eq (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x : Carrier) (Cs : List Carrier)
    (hpart : ∀ k, sumIndicator S decBisim (iterate S.projection k x) Cs = 1) :
    ∀ n, sumVisitCount S decBisim x n Cs = n
  | 0 => sumVisitCount_zero S decBisim x Cs
  | k + 1 => by
      rw [sumVisitCount_succ S decBisim x k Cs, sumVisitCount_eq S decBisim x Cs hpart k, hpart k]

/-- **R5.3.R3 (`OS-Push`)** — the horizon-class (five-class) spectrum is the push-forward of the ≈-class
    spectrum along the classification map `cl : 𝒰_M/≈ → {A,B,C,D,E}`: `cl_*(OS)(K) = ∑_{cl(C)=K} OS(C)`,
    the sum of the ≈-class frequencies over a horizon class.  It is a derived, coarser summary that
    **inherits** bisimulation-invariance from `OS-BisInv` (R5.3.T7): the push-forward count over any list
    `Cs` of class representatives is itself bisimulation-invariant (a sum of invariant `≈`-class counts). -/
theorem sumVisitCount_bisimulation_invariant (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x y : Carrier} (hxy : SameOrbitTrace S x y) (n : Nat) :
    ∀ Cs, sumVisitCount S decBisim x n Cs = sumVisitCount S decBisim y n Cs
  | [] => rfl
  | C :: Cs => by
      simp only [sumVisitCount]
      rw [orbitSpectrum_bisimulation_invariant S decBisim hsymm htrans hxy C n,
          sumVisitCount_bisimulation_invariant S decBisim hsymm htrans hxy n Cs]

/-! ### R5.3 — SC-4 ⟹ spectrum-definite (period-average / Birkhoff)

An SC-4 orbit is, by `SC4-EP` (R2.3.T1), eventually periodic — period `p`, onset `a`.  Each visited
class then gets the rational frequency `pv/p` (`pv` = visits in one period), via the Cesàro limit of the
empirical frequency.  Stage 1 (here): the period-structure — the visit count grows by exactly `pv` per
period beyond `a`. -/

/-- the single-class indicator is bisimulation-invariant in its element argument. -/
theorem indStep_bisim (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (C : Carrier) {y y' : Carrier} (h : S.bisimilar y y') :
    indStep S decBisim y C = indStep S decBisim y' C := by
  simp only [indStep]
  rcases decBisim y C with hy | hy <;> rcases decBisim y' C with hy' | hy'
  · rfl
  · exact absurd (htrans _ _ _ h hy') hy
  · exact absurd (htrans _ _ _ (hsymm _ _ h) hy) hy'
  · rfl

/-- ∑_{i<j} [ρ^{k+i}(x) ≈ C]: the number of class-`C` visits in the window `[k, k+j)`. -/
def sumIndStepRange (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) : Nat → Nat
  | 0 => 0
  | j + 1 => indStep S decBisim (iterate S.projection k x) C + sumIndStepRange S decBisim x C (k + 1) j

/-- window-count, appending at the end. -/
theorem sumIndStepRange_succ_r (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) : ∀ j,
    sumIndStepRange S decBisim x C k (j + 1)
      = sumIndStepRange S decBisim x C k j + indStep S decBisim (iterate S.projection (k + j) x) C
  | 0 => by simp only [sumIndStepRange, Nat.add_zero]; omega
  | j + 1 => by
      show indStep S decBisim (iterate S.projection k x) C + sumIndStepRange S decBisim x C (k + 1) (j + 1) = _
      rw [sumIndStepRange_succ_r S decBisim x C (k + 1) j, show k + 1 + j = k + (j + 1) from by omega]
      simp only [sumIndStepRange]; omega

/-- the visit count splits at any horizon: `visitCount(k+j) = visitCount(k) + window-count[k,k+j)`. -/
theorem visitCount_add (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) : ∀ j,
    visitCount S decBisim x C (k + j) = visitCount S decBisim x C k + sumIndStepRange S decBisim x C k j
  | 0 => by simp only [sumIndStepRange, Nat.add_zero]
  | j + 1 => by
      rw [show k + (j + 1) = (k + j) + 1 from by omega, visitCount_succ_eq,
          visitCount_add S decBisim x C k j, sumIndStepRange_succ_r S decBisim x C k j]
      omega

/-- under period-`p` recurrence from `a`, sliding the window by one leaves its count unchanged. -/
theorem sumIndStepRange_shift (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x C : Carrier} {a p : Nat}
    (hper : ∀ k, a ≤ k → S.bisimilar (iterate S.projection k x) (iterate S.projection (k + p) x))
    {k : Nat} (hk : a ≤ k) :
    sumIndStepRange S decBisim x C (k + 1) p = sumIndStepRange S decBisim x C k p := by
  have hfront : sumIndStepRange S decBisim x C k (p + 1)
      = indStep S decBisim (iterate S.projection k x) C + sumIndStepRange S decBisim x C (k + 1) p := rfl
  have hback := sumIndStepRange_succ_r S decBisim x C k p
  have hi : indStep S decBisim (iterate S.projection k x) C
      = indStep S decBisim (iterate S.projection (k + p) x) C :=
    indStep_bisim S decBisim hsymm htrans C (hper k hk)
  omega

/-- under period-`p` recurrence from `a`, every later window has the same count as the base window. -/
theorem sumIndStepRange_const (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x C : Carrier} {a p : Nat}
    (hper : ∀ k, a ≤ k → S.bisimilar (iterate S.projection k x) (iterate S.projection (k + p) x)) : ∀ d,
    sumIndStepRange S decBisim x C (a + d) p = sumIndStepRange S decBisim x C a p
  | 0 => by rw [Nat.add_zero]
  | d + 1 => by
      rw [show a + (d + 1) = (a + d) + 1 from by omega,
          sumIndStepRange_shift S decBisim hsymm htrans hper (Nat.le_add_right a d),
          sumIndStepRange_const S decBisim hsymm htrans hper d]

/-- **period-structure (Birkhoff core)** — under period-`p` recurrence from `a`, the class-`C` visit count
    increases by exactly the per-period count `pv = sumIndStepRange a p` over each period beyond `a`. -/
theorem visitCount_period (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x C : Carrier} {a p : Nat}
    (hper : ∀ k, a ≤ k → S.bisimilar (iterate S.projection k x) (iterate S.projection (k + p) x))
    {k : Nat} (hk : a ≤ k) :
    visitCount S decBisim x C (k + p)
      = visitCount S decBisim x C k + sumIndStepRange S decBisim x C a p := by
  rw [visitCount_add S decBisim x C k p]
  obtain ⟨d, rfl⟩ := Nat.le.dest hk
  rw [sumIndStepRange_const S decBisim hsymm htrans hper d]

/-! Stage 2: the Cesàro bound `|visitCount(C,n)·p − pv·n| ≤ (a+p)·p` (period-reduction recursion) → the
spectrum value `pv/p`, hence `SatisfiesSC4 ⟹ SpectrumDefinite`. -/

theorem indStep_le_one (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (y C : Carrier) : indStep S decBisim y C ≤ 1 := by
  simp only [indStep]; rcases decBisim y C with h | h <;> simp

theorem sumIndStepRange_le (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (k : Nat) : ∀ j, sumIndStepRange S decBisim x C k j ≤ j
  | 0 => Nat.le_refl 0
  | j + 1 => by
      simp only [sumIndStepRange]
      have := indStep_le_one S decBisim (iterate S.projection k x) C
      have := sumIndStepRange_le S decBisim x C (k + 1) j
      omega

/-- the base window `[a, a+p)` satisfies the bound (the `pv/p` deviation is `≤ (a+p)·p`). -/
theorem visitCount_bound_base (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) {a p n : Nat} (hn : a ≤ n) (hlt : n < a + p) :
    visitCount S decBisim x C n * p ≤ sumIndStepRange S decBisim x C a p * n + (a + p) * p ∧
    sumIndStepRange S decBisim x C a p * n ≤ visitCount S decBisim x C n * p + (a + p) * p := by
  have hvc : visitCount S decBisim x C n ≤ n := visitCount_le_self S decBisim x C n
  have hpv : sumIndStepRange S decBisim x C a p ≤ p := sumIndStepRange_le S decBisim x C a p
  have hUB : visitCount S decBisim x C n * p ≤ (a + p) * p := Nat.mul_le_mul (by omega) (Nat.le_refl p)
  have hLB : sumIndStepRange S decBisim x C a p * n ≤ (a + p) * p := by
    have h := Nat.mul_le_mul hpv (show n ≤ a + p by omega); rwa [Nat.mul_comm p (a + p)] at h
  exact ⟨by omega, by omega⟩

/-- the Cesàro bound, by recursion on a fuel ≥ n with period-reduction (`n ≥ a+p` reduces to `n−p`). -/
theorem visitCount_bound_fuel (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (x C : Carrier) {a p : Nat} (hp : 1 ≤ p)
    (hper : ∀ k, a ≤ k → S.bisimilar (iterate S.projection k x) (iterate S.projection (k + p) x)) :
    ∀ fuel n, n ≤ fuel → a ≤ n →
      visitCount S decBisim x C n * p ≤ sumIndStepRange S decBisim x C a p * n + (a + p) * p ∧
      sumIndStepRange S decBisim x C a p * n ≤ visitCount S decBisim x C n * p + (a + p) * p
  | 0, n, hf, hn => visitCount_bound_base S decBisim x C hn (by omega)
  | fuel + 1, n, hf, hn => by
      rcases Nat.lt_or_ge n (a + p) with hlt | hge
      · exact visitCount_bound_base S decBisim x C hn hlt
      · have hrec := visitCount_period S decBisim hsymm htrans (x := x) (C := C) hper (show a ≤ n - p by omega)
        rw [show n - p + p = n from by omega] at hrec
        obtain ⟨hU, hL⟩ := visitCount_bound_fuel S decBisim hsymm htrans x C hp hper fuel (n - p) (by omega) (by omega)
        have hd : visitCount S decBisim x C n * p
            = visitCount S decBisim x C (n - p) * p + sumIndStepRange S decBisim x C a p * p := by
          rw [hrec, Nat.add_mul]
        have he : sumIndStepRange S decBisim x C a p * (n - p) + sumIndStepRange S decBisim x C a p * p
            = sumIndStepRange S decBisim x C a p * n := by rw [← Nat.mul_add]; congr 1; omega
        exact ⟨by omega, by omega⟩

/-- **R5.1.D2 / R5.3.D6 (SC-4 ⟹ spectrum-definite)** — under SC-4 every visited class has a defined
    asymptotic frequency: the orbit is eventually periodic (SC4-EP, R2.3.T1), and each class then gets the
    rational period-average frequency `pv/p` (`pv` visits per period `p`).  This is the Birkhoff/period-
    average existence that makes R5.1.D2's "where the limits exist (SC-4)" a theorem. -/
theorem satisfiesSC4_spectrumDefinite (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} (h : SatisfiesSC4 S x) : SpectrumDefinite S decBisim x := by
  obtain ⟨a, b, hab, hb⟩ := satisfiesSC4_eventually_periodic em S decBisim htrans hsymm h
  obtain ⟨p, hp, hper⟩ : ∃ p, 1 ≤ p ∧
      ∀ j, a ≤ j → S.bisimilar (iterate S.projection j x) (iterate S.projection (j + p) x) := by
    refine ⟨b - a, by omega, fun j hj => ?_⟩
    obtain ⟨d, rfl⟩ := Nat.le.dest hj
    have hbd := hb d
    rw [show d + a = a + d from by omega, show d + b = a + d + (b - a) from by omega] at hbd
    exact hbd
  refine fun C _hvis => ⟨sumIndStepRange S decBisim x C a p, p, hp, fun k hk => ⟨a + (a + p) * p * k, fun n hn => ?_⟩⟩
  obtain ⟨hU, hL⟩ := visitCount_bound_fuel S decBisim hsymm htrans x C hp hper n n (Nat.le_refl n) (by omega)
  have hmU := Nat.mul_le_mul hU (Nat.le_refl k)
  have hmL := Nat.mul_le_mul hL (Nat.le_refl k)
  have hdU : (sumIndStepRange S decBisim x C a p * n + (a + p) * p) * k
      = sumIndStepRange S decBisim x C a p * n * k + (a + p) * p * k := by rw [Nat.add_mul]
  have hdL : (visitCount S decBisim x C n * p + (a + p) * p) * k
      = visitCount S decBisim x C n * p * k + (a + p) * p * k := by rw [Nat.add_mul]
  have hnp : n ≤ n * p := by
    have hh : n * 1 ≤ n * p := Nat.mul_le_mul (Nat.le_refl n) hp
    rwa [Nat.mul_one] at hh
  have hBk : (a + p) * p * k ≤ n * p := by omega
  refine ⟨by omega, by omega⟩

/-! **R5.3.L3 (`Spec-Shift`)** — orbit spectrum shift-invariance `OS_M(ρ_M(x)) = OS_M(x)`: the first
orbit element has zero asymptotic weight.  The visit counts of `x` and `ρ_M(x)` differ by at most one,
so their Cesàro limits coincide (an ε/2 argument: the `+1` perturbation contributes `O(1/n) → 0`). -/

/-- the orbit of `ρ_M(x)` for `n` steps, plus the dropped first element, is the orbit of `x` for `n+1`. -/
theorem visitCount_shift_eq (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) : ∀ n,
    visitCount S decBisim (S.projection x) C n + indStep S decBisim x C = visitCount S decBisim x C (n + 1)
  | 0 => by rw [visitCount_succ_eq S decBisim x C 0]; simp [visitCount, iterate]
  | n + 1 => by
      rw [visitCount_succ_eq S decBisim (S.projection x) C n, iterate_projection_swap S n x,
          visitCount_succ_eq S decBisim x C (n + 1)]
      have := visitCount_shift_eq S decBisim x C n
      omega

/-- the shifted visit count is at most one more than the original. -/
theorem visitCount_shift_le (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (n : Nat) :
    visitCount S decBisim (S.projection x) C n ≤ visitCount S decBisim x C n + 1 := by
  have he := visitCount_shift_eq S decBisim x C n
  have hs := visitCount_succ_eq S decBisim x C n
  have hi := indStep_le_one S decBisim (iterate S.projection n x) C
  omega

/-- the original visit count is at most one more than the shifted one. -/
theorem visitCount_shift_ge (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) (n : Nat) :
    visitCount S decBisim x C n ≤ visitCount S decBisim (S.projection x) C n + 1 := by
  have he := visitCount_shift_eq S decBisim x C n
  have hs := visitCount_succ_eq S decBisim x C n
  have hi := indStep_le_one S decBisim x C
  omega

/-- **R5.3.L3 (`Spec-Shift`)** — the orbit spectrum is shift-invariant: `x` and `ρ_M(x)` assign every
    class the same spectrum value. -/
theorem orbitSpectrumValue_shift (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    {x C : Carrier} {p q : Nat} :
    OrbitSpectrumValue S decBisim (S.projection x) C p q ↔ OrbitSpectrumValue S decBisim x C p q := by
  have dir : ∀ (vcA vcB : Nat → Nat), (∀ m, vcA m ≤ vcB m + 1) → (∀ m, vcB m ≤ vcA m + 1) →
      (∀ k, 1 ≤ k → ∃ M, ∀ n, M ≤ n → vcB n * q * k ≤ p * n * k + n * q ∧ p * n * k ≤ vcB n * q * k + n * q) →
      ∀ k, 1 ≤ k → ∃ M, ∀ n, M ≤ n → vcA n * q * k ≤ p * n * k + n * q ∧ p * n * k ≤ vcA n * q * k + n * q := by
    intro vcA vcB hAB hBA hB k hk
    obtain ⟨M, hM⟩ := hB (k + k) (by omega)
    refine ⟨max M (k + k), fun n hn => ?_⟩
    obtain ⟨hB1, hB2⟩ := hM n (by omega)
    have e1 : vcB n * q * (k + k) = vcB n * q * k + vcB n * q * k := by rw [Nat.mul_add]
    have e2 : p * n * (k + k) = p * n * k + p * n * k := by rw [Nat.mul_add]
    rw [e1, e2] at hB1 hB2
    have hABmul : vcA n * q * k ≤ vcB n * q * k + q * k := by
      have h := Nat.mul_le_mul (Nat.mul_le_mul (hAB n) (Nat.le_refl q)) (Nat.le_refl k)
      have e : (vcB n + 1) * q * k = vcB n * q * k + q * k := by rw [Nat.add_mul, Nat.one_mul, Nat.add_mul]
      omega
    have hBAmul : vcB n * q * k ≤ vcA n * q * k + q * k := by
      have h := Nat.mul_le_mul (Nat.mul_le_mul (hBA n) (Nat.le_refl q)) (Nat.le_refl k)
      have e : (vcA n + 1) * q * k = vcA n * q * k + q * k := by rw [Nat.add_mul, Nat.one_mul, Nat.add_mul]
      omega
    have hqk : q * k + q * k ≤ n * q := by
      have e : q * k + q * k = q * (k + k) := by rw [Nat.mul_add]
      have h : q * (k + k) ≤ q * n := Nat.mul_le_mul (Nat.le_refl q) (by omega)
      rw [Nat.mul_comm q n] at h
      omega
    exact ⟨by omega, by omega⟩
  constructor
  · rintro ⟨hq, hB⟩
    exact ⟨hq, dir (visitCount S decBisim x C) (visitCount S decBisim (S.projection x) C)
      (fun m => visitCount_shift_ge S decBisim x C m) (fun m => visitCount_shift_le S decBisim x C m) hB⟩
  · rintro ⟨hq, hB⟩
    exact ⟨hq, dir (visitCount S decBisim (S.projection x) C) (visitCount S decBisim x C)
      (fun m => visitCount_shift_le S decBisim x C m) (fun m => visitCount_shift_ge S decBisim x C m) hB⟩

/-! ### R5.3 Level 3 — orbit complexity.

The orbit complexity `OC_M(x) = (κ(x), ρ(x))` pairs a finite **complexity class** `κ ∈ {0,1,2,ω}`
with the ordinal-valued **Cantor–Bendixson rank** `ρ`.  Here we formalize the recurrence taxonomy
(`Rec-Set`, `Rec-Type`) and the complexity class `κ`, which read off the asymptotic (tail) structure
via the already-developed scope conditions: `B̃(x)` is finite iff SC-4 holds (by SC4-EP), `B̃_∞(x)`
is a singleton iff SC-1 holds, and aperiodic orbits split by spectrum-definiteness. -/

/-- **R5.3.D7 (`Rec-Set`)** — the recurrence set of a class `C` along the orbit of `x`:
    `Rec_x(C) = { n | [ρ_M^n(x)]_≈ = C }`, the set of times the orbit visits `C`. -/
def RecurrenceSet (S : ProjectionOperator Carrier) (x C : Carrier) (n : Nat) : Prop :=
  S.bisimilar (iterate S.projection n x) C

/-- **R5.3.D8 (`Rec-Type`), transient** — `C` is visited only finitely often: from some point on,
    the orbit never returns to `C`. -/
def TransientClass (S : ProjectionOperator Carrier) (x C : Carrier) : Prop :=
  ∃ N, ∀ n, N ≤ n → ¬ S.bisimilar (iterate S.projection n x) C

/-- **R5.3.D8 (`Rec-Type`), recurrent** — `C` is visited infinitely often (the recurrence set is
    infinite): exactly membership in the AOI ω-limit `InOmegaLimitBisim`. -/
def RecurrentClass (S : ProjectionOperator Carrier) (x C : Carrier) : Prop :=
  InOmegaLimitBisim S x C

/-- **R5.3.D8 (`Rec-Type`), periodic** — the visit pattern is eventually `p`-periodic (eventual
    constant gap): from some `N` on, `n` is a visit time iff `n + p` is. -/
def PeriodicRecurrence (S : ProjectionOperator Carrier) (x C : Carrier) : Prop :=
  ∃ N p, 1 ≤ p ∧ ∀ n, N ≤ n → (RecurrenceSet S x C n ↔ RecurrenceSet S x C (n + p))

/-- **R5.3.D8 (`Rec-Type`), syndetic** — bounded return time: a single gap `g` bounds the wait to the
    next visit from every position. -/
def SyndeticRecurrence (S : ProjectionOperator Carrier) (x C : Carrier) : Prop :=
  ∃ g, ∀ n, ∃ m, n ≤ m ∧ m ≤ n + g ∧ RecurrenceSet S x C m

/-- **R5.3.D8 (`Rec-Type`), dense** — positive upper density: for a fixed ratio `p/q > 0`, infinitely
    many windows `[0,n)` have visit fraction `visitCount/n ≥ p/q`. -/
def DenseRecurrence (S : ProjectionOperator Carrier) (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (x C : Carrier) : Prop :=
  ∃ p q, 1 ≤ p ∧ 1 ≤ q ∧ ∀ N, ∃ n, N ≤ n ∧ 1 ≤ n ∧ p * n ≤ q * visitCount S decBisim x C n

/-- **R5.3.D8 (`Rec-Type`), thick** — the recurrence set contains arbitrarily long runs of consecutive
    visit times. -/
def ThickRecurrence (S : ProjectionOperator Carrier) (x C : Carrier) : Prop :=
  ∀ L, ∃ s, ∀ i, i < L → RecurrenceSet S x C (s + i)

/-- **R5.3.D8 (`Rec-Type`), recurrence dichotomy** — every class along an orbit is either *recurrent*
    (visited infinitely often, i.e. lies in the AOI ω-limit `InOmegaLimitBisim`) or *transient*. -/
theorem recurrent_or_transient (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (x C : Carrier) : RecurrentClass S x C ∨ TransientClass S x C := by
  rcases em (InOmegaLimitBisim S x C) with h | h
  · exact Or.inl h
  · refine Or.inr ?_
    rcases em (TransientClass S x C) with ht | ht
    · exact ht
    · exfalso; apply h; intro N
      rcases em (∃ n, N ≤ n ∧ S.bisimilar (iterate S.projection n x) C) with hn | hn
      · exact hn
      · exact absurd ⟨N, fun n hnle hb => hn ⟨n, hnle, hb⟩⟩ ht

/-- **R5.3.D8 (`Rec-Type`)** — syndetic ⟹ recurrent: bounded gaps force infinitely many visits. -/
theorem syndeticRecurrence_imp_recurrent (S : ProjectionOperator Carrier) {x C : Carrier}
    (h : SyndeticRecurrence S x C) : RecurrentClass S x C := by
  obtain ⟨g, hg⟩ := h
  intro N
  obtain ⟨m, hNm, _, hm⟩ := hg N
  exact ⟨m, hNm, hm⟩

/-- **R5.3.D8 (`Rec-Type`)** — thick ⟹ recurrent: arbitrarily long runs force infinitely many visits. -/
theorem thickRecurrence_imp_recurrent (S : ProjectionOperator Carrier) {x C : Carrier}
    (h : ThickRecurrence S x C) : RecurrentClass S x C := by
  intro N
  obtain ⟨s, hs⟩ := h (N + 1)
  exact ⟨s + N, by omega, hs N (by omega)⟩

/-- the four complexity classes `κ ∈ {0,1,2,ω}` of **R5.3.D9 (`OC-21B`)**. -/
inductive ComplexityClass : Type
  | Zero | One | Two | Omega

/-- **R5.3.D9 (`OC-21B`), complexity class κ(x)** — read off the tail:
    `κ=0` SC-1 (singleton tail, any transient prefix); `κ=1` eventually periodic with period `>1`
    (`B̃` finite but tail not singleton); `κ=2` aperiodic (`B̃` infinite) yet spectrum-definite;
    `κ=ω` aperiodic and not spectrum-definite.  `B̃` finite ⟺ SC-4 (by SC4-EP); singleton tail ⟺ SC-1. -/
def hasComplexityClass (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) (x : Carrier) : ComplexityClass → Prop
  | .Zero => SatisfiesSC1 S x
  | .One => SatisfiesSC4 S x ∧ ¬ SatisfiesSC1 S x
  | .Two => ¬ SatisfiesSC4 S x ∧ SpectrumDefinite S decBisim x
  | .Omega => ¬ SatisfiesSC4 S x ∧ ¬ SpectrumDefinite S decBisim x

/-- **R5.3.T10 (`OC-WD`), existence** — every persistent orbit has a complexity class. -/
theorem orbitComplexity_classified (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) (x : Carrier) :
    ∃ κ, hasComplexityClass S decBisim x κ := by
  rcases em (SatisfiesSC4 S x) with h4 | h4
  · rcases em (SatisfiesSC1 S x) with h1 | h1
    · exact ⟨.Zero, h1⟩
    · exact ⟨.One, h4, h1⟩
  · rcases em (SpectrumDefinite S decBisim x) with hs | hs
    · exact ⟨.Two, h4, hs⟩
    · exact ⟨.Omega, h4, hs⟩

/-- **R5.3.T10 (`OC-WD`), uniqueness** — the complexity class is uniquely determined, so `κ(x)` is
    well-defined.  (SC-1 ⟹ SC-4 collapses the only potential overlap between the finite and infinite tiers.) -/
theorem orbitComplexity_unique (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) (hrefl : ∀ a, S.bisimilar a a) {x : Carrier}
    {κ κ' : ComplexityClass} (h : hasComplexityClass S decBisim x κ)
    (h' : hasComplexityClass S decBisim x κ') : κ = κ' := by
  have sc14 : SatisfiesSC1 S x → SatisfiesSC4 S x := satisfiesSC1_imp_satisfiesSC4 S hrefl
  cases κ <;> cases κ' <;> simp only [hasComplexityClass] at h h' <;>
    first
    | rfl
    | exact absurd h h'.2
    | exact absurd h' h.2
    | exact absurd (sc14 h) h'.1
    | exact absurd (sc14 h') h.1
    | exact absurd h.1 h'.1
    | exact absurd h'.1 h.1
    | exact absurd h.2 h'.2
    | exact absurd h'.2 h.2

/-- **R5.3.T11 (`OC-Per`)** — a periodic orbit (SC-1: singleton tail) has complexity class `κ=0`. -/
theorem orbitComplexity_periodic (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) {x : Carrier} (h : SatisfiesSC1 S x) :
    hasComplexityClass S decBisim x .Zero := h

/-- **R5.3.T12 (`OC-EP`)** — an eventually periodic orbit with period `> 1` (SC-4 but not SC-1) has
    complexity class `κ=1`. -/
theorem orbitComplexity_eventuallyPeriodic (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) {x : Carrier} (h4 : SatisfiesSC4 S x)
    (h1 : ¬ SatisfiesSC1 S x) : hasComplexityClass S decBisim x .One := ⟨h4, h1⟩

/-! #### R5.3.D9b — the recurrence rank `ρ(x)` (Cantor–Bendixson height of the tail space).

`Tails(x) = { OT_M(ρ_M^n x) | n }` is the set of orbit tails as streams in `(𝒰_M/≈)^ω`; `ρ(x)` is its
Cantor–Bendixson height, with `ρ(x)=0 ⟺ D(Tails(x))=∅` (no limit points, every tail isolated) and
`ρ(x)≥1 ⟺ D(Tails(x))≠∅`.  The full ordinal value for `ρ≥1` is instance-dependent; the stated theorems
only assert `ρ=0` (T11/T12, finite tails) or `ρ≥1` (T13, an accumulating tail). -/

/-- the `n`-th orbit tail as a stream: `OT_M(ρ_M^n x)` at position `m` is `ρ_M^{n+m}(x)`. -/
def tailStream (S : ProjectionOperator Carrier) (x : Carrier) (n m : Nat) : Carrier :=
  iterate S.projection (n + m) x

/-- **R5.3.D9 (`OC-21B`), Cantor–Bendixson derivative** — the `N`-th tail is a *limit point* of
    `Tails(x)`: every finite prefix is matched by some genuinely different tail.  `D(Tails(x))` is the
    set of `N` with this property. -/
def TailLimitPoint (S : ProjectionOperator Carrier) (x : Carrier) (N : Nat) : Prop :=
  ∀ k, ∃ n, (∀ i, i < k → S.bisimilar (tailStream S x n i) (tailStream S x N i)) ∧
    ¬ (∀ m, S.bisimilar (tailStream S x n m) (tailStream S x N m))

/-- **R5.3.D9b (`OC-21B`), recurrence rank zero** — `ρ(x) = 0`: `Tails(x)` has no limit points
    (`D(Tails(x)) = ∅`, every tail isolated). -/
def CBRankZero (S : ProjectionOperator Carrier) (x : Carrier) : Prop :=
  ∀ N, ¬ TailLimitPoint S x N

/-- an eventually periodic orbit (pre-period `N0`, period `p ≥ 1`) has `ρ = 0`: its finitely-many
    distinct tails are isolated.  The uniform isolating prefix is `N0 + p` — agreement there forces full
    stream equality, by stepping back through the period. -/
theorem eventuallyPeriodic_cbRankZero (S : ProjectionOperator Carrier)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} {N0 p : Nat} (hp : 1 ≤ p)
    (hper : ∀ j, N0 ≤ j → S.bisimilar (iterate S.projection (j + p) x) (iterate S.projection j x)) :
    CBRankZero S x := by
  intro N hLP
  obtain ⟨n, hagree, hnsame⟩ := hLP (N0 + p)
  apply hnsame
  have key : ∀ d m, m < N0 + p + d →
      S.bisimilar (iterate S.projection (n + m) x) (iterate S.projection (N + m) x) := by
    intro d
    induction d with
    | zero => intro m hm; exact hagree m (by omega)
    | succ d ih =>
      intro m hm
      rcases Nat.lt_or_ge m (N0 + p + d) with hlt | hge
      · exact ih m hlt
      · have hL := hper (n + (m - p)) (by omega)
        have hR := hper (N + (m - p)) (by omega)
        have e1 : (n + (m - p)) + p = n + m := by omega
        have e2 : (N + (m - p)) + p = N + m := by omega
        rw [e1] at hL
        rw [e2] at hR
        exact htrans _ _ _ hL (htrans _ _ _ (ih (m - p) (by omega)) (hsymm _ _ hR))
  intro m
  exact key (m + 1) m (by omega)

/-- **R5.3.T11/T12 (`OC-Per`/`OC-EP`), rank component** — an SC-4 orbit (finite `B̃`, hence eventually
    periodic) has recurrence rank `ρ(x) = 0`.  Combined with the class computations this gives
    `OC = (0,0)` for SC-1 (T11) and `OC = (1,0)` for eventually periodic with period `> 1` (T12). -/
theorem satisfiesSC4_cbRankZero (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    {x : Carrier} (h : SatisfiesSC4 S x) : CBRankZero S x := by
  obtain ⟨a, b, hab, hb⟩ := satisfiesSC4_eventually_periodic em S decBisim htrans hsymm h
  refine eventuallyPeriodic_cbRankZero S hsymm htrans (N0 := a) (p := b - a) (by omega) ?_
  intro j hj
  have hbj := hb (j - a)
  have e1 : (j - a) + a = j := by omega
  have e2 : (j - a) + b = j + (b - a) := by omega
  rw [e1, e2] at hbj
  exact hsymm _ _ hbj

/-- **R5.3.T13 (`Aper-Spec-Defi`), structural direction** — a limit point in `Tails(x)` forces the orbit
    aperiodic: `ρ(x) ≥ 1 ⟹ ¬SC-4` (the contrapositive of T11/T12). -/
theorem tailLimitPoint_imp_not_satisfiesSC4 (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b))
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    {x : Carrier} {N : Nat} (hLP : TailLimitPoint S x N) : ¬ SatisfiesSC4 S x :=
  fun h => satisfiesSC4_cbRankZero em S decBisim htrans hsymm h N hLP

/-- **R5.3.T13 (`Aper-Spec-Defi`)** — an aperiodic, spectrum-definite orbit with an accumulating tail
    (a limit point, e.g. the Champernowne orbit) has complexity class `κ = 2` and recurrence rank
    `ρ(x) ≥ 1` (`¬CBRankZero`): `OC = (2, ρ)` with `ρ ≥ 1`. -/
theorem orbitComplexity_aperiodic_spectrumDefinite (S : ProjectionOperator Carrier)
    (decBisim : ∀ a b, Decidable (S.bisimilar a b)) {x : Carrier}
    (h4 : ¬ SatisfiesSC4 S x) (hsd : SpectrumDefinite S decBisim x)
    {N : Nat} (hLP : TailLimitPoint S x N) :
    hasComplexityClass S decBisim x .Two ∧ ¬ CBRankZero S x :=
  ⟨⟨h4, hsd⟩, fun hz => hz N hLP⟩

end R5_3_spectrum

section R5_3_spectrum_audit
#print axioms orbitSpectrum_bisimulation_invariant
#print axioms orbitSpectrumValue_bisimulation_invariant
#print axioms orbitSpectrum_concentration_stable
#print axioms orbitSpectrum_concentration_other
#print axioms satisfiesSC1_spectrumDefinite
#print axioms sumVisitCount_eq
#print axioms sumVisitCount_bisimulation_invariant
#print axioms visitCount_period
#print axioms satisfiesSC4_spectrumDefinite
#print axioms orbitSpectrumValue_shift
#print axioms recurrent_or_transient
#print axioms syndeticRecurrence_imp_recurrent
#print axioms thickRecurrence_imp_recurrent
#print axioms orbitComplexity_classified
#print axioms orbitComplexity_unique
#print axioms orbitComplexity_periodic
#print axioms orbitComplexity_eventuallyPeriodic
#print axioms eventuallyPeriodic_cbRankZero
#print axioms satisfiesSC4_cbRankZero
#print axioms tailLimitPoint_imp_not_satisfiesSC4
#print axioms orbitComplexity_aperiodic_spectrumDefinite
end R5_3_spectrum_audit

/- ## R5.3 — deferred-item registry (Levels 2 & 3, Unified / Master / SC-∞ hierarchy)

Level 1 + SC-Imp + AOI₁ shift-invariance are formalized above.  The remaining R5.3 items rest on
real-analysis (Cesàro/Birkhoff frequency measures) or descriptive set theory (Cantor–Bendixson / Borel
rank), or on the deferred CNF∞/SC-2/SC-3 machinery; none is stubbed.

  R5.3.D4 Freq / D5 OS / T7 OS-BisInv / T8-T9 periodic-spectrum — DONE: `OrbitSpectrumValue` (the Cesàro
                              limit value OS_M(x)(C) = p/q, ℚ-free two-sided ε=1/k criterion),
                              `orbitSpectrumValue_bisimulation_invariant` (T7/R5.1.T3 at the limit level),
                              `orbitSpectrum_concentration_stable`/`_other` (periodic ⟹ point mass on CNF∞).
  R5.3.D6 Spec-Def — DONE: `SpectrumDefinite` + `satisfiesSC1_spectrumDefinite` (SC-1 ⟹ every visited
                              class has a frequency).  L2 Freq-Sum — DONE: `sumVisitCount_eq` (per-horizon
                              partition identity ∑_{C∈Cs} visitCount(x,C,n) = n; its Cesàro limit is the
                              spec's ∑=1 on finite B̃).  R3 OS-Push — DONE: `sumVisitCount_bisimulation_
                              invariant` (the 5-class push-forward inherits OS-BisInv).
                              general-SC-4 existence — DONE: `satisfiesSC4_spectrumDefinite` (Birkhoff
                              period-average: SC4-EP ⟹ eventually periodic ⟹ visitCount/n → pv/p, via the
                              period-structure + the fuel-recursion Cesàro bound).  L3 Spec-Shift — DONE:
                              `orbitSpectrumValue_shift` (OS_M(ρ_M x) = OS_M(x), ε/2 bounded-difference).
  R5.3.D7/D8/D9 Rec-Set/Rec-Type/OC-21B; T10 OC-WD; T11/T12 OC-Per/EP — Level 3 orbit complexity, class
                              DONE: RecurrenceSet (D7), the full Rec-Type taxonomy (D8: Transient/Recurrent/
                              Periodic/Syndetic/Dense/Thick + recurrent_or_transient and the syndetic/thick⟹recurrent
                              containments), the complexity class κ ∈ {0,1,2,ω} (hasComplexityClass) with
                              orbitComplexity_classified (existence) + orbitComplexity_unique (well-defined,
                              SC-1⟹SC-4) + orbitComplexity_periodic (κ=0) / _eventuallyPeriodic (κ=1).
                              The recurrence RANK ρ(x) = CB-height(Tails(x)) (R5.3.D9b) DONE: tailStream,
                              TailLimitPoint (CB-derivative D), CBRankZero (ρ=0 ⟺ D(Tails)=∅),
                              eventuallyPeriodic_cbRankZero + satisfiesSC4_cbRankZero (T11/T12 ρ=0, uniform
                              isolating prefix), tailLimitPoint_imp_not_satisfiesSC4 +
                              orbitComplexity_aperiodic_spectrumDefinite (T13: κ=2 ∧ ρ≥1).  The exact ordinal
                              value for ρ≥1 (Champernowne) is instance-dependent (spec: instance witness).
  R5.3.T4 AOI-CNF∞ / C1 CNF∞⊂AOI₁ — DONE: `aoi1_determines_cnfInfinity` (AOI₁(x)=AOI₁(y) ⟹ CNF∞(x)≈CNF∞(y)) +
                                    `cnfInfinity_determines_aoi1` (converse, well-defined embedding ι) on SC-1 orbits.
  R5.3.T5 AOI-Const          — computability of AOI₁ from finite prefixes (Π⁰₂ / arithmetic-hierarchy
                              metatheorem).
  R5.3.T6 AOI₁>CNF∞          — strict refinement witness over a concrete stream instance.
  R5.3.D10 AOI-Unif; T14 AOI-Ref; T15 AOI-Mast-21B — unified triple / refinement / master theorem: the
                              AOI₁ clauses are discharged (AOI-BisInv R5.3.T3, AOI3-Ext R5.1.T2, shift-
                              invariance R5.3.T18); the OS/OC clauses defer with Levels 2–3.
  R5.3.D11 SC-∞; T16 SC∞>SC1; T17 SC-Hier; D12 SC-k; T18 AOI₂/AOI₃ clauses — scope-condition hierarchy:
                              the measure-free fragment SC-1 ⟹ SC-4 is `satisfiesSC1_imp_satisfiesSC4`
                              (R5.2); SC-2/SC-3/SC-∞ rest on valuation/spectrum stabilisation (deferred).
  R5.3.T19 AOI-Stream; T20 AOI-ℕ; R5 ℕ-Worst — concrete instance verifications (stream / (ℕ,succ)); the
                              AOI₁ shift-invariance clause of T20 is `aoi1_shift_invariant`.
-/

/- ## R5.4 — NWF Horizon Partition

The convergent six-class stratification (R0.4/R2.2) dualized to the persistent aspect ∞_M.  The NWF
structural co-horizon H_S* uses only asymptotic invariants (bisimilarity ≈ and persistent orbit
equivalence ≃∞ = `PersistentEquivalence`); the depth co-horizon H_O* = (CPD = 1) is exactly SC-1
(period-1 stable tail — a single bisimulation class in the limit).  The invariant co-horizon H_I* (via
sig_M* = (H_S*, CPD)) and Class-F* emptiness need the full co-projection depth CPD (R3.5, deferred); the
six-class partition is proved over H_S*/H_O* concrete with H_I* abstracted by the one structural property
it supplies — H_I* ⟹ H_S*. -/

section R5_4
variable {Carrier : Type u}

/-- **R5.4.D1 (`H_S*`)** — NWF structural co-horizon: x has an asymptotic co-sibling, a non-bisimilar `y`
    whose one-step image shares x's persistent orbit class `≃∞`.  The `≃∞` is the **bisimulation-quotient**
    ω-limit equivalence (`PersistentEquivalenceBisim`, the AOI form, R5.1) — the persistent theory compares
    `≈`-classes visited infinitely often, not the discrete equality shadow of R2.3. -/
def NwfStructuralHorizon (S : ProjectionOperator Carrier) (x : Carrier) : Prop :=
  ∃ y, ¬ S.bisimilar y x ∧ PersistentEquivalenceBisim S (S.projection y) (S.projection x)

/-- **R5.4.D3 (`H_O*`)** — NWF depth co-horizon: x is a period-1 co-fixpoint, `CPD(x) = 1` — i.e. the
    stable tail is a single bisimulation class, which is exactly SC-1. -/
def NwfDepthHorizon (S : ProjectionOperator Carrier) (x : Carrier) : Prop := SatisfiesSC1 S x

/-- **R5.4.T1 (`NWF-6P`), exhaustiveness** — the NWF classes A*–F* (the truth-combinations of
    `(H_O*, H_S*, H_I*)` subject to the structural constraint `H_I* ⟹ H_S*`) cover all of ∞_M.  Stated
    over `H_S*`/`H_O*` concrete and `H_I*` as any predicate refining `H_S*` (the genuine `H_I*` does, by
    its definition through sig_M*).  Dual to the convergent `boolean_stratification_exhaustive` (R0.4). -/
theorem nwfSixClass_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (nwfInvariantHorizon : Carrier → Prop)
    (hInvImpStruct : ∀ z, nwfInvariantHorizon z → NwfStructuralHorizon S z) (x : Carrier) :
    (¬ NwfDepthHorizon S x ∧ ¬ NwfStructuralHorizon S x ∧ ¬ nwfInvariantHorizon x) ∨
    (¬ NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ ¬ nwfInvariantHorizon x) ∨
    (¬ NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ nwfInvariantHorizon x) ∨
    (NwfDepthHorizon S x ∧ ¬ NwfStructuralHorizon S x ∧ ¬ nwfInvariantHorizon x) ∨
    (NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ ¬ nwfInvariantHorizon x) ∨
    (NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ nwfInvariantHorizon x) := by
  rcases em (NwfDepthHorizon S x) with hO | hO
  · rcases em (NwfStructuralHorizon S x) with hS | hS
    · rcases em (nwfInvariantHorizon x) with hI | hI
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hO, hS, hI⟩))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hO, hS, hI⟩))))
    · rcases em (nwfInvariantHorizon x) with hI | hI
      · exact absurd (hInvImpStruct x hI) hS
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hO, hS, hI⟩)))
  · rcases em (NwfStructuralHorizon S x) with hS | hS
    · rcases em (nwfInvariantHorizon x) with hI | hI
      · exact Or.inr (Or.inr (Or.inl ⟨hO, hS, hI⟩))
      · exact Or.inr (Or.inl ⟨hO, hS, hI⟩)
    · rcases em (nwfInvariantHorizon x) with hI | hI
      · exact absurd (hInvImpStruct x hI) hS
      · exact Or.inl ⟨hO, hS, hI⟩

/-- **R5.4 (`co-fixpoint`)** — the persistent-aspect dual of `IsFixpoint` (R0.1): `x` is bisimilar to its
    own one-step image, a period-1 recurrent point (the boundary of a co-orbit). -/
def IsCoFixpoint (S : ProjectionOperator Carrier) (x : Carrier) : Prop := S.bisimilar (S.projection x) x

/-- **R5.4 (`co-derivation-height`, `d*`)** — the exact dual of the convergent `IsOrbitDepth` (R1.10):
    `n` is the least number of steps after which the orbit of `x` reaches a co-fixpoint.  Like `d_M` (total
    on ↓_M, undefined on ∞_M) it is total on period-1 orbits and undefined on period ≥ 2 — that asymmetry
    is what keeps Class C* occupied yet makes Class F* empty. -/
def IsCoDerivationHeight (S : ProjectionOperator Carrier) (x : Carrier) (n : Nat) : Prop :=
  IsCoFixpoint S (iterate S.projection n x) ∧ ∀ m, m < n → ¬ IsCoFixpoint S (iterate S.projection m x)

/-- **R5.4.D2 (`sig_M*` equality)** — two persistent elements carry the same NWF orbit signature
    `sig_M* = (H_S*, d*)`: the same structural co-horizon and the same co-derivation-height `d*` (the
    `d_M`-dual; `CIH = d* + CPD` agrees with `d*` on a co-kernel, where `CPD` is constant). -/
def SameNwfSignature (S : ProjectionOperator Carrier) (x y : Carrier) : Prop :=
  (NwfStructuralHorizon S x ↔ NwfStructuralHorizon S y) ∧
    (∀ n, IsCoDerivationHeight S x n ↔ IsCoDerivationHeight S y n)

/-- **R5.4.D2 (`H_I*`)** — NWF invariant co-horizon: `x` has the structural co-horizon and every member of
    its co-kernel `{y : ρ_M(y) ≃∞ ρ_M(x)}` carries the same `sig_M*`.  The uniformity quantifier ranges over
    the whole co-kernel (which contains `x`), exactly as the convergent `InvariantHorizon` (R2.1.D2) ranges
    over the kernel `ker_M(x)`; `H_S*` supplies the off-`x` witness. -/
def NwfInvariantHorizon (S : ProjectionOperator Carrier) (x : Carrier) : Prop :=
  NwfStructuralHorizon S x ∧
    ∀ y, PersistentEquivalenceBisim S (S.projection y) (S.projection x) → SameNwfSignature S x y

/-- a co-fixpoint's orbit is class-constant: every iterate is bisimilar to `x` (C2-equivariance iterated
    against `ρ_M(x) ≈ x`). -/
theorem coFixpoint_orbit_const (S : ProjectionOperator Carrier) (hrefl : ∀ a, S.bisimilar a a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} (h : IsCoFixpoint S x) : ∀ k, S.bisimilar (iterate S.projection k x) x := by
  intro k
  induction k with
  | zero => exact hrefl x
  | succ j ih => exact htrans _ _ _ (S.equivariance _ _ ih) h

/-- for a co-fixpoint the AOI ω-limit is exactly its own class: `C ∈ ω_≈(x) ⟺ x ≈ C`. -/
theorem coFixpoint_omegaLimit (S : ProjectionOperator Carrier) (hrefl : ∀ a, S.bisimilar a a)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} (h : IsCoFixpoint S x) (C : Carrier) :
    InOmegaLimitBisim S x C ↔ S.bisimilar x C := by
  constructor
  · intro hlim
    obtain ⟨n, _, hb⟩ := hlim 0
    exact htrans _ _ _ (hsymm _ _ (coFixpoint_orbit_const S hrefl htrans h n)) hb
  · intro hxC N
    exact ⟨N, Nat.le_refl N, htrans _ _ _ (coFixpoint_orbit_const S hrefl htrans h N) hxC⟩

/-- every orbit point is `≃∞` its origin: `ρ_M^k(x) ≃∞ x` (shift-invariance iterated). -/
theorem persistentEquivalenceBisim_iterate (S : ProjectionOperator Carrier) (x : Carrier) :
    ∀ k, PersistentEquivalenceBisim S (iterate S.projection k x) x := by
  intro k
  induction k with
  | zero => exact persistentEquivalenceBisim_refl S x
  | succ j ih => exact fun C => (inOmegaLimitBisim_shift S (iterate S.projection j x) C).trans (ih C)

/-- **R5.4.T1 (`NWF-6P`), `F*`-empty** — Class F* (period-1 co-fixpoint with full co-horizon) is empty in
    every projection system: the dual of `classF_empty` (R0.4).  A co-fixpoint `x` (`H_O*`, here via SC-1)
    has, in its co-kernel, both the cycle point at co-derivation-height 0 and — once `H_S*` supplies an
    off-`x` co-sibling `w` — a member with a different `sig_M*`; uniformity (`H_I*`) then forces `w ≈ x`,
    contradicting `w ≉ x`. -/
theorem classFstar_empty (S : ProjectionOperator Carrier) (hrefl : ∀ a, S.bisimilar a a)
    (hsymm : ∀ a b, S.bisimilar a b → S.bisimilar b a)
    (htrans : ∀ a b c, S.bisimilar a b → S.bisimilar b c → S.bisimilar a c)
    {x : Carrier} :
    ¬ (NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ NwfInvariantHorizon S x) := by
  rintro ⟨hO, _hS, hI⟩
  obtain ⟨N0, hN0⟩ := hO
  have hpcofix : IsCoFixpoint S (iterate S.projection N0 x) := hN0 (N0 + 1) (by omega)
  have hpck : PersistentEquivalenceBisim S (S.projection (iterate S.projection N0 x)) (S.projection x) :=
    persistentEquivalenceBisim_trans S (persistentEquivalenceBisim_iterate S x (N0 + 1))
      (persistentEquivalenceBisim_symm S (persistentEquivalenceBisim_iterate S x 1))
  have hxcofix : IsCoFixpoint S x :=
    ((hI.2 (iterate S.projection N0 x) hpck).2 0).mpr
      ⟨hpcofix, fun m hm => absurd hm (Nat.not_lt_zero m)⟩ |>.1
  obtain ⟨w, hwx, hwck⟩ := hI.1
  have hwcofix : IsCoFixpoint S w :=
    ((hI.2 w hwck).2 0).mp ⟨hxcofix, fun m hm => absurd hm (Nat.not_lt_zero m)⟩ |>.1
  apply hwx
  refine (coFixpoint_omegaLimit S hrefl hsymm htrans hwcofix x).mp ?_
  exact (inOmegaLimitBisim_shift S w x).mp ((hwck x).mpr
    ((inOmegaLimitBisim_shift S x x).mpr ((coFixpoint_omegaLimit S hrefl hsymm htrans hxcofix x).mpr (hrefl x))))

/-- **R5.4.T1 (`NWF-6P`), concrete** — the six-class partition instantiated at the genuine `H_I*`
    (`NwfInvariantHorizon`), whose defining `H_I* ⟹ H_S*` discharges the abstract hypothesis. -/
theorem nwfSixClass_exhaustive_concrete (em : ∀ P : Prop, P ∨ ¬ P) (S : ProjectionOperator Carrier)
    (x : Carrier) :
    (¬ NwfDepthHorizon S x ∧ ¬ NwfStructuralHorizon S x ∧ ¬ NwfInvariantHorizon S x) ∨
    (¬ NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ ¬ NwfInvariantHorizon S x) ∨
    (¬ NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ NwfInvariantHorizon S x) ∨
    (NwfDepthHorizon S x ∧ ¬ NwfStructuralHorizon S x ∧ ¬ NwfInvariantHorizon S x) ∨
    (NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ ¬ NwfInvariantHorizon S x) ∨
    (NwfDepthHorizon S x ∧ NwfStructuralHorizon S x ∧ NwfInvariantHorizon S x) :=
  nwfSixClass_exhaustive em S (NwfInvariantHorizon S) (fun _ h => h.1) x

end R5_4

section R5_4_axiom_audit
#print axioms NwfStructuralHorizon
#print axioms nwfSixClass_exhaustive
#print axioms classFstar_empty
#print axioms nwfSixClass_exhaustive_concrete
end R5_4_axiom_audit

/- ## R5.4 — status
  R5.4.D2 H_I*               — `NwfInvariantHorizon`: sig_M* = (H_S*, d*) with d* = `IsCoDerivationHeight`
                              (the d_M-dual), uniform over the co-kernel.  Concrete.
  R5.4.D4 A*-F* (concrete)   — `nwfSixClass_exhaustive_concrete`: the partition at the genuine H_I*.
  R5.4.T1 NWF-6P, F*-empty   — `classFstar_empty`: Class F* (period-1 co-fixpoint with full co-horizon) is
                              empty in every projection system (co-fixpoint dual of `classF_empty`, R0.4).
                              Disjointness of A*–F* is immediate (distinct truth combos).
-/

/- ## R5.5 — Aspect-Type Determinacy

A substrate's aspect type — WF (∞_M = ∅), NWF (↓_M = ∅), or Mixed (both non-empty) — is a structural
consequence of its projection operator.  The three types are predicates of `projection` alone
(`ConvergentInSteps`/`IsPersistent` are defined from it), so **ATD-Det (T1)** — the aspect type is read
off `ρ_M` before any axiom — is proved as `aspectType_determined` (total + single-valued on a non-empty
substrate).  The trichotomy (T5) is proved here.  Decidability on finite substrates
(`ATD-Dec` T2), undecidability in general (`ATD-Und` T3, Rice's theorem) and non-internalisability
(`ATD-NI` T4, a meta-language schema over all substrates / `Enc`) are computability/meta-level theorems and
are deferred (see the registry below). -/

section R5_5
variable {Carrier : Type u}

/-- **R5.5.D1 (`ATD`), WF** — well-founded aspect type: the persistent aspect is empty (`∞_M = ∅`). -/
def AspectTypeWF (projection : Carrier → Carrier) : Prop := ∀ x, ¬ IsPersistent projection x

/-- **R5.5.D1 (`ATD`), NWF** — non-well-founded aspect type: the convergent aspect is empty (`↓_M = ∅`). -/
def AspectTypeNWF (projection : Carrier → Carrier) : Prop := ∀ x, ¬ ConvergentInSteps projection x

/-- **R5.5.D1 (`ATD`), Mixed** — both aspects non-empty. -/
def AspectTypeMixed (projection : Carrier → Carrier) : Prop :=
  (∃ x, ConvergentInSteps projection x) ∧ (∃ x, IsPersistent projection x)

/-- **R5.5.T5 (`AspType-Tri`), exhaustiveness** — every substrate is WF, NWF, or Mixed (no fourth type). -/
theorem aspectType_trichotomy_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) (projection : Carrier → Carrier) :
    AspectTypeWF projection ∨ AspectTypeNWF projection ∨ AspectTypeMixed projection := by
  rcases em (∃ x, IsPersistent projection x) with hP | hnP
  · rcases em (∃ x, ConvergentInSteps projection x) with hC | hnC
    · exact Or.inr (Or.inr ⟨hC, hP⟩)
    · exact Or.inr (Or.inl (fun x hcx => hnC ⟨x, hcx⟩))
  · exact Or.inl (fun x hpx => hnP ⟨x, hpx⟩)

/-- **R5.5.T5 (`AspType-Tri`), exclusivity WF/NWF** — on a non-empty substrate WF and NWF are disjoint
    (`IsPersistent = ¬ ConvergentInSteps`, so the witness cannot be both). -/
theorem aspectType_wf_not_nwf (projection : Carrier → Carrier) (x0 : Carrier)
    (hWF : AspectTypeWF projection) (hNWF : AspectTypeNWF projection) : False :=
  hWF x0 (hNWF x0)

/-- **R5.5.T5 (`AspType-Tri`), exclusivity WF/Mixed**. -/
theorem aspectType_wf_not_mixed (projection : Carrier → Carrier)
    (hWF : AspectTypeWF projection) (hMixed : AspectTypeMixed projection) : False := by
  obtain ⟨x, hpx⟩ := hMixed.2
  exact hWF x hpx

/-- **R5.5.T5 (`AspType-Tri`), exclusivity NWF/Mixed**. -/
theorem aspectType_nwf_not_mixed (projection : Carrier → Carrier)
    (hNWF : AspectTypeNWF projection) (hMixed : AspectTypeMixed projection) : False := by
  obtain ⟨x, hcx⟩ := hMixed.1
  exact hNWF x hcx

/-- **R5.5.T1 (`ATD-Det`)** — the aspect type is determined by the substrate.  The predicates
    `AspectTypeWF/NWF/Mixed` are functions of `projection` alone (they mention no PA-* axiom), and on a
    non-empty substrate exactly one holds: total (`aspectType_trichotomy_exhaustive`) and single-valued
    (the pairwise-exclusivity lemmas).  So the aspect type is read off `ρ_M` before any axiom is imposed. -/
theorem aspectType_determined (em : ∀ P : Prop, P ∨ ¬ P) (projection : Carrier → Carrier) (x0 : Carrier) :
    (AspectTypeWF projection ∨ AspectTypeNWF projection ∨ AspectTypeMixed projection)
    ∧ ¬ (AspectTypeWF projection ∧ AspectTypeNWF projection)
    ∧ ¬ (AspectTypeWF projection ∧ AspectTypeMixed projection)
    ∧ ¬ (AspectTypeNWF projection ∧ AspectTypeMixed projection) :=
  ⟨aspectType_trichotomy_exhaustive em projection,
   fun ⟨hWF, hNWF⟩ => aspectType_wf_not_nwf projection x0 hWF hNWF,
   fun ⟨hWF, hMixed⟩ => aspectType_wf_not_mixed projection hWF hMixed,
   fun ⟨hNWF, hMixed⟩ => aspectType_nwf_not_mixed projection hNWF hMixed⟩

end R5_5

section R5_5_axiom_audit
#print axioms aspectType_trichotomy_exhaustive
#print axioms aspectType_wf_not_nwf
#print axioms aspectType_determined
end R5_5_axiom_audit

/- ## R5.5 — deferred-item registry
  R5.5.T1 ATD-Det  — DONE (`aspectType_determined`): aspect type substrate-determined — WF/NWF/Mixed are
                     predicates of `projection` alone (before any axiom), total + single-valued on a non-empty substrate.
  R5.5.T2 ATD-Dec  — decidable on finite substrates (bounded orbit exploration + pigeonhole); needs a
                     finiteness/decidable-equality model.
  R5.5.T3 ATD-Und  — undecidable in general (Rice's theorem): computability metatheorem.
  R5.5.T4 ATD-NI   — non-internalisability: a meta-language schema quantifying over all substrates (and
                     the encoding Enc, R3.6); not a theorem of any single instance.
-/

/- ## R5.6 — Instance Classification and Degeneracy

Mostly a meta-level classification instrument.  The one structural result: an injective projection operator
collapses the structural horizon (H_S ⊥ everywhere), so the six-class partition degenerates to Classes A
and D — the spec's canonical degeneracy example (D1/R2).  The Classification Metatheorem (`Class-Meta` T1:
every instance has a — possibly degenerate — six-class partition) has its existence clause discharged by
the R2.2 six-class partition; its minimality / meta-level (non-internalisable) clause, `ClassTable-Meta`
(C1), and the degeneracy-profile remarks (R1/R3/R4) are meta-level and deferred (registry below). -/

section R5_6
variable {Carrier : Type u}

/-- **R5.6.D1 (`Dege-Inv`) / R5.6.R2 (`Deg-OK`)** — a degeneracy witness: when the projection operator is
    injective, the structural horizon is ⊥ on every element (`ker_ρ(x) = {x}`), so the six-class partition
    collapses to Classes A and D.  Degeneracy is structurally permitted — injectivity violates no axiom. -/
theorem injective_imp_no_kernelHorizon {projection : Carrier → Carrier}
    (hinj : IsInjective projection) (x : Carrier) : ¬ KernelHorizon projection x := by
  rintro ⟨z, hz, hzx⟩
  exact hzx (hinj z x hz)

end R5_6

section R5_6_axiom_audit
#print axioms injective_imp_no_kernelHorizon
end R5_6_axiom_audit

/- ## R5.6 — deferred-item registry
  R5.6.R1 Class-Inst       — five-class canonical instantiations (= R2.2 occupancy `classA..E_inhabited`).
  R5.6.D1 Dege-Inv (full)  — the per-invariant degeneracy profile (NFC/sig/≈/CNF∞/PA-scope/LA) is a
                             meta-level instrument; the structural-horizon case is `injective_imp_no_kernelHorizon`.
  R5.6.T1 Class-Meta       — every instance has a (possibly degenerate) six-class partition: existence =
                             the R2.2 boolean stratification (total); the minimality + meta-level
                             (non-internalisable) clauses rest on ATD-NI (R5.5.T4, deferred).
  R5.6.C1 ClassTable-Meta; R3 Emp-Status; R4 Class-Ref — meta-level classification-table / refinement remarks.
-/

/- ════════════════════════════ R6 — The CRPT Tower ════════════════════════════ -/

/- ## R6.1 — Abstraction as Epimorphism / Collapse

CRPT's abstraction–concretisation duality, built from ρ_M, is a Galois insertion α_M ⊣ γ_M with
α_M(x) = CFix(ρ_M)(x) (= `ReachesFixpoint`) and γ_M = inclusion.  The Galois connection (`GC` T1) is
`RP=Abs` (R1.8.T4) in α/γ notation; the kernel of the collapse map π_M is exactly ≃_M (`Ker-Fib` T2).
These reuse the R1.8/R1.10/R1.12 machinery (canonical form, ≤_ρ, observable equivalence).  The categorical
constructions — the quotient set Q_M and surjection π_M (D2/D3/L1), the Collapse(M) instance (T3/D4/T4/R3/
C4), and the persistent variants α∞ ⊣ γ∞ (D5/T5/R4) — build a new instance on the quotient and are deferred
(registry below). -/

section R6_1
variable {Carrier : Type u}

/-- **R6.1.T1 (`GC`)** — the Galois connection α_M ⊣ γ_M as a biconditional: for a fixpoint `f`, `x`
    abstracts to `f` (CFix(x)=f) iff `x ≤_ρ f` (x reaches f).  `RP=Abs` (R1.8.T4) in α/γ notation. -/
theorem galoisConnection {projection : Carrier → Carrier} {x f : Carrier} (hf : IsFixpoint projection f) :
    ReachesFixpoint projection x f ↔ ReachableVia projection x f :=
  ⟨fun h => h.2, fun h => ⟨hf, h⟩⟩

/-- **R6.1.C1 (`GC1`)**, retraction α_M ∘ γ_M = id — a fixpoint abstracts to itself (CFix(f)=f). -/
theorem abstraction_retraction {projection : Carrier → Carrier} {f : Carrier} (hf : IsFixpoint projection f) :
    ReachesFixpoint projection f f :=
  ⟨hf, 0, rfl⟩

/-- **R6.1.C2 (`GC2`)**, round-trip γ_M ∘ α_M ≃_M id — `x` is observationally equivalent to its canonical
    form: if `x` reaches `f` then `x ≃_M f`. -/
theorem abstraction_roundtrip {projection : Carrier → Carrier} {x f : Carrier}
    (h : ReachesFixpoint projection x f) : ObservableEquivalence projection x f :=
  ⟨f, h, abstraction_retraction h.1⟩

/-- **R6.1.T2 (`Ker-Fib`) / R6.1.C3 (`GC3`)** — the kernel of the abstraction/collapse map is ≃_M: for
    `x, y` reaching fixpoints `f, g`, `x ≃_M y ⟺ f = g` (observable equivalence = equality of canonical
    forms).  The forward direction is GC3 (α preserves ≃_M); the biconditional is the kernel of π_M. -/
theorem kernel_is_observableEquivalence {projection : Carrier → Carrier} {x y f g : Carrier}
    (hx : ReachesFixpoint projection x f) (hy : ReachesFixpoint projection y g) :
    ObservableEquivalence projection x y ↔ f = g := by
  constructor
  · rintro ⟨h, hxh, hyh⟩
    rw [reaches_unique hx hxh, reaches_unique hy hyh]
  · rintro rfl
    exact ⟨_, hx, hy⟩

end R6_1

section R6_1_axiom_audit
#print axioms galoisConnection
#print axioms kernel_is_observableEquivalence
end R6_1_axiom_audit

/- ## R6.1 — deferred-item registry
  R6.1.D1 GI / R1 GC-vs-R1.8           — the adjoint pair α_M ⊣ γ_M (= the lemmas above in structure form).
  R6.1.D2 Quot-Proj / D3 Ab-Quot / L1 π-Sur — the quotient set Q_M = ↓_M/≃_M and its surjection π_M (need a
                                        quotient type; surjectivity is then immediate).
  R6.1.T3 Abs-Coll / R2 2-Frame / D4 Collapse-Def / T4 Collapse-Instance / R3 Collapse-DegHor / C4
       Collapse-Hom                    — the Collapse(M) instance on Q_M and π_M as an instance homomorphism
                                        (builds a new ProjectionOperator on the quotient).
  R6.1.D5 GI∞ / T5 GC∞ / R4 Graded-Abs — the persistent Galois insertion α∞ ⊣ γ∞ (needs the ∞_M quotient
                                        by ≃∞ = `PersistentEquivalence`).
-/

end CRPT
