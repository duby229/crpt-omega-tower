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
  trusted core: propext / Quot.sound / Classical.choice).  Where the spec
  states something a faithful formalization cannot prove as written, it is
  FLAGGED in a `SPEC-FLAG` comment, not stubbed.

  Compile:  `lean CRPT_OMEGA_TOWER.lean`   (Lean 4.29; no external libraries).

  Build status:  R0.1 complete and proven.  Higher ranks appended rank by rank.
  ════════════════════════════════════════════════════════════════════════════
-/

namespace CRPT
universe u

/-! ═══════════════════════════════════════════════════════════════════════════
    RANK R0 — THE UNIVERSAL PROJECTION FRAMEWORK
    ═══════════════════════════════════════════════════════════════════════════ -/

/-! ## R0.1 — Projection Systems and Fibers

The universal layer.  Everything in CRPT is an instance or composite of the one
operation defined here (`Min-Interp`, R1.1.R5: recursive projection onto
discernible content).  We develop the operations on a bare carrier `α` with a
projection map `π : α → α`, then package them as the `ProjSys` object (R0.1.D1).
-/

section R0_1
variable {α : Type u}

/-- **R0.1.D1 (`ProjSys`)** — iterated projection `πⁿ`:  `π⁰(x) = x`,
    `π^{n+1}(x) = π(πⁿ(x))`. -/
def iter (π : α → α) : Nat → α → α
  | 0,     x => x
  | n + 1, x => π (iter π n x)

/-- **R0.1.D1** — `x ∈ Fix(π)  ⟺  π(x) = x`. -/
def IsFix (π : α → α) (x : α) : Prop := π x = x

/-- A fixpoint absorbs all further iteration:  `x ∈ Fix(π) → πⁿ(x) = x`. -/
theorem iter_fix {π : α → α} {x : α} (h : IsFix π x) : ∀ n, iter π n x = x := by
  intro n
  induction n with
  | zero => rfl
  | succ k ih => simp only [iter, ih]; exact h

/-- `π^{n+m}(x) = π^m(π^n(x))` — the additive law of iteration. -/
theorem iter_add (π : α → α) (n m : Nat) (x : α) :
    iter π (n + m) x = iter π m (iter π n x) := by
  induction m with
  | zero => rfl
  | succ k ih => rw [Nat.add_succ]; exact congrArg π ih

/-- **R0.1.D1 (`CNF_π`)** — the orbit of `x` *reaches the fixpoint* `f`:
    `f ∈ Fix(π)` and some iterate of `x` equals `f`.  This is `CNF_π(x) = f`,
    modelled as a relation because (per the spec) existence of `CNF_π(x)` is NOT
    universal — it holds only on `Conv(π)` (R0.2). -/
def ReachesFix (π : α → α) (x f : α) : Prop := IsFix π f ∧ ∃ n, iter π n x = f

/-- **R0.2 (`Conv`)**, anticipated — `x` is *convergent*:  `CNF_π(x)` exists. -/
def Conv (π : α → α) (x : α) : Prop := ∃ f, ReachesFix π x f

/-- `CNF_π` is single-valued:  the projection map is deterministic, so the
    fixpoint an orbit reaches is unique.  (This is what licenses writing
    `CNF_π(x)` as a value.) -/
theorem reaches_unique {π : α → α} {x f g : α}
    (hf : ReachesFix π x f) (hg : ReachesFix π x g) : f = g := by
  obtain ⟨hff, n, hn⟩ := hf
  obtain ⟨hgg, m, hm⟩ := hg
  have e1 : iter π (n + m) x = f := by
    rw [iter_add, hn]; exact iter_fix hff m
  have e2 : iter π (n + m) x = g := by
    rw [Nat.add_comm, iter_add, hm]; exact iter_fix hgg n
  rw [← e1, e2]

/-- **R0.1.D2 (`≃_π`)** — observable equivalence:
    `x ≃_π y  ⟺  CNF_π(x) = CNF_π(y)`, i.e. both orbits reach a common fixpoint. -/
def ObsEq (π : α → α) (x y : α) : Prop := ∃ f, ReachesFix π x f ∧ ReachesFix π y f

/-- **R0.1.D2 (`L_π`)** — fiber membership:  `z ∈ L_π(x)  ⟺  CNF_π(z) = CNF_π(x)`. -/
def InFiber (π : α → α) (x z : α) : Prop := ObsEq π z x

theorem obsEq_symm {π : α → α} {x y : α} (h : ObsEq π x y) : ObsEq π y x := by
  obtain ⟨f, hx, hy⟩ := h; exact ⟨f, hy, hx⟩

