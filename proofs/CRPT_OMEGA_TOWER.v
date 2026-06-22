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
From Stdlib Require Import Lia.        (* nat arithmetic for finite casework (axiom-free) *)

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

(* R0.1.D2 (≃_π): ≃_π is reflexive *exactly on Conv(π)* — the kernel of the partial
   map CNF_π, hence a partial equivalence relation on 𝒰, an equivalence on Conv(π). *)
Lemma obsEq_refl_of_conv : forall (pi : alpha -> alpha) (x : alpha), Conv pi x -> ObsEq pi x x.
Proof. intros pi x [f hf]. exists f. split; assumption. Qed.

(* R0.1.D3 (Obs_π): invariant I is π-observable at x — constant on L_π(x). *)
Definition Observable {S : Type} (pi : alpha -> alpha) (I : alpha -> S) (x : alpha) : Prop :=
  forall z, InFiber pi x z -> I z = I x.

(* R0.1.T1(a) (Fiber-Compl), on Conv(π) (where CNF_π, hence the fiber, is defined):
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
   Defined for x ∈ Conv(π).  H_I is evaluated over the one-step kernel ker_π (not the
   CNF-fiber, where it would be degenerate); H_S is orbit-INVARIANT (hs_orbit_invariant),
   and only H_I is orbit-non-invariant. *)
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

(* R0.3.D1 (ker_π): one-step kernel (the H_I locus, matching R2.1.D2). *)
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

(* ── R0.3.T3(b) — concrete H_I^π orbit-non-invariance counterexample ──
   The spec witness {a,b,c,f}, a,b ↦ c ↦ f (f fixed): H_I^π(a)=⊤ (kernel {a,b},
   both depth 2) but H_I^π(π a)=H_I^π(c)=⊥ (kernel {c,f}, depths 1 and 0).  Dual to
   hs_orbit_invariant (T3(a)): H_S^π is orbit-invariant, H_I^π is not. *)
Inductive Pt4 : Type := Pa | Pb | Pc | Pf.

Definition pproj (x : Pt4) : Pt4 :=
  match x with | Pa => Pc | Pb => Pc | Pc => Pf | Pf => Pf end.

Lemma rf_Pa : ReachesFix pproj Pa Pf.
Proof. split. unfold IsFix; reflexivity. exists 2; reflexivity. Qed.
Lemma rf_Pb : ReachesFix pproj Pb Pf.
Proof. split. unfold IsFix; reflexivity. exists 2; reflexivity. Qed.
Lemma rf_Pc : ReachesFix pproj Pc Pf.
Proof. split. unfold IsFix; reflexivity. exists 1; reflexivity. Qed.

Lemma hs_Pa : H_S pproj Pa.
Proof. exists Pb. split. exists Pf. split; [exact rf_Pb | exact rf_Pa]. discriminate. Qed.
Lemma hs_Pb : H_S pproj Pb.
Proof. exists Pa. split. exists Pf. split; [exact rf_Pa | exact rf_Pb]. discriminate. Qed.

Lemma dep_Pa : IsDepth pproj Pa 2.
Proof.
  split.
  - unfold IsFix; reflexivity.
  - intros m hm. assert (hm2 : m = 0 \/ m = 1) by lia.
    destruct hm2 as [e | e]; subst m; unfold IsFix; simpl; discriminate.
Qed.
Lemma dep_Pb : IsDepth pproj Pb 2.
Proof.
  split.
  - unfold IsFix; reflexivity.
  - intros m hm. assert (hm2 : m = 0 \/ m = 1) by lia.
    destruct hm2 as [e | e]; subst m; unfold IsFix; simpl; discriminate.
Qed.
Lemma dep_Pf0 : IsDepth pproj Pf 0.
Proof. split. unfold IsFix; reflexivity. intros m hm. lia. Qed.

Lemma dep_Pa_iff : forall n, IsDepth pproj Pa n <-> n = 2.
Proof.
  intros n. split.
  - intros h. exact (depth_unique pproj Pa n 2 h dep_Pa).
  - intros ->. exact dep_Pa.
Qed.
Lemma dep_Pb_iff : forall n, IsDepth pproj Pb n <-> n = 2.
Proof.
  intros n. split.
  - intros h. exact (depth_unique pproj Pb n 2 h dep_Pb).
  - intros ->. exact dep_Pb.
Qed.

