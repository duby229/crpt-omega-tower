(* ════════════════════════════════════════════════════════════════════════════
   CRPT ω-Tower — Rocq/Coq formalization  (monolithic)
   ════════════════════════════════════════════════════════════════════════════

   SOURCE OF TRUTH:  ../CRPT_OMEGA_TOWER_  (the specification, v1.0.0-rc9).
   CONVENTIONS REFERENCE:  ../CRPT_RUST  (the engine).  Organized by the spec's
   eight genuine ranks (R0–R6, Rω); every item cites its R-label.  Definitions
   become Definition/Record; theorems become Lemmas WITH ACTUAL PROOFS.

   RIGOR CONTRACT:  no `Admitted`, no `admit`, no added `Axiom`.  Checked by
   `Print Assumptions` (must report "Closed under the global context").
   Self-contained: no external libraries (monolithic).

   Compile:  `coqc CRPT_OMEGA_TOWER.v`   (Rocq 9.1).

   Build status:  R0.1 complete and proven.  Higher ranks appended rank by rank.
   ════════════════════════════════════════════════════════════════════════════ *)

From Stdlib Require Import PeanoNat.  (* nat order facts (constructive stdlib; adds no axioms) *)

Module CRPT.

(* ═══ RANK R0 — THE UNIVERSAL PROJECTION FRAMEWORK ═══ *)

(* ── R0.1 — Projection Systems and Fibers ──
   The universal layer: the one operation (`Min-Interp`, R1.1.R5) that every
   rank instantiates.  Developed on a carrier [alpha] with projection [pi]. *)

Section R0_1.
Context {alpha : Type}.

(* R0.1.D1 (ProjSys): iterated projection π^n. *)
Fixpoint iter (pi : alpha -> alpha) (n : nat) (x : alpha) : alpha :=
  match n with
  | O    => x
  | S k  => pi (iter pi k x)
  end.

(* R0.1.D1: x ∈ Fix(π)  ⟺  π(x) = x. *)
Definition IsFix (pi : alpha -> alpha) (x : alpha) : Prop := pi x = x.

(* a fixpoint absorbs all further iteration. *)
Lemma iter_fix : forall (pi : alpha -> alpha) (x : alpha),
  IsFix pi x -> forall n, iter pi n x = x.
Proof.
  intros pi x h n. induction n as [| k IH]; simpl.
  - reflexivity.
  - rewrite IH. exact h.
Qed.

(* self-contained nat arithmetic (no external library). *)
Lemma add0 : forall n : nat, n + 0 = n.
Proof. induction n as [| k IH]; simpl; [reflexivity | rewrite IH; reflexivity]. Qed.

Lemma add_succ_r : forall n m : nat, n + S m = S (n + m).
Proof. intros n m. induction n as [| k IH]; simpl; [reflexivity | rewrite IH; reflexivity]. Qed.

(* additive laws of iteration (both associations; no commutativity needed). *)
Lemma iter_add_l : forall (pi : alpha -> alpha) (n m : nat) (x : alpha),
  iter pi (n + m) x = iter pi m (iter pi n x).
Proof.
  intros pi n m x. induction m as [| k IH]; simpl.
  - rewrite add0. reflexivity.
  - rewrite add_succ_r. simpl. rewrite IH. reflexivity.
Qed.

Lemma iter_add_r : forall (pi : alpha -> alpha) (n m : nat) (x : alpha),
  iter pi (n + m) x = iter pi n (iter pi m x).
Proof.
  intros pi n m x. induction n as [| k IH]; simpl.
  - reflexivity.
  - rewrite IH. reflexivity.
Qed.

(* R0.1.D1 (CNF_π): the orbit of x reaches the fixpoint f (CNF_π(x) = f).
   A relation, because CNF_π exists only on Conv(π) (R0.2). *)
Definition ReachesFix (pi : alpha -> alpha) (x f : alpha) : Prop :=
  IsFix pi f /\ exists n, iter pi n x = f.