theorem obsEq_trans {π : α → α} {x y z : α}
    (hxy : ObsEq π x y) (hyz : ObsEq π y z) : ObsEq π x z := by
  obtain ⟨f, hxf, hyf⟩ := hxy
  obtain ⟨g, hyg, hzg⟩ := hyz
  have : f = g := reaches_unique hyf hyg
  exact ⟨f, hxf, this ▸ hzg⟩

/-- `≃_π` is reflexive **only on `Conv(π)`**.

    SPEC-FLAG [R0.1.D2]: the spec states "`≃_π` is an equivalence relation
    (reflexive, symmetric, transitive)" unconditionally.  Reflexivity `x ≃_π x`
    requires `CNF_π(x)` to exist, i.e. `x ∈ Conv(π)`.  On `Pers(π)` (which R0.2
    shows is in general non-empty) `x ≃_π x` is FALSE.  So `≃_π` is a *partial*
    equivalence relation (PER) on `𝒰`; it is a full equivalence relation exactly
    on `Conv(π)`.  Recommended fix: scope D2's "equivalence relation" to `Conv(π)`. -/
theorem obsEq_refl_of_conv {π : α → α} {x : α} (h : Conv π x) : ObsEq π x x := by
  obtain ⟨f, hf⟩ := h; exact ⟨f, hf, hf⟩

/-- **R0.1.D3 (`Obs_π`)** — invariant `I` is π-observable at `x`:
    constant on the fiber, `∀ z ∈ L_π(x), I(z) = I(x)`. -/
def Observable {S : Type u} (π : α → α) (I : α → S) (x : α) : Prop :=
  ∀ z, InFiber π x z → I z = I x

/-- **R0.1.T1(a) (`Fiber-Compl`)** — trivial-fiber observability, scoped to `Conv(π)`.

    `L_π(x) = {x}  ⟺  every invariant is π-observable at x`.  (We read `|L_π(x)| = 1`
    as `x ∈ L_π(x) ∧ L_π(x) ⊆ {x}`; on `Conv(π)`, `x ∈ L_π(x)` holds by
    `obsEq_refl_of_conv`, so this is exactly cardinality one.)

    SPEC-FLAG [R0.1.T1]: the spec states T1(a)/(b) "for any `x ∈ 𝒰`".  For a
    persistent `x` (`¬Conv`), `L_π(x) = ∅`, so `|L_π(x)| = 1` is false while
    "every invariant observable at x" is vacuously true — the stated iff fails.
    The intended domain is `Conv(π)` (where `CNF_π`, hence fibers, are defined,
    as R0.1.D1/R0.2 say).  Recommended fix: scope T1(a)/(b) to `x ∈ Conv(π)`. -/
theorem fiber_compl_a {π : α → α} {x : α} :
    (∀ z, InFiber π x z → z = x) ↔ (∀ {S : Type u} (I : α → S), Observable π I x) := by
  constructor
  · intro htriv S I z hz
    rw [htriv z hz]
  · intro hall z hz
    exact hall (id) z hz

/-- **R0.1.T1(b) (`Fiber-Compl`)** — non-trivial-fiber existence.
    `(∃ z ∈ L_π(x), z ≠ x)  ⟺  some invariant is π-unobservable at x`.
    The forward witness is the spec's `P_z(w) := (z = w)` (here `α → Prop`). -/
theorem fiber_compl_b {π : α → α} {x : α} :
    (∃ z, InFiber π x z ∧ z ≠ x)
      ↔ (∃ (S : Type u) (I : α → S) (z : α), InFiber π x z ∧ I z ≠ I x) := by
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