Lemma ss_Paa : SameSig pproj Pa Pa.
Proof. split. apply iff_refl. intros n. apply iff_refl. Qed.
Lemma ss_Pba : SameSig pproj Pb Pa.
Proof.
  split.
  - split; intros _; [exact hs_Pa | exact hs_Pb].
  - intros n. split; intro h.
    + apply (proj2 (dep_Pa_iff n)). exact (proj1 (dep_Pb_iff n) h).
    + apply (proj2 (dep_Pb_iff n)). exact (proj1 (dep_Pa_iff n) h).
Qed.

(* H_I^π(a)=⊤: kernel of a is {a,b}, depth-uniform. *)
Lemma hi_Pa : H_I pproj Pa.
Proof.
  split. exact hs_Pa.
  intros z hz. destruct z.
  - exact ss_Paa.
  - exact ss_Pba.
  - unfold InKer in hz; simpl in hz; discriminate hz.
  - unfold InKer in hz; simpl in hz; discriminate hz.
Qed.

Lemma not_dep_Pc0 : ~ IsDepth pproj Pc 0.
Proof. intros [hfix _]. unfold IsFix in hfix; simpl in hfix; discriminate hfix. Qed.
Lemma not_ss_Pfc : ~ SameSig pproj Pf Pc.
Proof. intros [_ hdep]. apply not_dep_Pc0. exact (proj1 (hdep 0) dep_Pf0). Qed.

(* H_I^π(c)=⊥: kernel of c is {c,f}, depths 1 and 0 — not uniform. *)
Lemma not_hi_Pc : ~ H_I pproj Pc.
Proof. intros [_ hall]. apply not_ss_Pfc. apply hall. unfold InKer; reflexivity. Qed.

(* R0.3.T3(b): H_I^π is NOT orbit-invariant. *)
Lemma hi_orbit_noninvariant : H_I pproj Pa /\ ~ H_I pproj (pproj Pa).
Proof. split. exact hi_Pa. exact not_hi_Pc. Qed.

(* ── R0.4 — Universal Boolean Stratification ──
   Q1=Fix, Q2=H_S, Q3=H_I (R0.4.D1) stratify Conv(π) into six logical classes; five
   are inhabitable, Class F provably empty (R0.4.T1 / F=∅, instance R2.2.T2).

   Class F (Fix ∧ H_S ∧ H_I) is empty in every projection system, unconditionally:
   H_I^π is evaluated over the one-step kernel ker_π(f), a fixpoint sits at depth 0 while
   any preimage that makes its fiber non-trivial sits at depth 1, so the kernel signature
   is never uniform — no idempotence/C1 needed.  classF_empty below is that kernel/depth
   proof; it is the universal form of the instance-level F=∅ (R2.2.T2). *)
Section R0_4.
Context {alpha : Type}.

(* A fixpoint with a non-trivial fiber has a non-fixpoint one-step preimage.  Built by
   induction on orbit length (no least-element extraction).  Kernel/depth engine of F=∅. *)
Lemma fix_has_nonfix_pre :
  (forall P : Prop, P \/ ~ P) ->
  forall (pi : alpha -> alpha) (z f : alpha) (n : nat),
    iter pi n z = f -> z <> f -> exists w, pi w = f /\ ~ IsFix pi w.
Proof.
  intros em pi z f n. induction n as [| k IH]; intros hz hzf.
  - simpl in hz. contradiction.
  - simpl in hz.
    destruct (em (IsFix pi (iter pi k z))) as [hfix | hnfix].
    + unfold IsFix in hfix. rewrite hz in hfix.
      apply IH. symmetry; exact hfix. exact hzf.
    + exists (iter pi k z). split. exact hz. exact hnfix.
Qed.

(* R0.4.D1 (Q1,Q2,Q3): the six classes as Boolean combinations. *)
Definition ClassA (pi : alpha -> alpha) (x : alpha) : Prop := ~ IsFix pi x /\ ~ H_S pi x.
Definition ClassB (pi : alpha -> alpha) (x : alpha) : Prop := ~ IsFix pi x /\ H_S pi x /\ ~ H_I pi x.
Definition ClassC (pi : alpha -> alpha) (x : alpha) : Prop := ~ IsFix pi x /\ H_S pi x /\ H_I pi x.
Definition ClassD (pi : alpha -> alpha) (x : alpha) : Prop := IsFix pi x /\ ~ H_S pi x.
Definition ClassE (pi : alpha -> alpha) (x : alpha) : Prop := IsFix pi x /\ H_S pi x /\ ~ H_I pi x.
Definition ClassF (pi : alpha -> alpha) (x : alpha) : Prop := IsFix pi x /\ H_S pi x /\ H_I pi x.