(* R0.2 (Conv), anticipated: x convergent ⟺ CNF_π(x) exists. *)
Definition Conv (pi : alpha -> alpha) (x : alpha) : Prop := exists f, ReachesFix pi x f.

(* CNF_π is single-valued (π deterministic). *)
Lemma reaches_unique : forall (pi : alpha -> alpha) (x f g : alpha),
  ReachesFix pi x f -> ReachesFix pi x g -> f = g.
Proof.
  intros pi x f g [hff [n hn]] [hgg [m hm]].
  assert (e1 : iter pi (n + m) x = f).
  { rewrite iter_add_l, hn. apply (iter_fix pi f hff). }
  assert (e2 : iter pi (n + m) x = g).
  { rewrite iter_add_r, hm. apply (iter_fix pi g hgg). }
  transitivity (iter pi (n + m) x).
  - symmetry. exact e1.
  - exact e2.
Qed.

(* R0.1.D2 (≃_π): observable equivalence — both orbits reach a common fixpoint. *)
Definition ObsEq (pi : alpha -> alpha) (x y : alpha) : Prop :=
  exists f, ReachesFix pi x f /\ ReachesFix pi y f.

(* R0.1.D2 (L_π): fiber membership  z ∈ L_π(x)  ⟺  CNF_π(z) = CNF_π(x). *)
Definition InFiber (pi : alpha -> alpha) (x z : alpha) : Prop := ObsEq pi z x.

Lemma obsEq_symm : forall (pi : alpha -> alpha) (x : alpha) y, ObsEq pi x y -> ObsEq pi y x.
Proof. intros pi x y [f [hx hy]]. exists f. split; assumption. Qed.

Lemma obsEq_trans : forall (pi : alpha -> alpha) (x : alpha) y z, ObsEq pi x y -> ObsEq pi y z -> ObsEq pi x z.
Proof.
  intros pi x y z [f [hxf hyf]] [g [hyg hzg]].
  assert (Hfg : f = g) by exact (reaches_unique pi y f g hyf hyg).
  exists f. split.
  - exact hxf.
  - rewrite Hfg. exact hzg.
Qed.

(* SPEC-FLAG resolved in rc9 (R0.1.D2): ≃_π is reflexive *only on Conv(π)* — a
   partial equivalence relation on 𝒰.  (Spec corrected to state exactly this.) *)
Lemma obsEq_refl_of_conv : forall (pi : alpha -> alpha) (x : alpha), Conv pi x -> ObsEq pi x x.
Proof. intros pi x [f hf]. exists f. split; assumption. Qed.

(* R0.1.D3 (Obs_π): invariant I is π-observable at x — constant on L_π(x). *)
Definition Observable {S : Type} (pi : alpha -> alpha) (I : alpha -> S) (x : alpha) : Prop :=
  forall z, InFiber pi x z -> I z = I x.

(* R0.1.T1(a) (Fiber-Compl), scoped to Conv(π) per rc9 fix:
   L_π(x) = {x}  ⟺  every invariant is π-observable at x. *)
Lemma fiber_compl_a : forall (pi : alpha -> alpha) (x : alpha),
  (forall z, InFiber pi x z -> z = x)
  <-> (forall (S : Type) (I : alpha -> S), Observable pi I x).
Proof.
  intros pi x. split.
  - intros htriv S I z hz. rewrite (htriv z hz). reflexivity.
  - intros hall z hz. exact (hall alpha (fun w => w) z hz).
Qed.