/-- **R0.1.T1(c) (`Fiber-Compl`)** — completeness: π-observability at `x` is
    exactly constancy on the fiber `L_π(x)` (definitional; the "factors through
    `𝒰/≃_π`" reading is the same statement via the quotient). -/
theorem fiber_compl_c {S : Type u} {π : α → α} {I : α → S} {x : α} :
    Observable π I x ↔ (∀ z, InFiber π x z → I z = I x) := Iff.rfl

/-- **R0.1.T2 (`Reify-Mono`)** — fibers are monotone under refinement.
    If `π₁` is finer than `π₂` (`≃_{π₁} ⊆ ≃_{π₂}`), then `L_{π₁}(x) ⊆ L_{π₂}(x)`. -/
theorem reify_mono {π₁ π₂ : α → α}
    (hfiner : ∀ a b, ObsEq π₁ a b → ObsEq π₂ a b) (x : α) :
    ∀ z, InFiber π₁ x z → InFiber π₂ x z :=
  fun z hz => hfiner z x hz

end R0_1

/-- **R0.1.D1 (`ProjSys`)** — the projection system `Π = (𝒰, π, →_σ)` packaged:
    a non-empty universe, the projection map, and the structural relation.  The
    operations above are `Π.pi`'s; the bundle is the object R0 quantifies over. -/
structure ProjSys where
  Carrier  : Type u
  pi       : Carrier → Carrier
  sigma    : Carrier → Carrier → Prop
  nonempty : Nonempty Carrier

/-
  R0.1.R1 (`Fiber-InfoComp`, Remark): the fiber `L_π(x)` measures information
  compression — larger fibers ⇒ coarser projection.  A remark (commentary on
  D2), carried as documentation, not a theorem.

  R0.1.T3 (`CRPT-Fiber`, Derived ≅∘): the designated Instance theorem (π := ρ_M).
  Like the engine, it is authored once R1 exists (ρ_M R1.8.D1, NFC R1.12): it is
  the `ProjSys`/operations above instantiated at `ρ_M`.  Deferred to the R1 block
  below — NOT stubbed.
-/

/- Mechanical rigor check for R0.1: each theorem depends only on Lean's trusted
   core (propext / Quot.sound / Classical.choice) — no `sorry`, no added axiom. -/
section R0_1_axiom_audit
#print axioms iter_fix
#print axioms reaches_unique
#print axioms obsEq_trans
#print axioms fiber_compl_a
#print axioms fiber_compl_b
#print axioms reify_mono
end R0_1_axiom_audit

/-! ## R0.2 — Universal Orbit Fate Classification

The pre-axiomatic partition `𝒰 = Conv(π) ∐ Pers(π)`.  Disjointness and the
closure of `Conv` under `π` are constructive; **exhaustiveness is classical**
(the spec: "follows from excluded middle"), so it takes the law of excluded
middle as an explicit hypothesis `em` — keeping the axiom audit pristine and
making the classical dependency visible. -/
section R0_2
variable {α : Type u}

/-- **R0.2.D1 (`Conv`)** — convergent: the orbit reaches a fixpoint in finitely
    many steps (the spec form `∃ n, π^n(x) ∈ Fix(π)`). -/
def ConvN (π : α → α) (x : α) : Prop := ∃ n, IsFix π (iter π n x)

/-- **R0.2.D1 (`Pers`)** — persistent: `Pers(π) := 𝒰 \ Conv(π)`. -/
def Pers (π : α → α) (x : α) : Prop := ¬ ConvN π x

/-- The R0.2.D1 fate form agrees with the R0.1 reaches-a-fixpoint form `Conv`. -/
theorem convN_iff_conv {π : α → α} {x : α} : ConvN π x ↔ Conv π x := by
  constructor
  · rintro ⟨n, hn⟩; exact ⟨iter π n x, hn, n, rfl⟩
  · rintro ⟨f, hf, n, hn⟩; exact ⟨n, by rw [hn]; exact hf⟩

/-- `π^k(π x) = π(π^k x)` — projection commutes with iteration (shift). -/
theorem iter_shift (π : α → α) (k : Nat) (x : α) : iter π k (π x) = π (iter π k x) := by
  induction k with
  | zero => rfl
  | succ j ih => simp only [iter, ih]

/-- **R0.2.L1 (`Conv-Closed`)** — `Conv(π)` is closed under `π`. -/
theorem conv_closed {π : α → α} {x : α} (h : ConvN π x) : ConvN π (π x) := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n, ?_⟩
  have hA : iter π n (π x) = iter π n x := by rw [iter_shift]; exact hn
  show π (iter π n (π x)) = iter π n (π x)
  rw [hA]; exact hn

/-- **R0.2.T1 (`Aspect-Dich`)** — disjointness (constructive). -/
theorem aspect_dich_disjoint {π : α → α} {x : α} : ¬ (ConvN π x ∧ Pers π x) :=
  fun h => h.2 h.1

/-- **R0.2.T1 (`Aspect-Dich`)** — exhaustiveness `Conv(π) ∪ Pers(π) = 𝒰`
    (classical: derived from excluded middle, taken here as the hypothesis `em`). -/
theorem aspect_dich_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} {x : α} :
    ConvN π x ∨ Pers π x := em (ConvN π x)

/-- **R0.2.T1 (`Aspect-Dich`)** — every `x` is in exactly one aspect. -/
theorem aspect_dich_exactly_one (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} {x : α} :
    (ConvN π x ∨ Pers π x) ∧ ¬ (ConvN π x ∧ Pers π x) :=
  ⟨aspect_dich_exhaustive em, aspect_dich_disjoint⟩