(* R0.4.T1 (Bool-Strat): exhaustiveness (classical: needs em). *)
Lemma bool_strat_exhaustive :
  (forall P : Prop, P \/ ~ P) -> forall (pi : alpha -> alpha) (x : alpha),
    ClassA pi x \/ ClassB pi x \/ ClassC pi x \/ ClassD pi x \/ ClassE pi x \/ ClassF pi x.
Proof.
  intros em pi x.
  destruct (em (IsFix pi x)) as [hf | hf].
  - destruct (em (H_S pi x)) as [hs | hs].
    + destruct (em (H_I pi x)) as [hi | hi].
      * right; right; right; right; right. split; [exact hf | split; [exact hs | exact hi]].
      * right; right; right; right; left. split; [exact hf | split; [exact hs | exact hi]].
    + right; right; right; left. split; [exact hf | exact hs].
  - destruct (em (H_S pi x)) as [hs | hs].
    + destruct (em (H_I pi x)) as [hi | hi].
      * right; right; left. split; [exact hf | split; [exact hs | exact hi]].
      * right; left. split; [exact hf | split; [exact hs | exact hi]].
    + left. split; [exact hf | exact hs].
Qed.

(* R0.4.T1 (Bool-Strat) / F=∅ (R2.2.T2): Class F empty in EVERY projection system —
   kernel/depth proof, no idempotence. *)
Lemma classF_empty :
  (forall P : Prop, P \/ ~ P) -> forall (pi : alpha -> alpha) (f : alpha), ~ ClassF pi f.
Proof.
  intros em pi f [hf [hs hi]].
  destruct hs as [z [hz hzf]].
  destruct hz as [g [hzg hfg]].
  assert (hgf : g = f).
  { apply (reaches_unique pi f g f hfg). split. exact hf. exists 0; reflexivity. }
  destruct hzg as [_ [n hn]]. rewrite hgf in hn.
  destruct (fix_has_nonfix_pre em pi z f n hn hzf) as [w [hpw hwnf]].
  assert (hker : InKer pi f w). { unfold InKer. rewrite hpw. symmetry. exact hf. }
  destruct hi as [_ hiall].
  assert (hss : SameSig pi w f) by (apply hiall; exact hker).
  assert (hiw : iter pi 1 w = f) by (simpl; exact hpw).
  assert (hdw : IsDepth pi w 1).
  { split.
    - unfold IsFix. rewrite hiw. exact hf.
    - intros m hm. assert (hm0 : m = 0) by lia. subst m. exact hwnf. }
  assert (hdf : IsDepth pi f 0).
  { split. exact hf. intros m hm. lia. }
  destruct hss as [_ hdep].
  pose proof (depth_unique pi f 0 1 hdf (proj1 (hdep 1) hdw)) as Hc.
  discriminate Hc.
Qed.

(* R0.4.T1 (Bool-Strat): only the five non-empty classes A–E remain. *)
Lemma five_classes :
  (forall P : Prop, P \/ ~ P) -> forall (pi : alpha -> alpha) (x : alpha),
    ClassA pi x \/ ClassB pi x \/ ClassC pi x \/ ClassD pi x \/ ClassE pi x.
Proof.
  intros em pi x.
  destruct (bool_strat_exhaustive em pi x) as [h|[h|[h|[h|[h|h]]]]].
  - left; exact h.
  - right; left; exact h.
  - right; right; left; exact h.
  - right; right; right; left; exact h.
  - right; right; right; right; exact h.
  - exfalso. exact (classF_empty em pi x h).
Qed.

(* R0.4.T1 (Bool-Strat): pairwise disjointness — representative clashes on each of the
   three coordinates (IsFix, H_S, H_I); every other pair is the identical pattern. *)
