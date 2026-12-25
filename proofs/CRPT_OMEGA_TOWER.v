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

(* ═══ PRELIMINARIES — generic finite combinatorics (used by SC4-EP/R2.3, OC/R5, decidability) ═══ *)

(* Finite pigeonhole: any g : nat -> nat mapping {0..N+1} into {0..N} has a collision a<b<=N+1 with
   g a = g b.  The bridge from a finite symbolic orbit to eventual periodicity. *)
Theorem pigeonhole (em : forall P : Prop, P \/ ~ P) :
  forall (N : nat) (g : nat -> nat), (forall i, i <= N + 1 -> g i <= N) ->
    exists a b, a < b /\ b <= N + 1 /\ g a = g b.
Proof.
  intro N. induction N as [| N ih]; intros g hb.
  - pose proof (hb 0 ltac:(lia)) as h0. pose proof (hb 1 ltac:(lia)) as h1.
    exists 0, 1. split; [ lia | split; [ lia | lia ] ].
  - destruct (em (exists j, j <= N + 1 /\ g j = g (N + 2))) as [hyes | hno].
    + destruct hyes as [j [hj hgj]]. exists j, (N + 2). split; [ lia | split; [ lia | exact hgj ] ].
    + assert (hgN2 : g (N + 2) <= S N) by (apply hb; lia).
      assert (hb' : forall i, i <= N + 1 -> (if Nat.ltb (g i) (g (N + 2)) then g i else g i - 1) <= N).
      { intros i hi. assert (hgi : g i <= S N) by (apply hb; lia).
        destruct (Nat.ltb (g i) (g (N + 2))) eqn:E.
        - apply Nat.ltb_lt in E. lia.
        - apply Nat.ltb_ge in E. lia. }
      destruct (ih (fun i => if Nat.ltb (g i) (g (N + 2)) then g i else g i - 1) hb')
        as [a [b [hab [hbN hg']]]].
      assert (hgaN : g a <= S N) by (apply hb; lia).
      assert (hgbN : g b <= S N) by (apply hb; lia).
      assert (hnea : g a <> g (N + 2)) by (intro h; apply hno; exists a; split; [ lia | exact h ]).
      assert (hneb : g b <> g (N + 2)) by (intro h; apply hno; exists b; split; [ lia | exact h ]).
      exists a, b. split; [ lia | split; [ lia | ] ].
      cbv beta in hg'.
      destruct (Nat.ltb (g a) (g (N + 2))) eqn:Ea; destruct (Nat.ltb (g b) (g (N + 2))) eqn:Eb;
        simpl in hg'.
      * apply Nat.ltb_lt in Ea. apply Nat.ltb_lt in Eb. lia.
      * apply Nat.ltb_lt in Ea. apply Nat.ltb_ge in Eb. lia.
      * apply Nat.ltb_ge in Ea. apply Nat.ltb_lt in Eb. lia.
      * apply Nat.ltb_ge in Ea. apply Nat.ltb_ge in Eb. lia.
Qed.

(* Bounded linear search: boundedSearch P start fuel = the least k >= start with P k = true within fuel
   steps, else start+fuel.  With a decidable predicate this computes a witness without choice (SC4-EP). *)
Fixpoint boundedSearch (P : nat -> bool) (start fuel : nat) : nat :=
  match fuel with
  | O => start
  | S f => if P start then start else boundedSearch P (S start) f
  end.

Theorem boundedSearch_finds (P : nat -> bool) :
  forall fuel start, (exists k, start <= k /\ k < start + fuel /\ P k = true) ->
    P (boundedSearch P start fuel) = true /\ boundedSearch P start fuel < start + fuel.
Proof.
  induction fuel as [| f ih]; intros start [k [hsk [hkf hpk]]].
  - exfalso. lia.
  - simpl. destruct (P start) eqn:Eps.
    + split; [ exact Eps | lia ].
    + assert (hne : start <> k) by (intro he; subst k; rewrite Eps in hpk; discriminate).
      destruct (ih (S start)) as [hp hlt].
      * exists k. split; [ lia | split; [ lia | exact hpk ] ].
      * split; [ exact hp | lia ].
Qed.

(* Well-ordering principle (classical): every non-empty predicate on nat has a least witness.  Used for
   minima of non-decidable predicates — e.g. the minimal eventual period (CPD, R3.5). *)
Theorem natWellOrder (em : forall P : Prop, P \/ ~ P) (P : nat -> Prop) :
  (exists n, P n) -> exists m, P m /\ forall k, k < m -> ~ P k.
Proof.
  intro hex.
  assert (H : forall b n, n <= b -> P n -> exists m, P m /\ forall k, k < m -> ~ P k).
  { intro b. induction b as [| b ih]; intros n hnb hn.
    - exists n. split; [ exact hn | intros k hk hpk; lia ].
    - destruct (em (exists k, k <= b /\ P k)) as [[k [hkb hk]] | hnk].
      + exact (ih k hkb hk).
      + exists n. split; [ exact hn | intros k hk hpk; apply hnk; exists k; split; [ lia | exact hpk ] ]. }
  destruct hex as [n hn]. exact (H n n (Nat.le_refl n) hn).
Qed.

(* ═══ RANK R0 — THE UNIVERSAL PROJECTION FRAMEWORK ═══ *)

(* ── R0.1 — Projection Systems and Fibers ──
   The universal layer: the one operation (`Min-Interp`, R1.1.R5) that every
   rank instantiates.  Developed on a carrier [Carrier] with projection [projection]. *)

Section R0_1.
Context {Carrier : Type}.

(* R0.1.D1 (ProjectionSystem): iterated projection π^n. *)
Fixpoint iterate (projection : Carrier -> Carrier) (n : nat) (x : Carrier) : Carrier :=
  match n with
  | O    => x
  | S k  => projection (iterate projection k x)
  end.

(* R0.1.D1: x ∈ Fix(π)  ⟺  π(x) = x. *)
Definition IsFixpoint (projection : Carrier -> Carrier) (x : Carrier) : Prop := projection x = x.

(* a fixpoint absorbs all further iteration. *)
Lemma iterate_fixpoint : forall (projection : Carrier -> Carrier) (x : Carrier),
  IsFixpoint projection x -> forall n, iterate projection n x = x.
Proof.
  intros projection x h n. induction n as [| k IH]; simpl.
  - reflexivity.
  - rewrite IH. exact h.
Qed.

(* self-contained nat arithmetic (no external library). *)
Lemma add0 : forall n : nat, n + 0 = n.
Proof. induction n as [| k IH]; simpl; [reflexivity | rewrite IH; reflexivity]. Qed.

Lemma add_succ_r : forall n m : nat, n + S m = S (n + m).
Proof. intros n m. induction n as [| k IH]; simpl; [reflexivity | rewrite IH; reflexivity]. Qed.

(* additive laws of iteration (both associations; no commutativity needed). *)
Lemma iterate_add_l : forall (projection : Carrier -> Carrier) (n m : nat) (x : Carrier),
  iterate projection (n + m) x = iterate projection m (iterate projection n x).
Proof.
  intros projection n m x. induction m as [| k IH]; simpl.
  - rewrite add0. reflexivity.
  - rewrite add_succ_r. simpl. rewrite IH. reflexivity.
Qed.

Lemma iterate_add_r : forall (projection : Carrier -> Carrier) (n m : nat) (x : Carrier),
  iterate projection (n + m) x = iterate projection n (iterate projection m x).
Proof.
  intros projection n m x. induction n as [| k IH]; simpl.
  - reflexivity.
  - rewrite IH. reflexivity.
Qed.

(* R0.1.D1 (CNF_π): the orbit of x reaches the fixpoint f (CNF_π(x) = f).
   A relation, because CNF_π exists only on IsConvergent(π) (R0.2). *)
Definition ReachesFixpoint (projection : Carrier -> Carrier) (x f : Carrier) : Prop :=
  IsFixpoint projection f /\ exists n, iterate projection n x = f.

(* R0.2 (IsConvergent), anticipated: x convergent ⟺ CNF_π(x) exists. *)
Definition IsConvergent (projection : Carrier -> Carrier) (x : Carrier) : Prop := exists f, ReachesFixpoint projection x f.

(* CNF_π is single-valued (π deterministic). *)
Lemma reaches_unique : forall (projection : Carrier -> Carrier) (x f g : Carrier),
  ReachesFixpoint projection x f -> ReachesFixpoint projection x g -> f = g.
Proof.
  intros projection x f g [hff [n hn]] [hgg [m hm]].
  assert (e1 : iterate projection (n + m) x = f).
  { rewrite iterate_add_l, hn. apply (iterate_fixpoint projection f hff). }
  assert (e2 : iterate projection (n + m) x = g).
  { rewrite iterate_add_r, hm. apply (iterate_fixpoint projection g hgg). }
  transitivity (iterate projection (n + m) x).
  - symmetry. exact e1.
  - exact e2.
Qed.

(* R0.1.D2 (≃_π): observable equivalence — both orbits reach a common fixpoint. *)
Definition ObservableEquivalence (projection : Carrier -> Carrier) (x y : Carrier) : Prop :=
  exists f, ReachesFixpoint projection x f /\ ReachesFixpoint projection y f.

(* R0.1.D2 (L_π): fiber membership  z ∈ L_π(x)  ⟺  CNF_π(z) = CNF_π(x). *)
Definition InFiber (projection : Carrier -> Carrier) (x z : Carrier) : Prop := ObservableEquivalence projection z x.

Lemma observableEquivalence_symm : forall (projection : Carrier -> Carrier) (x : Carrier) y, ObservableEquivalence projection x y -> ObservableEquivalence projection y x.
Proof. intros projection x y [f [hx hy]]. exists f. split; assumption. Qed.

Lemma observableEquivalence_trans : forall (projection : Carrier -> Carrier) (x : Carrier) y z, ObservableEquivalence projection x y -> ObservableEquivalence projection y z -> ObservableEquivalence projection x z.
Proof.
  intros projection x y z [f [hxf hyf]] [g [hyg hzg]].
  assert (Hfg : f = g) by exact (reaches_unique projection y f g hyf hyg).
  exists f. split.
  - exact hxf.
  - rewrite Hfg. exact hzg.
Qed.

(* R0.1.D2 (≃_π): ≃_π is reflexive *exactly on IsConvergent(π)* — the kernel of the partial
   map CNF_π, hence a partial equivalence relation on 𝒰, an equivalence on IsConvergent(π). *)
Lemma observableEquivalence_refl_of_convergent : forall (projection : Carrier -> Carrier) (x : Carrier), IsConvergent projection x -> ObservableEquivalence projection x x.
Proof. intros projection x [f hf]. exists f. split; assumption. Qed.

(* R0.1.D3 (Obs_π): invariant I is π-observable at x — constant on L_π(x). *)
Definition Observable {S : Type} (projection : Carrier -> Carrier) (I : Carrier -> S) (x : Carrier) : Prop :=
  forall z, InFiber projection x z -> I z = I x.

(* R0.1.T1(a) (Fiber-Compl), on IsConvergent(π) (where CNF_π, hence the fiber, is defined):
   L_π(x) = {x}  ⟺  every invariant is π-observable at x. *)
Lemma fiber_completeness_a : forall (projection : Carrier -> Carrier) (x : Carrier),
  (forall z, InFiber projection x z -> z = x)
  <-> (forall (S : Type) (I : Carrier -> S), Observable projection I x).
Proof.
  intros projection x. split.
  - intros htriv S I z hz. rewrite (htriv z hz). reflexivity.
  - intros hall z hz. exact (hall Carrier (fun w => w) z hz).
Qed.

(* R0.1.T1(b) (Fiber-Compl): nontrivial fiber ⟺ some invariant π-unobservable.
   Forward witness = the spec's P_z(w) := (z = w). *)
Lemma fiber_completeness_b : forall (projection : Carrier -> Carrier) (x : Carrier),
  (exists z, InFiber projection x z /\ z <> x)
  <-> (exists (S : Type) (I : Carrier -> S) (z : Carrier), InFiber projection x z /\ I z <> I x).
Proof.
  intros projection x. split.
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
Lemma fiber_completeness_c : forall (S : Type) projection (I : Carrier -> S) x,
  Observable projection I x <-> (forall z, InFiber projection x z -> I z = I x).
Proof. intros. split; intro H; exact H. Qed.

(* R0.1.T4 (Global-Quot-Fact): global observability on Conv(π) is equivalent
   to factorization through the canonical-form representatives. *)
Lemma global_quotient_factorization : forall (S : Type) projection (I : Carrier -> S),
  (forall x, IsConvergent projection x -> Observable projection I x) <->
  exists g : Carrier -> S, forall x f, ReachesFixpoint projection x f -> I x = g f.
Proof.
  intros S projection I. split.
  - intros Hall. exists I. intros x f Hxf.
    assert (Hx : IsConvergent projection x) by (exists f; exact Hxf).
    destruct Hxf as [Hfix Hsteps].
    assert (Hff : ReachesFixpoint projection f f).
    { split; [exact Hfix | exists 0; reflexivity]. }
    specialize (Hall x Hx f (ex_intro _ f (conj Hff (conj Hfix Hsteps)))).
    symmetry. exact Hall.
  - intros [g Hfactor] x Hx z Hz.
    destruct Hz as [f [Hzf Hxf]].
    rewrite (Hfactor z f Hzf).
    symmetry. exact (Hfactor x f Hxf).
Qed.

(* R0.1.T2 (Reify-Mono): fibers monotone under refinement.
   π₁ finer than π₂ (≃_{π₁} ⊆ ≃_{π₂})  ⟹  L_{π₁}(x) ⊆ L_{π₂}(x). *)
Lemma reify_monotone : forall (pi1 pi2 : Carrier -> Carrier),
  (forall a b, ObservableEquivalence pi1 a b -> ObservableEquivalence pi2 a b) ->
  forall x z, InFiber pi1 x z -> InFiber pi2 x z.
Proof. intros pi1 pi2 hfiner x z hz. exact (hfiner z x hz). Qed.

End R0_1.

(* R0.1.D1 (ProjectionSystem): the projection system Π = (𝒰, π, →_σ) packaged. *)
Record ProjectionSystem : Type := {
  Carrier  : Type;
  projection : Carrier -> Carrier;
  structural : Carrier -> Carrier -> Prop;
  nonempty   : inhabited Carrier
}.

(* R0.1.R1 (Fiber-InfoComp, Remark): fiber = information compression (commentary).
   R0.1.T3 (CRPT-Fiber): the π:=ρ_M instance bridge, discharged by instantiation of the universal R0.1
   fiber theory at ρ_M (R1). *)

(* ── R0.2 — Universal Orbit Fate Classification ──
   The pre-axiomatic partition 𝒰 = IsConvergent(π) ∐ IsPersistent(π).  Disjointness and the
   π-closure of IsConvergent are constructive; *exhaustiveness is classical* (spec:
   "follows from excluded middle"), so it takes EM as an explicit hypothesis —
   keeping Print Assumptions at "Closed under the global context". *)
Section R0_2.
Context {Carrier : Type}.

(* R0.2.D1 (IsConvergent): convergent — ∃ n, π^n(x) ∈ Fix(π). *)
Definition ConvergentInSteps (projection : Carrier -> Carrier) (x : Carrier) : Prop := exists n, IsFixpoint projection (iterate projection n x).

(* R0.2.D1 (IsPersistent): persistent — IsPersistent(π) := 𝒰 \ IsConvergent(π). *)
Definition IsPersistent (projection : Carrier -> Carrier) (x : Carrier) : Prop := ~ ConvergentInSteps projection x.

(* the fate form agrees with the R0.1 reaches-a-fixpoint form IsConvergent. *)
Lemma convergentInSteps_iff_convergent : forall (projection : Carrier -> Carrier) (x : Carrier), ConvergentInSteps projection x <-> IsConvergent projection x.
Proof.
  intros projection x. split.
  - intros [n hn]. exists (iterate projection n x). split; [ exact hn | exists n; reflexivity ].
  - intros [f [hf [n hn]]]. exists n. rewrite hn. exact hf.
Qed.

(* π^k(π x) = π(π^k x) — projection commutes with iteration (shift). *)
Lemma iterate_shift : forall (projection : Carrier -> Carrier) (k : nat) (x : Carrier),
  iterate projection k (projection x) = projection (iterate projection k x).
Proof.
  intros projection k x. induction k as [| j ih]; simpl; [ reflexivity | rewrite ih; reflexivity ].
Qed.

(* R0.2.L1 (IsConvergent-Closed): IsConvergent(π) is closed under π. *)
Lemma convergent_closed : forall (projection : Carrier -> Carrier) (x : Carrier), ConvergentInSteps projection x -> ConvergentInSteps projection (projection x).
Proof.
  intros projection x [n hn]. exists n. unfold IsFixpoint in *.
  assert (hA : iterate projection n (projection x) = iterate projection n x) by (rewrite iterate_shift; exact hn).
  rewrite hA. exact hn.
Qed.

(* R0.2.T1 (Aspect-Dich): disjointness (constructive). *)
Lemma aspect_dichotomy_disjoint : forall (projection : Carrier -> Carrier) (x : Carrier), ~ (ConvergentInSteps projection x /\ IsPersistent projection x).
Proof. intros projection x [hc hp]. exact (hp hc). Qed.

(* R0.2.T1 (Aspect-Dich): exhaustiveness (classical; EM explicit). *)
Lemma aspect_dichotomy_exhaustive :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (x : Carrier), ConvergentInSteps projection x \/ IsPersistent projection x.
Proof. intros em projection x. exact (em (ConvergentInSteps projection x)). Qed.

Lemma aspect_dichotomy_exactly_one :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (x : Carrier),
  (ConvergentInSteps projection x \/ IsPersistent projection x) /\ ~ (ConvergentInSteps projection x /\ IsPersistent projection x).
Proof. intros em projection x. split; [ exact (em (ConvergentInSteps projection x)) | intros [hc hp]; exact (hp hc) ]. Qed.

(* R0.2.T2 (Ax-Cov-U): metatheorem (about axiomatizations); formalizable kernel =
   the exhaustive dichotomy + convergent_closed (π never crosses IsConvergent→IsPersistent, so the
   interface needs →_σ).  "Three families necessary" is meta-level methodology,
   realized by R1's PA-* families (CRPT-Aspects). *)
Lemma axiom_coverage_kernel :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (x : Carrier), ConvergentInSteps projection x \/ IsPersistent projection x.
Proof. intros em projection x. exact (em (ConvergentInSteps projection x)). Qed.

End R0_2.

(* R0.2.R1 (Asp-PreAx, Remark): the dichotomy is pre-axiomatic — proofs use no
   projection-system axiom (only EM).  R0.2.T3 (CRPT-Aspects, Derived): the
   instance theorem π := ρ_M (IsConvergent = ↓_M, IsPersistent = ∞_M), discharged by instantiation of
   the universal R0.2 predicates at ρ_M (R1). *)

(* ── R0.3 — Universal Horizon Predicates ──
   Defined for x ∈ IsConvergent(π).  InvariantHorizon is evaluated over the one-step kernel ker_π (not the
   CNF-fiber, where it would be degenerate); StructuralHorizon is orbit-INVARIANT (structuralHorizon_orbit_invariant),
   and only InvariantHorizon is orbit-non-invariant. *)
Section R0_3.
Context {Carrier : Type}.

(* R0.3.D1 (H_S^π): structural ramification |L_π(x)| > 1. *)
Definition StructuralHorizon (projection : Carrier -> Carrier) (x : Carrier) : Prop := exists z, InFiber projection x z /\ z <> x.

(* R0.3.D1 (d_π, relational): least k with π^k(x) ∈ Fix(π). *)
Definition IsOrbitDepth (projection : Carrier -> Carrier) (x : Carrier) (n : nat) : Prop :=
  IsFixpoint projection (iterate projection n x) /\ forall m, m < n -> ~ IsFixpoint projection (iterate projection m x).

Lemma orbitDepth_unique : forall (projection : Carrier -> Carrier) (x : Carrier) (n m : nat),
  IsOrbitDepth projection x n -> IsOrbitDepth projection x m -> n = m.
Proof.
  intros projection x n m [hnf hnl] [hmf hml].
  destruct (Nat.lt_trichotomy n m) as [h | [h | h]].
  - exfalso. exact (hml n h hnf).
  - exact h.
  - exfalso. exact (hnl m h hmf).
Qed.

(* R0.3.D1 (H_O^π): depth-boundary horizon d_π(x)=1 (the boundary layer ∂Conv(π)); the third
   independent horizon (orbit-depth), distinct from the ramification dimensions H_S^π/H_I^π. *)
Definition DepthHorizon (projection : Carrier -> Carrier) (x : Carrier) : Prop := IsOrbitDepth projection x 1.

(* R0.3.D1 (ker_π): one-step kernel. *)
Definition InKernel (projection : Carrier -> Carrier) (x z : Carrier) : Prop := projection z = projection x.

(* R0.3.D1 (H_K^π): the kernel (one-step) structural horizon |ker_π(x)| > 1 — π is non-injective
   at π(x) (x has a one-step branch-sibling).  The branch-locus ramification, distinct from the
   canonical-fiber StructuralHorizon (H_S^π, total collapse): H_K^π refines H_S^π
   (kernelHorizon_imp_structuralHorizon), strictly (Pt3), and is orbit-non-invariant (Pt3).  This
   is the locus the invariant horizon, the orbit signature, and the six-class are built over, and
   the universal form of the CRPT instance H_S (R2.1.D1, |ρ_M⁻¹(ρ_M(x))| > 1). *)
Definition KernelHorizon (projection : Carrier -> Carrier) (x : Carrier) : Prop := exists z, InKernel projection x z /\ z <> x.

(* sig_π(x) := (H_K^π(x), d_π(x)) comparison used by InvariantHorizon and the six-class. *)
Definition SameStructuralSignature (projection : Carrier -> Carrier) (x z : Carrier) : Prop :=
  (KernelHorizon projection x <-> KernelHorizon projection z) /\ forall n, IsOrbitDepth projection x n <-> IsOrbitDepth projection z n.

(* R0.3.D1 (H_I^π): H_K^π(x) and every kernel-sibling shares x's structural signature — precondition
   and quantifier locus agree (both the one-step kernel), specializing to the CRPT H_I (R2.1.D2). *)
Definition InvariantHorizon (projection : Carrier -> Carrier) (x : Carrier) : Prop :=
  KernelHorizon projection x /\ forall z, InKernel projection x z -> SameStructuralSignature projection z x.

(* R0.3.T1(a) (Horiz-Ind): H_S^π(x) ⟺ some invariant is π-unobservable at x. *)
Lemma horizon_indicatopo_a : forall (projection : Carrier -> Carrier) (x : Carrier),
  StructuralHorizon projection x <-> (exists (S : Type) (I : Carrier -> S) (z : Carrier), InFiber projection x z /\ I z <> I x).
Proof. intros projection x. unfold StructuralHorizon. exact (fiber_completeness_b projection x). Qed.

(* an orbit and its one-step tail reach the same fixpoints. *)
Lemma reachesFixpoint_projection : forall (projection : Carrier -> Carrier) (x f : Carrier),
  ReachesFixpoint projection x f <-> ReachesFixpoint projection (projection x) f.
Proof.
  intros projection x f. split.
  - intros [hf [n hn]]. split. exact hf. destruct n as [| k].
    + exists 0. simpl. simpl in hn. rewrite hn. exact hf.
    + exists k. rewrite (iterate_shift projection k x). simpl in hn. exact hn.
  - intros [hf [m hm]]. split. exact hf.
    exists (S m). simpl. rewrite <- (iterate_shift projection m x). exact hm.
Qed.

(* the canonical fiber is constant along an orbit. *)
Lemma observableEquivalence_projection : forall (projection : Carrier -> Carrier) (z x : Carrier),
  ObservableEquivalence projection z x <-> ObservableEquivalence projection z (projection x).
Proof.
  intros projection z x. split.
  - intros [f [hz hx]]. exists f. split. exact hz. exact (proj1 (reachesFixpoint_projection projection x f) hx).
  - intros [f [hz hx]]. exists f. split. exact hz. exact (proj2 (reachesFixpoint_projection projection x f) hx).
Qed.

(* a one-step kernel-sibling is a canonical-fiber sibling: for convergent x, InKernel x z -> InFiber x z. *)
Lemma inKernel_imp_inFiber : forall (projection : Carrier -> Carrier) (x z : Carrier),
  IsConvergent projection x -> InKernel projection x z -> InFiber projection x z.
Proof.
  intros projection x z [f hxf] hxz.
  assert (hzf : ReachesFixpoint projection z f).
  { apply (proj2 (reachesFixpoint_projection projection z f)).
    unfold InKernel in hxz. rewrite hxz. exact (proj1 (reachesFixpoint_projection projection x f) hxf). }
  exists f. split. exact hzf. exact hxf.
Qed.

(* R0.3 (Ram-Refine): kernel ramification refines fiber ramification — H_K^π(x) -> H_S^π(x) on
   IsConvergent(π); the converse fails (Pt3), so H_K^π ⊊ H_S^π. *)
Lemma kernelHorizon_imp_structuralHorizon : forall (projection : Carrier -> Carrier) (x : Carrier),
  IsConvergent projection x -> KernelHorizon projection x -> StructuralHorizon projection x.
Proof.
  intros projection x hx [z [hxz hzx]].
  exists z. split. exact (inKernel_imp_inFiber projection x z hx hxz). exact hzx.
Qed.

(* R0.3.T3(a): H_S^π is ORBIT-INVARIANT for x ∈ IsConvergent(π). *)
Lemma structuralHorizon_orbit_invariant : (forall P : Prop, P \/ ~ P) ->
  forall (projection : Carrier -> Carrier) (x : Carrier), IsConvergent projection x -> (StructuralHorizon projection x <-> StructuralHorizon projection (projection x)).
Proof.
  intros em projection x hx.
  assert (hxpi : InFiber projection (projection x) x).
  { destruct hx as [f hf]. exists f. split. exact hf. exact (proj1 (reachesFixpoint_projection projection x f) hf). }
  split.
  - intros [z [hz hzx]].
    assert (hz' : InFiber projection (projection x) z) by exact (proj1 (observableEquivalence_projection projection z x) hz).
    destruct (em (z = projection x)) as [hzpi | hzpi].
    + exists x. split. exact hxpi. intro hxeq. apply hzx. rewrite hzpi. symmetry. exact hxeq.
    + exists z. split; assumption.
  - intros [z [hz hzpix]].
    assert (hz' : InFiber projection x z) by exact (proj2 (observableEquivalence_projection projection z x) hz).
    destruct (em (z = x)) as [hzx | hzx].
    + exists (projection x). split. exact (observableEquivalence_symm projection x (projection x) hxpi).
      intro hpixeq. apply hzpix. rewrite hzx. symmetry. exact hpixeq.
    + exists z. split; assumption.
Qed.

(* R0.3.T3(c): d_π strictly orbit-monotone — d_π(π x) = d_π(x) − 1. *)
Lemma orbitDepth_step : forall (projection : Carrier -> Carrier) (x : Carrier) (n : nat),
  IsOrbitDepth projection x (S n) -> IsOrbitDepth projection (projection x) n.
Proof.
  intros projection x n [hf hl]. split.
  - rewrite (iterate_shift projection n x). exact hf.
  - intros m hm hcon. rewrite (iterate_shift projection m x) in hcon.
    exact (hl (S m) (le_n_S _ _ hm) hcon).
Qed.

(* SameStructuralSignature is an equivalence relation. *)
Lemma sameStructuralSignature_symm : forall (projection : Carrier -> Carrier) (x z : Carrier),
  SameStructuralSignature projection x z -> SameStructuralSignature projection z x.
Proof.
  intros projection x z [h1 h2]. split.
  - split; [ exact (proj2 h1) | exact (proj1 h1) ].
  - intro n. destruct (h2 n) as [f g]. split; [ exact g | exact f ].
Qed.

Lemma sameStructuralSignature_trans : forall (projection : Carrier -> Carrier) (x y z : Carrier),
  SameStructuralSignature projection x y -> SameStructuralSignature projection y z -> SameStructuralSignature projection x z.
Proof.
  intros projection x y z [a1 a2] [b1 b2]. split.
  - split; [ intro h; exact (proj1 b1 (proj1 a1 h)) | intro h; exact (proj2 a1 (proj2 b1 h)) ].
  - intro n. destruct (a2 n) as [af ag]. destruct (b2 n) as [bf bg].
    split; [ intro h; exact (bf (af h)) | intro h; exact (ag (bg h)) ].
Qed.

(* R0.3.T2 (InvariantHorizon-WD-U): H_I^π is well-defined — constant on each kernel. *)
Lemma invariantHorizon_well_defined : forall (projection : Carrier -> Carrier) (x z : Carrier),
  InKernel projection x z -> (InvariantHorizon projection x <-> InvariantHorizon projection z).
Proof.
  intros projection x z hxz.
  assert (kzx : forall w, InKernel projection z w -> InKernel projection x w).
  { intros w h. unfold InKernel in *. rewrite h. exact hxz. }
  assert (kxz : forall w, InKernel projection x w -> InKernel projection z w).
  { intros w h. unfold InKernel in *. rewrite h. symmetry. exact hxz. }
  split.
  - intros [hsx hall]. split.
    + exact (proj2 (proj1 (hall z hxz)) hsx).
    + intros w hw.
      exact (sameStructuralSignature_trans projection w x z (hall w (kzx w hw)) (sameStructuralSignature_symm projection z x (hall z hxz))).
  - intros [hsz hall].
    assert (hzx : InKernel projection z x) by (unfold InKernel in *; symmetry; exact hxz).
    split.
    + exact (proj2 (proj1 (hall x hzx)) hsz).
    + intros w hw.
      exact (sameStructuralSignature_trans projection w z x (hall w (kxz w hw)) (sameStructuralSignature_symm projection x z (hall x hzx))).
Qed.

End R0_3.

(* R0.3.T4 (InvariantHorizon-SOL): a FOL/SOL expressiveness metatheorem.
   R0.3.T5 (CRPT-Horiz): the projection:=ρ_M instance bridge (discharged by instantiation of the
   universal R0.3 predicates at ρ_M, in R2). *)

(* ─ Mechanical rigor audit: each must print "Closed under the global context". ─ *)
Print Assumptions iterate_fixpoint.
Print Assumptions reaches_unique.
Print Assumptions observableEquivalence_trans.
Print Assumptions fiber_completeness_a.
Print Assumptions fiber_completeness_b.
Print Assumptions fiber_completeness_c.
Print Assumptions global_quotient_factorization.
Print Assumptions reify_monotone.
Print Assumptions convergentInSteps_iff_convergent.
Print Assumptions convergent_closed.
Print Assumptions aspect_dichotomy_disjoint.
Print Assumptions aspect_dichotomy_exactly_one.
Print Assumptions axiom_coverage_kernel.
Print Assumptions orbitDepth_unique.
Print Assumptions horizon_indicatopo_a.
Print Assumptions reachesFixpoint_projection.
Print Assumptions structuralHorizon_orbit_invariant.
Print Assumptions inKernel_imp_inFiber.
Print Assumptions kernelHorizon_imp_structuralHorizon.
Print Assumptions orbitDepth_step.
Print Assumptions invariantHorizon_well_defined.

(* ── R0.3.T3(b) — concrete H_I^π orbit-non-invariance counterexample ──
   The spec witness {a,b,c,f}, a,b ↦ c ↦ f (f fixed): H_I^π(a)=⊤ (kernel {a,b},
   both depth 2) but H_I^π(π a)=H_I^π(c)=⊥ (kernel {c,f}, depths 1 and 0).  Dual to
   structuralHorizon_orbit_invariant (T3(a)): H_S^π is orbit-invariant, H_I^π is not. *)
Inductive Pt4 : Type := Pa | Pb | Pc | Pf.

Definition pprojection (x : Pt4) : Pt4 :=
  match x with | Pa => Pc | Pb => Pc | Pc => Pf | Pf => Pf end.

Lemma reachesFixpoint_Pa : ReachesFixpoint pprojection Pa Pf.
Proof. split. unfold IsFixpoint; reflexivity. exists 2; reflexivity. Qed.
Lemma reachesFixpoint_Pb : ReachesFixpoint pprojection Pb Pf.
Proof. split. unfold IsFixpoint; reflexivity. exists 2; reflexivity. Qed.
Lemma reachesFixpoint_Pc : ReachesFixpoint pprojection Pc Pf.
Proof. split. unfold IsFixpoint; reflexivity. exists 1; reflexivity. Qed.

Lemma structuralHorizon_Pa : StructuralHorizon pprojection Pa.
Proof. exists Pb. split. exists Pf. split; [exact reachesFixpoint_Pb | exact reachesFixpoint_Pa]. discriminate. Qed.
Lemma structuralHorizon_Pb : StructuralHorizon pprojection Pb.
Proof. exists Pa. split. exists Pf. split; [exact reachesFixpoint_Pa | exact reachesFixpoint_Pb]. discriminate. Qed.

(* H_K^π(a)=⊤: the one-step kernel of a is {a,b} (both ↦ c). *)
Lemma kernelHorizon_Pa : KernelHorizon pprojection Pa.
Proof. exists Pb. split. unfold InKernel; reflexivity. discriminate. Qed.
Lemma kernelHorizon_Pb : KernelHorizon pprojection Pb.
Proof. exists Pa. split. unfold InKernel; reflexivity. discriminate. Qed.

Lemma depth_Pa : IsOrbitDepth pprojection Pa 2.
Proof.
  split.
  - unfold IsFixpoint; reflexivity.
  - intros m hm. assert (hm2 : m = 0 \/ m = 1) by lia.
    destruct hm2 as [e | e]; subst m; unfold IsFixpoint; simpl; discriminate.
Qed.
Lemma depth_Pb : IsOrbitDepth pprojection Pb 2.
Proof.
  split.
  - unfold IsFixpoint; reflexivity.
  - intros m hm. assert (hm2 : m = 0 \/ m = 1) by lia.
    destruct hm2 as [e | e]; subst m; unfold IsFixpoint; simpl; discriminate.
Qed.
Lemma depth_Pf0 : IsOrbitDepth pprojection Pf 0.
Proof. split. unfold IsFixpoint; reflexivity. intros m hm. lia. Qed.

Lemma depth_Pa_iff : forall n, IsOrbitDepth pprojection Pa n <-> n = 2.
Proof.
  intros n. split.
  - intros h. exact (orbitDepth_unique pprojection Pa n 2 h depth_Pa).
  - intros ->. exact depth_Pa.
Qed.
Lemma depth_Pb_iff : forall n, IsOrbitDepth pprojection Pb n <-> n = 2.
Proof.
  intros n. split.
  - intros h. exact (orbitDepth_unique pprojection Pb n 2 h depth_Pb).
  - intros ->. exact depth_Pb.
Qed.

Lemma sameStructuralSignature_Paa : SameStructuralSignature pprojection Pa Pa.
Proof. split. apply iff_refl. intros n. apply iff_refl. Qed.
Lemma sameStructuralSignature_Pba : SameStructuralSignature pprojection Pb Pa.
Proof.
  split.
  - split; intros _; [exact kernelHorizon_Pa | exact kernelHorizon_Pb].
  - intros n. split; intro h.
    + apply (proj2 (depth_Pa_iff n)). exact (proj1 (depth_Pb_iff n) h).
    + apply (proj2 (depth_Pb_iff n)). exact (proj1 (depth_Pa_iff n) h).
Qed.

(* H_I^π(a)=⊤: kernel of a is {a,b}, depth-uniform. *)
Lemma invariantHorizon_Pa : InvariantHorizon pprojection Pa.
Proof.
  split. exact kernelHorizon_Pa.
  intros z hz. destruct z.
  - exact sameStructuralSignature_Paa.
  - exact sameStructuralSignature_Pba.
  - unfold InKernel in hz; simpl in hz; discriminate hz.
  - unfold InKernel in hz; simpl in hz; discriminate hz.
Qed.

Lemma not_depth_Pc0 : ~ IsOrbitDepth pprojection Pc 0.
Proof. intros [hfix _]. unfold IsFixpoint in hfix; simpl in hfix; discriminate hfix. Qed.
Lemma not_sameStructuralSignature_Pfc : ~ SameStructuralSignature pprojection Pf Pc.
Proof. intros [_ hdep]. apply not_depth_Pc0. exact (proj1 (hdep 0) depth_Pf0). Qed.

(* H_I^π(c)=⊥: kernel of c is {c,f}, depths 1 and 0 — not uniform. *)
Lemma not_invariantHorizon_Pc : ~ InvariantHorizon pprojection Pc.
Proof. intros [_ hall]. apply not_sameStructuralSignature_Pfc. apply hall. unfold InKernel; reflexivity. Qed.

(* R0.3.T3(b): H_I^π is NOT orbit-invariant. *)
Lemma invariantHorizon_orbit_noninvariant : InvariantHorizon pprojection Pa /\ ~ InvariantHorizon pprojection (pprojection Pa).
Proof. split. exact invariantHorizon_Pa. exact not_invariantHorizon_Pc. Qed.

(* ── R0.3 (Ram-Refine strictness) + T3 — H_K^π vs H_S^π on the linear orbit x→y→z ──
   The chain x ↦ y ↦ z (z fixed), x the UNIQUE one-step preimage of y, separates the two
   ramifications: x shares the canonical fiber {x,y,z} (H_S^π(x)=⊤) yet has no one-step
   branch-sibling (H_K^π(x)=⊥).  Witnesses both the strictness of kernelHorizon_imp_structuralHorizon
   (H_K^π ⊊ H_S^π) and the orbit-non-invariance of H_K^π (⊥ at x, ⊤ at π x = y, ker_π(y)={y,z}). *)
Inductive Pt3 : Type := Px | Py | Pz.

Definition qprojection (x : Pt3) : Pt3 :=
  match x with | Px => Py | Py => Pz | Pz => Pz end.

Lemma reachesFixpoint_Px : ReachesFixpoint qprojection Px Pz.
Proof. split. unfold IsFixpoint; reflexivity. exists 2; reflexivity. Qed.
Lemma reachesFixpoint_Py : ReachesFixpoint qprojection Py Pz.
Proof. split. unfold IsFixpoint; reflexivity. exists 1; reflexivity. Qed.

(* H_S^π(x)=⊤: the canonical fiber of x is {x,y,z} (the sibling y ≃_π x). *)
Lemma structuralHorizon_Px : StructuralHorizon qprojection Px.
Proof. exists Py. split. exists Pz. split; [exact reachesFixpoint_Py | exact reachesFixpoint_Px]. discriminate. Qed.

(* H_K^π(x)=⊥: x is the UNIQUE one-step preimage of qprojection x = y. *)
Lemma not_kernelHorizon_Px : ~ KernelHorizon qprojection Px.
Proof.
  intros [w [hw hwx]]. destruct w; unfold InKernel in hw; simpl in hw.
  - apply hwx; reflexivity.
  - discriminate hw.
  - discriminate hw.
Qed.

(* H_K^π(y)=⊤: ker_π(y) = {y,z} (both ↦ z). *)
Lemma kernelHorizon_Py : KernelHorizon qprojection Py.
Proof. exists Pz. split. unfold InKernel; reflexivity. discriminate. Qed.

(* R0.3 (Ram-Refine, strictness): H_K^π ⊊ H_S^π. *)
Lemma structuralHorizon_strictly_weaker : StructuralHorizon qprojection Px /\ ~ KernelHorizon qprojection Px.
Proof. split. exact structuralHorizon_Px. exact not_kernelHorizon_Px. Qed.

(* R0.3.T3 (H-Orbit-NonInv): H_K^π is orbit-non-invariant — ⊥ at x, ⊤ at qprojection x. *)
Lemma kernelHorizon_orbit_noninvariant : ~ KernelHorizon qprojection Px /\ KernelHorizon qprojection (qprojection Px).
Proof. split. exact not_kernelHorizon_Px. exact kernelHorizon_Py. Qed.

(* ── R0.4 — Universal Boolean Stratification ──
   Q1=Fix, Q2=StructuralHorizon, Q3=InvariantHorizon (R0.4.D1) stratify IsConvergent(π) into six logical classes; five
   are inhabitable, Class F provably empty (R0.4.T1 / F=∅, instance R2.2.T2).

   Class F (Fix ∧ StructuralHorizon ∧ InvariantHorizon) is empty in every projection system, unconditionally:
   H_I^π is evaluated over the one-step kernel ker_π(f), a fixpoint sits at depth 0 while
   any preimage that makes its fiber non-trivial sits at depth 1, so the kernel signature
   is never uniform — no idempotence/C1 needed.  classF_empty below is that kernel/depth
   proof; it is the universal form of the instance-level F=∅ (R2.2.T2). *)
Section R0_4.
Context {Carrier : Type}.

(* A fixpoint with a non-trivial fiber has a non-fixpoint one-step preimage.  Built by
   induction on orbit length (no least-element extraction).  Kernel/depth engine of F=∅. *)
Lemma fixpoint_has_nonfixpoint_preimage :
  (forall P : Prop, P \/ ~ P) ->
  forall (projection : Carrier -> Carrier) (z f : Carrier) (n : nat),
    iterate projection n z = f -> z <> f -> exists w, projection w = f /\ ~ IsFixpoint projection w.
Proof.
  intros em projection z f n. induction n as [| k IH]; intros hz hzf.
  - simpl in hz. contradiction.
  - simpl in hz.
    destruct (em (IsFixpoint projection (iterate projection k z))) as [hfix | hnfix].
    + unfold IsFixpoint in hfix. rewrite hz in hfix.
      apply IH. symmetry; exact hfix. exact hzf.
    + exists (iterate projection k z). split. exact hz. exact hnfix.
Qed.

(* R0.4.D1 (Q1,Q2,Q3): the six classes as Boolean combinations.  Q2 = H_K^π (one-step branch
   ramification, KernelHorizon): "siblings" are the kernel-siblings the CRPT six-class R2.2 classifies. *)
Definition ClassA (projection : Carrier -> Carrier) (x : Carrier) : Prop := ~ IsFixpoint projection x /\ ~ KernelHorizon projection x.
Definition ClassB (projection : Carrier -> Carrier) (x : Carrier) : Prop := ~ IsFixpoint projection x /\ KernelHorizon projection x /\ ~ InvariantHorizon projection x.
Definition ClassC (projection : Carrier -> Carrier) (x : Carrier) : Prop := ~ IsFixpoint projection x /\ KernelHorizon projection x /\ InvariantHorizon projection x.
Definition ClassD (projection : Carrier -> Carrier) (x : Carrier) : Prop := IsFixpoint projection x /\ ~ KernelHorizon projection x.
Definition ClassE (projection : Carrier -> Carrier) (x : Carrier) : Prop := IsFixpoint projection x /\ KernelHorizon projection x /\ ~ InvariantHorizon projection x.
Definition ClassF (projection : Carrier -> Carrier) (x : Carrier) : Prop := IsFixpoint projection x /\ KernelHorizon projection x /\ InvariantHorizon projection x.

(* R0.4.T1 (Bool-Strat): exhaustiveness (classical: needs em). *)
Lemma boolean_stratification_exhaustive :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (x : Carrier),
    ClassA projection x \/ ClassB projection x \/ ClassC projection x \/ ClassD projection x \/ ClassE projection x \/ ClassF projection x.
Proof.
  intros em projection x.
  destruct (em (IsFixpoint projection x)) as [hf | hf].
  - destruct (em (KernelHorizon projection x)) as [hs | hs].
    + destruct (em (InvariantHorizon projection x)) as [hi | hi].
      * right; right; right; right; right. split; [exact hf | split; [exact hs | exact hi]].
      * right; right; right; right; left. split; [exact hf | split; [exact hs | exact hi]].
    + right; right; right; left. split; [exact hf | exact hs].
  - destruct (em (KernelHorizon projection x)) as [hs | hs].
    + destruct (em (InvariantHorizon projection x)) as [hi | hi].
      * right; right; left. split; [exact hf | split; [exact hs | exact hi]].
      * right; left. split; [exact hf | split; [exact hs | exact hi]].
    + left. split; [exact hf | exact hs].
Qed.

(* R0.4.T1 (Bool-Strat) / F=∅ (R2.2.T2): Class F empty in EVERY projection system — a fixpoint
   f has depth 0, but H_K^π(f) is a one-step kernel-sibling z with π z = f, a non-fixpoint of
   depth 1, so H_I^π(f) (kernel signature-uniformity) is false.  Direct kernel/depth proof. *)
Lemma classF_empty :
  forall (projection : Carrier -> Carrier) (f : Carrier), ~ ClassF projection f.
Proof.
  intros projection f [hf [_hk hi]].
  destruct hi as [[z [hzk hzf]] hiall].
  assert (hpz : projection z = f). { unfold InKernel in hzk. rewrite hzk. exact hf. }
  assert (hznf : ~ IsFixpoint projection z).
  { intro h. unfold IsFixpoint in h. apply hzf. rewrite <- hpz. symmetry. exact h. }
  assert (hss : SameStructuralSignature projection z f) by (apply hiall; exact hzk).
  assert (hiz : iterate projection 1 z = f) by (simpl; exact hpz).
  assert (hdz : IsOrbitDepth projection z 1).
  { split.
    - unfold IsFixpoint. rewrite hiz. exact hf.
    - intros m hm. assert (hm0 : m = 0) by lia. subst m. exact hznf. }
  assert (hdf : IsOrbitDepth projection f 0).
  { split. exact hf. intros m hm. lia. }
  destruct hss as [_ hdep].
  pose proof (orbitDepth_unique projection f 0 1 hdf (proj1 (hdep 1) hdz)) as Hc.
  discriminate Hc.
Qed.

(* R0.4.T1 / F=∅, fiber path — the STRONGER statement: a fixpoint with a non-trivial canonical
   fiber (H_S^π, weaker than H_K^π since H_K^π ⊆ H_S^π) plus kernel-signature-uniformity is
   already impossible.  The fiber-sibling is walked back along its orbit to a depth-1 one-step
   kernel preimage of f.  Subsumes classF_empty; both ramification paths yield F=∅. *)
Lemma classF_empty_fiber :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (f : Carrier),
    IsFixpoint projection f -> StructuralHorizon projection f -> InvariantHorizon projection f -> False.
Proof.
  intros em projection f hf hs hi.
  destruct hs as [z [hz hzf]].
  destruct hz as [g [hzg hfg]].
  assert (hgf : g = f).
  { apply (reaches_unique projection f g f hfg). split. exact hf. exists 0; reflexivity. }
  destruct hzg as [_ [n hn]]. rewrite hgf in hn.
  destruct (fixpoint_has_nonfixpoint_preimage em projection z f n hn hzf) as [w [hpw hwnf]].
  assert (hker : InKernel projection f w). { unfold InKernel. rewrite hpw. symmetry. exact hf. }
  destruct hi as [_ hiall].
  assert (hss : SameStructuralSignature projection w f) by (apply hiall; exact hker).
  assert (hiw : iterate projection 1 w = f) by (simpl; exact hpw).
  assert (hdw : IsOrbitDepth projection w 1).
  { split.
    - unfold IsFixpoint. rewrite hiw. exact hf.
    - intros m hm. assert (hm0 : m = 0) by lia. subst m. exact hwnf. }
  assert (hdf : IsOrbitDepth projection f 0).
  { split. exact hf. intros m hm. lia. }
  destruct hss as [_ hdep].
  pose proof (orbitDepth_unique projection f 0 1 hdf (proj1 (hdep 1) hdw)) as Hc.
  discriminate Hc.
Qed.

(* R0.3 (Ram-Refine, converse on Fix): IsFixpoint f -> H_S^π(f) -> H_K^π(f).  A fixpoint with a
   non-trivial canonical fiber has, by the orbit-walk, a depth-1 one-step preimage (kernel-sibling).
   The converse to kernelHorizon_imp_structuralHorizon fails off Fix(π) (Pt3). *)
Lemma fixpoint_structuralHorizon_imp_kernelHorizon :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (f : Carrier),
    IsFixpoint projection f -> StructuralHorizon projection f -> KernelHorizon projection f.
Proof.
  intros em projection f hf hs.
  destruct hs as [z [hz hzf]].
  destruct hz as [g [hzg hfg]].
  assert (hgf : g = f).
  { apply (reaches_unique projection f g f hfg). split. exact hf. exists 0; reflexivity. }
  destruct hzg as [_ [n hn]]. rewrite hgf in hn.
  destruct (fixpoint_has_nonfixpoint_preimage em projection z f n hn hzf) as [w [hpw hwnf]].
  exists w. split.
  - unfold InKernel. rewrite hpw. symmetry. exact hf.
  - intro hwf. subst w. apply hwnf. exact hf.
Qed.

(* R0.4.T1 (Bool-Strat): only the five non-empty classes A–E remain. *)
Lemma five_classes :
  (forall P : Prop, P \/ ~ P) -> forall (projection : Carrier -> Carrier) (x : Carrier),
    ClassA projection x \/ ClassB projection x \/ ClassC projection x \/ ClassD projection x \/ ClassE projection x.
Proof.
  intros em projection x.
  destruct (boolean_stratification_exhaustive em projection x) as [h|[h|[h|[h|[h|h]]]]].
  - left; exact h.
  - right; left; exact h.
  - right; right; left; exact h.
  - right; right; right; left; exact h.
  - right; right; right; right; exact h.
  - exfalso. exact (classF_empty projection x h).
Qed.

(* R0.4.T1 (Bool-Strat): pairwise disjointness — representative clashes on each of the
   three coordinates (IsFixpoint, KernelHorizon, InvariantHorizon); every other pair is the identical pattern. *)
Lemma disjoint_AD : forall (projection : Carrier -> Carrier) (x : Carrier), ~ (ClassA projection x /\ ClassD projection x).
Proof. intros projection x [[hAnf _] [hDf _]]. exact (hAnf hDf). Qed.
Lemma disjoint_AB : forall (projection : Carrier -> Carrier) (x : Carrier), ~ (ClassA projection x /\ ClassB projection x).
Proof. intros projection x [[_ hAns] [_ [hBs _]]]. exact (hAns hBs). Qed.
Lemma disjoint_BC : forall (projection : Carrier -> Carrier) (x : Carrier), ~ (ClassB projection x /\ ClassC projection x).
Proof. intros projection x [[_ [_ hBni]] [_ [_ hCi]]]. exact (hBni hCi). Qed.
Lemma disjoint_EF : forall (projection : Carrier -> Carrier) (x : Carrier), ~ (ClassE projection x /\ ClassF projection x).
Proof. intros projection x [[_ [_ hEni]] [_ [_ hFi]]]. exact (hEni hFi). Qed.

End R0_4.

(* R0.4.T2 (Six-Uniq): the per-class inhabitation witnesses (the concrete instances, R2.2 occupancy).
   R0.4.T3 (CRPT-Class): the π:=ρ_M bridge to the six-class partition, discharged by instantiation at ρ_M (R2.2). *)

Print Assumptions invariantHorizon_orbit_noninvariant.
Print Assumptions structuralHorizon_strictly_weaker.
Print Assumptions kernelHorizon_orbit_noninvariant.
Print Assumptions fixpoint_has_nonfixpoint_preimage.
Print Assumptions fixpoint_structuralHorizon_imp_kernelHorizon.
Print Assumptions boolean_stratification_exhaustive.
Print Assumptions classF_empty.
Print Assumptions classF_empty_fiber.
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

Lemma iterate_succ_nstrip {A} (n : nat) (x : NEList A) :
  iterate nstrip (S n) x = iterate nstrip n (nstrip x).
Proof. exact (eq_sym (iterate_shift nstrip n x)). Qed.

Lemma iterate_nstrip_cons {A} (n : nat) (a : A) (w : NEList A) :
  iterate nstrip (S n) (NEcons a w) = iterate nstrip n w.
Proof. exact (iterate_succ_nstrip n (NEcons a w)). Qed.

Lemma nreaches_last {A} (w : NEList A) : iterate nstrip (ndepth w) w = NEone (nlast w).
Proof.
  induction w as [a | a w IH].
  - reflexivity.
  - assert (Hd : ndepth (NEcons a w) = S (ndepth w)) by reflexivity.
    rewrite Hd, iterate_nstrip_cons, IH. reflexivity.
Qed.

(* R0.5.D1: NEone (nlast w) is the canonical form of w. *)
Lemma nstrip_reaches {A} (w : NEList A) : ReachesFixpoint nstrip w (NEone (nlast w)).
Proof. split. - unfold IsFixpoint; reflexivity. - exists (ndepth w). apply nreaches_last. Qed.

Lemma nstrip_convergent {A} (w : NEList A) : IsConvergent nstrip w.
Proof. exists (NEone (nlast w)). apply nstrip_reaches. Qed.

Lemma not_fixpoint_lt_ndepth {A} (w : NEList A) (m : nat) :
  m < ndepth w -> ~ IsFixpoint nstrip (iterate nstrip m w).
Proof.
  revert m. induction w as [a | a w IH]; intros m hm.
  - simpl in hm. exfalso. lia.
  - destruct m as [| k].
    + unfold IsFixpoint; simpl. exact (ne_ncons_self a w).
    + rewrite iterate_nstrip_cons. apply IH. simpl in hm. lia.
Qed.

(* R0.5.D1: d_{π'}(w) = ndepth w (= |w| - 1). *)
Lemma nstrip_depth {A} (w : NEList A) : IsOrbitDepth nstrip w (ndepth w).
Proof.
  split.
  - rewrite nreaches_last. unfold IsFixpoint; reflexivity.
  - intros m hm. exact (not_fixpoint_lt_ndepth w m hm).
Qed.

(* R0.5.T2 (Reify-Quot-Inv): ≃_nstrip is exactly the kernel of nlast; since
   nlast (NEone a) = a, nlast is a surjection onto A whose kernel is ≃_nstrip, so the
   abstraction quotient 𝒰'/≃_{π'} ≅ A = 𝒰/≃_π is invariant under reification. *)
Lemma nobservableEquivalence_iff_last {A} (w w' : NEList A) :
  ObservableEquivalence nstrip w w' <-> nlast w = nlast w'.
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
Lemma ninfinite_dual_unbounded {A} (a : A) (n : nat) : exists w : NEList A, IsOrbitDepth nstrip w n.
Proof.
  exists (nrep a n).
  pose proof (nstrip_depth (nrep a n)) as H.
  rewrite (nrep_depth a n) in H. exact H.
Qed.

Print Assumptions nstrip_reaches.
Print Assumptions nstrip_depth.
Print Assumptions nobservableEquivalence_iff_last.
Print Assumptions ninfinite_dual_unbounded.

(* ── R0.6 — Universal Horizontal-Vertical Duality (static) ──
   R0.6.T1 (HV-Dual-Static): the vertical dimension is the π-orbit (observable / canonical
   form), the horizontal dimension is within-fiber structure (unobservable); orthogonal.
   (i) the vertical coordinate CNF_π is a fiber invariant (staticDuality_vertical_invariant);
   (ii) horizontal differences are π-unobservable (staticDuality_horizontal_unobservable);
   horizontal is a genuine degree of freedom (Pt4 witness: a ≃ b, a <> b). *)
Section R0_6.
Context {Carrier : Type}.

Lemma staticDuality_vertical_invariant (projection : Carrier -> Carrier) (z x : Carrier) :
  ObservableEquivalence projection z x -> forall f, ReachesFixpoint projection z f <-> ReachesFixpoint projection x f.
Proof.
  intros [g [hzg hxg]] f. split.
  - intro hzf. assert (hfg : f = g) by exact (reaches_unique projection z f g hzf hzg).
    rewrite hfg. exact hxg.
  - intro hxf. assert (hfg : f = g) by exact (reaches_unique projection x f g hxf hxg).
    rewrite hfg. exact hzg.
Qed.

Lemma staticDuality_horizontal_unobservable {S : Type} (projection : Carrier -> Carrier) (I : Carrier -> S) (z x : Carrier) :
  InFiber projection x z -> I z <> I x -> ~ Observable projection I x.
Proof. intros hz hI hobs. apply hI. apply hobs. exact hz. Qed.

End R0_6.

Lemma staticDuality_independence_witness : ObservableEquivalence pprojection Pa Pb /\ Pa <> Pb.
Proof. split. - exists Pf. split; [exact reachesFixpoint_Pa | exact reachesFixpoint_Pb]. - discriminate. Qed.

Print Assumptions staticDuality_vertical_invariant.
Print Assumptions staticDuality_horizontal_unobservable.
Print Assumptions staticDuality_independence_witness.

(* ── R0.7 — Universal SOL Necessity ──
   R0.7.T1 (SOL-Nec-U), T2 (Finite-Collapse), T3 (CRPT-SOL) are metatheorems about FOL/SOL
   expressiveness over the instance class + an R4 bridge (imports: Immerman/Fagin — transitive
   closure ∉ FOL; Knaster–Tarski/Park/Milner — greatest-fixpoint bisimulation = SOL;
   Cormen/Hopcroft — finite decidability).  Recorded by object-level carriers + structural
   facts, meta-claims documented:
     invariantHorizon_false_on_fixpoint    : H_I^π is ⊥ on fixpoints (SOL-Nec-U trigger; = F=∅ content);
     convergent_iff_reachesFixpoint     : reach = Σ⁰₁ (∃ n, π^n x ∈ Fix) — Source 1 carrier (π*/closure);
     persistent_iff_forall    : persistence = Π⁰₁ (∀ n, π^n x ∉ Fix) — Source 2 carrier (ω-witness). *)
Section R0_7.
Context {Carrier : Type}.

Lemma invariantHorizon_false_on_fixpoint (projection : Carrier -> Carrier) (y : Carrier) :
  IsFixpoint projection y -> ~ InvariantHorizon projection y.
Proof. intros hy hi. exact (classF_empty projection y (conj hy (conj (proj1 hi) hi))). Qed.

Lemma convergent_iff_reachesFixpoint (projection : Carrier -> Carrier) (x : Carrier) :
  IsConvergent projection x <-> exists n, IsFixpoint projection (iterate projection n x).
Proof.
  split.
  - intro h. exact (proj2 (convergentInSteps_iff_convergent projection x) h).
  - intro h. exact (proj1 (convergentInSteps_iff_convergent projection x) h).
Qed.

Lemma persistent_iff_forall (projection : Carrier -> Carrier) (x : Carrier) :
  IsPersistent projection x <-> forall n, ~ IsFixpoint projection (iterate projection n x).
Proof.
  split.
  - intros hp n hf. exact (hp (ex_intro _ n hf)).
  - intros h hc. destruct hc as [n hn]. exact (h n hn).
Qed.

End R0_7.

Print Assumptions invariantHorizon_false_on_fixpoint.
Print Assumptions convergent_iff_reachesFixpoint.
Print Assumptions persistent_iff_forall.

(* ── R0.8 — Universal Stability Classification ──
   R0.8.D1 (SC-Form) / R0.8.T1 (SC-Strat-U) are topological (𝒯-limit of a persistent orbit;
   three tiers by convergence strength) — 𝒯 enters at R1.7, so the tiers are recorded there.
   Here the topology-free discrete shadow:
     eventuallyConstant_implies_convergent : an eventually-constant orbit reaches Fix (is convergent);
     persistent_not_eventuallyConstant : hence no persistent orbit is eventually constant (so at R0/
       discrete there is no persistent stable form — Tier 1/2/3 need the R1.7 topology);
     asymptotically_periodic_no_stable_canonical_form : the period-2 map (negb) is persistent with no single-point
       stable form (R0.8.T1 "asymptotically π-periodic ⇒ ∉ SC(Π)"). *)
Section R0_8.
Context {Carrier : Type}.

Definition EventuallyConstant (projection : Carrier -> Carrier) (x : Carrier) : Prop :=
  exists N v, forall n, N <= n -> iterate projection n x = v.

Lemma eventuallyConstant_implies_convergent (projection : Carrier -> Carrier) (x : Carrier) :
  EventuallyConstant projection x -> IsConvergent projection x.
Proof.
  intros [N [v hv]].
  assert (hvN : iterate projection N x = v) by (apply hv; lia).
  assert (hvN1 : iterate projection (S N) x = v) by (apply hv; lia).
  assert (hfix : projection v = v).
  { assert (hstep : projection (iterate projection N x) = iterate projection (S N) x) by reflexivity.
    rewrite hvN, hvN1 in hstep. exact hstep. }
  exists v. split. exact hfix. exists N. exact hvN.
Qed.

Lemma persistent_not_eventuallyConstant (projection : Carrier -> Carrier) (x : Carrier) :
  IsPersistent projection x -> ~ EventuallyConstant projection x.
Proof.
  intros hp h. apply hp. apply (proj2 (convergentInSteps_iff_convergent projection x)).
  apply eventuallyConstant_implies_convergent. exact h.
Qed.

End R0_8.

Lemma negb_no_fixpoint (b : bool) : ~ IsFixpoint negb b.
Proof. red. destruct b; discriminate. Qed.

Lemma negb_persistent : IsPersistent negb true.
Proof. apply (proj2 (persistent_iff_forall negb true)). intro n. apply negb_no_fixpoint. Qed.

Lemma asymptotically_periodic_no_stable_canonical_form : IsPersistent negb true /\ ~ EventuallyConstant negb true.
Proof. split. - exact negb_persistent. - apply persistent_not_eventuallyConstant. exact negb_persistent. Qed.

Print Assumptions eventuallyConstant_implies_convergent.
Print Assumptions persistent_not_eventuallyConstant.
Print Assumptions asymptotically_periodic_no_stable_canonical_form.

(* ── R0.9 — Universal Projection Category ──
   R0.9.D1 (ProjMor): a carrier map preserving →_σ (mR), ≃_π (mE), and π up to the reflexive
   closure of ≃ (mpi = ReflexiveObservableEquivalence).  (Φ-L vacuous at R0.)  ReflexiveObservableEquivalence (= ∨ ≃) makes id a morphism even
   when π(f x) is persistent (≃_π is a PER, R0.1.D2).  R0.9.T1 (ProjectionSystem-Cat): identities
   (projectionMorphism_id), composition (projectionMorphism_composition), category laws from function composition.  R0.9.T2
   (CRPT-InstCat: Inst_CRPT a full subcategory) → R4 bridge. *)

Definition ReflexiveObservableEquivalence {S : Type} (projection : S -> S) (a b : S) : Prop := a = b \/ ObservableEquivalence projection a b.

Lemma reflexiveObservableEquivalence_refl {S : Type} (projection : S -> S) (a : S) : ReflexiveObservableEquivalence projection a a.
Proof. left. reflexivity. Qed.

Lemma reflexiveObservableEquivalence_trans {S : Type} (projection : S -> S) (a b c : S) :
  ReflexiveObservableEquivalence projection a b -> ReflexiveObservableEquivalence projection b c -> ReflexiveObservableEquivalence projection a c.
Proof.
  intros [-> | h1] h2.
  - exact h2.
  - destruct h2 as [-> | h2].
    + right. exact h1.
    + right. exact (observableEquivalence_trans projection a b c h1 h2).
Qed.

Record IsProjectionMorphism {A B : Type} (pi1 : A -> A) (sig1 : A -> A -> Prop)
       (pi2 : B -> B) (sig2 : B -> B -> Prop) (f : A -> B) : Prop := {
  mR  : forall x y, sig1 x y -> sig2 (f x) (f y);
  mE  : forall x y, ObservableEquivalence pi1 x y -> ObservableEquivalence pi2 (f x) (f y);
  mpi : forall x, ReflexiveObservableEquivalence pi2 (f (pi1 x)) (pi2 (f x))
}.

Definition projectionCompose {A B C : Type} (g : B -> C) (f : A -> B) : A -> C := fun x => g (f x).

Lemma projectionMorphism_id {A : Type} (projection : A -> A) (sig : A -> A -> Prop) :
  IsProjectionMorphism projection sig projection sig (fun x => x).
Proof.
  constructor.
  - intros x y h. exact h.
  - intros x y h. exact h.
  - intros x. apply reflexiveObservableEquivalence_refl.
Qed.

Lemma projectionMorphism_composition {A B C : Type}
  (pi1 : A -> A) (sig1 : A -> A -> Prop) (pi2 : B -> B) (sig2 : B -> B -> Prop)
  (pi3 : C -> C) (sig3 : C -> C -> Prop) (f : A -> B) (g : B -> C)
  (hf : IsProjectionMorphism pi1 sig1 pi2 sig2 f) (hg : IsProjectionMorphism pi2 sig2 pi3 sig3 g) :
  IsProjectionMorphism pi1 sig1 pi3 sig3 (projectionCompose g f).
Proof.
  destruct hf as [hfR hfE hfpi]. destruct hg as [hgR hgE hgpi].
  constructor.
  - intros x y h. exact (hgR (f x) (f y) (hfR x y h)).
  - intros x y h. exact (hgE (f x) (f y) (hfE x y h)).
  - intros x.
    apply (reflexiveObservableEquivalence_trans pi3 (g (f (pi1 x))) (g (pi2 (f x))) (pi3 (g (f x)))).
    + destruct (hfpi x) as [e | o].
      * left. rewrite e. reflexivity.
      * right. exact (hgE (f (pi1 x)) (pi2 (f x)) o).
    + exact (hgpi (f x)).
Qed.

Lemma projectionMorphism_assoc {A B C D : Type} (f : A -> B) (g : B -> C) (h : C -> D) :
  projectionCompose (projectionCompose h g) f = projectionCompose h (projectionCompose g f).
Proof. reflexivity. Qed.

Lemma projectionMorphism_id_left {A B : Type} (f : A -> B) : projectionCompose (fun x => x) f = f.
Proof. reflexivity. Qed.

Lemma projectionMorphism_id_right {A B : Type} (f : A -> B) : projectionCompose f (fun x => x) = f.
Proof. reflexivity. Qed.

(* R0.9.T2 (CRPT-InstCat): Inst_CRPT a full subcategory of ProjectionSystem; the Hom conditions
   Φ_R/Φ_E/Φ_ρ/Φ_LA (R4.2.D1) are the ProjMor conditions — π:=ρ_M bridge in the R4 block. *)

Print Assumptions reflexiveObservableEquivalence_trans.
Print Assumptions projectionMorphism_id.
Print Assumptions projectionMorphism_composition.
Print Assumptions projectionMorphism_assoc.

(* ── R0.10 — Self-Application and Meta-Consistency ──
   R0.10.T1 (HOA-Self-Cons) / T2 (CRPT-Self-Cons): metatheorems about the spec's own dependency
   DAG (foreshadow Rω.5/Rω.7) — self-application terminates (IsConvergent = 𝒰), unique fixpoint = the
   root (R0.1.D1 / R1.1.D1) = CNF of everything, Class E.  Object-level shadows:
     canonicalForm_eq_of_unique_fixpoint : unique fixpoint ⇒ CNF = root;
     selfConsistency_reaches_root: IsConvergent everywhere + unique fixpoint ⇒ everything reaches the root;
     root_classE          : the root (fixpoint with non-trivial fiber) is Class E (via F=∅). *)
Section R0_10.
Context {Carrier : Type}.

Lemma canonicalForm_eq_of_unique_fixpoint (projection : Carrier -> Carrier) (x r f : Carrier) :
  ReachesFixpoint projection x f -> (forall y, IsFixpoint projection y -> y = r) -> f = r.
Proof. intros hf hu. exact (hu f (proj1 hf)). Qed.

Lemma selfConsistency_reaches_root (projection : Carrier -> Carrier) (r : Carrier) :
  (forall x, IsConvergent projection x) -> (forall y, IsFixpoint projection y -> y = r) -> forall x, ReachesFixpoint projection x r.
Proof.
  intros hconv hu x. destruct (hconv x) as [f hf].
  assert (hfr : f = r) by exact (canonicalForm_eq_of_unique_fixpoint projection x r f hf hu).
  rewrite <- hfr. exact hf.
Qed.

Lemma root_classE (em : forall P : Prop, P \/ ~ P) (projection : Carrier -> Carrier) (r : Carrier) :
  IsFixpoint projection r -> StructuralHorizon projection r -> ClassE projection r.
Proof.
  intros hfix hs. unfold ClassE. split.
  - exact hfix.
  - split. + exact (fixpoint_structuralHorizon_imp_kernelHorizon em projection r hfix hs).
           + exact (invariantHorizon_false_on_fixpoint projection r hfix).
Qed.

End R0_10.

Print Assumptions canonicalForm_eq_of_unique_fixpoint.
Print Assumptions selfConsistency_reaches_root.
Print Assumptions root_classE.

(* ── R0 — deferred-item registry (audit trail) ──
   Every R0 Def/Thm/Lem/Cor is either formalized above or listed here as deferred-by-nature —
   an instance/tower bridge authored at its projection:=ρ_M home rank, or a metatheorem about logic /
   the dependency DAG.  None is stubbed.
     R0.1.T3  CRPT-Fiber      — instance bridge (projection:=ρ_M) -> R1/R2
     R0.2.T2  Ax-Cov-U        — metatheorem; object kernel axiom_coverage_kernel done
     R0.2.T3  CRPT-Aspects    — instance bridge -> R1
     R0.3.T4  InvariantHorizon-SOL         — FOL/SOL metatheorem -> R0.7
     R0.3.T5  CRPT-Horiz      — instance bridge -> R2
     R0.4.T2  Six-Uniq        — minimality witnesses -> authored with the instances
     R0.4.T3  CRPT-Class      — instance bridge -> R2.2
     R0.5.T3  CRPT-InfDual    — instance/tower bridge -> R6.9
     R0.6.T2  CRPT-HV-Static  — instance/tower bridge -> R6.9
     R0.7.T1  SOL-Nec-U       — metatheorem; carriers convergent_iff_reachesFixpoint/persistent_iff_forall,
                                detector invariantHorizon_false_on_fixpoint done
     R0.7.T2  Finite-Collapse — finite-decidability metatheorem (imported)
     R0.7.T3  CRPT-SOL        — instance bridge -> R4
     R0.8.T2  CRPT-SC         — instance bridge -> R2/R5
     R0.9.T2  CRPT-InstCat    — instance bridge (full subcategory) -> R4
     R0.10.T1/T2 HOA-Self-Cons & CRPT-Self-Cons — DAG metatheorems; shadows canonicalForm_eq_of_unique_fixpoint,
                                selfConsistency_reaches_root, root_classE done; full facts -> Rω.5/7 *)

(* ═══════════════════════════════════════════════════════════════════════════
   RANK R1 — THE PROJECTION SUBSTRATE
   ═══════════════════════════════════════════════════════════════════════════ *)

(* ## R1.1 — The Substrate.
   R1.1.D1 (Sub): substrate (U, →_ρ, →_σ, T) — a carrier with the reduction relation →_ρ,
   the structural relation →_σ (with →_ρ subset →_σ), and the topology T (the R1.7
   interface, deferred there).  Here: the relational core normal forms / n-step / reachability /
   divergence (D2-D5) and the bisimulation theory (D6/D7 + L1/L2), developed over an arbitrary
   observation labelling (all L1/L2 need).  The specific Obs-Lab (D8) + Obs-Lab-WD (T1) depend on the
   projection operator (R1.8) and PA-Prod (R1.2), assembled there.  (The labelling/bisimilarity/
   projection-operator dependency is a forward-reference web — a simultaneous specification — not a
   vicious circle.)  IsBisimulation is encoded as a conjunction. *)
Section R1_1.
Context {Carrier ObservableCodomain : Type}.

(* R1.1.D1 (Sub) — the substrate; topology T is the R1.7 interface. *)
Record Substrate := {
  sub_carrier    : Type;
  sub_reduction  : sub_carrier -> sub_carrier -> Prop;
  sub_structural : sub_carrier -> sub_carrier -> Prop;
  sub_inclusion  : forall x y, sub_reduction x y -> sub_structural x y;
  sub_inhab      : inhabited sub_carrier
}.

(* R1.1.D2 (NF) — a normal form has no successor under the reduction relation. *)
Definition NormalForm (reduction : Carrier -> Carrier -> Prop) (x : Carrier) : Prop :=
  ~ exists y, reduction x y.

(* R1.1.D3 (n-Step) — reachability in exactly n steps of the reduction relation (→_ρ^n). *)
Fixpoint ReductionInSteps (reduction : Carrier -> Carrier -> Prop) (n : nat) (x y : Carrier) : Prop :=
  match n with
  | 0 => x = y
  | S k => exists z, reduction x z /\ ReductionInSteps reduction k z y
  end.

(* R1.1.D4 (RT-star) — reflexive-transitive reachability under the reduction relation →_ρ-star. *)
Definition ReductionReachable (reduction : Carrier -> Carrier -> Prop) (x y : Carrier) : Prop :=
  exists n, ReductionInSteps reduction n x y.

(* step-indexed reachability is monotone under relation inclusion. *)
Lemma reductionInSteps_mono (reduction structural : Carrier -> Carrier -> Prop)
  (h : forall a b, reduction a b -> structural a b) :
  forall n x y, ReductionInSteps reduction n x y -> ReductionInSteps structural n x y.
Proof.
  induction n as [|k IH]; intros x y hn; simpl in *.
  - exact hn.
  - destruct hn as [z [hz hzy]]. exists z. split.
    + exact (h x z hz).
    + exact (IH z y hzy).
Qed.

(* R1.1.D4 — the substrate inclusion →_ρ subset →_σ lifts to reachability →_ρ* subset →_σ*. *)
Lemma reductionReachable_mono (reduction structural : Carrier -> Carrier -> Prop)
  (h : forall a b, reduction a b -> structural a b) :
  forall x y, ReductionReachable reduction x y -> ReductionReachable structural x y.
Proof. intros x y [n hn]. exists n. exact (reductionInSteps_mono reduction structural h n x y hn). Qed.

(* R1.1.D5 (Div) — x diverges: an infinite reduction sequence issues from x. *)
Definition Diverges (reduction : Carrier -> Carrier -> Prop) (x : Carrier) : Prop :=
  exists s : nat -> Carrier, s 0 = x /\ forall n, reduction (s n) (s (S n)).

(* R1.1.D6 (Bisim) — R is a bisimulation on the labelled system (U, →_ρ, obs):
   observation-respecting, with forward and backward transfer along the reduction relation.
   (The normal-form anchoring is a property of the specific Obs-Lab, R1.1.T1, not needed for L1/L2.) *)
Definition IsBisimulation (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain)
  (R : Carrier -> Carrier -> Prop) : Prop :=
  (forall x y, R x y -> observation x = observation y)
  /\ (forall x y x', R x y -> reduction x x' -> exists y', reduction y y' /\ R x' y')
  /\ (forall x y y', R x y -> reduction y y' -> exists x', reduction x x' /\ R x' y').

(* R1.1.D7 (Bisim~) — bisimilarity ~ is the union of all bisimulations. *)
Definition Bisimilar (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain)
  (x y : Carrier) : Prop :=
  exists R, IsBisimulation reduction observation R /\ R x y.

(* R1.1.L1 (Bisim-Union) — bisimilarity is itself a bisimulation (the largest one). *)
Lemma bisimilarity_is_bisimulation (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain) :
  IsBisimulation reduction observation (Bisimilar reduction observation).
Proof.
  unfold IsBisimulation. split; [| split].
  - intros x y [R [hR hxy]]. exact (proj1 hR x y hxy).
  - intros x y x' [R [hR hxy]] hxx'.
    destruct (proj1 (proj2 hR) x y x' hxy hxx') as [y' [hyy' hR']].
    exists y'. split; [exact hyy' | exists R; split; [exact hR | exact hR']].
  - intros x y y' [R [hR hxy]] hyy'.
    destruct (proj2 (proj2 hR) x y y' hxy hyy') as [x' [hxx' hR']].
    exists x'. split; [exact hxx' | exists R; split; [exact hR | exact hR']].
Qed.

(* the identity relation is a bisimulation (reflexivity witness). *)
Lemma id_is_bisimulation (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain) :
  IsBisimulation reduction observation (fun a b => a = b).
Proof.
  unfold IsBisimulation. split; [| split].
  - intros x y h. rewrite h. reflexivity.
  - intros x y x' h hxx'. subst y. exists x'. split; [exact hxx' | reflexivity].
  - intros x y y' h hyy'. subst y. exists y'. split; [exact hyy' | reflexivity].
Qed.

(* the inverse of a bisimulation is a bisimulation (symmetry witness). *)
Lemma inverse_is_bisimulation (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain)
  (R : Carrier -> Carrier -> Prop)
  (hR : IsBisimulation reduction observation R) : IsBisimulation reduction observation (fun a b => R b a).
Proof.
  destruct hR as [hlab [hfwd hbwd]]. unfold IsBisimulation. split; [| split].
  - intros x y h. symmetry. exact (hlab y x h).
  - intros x y x' h hxx'. exact (hbwd y x x' h hxx').
  - intros x y y' h hyy'. exact (hfwd y x y' h hyy').
Qed.

(* the composition of two bisimulations is a bisimulation (transitivity witness). *)
Lemma composition_is_bisimulation (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain)
  (R1 R2 : Carrier -> Carrier -> Prop)
  (h1 : IsBisimulation reduction observation R1) (h2 : IsBisimulation reduction observation R2) :
  IsBisimulation reduction observation (fun a c => exists b, R1 a b /\ R2 b c).
Proof.
  destruct h1 as [l1 [f1 b1]]. destruct h2 as [l2 [f2 b2]]. unfold IsBisimulation. split; [| split].
  - intros x z [b [hab hbc]]. transitivity (observation b); [exact (l1 x b hab) | exact (l2 b z hbc)].
  - intros x z x' [b [hab hbc]] hxx'.
    destruct (f1 x b x' hab hxx') as [b' [hbb' hR1']].
    destruct (f2 b z b' hbc hbb') as [z' [hzz' hR2']].
    exists z'. split; [exact hzz' | exists b'; split; [exact hR1' | exact hR2']].
  - intros x z z' [b [hab hbc]] hzz'.
    destruct (b2 b z z' hbc hzz') as [b' [hbb' hR2']].
    destruct (b1 x b b' hab hbb') as [x' [hxx' hR1']].
    exists x'. split; [exact hxx' | exists b'; split; [exact hR1' | exact hR2']].
Qed.

(* R1.1.L2 (~-Eq) — bisimilarity is reflexive, symmetric, transitive. *)
Lemma bisimilar_refl (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain) (x : Carrier) :
  Bisimilar reduction observation x x.
Proof. exists (fun a b => a = b). split; [exact (id_is_bisimulation reduction observation) | reflexivity]. Qed.

Lemma bisimilar_symm (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain) (x y : Carrier) :
  Bisimilar reduction observation x y -> Bisimilar reduction observation y x.
Proof.
  intros [R [hR hxy]]. exists (fun a b => R b a).
  split; [exact (inverse_is_bisimulation reduction observation R hR) | exact hxy].
Qed.

Lemma bisimilar_trans (reduction : Carrier -> Carrier -> Prop) (observation : Carrier -> ObservableCodomain) (x y z : Carrier) :
  Bisimilar reduction observation x y -> Bisimilar reduction observation y z -> Bisimilar reduction observation x z.
Proof.
  intros [R1 [h1 h1xy]] [R2 [h2 h2yz]]. exists (fun a c => exists b, R1 a b /\ R2 b c).
  split; [exact (composition_is_bisimulation reduction observation R1 R2 h1 h2) | exists y; split; [exact h1xy | exact h2yz]].
Qed.

End R1_1.

(* R1.1.D8 (Obs-Lab) + R1.1.T1 (Obs-Lab-WD): the specific observation labelling obs(x)=x on the
   fixpoints of the projection operator, Observable(ρ_M x) off them — depends on the projection
   operator (R1.8) + the Observable Contract of PA-Prod (R1.2); assembled there.  R1.1.R1-R5 are
   remarks (Two-Rel, Div-NotDet, Bisim-NotEq, Disc-Bisim, Min-Interp), no separate formal content. *)

Print Assumptions reductionReachable_mono.
Print Assumptions bisimilarity_is_bisimulation.
Print Assumptions bisimilar_refl.
Print Assumptions bisimilar_symm.
Print Assumptions bisimilar_trans.

(* ## R1.2 — The Axiom System.
   The six aspect-local projection axioms as profile predicates (an instance declares which it
   satisfies, and at what scope — R1.5; not global truths).  PA-WN/Conf/FixNF/NWF/Prod are
   commitments (predicates); PA-CoInd (Park's lemma) is the greatest-fixpoint coinduction principle,
   proven here as a lattice fact (R1.2.Ax5 is derivable in full second-order logic).  Stated over the
   projection operator ρ_M (projection, R1.8) and the reduction relation →_ρ.  PA-Bisim/PA-Reach are
   R1.3; PA-WN_top is R1.7. *)
Section R1_2.
Context {Carrier : Type}.

(* R1.2.Ax1 (PA-WN) — weak normalisation: every element has a terminating →_ρ-path to a normal form. *)
Definition WeakNormalization (reduction : Carrier -> Carrier -> Prop) : Prop :=
  forall x, exists y, ReductionReachable reduction x y /\ NormalForm reduction y.

(* R1.2.Ax2 (PA-Conf) — confluence (Church-Rosser): all →_ρ-paths from an element converge. *)
Definition Confluence (reduction : Carrier -> Carrier -> Prop) : Prop :=
  forall x y1 y2, ReductionReachable reduction x y1 -> ReductionReachable reduction x y2 ->
    exists z, ReductionReachable reduction y1 z /\ ReductionReachable reduction y2 z.

(* R1.2.Ax3 (PA-FixNF) — fixpoints are normal forms: ρ_M(x) = x <-> NF(x).  Forward (NF => Fix) is
   unconditional (C1, R1.8.T1); this axiom adds the converse.  When absent, only NF ⊆ Fix(ρ_M). *)
Definition FixpointsAreNormalForms (projection : Carrier -> Carrier)
  (reduction : Carrier -> Carrier -> Prop) : Prop :=
  forall x, IsFixpoint projection x <-> NormalForm reduction x.

(* R1.2.Ax4 (PA-NWF) — non-well-foundedness: some ρ_M-orbit never reaches a fixpoint (∞_M ≠ ∅). *)
Definition NonWellFounded (projection : Carrier -> Carrier) : Prop :=
  exists x, IsPersistent projection x.

(* R1.2.Ax6 (PA-Prod) — productivity: every non-fixpoint emits observable content at its
   ρ_M-successor, over the pointed observable codomain (O_M, 0) of the Observable Contract. *)
Definition Productivity {Observable : Type} (projection : Carrier -> Carrier)
  (observable : Carrier -> Observable) (noContent : Observable) : Prop :=
  forall x, ~ IsFixpoint projection x -> observable (projection x) <> noContent.

(* R1.2.R3 (Obs-Contract) OC-1 — every non-fixpoint is observable.  OC-2 (non-zero trajectory
   weight) ties to the PV component of the observable triple -> R3. *)
Definition ObservableContractOC1 {Observable : Type} (projection : Carrier -> Carrier)
  (observable : Carrier -> Observable) (noContent : Observable) : Prop :=
  forall y, ~ IsFixpoint projection y -> observable y <> noContent.

(* R1.2.Ax5 (PA-CoInd) setting: a monotone operator on predicates over the carrier. *)
Definition MonotoneOp (Phi : (Carrier -> Prop) -> (Carrier -> Prop)) : Prop :=
  forall P Q, (forall x, P x -> Q x) -> forall x, Phi P x -> Phi Q x.

(* the greatest fixpoint of Phi — the union of all Phi-post-fixpoints (Knaster-Tarski / Park). *)
Definition GreatestFixpoint (Phi : (Carrier -> Prop) -> (Carrier -> Prop)) (x : Carrier) : Prop :=
  exists P : Carrier -> Prop, (forall y, P y -> Phi P y) /\ P x.

(* R1.2.Ax5 (PA-CoInd), Park's lemma — every Phi-post-fixpoint is below the greatest fixpoint. *)
Lemma park_coinduction (Phi : (Carrier -> Prop) -> (Carrier -> Prop)) (P : Carrier -> Prop)
  (hP : forall x, P x -> Phi P x) : forall x, P x -> GreatestFixpoint Phi x.
Proof. intros x hx. exists P. split; [exact hP | exact hx]. Qed.

(* the greatest fixpoint is itself Phi-closed (a post-fixpoint), for monotone Phi. *)
Lemma greatestFixpoint_postfixed (Phi : (Carrier -> Prop) -> (Carrier -> Prop)) (hPhi : MonotoneOp Phi) :
  forall x, GreatestFixpoint Phi x -> Phi (GreatestFixpoint Phi) x.
Proof.
  intros x [P [hP hPx]].
  apply (hPhi P (GreatestFixpoint Phi)).
  - intros y hy. exists P. split; [exact hP | exact hy].
  - exact (hP x hPx).
Qed.

End R1_2.

(* R1.2.R1 (WN-vs-SN): PA-WN is weak (∃ terminating path), not strong (∀ paths terminate).  R1.2.R2
   (Ax-NS): namespace discipline (commentary).  R1.2.R3 OC-2 and R1.2.R4 (Prod-SingleStep) -> R3.
   Not stubbed. *)

Print Assumptions park_coinduction.
Print Assumptions greatestFixpoint_postfixed.

(* ## R1.3 — Universal Axioms.
   The two aspect-universal orbit axioms (profile predicates).  PA-Bisim binds bisimilarity ≈ to
   observable equivalence ≃_M.  PA-Reach gives every persistent orbit a canonically representable
   asymptotic destination; its substrate-expressible recurrence realization (the ≈-class orbit is
   eventually periodic onto a finite ρ_M-cycle of classes) is formalized here.  The topological
   convergence face (ω_≈ over 𝒯, Reach-Top), Reach-Decomp, and the canonical persistent
   representative CPer (via n_M / CFix / 𝒯) assemble at R1.7/R2; ≃_M itself is R1.12. *)
Section R1_3.
Context {Carrier : Type}.

(* R1.3.Ax1 (PA-Bisim) — bisimulation congruence: bisimilarity refines observable equivalence. *)
Definition BisimulationCongruence (bisimilar observableEquivalence : Carrier -> Carrier -> Prop) : Prop :=
  forall x y, bisimilar x y -> observableEquivalence x y.

(* the ≈-class orbit of x is eventually periodic: after a transient n it repeats with positive period p. *)
Definition EventuallyPeriodic (projection : Carrier -> Carrier) (bisimilar : Carrier -> Carrier -> Prop)
  (x : Carrier) : Prop :=
  exists n p, 0 < p /\ forall k, bisimilar (iterate projection (n + p + k) x) (iterate projection (n + k) x).

(* R1.3.Ax2 (PA-Reach), recurrence realization — every persistent orbit's ≈-class orbit is eventually
   periodic onto a finite ρ_M-closed cycle of classes (its asymptotic destination ω_≈). *)
Definition HorizonStabilization (projection : Carrier -> Carrier) (bisimilar : Carrier -> Carrier -> Prop) : Prop :=
  forall x, IsPersistent projection x -> EventuallyPeriodic projection bisimilar x.

(* a periodic recurrence gives eventual periodicity (transient 0) — a sanity witness. *)
Lemma eventuallyPeriodic_of_periodic (projection : Carrier -> Carrier) (bisimilar : Carrier -> Carrier -> Prop)
  (x : Carrier) (p : nat) (hp : 0 < p)
  (hper : forall k, bisimilar (iterate projection (p + k) x) (iterate projection k x)) :
  EventuallyPeriodic projection bisimilar x.
Proof. exists 0, p. split; [exact hp | intro k; exact (hper k)]. Qed.

End R1_3.

(* R1.3 deferrals (cross-rank, not stubbed): PA-Reach full ω_≈ statement + the topological
   convergence face Reach-Top (R1.3.T3) need 𝒯 (R1.7); Reach-Fin (R1.3.T2), Reach-Decomp (R1.3.T4),
   and the canonical persistent representative CPer (R1.3.D1, via n_M / CFix) use the quotient
   ω-limit machinery of R2.3; the aspect-aware observable equivalence ≃_M is R1.12. *)

Print Assumptions eventuallyPeriodic_of_periodic.

(* ## R1.4 — Aspects and Canonicalization Modes.
   Two orthogonal axes.  The aspect axis classifies an element by ρ_M-orbit fate — convergent ↓_M
   (reaches Fix) / persistent ∞_M (never does); the R0.2 dichotomy at ρ_M, topology-free.  The mode
   axis classifies the reach mechanism: recurrence (finitary — finite-depth iterate equality in the
   ≈-quotient) and convergence (topological — a 𝒯-limit).  The recurrence mode is formalized here;
   the convergence mode + full Mode-Comp coverage (R1.4.T1) + Nat-CC (R1.4.T2) assemble at R1.7/R1.9. *)
Section R1_4.
Context {Carrier : Type}.

(* R1.4.D1 (Mode), aspect axis — convergent aspect ↓_M (= R0.2 ConvergentInSteps at ρ_M). *)
Definition ConvergentAspect (projection : Carrier -> Carrier) (x : Carrier) : Prop :=
  ConvergentInSteps projection x.
(* R1.4.D1 (Mode), aspect axis — persistent aspect ∞_M (= R0.2 IsPersistent at ρ_M). *)
Definition PersistentAspect (projection : Carrier -> Carrier) (x : Carrier) : Prop :=
  IsPersistent projection x.

(* R1.4.T1 (Mode-Comp)(ii), aspect disjointness — ↓_M ∩ ∞_M = ∅. *)
Lemma aspect_disjoint (projection : Carrier -> Carrier) (x : Carrier) :
  ConvergentAspect projection x -> PersistentAspect projection x -> False.
Proof. intros hc hp. exact (hp hc). Qed.

(* R1.4.T1 (Mode-Comp), aspect exhaustiveness — 𝒰 = ↓_M ∪ ∞_M (classically). *)
Lemma aspect_exhaustive (em : forall P : Prop, P \/ ~ P) (projection : Carrier -> Carrier) (x : Carrier) :
  ConvergentAspect projection x \/ PersistentAspect projection x.
Proof. exact (em (ConvergentInSteps projection x)). Qed.

(* R1.4.D1 (Mode), recurrence (finitary) mode — finite-depth iterate equality in the ≈-quotient. *)
Definition RecurrenceMode (projection : Carrier -> Carrier) (bisimilar : Carrier -> Carrier -> Prop) (x : Carrier) : Prop :=
  EventuallyPeriodic projection bisimilar x.

(* R1.4.D1 (Mode) — on ↓_M recurrence applies: a convergent orbit is eventually constant at its
   fixpoint (a recurrent 1-cycle), hence in the recurrence mode. *)
Lemma convergent_recurrence (projection : Carrier -> Carrier) (bisimilar : Carrier -> Carrier -> Prop)
  (refl : forall a, bisimilar a a) (x : Carrier) (h : ConvergentAspect projection x) :
  RecurrenceMode projection bisimilar x.
Proof.
  destruct h as [n hn].
  assert (key : forall j, iterate projection (n + j) x = iterate projection n x).
  { intro j. rewrite iterate_add_l. exact (iterate_fixpoint projection (iterate projection n x) hn j). }
  exists n, 1. split.
  - lia.
  - intro k. replace (n + 1 + k) with (n + (1 + k)) by lia.
    rewrite (key (1 + k)). rewrite (key k). exact (refl _).
Qed.

End R1_4.

(* R1.4 deferrals (cross-rank, not stubbed): the convergence (topological) mode + Mode-Comp
   (R1.4.T1) full coverage (i)/(iii) need PA-WN/PA-Reach/PA-WN_top + 𝒯 (R1.7); Nat-CC (R1.4.T2) and
   the remarks Nat-Reg (R1) / Inf-Dual-Expl (R2) assemble at R1.7/R1.9.  AOI analysis layer is R5. *)

Print Assumptions aspect_disjoint.
Print Assumptions aspect_exhaustive.
Print Assumptions convergent_recurrence.

(* ## R1.5 — Instance Axiom Profiles.
   The scope/profile layer.  Most of R1.5 is organizational meta-structure; the substrate-expressible
   cores are formalized: the scope-satisfaction predicate (Ax-Scope D1) and scoped orbit confluence
   (SC-Orb D5) with its sufficiency for canonical-form uniqueness (Scope-Suf T2).  The profile
   bookkeeping (LA_M D2, Ax-Profile D3, CRPT-Inst D4) and the finite-decidability metatheorem
   (Prof-CC T1) are the R4 model-correspondence territory. *)
Section R1_5.
Context {Carrier : Type}.

(* R1.5.D1 (Ax-Scope) — an axiom P holds at scope S when it holds on every element of S.
   Global = (S = ⊤); Vacuous = (S = ∅); Scoped(S) = general; Fails = its negation. *)
Definition ScopedOn (P : Carrier -> Prop) (S : Carrier -> Prop) : Prop := forall x, S x -> P x.

(* a globally-true axiom holds at every scope. *)
Lemma scopedOn_of_global (P : Carrier -> Prop) (h : forall x, P x) (S : Carrier -> Prop) :
  ScopedOn P S.
Proof. intros x _. exact (h x). Qed.

(* an axiom with an empty scope holds vacuously. *)
Lemma scopedOn_vacuous (P : Carrier -> Prop) (S : Carrier -> Prop) (h : forall x, ~ S x) :
  ScopedOn P S.
Proof. intros x hx. destruct (h x hx). Qed.

(* R1.5.D5 (SC-Orb) — scoped confluence along ρ_M-orbits: the ρ_M-orbit meets the normal forms in at
   most one element.  Strictly weaker than global confluence (PA-Conf). *)
Definition ScopedConfluenceOrbit (projection : Carrier -> Carrier) (reduction : Carrier -> Carrier -> Prop) : Prop :=
  forall x n m, NormalForm reduction (iterate projection n x) -> NormalForm reduction (iterate projection m x) ->
    iterate projection n x = iterate projection m x.

(* R1.5.T2 (Scope-Suf) — scoped orbit confluence suffices for canonical-form uniqueness: if the
   ρ_M-orbit of x reaches a normal form, that normal form is unique. *)
Lemma scope_sufficiency (projection : Carrier -> Carrier) (reduction : Carrier -> Carrier -> Prop)
  (hSC : ScopedConfluenceOrbit projection reduction) (x : Carrier)
  (h : exists n, NormalForm reduction (iterate projection n x)) :
  exists f, (exists n, iterate projection n x = f /\ NormalForm reduction f) /\
            (forall m, NormalForm reduction (iterate projection m x) -> iterate projection m x = f).
Proof.
  destruct h as [n hn].
  exists (iterate projection n x). split.
  - exists n. split; [reflexivity | exact hn].
  - intros m hm. exact (hSC x m n hm hn).
Qed.

End R1_5.

(* R1.5 deferrals (meta / cross-rank, not stubbed): LA_M (D2, instance-local axiom schema),
   Ax-Profile (D3, nine-entry PA-* profile record), CRPT-Inst (D4, substrate + profile bundle) are the
   model-correspondence bookkeeping authored at R4; Prof-CC (R1.5.T1) is a finite-decidability
   metatheorem; remarks R1-R5 are commentary. *)

Print Assumptions scopedOn_of_global.
Print Assumptions scopedOn_vacuous.
Print Assumptions scope_sufficiency.

(* ## R1.6 — Axiom Minimality and Independence.
   Ax-Ind (R1.6.T1): each PA-* axiom is independent of the conjunction of the rest, witnessed by a
   counterinstance failing it.  The substrate-expressible failure witnesses are formalized here:
   M_WN, M_NWF, M_Fix, M_Conf, M_Prod, M_Reach.  M_Bisim (needs ≈ and CFix, R2), M_ind for PA-WN_top
   (R1.7.T2), and the full Ax-Ind metatheorem + No-Split (R1.6.R1) are at their home ranks. *)
Section R1_6.

(* M_WN (PA-WN independence) — the two-element ≈-cycle a →_ρ b →_ρ a has no normal form. *)
Definition mWN_reduction (a b : bool) : Prop := b = negb a.
Lemma mWN_not_weakNormalization : ~ WeakNormalization mWN_reduction.
Proof. intro h. destruct (h true) as [y [_ hy]]. apply hy. exists (negb y). reflexivity. Qed.

(* M_NWF (PA-NWF independence) — a finite pure-WF system has no persistent element. *)
Definition mNWF_projection (_ : bool) : bool := false.
Lemma mNWF_not_nonWellFounded : ~ NonWellFounded mNWF_projection.
Proof. intros [x hx]. apply hx. exists 1. reflexivity. Qed.

(* M_Fix (PA-FixNF independence) — a non-normal self-loop a →_ρ a with ρ_M(a) = a. *)
Definition mFix_reduction (a b : bool) : Prop := a = true /\ b = true.
Lemma mFix_not_fixpointsAreNormalForms : ~ FixpointsAreNormalForms (fun x : bool => x) mFix_reduction.
Proof.
  intro h. destruct (h true) as [hmp _].
  assert (hf : IsFixpoint (fun x : bool => x) true) by reflexivity.
  apply (hmp hf). exists true. split; reflexivity.
Qed.

(* M_Prod (PA-Prod independence) — a non-fixpoint whose ρ_M-successor carries no observable content. *)
Definition mProd_projection (_ : bool) : bool := false.
Definition mProd_observable (_ : bool) : bool := false.
Lemma mProd_not_productivity : ~ Productivity mProd_projection mProd_observable false.
Proof.
  intro h.
  assert (hc : ~ IsFixpoint mProd_projection true).
  { unfold IsFixpoint, mProd_projection. discriminate. }
  exact (h true hc eq_refl).
Qed.

(* M_Conf (PA-Conf independence) — one element branching to two distinct normal forms. *)
Inductive Conf3 : Type := cA | cB1 | cB2.
Definition mConf_reduction (a b : Conf3) : Prop :=
  match a, b with
  | cA, cB1 => True
  | cA, cB2 => True
  | _, _ => False
  end.
Lemma mConf_reach_cA_cB1 : ReductionReachable mConf_reduction cA cB1.
Proof. exists 1, cB1. split; [exact I | reflexivity]. Qed.
Lemma mConf_reach_cA_cB2 : ReductionReachable mConf_reduction cA cB2.
Proof. exists 1, cB2. split; [exact I | reflexivity]. Qed.
Lemma mConf_reach_cB1 : forall z, ReductionReachable mConf_reduction cB1 z -> z = cB1.
Proof.
  intros z [n hn]. destruct n as [| k]; simpl in hn.
  - exact (eq_sym hn).
  - destruct hn as [w [hw _]]. destruct hw.
Qed.
Lemma mConf_reach_cB2 : forall z, ReductionReachable mConf_reduction cB2 z -> z = cB2.
Proof.
  intros z [n hn]. destruct n as [| k]; simpl in hn.
  - exact (eq_sym hn).
  - destruct hn as [w [hw _]]. destruct hw.
Qed.
Lemma mConf_not_confluence : ~ Confluence mConf_reduction.
Proof.
  intro h. destruct (h cA cB1 cB2 mConf_reach_cA_cB1 mConf_reach_cA_cB2) as [z [h1 h2]].
  pose proof (mConf_reach_cB1 z h1) as e1. pose proof (mConf_reach_cB2 z h2) as e2.
  rewrite e1 in e2. discriminate e2.
Qed.

(* M_Reach (PA-Reach independence) — the successor on nat: a persistent orbit whose ≈-class orbit
   (≈ = equality) is never eventually periodic. *)
Lemma mReach_iterate : forall j, iterate S j 0 = j.
Proof. induction j as [| k IH]; simpl; [reflexivity | rewrite IH; reflexivity]. Qed.
Lemma mReach_not_horizonStabilization : ~ HorizonStabilization S (@eq nat).
Proof.
  intro h.
  assert (hpers : IsPersistent S 0).
  { unfold IsPersistent, ConvergentInSteps. intros [n hn]. unfold IsFixpoint in hn. lia. }
  destruct (h 0 hpers) as [n [p [hp hper]]].
  pose proof (hper 0) as hk. rewrite !mReach_iterate in hk. lia.
Qed.

End R1_6.

(* R1.6 deferrals (cross-rank / metatheorem, not stubbed): M_Bisim (needs ≈ and CFix, R2); M_ind for
   PA-WN_top is WNtop-Ind (R1.7.T2); the full Ax-Ind (R1.6.T1) metatheorem + No-Split (R1.6.R1) are
   the matrix bookkeeping. *)

Print Assumptions mWN_not_weakNormalization.
Print Assumptions mNWF_not_nonWellFounded.
Print Assumptions mFix_not_fixpointsAreNormalForms.
Print Assumptions mProd_not_productivity.
Print Assumptions mConf_not_confluence.
Print Assumptions mReach_not_horizonStabilization.

(* ## R1.7 — The Substrate Topology.
   The topology 𝒯 is modeled by its open-set predicate Open : (𝒰 -> Prop) -> Prop.  TopSep (D1) is
   Hausdorff; Top-Lim (D2) is sequence convergence; TopSep-Uniq (T1) — Hausdorff => unique limits —
   is proven.  PA-WN_top (Ax1) is a profile predicate (persistent orbits converge to a 𝒯-limit);
   WNtop-Ind (T2) is the M_ind independence witness. *)
Section R1_7.
Context {Carrier : Type}.

(* R1.7.D1 (TopSep) — Hausdorff (T2) separation. *)
Definition Hausdorff (Open : (Carrier -> Prop) -> Prop) : Prop :=
  forall x y, x <> y -> exists U V, Open U /\ Open V /\ U x /\ V y /\ (forall z, ~ (U z /\ V z)).

(* R1.7.D2 (Top-Lim) — the sequence s converges to L. *)
Definition Converges (Open : (Carrier -> Prop) -> Prop) (s : nat -> Carrier) (L : Carrier) : Prop :=
  forall U, Open U -> U L -> exists N, forall n, N <= n -> U (s n).

(* R1.7.T1 (TopSep-Uniq) — in a Hausdorff space limits are unique. *)
Lemma limit_unique (em : forall P : Prop, P \/ ~ P) (Open : (Carrier -> Prop) -> Prop)
  (haus : Hausdorff Open) (s : nat -> Carrier) (L1 L2 : Carrier)
  (h1 : Converges Open s L1) (h2 : Converges Open s L2) : L1 = L2.
Proof.
  destruct (em (L1 = L2)) as [h | hne].
  - exact h.
  - exfalso. destruct (haus L1 L2 hne) as [U [V [hU [hV [hUL [hVL hdisj]]]]]].
    destruct (h1 U hU hUL) as [N1 hN1]. destruct (h2 V hV hVL) as [N2 hN2].
    apply (hdisj (s (Nat.max N1 N2))). split.
    + apply hN1. apply Nat.le_max_l.
    + apply hN2. apply Nat.le_max_r.
Qed.

(* R1.7.Ax1 (PA-WN_top) — every persistent orbit converges to a 𝒯-limit (its CFix on ∞_M). *)
Definition PAWNtop (Open : (Carrier -> Prop) -> Prop) (projection : Carrier -> Carrier) : Prop :=
  forall x, IsPersistent projection x -> exists L, Converges Open (fun n => iterate projection n x) L.

End R1_7.

(* R1.7.T2 (WNtop-Ind) — M_ind = (nat, succ, discrete topology): a persistent orbit with no 𝒯-limit,
   so PA-WN_top is independent. *)
Definition mInd_open : (nat -> Prop) -> Prop := fun _ => True.
Lemma mInd_not_PAWNtop : ~ PAWNtop mInd_open S.
Proof.
  intro h.
  assert (hpers : IsPersistent S 0).
  { unfold IsPersistent, ConvergentInSteps. intros [n hn]. unfold IsFixpoint in hn. lia. }
  destruct (h 0 hpers) as [L hL].
  destruct (hL (fun z => z = L) I eq_refl) as [N hN].
  pose proof (hN (Nat.max N (L + 1)) (Nat.le_max_l _ _)) as hbig.
  cbv beta in hbig. rewrite mReach_iterate in hbig.
  pose proof (Nat.le_max_r N (L + 1)) as hle. lia.
Qed.

(* R1.7 deferrals (not stubbed): the topology 𝒯 is a free substrate parameter (Top-Inst R1.7.R1); the
   convergence-mode realization on ∞_M (Reach-Top R1.3.T3, CFix as 𝒯-limit) lands at R1.8/R2. *)

Print Assumptions limit_unique.
Print Assumptions mInd_not_PAWNtop.

(* ## R1.8 — The Reduction Strategy ρ_M.
   The keystone: the projection operator packaged by its conditions over a substrate.  ρ_M (D1) has
   C1 (Step-or-Fix) and C2 (bisimulation equivariance); C3 (idempotence on fixpoints) is automatic.
   Proven: NF⊆Fix (T1, from C1), Fix=NF (T2, T1 + PA-FixNF), Fix-Stab (L1, = iterate_fixpoint),
   C3-idem.  Rec-Proj (D4, CFix) = the R0 ReachesFixpoint map (uniqueness = reaches_unique).  The
   depth-decrement of Dead-End (T3) and RP=Abs (T4, the Galois insertion) need d_M / ≤_ρ → R1.10. *)
Section R1_8.
Context {Carrier : Type}.

(* R1.8.D1 (ρ_M) — the projection operator: a deterministic projection with C1 (po_stepOrFix) and
   C2 (po_equivariance). *)
Record ProjectionOperator : Type := {
  po_reduction    : Carrier -> Carrier -> Prop;
  po_bisimilar    : Carrier -> Carrier -> Prop;
  po_projection   : Carrier -> Carrier;
  po_stepOrFix    : forall x, po_reduction x (po_projection x) \/ (po_projection x = x /\ NormalForm po_reduction x);
  po_equivariance : forall x y, po_bisimilar x y -> po_bisimilar (po_projection x) (po_projection y)
}.

(* R1.8.T1 (NF⊆Fix) — every normal form is a ρ_M-fixpoint (from C1). *)
Lemma nf_subset_fix (S : ProjectionOperator) (x : Carrier) (hnf : NormalForm (po_reduction S) x) :
  IsFixpoint (po_projection S) x.
Proof.
  destruct (po_stepOrFix S x) as [hstep | [hfix _]].
  - exfalso. apply hnf. exists (po_projection S x). exact hstep.
  - exact hfix.
Qed.

(* R1.8.R3 (C3-Idem) — idempotence on fixpoints is automatic. *)
Lemma c3_idempotent (S : ProjectionOperator) (x : Carrier) (h : IsFixpoint (po_projection S) x) :
  po_projection S (po_projection S x) = po_projection S x.
Proof. exact (f_equal (po_projection S) h). Qed.

(* R1.8.L1 (Fix-Stab) — fixpoints are ρ_M-stable. *)
Lemma fix_stable (S : ProjectionOperator) (x : Carrier) (h : IsFixpoint (po_projection S) x) :
  forall n, iterate (po_projection S) n x = x.
Proof. exact (iterate_fixpoint (po_projection S) x h). Qed.

(* R1.8.T2 (Fix=NF) — under PA-FixNF, fixpoints coincide with normal forms (converse NF⟹Fix is the
   free C1 half; forward Fix⟹NF is the PA-FixNF commitment). *)
Lemma fix_eq_nf (S : ProjectionOperator)
  (paFixNF : FixpointsAreNormalForms (po_projection S) (po_reduction S)) (x : Carrier) :
  IsFixpoint (po_projection S) x <-> NormalForm (po_reduction S) x.
Proof.
  split.
  - intro h. exact (proj1 (paFixNF x) h).
  - intro hnf. exact (nf_subset_fix S x hnf).
Qed.

(* R1.8.D4 (Rec-Proj) — the canonical fixpoint map CFix(ρ_M) = the R0 ReachesFixpoint at ρ_M. *)
Definition CanonicalForm (S : ProjectionOperator) (x f : Carrier) : Prop :=
  ReachesFixpoint (po_projection S) x f.
Lemma canonicalForm_unique (S : ProjectionOperator) (x f g : Carrier)
  (hf : CanonicalForm S x f) (hg : CanonicalForm S x g) : f = g.
Proof. exact (reaches_unique (po_projection S) x f g hf hg). Qed.

End R1_8.

(* R1.8 deferrals (cross-rank, not stubbed): Dead-End (T3) depth-decrement d_M(ρ_M x)=d_M(x)-1 and
   RP=Abs (T4, CFix as the abstraction of a Galois insertion) need d_M / ≤_ρ → R1.10; Obs-Lab (R1.1.D8)
   / Obs-Lab-WD (R1.1.T1) need the Observable Contract codomain → assembled with the instances. *)

Print Assumptions nf_subset_fix.
Print Assumptions fix_eq_nf.
Print Assumptions fix_stable.
Print Assumptions canonicalForm_unique.

(* ## R1.9 — Aspect Partition.
   The aspects ↓_M (ConvergentAspect) / ∞_M (PersistentAspect) are the R0.2 dichotomy at ρ_M (R1.4);
   Part (T3) is the R1.4 exhaustiveness/disjointness.  New here: the lattice operators (Pre_ρ D1,
   T^conv/T^pers D2, L-Mono L1) and the ρ_M-closure of each aspect (↓-Closed T1 = R0.2
   convergent_closed, ∞-Closed T2).  WN-Tot (T4)/NWF-NE (T5) restate R1.2 predicates; Inf-Dual (T7)
   is a tower bridge → R6.9. *)
Section R1_9.
Context {Carrier : Type}.

(* R1.9.D1 (Pre_ρ) — ρ-predecessor operator. *)
Definition PreImage (projection : Carrier -> Carrier) (X : Carrier -> Prop) (x : Carrier) : Prop := X (projection x).
(* R1.9.D2 (T^conv / T^pers) — aspect operators. *)
Definition Tconv (projection : Carrier -> Carrier) (X : Carrier -> Prop) (x : Carrier) : Prop :=
  IsFixpoint projection x \/ PreImage projection X x.
Definition Tpers (projection : Carrier -> Carrier) (X : Carrier -> Prop) (x : Carrier) : Prop :=
  ~ IsFixpoint projection x /\ PreImage projection X x.

(* R1.9.L1 (L-Mono) — the aspect operators are monotone. *)
Lemma tconv_mono (projection : Carrier -> Carrier) (X Y : Carrier -> Prop) (h : forall z, X z -> Y z) :
  forall x, Tconv projection X x -> Tconv projection Y x.
Proof. intros x [hf | hp]; [left; exact hf | right; exact (h _ hp)]. Qed.
Lemma tpepo_mono (projection : Carrier -> Carrier) (X Y : Carrier -> Prop) (h : forall z, X z -> Y z) :
  forall x, Tpers projection X x -> Tpers projection Y x.
Proof. intros x [hnf hp]. split; [exact hnf | exact (h _ hp)]. Qed.

(* R1.9.T1 (↓-Closed) — the convergent aspect is ρ_M-closed (= R0.2 convergent_closed). *)
Lemma convergentAspect_closed (projection : Carrier -> Carrier) (x : Carrier)
  (h : ConvergentAspect projection x) : ConvergentAspect projection (projection x).
Proof. exact (convergent_closed projection x h). Qed.

(* if ρ_M(x) converges then so does x (one extra step). *)
Lemma conv_of_conv_projection (projection : Carrier -> Carrier) (x : Carrier)
  (h : ConvergentInSteps projection (projection x)) : ConvergentInSteps projection x.
Proof.
  destruct h as [n hn]. exists (S n).
  assert (e : iterate projection (S n) x = iterate projection n (projection x)).
  { exact (eq_sym (iterate_shift projection n x)). }
  rewrite e. exact hn.
Qed.

(* R1.9.T2 (∞-Closed) — the persistent aspect is ρ_M-closed. *)
Lemma persistentAspect_closed (projection : Carrier -> Carrier) (x : Carrier)
  (h : PersistentAspect projection x) : PersistentAspect projection (projection x).
Proof. intro hc. exact (h (conv_of_conv_projection projection x hc)). Qed.

(* R1.9.T3 (Part) — the aspect partition 𝒰 = ↓_M ⊔ ∞_M: exhaustive and disjoint (R1.4). *)
Lemma aspect_partition (em : forall P : Prop, P \/ ~ P) (projection : Carrier -> Carrier) (x : Carrier) :
  (ConvergentAspect projection x \/ PersistentAspect projection x) /\
  ~ (ConvergentAspect projection x /\ PersistentAspect projection x).
Proof.
  split.
  - exact (aspect_exhaustive em projection x).
  - intros [hc hp]. exact (aspect_disjoint projection x hc hp).
Qed.

(* R1.9.T4 (WN-Tot) — PA-WN gives every element a terminating →_ρ-path (restates the axiom). *)
Lemma wn_total (reduction : Carrier -> Carrier -> Prop) (hwn : WeakNormalization reduction) (x : Carrier) :
  exists y, ReductionReachable reduction x y /\ NormalForm reduction y.
Proof. exact (hwn x). Qed.

(* R1.9.T5 (NWF-NE) — PA-NWF makes the persistent aspect non-empty (restates the axiom). *)
Lemma nwf_nonempty (projection : Carrier -> Carrier) (hnwf : NonWellFounded projection) :
  exists x, PersistentAspect projection x.
Proof. exact hnwf. Qed.

End R1_9.

(* R1.9 deferrals (tower bridge, not stubbed): Inf-Dual (R1.9.T7, horizontal-vertical infinity duality)
   → R6.9; the Asp-Strat (D3) fixed-point characterization (↓_M = lfp T^conv, ∞_M = gfp T^pers) uses
   Tarski (L-Mono above is its monotonicity premise). *)

Print Assumptions convergentAspect_closed.
Print Assumptions persistentAspect_closed.
Print Assumptions aspect_partition.

(* ## R1.10 — Derivation Height d_M.
   ≤_ρ (D1) is ρ_M-reachability (a preorder, ≤ρ-PO L1); d_M (D2) is the derivation height = the R0.3
   IsOrbitDepth at ρ_M.  d-WD (T1) = orbitDepth_unique, Depth-Dec (T2, d_M(ρ_M x)=d_M(x)-1) =
   orbitDepth_step (discharges the deferred R1.8 Dead-End depth-decrement), Fix-D0 (T3, fixpoints have
   depth 0).  RP=Abs (R1.8.T4) is the order-theoretic packaging; its core is canonicalForm_unique +
   derivationHeight_step. *)
Section R1_10.
Context {Carrier : Type}.

(* R1.10.D1 (≤_ρ) — the ρ_M-reachability preorder. *)
Definition ReachableVia (projection : Carrier -> Carrier) (x y : Carrier) : Prop :=
  exists n, iterate projection n x = y.
(* R1.10.L1 (≤ρ-PO) — reflexivity and transitivity. *)
Lemma reachableVia_refl (projection : Carrier -> Carrier) (x : Carrier) : ReachableVia projection x x.
Proof. exists 0. reflexivity. Qed.
Lemma reachableVia_trans (projection : Carrier -> Carrier) (x y z : Carrier)
  (hxy : ReachableVia projection x y) (hyz : ReachableVia projection y z) : ReachableVia projection x z.
Proof.
  destruct hxy as [n hn]. destruct hyz as [m hm].
  exists (n + m). rewrite iterate_add_l. rewrite hn. exact hm.
Qed.

(* R1.10.D2 (d_M) — the derivation height = the R0.3 IsOrbitDepth at ρ_M. *)
Definition DerivationHeight (projection : Carrier -> Carrier) (x : Carrier) (n : nat) : Prop :=
  IsOrbitDepth projection x n.
(* R1.10.T1 (d-WD) — well-defined (unique). *)
Lemma derivationHeight_unique (projection : Carrier -> Carrier) (x : Carrier) (n m : nat)
  (hn : DerivationHeight projection x n) (hm : DerivationHeight projection x m) : n = m.
Proof. exact (orbitDepth_unique projection x n m hn hm). Qed.
(* R1.10.T2 (Depth-Dec) — strict depth decrease d_M(ρ_M x)=d_M(x)-1 (discharges R1.8 Dead-End depth). *)
Lemma derivationHeight_step (projection : Carrier -> Carrier) (x : Carrier) (n : nat)
  (h : DerivationHeight projection x (S n)) : DerivationHeight projection (projection x) n.
Proof. exact (orbitDepth_step projection x n h). Qed.
(* R1.10.T3 (Fix-D0) — fixpoints have derivation height zero. *)
Lemma fixpoint_depth_zero (projection : Carrier -> Carrier) (x : Carrier) (h : IsFixpoint projection x) :
  DerivationHeight projection x 0.
Proof. split; [exact h | intros m hm; inversion hm]. Qed.

End R1_10.

(* R1.10 deferrals (cross-rank, not stubbed): dM-Domain (R1.10.R2: d_M total exactly on ↓_M; persistent
   counterpart n_M, R2.3.D10); RP=Abs Galois packaging (R1.8.T4) — core is canonicalForm_unique /
   derivationHeight_step here. *)

Print Assumptions reachableVia_trans.
Print Assumptions derivationHeight_unique.
Print Assumptions derivationHeight_step.
Print Assumptions fixpoint_depth_zero.

(* ## R1.11 — Canonical Normal Form Map.
   CFix(ρ_M) is the R0 ReachesFixpoint at ρ_M (= R1.8 CanonicalForm).  CNF-Ex (T1): convergent ⟹
   reaches a fixpoint; under PA-FixNF that fixpoint is a normal form.  CNF-Uniq (T2, Church–Rosser for
   ρ_M-orbits) = reaches_unique.  CNF-Stab (T3): the canonical form is stable (idempotent).  Abs=RP
   (T4)/Abs-R0 (D2) are the abstraction-bridge restatement → R3/R4. *)
Section R1_11.
Context {Carrier : Type}.

(* R1.11.T1 (CNF-Ex) — existence: every convergent element reaches a fixpoint (its canonical form). *)
Lemma cnf_existence (projection : Carrier -> Carrier) (x : Carrier)
  (h : ConvergentInSteps projection x) : exists f, ReachesFixpoint projection x f.
Proof. destruct h as [n hn]. exists (iterate projection n x). split; [exact hn | exists n; reflexivity]. Qed.

(* under PA-FixNF, the canonical form is a normal form. *)
Lemma cnf_normalForm (projection : Carrier -> Carrier) (reduction : Carrier -> Carrier -> Prop)
  (paFixNF : FixpointsAreNormalForms projection reduction) (x f : Carrier)
  (h : ReachesFixpoint projection x f) : NormalForm reduction f.
Proof. exact (proj1 (paFixNF f) (proj1 h)). Qed.

(* R1.11.T2 (CNF-Uniq) — orbit-scoped uniqueness (Church–Rosser for ρ_M-orbits). *)
Lemma cnf_uniqueness (projection : Carrier -> Carrier) (x f g : Carrier)
  (hf : ReachesFixpoint projection x f) (hg : ReachesFixpoint projection x g) : f = g.
Proof. exact (reaches_unique projection x f g hf hg). Qed.

(* R1.11.T3 (CNF-Stab) — the canonical form is stable (it reaches itself; CFix idempotent). *)
Lemma cnf_stable (projection : Carrier -> Carrier) (x f : Carrier)
  (h : ReachesFixpoint projection x f) : ReachesFixpoint projection f f.
Proof. split; [exact (proj1 h) | exists 0; reflexivity]. Qed.

End R1_11.

(* R1.11 deferrals (cross-rank, not stubbed): Abs-R0 (R1.11.D2) and Abs=RP (R1.11.T4, abstraction =
   recursive projection) restate CFix as the abstraction half of the Galois insertion (with RP=Abs
   R1.8.T4); the observer/abstraction reading is developed at R3.1. *)

Print Assumptions cnf_existence.
Print Assumptions cnf_uniqueness.
Print Assumptions cnf_stable.
Print Assumptions cnf_normalForm.

(* ## R1.12 — Normal-Form Fibers and Church-Rosser Equivalence.
   NFC-NM (D1): the normal-form fiber over f = the set reaching f (= R0 InFiber at ρ_M).  ≃_M (D2,
   Church–Rosser orbit equivalence) = the R0 ObservableEquivalence at ρ_M.  ≃-Eq (T1): ≃_M is a PER
   (symmetric + transitive on 𝒰, reflexive exactly on the convergent domain dom CFix — partial since
   CFix is partial); reuses the R0 PER lemmas.  CNF=CR (T2)/Orb-Bic (L1), forward: ≃_M elements share
   a common ρ_M-reduct.  Fibers are disjoint. *)
Section R1_12.
Context {Carrier : Type}.

(* R1.12.D1 (NFC-NM) — the normal-form fiber over f. *)
Definition NormalFormFiber (projection : Carrier -> Carrier) (f x : Carrier) : Prop :=
  ReachesFixpoint projection x f.
(* R1.12.D2 (≃_M) — Church–Rosser orbit equivalence = R0 ObservableEquivalence at ρ_M. *)
Definition ChurchRosserEquivalence (projection : Carrier -> Carrier) (x y : Carrier) : Prop :=
  ObservableEquivalence projection x y.

(* R1.12.T1 (≃-Eq) — ≃_M is a PER (symmetric + transitive; reflexive on the convergent domain). *)
Lemma churchRosser_symm (projection : Carrier -> Carrier) (x y : Carrier)
  (h : ChurchRosserEquivalence projection x y) : ChurchRosserEquivalence projection y x.
Proof. exact (observableEquivalence_symm projection x y h). Qed.
Lemma churchRosser_trans (projection : Carrier -> Carrier) (x y z : Carrier)
  (hxy : ChurchRosserEquivalence projection x y) (hyz : ChurchRosserEquivalence projection y z) :
  ChurchRosserEquivalence projection x z.
Proof. exact (observableEquivalence_trans projection x y z hxy hyz). Qed.
Lemma churchRosser_refl_of_convergent (projection : Carrier -> Carrier) (x : Carrier)
  (h : IsConvergent projection x) : ChurchRosserEquivalence projection x x.
Proof. exact (observableEquivalence_refl_of_convergent projection x h). Qed.

(* R1.12.T2 (CNF=CR) / L1 (Orb-Bic), forward — ≃_M elements share a common ρ_M-reduct. *)
Lemma churchRosser_common_reduct (projection : Carrier -> Carrier) (x y : Carrier)
  (h : ChurchRosserEquivalence projection x y) :
  exists z, ReachableVia projection x z /\ ReachableVia projection y z.
Proof. destruct h as [f [hxf hyf]]. exists f. split; [exact (proj2 hxf) | exact (proj2 hyf)]. Qed.

(* R1.12 (NFC partition) — normal-form fibers are disjoint. *)
Lemma normalFormFiber_disjoint (projection : Carrier -> Carrier) (f g x : Carrier)
  (hf : NormalFormFiber projection f x) (hg : NormalFormFiber projection g x) : f = g.
Proof. exact (reaches_unique projection x f g hf hg). Qed.

End R1_12.

(* R1.12 deferrals (cross-rank, not stubbed): the reverse of Orb-Bic (L1) / full CNF=CR (T2, common
   →_ρ-reduct gives ≃_M) needs the PA-Conf →_ρ/ρ_M-orbit linkage; the ∞_M (topological) reading of ≃_M
   uses the 𝒯-limit (R1.7) / ≃∞ (R2.3.D7). *)

Print Assumptions churchRosser_symm.
Print Assumptions churchRosser_trans.
Print Assumptions churchRosser_refl_of_convergent.
Print Assumptions churchRosser_common_reduct.
Print Assumptions normalFormFiber_disjoint.

(* ## R1 — deferred-item registry (audit trail).
   Every R1 Def/Thm/Lem/Cor is formalized above or listed here as deferred-by-nature (cross-rank
   dependency or metatheorem, with home rank); none is stubbed.
     R1.1.D8/T1    Obs-Lab / Obs-Lab-WD        — Observable Contract codomain -> with the instances
     R1.2.R1/R3/R4 WN-vs-SN, OC-2, Prod-SingleStep — non-det witness / PV step-weight -> R3 / instances
     R1.3.Ax2/D1   PA-Reach (full ω_≈), CPer   — recurrence core done; topological face + CPer -> R2.3
     R1.3.T2/T3/T4 Reach-Fin/Top/Decomp        — ω-limit machinery -> R2.3 / R1.7 (convergence done)
     R1.4.T1/T2    Mode-Comp (i)(iii), Nat-CC  — convergence-mode coverage (PA-WN_top) -> R1.7/R1.9
     R1.5.D2/D3/D4/T1  LA_M, Ax-Profile, CRPT-Inst, Prof-CC — model-correspondence bookkeeping -> R4
     R1.6          M_Bisim, full Ax-Ind, No-Split — ≈/CFix witness -> R2; independence metatheorem
     R1.7.R1       Top-Inst                    — 𝒯 a free substrate parameter (no obligation)
     R1.8.T4       RP=Abs (Galois insertion)   — order packaging; core done (canonicalForm_unique)
     R1.9.T7/D3    Inf-Dual, Asp-Strat lfp/gfp — tower duality -> R6.9; Tarski characterization
     R1.10.R2      dM-Domain, n_M              — persistent reachability depth -> R2.3
     R1.11.D2/T4   Abs-R0, Abs=RP              — abstraction / observer reading -> R3.1
     R1.12.L1/T2   Orb-Bic (reverse), CNF=CR (full) — →_ρ confluence linkage; ≃_M on ∞_M -> R2.3 *)

(* ## R2.1 — Orbit Signature and Horizon Predicates (CRPT instance, π := ρ_M).
   H_S (R2.1.D1) = KernelHorizon at ρ_M (one-step kernel |ρ_M⁻¹(ρ_M x)|>1); H_I (R2.1.D2) =
   InvariantHorizon; H_O (R2.1.D4) = DepthHorizon (d_M=1); ker(ρ_M,·) (R2.1.D3) = InKernel.
   H_I-WD (R2.1.T2) = invariantHorizon_well_defined (R0.3.T2) at ρ_M; d_M = IsOrbitDepth
   (= R1.10 DerivationHeight).  Authored: H_I-Dec (R2.1.C1), Sig-Dep (R2.1.T1), sig-Insuf (R2.1.R6). *)
Section R2_1.
Context {Carrier : Type}.

(* KernelHorizon is constant on each one-step kernel: for z ∈ ker_π(x), H_K(x) <-> H_K(z) (same
   preimage set).  Basis of the decision criterion (the H_K-component of the signature is automatic). *)
Lemma kernelHorizon_kernel_invariant : (forall P : Prop, P \/ ~ P) ->
  forall (projection : Carrier -> Carrier) (x z : Carrier),
    InKernel projection x z -> (KernelHorizon projection x <-> KernelHorizon projection z).
Proof.
  intros em projection x z hxz. unfold InKernel in hxz. split.
  - intros [w [hw hwx]]. unfold InKernel in hw. destruct (em (w = z)) as [hwz | hwz].
    + subst w. exists x. split. unfold InKernel. symmetry. exact hxz. intro h. apply hwx. symmetry. exact h.
    + exists w. split. unfold InKernel. rewrite hw. symmetry. exact hxz. exact hwz.
  - intros [w [hw hwz]]. unfold InKernel in hw. destruct (em (w = x)) as [hwx | hwx].
    + subst w. exists z. split. unfold InKernel. exact hxz. intro h. apply hwz. symmetry. exact h.
    + exists w. split. unfold InKernel. rewrite hw. exact hxz. exact hwx.
Qed.

(* R2.1.C1 (H_I-Dec): the decision criterion — H_I determined by one-step-kernel depth-uniformity,
   no signature self-reference.  H_I(x) <-> H_K(x) /\ every kernel-sibling shares x's orbit depth. *)
Lemma invariantHorizon_decision : (forall P : Prop, P \/ ~ P) ->
  forall (projection : Carrier -> Carrier) (x : Carrier),
    InvariantHorizon projection x <->
    (KernelHorizon projection x /\ forall z, InKernel projection x z -> forall n, IsOrbitDepth projection x n <-> IsOrbitDepth projection z n).
Proof.
  intros em projection x. split.
  - intros [hk hall]. split. exact hk.
    intros z hz n. destruct (hall z hz) as [_ hdep]. destruct (hdep n) as [df db]. split; [exact db | exact df].
  - intros [hk hdep]. split. exact hk.
    intros z hz. split.
    + destruct (kernelHorizon_kernel_invariant em projection x z hz) as [kf kb]. split; [exact kb | exact kf].
    + intro n. destruct (hdep z hz n) as [df db]. split; [exact db | exact df].
Qed.

(* R2.1.T1 (Sig-Dep): the orbit signature determines the orbit depth. *)
Lemma signature_dependence : forall (projection : Carrier -> Carrier) (x y : Carrier) (n : nat),
  SameStructuralSignature projection x y -> IsOrbitDepth projection x n -> IsOrbitDepth projection y n.
Proof. intros projection x y n [_ hdep] hx. exact (proj1 (hdep n) hx). Qed.

End R2_1.

(* ## R2.1.R6 (sig-Insuf) — the orbit signature is not a complete NFC invariant.
   Two isomorphic depth-1 branch components with distinct fixpoints: Qa,Qa2 ↦ Qg (fixed),
   Qc,Qc2 ↦ Qh (fixed).  Qa and Qc have the SAME signature (H_K=⊤, d_π=1) yet Qa ≄_M Qc
   (canonical forms Qg ≠ Qh): sig_M(x)=sig_M(y) does not entail x ≃_M y. *)
Inductive Pt6 : Type := Qa | Qa2 | Qg | Qc | Qc2 | Qh.

Definition qproj (x : Pt6) : Pt6 :=
  match x with Qa => Qg | Qa2 => Qg | Qg => Qg | Qc => Qh | Qc2 => Qh | Qh => Qh end.

Lemma reachesFixpoint_Qa : ReachesFixpoint qproj Qa Qg.
Proof. split. unfold IsFixpoint; reflexivity. exists 1; reflexivity. Qed.
Lemma reachesFixpoint_Qc : ReachesFixpoint qproj Qc Qh.
Proof. split. unfold IsFixpoint; reflexivity. exists 1; reflexivity. Qed.

Lemma kernelHorizon_Qa : KernelHorizon qproj Qa.
Proof. exists Qa2. split. unfold InKernel; reflexivity. discriminate. Qed.
Lemma kernelHorizon_Qc : KernelHorizon qproj Qc.
Proof. exists Qc2. split. unfold InKernel; reflexivity. discriminate. Qed.

Lemma depth_Qa : IsOrbitDepth qproj Qa 1.
Proof. split. unfold IsFixpoint; reflexivity. intros m hm. assert (e : m = 0) by lia. subst m. unfold IsFixpoint; simpl; discriminate. Qed.
Lemma depth_Qc : IsOrbitDepth qproj Qc 1.
Proof. split. unfold IsFixpoint; reflexivity. intros m hm. assert (e : m = 0) by lia. subst m. unfold IsFixpoint; simpl; discriminate. Qed.

Lemma depth_Qa_iff : forall n, IsOrbitDepth qproj Qa n <-> n = 1.
Proof. intros n. split. intros h. exact (orbitDepth_unique qproj Qa n 1 h depth_Qa). intros ->. exact depth_Qa. Qed.
Lemma depth_Qc_iff : forall n, IsOrbitDepth qproj Qc n <-> n = 1.
Proof. intros n. split. intros h. exact (orbitDepth_unique qproj Qc n 1 h depth_Qc). intros ->. exact depth_Qc. Qed.

Lemma sameStructuralSignature_Qac : SameStructuralSignature qproj Qa Qc.
Proof.
  split.
  - split; intros _; [exact kernelHorizon_Qc | exact kernelHorizon_Qa].
  - intros n. split; intro h.
    + apply (proj2 (depth_Qc_iff n)). exact (proj1 (depth_Qa_iff n) h).
    + apply (proj2 (depth_Qa_iff n)). exact (proj1 (depth_Qc_iff n) h).
Qed.

(* R2.1.R6 (sig-Insuf): equal signature, distinct canonical form — Qa ≄_M Qc. *)
Lemma sameSignature_not_churchRosser : SameStructuralSignature qproj Qa Qc /\ ~ ObservableEquivalence qproj Qa Qc.
Proof.
  split. exact sameStructuralSignature_Qac.
  intros [f [haf hcf]].
  assert (hg : f = Qg) by exact (reaches_unique qproj Qa f Qg haf reachesFixpoint_Qa).
  assert (hh : f = Qh) by exact (reaches_unique qproj Qc f Qh hcf reachesFixpoint_Qc).
  rewrite hg in hh. discriminate hh.
Qed.

Print Assumptions kernelHorizon_kernel_invariant.
Print Assumptions invariantHorizon_decision.
Print Assumptions signature_dependence.
Print Assumptions sameSignature_not_churchRosser.

(* ## R2.2 — Six-Class Horizon Partition (CRPT instance, π := ρ_M).
   The six-class partition (6-Part R2.2.T1, F=∅ R2.2.T2) is the universal Boolean stratification
   (R0.4) at ρ_M with Q2 = KernelHorizon (H_S), Q3 = InvariantHorizon (H_I):
   boolean_stratification_exhaustive + five_classes + disjoint_* + classF_empty (all generic over the
   projection ⇒ the instance is by instantiation π := ρ_M; bridge CRPT-Class R0.4.T3).  Authored:
   the occupancy — each non-empty class A–E is inhabited (Six-Uniq R0.4.T2), so only F is empty. *)

(* supporting horizon facts for the Pt4 witness (Pa,Pb ↦ Pc ↦ Pf): *)
Lemma Pt4_kernelHorizon_Pc : KernelHorizon pprojection Pc.
Proof. exists Pf. split. unfold InKernel; reflexivity. discriminate. Qed.
Lemma Pt4_kernelHorizon_Pf : KernelHorizon pprojection Pf.
Proof. exists Pc. split. unfold InKernel; reflexivity. discriminate. Qed.
Lemma Pt4_not_invariantHorizon_Pf : ~ InvariantHorizon pprojection Pf.
Proof.
  intros [_ hall].
  assert (hk : InKernel pprojection Pf Pc) by (unfold InKernel; reflexivity).
  destruct (hall Pc hk) as [_ hdep].
  apply not_depth_Pc0. exact (proj2 (hdep 0) depth_Pf0).
Qed.

(* R2.2 occupancy — Class A: a non-fixpoint with no one-step sibling (linear orbit Px → Py → Pz). *)
Lemma classA_inhabited : ClassA qprojection Px.
Proof. split. unfold IsFixpoint; simpl; discriminate. exact not_kernelHorizon_Px. Qed.
(* Class B: a non-fixpoint with distinguishable kernel-siblings (Pc). *)
Lemma classB_inhabited : ClassB pprojection Pc.
Proof. split. unfold IsFixpoint; simpl; discriminate. split. exact Pt4_kernelHorizon_Pc. exact not_invariantHorizon_Pc. Qed.
(* Class C: a non-fixpoint with indistinguishable kernel-siblings (Pa). *)
Lemma classC_inhabited : ClassC pprojection Pa.
Proof. split. unfold IsFixpoint; simpl; discriminate. split. exact kernelHorizon_Pa. exact invariantHorizon_Pa. Qed.
(* Class E: a fixpoint with distinguishable predecessors (Pf). *)
Lemma classE_inhabited : ClassE pprojection Pf.
Proof. split. unfold IsFixpoint; reflexivity. split. exact Pt4_kernelHorizon_Pf. exact Pt4_not_invariantHorizon_Pf. Qed.

(* Class D witness: the one-point system (a single isolated fixpoint). *)
Inductive Pt1 : Type := pt1.
Definition oneproj (x : Pt1) : Pt1 := pt1.
Lemma not_kernelHorizon_pt1 : ~ KernelHorizon oneproj pt1.
Proof. intros [w [_ hwpt]]. destruct w. apply hwpt. reflexivity. Qed.
(* Class D: an isolated fixpoint (the one-point system). *)
Lemma classD_inhabited : ClassD oneproj pt1.
Proof. split. unfold IsFixpoint; reflexivity. exact not_kernelHorizon_pt1. Qed.

Print Assumptions classA_inhabited.
Print Assumptions classB_inhabited.
Print Assumptions classC_inhabited.
Print Assumptions classD_inhabited.
Print Assumptions classE_inhabited.

(* ## R2.3 — Persistent Orbit Equivalence and the ω-Limit (π := ρ_M).
   The discrete ω-limit ω(π,x) (R2.3.D1 ω-Lim): the points the orbit visits infinitely often.  On ↓_M
   it collapses to the canonical fixpoint — ω(π,x) = {CFix(x)} (Hybrid-TwoCanon R2.3.R1; engine
   certify_convergent_omega_limit_is_canonical_fixpoint).  ≃∞ (R2.3.D7) is equality of ω-limit sets —
   the kernel of the ω-limit map, hence a TOTAL equivalence (R2.3.T5 ≃∞-Eq), unlike the partial ≃_M
   (R1.12.T1); on ↓_M the two agree.  Q∞_M (R2.3.D8) is the quotient by ≃∞.  SC-1..SC-4 / CNF∞ /
   n_M / WF-NWF use the bisimulation/topology machinery (R1.3/R1.6/R1.7) and are deferred there. *)
Section R2_3.
Context {Carrier : Type}.

(* R2.3.D1 (ω-Lim): p is visited infinitely often along the orbit of x (equality shadow, exact on ↓_M). *)
Definition InOmegaLimit (projection : Carrier -> Carrier) (x p : Carrier) : Prop :=
  forall N, exists n, N <= n /\ iterate projection n x = p.

(* R2.3.D1 (ω-Lim), AOI form (ω_≈): the ω-limit in the bisimulation quotient — the class C is visited
   infinitely often along the orbit of x up to bisimilarity.  The persistent-aspect ω-limit, the genuine
   quotient notion the AOI/NWF theory needs (a persistent orbit only ever reaches classes). *)
Definition InOmegaLimitBisim (S : ProjectionOperator) (x C : Carrier) : Prop :=
  forall N, exists n, N <= n /\ po_bisimilar S (iterate (po_projection S) n x) C.

(* the orbit stabilises at its fixpoint: iterate k x = f, f fixed ⇒ every later iterate equals f. *)
Lemma iterate_const_after_fixpoint : forall (projection : Carrier -> Carrier) (x f : Carrier) (k : nat),
  IsFixpoint projection f -> iterate projection k x = f -> forall n, k <= n -> iterate projection n x = f.
Proof.
  intros projection x f k hf hk n hkn.
  replace n with (k + (n - k)) by lia.
  rewrite iterate_add_l, hk. apply (iterate_fixpoint projection f hf).
Qed.

(* R2.3 (Hybrid-TwoCanon / convergent bridge): on a convergent orbit the discrete ω-limit is exactly
   the canonical fixpoint. *)
Lemma omegaLimit_of_convergent : forall (projection : Carrier -> Carrier) (x f p : Carrier),
  ReachesFixpoint projection x f -> (InOmegaLimit projection x p <-> p = f).
Proof.
  intros projection x f p [hf [k hk]]. split.
  - intros hp. destruct (hp k) as [n [hkn hn]].
    rewrite <- hn. exact (iterate_const_after_fixpoint projection x f k hf hk n hkn).
  - intros ->. intros N. exists (k + N). split.
    + lia.
    + exact (iterate_const_after_fixpoint projection x f k hf hk (k + N) (Nat.le_add_r k N)).
Qed.

(* R2.3.D7 (≃∞): persistent orbit equivalence — same ω-limit set. *)
Definition PersistentEquivalence (projection : Carrier -> Carrier) (x y : Carrier) : Prop :=
  forall p, InOmegaLimit projection x p <-> InOmegaLimit projection y p.

(* R2.3.T5 (≃∞-Eq): ≃∞ is a TOTAL equivalence (reflexive everywhere, unlike the partial ≃_M). *)
Lemma persistentEquivalence_refl : forall (projection : Carrier -> Carrier) (x : Carrier), PersistentEquivalence projection x x.
Proof. intros projection x p. split; intro h; exact h. Qed.
Lemma persistentEquivalence_symm : forall (projection : Carrier -> Carrier) (x y : Carrier),
  PersistentEquivalence projection x y -> PersistentEquivalence projection y x.
Proof. intros projection x y h p. split; intro hh; [exact (proj2 (h p) hh) | exact (proj1 (h p) hh)]. Qed.
Lemma persistentEquivalence_trans : forall (projection : Carrier -> Carrier) (x y z : Carrier),
  PersistentEquivalence projection x y -> PersistentEquivalence projection y z -> PersistentEquivalence projection x z.
Proof. intros projection x y z hxy hyz p. split; intro hh; [exact (proj1 (hyz p) (proj1 (hxy p) hh)) | exact (proj2 (hxy p) (proj2 (hyz p) hh))]. Qed.

(* R2.3.D7 (≃∞), ↓_M coincidence: convergent elements reaching the same fixpoint are ≃∞. *)
Lemma persistentEquivalence_of_convergent : forall (projection : Carrier -> Carrier) (x y f : Carrier),
  ReachesFixpoint projection x f -> ReachesFixpoint projection y f -> PersistentEquivalence projection x y.
Proof.
  intros projection x y f hx hy p. split; intro h.
  - apply (proj2 (omegaLimit_of_convergent projection y f p hy)). exact (proj1 (omegaLimit_of_convergent projection x f p hx) h).
  - apply (proj2 (omegaLimit_of_convergent projection x f p hx)). exact (proj1 (omegaLimit_of_convergent projection y f p hy) h).
Qed.

(* R2.3.D7 (≃∞), AOI form: persistent orbit equivalence in the bisimulation quotient. *)
Definition PersistentEquivalenceBisim (S : ProjectionOperator) (x y : Carrier) : Prop :=
  forall C, InOmegaLimitBisim S x C <-> InOmegaLimitBisim S y C.

Lemma persistentEquivalenceBisim_refl : forall (S : ProjectionOperator) (x : Carrier),
  PersistentEquivalenceBisim S x x.
Proof. intros S x C. reflexivity. Qed.

Lemma persistentEquivalenceBisim_symm : forall (S : ProjectionOperator) (x y : Carrier),
  PersistentEquivalenceBisim S x y -> PersistentEquivalenceBisim S y x.
Proof. intros S x y h C. symmetry. apply h. Qed.

Lemma persistentEquivalenceBisim_trans : forall (S : ProjectionOperator) (x y z : Carrier),
  PersistentEquivalenceBisim S x y -> PersistentEquivalenceBisim S y z ->
  PersistentEquivalenceBisim S x z.
Proof. intros S x y z hxy hyz C. rewrite (hxy C). apply hyz. Qed.

Lemma iterate_projection_swap : forall (S : ProjectionOperator) (n : nat) (x : Carrier),
  iterate (po_projection S) n (po_projection S x) = iterate (po_projection S) (n + 1) x.
Proof.
  intros S n x. induction n as [| k ih]; simpl.
  - reflexivity.
  - rewrite ih. reflexivity.
Qed.

(* the AOI ω-limit is shift-invariant: ρ_M(x) ≃∞ x — places the cycle point in its own co-kernel. *)
Lemma inOmegaLimitBisim_shift : forall (S : ProjectionOperator) (x C : Carrier),
  InOmegaLimitBisim S (po_projection S x) C <-> InOmegaLimitBisim S x C.
Proof.
  intros S x C. split.
  - intros h N. destruct (h N) as [n [hn hb]]. exists (n + 1). split.
    + lia.
    + rewrite <- iterate_projection_swap. exact hb.
  - intros h N. destruct (h (N + 1)) as [m [hm hb]]. exists (m - 1). split.
    + lia.
    + rewrite iterate_projection_swap. replace (m - 1 + 1) with m by lia. exact hb.
Qed.

(* R2.3.D2 (SC-1): ω-limit bisimulation fixation — from some N on, every iterate is bisimilar to the
   iterate at N (orbit trace eventually class-constant; ω-limit a singleton). *)
Definition satisfiesSC1 (S : ProjectionOperator) (x : Carrier) : Prop :=
  exists N, forall n, N <= n -> po_bisimilar S (iterate (po_projection S) n x) (iterate (po_projection S) N x).

(* R2.3.D5 (SC-4): finite symbolic orbit (|{[ρ_M^n(x)]_≈}| < ∞) — every iterate is bisimilar to one of
   the first N+1 iterates. *)
Definition satisfiesSC4 (S : ProjectionOperator) (x : Carrier) : Prop :=
  exists N, forall n, exists k, k <= N /\ po_bisimilar S (iterate (po_projection S) n x) (iterate (po_projection S) k x).

(* R2.3 (SC-1 => SC-4, a fortiori): eventually class-constant => finitely many classes. *)
Lemma satisfiesSC1_imp_satisfiesSC4 (S : ProjectionOperator) (hrefl : forall a, po_bisimilar S a a)
  (x : Carrier) (h : satisfiesSC1 S x) : satisfiesSC4 S x.
Proof.
  destruct h as [N hN]. exists N. intro n.
  assert (n <= N \/ N <= n) as [hle | hge] by lia.
  - exists n. split; [ exact hle | apply hrefl ].
  - exists N. split; [ lia | apply hN; exact hge ].
Qed.

(* R2.3.D6 (CNF∞-Def): the persistent canonical form for SC-1 elements — the unique bisimulation class in
   the ω-limit ω_≈(x).  c is the CNF∞ candidate iff it lies in the AOI ω-limit (InOmegaLimitBisim); under
   SC-1 this class is unique (T4) and a ρ̄_M-fixpoint (T3). *)
Definition IsCanonicalOrbitInvariant (S : ProjectionOperator) (x c : Carrier) : Prop :=
  InOmegaLimitBisim S x c.

(* R2.3.T3 (CNF∞-Ex): every SC-1 element has a CNF∞ class — the eventual stable class [ρ_M^N(x)]_≈,
   which lies in the ω-limit and is a ρ̄_M-fixpoint (ρ_M(c) ≈ c, since N+1 >= N). *)
Lemma satisfiesSC1_canonicalOrbitInvariant_exists (S : ProjectionOperator) (x : Carrier)
  (h : satisfiesSC1 S x) :
  exists c, IsCanonicalOrbitInvariant S x c /\ po_bisimilar S (po_projection S c) c.
Proof.
  destruct h as [N hN]. exists (iterate (po_projection S) N x). split.
  - intros N'. exists (N + N'). split; [ lia | apply hN; lia ].
  - exact (hN (Datatypes.S N) ltac:(lia)).
Qed.

(* R2.3.T4 (CNF∞-Uniq): under SC-1 any two ω-limit classes coincide up to bisimilarity (both stabilise to
   the single class [ρ_M^N(x)]_≈), so CNF∞ is unique. *)
Lemma canonicalOrbitInvariant_unique (S : ProjectionOperator)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x c c' : Carrier) (h : satisfiesSC1 S x)
  (hc : IsCanonicalOrbitInvariant S x c) (hc' : IsCanonicalOrbitInvariant S x c') :
  po_bisimilar S c c'.
Proof.
  destruct h as [N hN].
  destruct (hc N) as [n [hn hbn]].
  destruct (hc' N) as [m [hm hbm]].
  apply (htrans _ (iterate (po_projection S) N x) _).
  - apply (htrans _ (iterate (po_projection S) n x) _); [ apply hsymm; exact hbn | apply hN; exact hn ].
  - apply (htrans _ (iterate (po_projection S) m x) _); [ apply hsymm; apply hN; exact hm | exact hbm ].
Qed.

(* Generic helper (first used by SC4-EP below; reused at R5): bisimulation-equivariance (C2, R1.8.D1)
   lifts along iteration. *)
Lemma bisimilar_iterate (S : ProjectionOperator) (x y : Carrier) (h : po_bisimilar S x y) :
  forall n, po_bisimilar S (iterate (po_projection S) n x) (iterate (po_projection S) n y).
Proof.
  induction n as [| k ih]; simpl.
  - exact h.
  - apply (po_equivariance S). exact ih.
Qed.

(* Generic helper (first used by SC4-EP below; reused at R5): π^k ∘ π^m = π^(k+m). *)
Lemma iterate_compose (projection : Carrier -> Carrier) (k m : nat) (x : Carrier) :
  iterate projection k (iterate projection m x) = iterate projection (k + m) x.
Proof.
  induction k as [| j ih]; simpl.
  - reflexivity.
  - rewrite ih. reflexivity.
Qed.

(* R2.3.T1 (SC4-EP): a finite symbolic orbit is eventually periodic.  Decidable ≈ gives the
   representative-index map rep n (least k <= N with ρ^n x ≈ ρ^k x) by bounded search; pigeonhole on rep
   over {0..N+1} yields a collision ρ^a x ≈ ρ^b x (a<b<=N+1), and C2-equivariance propagates it to a
   period p = b - a from index a.  em + decidable ≈ = the constructive form of the classical pigeonhole. *)
Theorem satisfiesSC4_eventually_periodic (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (x : Carrier) (h : satisfiesSC4 S x) :
  exists a b, a < b /\
    forall n, po_bisimilar S (iterate (po_projection S) (n + a) x) (iterate (po_projection S) (n + b) x).
Proof.
  destruct h as [N hN].
  pose (bb := fun n k => if decBisim (iterate (po_projection S) n x) (iterate (po_projection S) k x) then true else false).
  pose (rep := fun n => boundedSearch (bb n) 0 (N + 1)).
  assert (bb_of : forall n k, po_bisimilar S (iterate (po_projection S) n x) (iterate (po_projection S) k x) -> bb n k = true).
  { intros n k hb. unfold bb.
    destruct (decBisim (iterate (po_projection S) n x) (iterate (po_projection S) k x)) as [hy | hno];
      [ reflexivity | exfalso; exact (hno hb) ]. }
  assert (bb_true : forall n k, bb n k = true -> po_bisimilar S (iterate (po_projection S) n x) (iterate (po_projection S) k x)).
  { intros n k hbk. unfold bb in hbk.
    destruct (decBisim (iterate (po_projection S) n x) (iterate (po_projection S) k x)) as [hy | hno];
      [ exact hy | discriminate hbk ]. }
  assert (hrep : forall n, rep n <= N /\ po_bisimilar S (iterate (po_projection S) n x) (iterate (po_projection S) (rep n) x)).
  { intro n. destruct (hN n) as [k [hkN hk]].
    assert (hex : exists j, 0 <= j /\ j < 0 + (N + 1) /\ bb n j = true)
      by (exists k; split; [ lia | split; [ lia | exact (bb_of n k hk) ] ]).
    destruct (boundedSearch_finds (bb n) (N + 1) 0 hex) as [htrue hlt].
    split; [ unfold rep; lia | exact (bb_true n (rep n) htrue) ]. }
  destruct (pigeonhole em N rep (fun i _ => proj1 (hrep i))) as [a [b [hab [hbN hgab]]]].
  assert (hcol : po_bisimilar S (iterate (po_projection S) a x) (iterate (po_projection S) b x)).
  { apply (htrans _ (iterate (po_projection S) (rep a) x) _).
    - exact (proj2 (hrep a)).
    - rewrite hgab. apply hsymm. exact (proj2 (hrep b)). }
  exists a, b. split; [ exact hab | intro n ].
  rewrite <- (iterate_compose (po_projection S) n a x).
  rewrite <- (iterate_compose (po_projection S) n b x).
  exact (bisimilar_iterate S _ _ hcol n).
Qed.

End R2_3.

Print Assumptions iterate_const_after_fixpoint.
Print Assumptions omegaLimit_of_convergent.
Print Assumptions satisfiesSC4_eventually_periodic.
Print Assumptions persistentEquivalence_trans.
Print Assumptions persistentEquivalence_of_convergent.
Print Assumptions persistentEquivalenceBisim_trans.
Print Assumptions inOmegaLimitBisim_shift.
Print Assumptions satisfiesSC1_canonicalOrbitInvariant_exists.
Print Assumptions canonicalOrbitInvariant_unique.

(* ## R2 — deferred-item registry (audit trail).
   Every R2 item is formalized above or deferred-by-nature (instance bridge discharged by
   instantiation, or cross-rank topology/bisimulation/quotient/tower dependency); none is stubbed.
     R0.3.T5 CRPT-Horiz, R0.4.T3 CRPT-Class — instance bridges (π := ρ_M): discharged by instantiation
                                              (R0.3/R0.4 predicates generic ⇒ KernelHorizon/InvariantHorizon/
                                              Class* ARE the CRPT H_S/H_I/six-class at ρ_M, R2.1/R2.2).
     R2.1.D5  sig_M native form           — (H_K,d) core = SameStructuralSignature; ∞-form (trace tail) -> R5.
     R2.1.D6  HP horizon profile          — components done; packaged profile -> R3.1 observer triple.
     R2.3.D2–D5 SC-1..SC-4                 — the SC-2/SC-3 topological faces (SC-1/SC-4 are formalized above).
     R2.3.D8  Q∞_M                        — persistent quotient -> quotient construction (R3/R4).
     R2.3.D10 n_M reachability depth      — persistent depth -> R1.10.R2 dM-Domain.
     R2.3.T9  WF-NWF-Dual                 — graded WF/NWF duality -> R5.4.
     R2.2.R4  Fstar-Distinct              — NWF class F* (persistent 12-class) -> R5/R6. *)

(* ## R3.1 — The Observable Triple (π := ρ_M).
   𝒪(x) = (PV(x), H(x), D(x)) (R3.1.D5 Obs-Triple; engine ObserverTriple/observe) reads off prior
   structure — no new axiom (R3.1.T1 Obs-Const, discharged by construction).  PV (R3.1.D2 PV-Obs),
   unweighted (w≡1, V=(ℕ,+,0)) = orbit length = IsOrbitDepth (engine observe_length); H (R3.1.D3 HC-Obs)
   = six-class label (R2.2), coords IsFixpoint/KernelHorizon/InvariantHorizon; D (R3.1.D4 AD-Obs) =
   aspect discriminator {WF,NWF} = IsConvergent/IsPersistent (R1.9; engine aspect_discriminator).
   SameObservable (R3.1.R3 Disc-Obs) = kernel of 𝒪.  𝒪 is strictly finer than ≃_M: only D is
   ≃_M-invariant (aspect_churchRosser_invariant); PV/H separate within a ≃_M class
   (observer_refines_churchRosser).  Behav-F (D1) + Obs-Nat (T2) / Obs-Pres (T3) need homomorphisms (R4),
   deferred there; Prod-Conn / Coal-Term are commentary. *)
Section R3_1.
Context {Carrier : Type}.

(* R3.1.D2 (PV-Obs), unweighted: PV(orbit(x)) = orbit length = derivation height. *)
Definition PathValuation (projection : Carrier -> Carrier) (x : Carrier) (n : nat) : Prop := IsOrbitDepth projection x n.
(* R3.1.D4 (AD-Obs): aspect discriminator, WF half (NWF = IsPersistent). *)
Definition AspectWF (projection : Carrier -> Carrier) (x : Carrier) : Prop := IsConvergent projection x.
(* R3.1.D3 (HC-Obs): same six-class horizon label = agree on Q1/Q2/Q3. *)
Definition SameHorizonClass (projection : Carrier -> Carrier) (x y : Carrier) : Prop :=
  (IsFixpoint projection x <-> IsFixpoint projection y)
  /\ (KernelHorizon projection x <-> KernelHorizon projection y)
  /\ (InvariantHorizon projection x <-> InvariantHorizon projection y).
(* R3.1.D5 (Obs-Triple) / R3.1.R3 (Disc-Obs): observational indiscernibility (kernel of 𝒪). *)
Definition SameObservable (projection : Carrier -> Carrier) (x y : Carrier) : Prop :=
  (forall n, PathValuation projection x n <-> PathValuation projection y n)
  /\ SameHorizonClass projection x y
  /\ (AspectWF projection x <-> AspectWF projection y).

(* R3.1.R3 (Disc-Obs): SameObservable is an equivalence relation. *)
Lemma sameObservable_refl : forall (projection : Carrier -> Carrier) (x : Carrier), SameObservable projection x x.
Proof. intros projection x. split; [| split]; [ intro n; tauto | unfold SameHorizonClass; tauto | tauto ]. Qed.
Lemma sameObservable_symm : forall (projection : Carrier -> Carrier) (x y : Carrier),
  SameObservable projection x y -> SameObservable projection y x.
Proof.
  intros projection x y [hpv [hh ha]]. split; [| split].
  - intro n. specialize (hpv n); tauto.
  - unfold SameHorizonClass in *; tauto.
  - tauto.
Qed.
Lemma sameObservable_trans : forall (projection : Carrier -> Carrier) (x y z : Carrier),
  SameObservable projection x y -> SameObservable projection y z -> SameObservable projection x z.
Proof.
  intros projection x y z [hpv1 [hh1 ha1]] [hpv2 [hh2 ha2]]. split; [| split].
  - intro n. specialize (hpv1 n); specialize (hpv2 n); tauto.
  - unfold SameHorizonClass in *; tauto.
  - tauto.
Qed.

(* R3.1.D5 (Obs-Triple), invariance: the aspect D is ≃_M-invariant (≃_M does not cross aspects). *)
Lemma aspect_churchRosser_invariant : forall (projection : Carrier -> Carrier) (x y : Carrier),
  ObservableEquivalence projection x y -> (AspectWF projection x <-> AspectWF projection y).
Proof.
  intros projection x y [f [hxf hyf]]. unfold AspectWF, IsConvergent.
  split; intros _; [ exists f; exact hyf | exists f; exact hxf ].
Qed.

End R3_1.

(* path-valuation witnesses on the linear orbit Px -> Py -> Pz: PV(Px)=2, PV(Py)=1. *)
Lemma Pt3_depth_Px : IsOrbitDepth qprojection Px 2.
Proof. split. unfold IsFixpoint; reflexivity. intros m hm. assert (hm2 : m = 0 \/ m = 1) by lia. destruct hm2 as [e|e]; subst m; unfold IsFixpoint; simpl; discriminate. Qed.
Lemma Pt3_depth_Py : IsOrbitDepth qprojection Py 1.
Proof. split. unfold IsFixpoint; reflexivity. intros m hm. assert (hm0 : m = 0) by lia. subst m. unfold IsFixpoint; simpl; discriminate. Qed.
Lemma Pt3_not_depth_Py2 : ~ IsOrbitDepth qprojection Py 2.
Proof. intro h. assert (e : 1 = 2) by exact (orbitDepth_unique qprojection Py 1 2 Pt3_depth_Py h). discriminate e. Qed.

(* R3.1.D5 (Obs-Triple), refinement: 𝒪 strictly finer than ≃_M — Px ≃_M Py but PV(Px)=2 ≠ 1=PV(Py). *)
Lemma observer_refines_churchRosser : ObservableEquivalence qprojection Px Py /\ ~ SameObservable qprojection Px Py.
Proof.
  split.
  - exists Pz. split. exact reachesFixpoint_Px. exact reachesFixpoint_Py.
  - intros [hpv _]. apply Pt3_not_depth_Py2. exact (proj1 (hpv 2) Pt3_depth_Px).
Qed.

Print Assumptions sameObservable_trans.
Print Assumptions aspect_churchRosser_invariant.
Print Assumptions observer_refines_churchRosser.

(* ## R3.2 — Aspect Reachability: Gateway Structure (π := ρ_M, structural relation →_σ).
   GW (R3.2.D1; engine is_gateway) = convergent element with a one-step →_σ-step to a persistent element.
   GR (Gateway Reachability) = every non-fixpoint convergent element has a →_σ*-path into ∞_M
   (ReductionReachable = generic reflexive-transitive closure, on →_σ); not a PA-* axiom, vacuous when
   ∞_M=∅.  Cross-aspect reachability needs →_σ not →_ρ: projection keeps convergent convergent (↓_M
   ρ_M-closed R1.9.T1), so no →_ρ-step is a gateway (R3.2.R1 GR-vs-Reach).  Asp-Conn (R3.2.T1): under GR,
   ↓_M and ∞_M are →_σ*-connected — direct from GR + RT*. *)
Section R3_2.
Context {Carrier : Type}.

(* R3.2.D1 (GW): gateway = convergent element with a one-step →_σ-step to a persistent element. *)
Definition Gateway (projection : Carrier -> Carrier) (structural : Carrier -> Carrier -> Prop) (x : Carrier) : Prop :=
  IsConvergent projection x /\ exists y, IsPersistent projection y /\ structural x y.
(* R3.2.D1 (GR): every non-fixpoint convergent element has a →_σ*-path into ∞_M. *)
Definition GatewayReachability (projection : Carrier -> Carrier) (structural : Carrier -> Carrier -> Prop) : Prop :=
  forall x, IsConvergent projection x -> ~ IsFixpoint projection x ->
    exists y, IsPersistent projection y /\ ReductionReachable structural x y.

(* R3.2.R1 (GR-vs-Reach): projection keeps a convergent element convergent — →_ρ never crosses to ∞_M. *)
Lemma projection_preserves_convergent : forall (projection : Carrier -> Carrier) (x : Carrier),
  IsConvergent projection x -> IsConvergent projection (projection x).
Proof.
  intros projection x h.
  apply (proj1 (convergentInSteps_iff_convergent projection (projection x))).
  apply convergent_closed.
  apply (proj2 (convergentInSteps_iff_convergent projection x)). exact h.
Qed.

(* R3.2.T1 (Asp-Conn): under GR, ↓_M and ∞_M are →_σ*-connected — direct from GR + RT* closure. *)
Lemma aspect_connected : forall (projection : Carrier -> Carrier) (structural : Carrier -> Carrier -> Prop),
  GatewayReachability projection structural -> forall x, IsConvergent projection x -> ~ IsFixpoint projection x ->
    exists y, IsPersistent projection y /\ ReductionReachable structural x y.
Proof. intros projection structural gr x hc hnf. exact (gr x hc hnf). Qed.

End R3_2.

Print Assumptions projection_preserves_convergent.
Print Assumptions aspect_connected.

(* ## R3.3 — Projection Valuation (π := ρ_M, WF core).
   ρ_M deterministic ⇒ the operative PV is over the single canonical orbit: the multiplicative
   accumulation of step weights (PV-WF R3.3.D4 / PV1C R3.3.C1; engine path_valuation/observe_length),
   valued in the multiplicative monoid (V,·,1) of the value semiring V (R3.3.D1 VS; additive part for
   non-deterministic history-trees omitted).  PV1 (T1): PV multiplicative over concatenation (PV-mult).
   PV-Dual (T3): PV factors at the canonical form.  PV is NOT ≃_M-invariant (strictly accumulates,
   refines ≃_M; R3.1.D5).  PV∞ (D6/T2, topologised limit) + the non-deterministic sum-over-histories
   need topology/additive structure (R2.3) and are deferred. *)
Section R3_3.
Context {Carrier : Type}.

(* R3.3.D1 (VS), multiplicative reduct — the value monoid (V,·,1) of the value semiring. *)
Record ValueMonoid : Type := {
  Val : Type;
  vmul : Val -> Val -> Val;
  vone : Val;
  vone_mul : forall a, vmul vone a = a;
  vmul_one : forall a, vmul a vone = a;
  vmul_assoc : forall a b c, vmul (vmul a b) c = vmul a (vmul b c)
}.

(* R3.3.D4 (PV-WF)/C1 (PV1C): deterministic orbit valuation — product of step weights along n orbit steps. *)
Fixpoint orbitValuation (S : ValueMonoid) (projection : Carrier -> Carrier) (w : Carrier -> Carrier -> Val S) (n : nat) (x : Carrier) : Val S :=
  match n with
  | O => vone S
  | Datatypes.S k => vmul S (w x (projection x)) (orbitValuation S projection w k (projection x))
  end.

(* R3.3.T1 (PV1), PV-mult: orbit valuation multiplicative over path concatenation. *)
Lemma orbitValuation_mult : forall (S : ValueMonoid) (projection : Carrier -> Carrier) (w : Carrier -> Carrier -> Val S) (n m : nat) (x : Carrier),
  orbitValuation S projection w (n + m) x = vmul S (orbitValuation S projection w n x) (orbitValuation S projection w m (iterate projection n x)).
Proof.
  intros S projection w n. induction n as [| k IH]; intros m x.
  - simpl. rewrite (vone_mul S). reflexivity.
  - simpl. rewrite (IH m (projection x)). rewrite (iterate_shift projection k x). rewrite (vmul_assoc S). reflexivity.
Qed.

(* R3.3.T3 (PV-Dual): PV factors at the canonical form — PV(x) = w-path(x,f) · PV^fix(f). *)
Lemma pv_dual : forall (S : ValueMonoid) (projection : Carrier -> Carrier) (w : Carrier -> Carrier -> Val S) (x f : Carrier) (d : nat),
  iterate projection d x = f -> forall m, orbitValuation S projection w (d + m) x = vmul S (orbitValuation S projection w d x) (orbitValuation S projection w m f).
Proof. intros S projection w x f d hf m. rewrite orbitValuation_mult. rewrite hf. reflexivity. Qed.

End R3_3.

Print Assumptions orbitValuation_mult.
Print Assumptions pv_dual.

(* ## R3.4 — Duality Theorems (π := ρ_M).
   The aspect partition is the μ/ν decomposition on (𝒫(𝒰),⊆).  Pre_ρ (R3.4.D1; engine predecessor),
   T_conv = Fix∪Pre_ρ, T_pers = (𝒰∖Fix)∩Pre_ρ (R3.4.D2; engine t_conv/t_pers), with monotonicity
   (R3.4.L1) are the R1.9 PreImage/Tconv/Tpers/tconv_mono/tpepo_mono (reused).  Asp-FP (R3.4.T1; engine
   least_fixpoint_convergent/greatest_fixpoint_persistent): ↓_M = μT_conv (convergentInSteps_tconv_fixpoint
   + tconv_least, RP-2 induction) and ∞_M = νT_pers (isPersistent_tpers_fixpoint + tpers_greatest, the
   CP-2 Park-coinduction = Ind-CoInd R3.4.T3).  FP-Dual (T2)/PV-Dual-14 (T4, PV∞)/Fold-Unfold (T5, OT
   R5.1)/RP-CP conventions (D3/D4)/DU-4/DU-5 are commentary on this μ/ν core. *)
Section R3_4.
Context {Carrier : Type}.

(* R3.4.T1 (Asp-FP), convergent fixpoint: ↓_M is a fixpoint of T_conv. *)
Lemma convergentInSteps_tconv_fixpoint : forall (projection : Carrier -> Carrier) (x : Carrier),
  ConvergentInSteps projection x <-> Tconv projection (ConvergentInSteps projection) x.
Proof.
  intros projection x. split.
  - intros [n hn]. destruct n as [| k].
    + left. exact hn.
    + right. unfold PreImage. exists k. rewrite (iterate_shift projection k x). exact hn.
  - intros [hfix | hp].
    + exists 0. exact hfix.
    + unfold PreImage in hp. destruct hp as [n hn]. exists (Datatypes.S n). simpl. rewrite <- (iterate_shift projection n x). exact hn.
Qed.

(* R3.4.T1 (Asp-FP), convergent leastness (RP-2): ↓_M is the least fixpoint of T_conv. *)
Lemma tconv_least : forall (projection : Carrier -> Carrier) (X : Carrier -> Prop),
  (forall z, Tconv projection X z -> X z) -> forall x, ConvergentInSteps projection x -> X x.
Proof.
  intros projection X h.
  assert (key : forall n x, IsFixpoint projection (iterate projection n x) -> X x).
  { induction n as [| k IH]; intros x hx.
    - apply h. left. exact hx.
    - apply h. right. unfold PreImage. apply (IH (projection x)).
      rewrite (iterate_shift projection k x). exact hx. }
  intros x [n hn]. exact (key n x hn).
Qed.

(* R3.4.T1 (Asp-FP), persistent fixpoint: ∞_M is a fixpoint of T_pers. *)
Lemma isPersistent_tpers_fixpoint : forall (projection : Carrier -> Carrier) (x : Carrier),
  IsPersistent projection x <-> Tpers projection (IsPersistent projection) x.
Proof.
  intros projection x. split.
  - intro hx. split.
    + exact (proj1 (persistent_iff_forall projection x) hx 0).
    + unfold PreImage. apply (proj2 (persistent_iff_forall projection (projection x))).
      intro n. rewrite (iterate_shift projection n x). exact (proj1 (persistent_iff_forall projection x) hx (Datatypes.S n)).
  - intros [hnf hp]. unfold PreImage in hp. apply (proj2 (persistent_iff_forall projection x)).
    intro n. destruct n as [| k].
    + exact hnf.
    + simpl. rewrite <- (iterate_shift projection k x). exact (proj1 (persistent_iff_forall projection (projection x)) hp k).
Qed.

(* R3.4.T1 (Asp-FP) persistent greatestness / R3.4.T3 (Ind-CoInd, CP-2): ∞_M is the greatest fixpoint of
   T_pers — Park's coinduction principle for T_pers. *)
Lemma tpers_greatest : forall (projection : Carrier -> Carrier) (X : Carrier -> Prop),
  (forall z, X z -> Tpers projection X z) -> forall x, X x -> IsPersistent projection x.
Proof.
  intros projection X h x hx.
  assert (key : forall n, X (iterate projection n x)).
  { induction n as [| k IH].
    - exact hx.
    - simpl. exact (proj2 (h (iterate projection k x) IH)). }
  apply (proj2 (persistent_iff_forall projection x)). intro n.
  exact (proj1 (h (iterate projection n x) (key n))).
Qed.

End R3_4.

Print Assumptions convergentInSteps_tconv_fixpoint.
Print Assumptions tconv_least.
Print Assumptions isPersistent_tpers_fixpoint.
Print Assumptions tpers_greatest.

(* ## R3.5 — Projection Depth and Inversion Horizon (π := ρ_M, WF core).
   PD3 (R3.5.C1, d_M decrement) = R1.10.T2 orbitDepth_step/derivationHeight_step; IH1.1 (C2, finite) =
   d_M Nat-valued (R1.10.T1).  IH1.2 (C3): H_S = one-step inversion ambiguity
   (kernelHorizon_iff_nonunique_preimage).  PD4/IH (T1/T2): beyond the horizon the orbit
   collapses x's fiber — inversionHorizon_preimage_subset (⊆ NFC_M(CFix x)) + fiber_eventually_collapsed
   (every fiber-mate identified once j passes both depths — exhaustion / the real non-injectivity).
   CPD (D1, minimal eventual period)/CPD-Fin (T3, finite under SC-4 via SC4-EP + well-ordering)/CIH (T4,
   periodic from the onset) follow. *)
Section R3_5.
Context {Carrier : Type}.

(* R3.5.C3 (IH1.2): H_S = one-step inversion ambiguity. *)
Lemma kernelHorizon_iff_nonunique_preimage : forall (projection : Carrier -> Carrier) (x : Carrier),
  KernelHorizon projection x <-> exists y, projection y = projection x /\ y <> x.
Proof. intros projection x. split; intros [z [h1 h2]]; exists z; split; assumption. Qed.

(* R3.5.T1 (PD4)/T2 (IH), ⊆: the j-step coincidence set is contained in NFC_M(CFix x). *)
Lemma inversionHorizon_preimage_subset : forall (projection : Carrier -> Carrier) (x y f : Carrier) (j : nat),
  IsFixpoint projection f -> iterate projection j x = f -> iterate projection j y = iterate projection j x -> NormalFormFiber projection f y.
Proof.
  intros projection x y f j hf hx hy. split.
  - exact hf.
  - exists j. rewrite hy. exact hx.
Qed.

(* R3.5.T1 (PD4)/T2 (IH), exhaustion: every fiber-mate is identified once j passes both depths. *)
Lemma fiber_eventually_collapsed : forall (projection : Carrier -> Carrier) (x y f : Carrier),
  ReachesFixpoint projection x f -> ReachesFixpoint projection y f -> exists J, forall j, J <= j -> iterate projection j x = iterate projection j y.
Proof.
  intros projection x y f [hf [dx hdx]] [_ [dy hdy]].
  exists (dx + dy). intros j hj.
  assert (hjx : iterate projection j x = f) by (apply (iterate_const_after_fixpoint projection x f dx hf hdx j); lia).
  assert (hjy : iterate projection j y = f) by (apply (iterate_const_after_fixpoint projection y f dy hf hdy j); lia).
  rewrite hjx, hjy. reflexivity.
Qed.

(* p >= 1 is an eventual period of the persistent orbit of x: from some onset a on,
   ρ^(n+a) x ≈ ρ^(n+a+p) x. *)
Definition IsEventualPeriod (S : ProjectionOperator) (x : Carrier) (p : nat) : Prop :=
  1 <= p /\ exists a, forall n,
    po_bisimilar S (iterate (po_projection S) (n + a) x) (iterate (po_projection S) (n + a + p) x).

(* R3.5.D1 (CPD): the co-projection depth (canonical period) — the minimal eventual period. *)
Definition IsCoProjectionDepth (S : ProjectionOperator) (x : Carrier) (p : nat) : Prop :=
  IsEventualPeriod S x p /\ forall q, IsEventualPeriod S x q -> p <= q.

(* R3.5.T3 (CPD-Fin): under SC-4, CPD exists — SC4-EP gives a period; well-ordering gives the least. *)
Theorem coProjectionDepth_exists (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (x : Carrier) (h : satisfiesSC4 S x) : exists p, IsCoProjectionDepth S x p.
Proof.
  assert (hper : exists p, IsEventualPeriod S x p).
  { destruct (satisfiesSC4_eventually_periodic em S decBisim htrans hsymm x h) as [a [b [hab hb]]].
    exists (b - a). split; [ lia | exists a; intro n ].
    replace (n + a + (b - a)) with (n + b) by lia. exact (hb n). }
  destruct (natWellOrder em (IsEventualPeriod S x) hper) as [m [hm hmin]].
  exists m. split; [ exact hm | intros q hq ].
  assert (m <= q \/ q < m) as [hle | hlt] by lia.
  - exact hle.
  - exfalso. exact (hmin q hlt hq).
Qed.

(* R3.5.T4 (CIH): co-inversion horizon — onset N + period CPD; periodic from N
   (∀ n, ρ^(n+N) x ≈ ρ^(n+N+p) x). *)
Theorem coInversionHorizon (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (x : Carrier) (h : satisfiesSC4 S x) :
  exists N p, IsCoProjectionDepth S x p /\
    forall n, po_bisimilar S (iterate (po_projection S) (n + N) x) (iterate (po_projection S) (n + N + p) x).
Proof.
  destruct (coProjectionDepth_exists em S decBisim htrans hsymm x h) as [p hcpd].
  destruct hcpd as [hep hmin]. destruct hep as [hp1 [a ha]].
  exists a, p. split.
  - split; [ split; [ exact hp1 | exists a; exact ha ] | exact hmin ].
  - exact ha.
Qed.

End R3_5.

Print Assumptions kernelHorizon_iff_nonunique_preimage.
Print Assumptions inversionHorizon_preimage_subset.
Print Assumptions fiber_eventually_collapsed.
Print Assumptions coProjectionDepth_exists.
Print Assumptions coInversionHorizon.

(* ## R3.6 — Self-Projection (π := ρ_M, WF core).
   SP1 (R3.6.T1, WF closure / Case 1): iterating ρ_M keeps a convergent element convergent
   (convergentInSteps_iterate); full 4-case SP1 over RP-1/CP-1 operators + NWF deferred.  SP2 (R3.6.T2):
   ρ_M idempotent on fixpoints (selfProjection_idempotent_at_fixpoint) + every convergent element yields
   a self-projection fixpoint (selfProjection_exists).  Enc (D1) + SP3 (T3) are term-encoding metatheory,
   deferred. *)
Section R3_6.
Context {Carrier : Type}.

(* R3.6.T1 (SP1), WF closure: iterating ρ_M keeps a convergent element convergent. *)
Lemma convergentInSteps_iterate : forall (projection : Carrier -> Carrier) (x : Carrier),
  ConvergentInSteps projection x -> forall n, ConvergentInSteps projection (iterate projection n x).
Proof.
  intros projection x h n. induction n as [| k IH].
  - exact h.
  - exact (convergent_closed projection (iterate projection k x) IH).
Qed.

(* R3.6.T2 (SP2): ρ_M idempotent on its fixpoints. *)
Lemma selfProjection_idempotent_at_fixpoint : forall (projection : Carrier -> Carrier) (f : Carrier),
  IsFixpoint projection f -> projection (projection f) = projection f.
Proof. intros projection f hf. exact (f_equal projection hf). Qed.

(* R3.6.T2 (SP2): every convergent element yields a self-projection fixpoint (its canonical form). *)
Lemma selfProjection_exists : forall (projection : Carrier -> Carrier) (x : Carrier),
  IsConvergent projection x -> exists y, projection (projection y) = projection y.
Proof. intros projection x [f [hf _]]. exists f. exact (f_equal projection hf). Qed.

End R3_6.

Print Assumptions convergentInSteps_iterate.
Print Assumptions selfProjection_idempotent_at_fixpoint.
Print Assumptions selfProjection_exists.

(* ## R3.7 — Coherent Perturbation (π := ρ_M, finite-support core).
   A perturbation of ρ_M (R3.7.D1 Perturb) differs from ρ_M at finitely many points (agrees outside a
   finite list).  Its backbone — the finite-support relation is an equivalence (refl/symm/trans:
   nil, same support, lapp l1 l2) — is the "perturbations form a group under composition" content.
   The existence layer over CNF∞ (R2.3.D6): CPEP (R3.7.D2), the reflective/absorbing definitions
   (R3.7.D3), and the dichotomy Refl-Abs-T (R3.7.T2, reflective => CPEP, absorbing => ¬CPEP).  The PA-*
   independence CPEP-Ind (R3.7.T1) rests on its M_cohere/M_absorb witness instances; SP3-Enc (R3.6.R1)
   is encoding commentary. *)
Section R3_7.
Context {Carrier : Type}.

(* x does not occur in the finite list l. *)
Fixpoint NotInList (x : Carrier) (l : list Carrier) : Prop :=
  match l with
  | nil => True
  | cons a as' => x <> a /\ NotInList x as'
  end.

Fixpoint lapp (l1 l2 : list Carrier) : list Carrier :=
  match l1 with nil => l2 | cons a as' => cons a (lapp as' l2) end.

Lemma notInList_lapp : forall (x : Carrier) (l1 l2 : list Carrier),
  NotInList x (lapp l1 l2) -> NotInList x l1 /\ NotInList x l2.
Proof.
  intros x l1 l2. induction l1 as [| a as' IH]; simpl.
  - intro h. split; [exact I | exact h].
  - intros [hne hrest]. destruct (IH hrest) as [h1 h2]. split; [split; assumption | exact h2].
Qed.

(* R3.7.D1 (Perturb), finite-support relation: ρ' agrees with ρ outside a finite list. *)
Definition IsPerturbation (projection projection' : Carrier -> Carrier) : Prop :=
  exists l : list Carrier, forall x, NotInList x l -> projection' x = projection x.

(* R3.7.D1 (Perturb): the finite-support relation is an equivalence (group backbone). *)
Lemma isPerturbation_refl : forall projection, IsPerturbation projection projection.
Proof. intros projection. exists (@nil Carrier). intros x _. reflexivity. Qed.
Lemma isPerturbation_symm : forall projection projection', IsPerturbation projection projection' -> IsPerturbation projection' projection.
Proof. intros projection projection' [l hl]. exists l. intros x hx. symmetry. exact (hl x hx). Qed.
Lemma isPerturbation_trans : forall projection projection' projection'',
  IsPerturbation projection projection' -> IsPerturbation projection' projection'' -> IsPerturbation projection projection''.
Proof.
  intros projection projection' projection'' [l1 h1] [l2 h2]. exists (lapp l1 l2). intros x hx.
  destruct (notInList_lapp x l1 l2 hx) as [hx1 hx2].
  rewrite (h2 x hx2). exact (h1 x hx1).
Qed.

(* A coherent perturbation of a convergent non-fixpoint x toward x': a perturbed operator S' (agreeing
   with S off a finite set, same bisimilarity), whose orbit carries x to a persistent x' whose CNF∞_{M'}(x')
   is bisimilar to x's convergent canonical form CFix_M(x). *)
Definition CoherentPerturbation (S : ProjectionOperator) (x x' : Carrier) : Prop :=
  exists S' : ProjectionOperator,
    IsPerturbation (po_projection S) (po_projection S') /\ (forall a b, po_reduction S' a b <-> po_reduction S a b) /\
    (forall a b, po_bisimilar S' a b <-> po_bisimilar S a b) /\
    (exists n, iterate (po_projection S') n x = x') /\ IsPersistent (po_projection S') x' /\
    exists c f, IsCanonicalOrbitInvariant S' x' c /\ ReachesFixpoint (po_projection S) x f /\ po_bisimilar S c f.

(* R3.7.D2 (CPEP): the Coherent Perturbation Existence Property — every convergent non-fixpoint element
   admits a coherent perturbation into the persistent aspect matching its convergent canonical form. *)
Definition CPEP (S : ProjectionOperator) : Prop :=
  forall x, IsConvergent (po_projection S) x -> ~ IsFixpoint (po_projection S) x -> exists x', CoherentPerturbation S x x'.

(* R3.7.D3 (Refl-Abs-D), reflective (= CPEP). *)
Definition Reflective (S : ProjectionOperator) : Prop := CPEP S.

(* R3.7.D3 (Refl-Abs-D), absorbing: no convergent non-fixpoint element admits any such perturbation. *)
Definition Absorbing (S : ProjectionOperator) : Prop :=
  forall x, IsConvergent (po_projection S) x -> ~ IsFixpoint (po_projection S) x -> forall x', ~ CoherentPerturbation S x x'.

(* R3.7.T2 (Refl-Abs-T): reflective => CPEP (reflective is CPEP). *)
Theorem reflective_imp_cpep (S : ProjectionOperator) (h : Reflective S) : CPEP S.
Proof. exact h. Qed.

(* R3.7.T2 (Refl-Abs-T): absorbing => ¬CPEP (with a convergent non-fixpoint witness x0). *)
Theorem absorbing_imp_not_cpep (S : ProjectionOperator) (x0 : Carrier)
  (hconv : IsConvergent (po_projection S) x0) (hnf : ~ IsFixpoint (po_projection S) x0)
  (h : Absorbing S) : ~ CPEP S.
Proof. intro hcpep. destruct (hcpep x0 hconv hnf) as [x' hx']. exact (h x0 hconv hnf x' hx'). Qed.

End R3_7.

Print Assumptions isPerturbation_refl.
Print Assumptions isPerturbation_symm.
Print Assumptions isPerturbation_trans.
Print Assumptions reflective_imp_cpep.
Print Assumptions absorbing_imp_not_cpep.

(* ## R3 — deferred-item registry (audit trail).
   Every R3 item is formalized above or deferred-by-nature (R4 Hom / R2.3 topology+bisimulation+CNF∞ /
   R5 OT / encoding metatheory / commentary); none is stubbed.
     R3.1.D1 Behav-F; T2 Obs-Nat; T3 Obs-Pres   — behavioral functor + naturality/preservation -> R4.
     R3.1.R1 Prod-Conn; R2 Coal-Term            — commentary.
     R3.3.D3 FRH + sum-PV1; D5 IRH-x; D6 PV∞; T2 PV2 — non-det history tree / topologised limit -> R2.3.
     R3.4.T2 FP-Dual; T4 PV-Dual-14; T5 Fold-Unfold; D3/D4 RP-CP; DU-4/DU-5 — duality narrative on μ/ν core.
     R3.6.D1 Enc; T3 SP3; R1 SP3-Enc; full SP1 — term-encoding + lattice projection-operator metatheory.
     R3.7.T1 CPEP-Ind — CPEP independence from the PA-* axioms: the M_cohere (CPEP) / M_absorb (¬CPEP)
     witness instances, each satisfying all PA-*. *)

(* ## R4.1 — Instance Algebra (the CRPT-instance operations).
   Product M₁ × M₂ (R4.1.D3 Inst-×; engine instance_product): projection componentwise (prodProjection),
   reduction interleaves (prodRel), →_ρ ⊆ →_σ lifts componentwise (prodRel_mono); projections fst/snd are
   homomorphisms (R4.1.T3 Prod-Proj: prodProjection_fst/_snd); product symmetric monoidal (R4.1.T2 ×-Mon):
   swap/reassoc isos commute with the projection (prodProjection_comm/_assoc).  ∩-Dec (R4.1.T1):
   intersection decreases the universe (instanceIntersection_subset_left/right).  CRPT-Inst (D1 = R1.1 Substrate),
   lattice ops (D2/D4/D5/D6), Dist-Laws (T4), CNF∞-BQF (T5 -> R2.3 bisimulation) deferred. *)
(* (type parameters per-definition implicit — not section variables — so the operations are
   polymorphic and can be re-instantiated at swapped types, e.g. for commutativity.) *)

(* R4.1.D3 (Inst-×): product projection operator (ρ componentwise). *)
Definition prodProjection {A B : Type} (projA : A -> A) (projB : B -> B) : A * B -> A * B := fun p => (projA (fst p), projB (snd p)).

(* R4.1.D3 (Inst-×): interleaved product reduction relation →_ρ^×. *)
Definition prodRel {A B : Type} (r1 : A -> A -> Prop) (r2 : B -> B -> Prop) : A * B -> A * B -> Prop :=
  fun p q => (r1 (fst p) (fst q) /\ snd p = snd q) \/ (fst p = fst q /\ r2 (snd p) (snd q)).

(* R4.1.D3 (Inst-×): the substrate inclusion →_ρ ⊆ →_σ lifts componentwise. *)
Lemma prodRel_mono : forall {A B : Type} (r1 s1 : A -> A -> Prop) (r2 s2 : B -> B -> Prop),
  (forall a a', r1 a a' -> s1 a a') -> (forall b b', r2 b b' -> s2 b b') ->
  forall p q, prodRel r1 r2 p q -> prodRel s1 s2 p q.
Proof.
  intros A B r1 s1 r2 s2 h1 h2 p q [[hr he] | [he hr]].
  - left. split; [exact (h1 _ _ hr) | exact he].
  - right. split; [exact he | exact (h2 _ _ hr)].
Qed.

(* R4.1.T3 (Prod-Proj): fst/snd are homomorphisms (Φ_ρ). *)
Lemma prodProjection_fst : forall {A B : Type} (projA : A -> A) (projB : B -> B) (p : A * B), fst (prodProjection projA projB p) = projA (fst p).
Proof. intros. reflexivity. Qed.
Lemma prodProjection_snd : forall {A B : Type} (projA : A -> A) (projB : B -> B) (p : A * B), snd (prodProjection projA projB p) = projB (snd p).
Proof. intros. reflexivity. Qed.

(* R4.1.T2 (×-Mon), commutativity: swap commutes with the product projection. *)
Definition prodSwap {A B : Type} : A * B -> B * A := fun p => (snd p, fst p).
Lemma prodProjection_comm : forall {A B : Type} (projA : A -> A) (projB : B -> B) (p : A * B),
  prodSwap (prodProjection projA projB p) = prodProjection projB projA (prodSwap p).
Proof. intros. reflexivity. Qed.

(* R4.1.T2 (×-Mon), associativity: reassoc commutes with the product projection. *)
Definition prodAssoc {A B C : Type} : (A * B) * C -> A * (B * C) := fun p => (fst (fst p), (snd (fst p), snd p)).
Lemma prodProjection_assoc : forall {A B C : Type} (projA : A -> A) (projB : B -> B) (projC : C -> C) (p : (A * B) * C),
  prodAssoc (prodProjection (prodProjection projA projB) projC p) = prodProjection projA (prodProjection projB projC) (prodAssoc p).
Proof. intros. reflexivity. Qed.

(* R4.1.T1 (∩-Dec): instance intersection decreases the universe. *)
Lemma instanceIntersection_subset_left : forall {A : Type} (U1 U2 : A -> Prop) (x : A), U1 x /\ U2 x -> U1 x.
Proof. intros A U1 U2 x [h _]. exact h. Qed.
Lemma instanceIntersection_subset_right : forall {A : Type} (U1 U2 : A -> Prop) (x : A), U1 x /\ U2 x -> U2 x.
Proof. intros A U1 U2 x [_ h]. exact h. Qed.

(* R4.1.T5 (CNF∞-BQF): CNF∞ as a bisimulation-quotient fixpoint — under SC-1 the persistent canonical form
   CNF∞_M(x) is a fixpoint of the induced quotient map ρ̄_M([x]_≈) = [ρ_M(x)]_≈, i.e. ρ_M(CNF∞) ≈ CNF∞.
   (ρ̄_M is well-defined by C2 bisimulation-equivariance po_equivariance; SC-1 stabilises the ω-limit class.) *)
Theorem canonicalOrbitInvariant_quotientFixpoint {Carrier : Type} (S : @ProjectionOperator Carrier)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x c : Carrier) (h : satisfiesSC1 S x) (hc : IsCanonicalOrbitInvariant S x c) :
  po_bisimilar S (po_projection S c) c.
Proof.
  destruct h as [Nx hNx].
  assert (hstabx : IsCanonicalOrbitInvariant S x (iterate (po_projection S) Nx x)).
  { intro N'. exists (Nx + N'). split; [ lia | apply hNx; lia ]. }
  assert (hcx : po_bisimilar S c (iterate (po_projection S) Nx x)).
  { apply (canonicalOrbitInvariant_unique S hsymm htrans x c (iterate (po_projection S) Nx x));
      [ exists Nx; exact hNx | exact hc | exact hstabx ]. }
  apply (htrans _ (po_projection S (iterate (po_projection S) Nx x)) _).
  - apply (po_equivariance S). exact hcx.
  - apply (htrans _ (iterate (po_projection S) Nx x) _).
    + apply (hNx (Datatypes.S Nx)). lia.
    + apply hsymm. exact hcx.
Qed.

Print Assumptions prodRel_mono.
Print Assumptions prodProjection_fst.
Print Assumptions prodProjection_comm.
Print Assumptions prodProjection_assoc.
Print Assumptions instanceIntersection_subset_left.
Print Assumptions canonicalOrbitInvariant_quotientFixpoint.

(* ## R4.2 — Instance Homomorphisms and the category Inst_CRPT.
   Hom (R4.2.D1; engine Homomorphism) = R0.9 IsProjectionMorphism (Φ_R/Φ_E/Φ_ρ); Φ_LA model-theoretic
   compatibility (R4.2.R1) deferred.  Inst-Cat (R4.2.T1) = R0.9 category laws (projectionMorphism_id/
   _composition/_assoc/_id_left/_id_right; CRPT-InstCat R0.9.T2) with ≃-residue preserved by
   projectionMorphism_reflexiveObservableEquivalence (Obs-Nat R3.1.T2 ≃-part).  Authored: Iso (R4.2.D2).
   Deferred: Φ_ZC/Φ_CH/Φ_ZH (T2-T4), Iso-Hor (T5), Coll-Fix (T6), Inst-Emb (D4), A-Iso/A-Iso∞ (D3/D5,
   T7/T8 -> R5), Obs-Pres H/PV non-preservation (R3.1.T3 -> instances/R6). *)

(* R4.2.D2 (Iso): a CRPT instance isomorphism — mutually-inverse homomorphisms. *)
Record IsInstanceIsomorphism {A B : Type} (pi1 : A -> A) (sig1 : A -> A -> Prop) (pi2 : B -> B) (sig2 : B -> B -> Prop)
       (f : A -> B) (g : B -> A) : Prop := {
  iso_forward : IsProjectionMorphism pi1 sig1 pi2 sig2 f;
  iso_backward : IsProjectionMorphism pi2 sig2 pi1 sig1 g;
  iso_leftInverse : forall x, g (f x) = x;
  iso_rightInverse : forall y, f (g y) = y
}.

(* R4.2.D2 (Iso): the identity is an isomorphism (M ≅ M). *)
Lemma instanceIso_id : forall {A : Type} (projection : A -> A) (sig : A -> A -> Prop),
  IsInstanceIsomorphism projection sig projection sig (fun x => x) (fun x => x).
Proof.
  intros A projection sig. constructor.
  - exact (projectionMorphism_id projection sig).
  - exact (projectionMorphism_id projection sig).
  - intro x. reflexivity.
  - intro y. reflexivity.
Qed.

(* R4.2.D2 (Iso): isomorphism is symmetric. *)
Lemma instanceIso_symm : forall {A B : Type} (pi1 : A -> A) (sig1 : A -> A -> Prop) (pi2 : B -> B) (sig2 : B -> B -> Prop) (f : A -> B) (g : B -> A),
  IsInstanceIsomorphism pi1 sig1 pi2 sig2 f g -> IsInstanceIsomorphism pi2 sig2 pi1 sig1 g f.
Proof.
  intros A B pi1 sig1 pi2 sig2 f g [hf hg hl hr]. constructor; [exact hg | exact hf | exact hr | exact hl].
Qed.

Print Assumptions instanceIso_id.
Print Assumptions instanceIso_symm.

(* ## R4.3 — T_CRPT and Model-Correspondence (model-theory metatheory — deferred).
   R4.3 frames CRPT model-theoretically: standard imported model theory (Lang-Sig D1, L-Str D2, L-Th D3,
   sat D4, L-Mod D5, SO-Ext D6, Rel-Sent D7, L-Hom D8, L-ModCat D9), the CRPT signature Σ_CRPT (D10) and
   theory T_CRPT (D11), scope-aware satisfaction Scope-Sat (D12), model correspondence Mod-Corr
   (T1, Mod(T_CRPT) equiv Inst_CRPT), Term-Just1 (C1), Hom-Corr (T2), C2-SOL (R1).  Metatheory about CRPT
   as a (second-order) logical theory; needs a formalized satisfaction relation; deferred-by-nature (cf.
   R0.7 SOL metatheorems).  Here PA-* are Prop predicates (R1.2), scope statuses are ScopedOn (R1.5.D1),
   CRPT/L-homs are IsProjectionMorphism (R0.9/R4.2) — so Mod-Corr holds by construction (the profile
   predicates ARE the T_CRPT axioms), and Hom-Corr's structural part is IsProjectionMorphism (its CNF
   clause = Obs-Nat R3.1.T2 -> R6.11). *)

(* ## R4.4 — Instance Order.
   Refinement ⊑ (R4.4.D1): partial order (R4.4.T1 ⊑-PO: refinement_refl/_trans/_antisymm_universe).
   Expressiveness ⪯ (R4.4.D2): injective homomorphism — preorder (R4.4.T2 ⪯-Pre: expressiveness_refl/_trans),
   not antisymmetric.  PA-* profile space = bounded lattice (R4.4.T3 Ax-Lat): AxiomProfile = predicates over
   the nine axioms, profileMeet/profileJoin glb/lub, profileBot/profileTop bounds.  Sub-Ord (R4.4.T4,
   ⊑ descends to iso classes) needs the instance quotient — deferred. *)

(* R4.4.D1 (⊑): refinement order. *)
Definition Refinement {Carrier : Type} (U1 : Carrier -> Prop) (r1 e1 : Carrier -> Carrier -> Prop)
    (U2 : Carrier -> Prop) (r2 e2 : Carrier -> Carrier -> Prop) : Prop :=
  (forall x, U1 x -> U2 x)
  /\ (forall x y, U1 x -> U1 y -> r2 x y -> r1 x y)
  /\ (forall x y, U1 x -> U1 y -> e1 x y -> e2 x y).

Lemma refinement_refl : forall {Carrier : Type} (U : Carrier -> Prop) (r e : Carrier -> Carrier -> Prop), Refinement U r e U r e.
Proof. intros Carrier U r e. split; [intros x h; exact h | split; intros x y hx hy h; exact h]. Qed.
Lemma refinement_trans : forall {Carrier : Type} (U1 U2 U3 : Carrier -> Prop) (r1 e1 r2 e2 r3 e3 : Carrier -> Carrier -> Prop),
  Refinement U1 r1 e1 U2 r2 e2 -> Refinement U2 r2 e2 U3 r3 e3 -> Refinement U1 r1 e1 U3 r3 e3.
Proof.
  intros Carrier U1 U2 U3 r1 e1 r2 e2 r3 e3 [hu1 [hr1 he1]] [hu2 [hr2 he2]]. split; [| split].
  - intros x hx. exact (hu2 x (hu1 x hx)).
  - intros x y hx hy hr. exact (hr1 x y hx hy (hr2 x y (hu1 x hx) (hu1 y hy) hr)).
  - intros x y hx hy he. exact (he2 x y (hu1 x hx) (hu1 y hy) (he1 x y hx hy he)).
Qed.
Lemma refinement_antisymm_universe : forall {Carrier : Type} (U1 U2 : Carrier -> Prop) (r1 e1 r2 e2 : Carrier -> Carrier -> Prop),
  Refinement U1 r1 e1 U2 r2 e2 -> Refinement U2 r2 e2 U1 r1 e1 -> forall x, U1 x <-> U2 x.
Proof. intros Carrier U1 U2 r1 e1 r2 e2 [hu1 _] [hu2 _] x. split; [exact (hu1 x) | exact (hu2 x)]. Qed.

(* R4.4.D2 (⪯): expressiveness via injective homomorphism. *)
Definition IsInjective {A B : Type} (f : A -> B) : Prop := forall x y, f x = f y -> x = y.
Definition Expressiveness {A B : Type} (projection1 : A -> A) (structural1 : A -> A -> Prop) (projection2 : B -> B) (structural2 : B -> B -> Prop) : Prop :=
  exists f, IsProjectionMorphism projection1 structural1 projection2 structural2 f /\ IsInjective f.
Lemma expressiveness_refl : forall {A : Type} (projection : A -> A) (structural : A -> A -> Prop), Expressiveness projection structural projection structural.
Proof. intros A projection structural. exists (fun x => x). split; [exact (projectionMorphism_id projection structural) | intros x y h; exact h]. Qed.
Lemma expressiveness_trans : forall {A B C : Type} (p1 : A -> A) (s1 : A -> A -> Prop) (p2 : B -> B) (s2 : B -> B -> Prop) (p3 : C -> C) (s3 : C -> C -> Prop),
  Expressiveness p1 s1 p2 s2 -> Expressiveness p2 s2 p3 s3 -> Expressiveness p1 s1 p3 s3.
Proof.
  intros A B C p1 s1 p2 s2 p3 s3 [f [hf hfi]] [g [hg hgi]].
  exists (projectionCompose g f). split.
  - exact (projectionMorphism_composition p1 s1 p2 s2 p3 s3 f g hf hg).
  - intros x y h. apply hfi. apply hgi. exact h.
Qed.

(* R4.4.T3 (Ax-Lat): PA-* profile space is a bounded lattice. *)
Inductive AxiomTag : Type :=
  | weakNormalization | confluence | fixpointsAreNormalForms | nonWellFounded
  | coInduction | productivity | weakNormalizationTop | bisimulationCongruence | horizonStabilization.
Definition AxiomProfile := AxiomTag -> Prop.
Definition profileSubset (S T : AxiomProfile) : Prop := forall a, S a -> T a.
Definition profileMeet (S T : AxiomProfile) : AxiomProfile := fun a => S a /\ T a.
Definition profileJoin (S T : AxiomProfile) : AxiomProfile := fun a => S a \/ T a.
Definition profileBot : AxiomProfile := fun _ => False.
Definition profileTop : AxiomProfile := fun _ => True.
Lemma profileMeet_le_left : forall (S T : AxiomProfile), profileSubset (profileMeet S T) S.
Proof. intros S T a h. exact (proj1 h). Qed.
Lemma profileMeet_le_right : forall (S T : AxiomProfile), profileSubset (profileMeet S T) T.
Proof. intros S T a h. exact (proj2 h). Qed.
Lemma profileMeet_glb : forall (Q S T : AxiomProfile), profileSubset Q S -> profileSubset Q T -> profileSubset Q (profileMeet S T).
Proof. intros Q S T hS hT a ha. split; [exact (hS a ha) | exact (hT a ha)]. Qed.
Lemma profileJoin_le_left : forall (S T : AxiomProfile), profileSubset S (profileJoin S T).
Proof. intros S T a h. left. exact h. Qed.
Lemma profileJoin_le_right : forall (S T : AxiomProfile), profileSubset T (profileJoin S T).
Proof. intros S T a h. right. exact h. Qed.
Lemma profileJoin_lub : forall (Q S T : AxiomProfile), profileSubset S Q -> profileSubset T Q -> profileSubset (profileJoin S T) Q.
Proof. intros Q S T hS hT a [h|h]; [exact (hS a h) | exact (hT a h)]. Qed.
Lemma profileBot_least : forall (S : AxiomProfile), profileSubset profileBot S.
Proof. intros S a h. destruct h. Qed.
Lemma profileTop_greatest : forall (S : AxiomProfile), profileSubset S profileTop.
Proof. intros S a h. exact I. Qed.

Print Assumptions refinement_trans.
Print Assumptions refinement_antisymm_universe.
Print Assumptions expressiveness_refl.
Print Assumptions expressiveness_trans.
Print Assumptions profileMeet_glb.
Print Assumptions profileJoin_lub.
Print Assumptions profileBot_least.

(* ## R4.5 — The Category of CRPT Instances.
   Inst_CRPT (R4.5.D1) = R0.9 projection-morphism category: Id-Mor (D2) = projectionMorphism_id,
   Comp-Closed (T1) = projectionMorphism_composition, Cat-Laws (T2) = projectionMorphism_assoc/_id_left/
   _id_right (R0.9.T1/T2).  D1/D2/T1/T2 discharged by R0.9.  Authored: a Hom-Pres (R4.5.T3) fragment —
   a homomorphism sends a fixpoint to a ≃-fixpoint; depth/class/aspect + on-the-nose preservation are the
   up-to-≃ profile (Obs-Pres R3.1.T3 / Asp-Nat R6.11), deferred. *)

(* R4.5.T3 (Hom-Pres), fixpoint clause (up to ≃): a homomorphism sends a fixpoint to a ≃-fixpoint. *)
Lemma hom_preserves_fixpoint_upto : forall {A B : Type} (pi1 : A -> A) (sig1 : A -> A -> Prop) (pi2 : B -> B) (sig2 : B -> B -> Prop) (f : A -> B) (x : A),
  IsProjectionMorphism pi1 sig1 pi2 sig2 f -> IsFixpoint pi1 x -> ReflexiveObservableEquivalence pi2 (f x) (pi2 (f x)).
Proof.
  intros A B pi1 sig1 pi2 sig2 f x hf hx. destruct hf as [hfR hfE hfpi].
  pose proof (hfpi x) as h. unfold IsFixpoint in hx. rewrite hx in h. exact h.
Qed.

Print Assumptions hom_preserves_fixpoint_upto.

(* ## R4 — deferred-item registry (audit trail).
   Every R4 item is formalized above or deferred-by-nature (R1.1 restatement / set-lattice bookkeeping /
   R2.3 bisimulation-CNF∞ / R5 aspect invariants / R6.11 preservation / model-theory metatheory); none stubbed.
     R4.1.D1 CRPT-Inst            — = R1.1 Substrate / R1.8 ProjectionOperator.
     R4.1.D2/D4/D5/D6; T4         — ∩/quot/∪/Spec, Dist-Laws: set/lattice bookkeeping.
     R4.2.R1 Φ_LA; T2-T4/T5/T6/D4/D3/D5/T7/T8 — foundational correspondences / faithful embedding /
                                   aspect-restricted isos (need d_M/CNF/CPer/AOI) -> R5; model-theoretic Φ_LA.
     R4.3 (all)                  — T_CRPT / Model-Correspondence: model-theory metatheory (needs sat) -> deferred.
     R4.4.T4 Sub-Ord            — ⊑ descends to isomorphism classes (instance quotient).
     R4.5.T3 Hom-Pres (i)/(iii)/(iv) + on-the-nose preservation — up-to-≃ profile -> R6.11. *)

(* ════════════════════════════ R5 — Persistent Orbit Invariants ════════════════════════════ *)

(* ## R5.1 — Asymptotic Orbit Invariants (AOI).
   The orbit trace OT(x) is the sequence of bisimulation classes visited by the projection orbit; the
   bisimulation-invariance theorem AOI1-BisInv is the analysis-layer floor of the persistent aspect.  The
   orbit spectrum OS_M (asymptotic class frequencies / probability measure), orbit complexity OC (Borel
   rank of {OT(x)} in Q_M^ω), and the AOI master theorem need real-analysis / descriptive-set-theory
   infrastructure and a decidable bisimulation quotient; they are in the R5 deferred-item registry. *)

Section R5_1.
Context {Carrier : Type}.

(* R5.1.D1 (OT): orbit trace as the orbit sequence n |-> ρ_M^n(x); up to bisimilarity, the sequence of
   bisimulation classes.  Trace equality OT(x)=OT(y) = pointwise bisimilarity (sameOrbitTrace). *)
Definition orbitTrace (S : ProjectionOperator) (x : Carrier) (n : nat) : Carrier :=
  iterate (po_projection S) n x.

Definition sameOrbitTrace (S : ProjectionOperator) (x y : Carrier) : Prop :=
  forall n, po_bisimilar S (orbitTrace S x n) (orbitTrace S y n).

(* R5.1.T1 (AOI1-BisInv): the orbit trace is invariant under bisimilarity, x ≈ y => OT(x)=OT(y).
   Proof = C2 (bisimulation-equivariance, R1.8.D1) iterated along the orbit. *)
Theorem orbitTrace_bisimulation_invariant (S : ProjectionOperator) (x y : Carrier)
  (h : po_bisimilar S x y) : sameOrbitTrace S x y.
Proof. intro n. apply bisimilar_iterate. exact h. Qed.

(* R5.1.T2 (AOI3-Ext): under SC-1 the orbit trace is eventually constant in a single, well-defined
   bisimulation class (the stable class, named CNF∞_M(x) in R2.3 — identification deferred there): any two
   iterates beyond the fixation index are bisimilar.  Uses symmetry/transitivity of ≈ (R1.1.L2). *)
Theorem orbitTrace_eventually_single_class (S : ProjectionOperator) (x : Carrier)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (h : satisfiesSC1 S x) :
  exists N, forall m n, N <= m -> N <= n ->
    po_bisimilar S (iterate (po_projection S) m x) (iterate (po_projection S) n x).
Proof.
  destruct h as [N hN]. exists N. intros m n hm hn.
  apply (htrans _ (iterate (po_projection S) N x) _).
  - apply hN. exact hm.
  - apply hsymm. apply hN. exact hn.
Qed.

End R5_1.

Print Assumptions orbitTrace_bisimulation_invariant.
Print Assumptions orbitTrace_eventually_single_class.

(* ## R5.2 — Orbit-Type Classification of ∞_M.
   An unconditional partition of the persistent aspect (PA-NWF + PA-Bisim only — no scope condition, no
   PA-WN_top) into three orbit types by qualitative long-run behaviour: Periodic (SC-1), Eventually
   Periodic (SC-4 but not SC-1), Aperiodic (not SC-4).  SC-4 ("finitely many bisimulation classes
   visited") is rendered list-free as "all visited classes are represented within a bounded orbit
   prefix", equivalent to |{[ρ_M^n(x)]_≈}| < ∞. *)

Section R5_2.
Context {Carrier : Type}.

(* R5.2.D1 (OTC): the three orbit types. *)
Definition orbitTypePeriodic (S : ProjectionOperator) (x : Carrier) : Prop := satisfiesSC1 S x.
Definition orbitTypeEventuallyPeriodic (S : ProjectionOperator) (x : Carrier) : Prop :=
  satisfiesSC4 S x /\ ~ satisfiesSC1 S x.
Definition orbitTypeAperiodic (S : ProjectionOperator) (x : Carrier) : Prop := ~ satisfiesSC4 S x.

(* R5.2.T1 (OT-Part), exhaustiveness. *)
Theorem orbitType_partition_exhaustive (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator) (x : Carrier) :
  orbitTypePeriodic S x \/ orbitTypeEventuallyPeriodic S x \/ orbitTypeAperiodic S x.
Proof.
  destruct (em (satisfiesSC4 S x)) as [hsc4 | hnsc4].
  - destruct (em (satisfiesSC1 S x)) as [hsc1 | hnsc1].
    + left. exact hsc1.
    + right. left. split; [ exact hsc4 | exact hnsc1 ].
  - right. right. exact hnsc4.
Qed.

(* R5.2.T1 (OT-Part), pairwise disjointness. *)
Theorem orbitType_periodic_not_eventuallyPeriodic (S : ProjectionOperator) (x : Carrier) :
  ~ (orbitTypePeriodic S x /\ orbitTypeEventuallyPeriodic S x).
Proof. intros [hP [_ hn]]. apply hn. exact hP. Qed.

Theorem orbitType_periodic_not_aperiodic (S : ProjectionOperator) (hrefl : forall a, po_bisimilar S a a) (x : Carrier) :
  ~ (orbitTypePeriodic S x /\ orbitTypeAperiodic S x).
Proof. intros [hP hAP]. apply hAP. apply satisfiesSC1_imp_satisfiesSC4; [ exact hrefl | exact hP ]. Qed.

Theorem orbitType_eventuallyPeriodic_not_aperiodic (S : ProjectionOperator) (x : Carrier) :
  ~ (orbitTypeEventuallyPeriodic S x /\ orbitTypeAperiodic S x).
Proof. intros [[h4 _] hAP]. apply hAP. exact h4. Qed.

End R5_2.

Print Assumptions satisfiesSC1_imp_satisfiesSC4.
Print Assumptions orbitType_partition_exhaustive.
Print Assumptions orbitType_periodic_not_aperiodic.

(* ## R5.1 / R5.2 — deferred-item registry.
     R5.1.T4 AOI-Mast          — the AOI master theorem: minimality/completeness of the three-level OT/OS/OC
                                 hierarchy (a metatheorem over all bisimulation invariants).
     R5.2.D2 3-Tier / T2 Tier-Compat / R1 NonConv-Answer / R2 ThreeTier-Rel — organizational schema over
                                 CNF∞/CPD/topology.
     R5.2.T3 AP-Irred          — (i) definitional; (ii) cardinality metatheorem, (iii) OC, (iv) PA-WN_top
                                 twelve-class — deferred. *)

(* ## R5.3 — AOI Full Proofs (Level 1: orbit trace, tail equivalence, AOI₁).
   Single-Class Impossibility (SC-Imp) and the Level-1 orbit-trace invariant AOI₁ (tail-equivalence class
   of the orbit trace).  Level 2 (orbit spectrum — Cesàro/Birkhoff frequency measures) and Level 3 (orbit
   complexity — Cantor–Bendixson / Borel rank) are real-analysis / descriptive-set-theory metatheory and
   are in the R5 deferred-item registry, with the CNF∞ bridges (T4/C1), computability remark (T5), and
   stream-instance witness (T6). *)

Section R5_3.
Context {Carrier : Type}.

(* A shift-invariant, orbit-tracking single-class assignment forces the orbit into one class. *)
Theorem singleClass_shiftInvariant_forces_single_class (S : ProjectionOperator)
  (hrefl : forall a, po_bisimilar S a a)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier) (Phi : Carrier -> Carrier)
  (shiftInv : forall y, po_bisimilar S (Phi (po_projection S y)) (Phi y))
  (tracks : forall y, po_bisimilar S (Phi y) y) :
  forall n, po_bisimilar S (iterate (po_projection S) n x) x.
Proof.
  assert (hPhi : forall n, po_bisimilar S (Phi (iterate (po_projection S) n x)) (Phi x)).
  { induction n as [| k ih]; simpl.
    - apply hrefl.
    - apply (htrans _ (Phi (iterate (po_projection S) k x)) _); [ apply shiftInv | exact ih ]. }
  intro n.
  apply (htrans _ (Phi (iterate (po_projection S) n x)) _).
  - apply hsymm. apply tracks.
  - apply (htrans _ (Phi x) _); [ apply hPhi | apply tracks ].
Qed.

(* R5.3.T1 (SC-Imp): Single-Class Impossibility for aperiodic orbits. *)
Theorem no_singleClass_for_aperiodic (S : ProjectionOperator)
  (hrefl : forall a, po_bisimilar S a a)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier) (haper : exists n, ~ po_bisimilar S (iterate (po_projection S) n x) x) :
  ~ exists Phi : Carrier -> Carrier,
      (forall y, po_bisimilar S (Phi (po_projection S y)) (Phi y)) /\ (forall y, po_bisimilar S (Phi y) y).
Proof.
  intros [Phi [shiftInv tracks]]. destruct haper as [n hn]. apply hn.
  apply (singleClass_shiftInvariant_forces_single_class S hrefl hsymm htrans x Phi shiftInv tracks).
Qed.

(* R5.3.D2 (Tail-Eq): tail equivalence of orbit traces. *)
Definition tailEquivalentTrace (S : ProjectionOperator) (x y : Carrier) : Prop :=
  exists m n, forall k, po_bisimilar S (iterate (po_projection S) (m + k) x) (iterate (po_projection S) (n + k) y).

(* R5.3.L1 (Tail-EqRel): tail equivalence is an equivalence relation. *)
Theorem tailEquivalentTrace_refl (S : ProjectionOperator) (hrefl : forall a, po_bisimilar S a a) (x : Carrier) :
  tailEquivalentTrace S x x.
Proof. exists 0, 0. intro k. apply hrefl. Qed.

Theorem tailEquivalentTrace_symm (S : ProjectionOperator)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a) (x y : Carrier)
  (h : tailEquivalentTrace S x y) : tailEquivalentTrace S y x.
Proof. destruct h as [m [n hk]]. exists n, m. intro k. apply hsymm. apply hk. Qed.

Theorem tailEquivalentTrace_trans (S : ProjectionOperator)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x y z : Carrier) (hxy : tailEquivalentTrace S x y) (hyz : tailEquivalentTrace S y z) :
  tailEquivalentTrace S x z.
Proof.
  destruct hxy as [m1 [n1 h1]]. destruct hyz as [m2 [n2 h2]].
  exists (m1 + m2), (n2 + n1). intro k.
  specialize (h1 (m2 + k)). specialize (h2 (n1 + k)).
  replace (n1 + (m2 + k)) with (m2 + (n1 + k)) in h1 by lia.
  replace (m1 + m2 + k) with (m1 + (m2 + k)) by lia.
  replace (n2 + n1 + k) with (n2 + (n1 + k)) by lia.
  apply (htrans _ (iterate (po_projection S) (m2 + (n1 + k)) y) _); [ exact h1 | exact h2 ].
Qed.

(* R5.3.D3 (AOI₁): equality of AOI₁ values = tail-equivalence of traces.  T2 (AOI₁-WD) = the equivalence
   lemmas above (so the classes are well-defined). *)
Definition sameAOI1 (S : ProjectionOperator) (x y : Carrier) : Prop := tailEquivalentTrace S x y.

(* R5.3.T3 (AOI-BisInv): AOI₁ is bisimulation-invariant (pointwise via C2, a fortiori tail-equivalent). *)
Theorem aoi1_bisimulation_invariant (S : ProjectionOperator) (x y : Carrier) (h : po_bisimilar S x y) :
  sameAOI1 S x y.
Proof. exists 0, 0. intro k. apply (bisimilar_iterate S x y h). Qed.

(* R5.3.T4 (AOI-CNF∞): AOI₁ extends CNF∞ — for SC-1 elements x, y with the same AOI₁ (tail-equivalent
   traces), their persistent canonical forms coincide, CNF∞(x) ≈ CNF∞(y). *)
Theorem aoi1_determines_cnfInfinity (S : ProjectionOperator)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x y c c' : Carrier) (hx : satisfiesSC1 S x) (hy : satisfiesSC1 S y)
  (htail : sameAOI1 S x y)
  (hc : IsCanonicalOrbitInvariant S x c) (hc' : IsCanonicalOrbitInvariant S y c') :
  po_bisimilar S c c'.
Proof.
  destruct hx as [Nx hNx]. destruct hy as [Ny hNy].
  unfold sameAOI1, tailEquivalentTrace in htail. destruct htail as [m [n htk]].
  assert (hstabx : IsCanonicalOrbitInvariant S x (iterate (po_projection S) Nx x)).
  { intro N'. exists (Nx + N'). split; [ lia | apply hNx; lia ]. }
  assert (hstaby : IsCanonicalOrbitInvariant S y (iterate (po_projection S) Ny y)).
  { intro N'. exists (Ny + N'). split; [ lia | apply hNy; lia ]. }
  assert (hcx : po_bisimilar S c (iterate (po_projection S) Nx x)).
  { apply (canonicalOrbitInvariant_unique S hsymm htrans x c (iterate (po_projection S) Nx x));
      [ exists Nx; exact hNx | exact hc | exact hstabx ]. }
  assert (hcy : po_bisimilar S c' (iterate (po_projection S) Ny y)).
  { apply (canonicalOrbitInvariant_unique S hsymm htrans y c' (iterate (po_projection S) Ny y));
      [ exists Ny; exact hNy | exact hc' | exact hstaby ]. }
  assert (hstab : po_bisimilar S (iterate (po_projection S) Nx x) (iterate (po_projection S) Ny y)).
  { apply (htrans _ (iterate (po_projection S) (m + (Nx + Ny)) x) _).
    - apply hsymm. apply hNx. lia.
    - apply (htrans _ (iterate (po_projection S) (n + (Nx + Ny)) y) _); [ apply htk | apply hNy; lia ]. }
  apply (htrans _ (iterate (po_projection S) Nx x) _); [ exact hcx | ].
  apply (htrans _ (iterate (po_projection S) Ny y) _); [ exact hstab | apply hsymm; exact hcy ].
Qed.

(* R5.3.C1 (CNF∞⊂AOI₁), well-definedness: the converse — SC-1 elements with the same CNF∞ have the same
   AOI₁; with aoi1_determines_cnfInfinity (injectivity) this makes ι : CNF∞ ↪ AOI₁ a well-defined embedding. *)
Theorem cnfInfinity_determines_aoi1 (S : ProjectionOperator)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x y c c' : Carrier) (hx : satisfiesSC1 S x) (hy : satisfiesSC1 S y)
  (hc : IsCanonicalOrbitInvariant S x c) (hc' : IsCanonicalOrbitInvariant S y c')
  (hcc : po_bisimilar S c c') : sameAOI1 S x y.
Proof.
  destruct hx as [Nx hNx]. destruct hy as [Ny hNy].
  assert (hstabx : IsCanonicalOrbitInvariant S x (iterate (po_projection S) Nx x)).
  { intro N'. exists (Nx + N'). split; [ lia | apply hNx; lia ]. }
  assert (hstaby : IsCanonicalOrbitInvariant S y (iterate (po_projection S) Ny y)).
  { intro N'. exists (Ny + N'). split; [ lia | apply hNy; lia ]. }
  assert (hcx : po_bisimilar S c (iterate (po_projection S) Nx x)).
  { apply (canonicalOrbitInvariant_unique S hsymm htrans x c (iterate (po_projection S) Nx x));
      [ exists Nx; exact hNx | exact hc | exact hstabx ]. }
  assert (hcy : po_bisimilar S c' (iterate (po_projection S) Ny y)).
  { apply (canonicalOrbitInvariant_unique S hsymm htrans y c' (iterate (po_projection S) Ny y));
      [ exists Ny; exact hNy | exact hc' | exact hstaby ]. }
  assert (hxy : po_bisimilar S (iterate (po_projection S) Nx x) (iterate (po_projection S) Ny y)).
  { apply (htrans _ c _); [ apply hsymm; exact hcx | apply (htrans _ c' _); [ exact hcc | exact hcy ] ]. }
  unfold sameAOI1, tailEquivalentTrace. exists Nx, Ny. intro k.
  apply (htrans _ (iterate (po_projection S) Nx x) _); [ apply hNx; lia | ].
  apply (htrans _ (iterate (po_projection S) Ny y) _); [ exact hxy | apply hsymm; apply hNy; lia ].
Qed.

End R5_3.

Print Assumptions no_singleClass_for_aperiodic.
Print Assumptions tailEquivalentTrace_trans.
Print Assumptions aoi1_bisimulation_invariant.
Print Assumptions aoi1_determines_cnfInfinity.
Print Assumptions cnfInfinity_determines_aoi1.

Section R5_3_termination.
Context {Carrier : Type}.

(* R5.3.T18 (AOI-ω), AOI₁ clause / R5.3.T20(c): AOI₁ is shift-invariant — every shift of the orbit has a
   tail-equivalent trace, so AOI₁(ρ_M^n(x)) = AOI₁(x).  (AOI₂/AOI₃ stabilisation clauses defer.) *)
Theorem aoi1_shift_invariant (S : ProjectionOperator) (hrefl : forall a, po_bisimilar S a a)
  (m n : nat) (x : Carrier) :
  tailEquivalentTrace S (iterate (po_projection S) m x) (iterate (po_projection S) n x).
Proof.
  exists n, m. intro k.
  rewrite (iterate_compose (po_projection S) (n + k) m x).
  rewrite (iterate_compose (po_projection S) (m + k) n x).
  replace (n + k + m) with (m + k + n) by lia.
  apply hrefl.
Qed.

End R5_3_termination.

Print Assumptions iterate_compose.
Print Assumptions aoi1_shift_invariant.

(* ## R5.3 — Level 2 (orbit spectrum): visit counts + AOI5-Spec bisimulation-invariance.
   OS_M(x)(C) is the Cesàro limit of visitCount/n; its bisimulation-invariance is exact finite
   combinatorics (equal traces => equal visit counts).  Decidability of ≈ (instance-level) is a hypothesis. *)
Section R5_3_spectrum.
Context {Carrier : Type}.

Fixpoint visitCount (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x C : Carrier) (n : nat) : nat :=
  match n with
  | O => 0
  | S k => visitCount S decBisim x C k + (if decBisim (iterate (po_projection S) k x) C then 1 else 0)
  end.

(* R5.1.T3 (AOI5-Spec) / R5.3-L2 (OS-BisInv): the orbit spectrum is bisimulation-invariant. *)
Theorem orbitSpectrum_bisimulation_invariant (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x y : Carrier) (hxy : sameOrbitTrace S x y) (C : Carrier) (n : nat) :
  visitCount S decBisim x C n = visitCount S decBisim y C n.
Proof.
  induction n as [| k ih]; simpl.
  - reflexivity.
  - rewrite ih. f_equal.
    destruct (decBisim (iterate (po_projection S) k x) C) as [htx | hfx];
      destruct (decBisim (iterate (po_projection S) k y) C) as [hty | hfy].
    + reflexivity.
    + exfalso. apply hfy. apply (htrans _ (iterate (po_projection S) k x) _);
        [ apply hsymm; exact (hxy k) | exact htx ].
    + exfalso. apply hfx. apply (htrans _ (iterate (po_projection S) k y) _);
        [ exact (hxy k) | exact hty ].
    + reflexivity.
Qed.

(* one step adds at most one to the visit count. *)
Lemma visitCount_succ_le : forall (S : ProjectionOperator) decBisim (x C : Carrier) (k : nat),
  visitCount S decBisim x C (Datatypes.S k) <= visitCount S decBisim x C k + 1.
Proof.
  intros S decBisim x C k. simpl.
  destruct (decBisim (iterate (po_projection S) k x) C); lia.
Qed.

(* at most n of the first n positions are counted. *)
Lemma visitCount_le_self : forall (S : ProjectionOperator) decBisim (x C : Carrier) (n : nat),
  visitCount S decBisim x C n <= n.
Proof.
  intros S decBisim x C n. induction n as [| k ih]; simpl.
  - lia.
  - destruct (decBisim (iterate (po_projection S) k x) C); lia.
Qed.

(* a counted step increments the count by exactly one. *)
Lemma visitCount_succ_of_bisim : forall (S : ProjectionOperator) decBisim (x C : Carrier) (k : nat),
  po_bisimilar S (iterate (po_projection S) k x) C ->
  visitCount S decBisim x C (Datatypes.S k) = visitCount S decBisim x C k + 1.
Proof.
  intros S decBisim x C k h. simpl.
  destruct (decBisim (iterate (po_projection S) k x) C) as [ht | hf].
  - reflexivity.
  - exfalso. exact (hf h).
Qed.

(* an uncounted step leaves the count fixed. *)
Lemma visitCount_succ_of_not_bisim : forall (S : ProjectionOperator) decBisim (x C : Carrier) (k : nat),
  ~ po_bisimilar S (iterate (po_projection S) k x) C ->
  visitCount S decBisim x C (Datatypes.S k) = visitCount S decBisim x C k.
Proof.
  intros S decBisim x C k h. simpl.
  destruct (decBisim (iterate (po_projection S) k x) C) as [ht | hf].
  - exfalso. exact (h ht).
  - lia.
Qed.

(* if every position from N on lands in class C, at least n - N of the first n are counted. *)
Lemma visitCount_ge_sub : forall (S : ProjectionOperator) decBisim (x C : Carrier) (N : nat),
  (forall j, N <= j -> po_bisimilar S (iterate (po_projection S) j x) C) ->
  forall n, N <= n -> n - N <= visitCount S decBisim x C n.
Proof.
  intros S decBisim x C N hstab n. induction n as [| k ih]; intro hn.
  - lia.
  - destruct (Nat.lt_ge_cases k N) as [hk | hk].
    + lia.
    + rewrite (visitCount_succ_of_bisim S decBisim x C k (hstab k hk)).
      assert (hih := ih hk). lia.
Qed.

(* if no position from N on lands in class C, the count never exceeds N. *)
Lemma visitCount_le_const : forall (S : ProjectionOperator) decBisim (x C : Carrier) (N : nat),
  (forall j, N <= j -> ~ po_bisimilar S (iterate (po_projection S) j x) C) ->
  forall n, visitCount S decBisim x C n <= N.
Proof.
  intros S decBisim x C N hns n. induction n as [| k ih]; simpl.
  - lia.
  - destruct (Nat.lt_ge_cases k N) as [hk | hk].
    + assert (h2 := visitCount_le_self S decBisim x C k).
      destruct (decBisim (iterate (po_projection S) k x) C); lia.
    + destruct (decBisim (iterate (po_projection S) k x) C) as [ht | hf].
      * exfalso. exact (hns k hk ht).
      * lia.
Qed.

(* R5.1.D2 (OS): the orbit spectrum value OS_M(x)(C) = p/q means the empirical frequency visitCount/n
   Cesàro-converges to the rational p/q.  Stated rational-free over nat by the two-sided cross-multiplied
   eps = 1/k criterion.  A probability measure on the six-class partition when the limits exist (SC-4). *)
Definition OrbitSpectrumValue (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (x C : Carrier) (p q : nat) : Prop :=
  1 <= q /\ forall k, 1 <= k -> exists M, forall n, M <= n ->
    visitCount S decBisim x C n * q * k <= p * n * k + n * q /\
    p * n * k <= visitCount S decBisim x C n * q * k + n * q.

(* R5.1.T3 (AOI5-Spec): the orbit spectrum is bisimulation-invariant at the level of the Cesàro limit. *)
Theorem orbitSpectrumValue_bisimulation_invariant : forall (S : ProjectionOperator) decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x y : Carrier), sameOrbitTrace S x y -> forall C p q,
  OrbitSpectrumValue S decBisim x C p q <-> OrbitSpectrumValue S decBisim y C p q.
Proof.
  intros S decBisim hsymm htrans x y hxy C p q.
  assert (hvc : forall n, visitCount S decBisim x C n = visitCount S decBisim y C n).
  { intro n. exact (orbitSpectrum_bisimulation_invariant S decBisim hsymm htrans x y hxy C n). }
  unfold OrbitSpectrumValue. split.
  - intros [hq h]. split; [ exact hq | intros k hk ]. destruct (h k hk) as [M hM].
    exists M. intros n hn. rewrite <- (hvc n). exact (hM n hn).
  - intros [hq h]. split; [ exact hq | intros k hk ]. destruct (h k hk) as [M hM].
    exists M. intros n hn. rewrite (hvc n). exact (hM n hn).
Qed.

(* R5.1.T3 (AOI5-Spec), periodic concentration: under SC-1 the spectrum is a point mass on the stable
   class C (every late iterate is bisimilar to C) -- frequency 1/1. *)
Theorem orbitSpectrum_concentration_stable : forall (S : ProjectionOperator) decBisim (x C : Carrier) (N : nat),
  (forall j, N <= j -> po_bisimilar S (iterate (po_projection S) j x) C) ->
  OrbitSpectrumValue S decBisim x C 1 1.
Proof.
  intros S decBisim x C N hstab. split; [ lia | ].
  intros k hk. exists (N * k + N). intros n hn.
  assert (hge : n - N <= visitCount S decBisim x C n) by (apply (visitCount_ge_sub S decBisim x C N hstab n); lia).
  assert (hle : visitCount S decBisim x C n <= n) by (apply visitCount_le_self).
  split; nia.
Qed.

(* R5.1.T3 (AOI5-Spec), periodic concentration: a class no late iterate is bisimilar to gets frequency
   0/1 -- with concentration_stable, the spectrum is the point mass on CNF-infinity_M(x). *)
Theorem orbitSpectrum_concentration_other : forall (S : ProjectionOperator) decBisim (x C : Carrier) (N : nat),
  (forall j, N <= j -> ~ po_bisimilar S (iterate (po_projection S) j x) C) ->
  OrbitSpectrumValue S decBisim x C 0 1.
Proof.
  intros S decBisim x C N hns. split; [ lia | ].
  intros k hk. exists (N * k + N). intros n hn.
  assert (hle : visitCount S decBisim x C n <= N) by (apply (visitCount_le_const S decBisim x C N hns)).
  split; nia.
Qed.

(* R5.3.D6 (Spec-Def): spectrum-definiteness -- every visited bisimulation class has a defined asymptotic
   frequency.  Existence, not normalisation (no sum condition; cf. Freq-Sum). *)
Definition SpectrumDefinite (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x : Carrier) : Prop :=
  forall C, (exists n, po_bisimilar S (iterate (po_projection S) n x) C) ->
    exists p q, OrbitSpectrumValue S decBisim x C p q.

(* under SC-1 every orbit is spectrum-definite: each visited class is the stable class (frequency 1) or a
   transient one (frequency 0), and both limits exist. *)
Theorem satisfiesSC1_spectrumDefinite : forall (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator) decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier), satisfiesSC1 S x -> SpectrumDefinite S decBisim x.
Proof.
  intros em S decBisim hsymm htrans x h C _hvisited.
  destruct h as [N hN].
  destruct (em (po_bisimilar S (iterate (po_projection S) N x) C)) as [hstab | hns].
  - exists 1, 1. apply (orbitSpectrum_concentration_stable S decBisim x C N).
    intros j hj. exact (htrans _ _ _ (hN j hj) hstab).
  - exists 0, 1. apply (orbitSpectrum_concentration_other S decBisim x C N).
    intros j hj hjc. exact (hns (htrans _ _ _ (hsymm _ _ (hN j hj)) hjc)).
Qed.

(* the single-class indicator [y ~ C] -- the exact term visitCount increments by. *)
Definition indStep (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (y C : Carrier) : nat :=
  if decBisim y C then 1 else 0.

(* sum over a list of class representatives of the visit counts / of the indicators. *)
Fixpoint sumVisitCount (S : ProjectionOperator) decBisim (x : Carrier) (n : nat) (Cs : list Carrier) : nat :=
  match Cs with
  | nil => 0
  | cons C Cs' => visitCount S decBisim x C n + sumVisitCount S decBisim x n Cs'
  end.

Fixpoint sumIndicator (S : ProjectionOperator) decBisim (y : Carrier) (Cs : list Carrier) : nat :=
  match Cs with
  | nil => 0
  | cons C Cs' => indStep S decBisim y C + sumIndicator S decBisim y Cs'
  end.

Lemma visitCount_succ_eq : forall S decBisim x C n,
  visitCount S decBisim x C (Datatypes.S n)
  = visitCount S decBisim x C n + indStep S decBisim (iterate (po_projection S) n x) C.
Proof. intros S decBisim x C n. simpl. unfold indStep. reflexivity. Qed.

Lemma sumVisitCount_zero : forall S decBisim x Cs, sumVisitCount S decBisim x 0 Cs = 0.
Proof.
  intros S decBisim x Cs. induction Cs as [| C Cs' ih]; simpl.
  - reflexivity.
  - rewrite ih. reflexivity.
Qed.

(* one orbit step adds, to the total count, the number of listed classes the new position lands in. *)
Lemma sumVisitCount_succ : forall S decBisim x n Cs,
  sumVisitCount S decBisim x (Datatypes.S n) Cs
  = sumVisitCount S decBisim x n Cs + sumIndicator S decBisim (iterate (po_projection S) n x) Cs.
Proof.
  intros S decBisim x n Cs. induction Cs as [| C Cs' ih].
  - reflexivity.
  - cbn [sumVisitCount sumIndicator]. rewrite ih, visitCount_succ_eq. lia.
Qed.

(* R5.3.L2 (Freq-Sum), per-horizon identity: if the orbit positions partition into the listed classes Cs
   (each lands in exactly one, hpart), the visit counts sum to n at every horizon.  Dividing by n makes the
   empirical distribution sum to 1; for finite Cs the Cesàro limit is the spec's sum_C freq_x(C) = 1. *)
Lemma sumVisitCount_eq : forall S decBisim x Cs,
  (forall k, sumIndicator S decBisim (iterate (po_projection S) k x) Cs = 1) ->
  forall n, sumVisitCount S decBisim x n Cs = n.
Proof.
  intros S decBisim x Cs hpart n. induction n as [| k ih].
  - apply sumVisitCount_zero.
  - rewrite sumVisitCount_succ, ih, (hpart k). lia.
Qed.

(* R5.3.R3 (OS-Push): the horizon-class (five-class) spectrum is the push-forward of the ~-class spectrum
   along cl : U_M/~ -> {A,B,C,D,E} (cl_*(OS)(K) = sum over cl(C)=K of OS(C)); it inherits bisimulation-
   invariance from OS-BisInv -- the push-forward count over any list of class reps is bisim-invariant. *)
Lemma sumVisitCount_bisimulation_invariant : forall S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x y : Carrier), sameOrbitTrace S x y -> forall n Cs,
  sumVisitCount S decBisim x n Cs = sumVisitCount S decBisim y n Cs.
Proof.
  intros S decBisim hsymm htrans x y hxy n Cs. induction Cs as [| C Cs' ih]; simpl.
  - reflexivity.
  - rewrite (orbitSpectrum_bisimulation_invariant S decBisim hsymm htrans x y hxy C n), ih. reflexivity.
Qed.

(* ### R5.3 — SC-4 => spectrum-definite (period-average / Birkhoff), Stage 1: period structure.
   An SC-4 orbit is eventually periodic (SC4-EP R2.3.T1); its class-C visit count then grows by exactly
   the per-period count pv = sumIndStepRange a p each period beyond a. *)

Lemma indStep_bisim : forall S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (C y y' : Carrier), po_bisimilar S y y' -> indStep S decBisim y C = indStep S decBisim y' C.
Proof.
  intros S decBisim hsymm htrans C y y' h. unfold indStep.
  destruct (decBisim y C) as [hy | hy]; destruct (decBisim y' C) as [hy' | hy'].
  - reflexivity.
  - exfalso. apply hy'. exact (htrans _ _ _ (hsymm _ _ h) hy).
  - exfalso. apply hy. exact (htrans _ _ _ h hy').
  - reflexivity.
Qed.

(* window count: number of class-C visits in [k, k+j). *)
Fixpoint sumIndStepRange (S : ProjectionOperator) decBisim (x C : Carrier) (k j : nat) : nat :=
  match j with
  | O => 0
  | Datatypes.S j' => indStep S decBisim (iterate (po_projection S) k x) C
                      + sumIndStepRange S decBisim x C (Datatypes.S k) j'
  end.

Lemma sumIndStepRange_front : forall S decBisim x C k j,
  sumIndStepRange S decBisim x C k (Datatypes.S j)
  = indStep S decBisim (iterate (po_projection S) k x) C + sumIndStepRange S decBisim x C (Datatypes.S k) j.
Proof. reflexivity. Qed.

Lemma sumIndStepRange_succ_r : forall S decBisim x C k j,
  sumIndStepRange S decBisim x C k (Datatypes.S j)
  = sumIndStepRange S decBisim x C k j + indStep S decBisim (iterate (po_projection S) (k + j) x) C.
Proof.
  intros S decBisim x C k j. revert k. induction j as [| j' ih]; intro k.
  - cbn [sumIndStepRange]. rewrite !Nat.add_0_r. lia.
  - rewrite (sumIndStepRange_front S decBisim x C k (Datatypes.S j')).
    rewrite (ih (Datatypes.S k)).
    rewrite (sumIndStepRange_front S decBisim x C k j').
    replace (Datatypes.S k + j') with (k + Datatypes.S j') by lia. lia.
Qed.

Lemma visitCount_add : forall S decBisim x C k j,
  visitCount S decBisim x C (k + j) = visitCount S decBisim x C k + sumIndStepRange S decBisim x C k j.
Proof.
  intros S decBisim x C k j. revert k. induction j as [| j' ih]; intro k.
  - rewrite Nat.add_0_r. cbn [sumIndStepRange]. lia.
  - replace (k + Datatypes.S j') with (Datatypes.S (k + j')) by lia.
    rewrite visitCount_succ_eq, (ih k), sumIndStepRange_succ_r. lia.
Qed.

Lemma sumIndStepRange_shift : forall S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x C : Carrier) (a p : nat)
  (hper : forall k, a <= k -> po_bisimilar S (iterate (po_projection S) k x) (iterate (po_projection S) (k + p) x))
  (k : nat), a <= k ->
  sumIndStepRange S decBisim x C (Datatypes.S k) p = sumIndStepRange S decBisim x C k p.
Proof.
  intros S decBisim hsymm htrans x C a p hper k hk.
  assert (hfront : sumIndStepRange S decBisim x C k (Datatypes.S p)
    = indStep S decBisim (iterate (po_projection S) k x) C + sumIndStepRange S decBisim x C (Datatypes.S k) p)
    by reflexivity.
  pose proof (sumIndStepRange_succ_r S decBisim x C k p) as hback.
  pose proof (indStep_bisim S decBisim hsymm htrans C _ _ (hper k hk)) as hi.
  lia.
Qed.

Lemma sumIndStepRange_const : forall S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x C : Carrier) (a p : nat)
  (hper : forall k, a <= k -> po_bisimilar S (iterate (po_projection S) k x) (iterate (po_projection S) (k + p) x))
  (d : nat),
  sumIndStepRange S decBisim x C (a + d) p = sumIndStepRange S decBisim x C a p.
Proof.
  intros S decBisim hsymm htrans x C a p hper d. induction d as [| d' ih].
  - rewrite Nat.add_0_r. reflexivity.
  - replace (a + Datatypes.S d') with (Datatypes.S (a + d')) by lia.
    rewrite (sumIndStepRange_shift S decBisim hsymm htrans x C a p hper (a + d') (Nat.le_add_r a d')).
    exact ih.
Qed.

(* period structure (Birkhoff core): visit count grows by pv = sumIndStepRange a p each period beyond a. *)
Lemma visitCount_period : forall S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x C : Carrier) (a p : nat)
  (hper : forall k, a <= k -> po_bisimilar S (iterate (po_projection S) k x) (iterate (po_projection S) (k + p) x))
  (k : nat), a <= k ->
  visitCount S decBisim x C (k + p) = visitCount S decBisim x C k + sumIndStepRange S decBisim x C a p.
Proof.
  intros S decBisim hsymm htrans x C a p hper k hk.
  rewrite visitCount_add.
  assert (heq : sumIndStepRange S decBisim x C k p = sumIndStepRange S decBisim x C a p).
  { replace k with (a + (k - a)) by lia.
    apply (sumIndStepRange_const S decBisim hsymm htrans x C a p hper (k - a)). }
  rewrite heq. reflexivity.
Qed.

(* Stage 2: the Cesàro bound |visitCount(C,n)*p - pv*n| <= (a+p)*p (period-reduction on fuel) => the
   spectrum value pv/p, hence SatisfiesSC4 => SpectrumDefinite. *)

Lemma indStep_le_one : forall S decBisim (y C : Carrier), indStep S decBisim y C <= 1.
Proof. intros S decBisim y C. unfold indStep. destruct (decBisim y C); lia. Qed.

Lemma sumIndStepRange_le : forall S decBisim x C k j, sumIndStepRange S decBisim x C k j <= j.
Proof.
  intros S decBisim x C k j. revert k. induction j as [| j' ih]; intro k.
  - cbn [sumIndStepRange]. lia.
  - cbn [sumIndStepRange].
    pose proof (indStep_le_one S decBisim (iterate (po_projection S) k x) C).
    pose proof (ih (Datatypes.S k)). lia.
Qed.

Lemma visitCount_bound_base : forall S decBisim (x C : Carrier) (a p n : nat),
  a <= n -> n < a + p ->
  visitCount S decBisim x C n * p <= sumIndStepRange S decBisim x C a p * n + (a + p) * p /\
  sumIndStepRange S decBisim x C a p * n <= visitCount S decBisim x C n * p + (a + p) * p.
Proof.
  intros S decBisim x C a p n hn hlt.
  pose proof (visitCount_le_self S decBisim x C n) as hvc.
  pose proof (sumIndStepRange_le S decBisim x C a p) as hpv.
  split; nia.
Qed.

Lemma visitCount_bound_fuel : forall S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x C : Carrier) (a p : nat), 1 <= p ->
  (forall k, a <= k -> po_bisimilar S (iterate (po_projection S) k x) (iterate (po_projection S) (k + p) x)) ->
  forall fuel n, n <= fuel -> a <= n ->
  visitCount S decBisim x C n * p <= sumIndStepRange S decBisim x C a p * n + (a + p) * p /\
  sumIndStepRange S decBisim x C a p * n <= visitCount S decBisim x C n * p + (a + p) * p.
Proof.
  intros S decBisim hsymm htrans x C a p hp hper fuel.
  induction fuel as [| fuel ih]; intros n hf hn.
  - apply (visitCount_bound_base S decBisim x C a p n hn). lia.
  - destruct (Nat.lt_ge_cases n (a + p)) as [hlt | hge].
    + apply (visitCount_bound_base S decBisim x C a p n hn hlt).
    + pose proof (visitCount_period S decBisim hsymm htrans x C a p hper (n - p) ltac:(lia)) as hrec.
      replace (n - p + p) with n in hrec by lia.
      destruct (ih (n - p) ltac:(lia) ltac:(lia)) as [hU hL].
      nia.
Qed.

(* R5.1.D2 / R5.3.D6 (SC-4 => spectrum-definite): under SC-4 every visited class has a defined asymptotic
   frequency -- the orbit is eventually periodic (SC4-EP) and each class gets the period-average pv/p. *)
Theorem satisfiesSC4_spectrumDefinite : forall (em : forall P : Prop, P \/ ~ P) S decBisim
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier), satisfiesSC4 S x -> SpectrumDefinite S decBisim x.
Proof.
  intros em S decBisim hsymm htrans x h.
  destruct (satisfiesSC4_eventually_periodic em S decBisim htrans hsymm x h) as [a [b [hab hb]]].
  intros C _hvis.
  assert (hp : 1 <= b - a) by lia.
  assert (hper : forall j, a <= j ->
    po_bisimilar S (iterate (po_projection S) j x) (iterate (po_projection S) (j + (b - a)) x)).
  { intros j hj.
    assert (exists d, j = a + d) as [d hd] by (exists (j - a); lia). subst j.
    pose proof (hb d) as hbd.
    replace (d + a) with (a + d) in hbd by lia.
    replace (d + b) with (a + d + (b - a)) in hbd by lia.
    exact hbd. }
  exists (sumIndStepRange S decBisim x C a (b - a)), (b - a).
  split; [ exact hp | ].
  intros k hk. exists (a + (a + (b - a)) * (b - a) * k). intros n hn.
  destruct (visitCount_bound_fuel S decBisim hsymm htrans x C a (b - a) hp hper n n (le_n n) ltac:(lia)) as [hU hL].
  assert (hnp : n <= n * (b - a)) by nia.
  split; nia.
Qed.

(* R5.3.L3 (Spec-Shift): orbit spectrum shift-invariance OS_M(ρ_M(x)) = OS_M(x).  The visit counts of x
   and ρ_M(x) differ by at most one, so their Cesàro limits coincide (an ε/2 argument). *)

Lemma visitCount_shift_eq : forall S decBisim (x C : Carrier) n,
  visitCount S decBisim (po_projection S x) C n + indStep S decBisim x C = visitCount S decBisim x C (Datatypes.S n).
Proof.
  intros S decBisim x C n. induction n as [| n ih].
  - rewrite (visitCount_succ_eq S decBisim x C 0). cbn [iterate visitCount]. unfold indStep. destruct (decBisim x C); lia.
  - rewrite (visitCount_succ_eq S decBisim (po_projection S x) C n), (iterate_projection_swap S n x),
            (visitCount_succ_eq S decBisim x C (Datatypes.S n)).
    replace (n + 1) with (Datatypes.S n) by lia. lia.
Qed.

Lemma visitCount_shift_le : forall S decBisim (x C : Carrier) n,
  visitCount S decBisim (po_projection S x) C n <= visitCount S decBisim x C n + 1.
Proof.
  intros S decBisim x C n.
  pose proof (visitCount_shift_eq S decBisim x C n).
  pose proof (visitCount_succ_eq S decBisim x C n).
  pose proof (indStep_le_one S decBisim (iterate (po_projection S) n x) C). lia.
Qed.

Lemma visitCount_shift_ge : forall S decBisim (x C : Carrier) n,
  visitCount S decBisim x C n <= visitCount S decBisim (po_projection S x) C n + 1.
Proof.
  intros S decBisim x C n.
  pose proof (visitCount_shift_eq S decBisim x C n).
  pose proof (visitCount_succ_eq S decBisim x C n).
  pose proof (indStep_le_one S decBisim x C). lia.
Qed.

Lemma orbitSpectrumValue_shift : forall S decBisim (x C : Carrier) (p q : nat),
  OrbitSpectrumValue S decBisim (po_projection S x) C p q <-> OrbitSpectrumValue S decBisim x C p q.
Proof.
  intros S decBisim x C p q.
  assert (dir : forall (vcA vcB : nat -> nat),
    (forall m, vcA m <= vcB m + 1) -> (forall m, vcB m <= vcA m + 1) ->
    (forall k, 1 <= k -> exists M, forall n, M <= n -> vcB n * q * k <= p * n * k + n * q /\ p * n * k <= vcB n * q * k + n * q) ->
    forall k, 1 <= k -> exists M, forall n, M <= n -> vcA n * q * k <= p * n * k + n * q /\ p * n * k <= vcA n * q * k + n * q).
  { intros vcA vcB hAB hBA hB k hk.
    destruct (hB (k + k) ltac:(lia)) as [M hM].
    exists (Nat.max M (k + k)). intros n hn.
    destruct (hM n ltac:(lia)) as [hB1 hB2].
    rewrite !Nat.mul_add_distr_l in hB1, hB2.
    pose proof (hAB n). pose proof (hBA n). assert (k + k <= n) by lia.
    assert (vcA n * q * k <= vcB n * q * k + q * k) by nia.
    assert (vcB n * q * k <= vcA n * q * k + q * k) by nia.
    assert (q * k + q * k <= n * q) by nia.
    split; lia. }
  unfold OrbitSpectrumValue. split.
  - intros [hq hB]. split; [ exact hq | ].
    exact (dir (visitCount S decBisim x C) (visitCount S decBisim (po_projection S x) C)
      (visitCount_shift_ge S decBisim x C) (visitCount_shift_le S decBisim x C) hB).
  - intros [hq hB]. split; [ exact hq | ].
    exact (dir (visitCount S decBisim (po_projection S x) C) (visitCount S decBisim x C)
      (visitCount_shift_le S decBisim x C) (visitCount_shift_ge S decBisim x C) hB).
Qed.

(* ===== R5.3 Level 3 — orbit complexity =====
   OC_M(x) = (kappa(x), rho(x)) pairs a finite complexity class kappa in {0,1,2,omega} with the
   ordinal Cantor-Bendixson rank rho.  Here: the recurrence taxonomy (Rec-Set, Rec-Type) and the
   complexity class kappa, read off the tail via the scope conditions (B~ finite <-> SC-4 by SC4-EP;
   singleton tail <-> SC-1; aperiodic orbits split by spectrum-definiteness). *)

(* R5.3.D7 (Rec-Set): the recurrence set Rec_x(C) = { n | iterate^n x ~ C }. *)
Definition RecurrenceSet (S : ProjectionOperator) (x C : Carrier) (n : nat) : Prop :=
  po_bisimilar S (iterate (po_projection S) n x) C.

(* R5.3.D8 (Rec-Type), transient: C visited only finitely often. *)
Definition TransientClass (S : ProjectionOperator) (x C : Carrier) : Prop :=
  exists N, forall n, N <= n -> ~ po_bisimilar S (iterate (po_projection S) n x) C.

(* R5.3.D8 (Rec-Type), recurrent: C visited infinitely often (= membership in the AOI omega-limit). *)
Definition RecurrentClass (S : ProjectionOperator) (x C : Carrier) : Prop :=
  InOmegaLimitBisim S x C.

(* R5.3.D8 (Rec-Type), periodic: eventually p-periodic visit pattern (eventual constant gap). *)
Definition PeriodicRecurrence (S : ProjectionOperator) (x C : Carrier) : Prop :=
  exists N p, 1 <= p /\ forall n, N <= n -> (RecurrenceSet S x C n <-> RecurrenceSet S x C (n + p)).

(* R5.3.D8 (Rec-Type), syndetic: bounded return time (a single gap g bounds the wait from every position). *)
Definition SyndeticRecurrence (S : ProjectionOperator) (x C : Carrier) : Prop :=
  exists g, forall n, exists m, n <= m /\ m <= n + g /\ RecurrenceSet S x C m.

(* R5.3.D8 (Rec-Type), dense: positive upper density (ratio p/q>0 met by visitCount/n infinitely often). *)
Definition DenseRecurrence (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x C : Carrier) : Prop :=
  exists p q, 1 <= p /\ 1 <= q /\
    forall N, exists n, N <= n /\ 1 <= n /\ p * n <= q * visitCount S decBisim x C n.

(* R5.3.D8 (Rec-Type), thick: arbitrarily long runs of consecutive visit times. *)
Definition ThickRecurrence (S : ProjectionOperator) (x C : Carrier) : Prop :=
  forall L, exists s, forall i, i < L -> RecurrenceSet S x C (s + i).

(* R5.3.D8 (Rec-Type), recurrence dichotomy: every class is recurrent (in the AOI omega-limit) or transient. *)
Lemma recurrent_or_transient (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator) (x C : Carrier) :
  RecurrentClass S x C \/ TransientClass S x C.
Proof.
  destruct (em (InOmegaLimitBisim S x C)) as [h | h].
  - left; exact h.
  - right. destruct (em (TransientClass S x C)) as [ht | ht].
    + exact ht.
    + exfalso; apply h; intro N.
      destruct (em (exists n, N <= n /\ po_bisimilar S (iterate (po_projection S) n x) C)) as [hn | hn].
      * exact hn.
      * exfalso; apply ht. exists N. intros n hnle hb. apply hn. exists n. split; [ exact hnle | exact hb ].
Qed.

(* R5.3.D8 (Rec-Type): syndetic ⟹ recurrent (bounded gaps force infinitely many visits). *)
Lemma syndeticRecurrence_imp_recurrent (S : ProjectionOperator) (x C : Carrier)
  (h : SyndeticRecurrence S x C) : RecurrentClass S x C.
Proof.
  destruct h as [g hg]. unfold RecurrentClass, InOmegaLimitBisim. intro N.
  destruct (hg N) as [m [hNm [_ hm]]]. exists m. split; [ exact hNm | exact hm ].
Qed.

(* R5.3.D8 (Rec-Type): thick ⟹ recurrent (arbitrarily long runs force infinitely many visits). *)
Lemma thickRecurrence_imp_recurrent (S : ProjectionOperator) (x C : Carrier)
  (h : ThickRecurrence S x C) : RecurrentClass S x C.
Proof.
  unfold RecurrentClass, InOmegaLimitBisim. intro N.
  destruct (h (N + 1)) as [s hs]. exists (s + N). split; [ lia | apply hs; lia ].
Qed.

(* the four complexity classes kappa in {0,1,2,omega} of R5.3.D9 (OC-21B). *)
Inductive ComplexityClass : Type := Zero | One | Two | Omega.

(* R5.3.D9 (OC-21B), complexity class kappa(x): Zero SC-1 (singleton tail); One eventually periodic
   period > 1 (B~ finite, tail not singleton); Two aperiodic yet spectrum-definite; Omega aperiodic
   and not spectrum-definite.  B~ finite <-> SC-4 (by SC4-EP); singleton tail <-> SC-1. *)
Definition hasComplexityClass (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x : Carrier)
  (k : ComplexityClass) : Prop :=
  match k with
  | Zero => satisfiesSC1 S x
  | One => satisfiesSC4 S x /\ ~ satisfiesSC1 S x
  | Two => ~ satisfiesSC4 S x /\ SpectrumDefinite S decBisim x
  | Omega => ~ satisfiesSC4 S x /\ ~ SpectrumDefinite S decBisim x
  end.

(* R5.3.T10 (OC-WD), existence: every persistent orbit has a complexity class. *)
Lemma orbitComplexity_classified (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x : Carrier) :
  exists k, hasComplexityClass S decBisim x k.
Proof.
  destruct (em (satisfiesSC4 S x)) as [h4 | h4].
  - destruct (em (satisfiesSC1 S x)) as [h1 | h1].
    + exists Zero; exact h1.
    + exists One; split; [ exact h4 | exact h1 ].
  - destruct (em (SpectrumDefinite S decBisim x)) as [hs | hs].
    + exists Two; split; [ exact h4 | exact hs ].
    + exists Omega; split; [ exact h4 | exact hs ].
Qed.

(* R5.3.T10 (OC-WD), uniqueness: the complexity class is uniquely determined (SC-1 => SC-4 removes the
   only potential overlap), so kappa(x) is well-defined. *)
Lemma orbitComplexity_unique (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (hrefl : forall a, po_bisimilar S a a) (x : Carrier) (k k' : ComplexityClass)
  (h : hasComplexityClass S decBisim x k) (h' : hasComplexityClass S decBisim x k') : k = k'.
Proof.
  assert (sc14 : satisfiesSC1 S x -> satisfiesSC4 S x).
  { intro hsc1; exact (satisfiesSC1_imp_satisfiesSC4 S hrefl x hsc1). }
  destruct k; destruct k'; simpl in h, h';
    try reflexivity; exfalso;
    first
      [ exact ((proj2 h') h)
      | exact ((proj2 h) h')
      | exact ((proj1 h') (sc14 h))
      | exact ((proj1 h) (sc14 h'))
      | exact ((proj1 h') (proj1 h))
      | exact ((proj1 h) (proj1 h'))
      | exact ((proj2 h') (proj2 h))
      | exact ((proj2 h) (proj2 h')) ].
Qed.

(* R5.3.T11 (OC-Per): a periodic orbit (SC-1: singleton tail) has complexity class kappa = 0. *)
Lemma orbitComplexity_periodic (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x : Carrier)
  (h : satisfiesSC1 S x) : hasComplexityClass S decBisim x Zero.
Proof. exact h. Qed.

(* R5.3.T12 (OC-EP): an eventually periodic orbit with period > 1 (SC-4 but not SC-1) has kappa = 1. *)
Lemma orbitComplexity_eventuallyPeriodic (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x : Carrier)
  (h4 : satisfiesSC4 S x) (h1 : ~ satisfiesSC1 S x) : hasComplexityClass S decBisim x One.
Proof. split; [ exact h4 | exact h1 ]. Qed.

(* ===== R5.3.D9b — recurrence rank rho(x) = Cantor-Bendixson height of the tail space =====
   Tails(x) = { OT_M(rho^n x) | n } as streams; rho(x) is the CB-height: rho=0 <-> D(Tails)=∅
   (no limit points), rho>=1 <-> D(Tails)<>∅.  Stated theorems assert only rho=0 (T11/T12, finite
   tails) or rho>=1 (T13, an accumulating tail); the exact ordinal for rho>=1 is instance-dependent. *)

(* the n-th orbit tail as a stream: OT_M(rho^n x) at position m is rho^{n+m}(x). *)
Definition tailStream (S : ProjectionOperator) (x : Carrier) (n m : nat) : Carrier :=
  iterate (po_projection S) (n + m) x.

(* R5.3.D9 (OC-21B), CB-derivative: the N-th tail is a limit point of Tails(x). *)
Definition TailLimitPoint (S : ProjectionOperator) (x : Carrier) (N : nat) : Prop :=
  forall k, exists n,
    (forall i, i < k -> po_bisimilar S (tailStream S x n i) (tailStream S x N i)) /\
    ~ (forall m, po_bisimilar S (tailStream S x n m) (tailStream S x N m)).

(* R5.3.D9b (OC-21B), recurrence rank zero: rho(x)=0, D(Tails(x))=∅ (every tail isolated). *)
Definition CBRankZero (S : ProjectionOperator) (x : Carrier) : Prop :=
  forall N, ~ TailLimitPoint S x N.

(* an eventually periodic orbit (pre-period N0, period p>=1) has rho=0: uniform isolating prefix N0+p,
   agreement there forces full stream equality by stepping back through the period. *)
Lemma eventuallyPeriodic_cbRankZero (S : ProjectionOperator)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier) (N0 p : nat) (hp : 1 <= p)
  (hper : forall j, N0 <= j ->
     po_bisimilar S (iterate (po_projection S) (j + p) x) (iterate (po_projection S) j x)) :
  CBRankZero S x.
Proof.
  intros N hLP.
  destruct (hLP (N0 + p)) as [n [hagree hnsame]].
  unfold tailStream in hagree, hnsame.
  apply hnsame.
  assert (key : forall d m, m < N0 + p + d ->
    po_bisimilar S (iterate (po_projection S) (n + m) x) (iterate (po_projection S) (N + m) x)).
  { induction d as [| d ih]; intros m hm.
    - apply hagree. lia.
    - destruct (Nat.lt_ge_cases m (N0 + p + d)) as [hlt | hge].
      + apply ih. exact hlt.
      + assert (hL := hper (n + (m - p)) ltac:(lia)).
        assert (hR := hper (N + (m - p)) ltac:(lia)).
        replace (n + (m - p) + p) with (n + m) in hL by lia.
        replace (N + (m - p) + p) with (N + m) in hR by lia.
        apply (htrans _ _ _ hL).
        apply (htrans _ _ _ (ih (m - p) ltac:(lia))).
        apply hsymm. exact hR. }
  intro m. unfold tailStream. exact (key (m + 1) m ltac:(lia)).
Qed.

(* R5.3.T11/T12 (OC-Per/OC-EP), rank component: an SC-4 orbit (finite B~, hence eventually periodic)
   has rho(x)=0.  With the class computations this gives OC=(0,0) for SC-1 and OC=(1,0) for period>1. *)
Lemma satisfiesSC4_cbRankZero (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (x : Carrier) (h : satisfiesSC4 S x) : CBRankZero S x.
Proof.
  destruct (satisfiesSC4_eventually_periodic em S decBisim htrans hsymm x h) as [a [b [hab hb]]].
  apply (eventuallyPeriodic_cbRankZero S hsymm htrans x a (b - a) ltac:(lia)).
  intros j hj.
  assert (hbj := hb (j - a)).
  replace (j - a + a) with j in hbj by lia.
  replace (j - a + b) with (j + (b - a)) in hbj by lia.
  apply hsymm. exact hbj.
Qed.

(* R5.3.T13 (Aper-Spec-Defi), structural direction: a limit point forces aperiodicity (rho>=1 ⟹ ¬SC-4). *)
Lemma tailLimitPoint_imp_not_satisfiesSC4 (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b})
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (x : Carrier) (N : nat) (hLP : TailLimitPoint S x N) : ~ satisfiesSC4 S x.
Proof. intro h. exact (satisfiesSC4_cbRankZero em S decBisim htrans hsymm x h N hLP). Qed.

(* R5.3.T13 (Aper-Spec-Defi): an aperiodic, spectrum-definite orbit with an accumulating tail (a limit
   point, e.g. Champernowne) has kappa=2 and rho(x)>=1 (¬CBRankZero): OC=(2,rho) with rho>=1. *)
Lemma orbitComplexity_aperiodic_spectrumDefinite (S : ProjectionOperator)
  (decBisim : forall a b, {po_bisimilar S a b} + {~ po_bisimilar S a b}) (x : Carrier)
  (h4 : ~ satisfiesSC4 S x) (hsd : SpectrumDefinite S decBisim x)
  (N : nat) (hLP : TailLimitPoint S x N) :
  hasComplexityClass S decBisim x Two /\ ~ CBRankZero S x.
Proof. split; [ split; [ exact h4 | exact hsd ] | intro hz; exact (hz N hLP) ]. Qed.

End R5_3_spectrum.
Print Assumptions orbitSpectrum_bisimulation_invariant.
Print Assumptions visitCount_period.
Print Assumptions satisfiesSC1_spectrumDefinite.
Print Assumptions satisfiesSC4_spectrumDefinite.
Print Assumptions orbitSpectrumValue_shift.
Print Assumptions recurrent_or_transient.
Print Assumptions syndeticRecurrence_imp_recurrent.
Print Assumptions thickRecurrence_imp_recurrent.
Print Assumptions orbitComplexity_classified.
Print Assumptions orbitComplexity_unique.
Print Assumptions orbitComplexity_periodic.
Print Assumptions orbitComplexity_eventuallyPeriodic.
Print Assumptions eventuallyPeriodic_cbRankZero.
Print Assumptions satisfiesSC4_cbRankZero.
Print Assumptions tailLimitPoint_imp_not_satisfiesSC4.
Print Assumptions orbitComplexity_aperiodic_spectrumDefinite.
Print Assumptions sumVisitCount_eq.
Print Assumptions sumVisitCount_bisimulation_invariant.
Print Assumptions orbitSpectrumValue_bisimulation_invariant.
Print Assumptions orbitSpectrum_concentration_stable.
Print Assumptions orbitSpectrum_concentration_other.

(* ## R5.3 — deferred-item registry.
   These R5.3 items are not formalized in this file; each rests on machinery beyond the persistent orbit
   theory developed above:
     R5.3.T5 AOI-Const — computability of AOI₁ from finite prefixes (a Π⁰₂ arithmetic-hierarchy metatheorem).
     R5.3.T6 AOI₁>CNF∞ — a strict-refinement witness over a concrete stream instance.
     R5.3.D10 AOI-Unif / T14 AOI-Ref / T15 AOI-Mast-21B — the AOI master theorem: minimality and completeness
       of the three-level OT/OS/OC hierarchy (a metatheorem over all bisimulation invariants).
     R5.3.D11 SC-∞ / T16 SC∞>SC1 / T17 SC-Hier / D12 SC-k / T18 AOI₂/AOI₃ — the SC-2/SC-3/SC-∞ scope-condition
       hierarchy and the AOI₂/AOI₃ stabilisation clauses (valuation/spectrum stabilisation).
     R5.3.T19 AOI-Stream / T20 AOI-ℕ / R5 ℕ-Worst — concrete instance verifications (stream / (ℕ,succ)). *)

(* ## R5.4 — NWF Horizon Partition.
   The convergent six-class stratification (R0.4/R2.2) dualized to ∞_M.  H_S* uses only asymptotic
   invariants (≈ and ≃∞ = PersistentEquivalence); H_O* = (CPD = 1) is exactly SC-1 (period-1 stable tail).
   H_I* (via sig_M* = (H_S*, CPD)) and Class-F* emptiness need full CPD (R3.5, deferred); the partition is
   proved over H_S*/H_O* concrete with H_I* abstracted by the property it supplies, H_I* => H_S*. *)

Section R5_4.
Context {Carrier : Type}.

(* R5.4.D1 H_S* : NWF structural co-horizon.  The ≃∞ is the bisimulation-quotient ω-limit equivalence
   (PersistentEquivalenceBisim, AOI form, R5.1) — the persistent theory compares ≈-classes visited
   infinitely often, not the discrete equality shadow of R2.3. *)
Definition nwfStructuralHorizon (S : ProjectionOperator) (x : Carrier) : Prop :=
  exists y, ~ po_bisimilar S y x /\ PersistentEquivalenceBisim S (po_projection S y) (po_projection S x).

(* R5.4.D3 H_O* : NWF depth co-horizon — CPD(x)=1, i.e. SC-1 (period-1 stable tail). *)
Definition nwfDepthHorizon (S : ProjectionOperator) (x : Carrier) : Prop := satisfiesSC1 S x.

(* R5.4.T1 (NWF-6P), exhaustiveness: A*-F* truth-combinations of H_O*, H_S*, H_I* subject to H_I* => H_S*
   cover the persistent aspect.  H_I* is abstracted by the property it supplies to the partition. *)
Theorem nwfSixClass_exhaustive (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator)
  (nwfInvariantHorizon : Carrier -> Prop)
  (hInvImpStruct : forall z, nwfInvariantHorizon z -> nwfStructuralHorizon S z) (x : Carrier) :
  (~ nwfDepthHorizon S x /\ ~ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon x) \/
  (~ nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon x) \/
  (~ nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ nwfInvariantHorizon x) \/
  (nwfDepthHorizon S x /\ ~ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon x) \/
  (nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon x) \/
  (nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ nwfInvariantHorizon x).
Proof.
  destruct (em (nwfDepthHorizon S x)) as [hO | hO].
  - destruct (em (nwfStructuralHorizon S x)) as [hS | hS].
    + destruct (em (nwfInvariantHorizon x)) as [hI | hI].
      * right; right; right; right; right. split; [exact hO | split; [exact hS | exact hI]].
      * right; right; right; right; left. split; [exact hO | split; [exact hS | exact hI]].
    + destruct (em (nwfInvariantHorizon x)) as [hI | hI].
      * exfalso. apply hS. apply hInvImpStruct. exact hI.
      * right; right; right; left. split; [exact hO | split; [exact hS | exact hI]].
  - destruct (em (nwfStructuralHorizon S x)) as [hS | hS].
    + destruct (em (nwfInvariantHorizon x)) as [hI | hI].
      * right; right; left. split; [exact hO | split; [exact hS | exact hI]].
      * right; left. split; [exact hO | split; [exact hS | exact hI]].
    + destruct (em (nwfInvariantHorizon x)) as [hI | hI].
      * exfalso. apply hS. apply hInvImpStruct. exact hI.
      * left. split; [exact hO | split; [exact hS | exact hI]].
Qed.

(* R5.4 (co-fixpoint): dual of IsFixpoint — x is bisimilar to its own one-step image. *)
Definition IsCoFixpoint (S : ProjectionOperator) (x : Carrier) : Prop :=
  po_bisimilar S (po_projection S x) x.

(* R5.4 (co-derivation-height d-star): the exact dual of IsOrbitDepth — least n reaching a co-fixpoint.
   Total on period-1 orbits, undefined on period >= 2 (as d_M is undefined on ∞_M): that asymmetry keeps
   Class C* occupied yet makes Class F* empty. *)
Definition IsCoDerivationHeight (S : ProjectionOperator) (x : Carrier) (n : nat) : Prop :=
  IsCoFixpoint S (iterate (po_projection S) n x) /\
  forall m, m < n -> ~ IsCoFixpoint S (iterate (po_projection S) m x).

(* R5.4.D2 (sig_M* equality): same structural co-horizon and same co-derivation-height d*. *)
Definition SameNwfSignature (S : ProjectionOperator) (x y : Carrier) : Prop :=
  (nwfStructuralHorizon S x <-> nwfStructuralHorizon S y) /\
  (forall n, IsCoDerivationHeight S x n <-> IsCoDerivationHeight S y n).

(* R5.4.D2 H_I* : NWF invariant co-horizon over the whole co-kernel {y : ρ_M(y) ≃∞ ρ_M(x)} (contains x). *)
Definition nwfInvariantHorizon (S : ProjectionOperator) (x : Carrier) : Prop :=
  nwfStructuralHorizon S x /\
  forall y, PersistentEquivalenceBisim S (po_projection S y) (po_projection S x) -> SameNwfSignature S x y.

(* a co-fixpoint's orbit is class-constant: every iterate is bisimilar to x. *)
Lemma coFixpoint_orbit_const : forall (S : ProjectionOperator)
  (hrefl : forall a, po_bisimilar S a a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier), IsCoFixpoint S x -> forall k, po_bisimilar S (iterate (po_projection S) k x) x.
Proof.
  intros S hrefl htrans x h k. induction k as [| j ih].
  - exact (hrefl x).
  - simpl. exact (htrans _ _ _ (po_equivariance S _ _ ih) h).
Qed.

(* for a co-fixpoint the AOI ω-limit is exactly its own class: C ∈ ω_≈(x) <-> x ≈ C. *)
Lemma coFixpoint_omegaLimit : forall (S : ProjectionOperator)
  (hrefl : forall a, po_bisimilar S a a)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier), IsCoFixpoint S x -> forall C,
  InOmegaLimitBisim S x C <-> po_bisimilar S x C.
Proof.
  intros S hrefl hsymm htrans x h C. split.
  - intros hlim. destruct (hlim 0) as [n [_ hb]].
    exact (htrans _ _ _ (hsymm _ _ (coFixpoint_orbit_const S hrefl htrans x h n)) hb).
  - intros hxC N. exists N. split; [ lia | ].
    exact (htrans _ _ _ (coFixpoint_orbit_const S hrefl htrans x h N) hxC).
Qed.

(* every orbit point is ≃∞ its origin: ρ_M^k(x) ≃∞ x. *)
Lemma persistentEquivalenceBisim_iterate : forall (S : ProjectionOperator) (x : Carrier) (k : nat),
  PersistentEquivalenceBisim S (iterate (po_projection S) k x) x.
Proof.
  intros S x k. induction k as [| j ih].
  - apply persistentEquivalenceBisim_refl.
  - intro C. exact (iff_trans (inOmegaLimitBisim_shift S (iterate (po_projection S) j x) C) (ih C)).
Qed.

(* R5.4.T1 (NWF-6P), F*-empty: Class F* (period-1 co-fixpoint with full co-horizon) is empty in every
   projection system — the co-fixpoint dual of classF_empty (R0.4). *)
Theorem classFstar_empty : forall (S : ProjectionOperator)
  (hrefl : forall a, po_bisimilar S a a)
  (hsymm : forall a b, po_bisimilar S a b -> po_bisimilar S b a)
  (htrans : forall a b c, po_bisimilar S a b -> po_bisimilar S b c -> po_bisimilar S a c)
  (x : Carrier),
  ~ (nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ nwfInvariantHorizon S x).
Proof.
  intros S hrefl hsymm htrans x [hO [_ hI]].
  destruct hO as [N0 hN0].
  assert (codh0 : forall z, IsCoFixpoint S z -> IsCoDerivationHeight S z 0).
  { intros z hz. split; [ exact hz | intros m hm; exfalso; lia ]. }
  assert (codh0' : forall z, IsCoDerivationHeight S z 0 -> IsCoFixpoint S z).
  { intros z hz. exact (proj1 hz). }
  assert (hpcofix : IsCoFixpoint S (iterate (po_projection S) N0 x)).
  { apply (hN0 (Datatypes.S N0)). lia. }
  assert (hpck : PersistentEquivalenceBisim S (po_projection S (iterate (po_projection S) N0 x)) (po_projection S x)).
  { apply (persistentEquivalenceBisim_trans S (po_projection S (iterate (po_projection S) N0 x)) x (po_projection S x)).
    - apply (persistentEquivalenceBisim_iterate S x (Datatypes.S N0)).
    - apply persistentEquivalenceBisim_symm. apply (persistentEquivalenceBisim_iterate S x 1). }
  destruct hI as [hSx hIu].
  assert (hxcofix : IsCoFixpoint S x).
  { apply codh0'. apply (proj2 ((proj2 (hIu (iterate (po_projection S) N0 x) hpck)) 0)).
    apply codh0. exact hpcofix. }
  destruct hSx as [w [hwx hwck]].
  assert (hwcofix : IsCoFixpoint S w).
  { apply codh0'. apply (proj1 ((proj2 (hIu w hwck)) 0)).
    apply codh0. exact hxcofix. }
  apply hwx.
  apply (proj1 (coFixpoint_omegaLimit S hrefl hsymm htrans w hwcofix x)).
  apply (proj1 (inOmegaLimitBisim_shift S w x)).
  apply (proj2 (hwck x)).
  apply (proj2 (inOmegaLimitBisim_shift S x x)).
  apply (proj2 (coFixpoint_omegaLimit S hrefl hsymm htrans x hxcofix x)).
  exact (hrefl x).
Qed.

(* R5.4.T1 (NWF-6P), concrete: the partition at the genuine H_I* (nwfInvariantHorizon), whose defining
   H_I* => H_S* discharges the abstract hypothesis. *)
Theorem nwfSixClass_exhaustive_concrete (em : forall P : Prop, P \/ ~ P) (S : ProjectionOperator) (x : Carrier) :
  (~ nwfDepthHorizon S x /\ ~ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon S x) \/
  (~ nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon S x) \/
  (~ nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ nwfInvariantHorizon S x) \/
  (nwfDepthHorizon S x /\ ~ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon S x) \/
  (nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ ~ nwfInvariantHorizon S x) \/
  (nwfDepthHorizon S x /\ nwfStructuralHorizon S x /\ nwfInvariantHorizon S x).
Proof.
  apply (nwfSixClass_exhaustive em S (nwfInvariantHorizon S) (fun z h => proj1 h) x).
Qed.

End R5_4.

Print Assumptions nwfSixClass_exhaustive.
Print Assumptions classFstar_empty.
Print Assumptions nwfSixClass_exhaustive_concrete.

(* ## R5.4 — status.
     R5.4.D2 H_I* — nwfInvariantHorizon: sig_M* = (H_S*, d-star) with d-star = IsCoDerivationHeight,
                    uniform over the co-kernel.  Concrete.
     R5.4.D4 A*-F* (concrete) — nwfSixClass_exhaustive_concrete: the partition at the genuine H_I*.
     R5.4.T1 NWF-6P, F*-empty — classFstar_empty: Class F* empty in every projection system (co-fixpoint
                    dual of classF_empty, R0.4).  Disjointness of A*-F* is immediate (distinct combos). *)

(* ## R5.5 — Aspect-Type Determinacy.
   A substrate's aspect type — WF (∞_M=∅), NWF (↓_M=∅), Mixed (both non-empty) — is a structural
   consequence of its projection operator: the three types are predicates of projection alone, so ATD-Det
   (T1) holds by construction.  The trichotomy (T5) is proved here.  Decidability on finite substrates
   (ATD-Dec T2), undecidability (ATD-Und T3, Rice), and non-internalisability (ATD-NI T4) are
   computability/meta-level theorems, deferred (registry below). *)

Section R5_5.
Context {Carrier : Type}.

(* R5.5.D1 (ATD): WF / NWF / Mixed aspect types. *)
Definition aspectTypeWF (projection : Carrier -> Carrier) : Prop := forall x, ~ IsPersistent projection x.
Definition aspectTypeNWF (projection : Carrier -> Carrier) : Prop := forall x, ~ ConvergentInSteps projection x.
Definition aspectTypeMixed (projection : Carrier -> Carrier) : Prop :=
  (exists x, ConvergentInSteps projection x) /\ (exists x, IsPersistent projection x).

(* R5.5.T5 (AspType-Tri), exhaustiveness: every substrate is WF, NWF, or Mixed. *)
Theorem aspectType_trichotomy_exhaustive (em : forall P : Prop, P \/ ~ P) (projection : Carrier -> Carrier) :
  aspectTypeWF projection \/ aspectTypeNWF projection \/ aspectTypeMixed projection.
Proof.
  destruct (em (exists x, IsPersistent projection x)) as [hP | hnP].
  - destruct (em (exists x, ConvergentInSteps projection x)) as [hC | hnC].
    + right; right. split; [exact hC | exact hP].
    + right; left. intros x hcx. apply hnC. exists x. exact hcx.
  - left. intros x hpx. apply hnP. exists x. exact hpx.
Qed.

(* R5.5.T5 (AspType-Tri), pairwise exclusivity (WF/NWF needs a non-empty witness). *)
Theorem aspectType_wf_not_nwf (projection : Carrier -> Carrier) (x0 : Carrier)
  (hWF : aspectTypeWF projection) (hNWF : aspectTypeNWF projection) : False.
Proof. apply (hWF x0). exact (hNWF x0). Qed.

Theorem aspectType_wf_not_mixed (projection : Carrier -> Carrier)
  (hWF : aspectTypeWF projection) (hMixed : aspectTypeMixed projection) : False.
Proof. destruct hMixed as [_ [x hpx]]. apply (hWF x). exact hpx. Qed.

Theorem aspectType_nwf_not_mixed (projection : Carrier -> Carrier)
  (hNWF : aspectTypeNWF projection) (hMixed : aspectTypeMixed projection) : False.
Proof. destruct hMixed as [[x hcx] _]. apply (hNWF x). exact hcx. Qed.

(* R5.5.T1 (ATD-Det): the aspect type is determined by the substrate — the predicates are functions of
   projection alone (no PA-* axiom), and on a non-empty substrate exactly one holds (total + single-valued). *)
Theorem aspectType_determined (em : forall P : Prop, P \/ ~ P) (projection : Carrier -> Carrier) (x0 : Carrier) :
  (aspectTypeWF projection \/ aspectTypeNWF projection \/ aspectTypeMixed projection)
  /\ ~ (aspectTypeWF projection /\ aspectTypeNWF projection)
  /\ ~ (aspectTypeWF projection /\ aspectTypeMixed projection)
  /\ ~ (aspectTypeNWF projection /\ aspectTypeMixed projection).
Proof.
  split; [ exact (aspectType_trichotomy_exhaustive em projection) | ].
  split; [ intros [hWF hNWF]; exact (aspectType_wf_not_nwf projection x0 hWF hNWF) | ].
  split; [ intros [hWF hMixed]; exact (aspectType_wf_not_mixed projection hWF hMixed) | ].
  intros [hNWF hMixed]; exact (aspectType_nwf_not_mixed projection hNWF hMixed).
Qed.

End R5_5.

Print Assumptions aspectType_trichotomy_exhaustive.
Print Assumptions aspectType_wf_not_nwf.
Print Assumptions aspectType_determined.

(* ## R5.5 — deferred-item registry.
     R5.5.T2 ATD-Dec — decidable on finite substrates (bounded orbit + pigeonhole); needs finiteness model.
     R5.5.T3 ATD-Und — undecidable in general (Rice): computability metatheorem.
     R5.5.T4 ATD-NI  — non-internalisability: meta-language schema over all substrates (and Enc, R3.6). *)

(* ## R5.6 — Instance Classification and Degeneracy.
   Mostly a meta-level classification instrument.  The one structural result: an injective projection
   operator collapses the structural horizon (H_S false everywhere), so the six-class partition degenerates
   to Classes A and D (the spec's canonical degeneracy example, D1/R2).  Class-Meta (T1) existence = R2.2
   six-class partition; its minimality/meta-level clause, ClassTable-Meta (C1), and remarks R1/R3/R4 are
   meta-level, deferred (registry below). *)

Section R5_6.
Context {Carrier : Type}.

(* R5.6.D1 (Dege-Inv) / R5.6.R2 (Deg-OK): degeneracy witness — an injective projection operator has H_S
   false everywhere (ker is a singleton), collapsing the partition to Classes A and D.  Permitted. *)
Theorem injective_imp_no_kernelHorizon (projection : Carrier -> Carrier)
  (hinj : IsInjective projection) (x : Carrier) : ~ KernelHorizon projection x.
Proof. intros [z [hz hzx]]. apply hzx. apply hinj. exact hz. Qed.

End R5_6.

Print Assumptions injective_imp_no_kernelHorizon.

(* ## R5.6 — deferred-item registry.
     R5.6.R1 Class-Inst       — five-class canonical instantiations (= R2.2 occupancy classA..E_inhabited).
     R5.6.D1 Dege-Inv (full)  — per-invariant degeneracy profile is a meta-level instrument; the structural-
                                horizon case is injective_imp_no_kernelHorizon.
     R5.6.T1 Class-Meta       — every instance has a (possibly degenerate) partition: existence = R2.2
                                stratification; minimality + meta-level clauses rest on ATD-NI (R5.5.T4).
     R5.6.C1 ClassTable-Meta; R3 Emp-Status; R4 Class-Ref — meta-level classification-table / refinement. *)

(* ════════════════════════════ R6 — The CRPT Tower ════════════════════════════ *)

(* ## R6.1 — Abstraction as Epimorphism / Collapse.
   CRPT's abstraction-concretisation duality is a Galois insertion α_M ⊣ γ_M with α_M(x)=CFix(ρ_M)(x)
   (= ReachesFixpoint), γ_M = inclusion.  GC (T1) is RP=Abs (R1.8.T4) in α/γ notation; the kernel of the
   collapse map is exactly ≃_M (Ker-Fib T2).  Reuses R1.8/R1.10/R1.12.  The quotient set Q_M / π_M
   (D2/D3/L1), the Collapse(M) instance (T3/D4/T4/R3/C4), and the persistent α∞ ⊣ γ∞ (D5/T5/R4) are
   deferred (registry below). *)

Section R6_1.
Context {Carrier : Type}.

(* R6.1.T1 (GC): Galois connection biconditional — for a fixpoint f, CFix(x)=f iff x ≤_ρ f. *)
Theorem galoisConnection (projection : Carrier -> Carrier) (x f : Carrier) (hf : IsFixpoint projection f) :
  ReachesFixpoint projection x f <-> ReachableVia projection x f.
Proof. split. - intros [_ h]. exact h. - intro h. split; [exact hf | exact h]. Qed.

(* R6.1.C1 (GC1): retraction — a fixpoint abstracts to itself (CFix(f)=f). *)
Theorem abstraction_retraction (projection : Carrier -> Carrier) (f : Carrier) (hf : IsFixpoint projection f) :
  ReachesFixpoint projection f f.
Proof. split; [exact hf | exists 0; reflexivity]. Qed.

(* R6.1.C2 (GC2): round-trip — x is observationally equivalent to its canonical form. *)
Theorem abstraction_roundtrip (projection : Carrier -> Carrier) (x f : Carrier)
  (h : ReachesFixpoint projection x f) : ObservableEquivalence projection x f.
Proof. exists f. split; [exact h | apply abstraction_retraction; exact (proj1 h)]. Qed.

(* R6.1.T2 (Ker-Fib) / R6.1.C3 (GC3): the kernel of the abstraction map is ≃_M — for x,y reaching f,g,
   x ≃_M y iff f = g. *)
Theorem kernel_is_observableEquivalence (projection : Carrier -> Carrier) (x y f g : Carrier)
  (hx : ReachesFixpoint projection x f) (hy : ReachesFixpoint projection y g) :
  ObservableEquivalence projection x y <-> f = g.
Proof.
  split.
  - intros [h [hxh hyh]].
    rewrite (reaches_unique projection x f h hx hxh).
    rewrite (reaches_unique projection y g h hy hyh). reflexivity.
  - intro e. exists f. split; [exact hx | rewrite e; exact hy].
Qed.

End R6_1.

Print Assumptions galoisConnection.
Print Assumptions kernel_is_observableEquivalence.

(* ## R6.1 — deferred-item registry.
     R6.1.D1 GI / R1 GC-vs-R1.8 — the adjoint pair (= the lemmas above in structure form).
     R6.1.D2 Quot-Proj / D3 Ab-Quot / L1 π-Sur — quotient set Q_M = ↓_M/≃_M and surjection π_M (need a
                                 quotient type).
     R6.1.T3 Abs-Coll / R2 2-Frame / D4 Collapse-Def / T4 Collapse-Instance / R3 Collapse-DegHor / C4
          Collapse-Hom          — the Collapse(M) instance on Q_M and π_M as an instance homomorphism.
     R6.1.D5 GI∞ / T5 GC∞ / R4 Graded-Abs — persistent Galois insertion α∞ ⊣ γ∞ (∞_M quotient by ≃∞). *)

End CRPT.