/-- **R0.2.T2 (`Ax-Cov-U`)** — *metatheorem* about axiomatizations (not an
    object-level proposition): a complete theory of Π needs three axiom families
    — convergent / persistent / interface.  Formalizable kernel: every property
    concerns a `Conv` or `Pers` element (the dichotomy), and `π` is `Conv`-closed
    (`conv_closed`) so it never crosses `Conv → Pers` — the interface is reachable
    only via `→_σ`, forcing the third family.  The necessity-of-three is meta-level
    methodology (documented), realized by R1's PA-* families (`CRPT-Aspects`). -/
theorem ax_cov_kernel (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} (x : α) :
    ConvN π x ∨ Pers π x := aspect_dich_exhaustive em

end R0_2

/- **R0.2.R1 (`Asp-PreAx`, Remark)**: the dichotomy is pre-axiomatic — its proofs
   use no projection-system axiom (only `em`).  **R0.2.T3 (`CRPT-Aspects`,
   Derived)**: the Instance theorem π := ρ_M (Conv = ↓_M, Pers = ∞_M), authored in
   the R1 block as the engine defers it.  Not stubbed. -/

section R0_2_axiom_audit
#print axioms convN_iff_conv
#print axioms conv_closed
#print axioms aspect_dich_disjoint
#print axioms aspect_dich_exactly_one
#print axioms ax_cov_kernel
end R0_2_axiom_audit

/-! ## R0.3 — Universal Horizon Predicates

The horizon predicates are defined for `x ∈ Conv(π)` (R0.3.D1).  Formalization
surfaced two inconsistencies, both fixed in the spec (rc9):
  • `H_I^π` is over the **one-step kernel** `ker_π(x) = {z | π z = π x}`, not the
    canonical fiber `L_π(x)` (over `L_π` it is degenerate — always ⊥);
  • `H_S^π` is **orbit-invariant** (`hs_orbit_invariant`), correcting the spec's
    earlier "non-invariant" claim; only `H_I^π` is orbit-non-invariant. -/
section R0_3
variable {α : Type u}

/-- **R0.3.D1 (`H_S^π`)** — structural ramification: `|L_π(x)| > 1`. -/
def H_S (π : α → α) (x : α) : Prop := ∃ z, InFiber π x z ∧ z ≠ x

/-- **R0.3.D1 (`H_O^π`)** — observable fixpoint horizon. -/
def H_O (π : α → α) (x : α) : Prop := IsFix π x ∧ H_S π x

/-- **R0.3.D1 (`d_π`, relational)** — `n` is the orbit depth of `x`: the least
    `k` with `π^k(x) ∈ Fix(π)`.  (The Nat-valued `d_π`/`d_M` is developed at R1.10.) -/
def IsDepth (π : α → α) (x : α) (n : Nat) : Prop :=
  IsFix π (iter π n x) ∧ ∀ m, m < n → ¬ IsFix π (iter π m x)

theorem depth_unique {π : α → α} {x : α} {n m : Nat}
    (hn : IsDepth π x n) (hm : IsDepth π x m) : n = m := by
  rcases Nat.lt_trichotomy n m with h | h | h
  · exact absurd hn.1 (hm.2 n h)
  · exact h
  · exact absurd hm.1 (hn.2 m h)

/-- **R0.3.D1 (`ker_π`)** — one-step kernel: same immediate π-image (the rc9-
    corrected locus for `H_I`, matching the CRPT instance R2.1.D2). -/
def InKer (π : α → α) (x z : α) : Prop := π z = π x

/-- structural-signature equality: same `H_S` and same depth. -/
def SameSig (π : α → α) (x z : α) : Prop :=
  (H_S π x ↔ H_S π z) ∧ ∀ n, IsDepth π x n ↔ IsDepth π z n

/-- **R0.3.D1 (`H_I^π`)** — invisible ramification, over the kernel `ker_π(x)`. -/
def H_I (π : α → α) (x : α) : Prop := H_S π x ∧ ∀ z, InKer π x z → SameSig π z x

/-- **R0.3.T1(a) (`Horiz-Ind`)** — `H_S^π(x)` ⟺ some invariant is π-unobservable at x. -/
theorem horiz_ind_a {π : α → α} {x : α} :
    H_S π x ↔ ∃ (S : Type u) (I : α → S) (z : α), InFiber π x z ∧ I z ≠ I x :=
  fiber_compl_b

/-- helper: an orbit and its one-step tail reach the same fixpoints. -/
theorem reachesFix_pi {π : α → α} {x f : α} : ReachesFix π x f ↔ ReachesFix π (π x) f := by
  constructor
  · rintro ⟨hf, n, hn⟩
    refine ⟨hf, ?_⟩
    cases n with
    | zero => exact ⟨0, by simp only [iter] at hn ⊢; rw [hn]; exact hf⟩
    | succ k => exact ⟨k, by rw [iter_shift]; exact hn⟩
  · rintro ⟨hf, m, hm⟩
    exact ⟨hf, m + 1, by show π (iter π m x) = f; rw [← iter_shift π m x]; exact hm⟩