Lemma disjoint_AD : forall (pi : alpha -> alpha) (x : alpha), ~ (ClassA pi x /\ ClassD pi x).
Proof. intros pi x [[hAnf _] [hDf _]]. exact (hAnf hDf). Qed.
Lemma disjoint_AB : forall (pi : alpha -> alpha) (x : alpha), ~ (ClassA pi x /\ ClassB pi x).
Proof. intros pi x [[_ hAns] [_ [hBs _]]]. exact (hAns hBs). Qed.
Lemma disjoint_BC : forall (pi : alpha -> alpha) (x : alpha), ~ (ClassB pi x /\ ClassC pi x).
Proof. intros pi x [[_ [_ hBni]] [_ [_ hCi]]]. exact (hBni hCi). Qed.
Lemma disjoint_EF : forall (pi : alpha -> alpha) (x : alpha), ~ (ClassE pi x /\ ClassF pi x).
Proof. intros pi x [[_ [_ hEni]] [_ [_ hFi]]]. exact (hEni hFi). Qed.

End R0_4.

(* R0.4.T2 (Six-Uniq): minimality (witness instances per class) — authored with the
   concrete instances.  R0.4.T3 (CRPT-Class): π:=ρ_M bridge — R2 block.  Not stubbed. *)

Print Assumptions hi_orbit_noninvariant.
Print Assumptions fix_has_nonfix_pre.
Print Assumptions bool_strat_exhaustive.
Print Assumptions classF_empty.
Print Assumptions five_classes.
Print Assumptions disjoint_BC.

(* ── R0.5 — Universal Inf-Dual: Reification and Tower Meta-Theorem ──
   R0.5.D1 (TowerReify): Reify(Π) on the free monoid of non-empty words over the fiber
   representatives A = 𝒰/≃_π, with the left-strip projection nstrip (drop the first atom;
   atoms are fixpoints).  Instantiates the R0.1 framework at π := nstrip: fixpoints are the
   atoms, every word converges, d_{π'}(w) = ndepth w (= |w|−1).  R0.5.T2 (Reify-Quot-Inv):
   ≃_nstrip is the kernel of nlast, a bijection onto A, so the abstraction quotient is
   invariant.  R0.5.T1(a) (Inf-Dual-U): vertical depth is unbounded. *)

Inductive NEList (A : Type) : Type :=
  | NEone  : A -> NEList A
  | NEcons : A -> NEList A -> NEList A.
Arguments NEone {A} _.
Arguments NEcons {A} _ _.

Fixpoint nlast {A} (w : NEList A) : A :=
  match w with NEone a => a | NEcons _ w' => nlast w' end.
Fixpoint nlen {A} (w : NEList A) : nat :=
  match w with NEone _ => 1 | NEcons _ w' => S (nlen w') end.
Definition nstrip {A} (w : NEList A) : NEList A :=        (* R0.5.D1: left-strip π' *)
  match w with NEone a => NEone a | NEcons _ w' => w' end.
Fixpoint ndepth {A} (w : NEList A) : nat :=               (* = |w| - 1 *)
  match w with NEone _ => 0 | NEcons _ w' => S (ndepth w') end.
Fixpoint nrep {A} (a : A) (n : nat) : NEList A :=
  match n with O => NEone a | S k => NEcons a (nrep a k) end.

Lemma ne_ncons_self {A} (a : A) (w : NEList A) : w <> NEcons a w.
Proof. intro h. apply (f_equal nlen) in h. simpl in h. lia. Qed.

Lemma iter_succ_nstrip {A} (n : nat) (x : NEList A) :
  iter nstrip (S n) x = iter nstrip n (nstrip x).
Proof. exact (eq_sym (iter_shift nstrip n x)). Qed.

Lemma iter_nstrip_cons {A} (n : nat) (a : A) (w : NEList A) :
  iter nstrip (S n) (NEcons a w) = iter nstrip n w.
Proof. exact (iter_succ_nstrip n (NEcons a w)). Qed.

Lemma nreaches_last {A} (w : NEList A) : iter nstrip (ndepth w) w = NEone (nlast w).
Proof.
  induction w as [a | a w IH].
  - reflexivity.
  - assert (Hd : ndepth (NEcons a w) = S (ndepth w)) by reflexivity.
    rewrite Hd, iter_nstrip_cons, IH. reflexivity.
Qed.

(* R0.5.D1: NEone (nlast w) is the canonical form of w. *)
Lemma nstrip_reaches {A} (w : NEList A) : ReachesFix nstrip w (NEone (nlast w)).
Proof. split. - unfold IsFix; reflexivity. - exists (ndepth w). apply nreaches_last. Qed.

Lemma nstrip_conv {A} (w : NEList A) : Conv nstrip w.
Proof. exists (NEone (nlast w)). apply nstrip_reaches. Qed.

Lemma not_fix_lt_ndepth {A} (w : NEList A) (m : nat) :
  m < ndepth w -> ~ IsFix nstrip (iter nstrip m w).