(* R0.1.T1(b) (Fiber-Compl): nontrivial fiber ⟺ some invariant π-unobservable.
   Forward witness = the spec's P_z(w) := (z = w). *)
Lemma fiber_compl_b : forall (pi : alpha -> alpha) (x : alpha),
  (exists z, InFiber pi x z /\ z <> x)
  <-> (exists (S : Type) (I : alpha -> S) (z : alpha), InFiber pi x z /\ I z <> I x).
Proof.
  intros pi x. split.
  - intros [z [hz hzx]].
    exists Prop, (fun w => z = w), z. split.
    + exact hz.
    + simpl. intro heq. apply hzx.
      exact (eq_ind (z = z) (fun Q : Prop => Q) (eq_refl) (z = x) heq).
  - intros [S [I [z [hz hIzx]]]].
    exists z. split.
    + exact hz.
    + intro h. apply hIzx. rewrite h. reflexivity.
Qed.

(* R0.1.T1(c) (Fiber-Compl): π-observability ⟺ constancy on the fiber. *)
Lemma fiber_compl_c : forall (S : Type) pi (I : alpha -> S) x,
  Observable pi I x <-> (forall z, InFiber pi x z -> I z = I x).
Proof. intros. split; intro H; exact H. Qed.

(* R0.1.T2 (Reify-Mono): fibers monotone under refinement.
   π₁ finer than π₂ (≃_{π₁} ⊆ ≃_{π₂})  ⟹  L_{π₁}(x) ⊆ L_{π₂}(x). *)
Lemma reify_mono : forall (pi1 pi2 : alpha -> alpha),
  (forall a b, ObsEq pi1 a b -> ObsEq pi2 a b) ->
  forall x z, InFiber pi1 x z -> InFiber pi2 x z.
Proof. intros pi1 pi2 hfiner x z hz. exact (hfiner z x hz). Qed.

End R0_1.

(* R0.1.D1 (ProjSys): the projection system Π = (𝒰, π, →_σ) packaged. *)
Record ProjSys : Type := {
  Carrier  : Type;
  proj     : Carrier -> Carrier;
  sigma    : Carrier -> Carrier -> Prop;
  nonempty : inhabited Carrier
}.

(* R0.1.R1 (Fiber-InfoComp, Remark): fiber = information compression (commentary).
   R0.1.T3 (CRPT-Fiber, Derived): the π:=ρ_M instance bridge — authored in the R1
   block once ρ_M (R1.8) exists, as the engine defers it.  Not stubbed. *)

(* ── R0.2 — Universal Orbit Fate Classification ──
   The pre-axiomatic partition 𝒰 = Conv(π) ∐ Pers(π).  Disjointness and the
   π-closure of Conv are constructive; *exhaustiveness is classical* (spec:
   "follows from excluded middle"), so it takes EM as an explicit hypothesis —
   keeping Print Assumptions at "Closed under the global context". *)
Section R0_2.
Context {alpha : Type}.

(* R0.2.D1 (Conv): convergent — ∃ n, π^n(x) ∈ Fix(π). *)
Definition ConvN (pi : alpha -> alpha) (x : alpha) : Prop := exists n, IsFix pi (iter pi n x).

(* R0.2.D1 (Pers): persistent — Pers(π) := 𝒰 \ Conv(π). *)
Definition Pers (pi : alpha -> alpha) (x : alpha) : Prop := ~ ConvN pi x.

(* the fate form agrees with the R0.1 reaches-a-fixpoint form Conv. *)
Lemma convN_iff_conv : forall (pi : alpha -> alpha) (x : alpha), ConvN pi x <-> Conv pi x.
Proof.
  intros pi x. split.
  - intros [n hn]. exists (iter pi n x). split; [ exact hn | exists n; reflexivity ].
  - intros [f [hf [n hn]]]. exists n. rewrite hn. exact hf.
Qed.

(* π^k(π x) = π(π^k x) — projection commutes with iteration (shift). *)
Lemma iter_shift : forall (pi : alpha -> alpha) (k : nat) (x : alpha),
  iter pi k (pi x) = pi (iter pi k x).
Proof.
  intros pi k x. induction k as [| j ih]; simpl; [ reflexivity | rewrite ih; reflexivity ].
Qed.

(* R0.2.L1 (Conv-Closed): Conv(π) is closed under π. *)
Lemma conv_closed : forall (pi : alpha -> alpha) (x : alpha), ConvN pi x -> ConvN pi (pi x).
Proof.
  intros pi x [n hn]. exists n. unfold IsFix in *.
  assert (hA : iter pi n (pi x) = iter pi n x) by (rewrite iter_shift; exact hn).
  rewrite hA. exact hn.
Qed.

(* R0.2.T1 (Aspect-Dich): disjointness (constructive). *)
Lemma aspect_dich_disjoint : forall (pi : alpha -> alpha) (x : alpha), ~ (ConvN pi x /\ Pers pi x).
Proof. intros pi x [hc hp]. exact (hp hc). Qed.

(* R0.2.T1 (Aspect-Dich): exhaustiveness (classical; EM explicit). *)
Lemma aspect_dich_exhaustive :
  (forall P : Prop, P \/ ~ P) -> forall (pi : alpha -> alpha) (x : alpha), ConvN pi x \/ Pers pi x.
Proof. intros em pi x. exact (em (ConvN pi x)). Qed.

Lemma aspect_dich_exactly_one :
  (forall P : Prop, P \/ ~ P) -> forall (pi : alpha -> alpha) (x : alpha),
  (ConvN pi x \/ Pers pi x) /\ ~ (ConvN pi x /\ Pers pi x).
Proof. intros em pi x. split; [ exact (em (ConvN pi x)) | intros [hc hp]; exact (hp hc) ]. Qed.

(* R0.2.T2 (Ax-Cov-U): metatheorem (about axiomatizations); formalizable kernel =
   the exhaustive dichotomy + conv_closed (π never crosses Conv→Pers, so the
   interface needs →_σ).  "Three families necessary" is meta-level methodology,
   realized by R1's PA-* families (CRPT-Aspects). *)
Lemma ax_cov_kernel :
  (forall P : Prop, P \/ ~ P) -> forall (pi : alpha -> alpha) (x : alpha), ConvN pi x \/ Pers pi x.
Proof. intros em pi x. exact (em (ConvN pi x)). Qed.

End R0_2.

(* R0.2.R1 (Asp-PreAx, Remark): the dichotomy is pre-axiomatic — proofs use no
   projection-system axiom (only EM).  R0.2.T3 (CRPT-Aspects, Derived): the
   Instance theorem π := ρ_M (Conv = ↓_M, Pers = ∞_M), authored in the R1 block
   as the engine defers it.  Not stubbed. *)

(* ── R0.3 — Universal Horizon Predicates ──
   Defined for x ∈ Conv(π).  rc9 fixes (found via formalization): H_I over the
   one-step kernel ker_π (not the CNF-fiber, where it is degenerate); H_S is
   orbit-INVARIANT (hs_orbit_invariant), correcting the spec's prior claim. *)
Section R0_3.
Context {alpha : Type}.

(* R0.3.D1 (H_S^π): structural ramification |L_π(x)| > 1. *)
Definition H_S (pi : alpha -> alpha) (x : alpha) : Prop := exists z, InFiber pi x z /\ z <> x.

(* R0.3.D1 (H_O^π). *)
Definition H_O (pi : alpha -> alpha) (x : alpha) : Prop := IsFix pi x /\ H_S pi x.

(* R0.3.D1 (d_π, relational): least k with π^k(x) ∈ Fix(π). *)
Definition IsDepth (pi : alpha -> alpha) (x : alpha) (n : nat) : Prop :=
  IsFix pi (iter pi n x) /\ forall m, m < n -> ~ IsFix pi (iter pi m x).

Lemma depth_unique : forall (pi : alpha -> alpha) (x : alpha) (n m : nat),
  IsDepth pi x n -> IsDepth pi x m -> n = m.
Proof.
  intros pi x n m [hnf hnl] [hmf hml].
  destruct (Nat.lt_trichotomy n m) as [h | [h | h]].
  - exfalso. exact (hml n h hnf).
  - exact h.
  - exfalso. exact (hnl m h hmf).
Qed.

(* R0.3.D1 (ker_π): one-step kernel (the rc9-corrected H_I locus, matching R2.1.D2). *)
Definition InKer (pi : alpha -> alpha) (x z : alpha) : Prop := pi z = pi x.

Definition SameSig (pi : alpha -> alpha) (x z : alpha) : Prop :=
  (H_S pi x <-> H_S pi z) /\ forall n, IsDepth pi x n <-> IsDepth pi z n.

(* R0.3.D1 (H_I^π) over the kernel. *)
Definition H_I (pi : alpha -> alpha) (x : alpha) : Prop :=
  H_S pi x /\ forall z, InKer pi x z -> SameSig pi z x.

(* R0.3.T1(a) (Horiz-Ind): H_S^π(x) ⟺ some invariant is π-unobservable at x. *)
Lemma horiz_ind_a : forall (pi : alpha -> alpha) (x : alpha),
  H_S pi x <-> (exists (S : Type) (I : alpha -> S) (z : alpha), InFiber pi x z /\ I z <> I x).
Proof. intros pi x. unfold H_S. exact (fiber_compl_b pi x). Qed.

(* an orbit and its one-step tail reach the same fixpoints. *)
Lemma reachesFix_pi : forall (pi : alpha -> alpha) (x f : alpha),
  ReachesFix pi x f <-> ReachesFix pi (pi x) f.
Proof.
  intros pi x f. split.
  - intros [hf [n hn]]. split. exact hf. destruct n as [| k].
    + exists 0. simpl. simpl in hn. rewrite hn. exact hf.
    + exists k. rewrite (iter_shift pi k x). simpl in hn. exact hn.
  - intros [hf [m hm]]. split. exact hf.
    exists (S m). simpl. rewrite <- (iter_shift pi m x). exact hm.
Qed.

(* the canonical fiber is constant along an orbit. *)
Lemma obsEq_pi : forall (pi : alpha -> alpha) (z x : alpha),
  ObsEq pi z x <-> ObsEq pi z (pi x).
Proof.
  intros pi z x. split.
  - intros [f [hz hx]]. exists f. split. exact hz. exact (proj1 (reachesFix_pi pi x f) hx).
  - intros [f [hz hx]]. exists f. split. exact hz. exact (proj2 (reachesFix_pi pi x f) hx).
Qed.

(* R0.3.T3(a) (corrected): H_S^π is ORBIT-INVARIANT for x ∈ Conv(π). *)
Lemma hs_orbit_invariant : (forall P : Prop, P \/ ~ P) ->
  forall (pi : alpha -> alpha) (x : alpha), Conv pi x -> (H_S pi x <-> H_S pi (pi x)).
Proof.
  intros em pi x hx.
  assert (hxpi : InFiber pi (pi x) x).
  { destruct hx as [f hf]. exists f. split. exact hf. exact (proj1 (reachesFix_pi pi x f) hf). }
  split.
  - intros [z [hz hzx]].
    assert (hz' : InFiber pi (pi x) z) by exact (proj1 (obsEq_pi pi z x) hz).
    destruct (em (z = pi x)) as [hzpi | hzpi].
    + exists x. split. exact hxpi. intro hxeq. apply hzx. rewrite hzpi. symmetry. exact hxeq.
    + exists z. split; assumption.
  - intros [z [hz hzpix]].
    assert (hz' : InFiber pi x z) by exact (proj2 (obsEq_pi pi z x) hz).
    destruct (em (z = x)) as [hzx | hzx].
    + exists (pi x). split. exact (obsEq_symm pi x (pi x) hxpi).
      intro hpixeq. apply hzpix. rewrite hzx. symmetry. exact hpixeq.
    + exists z. split; assumption.
Qed.

(* R0.3.T3(c): d_π strictly orbit-monotone — d_π(π x) = d_π(x) − 1. *)
Lemma depth_step : forall (pi : alpha -> alpha) (x : alpha) (n : nat),
  IsDepth pi x (S n) -> IsDepth pi (pi x) n.
Proof.
  intros pi x n [hf hl]. split.
  - rewrite (iter_shift pi n x). exact hf.
  - intros m hm hcon. rewrite (iter_shift pi m x) in hcon.
    exact (hl (S m) (le_n_S _ _ hm) hcon).
Qed.

(* SameSig is an equivalence relation. *)
Lemma sameSig_symm : forall (pi : alpha -> alpha) (x z : alpha),
  SameSig pi x z -> SameSig pi z x.
Proof.
  intros pi x z [h1 h2]. split.
  - split; [ exact (proj2 h1) | exact (proj1 h1) ].
  - intro n. destruct (h2 n) as [f g]. split; [ exact g | exact f ].
Qed.

Lemma sameSig_trans : forall (pi : alpha -> alpha) (x y z : alpha),
  SameSig pi x y -> SameSig pi y z -> SameSig pi x z.
Proof.
  intros pi x y z [a1 a2] [b1 b2]. split.
  - split; [ intro h; exact (proj1 b1 (proj1 a1 h)) | intro h; exact (proj2 a1 (proj2 b1 h)) ].
  - intro n. destruct (a2 n) as [af ag]. destruct (b2 n) as [bf bg].
    split; [ intro h; exact (bf (af h)) | intro h; exact (ag (bg h)) ].
Qed.

(* R0.3.T2 (H_I-WD-U): H_I^π is well-defined — constant on each kernel. *)
Lemma hi_wd : forall (pi : alpha -> alpha) (x z : alpha),
  InKer pi x z -> (H_I pi x <-> H_I pi z).
Proof.
  intros pi x z hxz.
  assert (kzx : forall w, InKer pi z w -> InKer pi x w).
  { intros w h. unfold InKer in *. rewrite h. exact hxz. }
  assert (kxz : forall w, InKer pi x w -> InKer pi z w).
  { intros w h. unfold InKer in *. rewrite h. symmetry. exact hxz. }
  split.
  - intros [hsx hall]. split.
    + exact (proj2 (proj1 (hall z hxz)) hsx).
    + intros w hw.
      exact (sameSig_trans pi w x z (hall w (kzx w hw)) (sameSig_symm pi z x (hall z hxz))).
  - intros [hsz hall].
    assert (hzx : InKer pi z x) by (unfold InKer in *; symmetry; exact hxz).
    split.
    + exact (proj2 (proj1 (hall x hzx)) hsz).
    + intros w hw.
      exact (sameSig_trans pi w z x (hall w (kxz w hw)) (sameSig_symm pi x z (hall x hzx))).
Qed.

End R0_3.

(* R0.3.R1 (BdyLayer-HO), T1(b)(c)(d), T2 (H_I-WD-U), T3(b) counterexample,
   T4 (H_I-SOL), T5 (CRPT-Horiz instance bridge): next increment / R2 block. Not stubbed. *)

(* ─ Mechanical rigor audit: each must print "Closed under the global context". ─ *)
Print Assumptions iter_fix.
Print Assumptions reaches_unique.
Print Assumptions obsEq_trans.
Print Assumptions fiber_compl_a.
Print Assumptions fiber_compl_b.
Print Assumptions reify_mono.
Print Assumptions convN_iff_conv.
Print Assumptions conv_closed.
Print Assumptions aspect_dich_disjoint.
Print Assumptions aspect_dich_exactly_one.
Print Assumptions ax_cov_kernel.
Print Assumptions depth_unique.
Print Assumptions horiz_ind_a.
Print Assumptions reachesFix_pi.
Print Assumptions hs_orbit_invariant.
Print Assumptions depth_step.
Print Assumptions hi_wd.

End CRPT.