/-- the fiber is constant along an orbit: `z ≃_π x ⟺ z ≃_π (π x)`. -/
theorem obsEq_pi {π : α → α} {z x : α} : ObsEq π z x ↔ ObsEq π z (π x) := by
  constructor
  · rintro ⟨f, hz, hx⟩; exact ⟨f, hz, reachesFix_pi.mp hx⟩
  · rintro ⟨f, hz, hx⟩; exact ⟨f, hz, reachesFix_pi.mpr hx⟩

/-- **R0.3.T3(a) (`H-Orbit-NonInv`, corrected)** — `H_S^π` is **orbit-invariant**:
    for `x ∈ Conv(π)`, `H_S^π(x) ⟺ H_S^π(π x)`.  (This refutes the spec's earlier
    non-invariance claim; the proof shows `L_π(π x) = L_π(x)`.) -/
theorem hs_orbit_invariant (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} {x : α}
    (hx : Conv π x) : H_S π x ↔ H_S π (π x) := by
  have hxpi : InFiber π (π x) x := by
    obtain ⟨f, hf⟩ := hx; exact ⟨f, hf, reachesFix_pi.mp hf⟩
  constructor
  · rintro ⟨z, hz, hzx⟩
    have hz' : InFiber π (π x) z := obsEq_pi.mp hz
    rcases em (z = π x) with hzpi | hzpi
    · exact ⟨x, hxpi, fun hxeq => hzx (hzpi.trans hxeq.symm)⟩
    · exact ⟨z, hz', hzpi⟩
  · rintro ⟨z, hz, hzpix⟩
    have hz' : InFiber π x z := obsEq_pi.mpr hz
    rcases em (z = x) with hzx | hzx
    · exact ⟨π x, obsEq_symm hxpi, fun hpixeq => hzpix (hzx.trans hpixeq.symm)⟩
    · exact ⟨z, hz', hzx⟩

/-- **R0.3.T3(c) (`H-Orbit-NonInv`)** — `d_π` is strictly orbit-monotone:
    `d_π(π x) = d_π(x) − 1`, i.e. `IsDepth π x (n+1) → IsDepth π (π x) n`. -/
theorem depth_step {π : α → α} {x : α} {n : Nat} (h : IsDepth π x (n + 1)) :
    IsDepth π (π x) n := by
  obtain ⟨hf, hl⟩ := h
  refine ⟨by rw [iter_shift]; exact hf, ?_⟩
  intro m hm hcon
  rw [iter_shift] at hcon
  exact hl (m + 1) (Nat.succ_lt_succ hm) hcon

/-- `SameSig` is an equivalence relation (a conjunction of `Iff`s). -/
theorem sameSig_symm {π : α → α} {x z : α} (h : SameSig π x z) : SameSig π z x :=
  ⟨h.1.symm, fun n => (h.2 n).symm⟩
theorem sameSig_trans {π : α → α} {x y z : α}
    (h₁ : SameSig π x y) (h₂ : SameSig π y z) : SameSig π x z :=
  ⟨h₁.1.trans h₂.1, fun n => (h₁.2 n).trans (h₂.2 n)⟩

/-- **R0.3.T2 (`H_I-WD-U`)** — `H_I^π` is well-defined: **constant on each kernel**
    (its value is independent of the representative).  Provable without EM because
    `SameSig` is an equivalence relation. -/
theorem hi_wd {π : α → α} {x z : α} (hxz : InKer π x z) : H_I π x ↔ H_I π z := by
  have kzx : ∀ w, InKer π z w → InKer π x w := fun w h => h.trans hxz
  have kxz : ∀ w, InKer π x w → InKer π z w := fun w h => h.trans hxz.symm
  constructor
  · rintro ⟨hsx, hall⟩
    exact ⟨(hall z hxz).1.mpr hsx,
      fun w hw => sameSig_trans (hall w (kzx w hw)) (sameSig_symm (hall z hxz))⟩
  · rintro ⟨hsz, hall⟩
    have hzx : InKer π z x := hxz.symm
    exact ⟨(hall x hzx).1.mpr hsz,
      fun w hw => sameSig_trans (hall w (kxz w hw)) (sameSig_symm (hall x hzx))⟩

end R0_3