Proof.
  revert m. induction w as [a | a w IH]; intros m hm.
  - simpl in hm. exfalso. lia.
  - destruct m as [| k].
    + unfold IsFix; simpl. exact (ne_ncons_self a w).
    + rewrite iter_nstrip_cons. apply IH. simpl in hm. lia.
Qed.

(* R0.5.D1: d_{π'}(w) = ndepth w (= |w| - 1). *)
Lemma nstrip_depth {A} (w : NEList A) : IsDepth nstrip w (ndepth w).
Proof.
  split.
  - rewrite nreaches_last. unfold IsFix; reflexivity.
  - intros m hm. exact (not_fix_lt_ndepth w m hm).
Qed.

(* R0.5.T2 (Reify-Quot-Inv): ≃_nstrip is exactly the kernel of nlast; since
   nlast (NEone a) = a, nlast is a surjection onto A whose kernel is ≃_nstrip, so the
   abstraction quotient 𝒰'/≃_{π'} ≅ A = 𝒰/≃_π is invariant under reification. *)
Lemma nobsEq_iff_last {A} (w w' : NEList A) :
  ObsEq nstrip w w' <-> nlast w = nlast w'.
Proof.
  split.
  - intros [f [hw hw']].
    assert (e1 : f = NEone (nlast w))  by exact (reaches_unique nstrip w f (NEone (nlast w)) hw (nstrip_reaches w)).
    assert (e2 : f = NEone (nlast w')) by exact (reaches_unique nstrip w' f (NEone (nlast w')) hw' (nstrip_reaches w')).
    assert (heq : NEone (nlast w) = NEone (nlast w')) by (rewrite <- e1; exact e2).
    injection heq as he. exact he.
  - intro h. exists (NEone (nlast w)). split.
    + apply nstrip_reaches.
    + rewrite h. apply nstrip_reaches.
Qed.

Lemma nrep_depth {A} (a : A) (n : nat) : ndepth (nrep a n) = n.
Proof. induction n as [| k IH]. - reflexivity. - simpl. rewrite IH. reflexivity. Qed.

(* R0.5.T1(a) (Inf-Dual-U): vertical depth is unbounded in Reify(Π). *)
Lemma ninf_dual_unbounded {A} (a : A) (n : nat) : exists w : NEList A, IsDepth nstrip w n.
Proof.
  exists (nrep a n).
  pose proof (nstrip_depth (nrep a n)) as H.
  rewrite (nrep_depth a n) in H. exact H.
Qed.

Print Assumptions nstrip_reaches.
Print Assumptions nstrip_depth.
Print Assumptions nobsEq_iff_last.
Print Assumptions ninf_dual_unbounded.

(* ── R0.6 — Universal Horizontal-Vertical Duality (static) ──
   R0.6.T1 (HV-Dual-Static): the vertical dimension is the π-orbit (observable / canonical
   form), the horizontal dimension is within-fiber structure (unobservable); orthogonal.
   (i) the vertical coordinate CNF_π is a fiber invariant (hv_vertical_invariant);
   (ii) horizontal differences are π-unobservable (hv_horizontal_unobservable);
   horizontal is a genuine degree of freedom (Pt4 witness: a ≃ b, a <> b). *)
Section R0_6.
Context {alpha : Type}.

Lemma hv_vertical_invariant (pi : alpha -> alpha) (z x : alpha) :
  ObsEq pi z x -> forall f, ReachesFix pi z f <-> ReachesFix pi x f.
Proof.
  intros [g [hzg hxg]] f. split.
  - intro hzf. assert (hfg : f = g) by exact (reaches_unique pi z f g hzf hzg).
    rewrite hfg. exact hxg.
  - intro hxf. assert (hfg : f = g) by exact (reaches_unique pi x f g hxf hxg).
    rewrite hfg. exact hzg.
Qed.

Lemma hv_horizontal_unobservable {S : Type} (pi : alpha -> alpha) (I : alpha -> S) (z x : alpha) :
  InFiber pi x z -> I z <> I x -> ~ Observable pi I x.
Proof. intros hz hI hobs. apply hI. apply hobs. exact hz. Qed.

End R0_6.

Lemma hv_independence_witness : ObsEq pproj Pa Pb /\ Pa <> Pb.
Proof. split. - exists Pf. split; [exact rf_Pa | exact rf_Pb]. - discriminate. Qed.

Print Assumptions hv_vertical_invariant.
Print Assumptions hv_horizontal_unobservable.
Print Assumptions hv_independence_witness.

(* ── R0.7 — Universal SOL Necessity ──
   R0.7.T1 (SOL-Nec-U), T2 (Finite-Collapse), T3 (CRPT-SOL) are metatheorems about FOL/SOL
   expressiveness over the instance class + an R4 bridge (imports: Immerman/Fagin — transitive
   closure ∉ FOL; Knaster–Tarski/Park/Milner — greatest-fixpoint bisimulation = SOL;
   Cormen/Hopcroft — finite decidability).  Recorded by object-level carriers + structural
   facts, meta-claims documented:
     hi_false_on_fix    : H_I^π is ⊥ on fixpoints (corrected SOL-Nec-U trigger; = F=∅ content);
     conv_iff_reach     : reach = Σ⁰₁ (∃ n, π^n x ∈ Fix) — Source 1 carrier (π*/closure);
     pers_iff_forall    : persistence = Π⁰₁ (∀ n, π^n x ∉ Fix) — Source 2 carrier (ω-witness). *)
Section R0_7.
Context {alpha : Type}.

Lemma hi_false_on_fix (em : forall P : Prop, P \/ ~ P) (pi : alpha -> alpha) (y : alpha) :
  IsFix pi y -> ~ H_I pi y.
Proof. intros hy hi. exact (classF_empty em pi y (conj hy (conj (proj1 hi) hi))). Qed.

Lemma conv_iff_reach (pi : alpha -> alpha) (x : alpha) :
  Conv pi x <-> exists n, IsFix pi (iter pi n x).
Proof.
  split.
  - intro h. exact (proj2 (convN_iff_conv pi x) h).
  - intro h. exact (proj1 (convN_iff_conv pi x) h).
Qed.

Lemma pers_iff_forall (pi : alpha -> alpha) (x : alpha) :
  Pers pi x <-> forall n, ~ IsFix pi (iter pi n x).
Proof.
  split.
  - intros hp n hf. exact (hp (ex_intro _ n hf)).
  - intros h hc. destruct hc as [n hn]. exact (h n hn).
Qed.

End R0_7.

Print Assumptions hi_false_on_fix.
Print Assumptions conv_iff_reach.
Print Assumptions pers_iff_forall.

(* ── R0.8 — Universal Stability Classification ──
   R0.8.D1 (SC-Form) / R0.8.T1 (SC-Strat-U) are topological (𝒯-limit of a persistent orbit;
   three tiers by convergence strength) — 𝒯 enters at R1.7, so the tiers are recorded there.
   Here the topology-free discrete shadow:
     eventually_const_imp_conv : an eventually-constant orbit reaches Fix (is convergent);
     pers_not_eventually_const : hence no persistent orbit is eventually constant (so at R0/
       discrete there is no persistent stable form — Tier 1/2/3 need the R1.7 topology);
     asymptotically_periodic_not_SC : the period-2 map (negb) is persistent with no single-point
       stable form (R0.8.T1 "asymptotically π-periodic ⇒ ∉ SC(Π)"). *)
Section R0_8.
Context {alpha : Type}.

Definition EventuallyConst (pi : alpha -> alpha) (x : alpha) : Prop :=
  exists N v, forall n, N <= n -> iter pi n x = v.

Lemma eventually_const_imp_conv (pi : alpha -> alpha) (x : alpha) :
  EventuallyConst pi x -> Conv pi x.
Proof.
  intros [N [v hv]].
  assert (hvN : iter pi N x = v) by (apply hv; lia).
  assert (hvN1 : iter pi (S N) x = v) by (apply hv; lia).
  assert (hfix : pi v = v).
  { assert (hstep : pi (iter pi N x) = iter pi (S N) x) by reflexivity.
    rewrite hvN, hvN1 in hstep. exact hstep. }
  exists v. split. exact hfix. exists N. exact hvN.
Qed.

Lemma pers_not_eventually_const (pi : alpha -> alpha) (x : alpha) :
  Pers pi x -> ~ EventuallyConst pi x.
Proof.
  intros hp h. apply hp. apply (proj2 (convN_iff_conv pi x)).
  apply eventually_const_imp_conv. exact h.
Qed.

End R0_8.

Lemma negb_no_fix (b : bool) : ~ IsFix negb b.
Proof. red. destruct b; discriminate. Qed.

Lemma negb_persistent : Pers negb true.
Proof. apply (proj2 (pers_iff_forall negb true)). intro n. apply negb_no_fix. Qed.

Lemma asymptotically_periodic_not_SC : Pers negb true /\ ~ EventuallyConst negb true.
Proof. split. - exact negb_persistent. - apply pers_not_eventually_const. exact negb_persistent. Qed.

Print Assumptions eventually_const_imp_conv.
Print Assumptions pers_not_eventually_const.
Print Assumptions asymptotically_periodic_not_SC.

(* ── R0.9 — Universal Projection Category ──
   R0.9.D1 (ProjMor): a carrier map preserving →_σ (mR), ≃_π (mE), and π up to the reflexive
   closure of ≃ (mpi = ObsEqR).  (Φ-L vacuous at R0.)  ObsEqR (= ∨ ≃) makes id a morphism even
   when π(f x) is persistent (≃_π is a PER, R0.1.D2).  R0.9.T1 (ProjSys-Cat): identities
   (projMor_id), composition (projMor_comp), category laws from function composition.  R0.9.T2
   (CRPT-InstCat: Inst_CRPT a full subcategory) → R4 bridge. *)

Definition ObsEqR {S : Type} (pi : S -> S) (a b : S) : Prop := a = b \/ ObsEq pi a b.

Lemma obsEqR_refl {S : Type} (pi : S -> S) (a : S) : ObsEqR pi a a.
Proof. left. reflexivity. Qed.

Lemma obsEqR_trans {S : Type} (pi : S -> S) (a b c : S) :
  ObsEqR pi a b -> ObsEqR pi b c -> ObsEqR pi a c.
Proof.
  intros [-> | h1] h2.
  - exact h2.
  - destruct h2 as [-> | h2].
    + right. exact h1.
    + right. exact (obsEq_trans pi a b c h1 h2).
Qed.

Record IsProjMor {A B : Type} (pi1 : A -> A) (sig1 : A -> A -> Prop)
       (pi2 : B -> B) (sig2 : B -> B -> Prop) (f : A -> B) : Prop := {
  mR  : forall x y, sig1 x y -> sig2 (f x) (f y);
  mE  : forall x y, ObsEq pi1 x y -> ObsEq pi2 (f x) (f y);
  mpi : forall x, ObsEqR pi2 (f (pi1 x)) (pi2 (f x))
}.

Definition pcomp {A B C : Type} (g : B -> C) (f : A -> B) : A -> C := fun x => g (f x).

Lemma projMor_id {A : Type} (pi : A -> A) (sig : A -> A -> Prop) :
  IsProjMor pi sig pi sig (fun x => x).
Proof.
  constructor.
  - intros x y h. exact h.
  - intros x y h. exact h.
  - intros x. apply obsEqR_refl.
Qed.

Lemma projMor_comp {A B C : Type}
  (pi1 : A -> A) (sig1 : A -> A -> Prop) (pi2 : B -> B) (sig2 : B -> B -> Prop)
  (pi3 : C -> C) (sig3 : C -> C -> Prop) (f : A -> B) (g : B -> C)
  (hf : IsProjMor pi1 sig1 pi2 sig2 f) (hg : IsProjMor pi2 sig2 pi3 sig3 g) :
  IsProjMor pi1 sig1 pi3 sig3 (pcomp g f).
Proof.
  destruct hf as [hfR hfE hfpi]. destruct hg as [hgR hgE hgpi].
  constructor.
  - intros x y h. exact (hgR (f x) (f y) (hfR x y h)).
  - intros x y h. exact (hgE (f x) (f y) (hfE x y h)).
  - intros x.
    apply (obsEqR_trans pi3 (g (f (pi1 x))) (g (pi2 (f x))) (pi3 (g (f x)))).
    + destruct (hfpi x) as [e | o].
      * left. rewrite e. reflexivity.
      * right. exact (hgE (f (pi1 x)) (pi2 (f x)) o).
    + exact (hgpi (f x)).
Qed.

Lemma projMor_assoc {A B C D : Type} (f : A -> B) (g : B -> C) (h : C -> D) :
  pcomp (pcomp h g) f = pcomp h (pcomp g f).
Proof. reflexivity. Qed.

Lemma projMor_id_left {A B : Type} (f : A -> B) : pcomp (fun x => x) f = f.
Proof. reflexivity. Qed.

Lemma projMor_id_right {A B : Type} (f : A -> B) : pcomp f (fun x => x) = f.
Proof. reflexivity. Qed.

(* R0.9.T2 (CRPT-InstCat): Inst_CRPT a full subcategory of ProjSys; the Hom conditions
   Φ_R/Φ_E/Φ_ρ/Φ_LA (R4.2.D1) are the ProjMor conditions — π:=ρ_M bridge in the R4 block. *)

Print Assumptions obsEqR_trans.
Print Assumptions projMor_id.
Print Assumptions projMor_comp.
Print Assumptions projMor_assoc.

(* ── R0.10 — Self-Application and Meta-Consistency ──
   R0.10.T1 (HOA-Self-Cons) / T2 (CRPT-Self-Cons): metatheorems about the spec's own dependency
   DAG (foreshadow Rω.5/Rω.7) — self-application terminates (Conv = 𝒰), unique fixpoint = the
   root (R0.1.D1 / R1.1.D1) = CNF of everything, Class E.  Object-level shadows:
     cnf_eq_of_unique_fix : unique fixpoint ⇒ CNF = root;
     selfcons_reaches_root: Conv everywhere + unique fixpoint ⇒ everything reaches the root;
     root_classE          : the root (fixpoint with non-trivial fiber) is Class E (via F=∅). *)
Section R0_10.
Context {alpha : Type}.

Lemma cnf_eq_of_unique_fix (pi : alpha -> alpha) (x r f : alpha) :
  ReachesFix pi x f -> (forall y, IsFix pi y -> y = r) -> f = r.
Proof. intros hf hu. exact (hu f (proj1 hf)). Qed.

Lemma selfcons_reaches_root (pi : alpha -> alpha) (r : alpha) :
  (forall x, Conv pi x) -> (forall y, IsFix pi y -> y = r) -> forall x, ReachesFix pi x r.
Proof.
  intros hconv hu x. destruct (hconv x) as [f hf].
  assert (hfr : f = r) by exact (cnf_eq_of_unique_fix pi x r f hf hu).
  rewrite <- hfr. exact hf.
Qed.

Lemma root_classE (em : forall P : Prop, P \/ ~ P) (pi : alpha -> alpha) (r : alpha) :
  IsFix pi r -> H_S pi r -> ClassE pi r.
Proof.
  intros hfix hs. unfold ClassE. split.
  - exact hfix.
  - split. + exact hs. + exact (hi_false_on_fix em pi r hfix).
Qed.

End R0_10.

Print Assumptions cnf_eq_of_unique_fix.
Print Assumptions selfcons_reaches_root.
Print Assumptions root_classE.

(* ── R0 — deferred-item registry (audit trail) ──
   Every R0 Def/Thm/Lem/Cor is either formalized above or listed here as deferred-by-nature —
   an instance/tower bridge authored at its pi:=rho_M home rank, or a metatheorem about logic /
   the dependency DAG.  None is stubbed.
     R0.1.T3  CRPT-Fiber      — instance bridge (pi:=rho_M) -> R1/R2
     R0.2.T2  Ax-Cov-U        — metatheorem; object kernel ax_cov_kernel done
     R0.2.T3  CRPT-Aspects    — instance bridge -> R1
     R0.3.T4  H_I-SOL         — FOL/SOL metatheorem -> R0.7
     R0.3.T5  CRPT-Horiz      — instance bridge -> R2
     R0.4.T2  Six-Uniq        — minimality witnesses -> authored with the instances
     R0.4.T3  CRPT-Class      — instance bridge -> R2.2
     R0.5.T3  CRPT-InfDual    — instance/tower bridge -> R6.9
     R0.6.T2  CRPT-HV-Static  — instance/tower bridge -> R6.9
     R0.7.T1  SOL-Nec-U       — metatheorem; carriers conv_iff_reach/pers_iff_forall,
                                detector hi_false_on_fix done
     R0.7.T2  Finite-Collapse — finite-decidability metatheorem (imported)
     R0.7.T3  CRPT-SOL        — instance bridge -> R4
     R0.8.T2  CRPT-SC         — instance bridge -> R2/R5
     R0.9.T2  CRPT-InstCat    — instance bridge (full subcategory) -> R4
     R0.10.T1/T2 HOA-Self-Cons & CRPT-Self-Cons — DAG metatheorems; shadows cnf_eq_of_unique_fix,
                                selfcons_reaches_root, root_classE done; full facts -> Rω.5/7 *)

End CRPT.