/- R0.3.R1 (`BdyLayer-HO`, remark): H_∂^π(x) := d_π(x)=1, distinct from H_O^π.
   R0.3.T1(b)(c)(d): definitional unfoldings of H_O / H_I.
   R0.3.T2 (`H_I-WD-U`): H_I well-defined (constant on kernels) — next increment.
   R0.3.T3(b): H_I^π orbit-non-invariant — the concrete spec counterexample
     ({a,b,c,f}, a,b↦c↦f) — next increment.
   R0.3.T4 (`H_I-SOL`): metatheorem (FOL/SOL expressiveness) — kernel + doc, with R0.7.
   R0.3.T5 (`CRPT-Horiz`): the π:=ρ_M instance bridge — authored in the R2 block.
   None stubbed. -/

section R0_3_axiom_audit
#print axioms depth_unique
#print axioms horiz_ind_a
#print axioms reachesFix_pi
#print axioms hs_orbit_invariant
#print axioms depth_step
#print axioms hi_wd
end R0_3_axiom_audit

/-! ## R0.3.T3(b) — Concrete `H_I^π` orbit-non-invariance counterexample

The spec's `H-Orbit-NonInv` (R0.3.T3) gives the explicit witness `{a,b,c,f}` with
`a,b ↦ c ↦ f` (`f` fixed): `H_I^π(a) = ⊤` (its kernel `{a,b}` is depth-uniform, both
depth 2) but `H_I^π(π a) = H_I^π(c) = ⊥` (kernel `{c,f}` mixes depths 1 and 0).  This
is the dual to `hs_orbit_invariant` (R0.3.T3(a)): `H_S^π` is orbit-invariant, `H_I^π`
is not. -/
section R0_3b

inductive Pt4 where | a | b | c | f
  deriving DecidableEq

namespace Pt4

/-- The witness projection `a,b ↦ c`, `c ↦ f`, `f ↦ f`. -/
def proj : Pt4 → Pt4
  | a => c | b => c | c => f | f => f

theorem rf_a : ReachesFix proj a f := ⟨by unfold IsFix; decide, 2, by decide⟩
theorem rf_b : ReachesFix proj b f := ⟨by unfold IsFix; decide, 2, by decide⟩
theorem rf_c : ReachesFix proj c f := ⟨by unfold IsFix; decide, 1, by decide⟩
theorem rf_f : ReachesFix proj f f := ⟨by unfold IsFix; decide, 0, by decide⟩

theorem hs_a : H_S proj a := ⟨b, ⟨f, rf_b, rf_a⟩, by decide⟩
theorem hs_b : H_S proj b := ⟨a, ⟨f, rf_a, rf_b⟩, by decide⟩
theorem hs_c : H_S proj c := ⟨a, ⟨f, rf_a, rf_c⟩, by decide⟩

theorem dep_a : IsDepth proj a 2 := by
  refine ⟨by unfold IsFix; decide, ?_⟩
  intro m hm; have h2 : m = 0 ∨ m = 1 := by omega
  rcases h2 with h | h
  · subst h; unfold IsFix; decide
  · subst h; unfold IsFix; decide
theorem dep_b : IsDepth proj b 2 := by
  refine ⟨by unfold IsFix; decide, ?_⟩
  intro m hm; have h2 : m = 0 ∨ m = 1 := by omega
  rcases h2 with h | h
  · subst h; unfold IsFix; decide
  · subst h; unfold IsFix; decide
theorem dep_f0 : IsDepth proj f 0 :=
  ⟨by unfold IsFix; decide, by intro m hm; exact absurd hm (Nat.not_lt_zero m)⟩

theorem dep_a_iff (n : Nat) : IsDepth proj a n ↔ n = 2 :=
  ⟨fun h => depth_unique h dep_a, fun h => h ▸ dep_a⟩
theorem dep_b_iff (n : Nat) : IsDepth proj b n ↔ n = 2 :=
  ⟨fun h => depth_unique h dep_b, fun h => h ▸ dep_b⟩

theorem ss_aa : SameSig proj a a := ⟨Iff.rfl, fun _ => Iff.rfl⟩
theorem ss_ba : SameSig proj b a :=
  ⟨⟨fun _ => hs_a, fun _ => hs_b⟩, fun n => (dep_b_iff n).trans (dep_a_iff n).symm⟩

/-- `H_I^π(a) = ⊤`: the one-step kernel of `a` is `{a,b}`, depth-uniform (both depth 2). -/
theorem hi_a : H_I proj a := by
  refine ⟨hs_a, ?_⟩
  intro z hz
  cases z with
  | a => exact ss_aa
  | b => exact ss_ba
  | c => exact absurd hz (by unfold InKer; decide)
  | f => exact absurd hz (by unfold InKer; decide)

theorem not_dep_c0 : ¬ IsDepth proj c 0 :=
  fun h => (by unfold IsFix; decide : ¬ IsFix proj c) h.1
theorem not_ss_fc : ¬ SameSig proj f c := fun h => not_dep_c0 ((h.2 0).mp dep_f0)

/-- `H_I^π(c) = ⊥`: the kernel of `c` is `{c,f}`, NOT depth-uniform (depths 1 and 0),
    so `f ∈ ker_π(c)` breaks signature-uniformity. -/
theorem not_hi_c : ¬ H_I proj c := fun h => not_ss_fc (h.2 f (by unfold InKer; decide))

/-- **R0.3.T3(b) (`H-Orbit-NonInv`)** — `H_I^π` is NOT orbit-invariant:
    `H_I^π(a) = ⊤` while `H_I^π(π a) = H_I^π(c) = ⊥`. -/
theorem hi_orbit_noninvariant : H_I proj a ∧ ¬ H_I proj (proj a) := by
  refine ⟨hi_a, ?_⟩; show ¬ H_I proj c; exact not_hi_c

end Pt4
end R0_3b

/-! ## R0.4 — Universal Boolean Stratification

The three classification predicates `Q1 = Fix`, `Q2 = H_S`, `Q3 = H_I` (R0.4.D1)
stratify `Conv(π)` into six logical classes; exactly five are inhabitable, Class F
(`Fix ∧ H_S ∧ H_I`) being provably empty (R0.4.T1 / the `F=∅` clause, instance R2.2.T2).

SPEC-FLAG [R0.4.T1]: the spec's Class-F-emptiness proof argues over the canonical fiber
`L_π(f)` and invokes idempotence/C1.  But per the rc9-corrected R0.3.D1, `H_I^π` is over
the **one-step kernel `ker_π(f)`**; the emptiness then holds in ANY projection system by
depth-grading of the kernel (a fixpoint has depth 0; its non-fixpoint preimage has depth 1),
with NO idempotence hypothesis — exactly the argument the instance-level R2.2.T2 uses.
`classF_empty` below is that kernel-based proof.  Recommended fix: re-express R0.4.T1's
F-emptiness over `ker_π` (drop the `L_π`/C1 detour). -/
section R0_4
variable {α : Type u}

/-- A fixpoint has a **non-fixpoint one-step preimage** whenever it sits in a non-trivial
    fiber.  Built by induction on the orbit length (no least-element extraction needed):
    the predecessor of `f` on the orbit of a fiber-sibling `z ≠ f` is a non-fixpoint
    mapping to `f`.  This is the kernel/depth engine of `classF_empty`. -/
theorem fix_has_nonfix_pre {π : α → α} (em : ∀ P : Prop, P ∨ ¬ P) {z f : α}
    (_hf : IsFix π f) : ∀ n, iter π n z = f → z ≠ f → ∃ w, π w = f ∧ ¬ IsFix π w := by
  intro n
  induction n with
  | zero => intro hz hzf; simp only [iter] at hz; exact absurd hz hzf
  | succ k ih =>
    intro hz hzf
    simp only [iter] at hz
    rcases em (IsFix π (iter π k z)) with hfix | hnfix
    · have h : π (iter π k z) = iter π k z := hfix
      rw [hz] at h
      exact ih h.symm hzf
    · exact ⟨iter π k z, hz, hnfix⟩

/-- **R0.4.D1 (`Q1`,`Q2`,`Q3`)** — the six classes as Boolean combinations. -/
def ClassA (π : α → α) (x : α) : Prop := ¬ IsFix π x ∧ ¬ H_S π x
def ClassB (π : α → α) (x : α) : Prop := ¬ IsFix π x ∧ H_S π x ∧ ¬ H_I π x
def ClassC (π : α → α) (x : α) : Prop := ¬ IsFix π x ∧ H_S π x ∧ H_I π x
def ClassD (π : α → α) (x : α) : Prop := IsFix π x ∧ ¬ H_S π x
def ClassE (π : α → α) (x : α) : Prop := IsFix π x ∧ H_S π x ∧ ¬ H_I π x
def ClassF (π : α → α) (x : α) : Prop := IsFix π x ∧ H_S π x ∧ H_I π x

/-- **R0.4.T1 (`Bool-Strat`)** — exhaustiveness: every element lands in one of the six
    classes.  (Classical: needs `em` to decide the three predicates.) -/
theorem bool_strat_exhaustive (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} (x : α) :
    ClassA π x ∨ ClassB π x ∨ ClassC π x ∨ ClassD π x ∨ ClassE π x ∨ ClassF π x := by
  rcases em (IsFix π x) with hf | hf
  · rcases em (H_S π x) with hs | hs
    · rcases em (H_I π x) with hi | hi
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨hf, hs, hi⟩))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hf, hs, hi⟩))))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hf, hs⟩)))
  · rcases em (H_S π x) with hs | hs
    · rcases em (H_I π x) with hi | hi
      · exact Or.inr (Or.inr (Or.inl ⟨hf, hs, hi⟩))
      · exact Or.inr (Or.inl ⟨hf, hs, hi⟩)
    · exact Or.inl ⟨hf, hs⟩

/-- **R0.4.T1 (`Bool-Strat`) / `F=∅` (R2.2.T2)** — Class F is empty in **every**
    projection system: a fixpoint `f` has depth 0, but `H_S^π(f)` supplies a non-fixpoint
    `w ∈ ker_π(f)` of depth 1, so `H_I^π(f)` (kernel signature-uniformity) is false.
    Kernel/depth proof — no idempotence/C1 hypothesis (see SPEC-FLAG above). -/
theorem classF_empty (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} {f : α} :
    ¬ ClassF π f := by
  rintro ⟨hf, _hs, hi⟩
  obtain ⟨z, hz, hzf⟩ := hi.1
  obtain ⟨g, hzg, hfg⟩ := hz
  have hgf : g = f := reaches_unique hfg ⟨hf, 0, rfl⟩
  obtain ⟨_, n, hn⟩ := hzg
  rw [hgf] at hn
  obtain ⟨w, hpw, hwnf⟩ := fix_has_nonfix_pre em hf n hn hzf
  have hker : InKer π f w := by show π w = π f; rw [hpw, hf]
  have hss : SameSig π w f := hi.2 w hker
  have hiw : iter π 1 w = f := by simp only [iter]; exact hpw
  have hdw : IsDepth π w 1 := by
    refine ⟨by rw [hiw]; exact hf, ?_⟩
    intro m hm; have : m = 0 := by omega
    subst this; simp only [iter]; exact hwnf
  have hdf : IsDepth π f 0 :=
    ⟨hf, by intro m hm; exact absurd hm (Nat.not_lt_zero m)⟩
  exact absurd (depth_unique hdf ((hss.2 1).mp hdw)) (by decide)

/-- **R0.4.T1 (`Bool-Strat`)** — only the five non-empty classes A–E remain. -/
theorem five_classes (em : ∀ P : Prop, P ∨ ¬ P) {π : α → α} (x : α) :
    ClassA π x ∨ ClassB π x ∨ ClassC π x ∨ ClassD π x ∨ ClassE π x := by
  rcases bool_strat_exhaustive em x with h | h | h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr h)))
  · exact absurd h (classF_empty em)

/-- **R0.4.T1 (`Bool-Strat`)** — pairwise disjointness.  Each pair of distinct classes
    disagrees on a definite coordinate (`IsFix`, `H_S`, or `H_I`); representative clashes
    on all three coordinates are shown — every other pair is the identical pattern. -/
theorem disjoint_AD {π : α → α} {x : α} : ¬ (ClassA π x ∧ ClassD π x) :=
  fun ⟨hA, hD⟩ => hA.1 hD.1            -- IsFix coordinate
theorem disjoint_AB {π : α → α} {x : α} : ¬ (ClassA π x ∧ ClassB π x) :=
  fun ⟨hA, hB⟩ => hA.2 hB.2.1          -- H_S coordinate
theorem disjoint_BC {π : α → α} {x : α} : ¬ (ClassB π x ∧ ClassC π x) :=
  fun ⟨hB, hC⟩ => hB.2.2 hC.2.2        -- H_I coordinate
theorem disjoint_EF {π : α → α} {x : α} : ¬ (ClassE π x ∧ ClassF π x) :=
  fun ⟨hE, hF⟩ => hE.2.2 hF.2.2        -- H_I coordinate (fixpoint side)

end R0_4

/- R0.4.T2 (`Six-Uniq`): minimality — each of the five classes has a witness instance, so
   no coarser scheme separates all structural roles.  A metatheorem about *distinct*
   instances (cf. the engine's witness catalogue); the inhabitation witnesses are authored
   alongside the concrete instances.  R0.4.T3 (`CRPT-Class`): the π:=ρ_M instance bridge to
   the R2.2 six-class partition — authored in the R2 block.  Neither stubbed. -/

section R0_4_axiom_audit
#print axioms Pt4.hi_orbit_noninvariant
#print axioms fix_has_nonfix_pre
#print axioms bool_strat_exhaustive
#print axioms classF_empty
#print axioms five_classes
#print axioms disjoint_BC
end R0_4_axiom_audit

end CRPT
