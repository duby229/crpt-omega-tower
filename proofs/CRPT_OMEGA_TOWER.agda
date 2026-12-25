{-# OPTIONS --safe #-}
------------------------------------------------------------------------------
-- CRPT ω-Tower — Agda formalization  (monolithic)
------------------------------------------------------------------------------
-- SOURCE OF TRUTH:  ../CRPT_OMEGA_TOWER_  (the specification, v1.0.0-rc9).
-- CONVENTIONS REFERENCE:  ../CRPT_RUST  (the engine).  Organized by the spec's
-- eight genuine ranks (R0–R6, Rω); every item cites its R-label.  Definitions
-- become data/record/def; theorems become functions inhabiting the proposition
-- (Curry–Howard) WITH ACTUAL PROOFS.
--
-- RIGOR CONTRACT:  `--safe` (above) rejects postulates, holes, and unsafe
-- pragmas — a successful check IS the no-axiom certificate.  No `postulate`,
-- no `{-# TERMINATING #-}`.  Self-contained: only Agda.Builtin (part of Agda).
--
-- Compile:  `agda CRPT_OMEGA_TOWER.agda`   (Agda 2.6.4.3).
--
-- Build status:  R0.1 complete and proven.  Higher ranks appended rank by rank.
------------------------------------------------------------------------------

module CRPT_OMEGA_TOWER where

open import Agda.Primitive using (Level; lzero; lsuc; _⊔_; Setω)
open import Agda.Builtin.Equality using (_≡_; refl)
open import Agda.Builtin.Nat using (Nat; zero; suc; _+_; _*_)
open import Agda.Builtin.Sigma using (Σ; _,_; fst; snd)
open import Agda.Builtin.List using (List; []; _∷_)

-- ── self-contained logic / equality combinators (level-polymorphic) ──
data ⊥ : Set where

infix 3 ¬_
¬_ : ∀ {a} → Set a → Set a
¬ A = A → ⊥

infixr 2 _×_
_×_ : ∀ {a b} → Set a → Set b → Set (a ⊔ b)
A × B = Σ A (λ _ → B)

infixr 1 _⊎_
data _⊎_ {a b : Level} (A : Set a) (B : Set b) : Set (a ⊔ b) where
  inl : A → A ⊎ B
  inr : B → A ⊎ B

sym : ∀ {a} {A : Set a} {x y : A} → x ≡ y → y ≡ x
sym refl = refl

trans : ∀ {a} {A : Set a} {x y z : A} → x ≡ y → y ≡ z → x ≡ z
trans refl q = q

cong : ∀ {a b} {A : Set a} {B : Set b} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
cong f refl = refl

subst : ∀ {a b} {A : Set a} (P : A → Set b) {x y : A} → x ≡ y → P x → P y
subst P refl p = p

⊥-elim : ∀ {a} {A : Set a} → ⊥ → A
⊥-elim ()

infixr 0 _↔_
_↔_ : ∀ {a b} → Set a → Set b → Set (a ⊔ b)
A ↔ B = (A → B) × (B → A)

infix 4 _≤_
data _≤_ : Nat → Nat → Set where
  z≤n : {n : Nat} → zero ≤ n
  s≤s : {m n : Nat} → m ≤ n → suc m ≤ suc n

infix 4 _<_
_<_ : Nat → Nat → Set
m < n = suc m ≤ n

<-trichotomy : (n m : Nat) → (n < m) ⊎ ((n ≡ m) ⊎ (m < n))
<-trichotomy zero    zero    = inr (inl refl)
<-trichotomy zero    (suc m) = inl (s≤s z≤n)
<-trichotomy (suc n) zero    = inr (inr (s≤s z≤n))
<-trichotomy (suc n) (suc m) with <-trichotomy n m
... | inl n<m       = inl (s≤s n<m)
... | inr (inl n≡m) = inr (inl (cong suc n≡m))
... | inr (inr m<n) = inr (inr (s≤s m<n))

-- ════════ PRELIMINARIES — generic finite combinatorics (used by SC4-EP/R2.3, OC/R5, decidability) ════════
module Pigeon where
  pred : Nat → Nat
  pred zero    = zero
  pred (suc n) = n

  ≤-unsuc : {m n : Nat} → suc m ≤ suc n → m ≤ n
  ≤-unsuc (s≤s h) = h

  ≤-trans : {a b c : Nat} → a ≤ b → b ≤ c → a ≤ c
  ≤-trans z≤n       _         = z≤n
  ≤-trans (s≤s ab) (s≤s bc) = s≤s (≤-trans ab bc)

  ≤-refl : (n : Nat) → n ≤ n
  ≤-refl zero    = z≤n
  ≤-refl (suc n) = s≤s (≤-refl n)

  n≤sucn : (n : Nat) → n ≤ suc n
  n≤sucn zero    = z≤n
  n≤sucn (suc n) = s≤s (n≤sucn n)

  ≤0→≡0 : {n : Nat} → n ≤ zero → n ≡ zero
  ≤0→≡0 {zero}  _  = refl
  ≤0→≡0 {suc n} ()

  pred-≤ : {v N : Nat} → v ≤ suc N → pred v ≤ N
  pred-≤ {zero}  _ = z≤n
  pred-≤ {suc v} h = ≤-unsuc h

  <→≤pred : {t w : Nat} → t < w → t ≤ pred w
  <→≤pred {t} {zero}  ()
  <→≤pred {t} {suc w} h = ≤-unsuc h

  n≮n : (n : Nat) → ¬ (n < n)
  n≮n zero    ()
  n≮n (suc n) (s≤s h) = n≮n n h

  pos-from-< : {a b : Nat} → a < b → suc zero ≤ b
  pos-from-< h = ≤-trans (s≤s z≤n) h

  suc-pred : {b : Nat} → suc zero ≤ b → suc (pred b) ≡ b
  suc-pred {zero}  ()
  suc-pred {suc b} _ = refl

  -- collapse a value: keep it if below the threshold t, else drop by one (closes the gap at t)
  collapseAt : Nat → Nat → Nat
  collapseAt t v with <-trichotomy v t
  ... | inl _ = v
  ... | inr _ = pred v

  collapseAt-≤ : (t v N : Nat) → v ≤ suc N → ¬ (v ≡ t) → t ≤ suc N → collapseAt t v ≤ N
  collapseAt-≤ t v N hv hne ht with <-trichotomy v t
  ... | inl v<t       = ≤-unsuc (≤-trans v<t ht)
  ... | inr (inl v≡t) = ⊥-elim (hne v≡t)
  ... | inr (inr t<v) = pred-≤ hv

  collapseAt-inj : (t v w : Nat) → ¬ (v ≡ t) → ¬ (w ≡ t) → collapseAt t v ≡ collapseAt t w → v ≡ w
  collapseAt-inj t v w hnev hnew heq with <-trichotomy v t | <-trichotomy w t
  ... | inl v<t       | inl w<t       = heq
  ... | inl v<t       | inr (inl w≡t) = ⊥-elim (hnew w≡t)
  ... | inl v<t       | inr (inr t<w) = ⊥-elim (n≮n v (subst (λ z → v < z) (sym heq) (≤-trans v<t (<→≤pred t<w))))
  ... | inr (inl v≡t) | _             = ⊥-elim (hnev v≡t)
  ... | inr (inr t<v) | inl w<t       = ⊥-elim (n≮n w (subst (λ z → w < z) heq (≤-trans w<t (<→≤pred t<v))))
  ... | inr (inr t<v) | inr (inl w≡t) = ⊥-elim (hnew w≡t)
  ... | inr (inr t<v) | inr (inr t<w) =
        trans (sym (suc-pred (pos-from-< t<v))) (trans (cong suc heq) (suc-pred (pos-from-< t<w)))

  -- Finite pigeonhole: g mapping {0..N+1} into {0..N} has a collision a<b≤N+1 with g a ≡ g b.
  pigeonhole : (em : (P : Set) → P ⊎ ¬ P) (N : Nat) (g : Nat → Nat)
    → ((i : Nat) → i ≤ suc N → g i ≤ N)
    → Σ Nat (λ a → Σ Nat (λ b → (a < b) × ((b ≤ suc N) × (g a ≡ g b))))
  pigeonhole em zero g hb =
    0 , (1 , (s≤s z≤n , (s≤s z≤n , trans (≤0→≡0 (hb 0 z≤n)) (sym (≤0→≡0 (hb 1 (s≤s z≤n)))))))
  pigeonhole em (suc N) g hb with em (Σ Nat (λ j → (j ≤ suc N) × (g j ≡ g (suc (suc N)))))
  ... | inl (j , (hj , hgj)) = j , (suc (suc N) , (s≤s hj , (≤-refl (suc (suc N)) , hgj)))
  ... | inr hno = recur (pigeonhole em N g' hb')
    where
      t : Nat
      t = g (suc (suc N))
      g' : Nat → Nat
      g' i = collapseAt t (g i)
      ht≤ : t ≤ suc N
      ht≤ = hb (suc (suc N)) (≤-refl (suc (suc N)))
      hb' : (i : Nat) → i ≤ suc N → g' i ≤ N
      hb' i hi = collapseAt-≤ t (g i) N (hb i (≤-trans hi (n≤sucn (suc N)))) (λ e → hno (i , (hi , e))) ht≤
      recur : Σ Nat (λ a → Σ Nat (λ b → (a < b) × ((b ≤ suc N) × (g' a ≡ g' b))))
            → Σ Nat (λ a → Σ Nat (λ b → (a < b) × ((b ≤ suc (suc N)) × (g a ≡ g b))))
      recur (a , (b , (hab , (hbN , hg')))) =
        a , (b , (hab , (≤-trans hbN (n≤sucn (suc N)) ,
          collapseAt-inj t (g a) (g b)
            (λ e → hno (a , (≤-trans (≤-unsuc (≤-trans hab hbN)) (n≤sucn N) , e)))
            (λ e → hno (b , (hbN , e)))
            hg')))

-- Well-ordering principle (classical): every non-empty predicate on Nat has a least witness.  Used for
-- minima of non-decidable predicates — e.g. the minimal eventual period (CPD, R3.5).
natWellOrder : (em : (Q : Set) → Q ⊎ ¬ Q) (P : Nat → Set)
  → Σ Nat (λ n → P n) → Σ Nat (λ m → P m × ((k : Nat) → k < m → ¬ P k))
natWellOrder em P (n0 , hn0) = H n0 n0 (Pigeon.≤-refl n0) hn0
  where
    H : (b n : Nat) → n ≤ b → P n → Σ Nat (λ m → P m × ((k : Nat) → k < m → ¬ P k))
    H zero    n hnb hn = (n , (hn , λ k hk hpk → Pigeon.n≮n k (Pigeon.≤-trans hk (Pigeon.≤-trans hnb z≤n))))
    H (suc b) n hnb hn with em (Σ Nat (λ k → (k ≤ b) × P k))
    ... | inl (k , (hkb , hk)) = H b k hkb hk
    ... | inr hnk = (n , (hn , λ k hk hpk → hnk (k , (Pigeon.≤-unsuc (Pigeon.≤-trans hk hnb) , hpk))))

-- a least witness m bounds every witness q from below.
min-le : {P : Nat → Set} {m : Nat} → ((k : Nat) → k < m → ¬ P k) → (q : Nat) → P q → m ≤ q
min-le {P} {m} hmin q hq with <-trichotomy q m
... | inl q<m       = ⊥-elim (hmin q q<m hq)
... | inr (inl q≡m) = subst (λ z → m ≤ z) (sym q≡m) (Pigeon.≤-refl m)
... | inr (inr m<q) = Pigeon.≤-trans (Pigeon.n≤sucn m) m<q

-- ════════ RANK R0 — THE UNIVERSAL PROJECTION FRAMEWORK ════════

-- ── R0.1 — Projection Systems and Fibers ──
-- The universal layer: the one operation (`Min-Interp`, R1.1.R5) every rank
-- instantiates.  Developed on a carrier `Carrier` with projection `projection`.
module R0-1 {Carrier : Set} where

  -- R0.1.D1 (ProjectionSystem): iterated projection π^n.
  iterate : (Carrier → Carrier) → Nat → Carrier → Carrier
  iterate projection zero    x = x
  iterate projection (suc n) x = projection (iterate projection n x)

  -- R0.1.D1: x ∈ Fix(π)  ⟺  π(x) = x.
  IsFixpoint : (Carrier → Carrier) → Carrier → Set
  IsFixpoint projection x = projection x ≡ x

  -- a fixpoint absorbs all further iteration.
  iterate-fixpoint : (projection : Carrier → Carrier) (x : Carrier) → IsFixpoint projection x → (n : Nat) → iterate projection n x ≡ x
  iterate-fixpoint projection x h zero    = refl
  iterate-fixpoint projection x h (suc n) = trans (cong projection (iterate-fixpoint projection x h n)) h

  -- self-contained nat arithmetic.
  add-0-r : (n : Nat) → n + 0 ≡ n
  add-0-r zero    = refl
  add-0-r (suc n) = cong suc (add-0-r n)

  add-suc-r : (n m : Nat) → n + suc m ≡ suc (n + m)
  add-suc-r zero    m = refl
  add-suc-r (suc n) m = cong suc (add-suc-r n m)

  -- additive laws of iteration (both associations).
  iterate-add-l : (projection : Carrier → Carrier) (n m : Nat) (x : Carrier)
             → iterate projection (n + m) x ≡ iterate projection m (iterate projection n x)
  iterate-add-l projection n zero    x rewrite add-0-r n     = refl
  iterate-add-l projection n (suc m) x rewrite add-suc-r n m = cong projection (iterate-add-l projection n m x)

  iterate-add-r : (projection : Carrier → Carrier) (n m : Nat) (x : Carrier)
             → iterate projection (n + m) x ≡ iterate projection n (iterate projection m x)
  iterate-add-r projection zero    m x = refl
  iterate-add-r projection (suc n) m x = cong projection (iterate-add-r projection n m x)

  -- R0.1.D1 (CNF_π): the orbit of x reaches the fixpoint f  (CNF_π(x) = f).
  -- A relation, because CNF_π exists only on IsConvergent(π) (R0.2).
  ReachesFixpoint : (Carrier → Carrier) → Carrier → Carrier → Set
  ReachesFixpoint projection x f = IsFixpoint projection f × Σ Nat (λ n → iterate projection n x ≡ f)

  -- R0.2 (IsConvergent), anticipated.
  IsConvergent : (Carrier → Carrier) → Carrier → Set
  IsConvergent projection x = Σ Carrier (λ f → ReachesFixpoint projection x f)

  -- CNF_π is single-valued (π deterministic).
  reaches-unique : (projection : Carrier → Carrier) (x f g : Carrier)
                 → ReachesFixpoint projection x f → ReachesFixpoint projection x g → f ≡ g
  reaches-unique projection x f g (hff , (n , hn)) (hgg , (m , hm)) =
    trans (sym (trans (iterate-add-l projection n m x)
                      (trans (cong (iterate projection m) hn) (iterate-fixpoint projection f hff m))))
          (trans (iterate-add-r projection n m x)
                 (trans (cong (iterate projection n) hm) (iterate-fixpoint projection g hgg n)))

  -- R0.1.D2 (≃_π): observable equivalence — both orbits reach a common fixpoint.
  ObservableEquivalence : (Carrier → Carrier) → Carrier → Carrier → Set
  ObservableEquivalence projection x y = Σ Carrier (λ f → ReachesFixpoint projection x f × ReachesFixpoint projection y f)

  -- R0.1.D2 (L_π): fiber membership  z ∈ L_π(x)  ⟺  CNF_π(z) = CNF_π(x).
  InFiber : (Carrier → Carrier) → Carrier → Carrier → Set
  InFiber projection x z = ObservableEquivalence projection z x

  observableEquivalence-symm : (projection : Carrier → Carrier) (x y : Carrier) → ObservableEquivalence projection x y → ObservableEquivalence projection y x
  observableEquivalence-symm projection x y (f , (hx , hy)) = (f , (hy , hx))

  observableEquivalence-trans : (projection : Carrier → Carrier) (x y z : Carrier)
              → ObservableEquivalence projection x y → ObservableEquivalence projection y z → ObservableEquivalence projection x z
  observableEquivalence-trans projection x y z (f , (hxf , hyf)) (g , (hyg , hzg)) =
    (f , (hxf , subst (λ w → ReachesFixpoint projection z w) (sym (reaches-unique projection y f g hyf hyg)) hzg))

  -- R0.1.D2 (≃_π): ≃_π is reflexive *exactly on IsConvergent(π)* — the kernel of the partial
  -- map CNF_π, hence a partial equivalence relation on 𝒰, an equivalence on IsConvergent(π).
  observableEquivalence-refl-of-convergent : (projection : Carrier → Carrier) (x : Carrier) → IsConvergent projection x → ObservableEquivalence projection x x
  observableEquivalence-refl-of-convergent projection x (f , hf) = (f , (hf , hf))

  -- R0.1.D3 (Obs_π): invariant I is π-observable at x — constant on L_π(x).
  Observable : {S : Set} (projection : Carrier → Carrier) (I : Carrier → S) (x : Carrier) → Set
  Observable projection I x = (z : Carrier) → InFiber projection x z → I z ≡ I x

  -- R0.1.T1(a) (Fiber-Compl), on IsConvergent(π) (where CNF_π, hence the fiber, is defined; two directions).
  fiber-completeness-a-fwd : (projection : Carrier → Carrier) (x : Carrier)
                    → ((z : Carrier) → InFiber projection x z → z ≡ x)
                    → {S : Set} (I : Carrier → S) → Observable projection I x
  fiber-completeness-a-fwd projection x htriv I z hz = cong I (htriv z hz)

  fiber-completeness-a-bwd : (projection : Carrier → Carrier) (x : Carrier)
                    → ({S : Set} (I : Carrier → S) → Observable projection I x)
                    → (z : Carrier) → InFiber projection x z → z ≡ x
  fiber-completeness-a-bwd projection x hall z hz = hall (λ w → w) z hz

  -- R0.1.T1(b) (Fiber-Compl): nontrivial fiber ⟺ some invariant unobservable.
  -- Forward witness = the spec's P_z(w) := (z ≡ w) : Set.
  fiber-completeness-b-fwd : (projection : Carrier → Carrier) (x : Carrier)
                    → Σ Carrier (λ z → InFiber projection x z × ¬ (z ≡ x))
                    → Σ (Set) (λ S → Σ (Carrier → S) (λ I →
                        Σ Carrier (λ z → InFiber projection x z × ¬ (I z ≡ I x))))
  fiber-completeness-b-fwd projection x (z , (hz , hzx)) =
    ( Carrier , ((λ w → w) , (z , (hz , hzx))) )
  -- (identity invariant: (λ w → w) z ≡ (λ w → w) x  reduces to  z ≡ x,
  --  whose negation is exactly hzx — the cleanest unobservability witness.)

  fiber-completeness-b-bwd : (projection : Carrier → Carrier) (x : Carrier)
                    → Σ (Set) (λ S → Σ (Carrier → S) (λ I →
                        Σ Carrier (λ z → InFiber projection x z × ¬ (I z ≡ I x))))
                    → Σ Carrier (λ z → InFiber projection x z × ¬ (z ≡ x))
  fiber-completeness-b-bwd projection x (S , (I , (z , (hz , hIzx)))) =
    (z , (hz , (λ h → hIzx (cong I h))))

  -- R0.1.T1(c) (Fiber-Compl): π-observability ⟺ constancy on the fiber (def.).
  fiber-completeness-c : {S : Set} (projection : Carrier → Carrier) (I : Carrier → S) (x : Carrier)
                → (Observable projection I x → ((z : Carrier) → InFiber projection x z → I z ≡ I x))
                  × (((z : Carrier) → InFiber projection x z → I z ≡ I x) → Observable projection I x)
  fiber-completeness-c projection I x = ((λ h → h) , (λ h → h))

  -- R0.1.T4 (Global-Quot-Fact): global observability on Conv(π) is equivalent
  -- to factorization through canonical-form representatives.
  global-quotient-factorization-fwd : {S : Set} (projection : Carrier → Carrier) (I : Carrier → S)
      → ((x : Carrier) → IsConvergent projection x → Observable projection I x)
      → Σ (Carrier → S) (λ g → (x f : Carrier) → ReachesFixpoint projection x f → I x ≡ g f)
  global-quotient-factorization-fwd projection I hall =
    I , λ x f hxf → sym (hall x (f , hxf) f (f , ((fst hxf , (zero , refl)) , hxf)))

  global-quotient-factorization-bwd : {S : Set} (projection : Carrier → Carrier) (I : Carrier → S)
      → Σ (Carrier → S) (λ g → (x f : Carrier) → ReachesFixpoint projection x f → I x ≡ g f)
      → (x : Carrier) → IsConvergent projection x → Observable projection I x
  global-quotient-factorization-bwd projection I (g , hfactor) x (f , hxf) z (g′ , (hzf , hxf′)) =
    trans (hfactor z g′ hzf) (sym (hfactor x g′ hxf′))

  -- R0.1.T2 (Reify-Mono): fibers monotone under refinement.
  reify-monotone : (pi1 pi2 : Carrier → Carrier)
             → ((a b : Carrier) → ObservableEquivalence pi1 a b → ObservableEquivalence pi2 a b)
             → (x z : Carrier) → InFiber pi1 x z → InFiber pi2 x z
  reify-monotone pi1 pi2 hfiner x z hz = hfiner z x hz

  -- ════════ R0.2 — Universal Orbit Fate Classification ════════
  -- Disjointness + π-closure of IsConvergent are constructive; *exhaustiveness is
  -- classical* (spec: "follows from excluded middle"), so it takes EM as an
  -- explicit argument — faithful to "follows from EM" and --safe-clean.

  -- R0.2.D1 (IsConvergent): convergent — ∃ n, π^n(x) ∈ Fix(π).
  ConvergentInSteps : (Carrier → Carrier) → Carrier → Set
  ConvergentInSteps projection x = Σ Nat (λ n → IsFixpoint projection (iterate projection n x))

  -- R0.2.D1 (IsPersistent): persistent — IsPersistent(π) := 𝒰 \ IsConvergent(π).
  IsPersistent : (Carrier → Carrier) → Carrier → Set
  IsPersistent projection x = ¬ ConvergentInSteps projection x

  -- the fate form agrees with the R0.1 reaches-a-fixpoint form IsConvergent.
  convN→conv : (projection : Carrier → Carrier) (x : Carrier) → ConvergentInSteps projection x → IsConvergent projection x
  convN→conv projection x (n , hn) = (iterate projection n x , (hn , (n , refl)))
  conv→convN : (projection : Carrier → Carrier) (x : Carrier) → IsConvergent projection x → ConvergentInSteps projection x
  conv→convN projection x (f , (hf , (n , hn))) = (n , subst (λ w → IsFixpoint projection w) (sym hn) hf)

  -- π^k(π x) = π(π^k x) — projection commutes with iteration (shift).
  iterate-shift : (projection : Carrier → Carrier) (k : Nat) (x : Carrier)
             → iterate projection k (projection x) ≡ projection (iterate projection k x)
  iterate-shift projection zero    x = refl
  iterate-shift projection (suc j) x = cong projection (iterate-shift projection j x)

  -- R0.2.L1 (Conv-Closed): IsConvergent(π) is closed under π.
  convergent-closed : (projection : Carrier → Carrier) (x : Carrier) → ConvergentInSteps projection x → ConvergentInSteps projection (projection x)
  convergent-closed projection x (n , hn) = (n , trans (cong projection hA) (trans hn (sym hA)))
    where
      hA : iterate projection n (projection x) ≡ iterate projection n x
      hA = trans (iterate-shift projection n x) hn

  -- R0.2.T1 (Aspect-Dich): disjointness (constructive).
  aspect-dichotomy-disjoint : (projection : Carrier → Carrier) (x : Carrier) → ¬ (ConvergentInSteps projection x × IsPersistent projection x)
  aspect-dichotomy-disjoint projection x (hc , hp) = hp hc

  -- R0.2.T1 (Aspect-Dich): exhaustiveness (classical; EM explicit).
  aspect-dichotomy-exhaustive : ((P : Set) → P ⊎ ¬ P)
                         → (projection : Carrier → Carrier) (x : Carrier) → ConvergentInSteps projection x ⊎ IsPersistent projection x
  aspect-dichotomy-exhaustive em projection x = em (ConvergentInSteps projection x)

  -- R0.2.T2 (Ax-Cov-U): metatheorem; formalizable kernel = the exhaustive
  -- dichotomy + convergent-closed (π never crosses IsConvergent→IsPersistent; interface needs →_σ).
  axiom-coverage-kernel : ((P : Set) → P ⊎ ¬ P)
                → (projection : Carrier → Carrier) (x : Carrier) → ConvergentInSteps projection x ⊎ IsPersistent projection x
  axiom-coverage-kernel em projection x = em (ConvergentInSteps projection x)

  -- R0.2.R1 (Asp-PreAx, Remark): the dichotomy is pre-axiomatic (proofs use no
  -- projection-system axiom, only EM).  R0.2.T3 (CRPT-Aspects): the π:=ρ_M instance theorem
  -- (IsConvergent = ↓_M, IsPersistent = ∞_M), discharged by instantiation of the universal R0.2 predicates at ρ_M (R1).

  -- ════════ R0.3 — Universal Horizon Predicates ════════
  -- H_I is evaluated over the one-step kernel ker_π (not the CNF-fiber, where it would
  -- be degenerate); H_S is orbit-INVARIANT (structuralHorizon-orbit-invariant), only H_I is not.

  -- R0.3.D1 (H_S^π): structural ramification |L_π(x)| > 1.
  StructuralHorizon : (Carrier → Carrier) → Carrier → Set
  StructuralHorizon projection x = Σ Carrier (λ z → InFiber projection x z × ¬ (z ≡ x))

  -- R0.3.D1 (d_π, relational): least k with π^k(x) ∈ Fix(π).
  IsOrbitDepth : (Carrier → Carrier) → Carrier → Nat → Set
  IsOrbitDepth projection x n = IsFixpoint projection (iterate projection n x) × ((m : Nat) → m < n → ¬ IsFixpoint projection (iterate projection m x))

  orbitDepth-unique : (projection : Carrier → Carrier) (x : Carrier) (n m : Nat)
               → IsOrbitDepth projection x n → IsOrbitDepth projection x m → n ≡ m
  orbitDepth-unique projection x n m (hnf , hnl) (hmf , hml) with <-trichotomy n m
  ... | inl n<m       = ⊥-elim (hml n n<m hnf)
  ... | inr (inl n≡m) = n≡m
  ... | inr (inr m<n) = ⊥-elim (hnl m m<n hmf)

  -- R0.3.D1 (H_O^π): depth-boundary horizon d_π(x)=1 (the boundary layer ∂Conv(π)); the third
  -- independent horizon (orbit-depth), distinct from the ramification dimensions H_S^π/H_I^π.
  DepthHorizon : (Carrier → Carrier) → Carrier → Set
  DepthHorizon projection x = IsOrbitDepth projection x 1

  -- R0.3.D1 (ker_π): one-step kernel.
  InKernel : (Carrier → Carrier) → Carrier → Carrier → Set
  InKernel projection x z = projection z ≡ projection x

  -- R0.3.D1 (H_K^π): the kernel (one-step) structural horizon |ker_π(x)| > 1 — π is non-injective
  -- at π(x) (x has a one-step branch-sibling).  The branch-locus ramification, distinct from the
  -- canonical-fiber StructuralHorizon (H_S^π, total collapse): H_K^π refines H_S^π
  -- (kernelHorizon-imp-structuralHorizon), strictly (Pt3), and is orbit-non-invariant (Pt3).  The
  -- locus the invariant horizon, the orbit signature, and the six-class are built over, and the
  -- universal form of the CRPT instance H_S (R2.1.D1, |ρ_M⁻¹(ρ_M(x))| > 1).
  KernelHorizon : (Carrier → Carrier) → Carrier → Set
  KernelHorizon projection x = Σ Carrier (λ z → InKernel projection x z × ¬ (z ≡ x))

  -- sig_π(x) := (H_K^π(x), d_π(x)) comparison used by InvariantHorizon and the six-class.
  SameStructuralSignature : (Carrier → Carrier) → Carrier → Carrier → Set
  SameStructuralSignature projection x z = (KernelHorizon projection x ↔ KernelHorizon projection z) × ((n : Nat) → IsOrbitDepth projection x n ↔ IsOrbitDepth projection z n)

  -- R0.3.D1 (H_I^π): H_K^π(x) and every kernel-sibling shares x's structural signature —
  -- precondition and quantifier locus agree (one-step kernel), specializing to CRPT H_I (R2.1.D2).
  InvariantHorizon : (Carrier → Carrier) → Carrier → Set
  InvariantHorizon projection x = KernelHorizon projection x × ((z : Carrier) → InKernel projection x z → SameStructuralSignature projection z x)

  -- R0.3.T1(a) (Horiz-Ind): H_S^π(x) ⟺ some invariant π-unobservable at x.
  horizon-indicatopo-a-fwd : (projection : Carrier → Carrier) (x : Carrier) → StructuralHorizon projection x
                  → Σ Set (λ S → Σ (Carrier → S) (λ I → Σ Carrier (λ z → InFiber projection x z × ¬ (I z ≡ I x))))
  horizon-indicatopo-a-fwd = fiber-completeness-b-fwd
  horizon-indicatopo-a-bwd : (projection : Carrier → Carrier) (x : Carrier)
                  → Σ Set (λ S → Σ (Carrier → S) (λ I → Σ Carrier (λ z → InFiber projection x z × ¬ (I z ≡ I x))))
                  → StructuralHorizon projection x
  horizon-indicatopo-a-bwd = fiber-completeness-b-bwd

  -- an orbit and its one-step tail reach the same fixpoints.
  reachesFixpoint→ : (projection : Carrier → Carrier) (x f : Carrier) → ReachesFixpoint projection x f → ReachesFixpoint projection (projection x) f
  reachesFixpoint→ projection x f (hf , (zero  , hn)) = (hf , (zero , trans (cong projection hn) hf))
  reachesFixpoint→ projection x f (hf , (suc k , hn)) = (hf , (k , trans (iterate-shift projection k x) hn))
  reachesFixpoint← : (projection : Carrier → Carrier) (x f : Carrier) → ReachesFixpoint projection (projection x) f → ReachesFixpoint projection x f
  reachesFixpoint← projection x f (hf , (m , hm)) = (hf , (suc m , trans (sym (iterate-shift projection m x)) hm))

  -- the canonical fiber is constant along an orbit.
  observableEquivalence-projection→ : (projection : Carrier → Carrier) (z x : Carrier) → ObservableEquivalence projection z x → ObservableEquivalence projection z (projection x)
  observableEquivalence-projection→ projection z x (f , (hz , hx)) = (f , (hz , reachesFixpoint→ projection x f hx))
  observableEquivalence-projection← : (projection : Carrier → Carrier) (z x : Carrier) → ObservableEquivalence projection z (projection x) → ObservableEquivalence projection z x
  observableEquivalence-projection← projection z x (f , (hz , hx)) = (f , (hz , reachesFixpoint← projection x f hx))

  -- a one-step kernel-sibling is a canonical-fiber sibling: for convergent x, InKernel x z → InFiber x z.
  inKernel-imp-inFiber : (projection : Carrier → Carrier) (x z : Carrier) → IsConvergent projection x → InKernel projection x z → InFiber projection x z
  inKernel-imp-inFiber projection x z (f , hxf) hxz = (f , (hzf , hxf))
    where
      hzf : ReachesFixpoint projection z f
      hzf = reachesFixpoint← projection z f (subst (λ w → ReachesFixpoint projection w f) (sym hxz) (reachesFixpoint→ projection x f hxf))

  -- R0.3 (Ram-Refine): kernel ramification refines fiber ramification — H_K^π(x) → H_S^π(x) on
  -- IsConvergent(π); the converse fails (Pt3), so H_K^π ⊊ H_S^π.
  kernelHorizon-imp-structuralHorizon : (projection : Carrier → Carrier) (x : Carrier) → IsConvergent projection x → KernelHorizon projection x → StructuralHorizon projection x
  kernelHorizon-imp-structuralHorizon projection x hx (z , (hxz , hzx)) = (z , (inKernel-imp-inFiber projection x z hx hxz , hzx))

  -- R0.3.T3(a): H_S^π is ORBIT-INVARIANT for x ∈ IsConvergent(π).
  structuralHorizon-orbit-invariant : ((P : Set) → P ⊎ ¬ P) → (projection : Carrier → Carrier) (x : Carrier) → IsConvergent projection x
                     → (StructuralHorizon projection x → StructuralHorizon projection (projection x)) × (StructuralHorizon projection (projection x) → StructuralHorizon projection x)
  structuralHorizon-orbit-invariant em projection x (f , hf) = (fwd , bwd)
    where
      hxpi : InFiber projection (projection x) x
      hxpi = (f , (hf , reachesFixpoint→ projection x f hf))
      fwd : StructuralHorizon projection x → StructuralHorizon projection (projection x)
      fwd (z , (hz , hzx)) with em (z ≡ projection x)
      ... | inl hzpi = (x , (hxpi , λ hxeq → hzx (trans hzpi (sym hxeq))))
      ... | inr hzpi = (z , (observableEquivalence-projection→ projection z x hz , hzpi))
      bwd : StructuralHorizon projection (projection x) → StructuralHorizon projection x
      bwd (z , (hz , hzpix)) with em (z ≡ x)
      ... | inl hzx = (projection x , (observableEquivalence-symm projection x (projection x) hxpi , λ hpixeq → hzpix (trans hzx (sym hpixeq))))
      ... | inr hzx = (z , (observableEquivalence-projection← projection z x hz , hzx))

  -- R0.3.T3(c): d_π strictly orbit-monotone — d_π(π x) = d_π(x) − 1.
  orbitDepth-step : (projection : Carrier → Carrier) (x : Carrier) (n : Nat) → IsOrbitDepth projection x (suc n) → IsOrbitDepth projection (projection x) n
  orbitDepth-step projection x n (hf , hl) = (hf' , hl')
    where
      hf' : IsFixpoint projection (iterate projection n (projection x))
      hf' = subst (λ w → projection w ≡ w) (sym (iterate-shift projection n x)) hf
      hl' : (m : Nat) → m < n → ¬ IsFixpoint projection (iterate projection m (projection x))
      hl' m m<n hcon = hl (suc m) (s≤s m<n) (subst (λ w → projection w ≡ w) (iterate-shift projection m x) hcon)

  -- SameStructuralSignature is an equivalence relation.
  sameStructuralSignature-symm : (projection : Carrier → Carrier) (x z : Carrier) → SameStructuralSignature projection x z → SameStructuralSignature projection z x
  sameStructuralSignature-symm projection x z (h1 , h2) = ((snd h1 , fst h1) , (λ n → (snd (h2 n) , fst (h2 n))))
  sameStructuralSignature-trans : (projection : Carrier → Carrier) (x y z : Carrier)
                → SameStructuralSignature projection x y → SameStructuralSignature projection y z → SameStructuralSignature projection x z
  sameStructuralSignature-trans projection x y z (a1 , a2) (b1 , b2) =
    (((λ h → fst b1 (fst a1 h)) , (λ h → snd a1 (snd b1 h)))
    , (λ n → ((λ h → fst (b2 n) (fst (a2 n) h)) , (λ h → snd (a2 n) (snd (b2 n) h)))))

  -- R0.3.T2 (H_I-WD-U): H_I^π is well-defined — constant on each kernel.
  invariantHorizon-well-defined : (projection : Carrier → Carrier) (x z : Carrier) → InKernel projection x z → (InvariantHorizon projection x ↔ InvariantHorizon projection z)
  invariantHorizon-well-defined projection x z hxz = (fwd , bwd)
    where
      kzx : (w : Carrier) → InKernel projection z w → InKernel projection x w
      kzx w h = trans h hxz
      kxz : (w : Carrier) → InKernel projection x w → InKernel projection z w
      kxz w h = trans h (sym hxz)
      hzx : InKernel projection z x
      hzx = sym hxz
      fwd : InvariantHorizon projection x → InvariantHorizon projection z
      fwd (hsx , hall) =
        ( snd (fst (hall z hxz)) hsx
        , (λ w hw → sameStructuralSignature-trans projection w x z (hall w (kzx w hw)) (sameStructuralSignature-symm projection z x (hall z hxz))) )
      bwd : InvariantHorizon projection z → InvariantHorizon projection x
      bwd (hsz , hall) =
        ( snd (fst (hall x hzx)) hsz
        , (λ w hw → sameStructuralSignature-trans projection w z x (hall w (kxz w hw)) (sameStructuralSignature-symm projection x z (hall x hzx))) )

  -- R0.3.T4 (InvariantHorizon-SOL): a FOL/SOL expressiveness metatheorem.  R0.3.T5 (CRPT-Horiz): the
  -- projection:=ρ_M instance bridge (discharged by instantiation of the universal R0.3 predicates at ρ_M, in R2).

-- R0.1.D1 (ProjectionSystem): the projection system Π = (𝒰, π, →_σ) packaged.
record ProjectionSystem : Set₁ where
  field
    Carrier  : Set
    projection     : Carrier → Carrier
    structural    : Carrier → Carrier → Set
    nonempty      : Carrier            -- 𝒰 non-empty

-- R0.1.R1 (Fiber-InfoComp, Remark): fiber = information compression (commentary).
-- R0.1.T3 (CRPT-Fiber): the π:=ρ_M instance bridge, discharged by instantiation of the universal R0.1
-- fiber theory at ρ_M (R1).

-- ════════ R0.3.T3(b) — concrete H_I^π orbit-non-invariance counterexample ════════
-- Spec witness {a,b,c,f}, a,b ↦ c ↦ f (f fixed): H_I^π(a)=⊤ (kernel {a,b}, both
-- depth 2) but H_I^π(π a)=H_I^π(c)=⊥ (kernel {c,f}, depths 1 and 0).  Dual to
-- structuralHorizon-orbit-invariant (T3(a)): H_S^π is orbit-invariant, H_I^π is not.

open R0-1

data Pt4 : Set where
  Pa Pb Pc Pf : Pt4

pprojection : Pt4 → Pt4
pprojection Pa = Pc
pprojection Pb = Pc
pprojection Pc = Pf
pprojection Pf = Pf

reachesFixpoint-Pa : ReachesFixpoint pprojection Pa Pf
reachesFixpoint-Pa = (refl , (2 , refl))
reachesFixpoint-Pb : ReachesFixpoint pprojection Pb Pf
reachesFixpoint-Pb = (refl , (2 , refl))
reachesFixpoint-Pc : ReachesFixpoint pprojection Pc Pf
reachesFixpoint-Pc = (refl , (1 , refl))

structuralHorizon-Pa : StructuralHorizon pprojection Pa
structuralHorizon-Pa = (Pb , ((Pf , (reachesFixpoint-Pb , reachesFixpoint-Pa)) , λ ()))
structuralHorizon-Pb : StructuralHorizon pprojection Pb
structuralHorizon-Pb = (Pa , ((Pf , (reachesFixpoint-Pa , reachesFixpoint-Pb)) , λ ()))

-- H_K^π(a)=⊤: the one-step kernel of a is {a,b} (both ↦ c).
kernelHorizon-Pa : KernelHorizon pprojection Pa
kernelHorizon-Pa = (Pb , (refl , λ ()))
kernelHorizon-Pb : KernelHorizon pprojection Pb
kernelHorizon-Pb = (Pa , (refl , λ ()))

depth-Pa : IsOrbitDepth pprojection Pa 2
depth-Pa = (refl , bound)
  where
    bound : (m : Nat) → m < 2 → ¬ IsFixpoint pprojection (iterate pprojection m Pa)
    bound zero _ = λ ()
    bound (suc zero) _ = λ ()
    bound (suc (suc k)) (s≤s (s≤s ()))
depth-Pb : IsOrbitDepth pprojection Pb 2
depth-Pb = (refl , bound)
  where
    bound : (m : Nat) → m < 2 → ¬ IsFixpoint pprojection (iterate pprojection m Pb)
    bound zero _ = λ ()
    bound (suc zero) _ = λ ()
    bound (suc (suc k)) (s≤s (s≤s ()))
depth-Pf0 : IsOrbitDepth pprojection Pf 0
depth-Pf0 = (refl , (λ m ()))

depth-Pa-iff : (n : Nat) → IsOrbitDepth pprojection Pa n ↔ (n ≡ 2)
depth-Pa-iff n =
  ( (λ h → orbitDepth-unique pprojection Pa n 2 h depth-Pa)
  , (λ e → subst (λ k → IsOrbitDepth pprojection Pa k) (sym e) depth-Pa) )
depth-Pb-iff : (n : Nat) → IsOrbitDepth pprojection Pb n ↔ (n ≡ 2)
depth-Pb-iff n =
  ( (λ h → orbitDepth-unique pprojection Pb n 2 h depth-Pb)
  , (λ e → subst (λ k → IsOrbitDepth pprojection Pb k) (sym e) depth-Pb) )

sameStructuralSignature-Paa : SameStructuralSignature pprojection Pa Pa
sameStructuralSignature-Paa = ( ((λ h → h) , (λ h → h)) , (λ n → ((λ h → h) , (λ h → h))) )
sameStructuralSignature-Pba : SameStructuralSignature pprojection Pb Pa
sameStructuralSignature-Pba =
  ( ((λ _ → kernelHorizon-Pa) , (λ _ → kernelHorizon-Pb))
  , (λ n → ( (λ h → snd (depth-Pa-iff n) (fst (depth-Pb-iff n) h))
           , (λ h → snd (depth-Pb-iff n) (fst (depth-Pa-iff n) h)) )) )

-- H_I^π(a)=⊤: kernel of a is {a,b}, depth-uniform.
invariantHorizon-Pa : InvariantHorizon pprojection Pa
invariantHorizon-Pa = ( kernelHorizon-Pa , f )
  where
    f : (z : Pt4) → InKernel pprojection Pa z → SameStructuralSignature pprojection z Pa
    f Pa _ = sameStructuralSignature-Paa
    f Pb _ = sameStructuralSignature-Pba
    f Pc ()
    f Pf ()

not-depth-Pc0 : ¬ IsOrbitDepth pprojection Pc 0
not-depth-Pc0 (() , _)
not-sameStructuralSignature-Pfc : ¬ SameStructuralSignature pprojection Pf Pc
not-sameStructuralSignature-Pfc (_ , hdep) = not-depth-Pc0 (fst (hdep 0) depth-Pf0)

-- H_I^π(c)=⊥: kernel of c is {c,f}, depths 1 and 0 — not uniform.
not-invariantHorizon-Pc : ¬ InvariantHorizon pprojection Pc
not-invariantHorizon-Pc (_ , hall) = not-sameStructuralSignature-Pfc (hall Pf refl)

-- R0.3.T3(b): H_I^π is NOT orbit-invariant.
invariantHorizon-orbit-noninvariant : InvariantHorizon pprojection Pa × ¬ InvariantHorizon pprojection (pprojection Pa)
invariantHorizon-orbit-noninvariant = ( invariantHorizon-Pa , not-invariantHorizon-Pc )

-- ════════ R0.3 (Ram-Refine strictness) + T3 — H_K^π vs H_S^π on the linear orbit x→y→z ════════
-- The chain x ↦ y ↦ z (z fixed), x the UNIQUE one-step preimage of y, separates the two
-- ramifications: x shares the canonical fiber {x,y,z} (H_S^π(x)=⊤) yet has no one-step
-- branch-sibling (H_K^π(x)=⊥).  Witnesses both the strictness of kernelHorizon-imp-structuralHorizon
-- (H_K^π ⊊ H_S^π) and the orbit-non-invariance of H_K^π (⊥ at x, ⊤ at π x = y, ker_π(y)={y,z}).

data Pt3 : Set where
  Px Py Pz : Pt3

qprojection : Pt3 → Pt3
qprojection Px = Py
qprojection Py = Pz
qprojection Pz = Pz

reachesFixpoint-Px : ReachesFixpoint qprojection Px Pz
reachesFixpoint-Px = (refl , (2 , refl))
reachesFixpoint-Py : ReachesFixpoint qprojection Py Pz
reachesFixpoint-Py = (refl , (1 , refl))

-- H_S^π(x)=⊤: the canonical fiber of x is {x,y,z} (the sibling y ≃_π x).
structuralHorizon-Px : StructuralHorizon qprojection Px
structuralHorizon-Px = (Py , ((Pz , (reachesFixpoint-Py , reachesFixpoint-Px)) , λ ()))

-- H_K^π(x)=⊥: x is the UNIQUE one-step preimage of qprojection x = y.
not-kernelHorizon-Px : ¬ KernelHorizon qprojection Px
not-kernelHorizon-Px (Px , (_ , hwx)) = hwx refl
not-kernelHorizon-Px (Py , (() , _))
not-kernelHorizon-Px (Pz , (() , _))

-- H_K^π(y)=⊤: ker_π(y) = {y,z} (both ↦ z).
kernelHorizon-Py : KernelHorizon qprojection Py
kernelHorizon-Py = (Pz , (refl , λ ()))

-- R0.3 (Ram-Refine, strictness): H_K^π ⊊ H_S^π.
structuralHorizon-strictly-weaker : StructuralHorizon qprojection Px × ¬ KernelHorizon qprojection Px
structuralHorizon-strictly-weaker = ( structuralHorizon-Px , not-kernelHorizon-Px )

-- R0.3.T3 (H-Orbit-NonInv): H_K^π is orbit-non-invariant — ⊥ at x, ⊤ at qprojection x.
kernelHorizon-orbit-noninvariant : ¬ KernelHorizon qprojection Px × KernelHorizon qprojection (qprojection Px)
kernelHorizon-orbit-noninvariant = ( not-kernelHorizon-Px , kernelHorizon-Py )

-- ════════ R0.4 — Universal Boolean Stratification ════════
-- Q1=Fix, Q2=H_S, Q3=H_I (R0.4.D1) stratify IsConvergent(π) into six logical classes; five
-- are inhabitable, Class F provably empty (R0.4.T1 / F=∅, instance R2.2.T2).
--
-- Class F (Fix ∧ H_S ∧ H_I) is empty in every projection system, unconditionally: H_I^π
-- is evaluated over the one-step kernel ker_π(f), a fixpoint sits at depth 0 while any
-- preimage that makes its fiber non-trivial sits at depth 1, so the kernel signature is
-- never uniform — no idempotence/C1 needed.  classF-empty below is that kernel/depth
-- proof; it is the universal form of the instance-level F=∅ (R2.2.T2).
module R0-4 {Carrier : Set} where

  -- a fixpoint with a non-trivial fiber has a non-fixpoint one-step preimage
  -- (induction on orbit length; no least-element extraction).  Engine of F=∅.
  fixpoint-has-nonfixpoint-preimage :
    ((P : Set) → P ⊎ ¬ P) →
    (projection : Carrier → Carrier) (z f : Carrier) (n : Nat) →
    iterate projection n z ≡ f → ¬ (z ≡ f) → Σ Carrier (λ w → (projection w ≡ f) × ¬ IsFixpoint projection w)
  fixpoint-has-nonfixpoint-preimage em projection z f zero hz hzf = ⊥-elim (hzf hz)
  fixpoint-has-nonfixpoint-preimage em projection z f (suc k) hz hzf with em (IsFixpoint projection (iterate projection k z))
  ... | inl hfix = fixpoint-has-nonfixpoint-preimage em projection z f k (trans (sym hfix) hz) hzf
  ... | inr hnfix = (iterate projection k z , (hz , hnfix))

  -- R0.4.D1 (Q1,Q2,Q3): the six classes as Boolean combinations.  Q2 = H_K^π (one-step branch
  -- ramification, KernelHorizon): "siblings" are the kernel-siblings the CRPT six-class R2.2 classifies.
  ClassA : (Carrier → Carrier) → Carrier → Set
  ClassA projection x = ¬ IsFixpoint projection x × ¬ KernelHorizon projection x
  ClassB : (Carrier → Carrier) → Carrier → Set
  ClassB projection x = ¬ IsFixpoint projection x × (KernelHorizon projection x × ¬ InvariantHorizon projection x)
  ClassC : (Carrier → Carrier) → Carrier → Set
  ClassC projection x = ¬ IsFixpoint projection x × (KernelHorizon projection x × InvariantHorizon projection x)
  ClassD : (Carrier → Carrier) → Carrier → Set
  ClassD projection x = IsFixpoint projection x × ¬ KernelHorizon projection x
  ClassE : (Carrier → Carrier) → Carrier → Set
  ClassE projection x = IsFixpoint projection x × (KernelHorizon projection x × ¬ InvariantHorizon projection x)
  ClassF : (Carrier → Carrier) → Carrier → Set
  ClassF projection x = IsFixpoint projection x × (KernelHorizon projection x × InvariantHorizon projection x)

  -- R0.4.T1 (Bool-Strat): exhaustiveness (classical; EM explicit).
  boolean-stratification-exhaustive :
    ((P : Set) → P ⊎ ¬ P) → (projection : Carrier → Carrier) (x : Carrier) →
    ClassA projection x ⊎ (ClassB projection x ⊎ (ClassC projection x ⊎ (ClassD projection x ⊎ (ClassE projection x ⊎ ClassF projection x))))
  boolean-stratification-exhaustive em projection x with em (IsFixpoint projection x) | em (KernelHorizon projection x) | em (InvariantHorizon projection x)
  ... | inl hf | inl hs | inl hi = inr (inr (inr (inr (inr (hf , (hs , hi))))))
  ... | inl hf | inl hs | inr hi = inr (inr (inr (inr (inl (hf , (hs , hi))))))
  ... | inl hf | inr hs | _      = inr (inr (inr (inl (hf , hs))))
  ... | inr hf | inl hs | inl hi = inr (inr (inl (hf , (hs , hi))))
  ... | inr hf | inl hs | inr hi = inr (inl (hf , (hs , hi)))
  ... | inr hf | inr hs | _      = inl (hf , hs)

  -- R0.4.T1 (Bool-Strat) / F=∅ (R2.2.T2): Class F empty in EVERY projection system —
  -- kernel/depth proof, no idempotence.
  -- a fixpoint f has depth 0, but H_K^π(f) is a one-step kernel-sibling z with π z = f, a
  -- non-fixpoint of depth 1, so H_I^π(f) (kernel signature-uniformity) is false.  Direct kernel/depth.
  classF-empty :
    (projection : Carrier → Carrier) (f : Carrier) → ¬ ClassF projection f
  classF-empty projection f (hf , (_ , ((z , (hzk , hzf)) , hiall))) =
    contra (orbitDepth-unique projection f 0 1 hdf hf1)
    where
      pz : projection z ≡ f
      pz = trans hzk hf
      znf : ¬ IsFixpoint projection z
      znf hfz = hzf (trans (sym hfz) pz)
      hss : SameStructuralSignature projection z f
      hss = hiall z hzk
      hfixz : projection (projection z) ≡ projection z
      hfixz = trans (cong projection pz) (trans hf (sym pz))
      bnd : (m : Nat) → m < 1 → ¬ IsFixpoint projection (iterate projection m z)
      bnd zero _ = znf
      bnd (suc k) (s≤s ())
      hdz : IsOrbitDepth projection z 1
      hdz = (hfixz , bnd)
      hdf : IsOrbitDepth projection f 0
      hdf = (hf , (λ m ()))
      hf1 : IsOrbitDepth projection f 1
      hf1 = fst (snd hss 1) hdz
      contra : 0 ≡ 1 → ⊥
      contra ()

  -- R0.4.T1 / F=∅, fiber path — the STRONGER statement: a fixpoint with a non-trivial canonical
  -- fiber (H_S^π, weaker than H_K^π since H_K^π ⊆ H_S^π) plus kernel-signature-uniformity is
  -- already impossible.  The fiber-sibling is walked back along its orbit to a depth-1 one-step
  -- kernel preimage of f.  Subsumes classF-empty; both ramification paths yield F=∅.
  classF-empty-fiber :
    ((P : Set) → P ⊎ ¬ P) → (projection : Carrier → Carrier) (f : Carrier) →
    IsFixpoint projection f → StructuralHorizon projection f → InvariantHorizon projection f → ⊥
  classF-empty-fiber em projection f hf (z , ((g , (hzg , hfg)) , hzf)) (_ , hiall) =
    contra (orbitDepth-unique projection f 0 1 hdf hf1)
    where
      gf : g ≡ f
      gf = reaches-unique projection f g f hfg (hf , (zero , refl))
      n : Nat
      n = fst (snd hzg)
      hn : iterate projection n z ≡ g
      hn = snd (snd hzg)
      hnf : iterate projection n z ≡ f
      hnf = trans hn gf
      pre : Σ Carrier (λ w → (projection w ≡ f) × ¬ IsFixpoint projection w)
      pre = fixpoint-has-nonfixpoint-preimage em projection z f n hnf hzf
      w : Carrier
      w = fst pre
      pw : projection w ≡ f
      pw = fst (snd pre)
      wnf : ¬ IsFixpoint projection w
      wnf = snd (snd pre)
      hker : InKernel projection f w
      hker = trans pw (sym hf)
      hss : SameStructuralSignature projection w f
      hss = hiall w hker
      hfixw : projection (projection w) ≡ projection w
      hfixw = trans (cong projection pw) (trans hf (sym pw))
      bnd : (m : Nat) → m < 1 → ¬ IsFixpoint projection (iterate projection m w)
      bnd zero _ = wnf
      bnd (suc k) (s≤s ())
      hdw : IsOrbitDepth projection w 1
      hdw = (hfixw , bnd)
      hdf : IsOrbitDepth projection f 0
      hdf = (hf , (λ m ()))
      hf1 : IsOrbitDepth projection f 1
      hf1 = fst (snd hss 1) hdw
      contra : 0 ≡ 1 → ⊥
      contra ()

  -- R0.3 (Ram-Refine, converse on Fix): IsFixpoint f → H_S^π(f) → H_K^π(f).  A fixpoint with a
  -- non-trivial canonical fiber has, by the orbit-walk, a depth-1 one-step preimage (kernel-sibling).
  -- The converse to kernelHorizon-imp-structuralHorizon fails off Fix(π) (Pt3).
  fixpoint-structuralHorizon-imp-kernelHorizon :
    ((P : Set) → P ⊎ ¬ P) → (projection : Carrier → Carrier) (f : Carrier) →
    IsFixpoint projection f → StructuralHorizon projection f → KernelHorizon projection f
  fixpoint-structuralHorizon-imp-kernelHorizon em projection f hf (z , ((g , (hzg , hfg)) , hzf)) =
    (w , (hker , wnef))
    where
      gf : g ≡ f
      gf = reaches-unique projection f g f hfg (hf , (zero , refl))
      n : Nat
      n = fst (snd hzg)
      hn : iterate projection n z ≡ g
      hn = snd (snd hzg)
      hnf : iterate projection n z ≡ f
      hnf = trans hn gf
      pre : Σ Carrier (λ w → (projection w ≡ f) × ¬ IsFixpoint projection w)
      pre = fixpoint-has-nonfixpoint-preimage em projection z f n hnf hzf
      w : Carrier
      w = fst pre
      pw : projection w ≡ f
      pw = fst (snd pre)
      wnf : ¬ IsFixpoint projection w
      wnf = snd (snd pre)
      hker : InKernel projection f w
      hker = trans pw (sym hf)
      wnef : ¬ (w ≡ f)
      wnef weq = wnf (subst (λ u → IsFixpoint projection u) (sym weq) hf)

  -- R0.4.T1 (Bool-Strat): only the five non-empty classes A–E remain.
  five-classes :
    ((P : Set) → P ⊎ ¬ P) → (projection : Carrier → Carrier) (x : Carrier) →
    ClassA projection x ⊎ (ClassB projection x ⊎ (ClassC projection x ⊎ (ClassD projection x ⊎ ClassE projection x)))
  five-classes em projection x with boolean-stratification-exhaustive em projection x
  ... | inl a = inl a
  ... | inr (inl b) = inr (inl b)
  ... | inr (inr (inl c)) = inr (inr (inl c))
  ... | inr (inr (inr (inl d))) = inr (inr (inr (inl d)))
  ... | inr (inr (inr (inr (inl e)))) = inr (inr (inr (inr e)))
  ... | inr (inr (inr (inr (inr fF)))) = ⊥-elim (classF-empty projection x fF)

  -- R0.4.T1 (Bool-Strat): pairwise disjointness — representative clashes on each of
  -- the three coordinates (IsFixpoint, H_K, H_I); every other pair is the same pattern.
  disjoint-AD : (projection : Carrier → Carrier) (x : Carrier) → ¬ (ClassA projection x × ClassD projection x)
  disjoint-AD projection x ((hAnf , _) , (hDf , _)) = hAnf hDf
  disjoint-AB : (projection : Carrier → Carrier) (x : Carrier) → ¬ (ClassA projection x × ClassB projection x)
  disjoint-AB projection x ((_ , hAns) , (_ , (hBs , _))) = hAns hBs
  disjoint-BC : (projection : Carrier → Carrier) (x : Carrier) → ¬ (ClassB projection x × ClassC projection x)
  disjoint-BC projection x ((_ , (_ , hBni)) , (_ , (_ , hCi))) = hBni hCi
  disjoint-EF : (projection : Carrier → Carrier) (x : Carrier) → ¬ (ClassE projection x × ClassF projection x)
  disjoint-EF projection x ((_ , (_ , hEni)) , (_ , (_ , hFi))) = hEni hFi

-- R0.4.T2 (Six-Uniq): the per-class inhabitation witnesses (the concrete instances, R2.2 occupancy).
-- R0.4.T3 (CRPT-Class): the π:=ρ_M bridge to the six-class partition, discharged by instantiation at ρ_M (R2.2).

-- ════════ R0.5 — Universal Inf-Dual: Reification and Tower Meta-Theorem ════════
-- R0.5.D1 (TowerReify): Reify(Π) on the free monoid of non-empty words over the fiber
-- representatives Atom = 𝒰/≃_π, with the left-strip projection ne-strip (drop the first atom;
-- atoms are fixpoints).  Instantiates the R0.1 framework at π := ne-strip: fixpoints are the
-- atoms, every word converges, d_{π'}(w) = ne-depth w (= |w|−1).  R0.5.T2 (Reify-Quot-Inv):
-- ≃_ne-strip is the kernel of ne-last (a bijection onto Atom), so the abstraction quotient is
-- invariant.  R0.5.T1(a) (Inf-Dual-U): vertical depth is unbounded.

data NEList (Atom : Set) : Set where
  ne-one  : Atom → NEList Atom
  ne-cons : Atom → NEList Atom → NEList Atom

ne-last : {Atom : Set} → NEList Atom → Atom
ne-last (ne-one a)    = a
ne-last (ne-cons _ w) = ne-last w

ne-len : {Atom : Set} → NEList Atom → Nat
ne-len (ne-one _)    = suc zero
ne-len (ne-cons _ w) = suc (ne-len w)

ne-strip : {Atom : Set} → NEList Atom → NEList Atom          -- R0.5.D1: left-strip π'
ne-strip (ne-one a)    = ne-one a
ne-strip (ne-cons _ w) = w

ne-depth : {Atom : Set} → NEList Atom → Nat               -- = |w| − 1
ne-depth (ne-one _)    = zero
ne-depth (ne-cons _ w) = suc (ne-depth w)

ne-rep : {Atom : Set} → Atom → Nat → NEList Atom
ne-rep a zero    = ne-one a
ne-rep a (suc n) = ne-cons a (ne-rep a n)

pred' : Nat → Nat
pred' zero    = zero
pred' (suc n) = n

n≢sucn : (n : Nat) → ¬ (n ≡ suc n)
n≢sucn zero    ()
n≢sucn (suc n) e = n≢sucn n (cong pred' e)

ne-one-inj : {Atom : Set} {x y : Atom} → ne-one x ≡ ne-one y → x ≡ y
ne-one-inj refl = refl

ne-not-cons-self : {Atom : Set} (a : Atom) (w : NEList Atom) → ¬ (w ≡ ne-cons a w)
ne-not-cons-self a w e = n≢sucn (ne-len w) (cong ne-len e)

ne-iterate-succ : {Atom : Set} (n : Nat) (x : NEList Atom)
             → iterate ne-strip (suc n) x ≡ iterate ne-strip n (ne-strip x)
ne-iterate-succ n x = sym (iterate-shift ne-strip n x)

ne-iterate-cons : {Atom : Set} (n : Nat) (a : Atom) (w : NEList Atom)
             → iterate ne-strip (suc n) (ne-cons a w) ≡ iterate ne-strip n w
ne-iterate-cons n a w = ne-iterate-succ n (ne-cons a w)

ne-reaches-last : {Atom : Set} (w : NEList Atom) → iterate ne-strip (ne-depth w) w ≡ ne-one (ne-last w)
ne-reaches-last (ne-one a)    = refl
ne-reaches-last (ne-cons a w) = trans (ne-iterate-cons (ne-depth w) a w) (ne-reaches-last w)

ne-isFixpoint-one : {Atom : Set} (a : Atom) → IsFixpoint ne-strip (ne-one a)
ne-isFixpoint-one a = refl

-- R0.5.D1: ne-one (ne-last w) is the canonical form of w.
ne-strip-reaches : {Atom : Set} (w : NEList Atom) → ReachesFixpoint ne-strip w (ne-one (ne-last w))
ne-strip-reaches w = (refl , (ne-depth w , ne-reaches-last w))

ne-strip-convergent : {Atom : Set} (w : NEList Atom) → IsConvergent ne-strip w
ne-strip-convergent w = (ne-one (ne-last w) , ne-strip-reaches w)

ne-not-fixpoint-lt : {Atom : Set} (w : NEList Atom) (m : Nat)
              → m < ne-depth w → ¬ IsFixpoint ne-strip (iterate ne-strip m w)
ne-not-fixpoint-lt (ne-one a)    m       ()
ne-not-fixpoint-lt (ne-cons a w) zero    _        = λ hf → ne-not-cons-self a w hf
ne-not-fixpoint-lt (ne-cons a w) (suc k) (s≤s hk) =
  λ hf → ne-not-fixpoint-lt w k hk (subst (λ t → IsFixpoint ne-strip t) (ne-iterate-cons k a w) hf)

-- R0.5.D1: d_{π'}(w) = ne-depth w (= |w| − 1).
ne-strip-depth : {Atom : Set} (w : NEList Atom) → IsOrbitDepth ne-strip w (ne-depth w)
ne-strip-depth w = ( fst-comp , (λ m hm → ne-not-fixpoint-lt w m hm) )
  where
    fst-comp : IsFixpoint ne-strip (iterate ne-strip (ne-depth w) w)
    fst-comp = subst (λ t → IsFixpoint ne-strip t) (sym (ne-reaches-last w)) (ne-isFixpoint-one (ne-last w))

-- R0.5.T2 (Reify-Quot-Inv): ≃_ne-strip is exactly the kernel of ne-last; since
-- ne-last (ne-one a) = a, ne-last is a surjection onto Atom whose kernel is ≃_ne-strip, so the
-- abstraction quotient 𝒰'/≃_{π'} ≅ Atom = 𝒰/≃_π is invariant under reification.
ne-observableEquivalence-iff-last : {Atom : Set} (w w' : NEList Atom) → ObservableEquivalence ne-strip w w' ↔ (ne-last w ≡ ne-last w')
ne-observableEquivalence-iff-last w w' = (fwd , bwd)
  where
    fwd : ObservableEquivalence ne-strip w w' → ne-last w ≡ ne-last w'
    fwd (f , (hw , hw')) = ne-one-inj (trans (sym e1) e2)
      where
        e1 : f ≡ ne-one (ne-last w)
        e1 = reaches-unique ne-strip w f (ne-one (ne-last w)) hw (ne-strip-reaches w)
        e2 : f ≡ ne-one (ne-last w')
        e2 = reaches-unique ne-strip w' f (ne-one (ne-last w')) hw' (ne-strip-reaches w')
    bwd : ne-last w ≡ ne-last w' → ObservableEquivalence ne-strip w w'
    bwd h = ( ne-one (ne-last w)
            , ( ne-strip-reaches w
              , subst (λ a → ReachesFixpoint ne-strip w' (ne-one a)) (sym h) (ne-strip-reaches w') ) )

ne-rep-depth : {Atom : Set} (a : Atom) (n : Nat) → ne-depth (ne-rep a n) ≡ n
ne-rep-depth a zero    = refl
ne-rep-depth a (suc n) = cong suc (ne-rep-depth a n)

-- R0.5.T1(a) (Inf-Dual-U): vertical depth is unbounded in Reify(Π).
ne-infinite-dual-unbounded : {Atom : Set} (a : Atom) (n : Nat) → Σ (NEList Atom) (λ w → IsOrbitDepth ne-strip w n)
ne-infinite-dual-unbounded a n =
  ( ne-rep a n
  , subst (λ k → IsOrbitDepth ne-strip (ne-rep a n) k) (ne-rep-depth a n) (ne-strip-depth (ne-rep a n)) )

-- ════════ R0.6 — Universal Horizontal-Vertical Duality (static) ════════
-- R0.6.T1 (HV-Dual-Static): the vertical dimension is the π-orbit (observable / canonical
-- form), the horizontal dimension is within-fiber structure (unobservable); orthogonal.
-- (i) the vertical coordinate is a fiber invariant (staticDuality-vertical-invariant);
-- (ii) horizontal differences are π-unobservable (staticDuality-horizontal-unobservable);
-- horizontal is a genuine degree of freedom (Pt4 witness: a ≃ b, a ≢ b).

staticDuality-vertical-invariant : {Carrier : Set} (projection : Carrier → Carrier) (z x : Carrier)
                      → ObservableEquivalence projection z x → (f : Carrier) → ReachesFixpoint projection z f ↔ ReachesFixpoint projection x f
staticDuality-vertical-invariant projection z x (g , (hzg , hxg)) f = (fwd , bwd)
  where
    fwd : ReachesFixpoint projection z f → ReachesFixpoint projection x f
    fwd hzf = subst (λ t → ReachesFixpoint projection x t) (sym (reaches-unique projection z f g hzf hzg)) hxg
    bwd : ReachesFixpoint projection x f → ReachesFixpoint projection z f
    bwd hxf = subst (λ t → ReachesFixpoint projection z t) (sym (reaches-unique projection x f g hxf hxg)) hzg

staticDuality-horizontal-unobservable : {Carrier : Set} {S : Set} (projection : Carrier → Carrier) (I : Carrier → S) (z x : Carrier)
                           → InFiber projection x z → ¬ (I z ≡ I x) → ¬ Observable projection I x
staticDuality-horizontal-unobservable projection I z x hz hI hobs = hI (hobs z hz)

staticDuality-independence-witness : ObservableEquivalence pprojection Pa Pb × ¬ (Pa ≡ Pb)
staticDuality-independence-witness = ( (Pf , (reachesFixpoint-Pa , reachesFixpoint-Pb)) , (λ ()) )

-- ════════ R0.7 — Universal SOL Necessity ════════
-- R0.7.T1 (SOL-Nec-U), T2 (Finite-Collapse), T3 (CRPT-SOL): metatheorems on FOL/SOL
-- expressiveness over the instance class + an R4 bridge (imports as in the spec).  Recorded
-- by object-level carriers + structural facts; meta-claims documented:
--   invariantHorizon-false-on-fixpoint : H_I^π is ⊥ on fixpoints (SOL-Nec-U trigger; = F=∅ content);
--   convergent-iff-reachesFixpoint  : reach = Σ⁰₁ (∃ n, π^n x ∈ Fix) — Source 1 carrier;
--   persistent-iff-forall : persistence = Π⁰₁ (∀ n, π^n x ∉ Fix) — Source 2 carrier.

invariantHorizon-false-on-fixpoint : {Carrier : Set} (projection : Carrier → Carrier) (y : Carrier)
                → IsFixpoint projection y → ¬ InvariantHorizon projection y
invariantHorizon-false-on-fixpoint projection y hy hi = R0-4.classF-empty projection y (hy , (fst hi , hi))

convergent-iff-reachesFixpoint : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
               → IsConvergent projection x ↔ Σ Nat (λ n → IsFixpoint projection (iterate projection n x))
convergent-iff-reachesFixpoint projection x = ( conv→convN projection x , convN→conv projection x )

persistent-iff-forall : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
                → IsPersistent projection x ↔ ((n : Nat) → ¬ IsFixpoint projection (iterate projection n x))
persistent-iff-forall projection x = ( fwd , bwd )
  where
    fwd : IsPersistent projection x → (n : Nat) → ¬ IsFixpoint projection (iterate projection n x)
    fwd hp n hf = hp (n , hf)
    bwd : ((n : Nat) → ¬ IsFixpoint projection (iterate projection n x)) → IsPersistent projection x
    bwd h hc = h (fst hc) (snd hc)

-- ════════ R0.8 — Universal Stability Classification ════════
-- R0.8.D1 (SC-Form) / R0.8.T1 (SC-Strat-U) are topological (𝒯-limit of a persistent orbit;
-- three tiers by convergence strength); 𝒯 enters at R1.7, so the tiers are recorded there.
-- Here the topology-free discrete shadow:
--   eventuallyConstant-implies-convergent : an eventually-constant orbit reaches Fix (is convergent);
--   persistent-not-eventuallyConstant : no persistent orbit is eventually constant (no discrete stable
--     form — Tier 1/2/3 need the R1.7 topology);
--   asymptotically-periodic-no-stable-canonical-form : the period-2 map is persistent with no single-point stable
--     form (R0.8.T1 "asymptotically π-periodic ⇒ ∉ SC(Π)").

≤-refl : (n : Nat) → n ≤ n
≤-refl zero    = z≤n
≤-refl (suc n) = s≤s (≤-refl n)

≤-succ-self : (n : Nat) → n ≤ suc n
≤-succ-self zero    = z≤n
≤-succ-self (suc n) = s≤s (≤-succ-self n)

EventuallyConstant : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → Set
EventuallyConstant {Carrier} projection x = Σ Nat (λ N → Σ Carrier (λ v → (n : Nat) → N ≤ n → iterate projection n x ≡ v))

eventuallyConstant-implies-convergent : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → EventuallyConstant projection x → IsConvergent projection x
eventuallyConstant-implies-convergent projection x (N , (v , hv)) = (v , (hfix , (N , hvN)))
  where
    hvN : iterate projection N x ≡ v
    hvN = hv N (≤-refl N)
    hvN1 : iterate projection (suc N) x ≡ v
    hvN1 = hv (suc N) (≤-succ-self N)
    hfix : projection v ≡ v
    hfix = trans (sym (cong projection hvN)) hvN1

persistent-not-eventuallyConstant : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → IsPersistent projection x → ¬ EventuallyConstant projection x
persistent-not-eventuallyConstant projection x hp h = hp (conv→convN projection x (eventuallyConstant-implies-convergent projection x h))

data TwoPt : Set where
  t0 t1 : TwoPt

swap : TwoPt → TwoPt
swap t0 = t1
swap t1 = t0

swap-no-fixpoint : (b : TwoPt) → ¬ IsFixpoint swap b
swap-no-fixpoint t0 ()
swap-no-fixpoint t1 ()

swap-persistent : IsPersistent swap t0
swap-persistent = snd (persistent-iff-forall swap t0) (λ n → swap-no-fixpoint (iterate swap n t0))

asymptotically-periodic-no-stable-canonical-form : IsPersistent swap t0 × ¬ EventuallyConstant swap t0
asymptotically-periodic-no-stable-canonical-form = ( swap-persistent , persistent-not-eventuallyConstant swap t0 swap-persistent )

-- ════════ R0.9 — Universal Projection Category ════════
-- R0.9.D1 (ProjMor): a carrier map preserving →_σ (mR), ≃_π (mE), and π up to the reflexive
-- closure of ≃ (mpi = ReflexiveObservableEquivalence).  (Φ-L vacuous at R0.)  ReflexiveObservableEquivalence (= ⊎ ≃) makes id a morphism even
-- when π(f x) is persistent (≃_π is a PER, R0.1.D2).  R0.9.T1 (ProjSys-Cat): identities
-- (projectionMorphism-id), composition (projectionMorphism-composition), category laws from function composition.  R0.9.T2
-- (CRPT-InstCat: Inst_CRPT a full subcategory) → R4 bridge.

ReflexiveObservableEquivalence : {Carrier : Set} (projection : Carrier → Carrier) (a b : Carrier) → Set
ReflexiveObservableEquivalence projection a b = (a ≡ b) ⊎ ObservableEquivalence projection a b

reflexiveObservableEquivalence-refl : {Carrier : Set} (projection : Carrier → Carrier) (a : Carrier) → ReflexiveObservableEquivalence projection a a
reflexiveObservableEquivalence-refl projection a = inl refl

reflexiveObservableEquivalence-trans : {Carrier : Set} (projection : Carrier → Carrier) (a b c : Carrier) → ReflexiveObservableEquivalence projection a b → ReflexiveObservableEquivalence projection b c → ReflexiveObservableEquivalence projection a c
reflexiveObservableEquivalence-trans projection a b c (inl refl) h2        = h2
reflexiveObservableEquivalence-trans projection a b c (inr h1)   (inl refl) = inr h1
reflexiveObservableEquivalence-trans projection a b c (inr h1)   (inr h2)   = inr (observableEquivalence-trans projection a b c h1 h2)

record IsProjectionMorphism {Carrier1 Carrier2 : Set} (projection1 : Carrier1 → Carrier1) (structural1 : Carrier1 → Carrier1 → Set)
                 (projection2 : Carrier2 → Carrier2) (structural2 : Carrier2 → Carrier2 → Set) (f : Carrier1 → Carrier2) : Set where
  field
    mR  : (x y : Carrier1) → structural1 x y → structural2 (f x) (f y)
    mE  : (x y : Carrier1) → ObservableEquivalence projection1 x y → ObservableEquivalence projection2 (f x) (f y)
    mpi : (x : Carrier1) → ReflexiveObservableEquivalence projection2 (f (projection1 x)) (projection2 (f x))
open IsProjectionMorphism

projectionCompose : {Carrier1 Carrier2 Carrier3 : Set} → (Carrier2 → Carrier3) → (Carrier1 → Carrier2) → (Carrier1 → Carrier3)
projectionCompose g f = λ x → g (f x)

projectionMorphism-id : {Carrier1 : Set} (projection : Carrier1 → Carrier1) (structural : Carrier1 → Carrier1 → Set) → IsProjectionMorphism projection structural projection structural (λ x → x)
projectionMorphism-id projection structural = record
  { mR = λ x y h → h ; mE = λ x y h → h ; mpi = λ x → reflexiveObservableEquivalence-refl projection (projection x) }

projectionMorphism-composition : {Carrier1 Carrier2 Carrier3 : Set}
  (projection1 : Carrier1 → Carrier1) (structural1 : Carrier1 → Carrier1 → Set) (projection2 : Carrier2 → Carrier2) (structural2 : Carrier2 → Carrier2 → Set)
  (projection3 : Carrier3 → Carrier3) (structural3 : Carrier3 → Carrier3 → Set) (f : Carrier1 → Carrier2) (g : Carrier2 → Carrier3)
  → IsProjectionMorphism projection1 structural1 projection2 structural2 f → IsProjectionMorphism projection2 structural2 projection3 structural3 g
  → IsProjectionMorphism projection1 structural1 projection3 structural3 (projectionCompose g f)
projectionMorphism-composition {Carrier1} {Carrier2} {Carrier3} projection1 structural1 projection2 structural2 projection3 structural3 f g hf hg = record
  { mR  = λ x y h → mR hg (f x) (f y) (mR hf x y h)
  ; mE  = λ x y h → mE hg (f x) (f y) (mE hf x y h)
  ; mpi = λ x → reflexiveObservableEquivalence-trans projection3 (g (f (projection1 x))) (g (projection2 (f x))) (projection3 (g (f x)))
                  (step1 x) (mpi hg (f x)) }
  where
    step1 : (x : Carrier1) → ReflexiveObservableEquivalence projection3 (g (f (projection1 x))) (g (projection2 (f x)))
    step1 x with mpi hf x
    ... | inl e = inl (cong g e)
    ... | inr o = inr (mE hg (f (projection1 x)) (projection2 (f x)) o)

projectionMorphism-assoc : {Carrier1 Carrier2 Carrier3 Carrier4 : Set} (f : Carrier1 → Carrier2) (g : Carrier2 → Carrier3) (h : Carrier3 → Carrier4)
              → projectionCompose (projectionCompose h g) f ≡ projectionCompose h (projectionCompose g f)
projectionMorphism-assoc f g h = refl

projectionMorphism-id-left : {Carrier1 Carrier2 : Set} (f : Carrier1 → Carrier2) → projectionCompose (λ x → x) f ≡ f
projectionMorphism-id-left f = refl

projectionMorphism-id-right : {Carrier1 Carrier2 : Set} (f : Carrier1 → Carrier2) → projectionCompose f (λ x → x) ≡ f
projectionMorphism-id-right f = refl

-- ════════ R0.10 — Self-Application and Meta-Consistency ════════
-- R0.10.T1 (HOA-Self-Cons) / T2 (CRPT-Self-Cons): metatheorems about the spec's own dependency
-- DAG (foreshadow Rω.5/Rω.7) — self-application terminates (IsConvergent = 𝒰), unique fixpoint = the
-- root (R0.1.D1 / R1.1.D1) = CNF of everything, Class E.  Object-level shadows:
--   canonicalForm-eq-of-unique-fixpoint  : unique fixpoint ⇒ CNF = root;
--   selfConsistency-reaches-root : IsConvergent everywhere + unique fixpoint ⇒ everything reaches the root;
--   root-classE           : the root (fixpoint, non-trivial fiber) is Class E (via F=∅).
-- This completes R0: the universal projection framework is formalized R0.1–R0.10.

canonicalForm-eq-of-unique-fixpoint : {Carrier : Set} (projection : Carrier → Carrier) (x r f : Carrier)
                     → ReachesFixpoint projection x f → ((y : Carrier) → IsFixpoint projection y → y ≡ r) → f ≡ r
canonicalForm-eq-of-unique-fixpoint projection x r f hf hu = hu f (fst hf)

selfConsistency-reaches-root : {Carrier : Set} (projection : Carrier → Carrier) (r : Carrier)
                      → ((x : Carrier) → IsConvergent projection x) → ((y : Carrier) → IsFixpoint projection y → y ≡ r)
                      → (x : Carrier) → ReachesFixpoint projection x r
selfConsistency-reaches-root projection r hconv hu x with hconv x
... | (f , hf) = subst (λ w → ReachesFixpoint projection x w) (canonicalForm-eq-of-unique-fixpoint projection x r f hf hu) hf

root-classE : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier) (r : Carrier)
            → IsFixpoint projection r → StructuralHorizon projection r → R0-4.ClassE projection r
root-classE em projection r hfix hs = ( hfix , (R0-4.fixpoint-structuralHorizon-imp-kernelHorizon em projection r hfix hs , invariantHorizon-false-on-fixpoint projection r hfix) )

-- ── R0 — deferred-item registry (audit trail) ──
-- Every R0 Def/Thm/Lem/Cor is either formalized above or listed here as deferred-by-nature —
-- an instance/tower bridge authored at its π:=ρ_M home rank, or a metatheorem about logic /
-- the dependency DAG.  None is stubbed.
--   R0.1.T3  CRPT-Fiber      — instance bridge (π:=ρ_M) → R1/R2
--   R0.2.T2  Ax-Cov-U        — metatheorem; object kernel axiom-coverage-kernel done
--   R0.2.T3  CRPT-Aspects    — instance bridge → R1
--   R0.3.T4  H_I-SOL         — FOL/SOL metatheorem → R0.7
--   R0.3.T5  CRPT-Horiz      — instance bridge → R2
--   R0.4.T2  Six-Uniq        — minimality witnesses → authored with the instances
--   R0.4.T3  CRPT-Class      — instance bridge → R2.2
--   R0.5.T3  CRPT-InfDual    — instance/tower bridge → R6.9
--   R0.6.T2  CRPT-HV-Static  — instance/tower bridge → R6.9
--   R0.7.T1  SOL-Nec-U       — metatheorem; carriers convergent-iff-reachesFixpoint/persistent-iff-forall,
--                              detector invariantHorizon-false-on-fixpoint done
--   R0.7.T2  Finite-Collapse — finite-decidability metatheorem (imported)
--   R0.7.T3  CRPT-SOL        — instance bridge → R4
--   R0.8.T2  CRPT-SC         — instance bridge → R2/R5
--   R0.9.T2  CRPT-InstCat    — instance bridge (full subcategory) → R4
--   R0.10.T1/T2 HOA-Self-Cons & CRPT-Self-Cons — DAG metatheorems; shadows canonicalForm-eq-of-unique-fixpoint,
--                              selfConsistency-reaches-root, root-classE done; full facts → Rω.5/7

-- ════════════════════════════════════════════════════════════════════════════
-- RANK R1 — THE PROJECTION SUBSTRATE
-- ════════════════════════════════════════════════════════════════════════════

-- ## R1.1 — The Substrate.
-- R1.1.D1 (Sub): a substrate is a carrier with the reduction relation (written →_ρ), the
-- structural relation (written →_σ, including the reduction relation), and a topology (the R1.7
-- interface, deferred there).  Here: the relational core — normal forms, n-step / reflexive-
-- transitive reachability, divergence (D2–D5) — and the bisimulation theory (D6/D7 + L1/L2),
-- developed over an arbitrary observation labelling (all L1/L2 need).  The specific observation
-- labelling (R1.1.D8) and its well-definedness (R1.1.T1) depend on the projection operator (R1.8)
-- and the Observable Contract of PA-Prod (R1.2); assembled there.  (The labelling / bisimilarity /
-- projection-operator dependency is a forward-reference web — a simultaneous specification — not a
-- vicious circle.)  Bisimilarity is the union of all bisimulations, so IsBisimulation is made
-- polymorphic in the relation's universe level (members live one level below the union).

-- R1.1.D1 (Sub) — the substrate; the topology is the R1.7 interface.
record Substrate : Set₁ where
  field
    carrier    : Set
    reduction  : carrier → carrier → Set
    structural : carrier → carrier → Set
    inclusion  : (x y : carrier) → reduction x y → structural x y
    nonempty   : carrier

-- R1.1.D2 (NF) — a normal form has no successor under the reduction relation.
NormalForm : {Carrier : Set} (reduction : Carrier → Carrier → Set) (x : Carrier) → Set
NormalForm {Carrier} reduction x = ¬ (Σ Carrier (λ y → reduction x y))

-- R1.1.D3 (n-Step) — reachability in exactly n steps of the reduction relation.
ReductionInSteps : {Carrier : Set} (reduction : Carrier → Carrier → Set) → Nat → Carrier → Carrier → Set
ReductionInSteps reduction zero x y = x ≡ y
ReductionInSteps {Carrier} reduction (suc k) x y = Σ Carrier (λ z → reduction x z × ReductionInSteps reduction k z y)

-- R1.1.D4 (RT*) — reflexive-transitive reachability under the reduction relation.
ReductionReachable : {Carrier : Set} (reduction : Carrier → Carrier → Set) (x y : Carrier) → Set
ReductionReachable reduction x y = Σ Nat (λ n → ReductionInSteps reduction n x y)

-- step-indexed reachability is monotone under relation inclusion.
reductionInSteps-mono : {Carrier : Set} (reduction structural : Carrier → Carrier → Set)
  (h : (a b : Carrier) → reduction a b → structural a b)
  → (n : Nat) (x y : Carrier) → ReductionInSteps reduction n x y → ReductionInSteps structural n x y
reductionInSteps-mono reduction structural h zero x y hn = hn
reductionInSteps-mono {Carrier} reduction structural h (suc k) x y (z , (hz , hzy)) =
  z , (h x z hz , reductionInSteps-mono reduction structural h k z y hzy)

-- R1.1.D4 — the substrate inclusion lifts to reachability: →_ρ* ⊆ →_σ*.
reductionReachable-mono : {Carrier : Set} (reduction structural : Carrier → Carrier → Set)
  (h : (a b : Carrier) → reduction a b → structural a b)
  → (x y : Carrier) → ReductionReachable reduction x y → ReductionReachable structural x y
reductionReachable-mono reduction structural h x y (n , hn) = n , reductionInSteps-mono reduction structural h n x y hn

-- R1.1.D5 (Div) — x diverges: an infinite reduction sequence issues from x.
Diverges : {Carrier : Set} (reduction : Carrier → Carrier → Set) (x : Carrier) → Set
Diverges {Carrier} reduction x = Σ (Nat → Carrier) (λ s → (s zero ≡ x) × ((n : Nat) → reduction (s n) (s (suc n))))

-- R1.1.D6 (Bisim) — R is a bisimulation on the labelled system: observation-respecting, with
-- forward and backward transfer along the reduction relation.  Polymorphic in R's level.
IsBisimulation : {Carrier ObservableCodomain : Set} {ℓ : Level} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (R : Carrier → Carrier → Set ℓ) → Set ℓ
IsBisimulation {Carrier} reduction observation R =
    ((x y : Carrier) → R x y → observation x ≡ observation y)
  × (((x y x' : Carrier) → R x y → reduction x x' → Σ Carrier (λ y' → reduction y y' × R x' y'))
  ×  ((x y y' : Carrier) → R x y → reduction y y' → Σ Carrier (λ x' → reduction x x' × R x' y')))

-- R1.1.D7 (Bisim~) — bisimilarity is the union of all bisimulations.
Bisimilar : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (x y : Carrier) → Set₁
Bisimilar {Carrier} reduction observation x y =
  Σ (Carrier → Carrier → Set) (λ R → IsBisimulation reduction observation R × R x y)

-- R1.1.L1 (Bisim-Union) — bisimilarity is itself a bisimulation (the largest one).
bisimilarity-is-bisimulation : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) → IsBisimulation reduction observation (Bisimilar reduction observation)
bisimilarity-is-bisimulation reduction observation =
    (λ x y (R , (hR , hxy)) → fst hR x y hxy)
  , ( (λ x y x' (R , (hR , hxy)) hxx' →
         let r = fst (snd hR) x y x' hxy hxx'
         in fst r , (fst (snd r) , (R , (hR , snd (snd r)))))
    , (λ x y y' (R , (hR , hxy)) hyy' →
         let r = snd (snd hR) x y y' hxy hyy'
         in fst r , (fst (snd r) , (R , (hR , snd (snd r))))))

-- the identity relation is a bisimulation (reflexivity witness).
id-is-bisimulation : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) → IsBisimulation reduction observation (λ a b → a ≡ b)
id-is-bisimulation reduction observation =
    (λ x y h → cong observation h)
  , ( (λ x y x' h hxx' → x' , (subst (λ w → reduction w x') h hxx' , refl))
    , (λ x y y' h hyy' → y' , (subst (λ w → reduction w y') (sym h) hyy' , refl)))

-- the inverse of a bisimulation is a bisimulation (symmetry witness).
inverse-is-bisimulation : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (R : Carrier → Carrier → Set)
  → IsBisimulation reduction observation R → IsBisimulation reduction observation (λ a b → R b a)
inverse-is-bisimulation reduction observation R hR =
    (λ x y h → sym (fst hR y x h))
  , ( (λ x y x' h hxx' → snd (snd hR) y x x' h hxx')
    , (λ x y y' h hyy' → fst (snd hR) y x y' h hyy'))

-- the composition of two bisimulations is a bisimulation (transitivity witness).
composition-is-bisimulation : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (R1 R2 : Carrier → Carrier → Set)
  → IsBisimulation reduction observation R1 → IsBisimulation reduction observation R2
  → IsBisimulation reduction observation (λ a c → Σ Carrier (λ b → R1 a b × R2 b c))
composition-is-bisimulation {Carrier} reduction observation R1 R2 h1 h2 =
    (λ x z (b , (hab , hbc)) → trans (fst h1 x b hab) (fst h2 b z hbc))
  , ( (λ x z x' (b , (hab , hbc)) hxx' →
         let r1 = fst (snd h1) x b x' hab hxx'
             r2 = fst (snd h2) b z (fst r1) hbc (fst (snd r1))
         in fst r2 , (fst (snd r2) , (fst r1 , (snd (snd r1) , snd (snd r2)))))
    , (λ x z z' (b , (hab , hbc)) hzz' →
         let r2 = snd (snd h2) b z z' hbc hzz'
             r1 = snd (snd h1) x b (fst r2) hab (fst (snd r2))
         in fst r1 , (fst (snd r1) , (fst r2 , (snd (snd r1) , snd (snd r2))))))

-- R1.1.L2 (≈-Eq) — bisimilarity is reflexive, symmetric, transitive.
bisimilar-refl : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (x : Carrier) → Bisimilar reduction observation x x
bisimilar-refl reduction observation x = (λ a b → a ≡ b) , (id-is-bisimulation reduction observation , refl)

bisimilar-symm : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (x y : Carrier)
  → Bisimilar reduction observation x y → Bisimilar reduction observation y x
bisimilar-symm reduction observation x y (R , (hR , hxy)) =
  (λ a b → R b a) , (inverse-is-bisimulation reduction observation R hR , hxy)

bisimilar-trans : {Carrier ObservableCodomain : Set} (reduction : Carrier → Carrier → Set)
  (observation : Carrier → ObservableCodomain) (x y z : Carrier)
  → Bisimilar reduction observation x y → Bisimilar reduction observation y z → Bisimilar reduction observation x z
bisimilar-trans {Carrier} reduction observation x y z (R1 , (h1 , h1xy)) (R2 , (h2 , h2yz)) =
  (λ a c → Σ Carrier (λ b → R1 a b × R2 b c)) , (composition-is-bisimulation reduction observation R1 R2 h1 h2 , (y , (h1xy , h2yz)))

-- R1.1.D8 (Obs-Lab) + R1.1.T1 (Obs-Lab-WD): the specific observation labelling — the identity on
-- the fixpoints of the projection operator, the observable content of the projection step off them
-- — depends on the projection operator (R1.8) and the Observable Contract of PA-Prod (R1.2);
-- assembled there.  R1.1.R1–R5 are remarks (Two-Rel, Div-NotDet, Bisim-NotEq, Disc-Bisim,
-- Min-Interp), no separate formal content.  Not stubbed.

-- ## R1.2 — The Axiom System.
-- The six aspect-local projection axioms as profile predicates (an instance declares which it
-- satisfies, and at what scope — R1.5; not global truths).  PA-WN/Conf/FixNF/NWF/Prod are
-- commitments (predicates); PA-CoInd (Park's lemma) is the greatest-fixpoint coinduction principle,
-- proven here as a lattice fact.  Stated over the projection operator ρ_M (projection, R1.8) and the
-- reduction relation →_ρ.  PA-Bisim/PA-Reach are R1.3; PA-WN_top is R1.7.  As with bisimilarity, the
-- greatest fixpoint is a union of Set₀ post-fixpoints (so it lands in Set₁); the operator Φ is taken
-- level-polymorphic so it can also be applied to the union.

-- R1.2.Ax1 (PA-WN) — weak normalisation: every element has a terminating →_ρ-path to a normal form.
WeakNormalization : {Carrier : Set} (reduction : Carrier → Carrier → Set) → Set
WeakNormalization {Carrier} reduction =
  (x : Carrier) → Σ Carrier (λ y → ReductionReachable reduction x y × NormalForm reduction y)

-- R1.2.Ax2 (PA-Conf) — confluence (Church-Rosser): all →_ρ-paths from an element converge.
Confluence : {Carrier : Set} (reduction : Carrier → Carrier → Set) → Set
Confluence {Carrier} reduction =
  (x y1 y2 : Carrier) → ReductionReachable reduction x y1 → ReductionReachable reduction x y2
  → Σ Carrier (λ z → ReductionReachable reduction y1 z × ReductionReachable reduction y2 z)

-- R1.2.Ax3 (PA-FixNF) — fixpoints are normal forms: ρ_M(x) = x ↔ NF(x).  Forward unconditional (C1);
-- this axiom adds the converse.  When absent, only NF ⊆ Fix(ρ_M).
FixpointsAreNormalForms : {Carrier : Set} (projection : Carrier → Carrier) (reduction : Carrier → Carrier → Set) → Set
FixpointsAreNormalForms {Carrier} projection reduction =
  (x : Carrier) → IsFixpoint projection x ↔ NormalForm reduction x

-- R1.2.Ax4 (PA-NWF) — non-well-foundedness: some ρ_M-orbit never reaches a fixpoint (∞_M ≠ ∅).
NonWellFounded : {Carrier : Set} (projection : Carrier → Carrier) → Set
NonWellFounded {Carrier} projection = Σ Carrier (λ x → IsPersistent projection x)

-- R1.2.Ax6 (PA-Prod) — productivity: every non-fixpoint emits observable content at its ρ_M-successor,
-- over the pointed observable codomain (O_M, 0) of the Observable Contract.
Productivity : {Carrier ObservableCodomain : Set} (projection : Carrier → Carrier)
  (observable : Carrier → ObservableCodomain) (noContent : ObservableCodomain) → Set
Productivity {Carrier} projection observable noContent =
  (x : Carrier) → ¬ IsFixpoint projection x → ¬ (observable (projection x) ≡ noContent)

-- R1.2.R3 (Obs-Contract) OC-1 — every non-fixpoint is observable.  OC-2 → R3.
ObservableContractOC1 : {Carrier ObservableCodomain : Set} (projection : Carrier → Carrier)
  (observable : Carrier → ObservableCodomain) (noContent : ObservableCodomain) → Set
ObservableContractOC1 {Carrier} projection observable noContent =
  (y : Carrier) → ¬ IsFixpoint projection y → ¬ (observable y ≡ noContent)

-- R1.2.Ax5 (PA-CoInd) — a (cross-level) monotone operator on predicates over the carrier.
MonotoneOp : {Carrier : Set} (Φ : ∀ {ℓ} → (Carrier → Set ℓ) → (Carrier → Set ℓ)) → Setω
MonotoneOp {Carrier} Φ = ∀ {ℓ1 ℓ2} (P : Carrier → Set ℓ1) (Q : Carrier → Set ℓ2)
  → ((x : Carrier) → P x → Q x) → (x : Carrier) → Φ P x → Φ Q x

-- the greatest fixpoint of Φ — the union of all Set₀ Φ-post-fixpoints (Knaster-Tarski / Park).
GreatestFixpoint : {Carrier : Set} (Φ : ∀ {ℓ} → (Carrier → Set ℓ) → (Carrier → Set ℓ)) (x : Carrier) → Set₁
GreatestFixpoint {Carrier} Φ x = Σ (Carrier → Set) (λ P → ((y : Carrier) → P y → Φ P y) × P x)

-- R1.2.Ax5 (PA-CoInd), Park's lemma — every Φ-post-fixpoint is below the greatest fixpoint.
park-coinduction : {Carrier : Set} (Φ : ∀ {ℓ} → (Carrier → Set ℓ) → (Carrier → Set ℓ)) (P : Carrier → Set)
  → ((x : Carrier) → P x → Φ P x) → (x : Carrier) → P x → GreatestFixpoint Φ x
park-coinduction Φ P hP x hx = P , (hP , hx)

-- the greatest fixpoint is itself Φ-closed (a post-fixpoint), for monotone Φ.
greatestFixpoint-postfixed : {Carrier : Set} (Φ : ∀ {ℓ} → (Carrier → Set ℓ) → (Carrier → Set ℓ))
  → MonotoneOp Φ → (x : Carrier) → GreatestFixpoint Φ x → Φ (GreatestFixpoint Φ) x
greatestFixpoint-postfixed Φ hΦ x (P , (hP , hPx)) =
  hΦ P (GreatestFixpoint Φ) (λ y hy → P , (hP , hy)) x (hP x hPx)

-- R1.2.R1 (WN-vs-SN): PA-WN is weak (∃ terminating path), not strong (∀ paths terminate).  R1.2.R2
-- (Ax-NS): namespace discipline (commentary).  R1.2.R3 OC-2 and R1.2.R4 (Prod-SingleStep) → R3.

-- ## R1.3 — Universal Axioms.
-- The two aspect-universal orbit axioms (profile predicates).  PA-Bisim binds bisimilarity ≈ to
-- observable equivalence ≃_M.  PA-Reach gives every persistent orbit a canonically representable
-- asymptotic destination; its substrate-expressible recurrence realization (the ≈-class orbit is
-- eventually periodic onto a finite ρ_M-cycle of classes) is formalized here.  The topological
-- convergence face (ω_≈ over 𝒯, Reach-Top), Reach-Decomp, and the canonical persistent
-- representative CPer (via n_M / CFix / 𝒯) assemble at R1.7/R2; ≃_M itself is R1.12.

-- R1.3.Ax1 (PA-Bisim) — bisimulation congruence: bisimilarity refines observable equivalence.
BisimulationCongruence : {Carrier : Set} (bisimilar observableEquivalence : Carrier → Carrier → Set) → Set
BisimulationCongruence {Carrier} bisimilar observableEquivalence =
  (x y : Carrier) → bisimilar x y → observableEquivalence x y

-- the ≈-class orbit of x is eventually periodic: after a transient n it repeats with positive period p.
EventuallyPeriodic : {Carrier : Set} (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Set) (x : Carrier) → Set
EventuallyPeriodic {Carrier} projection bisimilar x =
  Σ Nat (λ n → Σ Nat (λ p → (0 < p) ×
    ((k : Nat) → bisimilar (iterate projection (n + p + k) x) (iterate projection (n + k) x))))

-- R1.3.Ax2 (PA-Reach), recurrence realization — every persistent orbit's ≈-class orbit is eventually
-- periodic onto a finite ρ_M-closed cycle of classes (its asymptotic destination ω_≈).
HorizonStabilization : {Carrier : Set} (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Set) → Set
HorizonStabilization {Carrier} projection bisimilar =
  (x : Carrier) → IsPersistent projection x → EventuallyPeriodic projection bisimilar x

-- a periodic recurrence gives eventual periodicity (transient 0) — a sanity witness.
eventuallyPeriodic-of-periodic : {Carrier : Set} (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Set)
  (x : Carrier) (p : Nat) (hp : 0 < p)
  (hper : (k : Nat) → bisimilar (iterate projection (p + k) x) (iterate projection k x))
  → EventuallyPeriodic projection bisimilar x
eventuallyPeriodic-of-periodic projection bisimilar x p hp hper = 0 , (p , (hp , hper))

-- R1.3 deferrals (cross-rank, not stubbed): PA-Reach full ω_≈ statement + the topological
-- convergence face Reach-Top (R1.3.T3) need 𝒯 (R1.7); Reach-Fin (R1.3.T2), Reach-Decomp (R1.3.T4),
-- and the canonical persistent representative CPer (R1.3.D1, via n_M / CFix) use the quotient ω-limit
-- machinery of R2.3; the aspect-aware observable equivalence ≃_M is R1.12.

-- ## R1.4 — Aspects and Canonicalization Modes.
-- Two orthogonal axes.  The aspect axis classifies an element by ρ_M-orbit fate — convergent ↓_M
-- (reaches Fix) / persistent ∞_M (never does); the R0.2 dichotomy at ρ_M, topology-free.  The mode
-- axis classifies the reach mechanism: recurrence (finitary — finite-depth iterate equality in the
-- ≈-quotient) and convergence (topological — a 𝒯-limit).  The recurrence mode is formalized here;
-- the convergence mode + full Mode-Comp coverage (R1.4.T1) + Nat-CC (R1.4.T2) assemble at R1.7/R1.9.

+-assoc : (a b c : Nat) → (a + b) + c ≡ a + (b + c)
+-assoc zero b c = refl
+-assoc (suc a) b c = cong suc (+-assoc a b c)

-- R1.4.D1 (Mode), aspect axis — convergent aspect ↓_M (= R0.2 ConvergentInSteps at ρ_M).
ConvergentAspect : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → Set
ConvergentAspect projection x = ConvergentInSteps projection x

-- R1.4.D1 (Mode), aspect axis — persistent aspect ∞_M (= R0.2 IsPersistent at ρ_M).
PersistentAspect : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → Set
PersistentAspect projection x = IsPersistent projection x

-- R1.4.T1 (Mode-Comp)(ii), aspect disjointness — ↓_M ∩ ∞_M = ∅.
aspect-disjoint : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
  → ConvergentAspect projection x → PersistentAspect projection x → ⊥
aspect-disjoint projection x hc hp = hp hc

-- R1.4.T1 (Mode-Comp), aspect exhaustiveness — 𝒰 = ↓_M ∪ ∞_M (classically).
aspect-exhaustive : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier) (x : Carrier)
  → ConvergentAspect projection x ⊎ PersistentAspect projection x
aspect-exhaustive em projection x = em (ConvergentInSteps projection x)

-- R1.4.D1 (Mode), recurrence (finitary) mode — finite-depth iterate equality in the ≈-quotient.
RecurrenceMode : {Carrier : Set} (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Set) (x : Carrier) → Set
RecurrenceMode projection bisimilar x = EventuallyPeriodic projection bisimilar x

-- R1.4.D1 (Mode) — on ↓_M recurrence applies: a convergent orbit is eventually constant at its
-- fixpoint (a recurrent 1-cycle), hence in the recurrence mode.
convergent-recurrence : {Carrier : Set} (projection : Carrier → Carrier) (bisimilar : Carrier → Carrier → Set)
  (brefl : (a : Carrier) → bisimilar a a) (x : Carrier)
  → ConvergentAspect projection x → RecurrenceMode projection bisimilar x
convergent-recurrence {Carrier} projection bisimilar brefl x (n , hn) = n , (1 , (s≤s z≤n , prf))
  where
    lhs : (k : Nat) → iterate projection (n + 1 + k) x ≡ iterate projection n x
    lhs k = trans (cong (λ m → iterate projection m x) (+-assoc n 1 k))
              (trans (iterate-add-l projection n (1 + k) x)
                     (iterate-fixpoint projection (iterate projection n x) hn (1 + k)))
    rhs : (k : Nat) → iterate projection (n + k) x ≡ iterate projection n x
    rhs k = trans (iterate-add-l projection n k x)
                  (iterate-fixpoint projection (iterate projection n x) hn k)
    prf : (k : Nat) → bisimilar (iterate projection (n + 1 + k) x) (iterate projection (n + k) x)
    prf k rewrite lhs k | rhs k = brefl (iterate projection n x)

-- R1.4 deferrals (cross-rank, not stubbed): the convergence (topological) mode + Mode-Comp (R1.4.T1)
-- full coverage (i)/(iii) need PA-WN/PA-Reach/PA-WN_top + 𝒯 (R1.7); Nat-CC (R1.4.T2) and the remarks
-- Nat-Reg (R1) / Inf-Dual-Expl (R2) assemble at R1.7/R1.9.  AOI analysis layer is R5.

-- ## R1.5 — Instance Axiom Profiles.
-- The scope/profile layer.  Most of R1.5 is organizational meta-structure; the substrate-expressible
-- cores are formalized: the scope-satisfaction predicate (Ax-Scope D1) and scoped orbit confluence
-- (SC-Orb D5) with its sufficiency for canonical-form uniqueness (Scope-Suf T2).  The profile
-- bookkeeping (LA_M D2, Ax-Profile D3, CRPT-Inst D4) and the finite-decidability metatheorem
-- (Prof-CC T1) are the R4 model-correspondence territory.

-- R1.5.D1 (Ax-Scope) — an axiom P holds at scope S when it holds on every element of S.
ScopedOn : {Carrier : Set} (P : Carrier → Set) (S : Carrier → Set) → Set
ScopedOn {Carrier} P S = (x : Carrier) → S x → P x

-- a globally-true axiom holds at every scope.
scopedOn-of-global : {Carrier : Set} (P : Carrier → Set) (h : (x : Carrier) → P x) (S : Carrier → Set)
  → ScopedOn P S
scopedOn-of-global P h S x _ = h x

-- an axiom with an empty scope holds vacuously.
scopedOn-vacuous : {Carrier : Set} (P : Carrier → Set) (S : Carrier → Set) (h : (x : Carrier) → ¬ S x)
  → ScopedOn P S
scopedOn-vacuous P S h x hx = ⊥-elim (h x hx)

-- R1.5.D5 (SC-Orb) — scoped confluence along ρ_M-orbits: the ρ_M-orbit meets the normal forms in at
-- most one element.  Strictly weaker than global confluence (PA-Conf).
ScopedConfluenceOrbit : {Carrier : Set} (projection : Carrier → Carrier) (reduction : Carrier → Carrier → Set) → Set
ScopedConfluenceOrbit {Carrier} projection reduction =
  (x : Carrier) (n m : Nat) → NormalForm reduction (iterate projection n x) → NormalForm reduction (iterate projection m x)
  → iterate projection n x ≡ iterate projection m x

-- R1.5.T2 (Scope-Suf) — scoped orbit confluence suffices for canonical-form uniqueness: if the
-- ρ_M-orbit of x reaches a normal form, that normal form is unique.
scope-sufficiency : {Carrier : Set} (projection : Carrier → Carrier) (reduction : Carrier → Carrier → Set)
  (hSC : ScopedConfluenceOrbit projection reduction) (x : Carrier)
  (h : Σ Nat (λ n → NormalForm reduction (iterate projection n x)))
  → Σ Carrier (λ f → (Σ Nat (λ n → (iterate projection n x ≡ f) × NormalForm reduction f))
                    × ((m : Nat) → NormalForm reduction (iterate projection m x) → iterate projection m x ≡ f))
scope-sufficiency projection reduction hSC x (n , hn) =
  iterate projection n x , ((n , (refl , hn)) , (λ m hm → hSC x m n hm hn))

-- R1.5 deferrals (meta / cross-rank, not stubbed): LA_M (D2), Ax-Profile (D3), CRPT-Inst (D4) are the
-- model-correspondence bookkeeping authored at R4; Prof-CC (R1.5.T1) is a finite-decidability
-- metatheorem; remarks R1-R5 are commentary.

-- ## R1.6 — Axiom Minimality and Independence.
-- Ax-Ind (R1.6.T1): each PA-* axiom is independent of the conjunction of the rest, witnessed by a
-- counterinstance failing it.  Substrate-expressible failure witnesses formalized here: M_WN, M_NWF,
-- M_Fix, M_Conf, M_Prod, M_Reach.  M_Bisim (needs ≈ and CFix, R2), M_ind for PA-WN_top (R1.7.T2), and
-- the full Ax-Ind metatheorem + No-Split (R1.6.R1) are at their home ranks.

-- M_WN (PA-WN independence) — the two-element ≈-cycle a →_ρ b →_ρ a has no normal form.
mWN-reduction : TwoPt → TwoPt → Set
mWN-reduction a b = b ≡ swap a
mWN-not-weakNormalization : ¬ WeakNormalization mWN-reduction
mWN-not-weakNormalization h with h t0
... | (y , (_ , hy)) = hy (swap y , refl)

-- M_NWF (PA-NWF independence) — a finite pure-WF system has no persistent element.
mNWF-projection : TwoPt → TwoPt
mNWF-projection _ = t0
mNWF-not-nonWellFounded : ¬ NonWellFounded mNWF-projection
mNWF-not-nonWellFounded (x , hx) = hx (1 , refl)

-- M_Fix (PA-FixNF independence) — a non-normal self-loop a →_ρ a with ρ_M(a) = a.
mFix-reduction : TwoPt → TwoPt → Set
mFix-reduction a b = (a ≡ t0) × (b ≡ t0)
mFix-not-fixpointsAreNormalForms : ¬ FixpointsAreNormalForms (λ x → x) mFix-reduction
mFix-not-fixpointsAreNormalForms h = fst (h t0) refl (t0 , (refl , refl))

-- M_Prod (PA-Prod independence) — a non-fixpoint whose ρ_M-successor carries no observable content.
mProd-projection : TwoPt → TwoPt
mProd-projection _ = t0
mProd-observable : TwoPt → TwoPt
mProd-observable _ = t0
mProd-not-productivity : ¬ Productivity mProd-projection mProd-observable t0
mProd-not-productivity h = h t1 (λ ()) refl

-- M_Conf (PA-Conf independence) — one element branching to two distinct normal forms.
record TrueR : Set where
  constructor trueR
data Conf3 : Set where
  cA cB1 cB2 : Conf3
mConf-reduction : Conf3 → Conf3 → Set
mConf-reduction cA cB1 = TrueR
mConf-reduction cA cB2 = TrueR
mConf-reduction _  _   = ⊥
mConf-reach-cA-cB1 : ReductionReachable mConf-reduction cA cB1
mConf-reach-cA-cB1 = 1 , (cB1 , (trueR , refl))
mConf-reach-cA-cB2 : ReductionReachable mConf-reduction cA cB2
mConf-reach-cA-cB2 = 1 , (cB2 , (trueR , refl))
mConf-reach-cB1 : (z : Conf3) → ReductionReachable mConf-reduction cB1 z → z ≡ cB1
mConf-reach-cB1 z (zero  , hn)            = sym hn
mConf-reach-cB1 z (suc k , (w , (hw , _))) = ⊥-elim hw
mConf-reach-cB2 : (z : Conf3) → ReductionReachable mConf-reduction cB2 z → z ≡ cB2
mConf-reach-cB2 z (zero  , hn)            = sym hn
mConf-reach-cB2 z (suc k , (w , (hw , _))) = ⊥-elim hw
mConf-not-confluence : ¬ Confluence mConf-reduction
mConf-not-confluence h with h cA cB1 cB2 mConf-reach-cA-cB1 mConf-reach-cA-cB2
... | (z , (h1 , h2)) = bad (trans (sym (mConf-reach-cB1 z h1)) (mConf-reach-cB2 z h2))
  where bad : cB1 ≡ cB2 → ⊥
        bad ()

-- M_Reach (PA-Reach independence) — successor on Nat; ≈-class orbit (≈ = equality) never eventually
-- periodic.
plus0 : (m : Nat) → m + 0 ≡ m
plus0 zero    = refl
plus0 (suc k) = cong suc (plus0 k)
suc-injective : {a b : Nat} → suc a ≡ suc b → a ≡ b
suc-injective refl = refl
n+suc≢n : (n q : Nat) → n + suc q ≡ n → ⊥
n+suc≢n zero    q ()
n+suc≢n (suc m) q eq = n+suc≢n m q (suc-injective eq)
0<p→suc : {p : Nat} → 0 < p → Σ Nat (λ p' → p ≡ suc p')
0<p→suc (s≤s {n = p'} _) = p' , refl
mReach-iterate : (j : Nat) → iterate suc j 0 ≡ j
mReach-iterate zero    = refl
mReach-iterate (suc k) = cong suc (mReach-iterate k)
mReach-persistent : IsPersistent suc 0
mReach-persistent (n , hn) = no-fix (iterate suc n 0) hn
  where no-fix : (m : Nat) → ¬ (suc m ≡ m)
        no-fix m ()
mReach-not-horizonStabilization : ¬ HorizonStabilization suc (_≡_)
mReach-not-horizonStabilization h with h 0 mReach-persistent
... | (n , (p , (hp , hper))) with 0<p→suc hp
...   | (p' , hpeq) = n+suc≢n n p' eq3
  where
    eq1 : (n + p + 0) ≡ (n + 0)
    eq1 = trans (sym (mReach-iterate (n + p + 0))) (trans (hper 0) (mReach-iterate (n + 0)))
    eq2 : (n + p) ≡ n
    eq2 = trans (sym (plus0 (n + p))) (trans eq1 (plus0 n))
    eq3 : (n + suc p') ≡ n
    eq3 = subst (λ q → (n + q) ≡ n) hpeq eq2

-- R1.6 deferrals (cross-rank / metatheorem, not stubbed): M_Bisim (needs ≈ and CFix, R2); M_ind for
-- PA-WN_top is WNtop-Ind (R1.7.T2); the full Ax-Ind (R1.6.T1) metatheorem + No-Split (R1.6.R1) are
-- the matrix bookkeeping.

-- ## R1.7 — The Substrate Topology.
-- The topology 𝒯 is modeled by its open-set predicate Open : (𝒰 → Set) → Set (so the definitions
-- live in Set₁).  TopSep (D1) is Hausdorff; Top-Lim (D2) is sequence convergence; TopSep-Uniq (T1)
-- — Hausdorff ⇒ unique limits — is proven.  PA-WN_top (Ax1) is a profile predicate; WNtop-Ind (T2)
-- is the M_ind independence witness.

-- nat helpers (max and ≤ facts) for the topology theorems.
maxN : Nat → Nat → Nat
maxN zero    m       = m
maxN (suc n) zero    = suc n
maxN (suc n) (suc m) = suc (maxN n m)
≤-maxN-l : (n m : Nat) → n ≤ maxN n m
≤-maxN-l zero    m       = z≤n
≤-maxN-l (suc n) zero    = ≤-refl (suc n)
≤-maxN-l (suc n) (suc m) = s≤s (≤-maxN-l n m)
≤-maxN-r : (n m : Nat) → m ≤ maxN n m
≤-maxN-r zero    m       = ≤-refl m
≤-maxN-r (suc n) zero    = z≤n
≤-maxN-r (suc n) (suc m) = s≤s (≤-maxN-r n m)
≤-suc-absurd : (n : Nat) → suc n ≤ n → ⊥
≤-suc-absurd zero    ()
≤-suc-absurd (suc n) (s≤s le) = ≤-suc-absurd n le

-- R1.7.D1 (TopSep) — Hausdorff (T2) separation.
Hausdorff : {Carrier : Set} (Open : (Carrier → Set) → Set) → Set₁
Hausdorff {Carrier} Open =
  (x y : Carrier) → ¬ (x ≡ y) → Σ (Carrier → Set) (λ U → Σ (Carrier → Set) (λ V →
    Open U × Open V × U x × V y × ((z : Carrier) → ¬ (U z × V z))))

-- R1.7.D2 (Top-Lim) — the sequence s converges to L.
Converges : {Carrier : Set} (Open : (Carrier → Set) → Set) (s : Nat → Carrier) (L : Carrier) → Set₁
Converges {Carrier} Open s L =
  (U : Carrier → Set) → Open U → U L → Σ Nat (λ N → (n : Nat) → N ≤ n → U (s n))

-- R1.7.T1 (TopSep-Uniq) — in a Hausdorff space limits are unique.
limit-unique : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) {Open : (Carrier → Set) → Set}
  → Hausdorff Open → {s : Nat → Carrier} {L1 L2 : Carrier}
  → Converges Open s L1 → Converges Open s L2 → L1 ≡ L2
limit-unique em haus {s} {L1} {L2} h1 h2 with em (L1 ≡ L2)
... | inl h = h
... | inr hne with haus L1 L2 hne
...   | (U , (V , (hU , (hV , (hUL , (hVL , hdisj)))))) with h1 U hU hUL | h2 V hV hVL
...     | (N1 , hN1) | (N2 , hN2) =
          ⊥-elim (hdisj (s (maxN N1 N2))
                    (hN1 (maxN N1 N2) (≤-maxN-l N1 N2) , hN2 (maxN N1 N2) (≤-maxN-r N1 N2)))

-- R1.7.Ax1 (PA-WN_top) — every persistent orbit converges to a 𝒯-limit (its CFix on ∞_M).
PAWNtop : {Carrier : Set} (Open : (Carrier → Set) → Set) (projection : Carrier → Carrier) → Set₁
PAWNtop {Carrier} Open projection =
  (x : Carrier) → IsPersistent projection x → Σ Carrier (λ L → Converges Open (λ n → iterate projection n x) L)

-- R1.7.T2 (WNtop-Ind) — M_ind = (Nat, succ, discrete topology): a persistent orbit with no 𝒯-limit.
mInd-open : (Nat → Set) → Set
mInd-open _ = TrueR
mInd-not-PAWNtop : ¬ PAWNtop mInd-open suc
mInd-not-PAWNtop h with h 0 mReach-persistent
... | (L , hL) with hL (λ z → z ≡ L) trueR refl
...   | (N , hN) = ≤-suc-absurd L (subst (λ q → suc L ≤ q) e hr)
  where
    e : maxN N (suc L) ≡ L
    e = trans (sym (mReach-iterate (maxN N (suc L)))) (hN (maxN N (suc L)) (≤-maxN-l N (suc L)))
    hr : suc L ≤ maxN N (suc L)
    hr = ≤-maxN-r N (suc L)

-- R1.7 deferrals (not stubbed): the topology 𝒯 is a free substrate parameter (Top-Inst R1.7.R1); the
-- convergence-mode realization on ∞_M (Reach-Top R1.3.T3, CFix as 𝒯-limit) lands at R1.8/R2.

-- ## R1.8 — The Reduction Strategy ρ_M.
-- The keystone: the projection operator packaged by its conditions over a substrate.  ρ_M (D1) has
-- C1 (Step-or-Fix) and C2 (bisimulation equivariance); C3 (idempotence on fixpoints) is automatic.
-- Proven: NF⊆Fix (T1, from C1), Fix=NF (T2, T1 + PA-FixNF), Fix-Stab (L1, = iterate-fixpoint),
-- C3-idem.  Rec-Proj (D4, CFix) = the R0 ReachesFixpoint map (uniqueness = reaches-unique).  The
-- depth-decrement of Dead-End (T3) and RP=Abs (T4, the Galois insertion) need d_M / ≤_ρ → R1.10.

-- R1.8.D1 (ρ_M) — the projection operator: a deterministic projection with C1 and C2.
record ProjectionOperator (Carrier : Set) : Set₁ where
  field
    po-reduction    : Carrier → Carrier → Set
    po-bisimilar    : Carrier → Carrier → Set
    po-projection   : Carrier → Carrier
    po-stepOrFix    : (x : Carrier) → po-reduction x (po-projection x) ⊎ ((po-projection x ≡ x) × NormalForm po-reduction x)
    po-equivariance : (x y : Carrier) → po-bisimilar x y → po-bisimilar (po-projection x) (po-projection y)
open ProjectionOperator

-- R1.8.T1 (NF⊆Fix) — every normal form is a ρ_M-fixpoint (from C1).
nf-subset-fix : {Carrier : Set} (S : ProjectionOperator Carrier) {x : Carrier}
  → NormalForm (po-reduction S) x → IsFixpoint (po-projection S) x
nf-subset-fix S {x} hnf with po-stepOrFix S x
... | inl hstep        = ⊥-elim (hnf (po-projection S x , hstep))
... | inr (hfix , _)   = hfix

-- R1.8.R3 (C3-Idem) — idempotence on fixpoints is automatic.
c3-idempotent : {Carrier : Set} (S : ProjectionOperator Carrier) {x : Carrier}
  → IsFixpoint (po-projection S) x → po-projection S (po-projection S x) ≡ po-projection S x
c3-idempotent S h = cong (po-projection S) h

-- R1.8.L1 (Fix-Stab) — fixpoints are ρ_M-stable.
fix-stable : {Carrier : Set} (S : ProjectionOperator Carrier) {x : Carrier}
  → IsFixpoint (po-projection S) x → (n : Nat) → iterate (po-projection S) n x ≡ x
fix-stable S {x} h n = iterate-fixpoint (po-projection S) x h n

-- R1.8.T2 (Fix=NF) — under PA-FixNF, fixpoints coincide with normal forms.
fix-eq-nf : {Carrier : Set} (S : ProjectionOperator Carrier)
  → FixpointsAreNormalForms (po-projection S) (po-reduction S)
  → (x : Carrier) → IsFixpoint (po-projection S) x ↔ NormalForm (po-reduction S) x
fix-eq-nf S paFixNF x = (fst (paFixNF x)) , (λ hnf → nf-subset-fix S hnf)

-- R1.8.D4 (Rec-Proj) — the canonical fixpoint map CFix(ρ_M) = the R0 ReachesFixpoint at ρ_M.
CanonicalForm : {Carrier : Set} (S : ProjectionOperator Carrier) (x f : Carrier) → Set
CanonicalForm S x f = ReachesFixpoint (po-projection S) x f
canonicalForm-unique : {Carrier : Set} (S : ProjectionOperator Carrier) {x f g : Carrier}
  → CanonicalForm S x f → CanonicalForm S x g → f ≡ g
canonicalForm-unique S {x} {f} {g} hf hg = reaches-unique (po-projection S) x f g hf hg

-- R1.8 deferrals (cross-rank, not stubbed): Dead-End (T3) depth-decrement and RP=Abs (T4, Galois
-- insertion) need d_M / ≤_ρ → R1.10; Obs-Lab (R1.1.D8) / Obs-Lab-WD (R1.1.T1) need the Observable
-- Contract codomain → assembled with the instances.

-- ## R1.9 — Aspect Partition.
-- The aspects ↓_M (ConvergentAspect) / ∞_M (PersistentAspect) are the R0.2 dichotomy at ρ_M (R1.4);
-- Part (T3) is the R1.4 exhaustiveness/disjointness.  New here: the lattice operators (Pre_ρ D1,
-- T^conv/T^pers D2, L-Mono L1) and the ρ_M-closure of each aspect (↓-Closed T1 = R0.2
-- convergent-closed, ∞-Closed T2).  WN-Tot (T4)/NWF-NE (T5) restate R1.2 predicates; Inf-Dual (T7) →
-- R6.9 tower bridge.

-- R1.9.D1 (Pre_ρ) — ρ-predecessor operator.
PreImage : {Carrier : Set} (projection : Carrier → Carrier) (X : Carrier → Set) (x : Carrier) → Set
PreImage projection X x = X (projection x)
-- R1.9.D2 (T^conv / T^pers) — aspect operators.
Tconv : {Carrier : Set} (projection : Carrier → Carrier) (X : Carrier → Set) (x : Carrier) → Set
Tconv projection X x = IsFixpoint projection x ⊎ PreImage projection X x
-- R1.9.D2 (T^pers): the persistent aspect operator (𝒰 ∖ Fix(π)) ∩ Pre_ρ(X) (greatest fixpoint ∞_M, R3.4.T1).
Tpers : {Carrier : Set} (projection : Carrier → Carrier) (X : Carrier → Set) (x : Carrier) → Set
Tpers projection X x = ¬ IsFixpoint projection x × PreImage projection X x

-- R1.9.L1 (L-Mono) — the aspect operators are monotone.
tconv-mono : {Carrier : Set} (projection : Carrier → Carrier) {X Y : Carrier → Set} (h : (z : Carrier) → X z → Y z)
  → (x : Carrier) → Tconv projection X x → Tconv projection Y x
tconv-mono projection h x (inl hf) = inl hf
tconv-mono projection h x (inr hp) = inr (h _ hp)
tpepo-mono : {Carrier : Set} (projection : Carrier → Carrier) {X Y : Carrier → Set} (h : (z : Carrier) → X z → Y z)
  → (x : Carrier) → Tpers projection X x → Tpers projection Y x
tpepo-mono projection h x (hnf , hp) = (hnf , h _ hp)

-- R1.9.T1 (↓-Closed) — the convergent aspect is ρ_M-closed (= R0.2 convergent-closed).
convergentAspect-closed : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier}
  → ConvergentAspect projection x → ConvergentAspect projection (projection x)
convergentAspect-closed projection {x} h = convergent-closed projection x h

-- if ρ_M(x) converges then so does x (one extra step).
conv-of-conv-projection : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier}
  → ConvergentInSteps projection (projection x) → ConvergentInSteps projection x
conv-of-conv-projection projection {x} (n , hn) =
  suc n , subst (IsFixpoint projection) (iterate-shift projection n x) hn

-- R1.9.T2 (∞-Closed) — the persistent aspect is ρ_M-closed.
persistentAspect-closed : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier}
  → PersistentAspect projection x → PersistentAspect projection (projection x)
persistentAspect-closed projection h hc = h (conv-of-conv-projection projection hc)

-- R1.9.T3 (Part) — the aspect partition 𝒰 = ↓_M ⊔ ∞_M: exhaustive and disjoint (R1.4).
aspect-partition : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier) (x : Carrier)
  → (ConvergentAspect projection x ⊎ PersistentAspect projection x)
    × (¬ (ConvergentAspect projection x × PersistentAspect projection x))
aspect-partition em projection x =
  (aspect-exhaustive em projection x) , (λ hpair → aspect-disjoint projection x (fst hpair) (snd hpair))

-- R1.9.T4 (WN-Tot) — PA-WN gives every element a terminating →_ρ-path (restates the axiom).
wn-total : {Carrier : Set} {reduction : Carrier → Carrier → Set} → WeakNormalization reduction
  → (x : Carrier) → Σ Carrier (λ y → ReductionReachable reduction x y × NormalForm reduction y)
wn-total hwn x = hwn x

-- R1.9.T5 (NWF-NE) — PA-NWF makes the persistent aspect non-empty (restates the axiom).
nwf-nonempty : {Carrier : Set} {projection : Carrier → Carrier} → NonWellFounded projection
  → Σ Carrier (λ x → PersistentAspect projection x)
nwf-nonempty hnwf = hnwf

-- R1.9 deferrals (tower bridge, not stubbed): Inf-Dual (R1.9.T7) → R6.9; the Asp-Strat (D3)
-- fixed-point characterization (↓_M = lfp T^conv, ∞_M = gfp T^pers) uses Tarski (L-Mono is its premise).

-- ## R1.10 — Derivation Height d_M.
-- ≤_ρ (D1) is ρ_M-reachability (a preorder, ≤ρ-PO L1); d_M (D2) is the derivation height = the R0.3
-- IsOrbitDepth at ρ_M.  d-WD (T1) = orbitDepth-unique, Depth-Dec (T2) = orbitDepth-step (discharges
-- the deferred R1.8 Dead-End depth-decrement), Fix-D0 (T3, fixpoints have depth 0).  RP=Abs (R1.8.T4)
-- is the order-theoretic packaging; its core is canonicalForm-unique + derivationHeight-step.

-- R1.10.D1 (≤_ρ) — the ρ_M-reachability preorder.
ReachableVia : {Carrier : Set} (projection : Carrier → Carrier) (x y : Carrier) → Set
ReachableVia projection x y = Σ Nat (λ n → iterate projection n x ≡ y)
-- R1.10.L1 (≤ρ-PO) — reflexivity and transitivity.
reachableVia-refl : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → ReachableVia projection x x
reachableVia-refl projection x = 0 , refl
reachableVia-trans : {Carrier : Set} (projection : Carrier → Carrier) {x y z : Carrier}
  → ReachableVia projection x y → ReachableVia projection y z → ReachableVia projection x z
reachableVia-trans projection {x} (n , hn) (m , hm) =
  (n + m) , trans (iterate-add-l projection n m x) (trans (cong (iterate projection m) hn) hm)

-- R1.10.D2 (d_M) — the derivation height = the R0.3 IsOrbitDepth at ρ_M.
DerivationHeight : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) (n : Nat) → Set
DerivationHeight projection x n = IsOrbitDepth projection x n
-- R1.10.T1 (d-WD) — well-defined (unique).
derivationHeight-unique : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier} {n m : Nat}
  → DerivationHeight projection x n → DerivationHeight projection x m → n ≡ m
derivationHeight-unique projection {x} {n} {m} hn hm = orbitDepth-unique projection x n m hn hm
-- R1.10.T2 (Depth-Dec) — strict depth decrease d_M(ρ_M x)=d_M(x)-1 (discharges R1.8 Dead-End depth).
derivationHeight-step : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier} {n : Nat}
  → DerivationHeight projection x (suc n) → DerivationHeight projection (projection x) n
derivationHeight-step projection {x} {n} h = orbitDepth-step projection x n h
-- R1.10.T3 (Fix-D0) — fixpoints have derivation height zero.
fixpoint-depth-zero : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier}
  → IsFixpoint projection x → DerivationHeight projection x 0
fixpoint-depth-zero projection h = h , (λ m ())

-- R1.10 deferrals (cross-rank, not stubbed): dM-Domain (R1.10.R2: d_M total exactly on ↓_M; persistent
-- counterpart n_M, R2.3.D10); RP=Abs Galois packaging (R1.8.T4) — core is canonicalForm-unique /
-- derivationHeight-step here.

-- ## R1.11 — Canonical Normal Form Map.
-- CFix(ρ_M) is the R0 ReachesFixpoint at ρ_M (= R1.8 CanonicalForm).  CNF-Ex (T1): convergent ⟹
-- reaches a fixpoint; under PA-FixNF that fixpoint is a normal form.  CNF-Uniq (T2, Church–Rosser for
-- ρ_M-orbits) = reaches-unique.  CNF-Stab (T3): the canonical form is stable (idempotent).  Abs=RP
-- (T4)/Abs-R0 (D2) are the abstraction-bridge restatement → R3/R4.

-- R1.11.T1 (CNF-Ex) — existence: every convergent element reaches a fixpoint (its canonical form).
cnf-existence : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier}
  → ConvergentInSteps projection x → Σ Carrier (λ f → ReachesFixpoint projection x f)
cnf-existence projection {x} (n , hn) = iterate projection n x , (hn , (n , refl))

-- under PA-FixNF, the canonical form is a normal form.
cnf-normalForm : {Carrier : Set} (projection : Carrier → Carrier) (reduction : Carrier → Carrier → Set)
  → FixpointsAreNormalForms projection reduction → {x f : Carrier}
  → ReachesFixpoint projection x f → NormalForm reduction f
cnf-normalForm projection reduction paFixNF {x} {f} h = fst (paFixNF f) (fst h)

-- R1.11.T2 (CNF-Uniq) — orbit-scoped uniqueness (Church–Rosser for ρ_M-orbits).
cnf-uniqueness : {Carrier : Set} (projection : Carrier → Carrier) {x f g : Carrier}
  → ReachesFixpoint projection x f → ReachesFixpoint projection x g → f ≡ g
cnf-uniqueness projection {x} {f} {g} hf hg = reaches-unique projection x f g hf hg

-- R1.11.T3 (CNF-Stab) — the canonical form is stable (it reaches itself; CFix idempotent).
cnf-stable : {Carrier : Set} (projection : Carrier → Carrier) {x f : Carrier}
  → ReachesFixpoint projection x f → ReachesFixpoint projection f f
cnf-stable projection h = fst h , (0 , refl)

-- R1.11 deferrals (cross-rank, not stubbed): Abs-R0 (R1.11.D2) and Abs=RP (R1.11.T4, abstraction =
-- recursive projection) restate CFix as the abstraction half of the Galois insertion (with RP=Abs
-- R1.8.T4); the observer/abstraction reading is developed at R3.1.

-- ## R1.12 — Normal-Form Fibers and Church-Rosser Equivalence.
-- NFC-NM (D1): the normal-form fiber over f = the set reaching f (= R0 InFiber at ρ_M).  ≃_M (D2,
-- Church–Rosser orbit equivalence) = the R0 ObservableEquivalence at ρ_M.  ≃-Eq (T1): ≃_M is a PER
-- (symmetric + transitive on 𝒰, reflexive exactly on the convergent domain — partial since CFix is
-- partial); reuses the R0 PER lemmas.  CNF=CR (T2)/Orb-Bic (L1), forward: ≃_M elements share a common
-- ρ_M-reduct.  Fibers are disjoint.

-- R1.12.D1 (NFC-NM) — the normal-form fiber over f.
NormalFormFiber : {Carrier : Set} (projection : Carrier → Carrier) (f x : Carrier) → Set
NormalFormFiber projection f x = ReachesFixpoint projection x f
-- R1.12.D2 (≃_M) — Church–Rosser orbit equivalence = R0 ObservableEquivalence at ρ_M.
ChurchRosserEquivalence : {Carrier : Set} (projection : Carrier → Carrier) (x y : Carrier) → Set
ChurchRosserEquivalence projection x y = ObservableEquivalence projection x y

-- R1.12.T1 (≃-Eq) — ≃_M is a PER (symmetric + transitive; reflexive on the convergent domain).
churchRosser-symm : {Carrier : Set} (projection : Carrier → Carrier) {x y : Carrier}
  → ChurchRosserEquivalence projection x y → ChurchRosserEquivalence projection y x
churchRosser-symm projection {x} {y} h = observableEquivalence-symm projection x y h
churchRosser-trans : {Carrier : Set} (projection : Carrier → Carrier) {x y z : Carrier}
  → ChurchRosserEquivalence projection x y → ChurchRosserEquivalence projection y z → ChurchRosserEquivalence projection x z
churchRosser-trans projection {x} {y} {z} hxy hyz = observableEquivalence-trans projection x y z hxy hyz
churchRosser-refl-of-convergent : {Carrier : Set} (projection : Carrier → Carrier) {x : Carrier}
  → IsConvergent projection x → ChurchRosserEquivalence projection x x
churchRosser-refl-of-convergent projection {x} h = observableEquivalence-refl-of-convergent projection x h

-- R1.12.T2 (CNF=CR) / L1 (Orb-Bic), forward — ≃_M elements share a common ρ_M-reduct.
churchRosser-common-reduct : {Carrier : Set} (projection : Carrier → Carrier) {x y : Carrier}
  → ChurchRosserEquivalence projection x y
  → Σ Carrier (λ z → ReachableVia projection x z × ReachableVia projection y z)
churchRosser-common-reduct projection (f , (hxf , hyf)) = f , (snd hxf , snd hyf)

-- R1.12 (NFC partition) — normal-form fibers are disjoint.
normalFormFiber-disjoint : {Carrier : Set} (projection : Carrier → Carrier) {f g x : Carrier}
  → NormalFormFiber projection f x → NormalFormFiber projection g x → f ≡ g
normalFormFiber-disjoint projection {f} {g} {x} hf hg = reaches-unique projection x f g hf hg

-- R1.12 deferrals (cross-rank, not stubbed): the reverse of Orb-Bic (L1) / full CNF=CR (T2) needs the
-- PA-Conf →_ρ/ρ_M-orbit linkage; the ∞_M (topological) reading of ≃_M uses the 𝒯-limit (R1.7) / ≃∞.

-- ## R1 — deferred-item registry (audit trail).
-- Every R1 Def/Thm/Lem/Cor is formalized above or listed here as deferred-by-nature (cross-rank
-- dependency or metatheorem, with home rank); none is stubbed.
--   R1.1.D8/T1    Obs-Lab / Obs-Lab-WD        — Observable Contract codomain → with the instances
--   R1.2.R1/R3/R4 WN-vs-SN, OC-2, Prod-SingleStep — non-det witness / PV step-weight → R3 / instances
--   R1.3.Ax2/D1   PA-Reach (full ω_≈), CPer   — recurrence core done; topological face + CPer → R2.3
--   R1.3.T2/T3/T4 Reach-Fin/Top/Decomp        — ω-limit machinery → R2.3 / R1.7 (convergence done)
--   R1.4.T1/T2    Mode-Comp (i)(iii), Nat-CC  — convergence-mode coverage (PA-WN_top) → R1.7/R1.9
--   R1.5.D2/D3/D4/T1  LA_M, Ax-Profile, CRPT-Inst, Prof-CC — model-correspondence bookkeeping → R4
--   R1.6          M_Bisim, full Ax-Ind, No-Split — ≈/CFix witness → R2; independence metatheorem
--   R1.7.R1       Top-Inst                    — 𝒯 a free substrate parameter (no obligation)
--   R1.8.T4       RP=Abs (Galois insertion)   — order packaging; core done (canonicalForm-unique)
--   R1.9.T7/D3    Inf-Dual, Asp-Strat lfp/gfp — tower duality → R6.9; Tarski characterization
--   R1.10.R2      dM-Domain, n_M              — persistent reachability depth → R2.3
--   R1.11.D2/T4   Abs-R0, Abs=RP              — abstraction / observer reading → R3.1
--   R1.12.L1/T2   Orb-Bic (reverse), CNF=CR (full) — →_ρ confluence linkage; ≃_M on ∞_M → R2.3

-- ════════ R2.1 — Orbit Signature and Horizon Predicates (CRPT instance, π := ρ_M) ════════
-- The CRPT horizon predicates are the universal R0.3 predicates at ρ_M: H_S (R2.1.D1) =
-- KernelHorizon (one-step kernel |ρ_M⁻¹(ρ_M x)|>1); H_I (R2.1.D2) = InvariantHorizon; H_O
-- (R2.1.D4) = DepthHorizon (d_M=1); ker(ρ_M,·) (R2.1.D3) = InKernel.  H_I-WD (R2.1.T2) =
-- invariantHorizon-well-defined (R0.3.T2) at ρ_M; d_M = IsOrbitDepth (= R1.10 DerivationHeight).
-- Authored: H_I-Dec (R2.1.C1), Sig-Dep (R2.1.T1), sig-Insuf (R2.1.R6).

-- KernelHorizon is constant on each one-step kernel: for z ∈ ker_π(x), H_K(x) ↔ H_K(z).
kernelHorizon-kernel-invariant : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier) (x z : Carrier)
  → InKernel projection x z → (KernelHorizon projection x ↔ KernelHorizon projection z)
kernelHorizon-kernel-invariant em projection x z hxz = (fwd , bwd)
  where
    fwd : KernelHorizon projection x → KernelHorizon projection z
    fwd (w , (hw , hwx)) with em (w ≡ z)
    ... | inl hwz = (x , (sym hxz , λ h → hwx (trans hwz (sym h))))
    ... | inr hwz = (w , (trans hw (sym hxz) , hwz))
    bwd : KernelHorizon projection z → KernelHorizon projection x
    bwd (w , (hw , hwz)) with em (w ≡ x)
    ... | inl hwx = (z , (hxz , λ h → hwz (trans hwx (sym h))))
    ... | inr hwx = (w , (trans hw hxz , hwx))

-- R2.1.C1 (H_I-Dec): the decision criterion — H_I determined by one-step-kernel depth-uniformity.
invariantHorizon-decision : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier) (x : Carrier)
  → InvariantHorizon projection x ↔ (KernelHorizon projection x × ((z : Carrier) → InKernel projection x z → (n : Nat) → IsOrbitDepth projection x n ↔ IsOrbitDepth projection z n))
invariantHorizon-decision {Carrier} em projection x = (fwd , bwd)
  where
    Dec : Set
    Dec = KernelHorizon projection x × ((z : Carrier) → InKernel projection x z → (n : Nat) → IsOrbitDepth projection x n ↔ IsOrbitDepth projection z n)
    fwd : InvariantHorizon projection x → Dec
    fwd (hk , hall) = (hk , λ z hz n → let (_ , hdep) = hall z hz in (snd (hdep n) , fst (hdep n)))
    bwd : Dec → InvariantHorizon projection x
    bwd (hk , hdep) = (hk , λ z hz →
      ( (let (kf , kb) = kernelHorizon-kernel-invariant em projection x z hz in (kb , kf))
      , (λ n → let (df , db) = hdep z hz n in (db , df)) ))

-- R2.1.T1 (Sig-Dep): the orbit signature determines the orbit depth.
signature-dependence : {Carrier : Set} (projection : Carrier → Carrier) (x y : Carrier) (n : Nat)
  → SameStructuralSignature projection x y → IsOrbitDepth projection x n → IsOrbitDepth projection y n
signature-dependence projection x y n (_ , hdep) hx = fst (hdep n) hx

-- ════════ R2.1.R6 (sig-Insuf) — the orbit signature is not a complete NFC invariant ════════
-- Two isomorphic depth-1 branch components with distinct fixpoints: Qa,Qa2 ↦ Qg (fixed),
-- Qc,Qc2 ↦ Qh (fixed).  Qa and Qc have the SAME signature (H_K=⊤, d_π=1) yet Qa ≄_M Qc.

data Pt6 : Set where
  Qa Qa2 Qg Qc Qc2 Qh : Pt6

qproj : Pt6 → Pt6
qproj Qa = Qg
qproj Qa2 = Qg
qproj Qg = Qg
qproj Qc = Qh
qproj Qc2 = Qh
qproj Qh = Qh

reachesFixpoint-Qa : ReachesFixpoint qproj Qa Qg
reachesFixpoint-Qa = (refl , (1 , refl))
reachesFixpoint-Qc : ReachesFixpoint qproj Qc Qh
reachesFixpoint-Qc = (refl , (1 , refl))

kernelHorizon-Qa : KernelHorizon qproj Qa
kernelHorizon-Qa = (Qa2 , (refl , λ ()))
kernelHorizon-Qc : KernelHorizon qproj Qc
kernelHorizon-Qc = (Qc2 , (refl , λ ()))

depth-Qa : IsOrbitDepth qproj Qa 1
depth-Qa = (refl , bound)
  where
    bound : (m : Nat) → m < 1 → ¬ IsFixpoint qproj (iterate qproj m Qa)
    bound zero _ = λ ()
    bound (suc k) (s≤s ())
depth-Qc : IsOrbitDepth qproj Qc 1
depth-Qc = (refl , bound)
  where
    bound : (m : Nat) → m < 1 → ¬ IsFixpoint qproj (iterate qproj m Qc)
    bound zero _ = λ ()
    bound (suc k) (s≤s ())

depth-Qa-iff : (n : Nat) → IsOrbitDepth qproj Qa n ↔ (n ≡ 1)
depth-Qa-iff n =
  ( (λ h → orbitDepth-unique qproj Qa n 1 h depth-Qa)
  , (λ e → subst (λ k → IsOrbitDepth qproj Qa k) (sym e) depth-Qa) )
depth-Qc-iff : (n : Nat) → IsOrbitDepth qproj Qc n ↔ (n ≡ 1)
depth-Qc-iff n =
  ( (λ h → orbitDepth-unique qproj Qc n 1 h depth-Qc)
  , (λ e → subst (λ k → IsOrbitDepth qproj Qc k) (sym e) depth-Qc) )

sameStructuralSignature-Qac : SameStructuralSignature qproj Qa Qc
sameStructuralSignature-Qac =
  ( ((λ _ → kernelHorizon-Qc) , (λ _ → kernelHorizon-Qa))
  , (λ n → ( (λ h → snd (depth-Qc-iff n) (fst (depth-Qa-iff n) h))
           , (λ h → snd (depth-Qa-iff n) (fst (depth-Qc-iff n) h)) )) )

-- R2.1.R6 (sig-Insuf): equal signature, distinct canonical form — Qa ≄_M Qc.
sameSignature-not-churchRosser : SameStructuralSignature qproj Qa Qc × ¬ ObservableEquivalence qproj Qa Qc
sameSignature-not-churchRosser = (sameStructuralSignature-Qac , contra)
  where
    qg≢qh : ¬ (Qg ≡ Qh)
    qg≢qh ()
    contra : ¬ ObservableEquivalence qproj Qa Qc
    contra (f , (haf , hcf)) =
      qg≢qh (trans (sym (reaches-unique qproj Qa f Qg haf reachesFixpoint-Qa))
                   (reaches-unique qproj Qc f Qh hcf reachesFixpoint-Qc))

-- ════════ R2.2 — Six-Class Horizon Partition (CRPT instance, π := ρ_M) ════════
-- The six-class partition (6-Part R2.2.T1, F=∅ R2.2.T2) is the universal Boolean stratification
-- (R0.4) at ρ_M with Q2 = KernelHorizon (H_S), Q3 = InvariantHorizon (H_I):
-- boolean-stratification-exhaustive + five-classes + disjoint-* + classF-empty (all generic over the
-- projection ⇒ the instance is by instantiation π := ρ_M; bridge CRPT-Class R0.4.T3).  Authored: the
-- occupancy — each non-empty class A–E is inhabited (Six-Uniq R0.4.T2), so only F is empty.

-- supporting horizon facts for the Pt4 witness (Pa,Pb ↦ Pc ↦ Pf):
Pt4-kernelHorizon-Pc : KernelHorizon pprojection Pc
Pt4-kernelHorizon-Pc = (Pf , (refl , λ ()))
Pt4-kernelHorizon-Pf : KernelHorizon pprojection Pf
Pt4-kernelHorizon-Pf = (Pc , (refl , λ ()))
Pt4-not-invariantHorizon-Pf : ¬ InvariantHorizon pprojection Pf
Pt4-not-invariantHorizon-Pf (_ , hall) = not-depth-Pc0 (snd (snd (hall Pc refl) 0) depth-Pf0)

-- R2.2 occupancy — Class A: a non-fixpoint with no one-step sibling (linear orbit Px → Py → Pz).
classA-inhabited : R0-4.ClassA qprojection Px
classA-inhabited = ((λ ()) , not-kernelHorizon-Px)
-- Class B: a non-fixpoint with distinguishable kernel-siblings (Pc).
classB-inhabited : R0-4.ClassB pprojection Pc
classB-inhabited = ((λ ()) , (Pt4-kernelHorizon-Pc , not-invariantHorizon-Pc))
-- Class C: a non-fixpoint with indistinguishable kernel-siblings (Pa).
classC-inhabited : R0-4.ClassC pprojection Pa
classC-inhabited = ((λ ()) , (kernelHorizon-Pa , invariantHorizon-Pa))
-- Class E: a fixpoint with distinguishable predecessors (Pf).
classE-inhabited : R0-4.ClassE pprojection Pf
classE-inhabited = (refl , (Pt4-kernelHorizon-Pf , Pt4-not-invariantHorizon-Pf))

-- Class D witness: the one-point system (a single isolated fixpoint).
data Pt1 : Set where
  pt1 : Pt1
oneproj : Pt1 → Pt1
oneproj pt1 = pt1
not-kernelHorizon-pt1 : ¬ KernelHorizon oneproj pt1
not-kernelHorizon-pt1 (pt1 , (_ , hwpt)) = hwpt refl
-- Class D: an isolated fixpoint (the one-point system).
classD-inhabited : R0-4.ClassD oneproj pt1
classD-inhabited = (refl , not-kernelHorizon-pt1)

-- ════════ R2.3 — Persistent Orbit Equivalence and the ω-Limit (π := ρ_M) ════════
-- The discrete ω-limit ω(π,x) (R2.3.D1 ω-Lim): the points the orbit visits infinitely often.  On ↓_M
-- it collapses to the canonical fixpoint — ω(π,x) = {CFix(x)} (Hybrid-TwoCanon R2.3.R1; engine
-- certify_convergent_omega_limit_is_canonical_fixpoint).  ≃∞ (R2.3.D7) is equality of ω-limit sets —
-- the kernel of the ω-limit map, hence a TOTAL equivalence (R2.3.T5 ≃∞-Eq), unlike the partial ≃_M
-- (R1.12.T1); on ↓_M the two agree.  Q∞_M (R2.3.D8) is the quotient by ≃∞.  SC-1..SC-4 / CNF∞ / n_M /
-- WF-NWF use the bisimulation/topology machinery (R1.3/R1.6/R1.7) and are deferred there.

-- small Nat facts (z≤n/s≤s order):
≤-suc : {m n : Nat} → m ≤ n → m ≤ suc n
≤-suc z≤n = z≤n
≤-suc (s≤s h) = s≤s (≤-suc h)
≤-add-l : (k n : Nat) → n ≤ k + n
≤-add-l zero n = ≤-refl n
≤-add-l (suc k) n = ≤-suc (≤-add-l k n)
≤→add : {k n : Nat} → k ≤ n → Σ Nat (λ j → n ≡ k + j)
≤→add {zero} {n} z≤n = (n , refl)
≤→add {suc k} {suc n} (s≤s h) with ≤→add h
... | (j , e) = (j , cong suc e)

-- R2.3.D1 (ω-Lim): p is visited infinitely often along the orbit of x.
InOmegaLimit : {Carrier : Set} → (Carrier → Carrier) → Carrier → Carrier → Set
InOmegaLimit projection x p = (N : Nat) → Σ Nat (λ n → (N ≤ n) × (iterate projection n x ≡ p))

-- the orbit at any later index past a reached fixpoint equals that fixpoint.
iterate-plus-const : {Carrier : Set} (projection : Carrier → Carrier) (x f : Carrier) (k : Nat)
  → IsFixpoint projection f → iterate projection k x ≡ f → (j : Nat) → iterate projection (k + j) x ≡ f
iterate-plus-const projection x f k hf hk j =
  trans (iterate-add-l projection k j x) (trans (cong (iterate projection j) hk) (iterate-fixpoint projection f hf j))

iterate-const-after-fixpoint : {Carrier : Set} (projection : Carrier → Carrier) (x f : Carrier) (k : Nat)
  → IsFixpoint projection f → iterate projection k x ≡ f → (n : Nat) → k ≤ n → iterate projection n x ≡ f
iterate-const-after-fixpoint projection x f k hf hk n hkn with ≤→add hkn
... | (j , e) = subst (λ m → iterate projection m x ≡ f) (sym e) (iterate-plus-const projection x f k hf hk j)

-- R2.3 (Hybrid-TwoCanon / convergent bridge): on a convergent orbit the discrete ω-limit is exactly
-- the canonical fixpoint.
omegaLimit-of-convergent : {Carrier : Set} (projection : Carrier → Carrier) (x f p : Carrier)
  → ReachesFixpoint projection x f → (InOmegaLimit projection x p ↔ (p ≡ f))
omegaLimit-of-convergent projection x f p (hf , (k , hk)) = (fwd , bwd)
  where
    fwd : InOmegaLimit projection x p → p ≡ f
    fwd hp with hp k
    ... | (n , (hkn , hn)) = trans (sym hn) (iterate-const-after-fixpoint projection x f k hf hk n hkn)
    bwd : p ≡ f → InOmegaLimit projection x p
    bwd refl N = (k + N , (≤-add-l k N , iterate-plus-const projection x f k hf hk N))

-- R2.3.D7 (≃∞): persistent orbit equivalence — same ω-limit set.
PersistentEquivalence : {Carrier : Set} → (Carrier → Carrier) → Carrier → Carrier → Set
PersistentEquivalence {Carrier} projection x y = (p : Carrier) → (InOmegaLimit projection x p ↔ InOmegaLimit projection y p)

-- R2.3.T5 (≃∞-Eq): ≃∞ is a TOTAL equivalence (reflexive everywhere, unlike the partial ≃_M).
persistentEquivalence-refl : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → PersistentEquivalence projection x x
persistentEquivalence-refl projection x p = ((λ h → h) , (λ h → h))
persistentEquivalence-symm : {Carrier : Set} (projection : Carrier → Carrier) (x y : Carrier)
  → PersistentEquivalence projection x y → PersistentEquivalence projection y x
persistentEquivalence-symm projection x y h p = (snd (h p) , fst (h p))
persistentEquivalence-trans : {Carrier : Set} (projection : Carrier → Carrier) (x y z : Carrier)
  → PersistentEquivalence projection x y → PersistentEquivalence projection y z → PersistentEquivalence projection x z
persistentEquivalence-trans projection x y z hxy hyz p =
  ((λ h → fst (hyz p) (fst (hxy p) h)) , (λ h → snd (hxy p) (snd (hyz p) h)))

-- R2.3.D1 (ω-Lim), AOI form (ω_≈): the ω-limit in the bisimulation quotient 𝒰/≈ — class C visited
-- infinitely often along the orbit of x up to bisimilarity.  The persistent-aspect ω-limit, distinct
-- from the discrete equality shadow InOmegaLimit: convergent orbits reach an actual fixpoint, persistent
-- ones only ever reach classes.
InOmegaLimitBisim : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Carrier → Set
InOmegaLimitBisim S x C = (N : Nat) → Σ Nat (λ n → (N ≤ n) × po-bisimilar S (iterate (po-projection S) n x) C)

-- R2.3.D7 (≃∞), AOI form: persistent orbit equivalence in the bisimulation quotient.
PersistentEquivalenceBisim : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Carrier → Set
PersistentEquivalenceBisim S x y = (C : _) → (InOmegaLimitBisim S x C ↔ InOmegaLimitBisim S y C)

persistentEquivalenceBisim-refl : {Carrier : Set} (S : ProjectionOperator Carrier) (x : Carrier)
  → PersistentEquivalenceBisim S x x
persistentEquivalenceBisim-refl S x C = ((λ h → h) , (λ h → h))
persistentEquivalenceBisim-symm : {Carrier : Set} (S : ProjectionOperator Carrier) (x y : Carrier)
  → PersistentEquivalenceBisim S x y → PersistentEquivalenceBisim S y x
persistentEquivalenceBisim-symm S x y h C = (snd (h C) , fst (h C))
persistentEquivalenceBisim-trans : {Carrier : Set} (S : ProjectionOperator Carrier) (x y z : Carrier)
  → PersistentEquivalenceBisim S x y → PersistentEquivalenceBisim S y z → PersistentEquivalenceBisim S x z
persistentEquivalenceBisim-trans S x y z hxy hyz C =
  ((λ h → fst (hyz C) (fst (hxy C) h)) , (λ h → snd (hxy C) (snd (hyz C) h)))

-- iterating from ρ_M(x) is iterating one step further from x.
iterate-projection-swap : {Carrier : Set} (S : ProjectionOperator Carrier) (n : Nat) (x : Carrier)
  → iterate (po-projection S) n (po-projection S x) ≡ iterate (po-projection S) (suc n) x
iterate-projection-swap S zero    x = refl
iterate-projection-swap S (suc k) x = cong (po-projection S) (iterate-projection-swap S k x)

-- the AOI ω-limit is shift-invariant: ρ_M(x) ≃∞ x — places the cycle point in its own co-kernel (R5.4).
inOmegaLimitBisim-shift : {Carrier : Set} (S : ProjectionOperator Carrier) (x C : Carrier)
  → InOmegaLimitBisim S (po-projection S x) C ↔ InOmegaLimitBisim S x C
inOmegaLimitBisim-shift S x C = (fwd , bwd)
  where
    fwd : InOmegaLimitBisim S (po-projection S x) C → InOmegaLimitBisim S x C
    fwd h N with h N
    ... | (n , (hn , hb)) =
      (suc n , (Pigeon.≤-trans hn (Pigeon.n≤sucn n) , subst (λ z → po-bisimilar S z C) (iterate-projection-swap S n x) hb))
    bwd : InOmegaLimitBisim S x C → InOmegaLimitBisim S (po-projection S x) C
    bwd h N with h (suc N)
    ... | (suc m , (s≤s hm , hb)) =
      (m , (hm , subst (λ z → po-bisimilar S z C) (sym (iterate-projection-swap S m x)) hb))

-- R2.3.D7 (≃∞), ↓_M coincidence: convergent elements reaching the same fixpoint are ≃∞.
persistentEquivalence-of-convergent : {Carrier : Set} (projection : Carrier → Carrier) (x y f : Carrier)
  → ReachesFixpoint projection x f → ReachesFixpoint projection y f → PersistentEquivalence projection x y
persistentEquivalence-of-convergent projection x y f hx hy p =
  ( (λ h → snd (omegaLimit-of-convergent projection y f p hy) (fst (omegaLimit-of-convergent projection x f p hx) h))
  , (λ h → snd (omegaLimit-of-convergent projection x f p hx) (fst (omegaLimit-of-convergent projection y f p hy) h)) )

-- R2.3.D2 (SC-1): ω-limit bisimulation fixation — from some N on, every iterate is bisimilar to the
-- iterate at N (orbit trace eventually class-constant; ω-limit a singleton).
satisfies-SC1 : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Set
satisfies-SC1 S x =
  Σ Nat (λ N → (n : Nat) → N ≤ n → po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) N x))

-- R2.3.D5 (SC-4): finite symbolic orbit (|{[ρ_M^n(x)]_≈}| < ∞) — every iterate is bisimilar to one of
-- the first N+1 iterates.
satisfies-SC4 : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Set
satisfies-SC4 S x =
  Σ Nat (λ N → (n : Nat) → Σ Nat (λ k → (k ≤ N) × po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) k x)))

-- le-totality on Nat (generic helper for SC-1 ⟹ SC-4).
≤-total : (a b : Nat) → (a ≤ b) ⊎ (b ≤ a)
≤-total zero    b       = inl z≤n
≤-total (suc a) zero    = inr z≤n
≤-total (suc a) (suc b) with ≤-total a b
... | inl a≤b = inl (s≤s a≤b)
... | inr b≤a = inr (s≤s b≤a)

-- R2.3 (SC-1 ⟹ SC-4, a fortiori): eventually class-constant ⟹ finitely many classes.
satisfiesSC1-imp-satisfiesSC4 : {Carrier : Set} (S : ProjectionOperator Carrier)
  → ((a : Carrier) → po-bisimilar S a a)
  → {x : Carrier} → satisfies-SC1 S x → satisfies-SC4 S x
satisfiesSC1-imp-satisfiesSC4 S hrefl {x} (N , hN) = N , go
  where
    go : (n : Nat) → Σ Nat (λ k → (k ≤ N) × po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) k x))
    go n with ≤-total n N
    ... | inl n≤N = n , (n≤N , hrefl _)
    ... | inr N≤n = N , (≤-refl N , hN n N≤n)

-- additive ≤ helpers (local — the R5.3 nat kit is defined later; these keep CNF∞ at its R2.3 home).
n≤n+m : (n m : Nat) → n ≤ n + m
n≤n+m zero    m = z≤n
n≤n+m (suc n) m = s≤s (n≤n+m n m)

m≤n+m : (n m : Nat) → m ≤ n + m
m≤n+m zero    m = ≤-refl m
m≤n+m (suc n) m = Pigeon.≤-trans (m≤n+m n m) (Pigeon.n≤sucn (n + m))

-- R2.3.D6 (CNF∞-Def): the persistent canonical form for SC-1 elements — the unique bisimulation class in
-- the ω-limit ω_≈(x).  c is the CNF∞ candidate iff it lies in the AOI ω-limit (InOmegaLimitBisim); under
-- SC-1 this class is unique (T4) and a ρ̄_M-fixpoint (T3).
IsCanonicalOrbitInvariant : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Carrier → Set
IsCanonicalOrbitInvariant S x c = InOmegaLimitBisim S x c

-- R2.3.T3 (CNF∞-Ex): every SC-1 element has a CNF∞ class — the eventual stable class [ρ_M^N(x)]_≈, in the
-- ω-limit and a ρ̄_M-fixpoint (ρ_M(c) ≈ c).
satisfiesSC1-canonicalOrbitInvariant-exists : {Carrier : Set} (S : ProjectionOperator Carrier) {x : Carrier}
  → satisfies-SC1 S x
  → Σ Carrier (λ c → IsCanonicalOrbitInvariant S x c × po-bisimilar S (po-projection S c) c)
satisfiesSC1-canonicalOrbitInvariant-exists S {x} (N , hN) =
  ( iterate (po-projection S) N x
  , ( (λ N' → (N + N' , (m≤n+m N N' , hN (N + N') (n≤n+m N N'))))
    , hN (suc N) (Pigeon.n≤sucn N) ) )

-- R2.3.T4 (CNF∞-Uniq): under SC-1 any two ω-limit classes coincide up to bisimilarity, so CNF∞ is unique.
canonicalOrbitInvariant-unique : {Carrier : Set} (S : ProjectionOperator Carrier)
  → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
  → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
  → {x c c' : Carrier} → satisfies-SC1 S x
  → IsCanonicalOrbitInvariant S x c → IsCanonicalOrbitInvariant S x c' → po-bisimilar S c c'
canonicalOrbitInvariant-unique S hsymm htrans {x} {c} {c'} (N , hN) hc hc' with hc N | hc' N
... | (n , (hn , hbn)) | (m , (hm , hbm)) =
  htrans c (iterate (po-projection S) N x) c'
    (htrans c (iterate (po-projection S) n x) (iterate (po-projection S) N x) (hsymm _ _ hbn) (hN n hn))
    (htrans (iterate (po-projection S) N x) (iterate (po-projection S) m x) c' (hsymm _ _ (hN m hm)) hbm)

-- Generic helper (first used by SC4-EP below; reused at R5): bisimulation-equivariance (C2, R1.8.D1)
-- lifts along iteration.
bisimilar-iterate : {Carrier : Set} (S : ProjectionOperator Carrier) {x y : Carrier}
  → po-bisimilar S x y
  → (n : Nat) → po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) n y)
bisimilar-iterate S h zero    = h
bisimilar-iterate S h (suc k) = po-equivariance S _ _ (bisimilar-iterate S h k)

-- Generic helper (first used by SC4-EP below; reused at R5): π^k ∘ π^m = π^(k+m).
iterate-compose : {Carrier : Set} (projection : Carrier → Carrier) (k m : Nat) (x : Carrier)
  → iterate projection k (iterate projection m x) ≡ iterate projection (k + m) x
iterate-compose projection zero    m x = refl
iterate-compose projection (suc j) m x = cong projection (iterate-compose projection j m x)

-- Nat helpers for the bounded search (clean primitive inductions).
+1≡suc : (n : Nat) → n + 1 ≡ suc n
+1≡suc zero    = refl
+1≡suc (suc n) = cong suc (+1≡suc n)

<-add-suc : (a b : Nat) → a < a + suc b
<-add-suc zero    b = s≤s z≤n
<-add-suc (suc a) b = s≤s (<-add-suc a b)

add-suc-shift : (a b : Nat) → a + suc b ≡ suc a + b
add-suc-shift zero    b = refl
add-suc-shift (suc a) b = cong suc (add-suc-shift a b)

-- difference witnesses (no subtraction / no +-comm): a ≤ b gives the gap as a sum.
≤→diff : {a b : Nat} → a ≤ b → Σ Nat (λ d → b ≡ a + d)
≤→diff {zero} {b} z≤n = (b , refl)
≤→diff (s≤s h) = let (d , hd) = ≤→diff h in (d , cong suc hd)

<→diff : {a b : Nat} → a < b → Σ Nat (λ p → (1 ≤ p) × (b ≡ a + p))
<→diff {a} {b} hab with ≤→diff hab
... | (d , hd) = (suc d , (s≤s z≤n , trans hd (sym (add-suc-shift a d))))

≤≠→< : {a b : Nat} → a ≤ b → ¬ (a ≡ b) → suc a ≤ b
≤≠→< {a} {b} hab hne with <-trichotomy a b
... | inl a<b       = a<b
... | inr (inl a≡b) = ⊥-elim (hne a≡b)
... | inr (inr b<a) = ⊥-elim (Pigeon.n≮n b (Pigeon.≤-trans b<a hab))

-- Bounded search via a decision procedure (choice-free representative map for SC4-EP).
boundedSearchD : {Q : Nat → Set} (dec : (k : Nat) → Q k ⊎ ¬ Q k) (start fuel : Nat) → Nat
boundedSearchD dec start zero    = start
boundedSearchD dec start (suc f) with dec start
... | inl _ = start
... | inr _ = boundedSearchD dec (suc start) f

boundedSearchD-finds : {Q : Nat → Set} (dec : (k : Nat) → Q k ⊎ ¬ Q k) (fuel start : Nat)
  → Σ Nat (λ k → (start ≤ k) × ((k < start + fuel) × Q k))
  → Q (boundedSearchD dec start fuel) × (boundedSearchD dec start fuel < start + fuel)
boundedSearchD-finds dec zero start (k , (hsk , (hkf , _))) =
  ⊥-elim (Pigeon.n≮n k (Pigeon.≤-trans (subst (λ z → k < z) (plus0 start) hkf) hsk))
boundedSearchD-finds {Q} dec (suc f) start (k , (hsk , (hkf , hqk))) with dec start
... | inl qs  = (qs , <-add-suc start f)
... | inr nqs =
  ( fst rec , subst (λ z → boundedSearchD dec (suc start) f < z) (sym (add-suc-shift start f)) (snd rec) )
  where
    rec : Q (boundedSearchD dec (suc start) f) × (boundedSearchD dec (suc start) f < suc start + f)
    rec = boundedSearchD-finds dec f (suc start)
            (k , (≤≠→< hsk (λ he → nqs (subst Q (sym he) hqk))
                 , (subst (λ z → k < z) (add-suc-shift start f) hkf , hqk)))

-- R2.3.T1 (SC4-EP): a finite symbolic orbit is eventually periodic.  Decidable ≈ gives the
-- representative-index map rep n (least k ≤ N with ρ^n x ≈ ρ^k x) by bounded search; pigeonhole on rep
-- over {0..N+1} yields a collision ρ^a x ≈ ρ^b x (a<b≤N+1), and C2-equivariance propagates it to a period
-- from index a (∀ n, ρ^(n+a) x ≈ ρ^(n+b) x).  em + decidable ≈ = the constructive form of the classical
-- pigeonhole.
satisfiesSC4-eventually-periodic : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
  → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
  → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
  → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
  → {x : Carrier} → satisfies-SC4 S x
  → Σ Nat (λ a → Σ Nat (λ b → (a < b)
      × ((n : Nat) → po-bisimilar S (iterate (po-projection S) (n + a) x) (iterate (po-projection S) (n + b) x))))
satisfiesSC4-eventually-periodic {Carrier} em S decBisim htrans hsymm {x} (N , hN) =
  helper (Pigeon.pigeonhole em N rep (λ i _ → fst (hrep i)))
  where
    decn : (n k : Nat) → po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) k x)
                       ⊎ ¬ po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) k x)
    decn n k = decBisim (iterate (po-projection S) n x) (iterate (po-projection S) k x)
    rep : Nat → Nat
    rep n = boundedSearchD (decn n) 0 (N + 1)
    hrep : (n : Nat) → (rep n ≤ N)
                     × po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) (rep n) x)
    hrep n with hN n
    ... | (k , (hkN , hk)) =
      ( Pigeon.≤-unsuc (subst (λ z → suc (rep n) ≤ z) (+1≡suc N) (snd cor))
      , fst cor )
      where
        cor : po-bisimilar S (iterate (po-projection S) n x) (iterate (po-projection S) (rep n) x)
            × (rep n < 0 + (N + 1))
        cor = boundedSearchD-finds (decn n) (N + 1) 0
                (k , (z≤n , (subst (λ z → k < z) (sym (+1≡suc N)) (s≤s hkN) , hk)))
    helper : Σ Nat (λ a → Σ Nat (λ b → (a < b) × ((b ≤ suc N) × (rep a ≡ rep b))))
           → Σ Nat (λ a → Σ Nat (λ b → (a < b)
               × ((n : Nat) → po-bisimilar S (iterate (po-projection S) (n + a) x) (iterate (po-projection S) (n + b) x))))
    helper (a , (b , (hab , (hbN , hgab)))) = (a , (b , (hab , go)))
      where
        hcol : po-bisimilar S (iterate (po-projection S) a x) (iterate (po-projection S) b x)
        hcol = htrans _ _ _
          (subst (λ z → po-bisimilar S (iterate (po-projection S) a x) (iterate (po-projection S) z x)) hgab (snd (hrep a)))
          (hsymm _ _ (snd (hrep b)))
        go : (n : Nat) → po-bisimilar S (iterate (po-projection S) (n + a) x) (iterate (po-projection S) (n + b) x)
        go n =
          subst (λ w → po-bisimilar S w (iterate (po-projection S) (n + b) x)) (iterate-compose (po-projection S) n a x)
            (subst (λ w → po-bisimilar S (iterate (po-projection S) n (iterate (po-projection S) a x)) w) (iterate-compose (po-projection S) n b x)
              (bisimilar-iterate S hcol n))

-- ## R2 — deferred-item registry (audit trail).
-- Every R2 item is formalized above or deferred-by-nature (instance bridge discharged by
-- instantiation, or cross-rank topology/bisimulation/quotient/tower dependency); none is stubbed.
--   R0.3.T5 CRPT-Horiz, R0.4.T3 CRPT-Class — instance bridges (π := ρ_M): discharged by instantiation
--                                            (R0.3/R0.4 predicates generic ⇒ KernelHorizon/InvariantHorizon/
--                                            Class* ARE the CRPT H_S/H_I/six-class at ρ_M, R2.1/R2.2).
--   R2.1.D5  sig_M native form           — (H_K,d) core = SameStructuralSignature; ∞-form (trace tail) → R5.
--   R2.1.D6  HP horizon profile          — components done; packaged profile → R3.1 observer triple.
--   R2.3.D2–D5 SC-1..SC-4                 — the SC-2/SC-3 topological faces (SC-1/SC-4 are formalized above).
--   R2.3.D8  Q∞_M                        — persistent quotient → quotient construction (R3/R4).
--   R2.3.D10 n_M reachability depth      — persistent depth → R1.10.R2 dM-Domain.
--   R2.3.T9  WF-NWF-Dual                 — graded WF/NWF duality → R5.4.
--   R2.2.R4  Fstar-Distinct              — NWF class F* (persistent 12-class) → R5/R6.

-- ════════ R3.1 — The Observable Triple (π := ρ_M) ════════
-- 𝒪(x) = (PV(x), H(x), D(x)) (R3.1.D5 Obs-Triple; engine ObserverTriple/observe) reads off prior
-- structure — no new axiom (R3.1.T1 Obs-Const, discharged by construction).  PV (R3.1.D2 PV-Obs),
-- unweighted (w≡1, V=(ℕ,+,0)) = orbit length = IsOrbitDepth (engine observe_length); H (R3.1.D3 HC-Obs)
-- = six-class label (R2.2), coords IsFixpoint/KernelHorizon/InvariantHorizon; D (R3.1.D4 AD-Obs) =
-- aspect discriminator {WF,NWF} = IsConvergent/IsPersistent (R1.9; engine aspect_discriminator).
-- SameObservable (R3.1.R3 Disc-Obs) = kernel of 𝒪.  𝒪 strictly finer than ≃_M: only D is ≃_M-invariant
-- (aspect-churchRosser-invariant); PV/H separate within a ≃_M class (observer-refines-churchRosser).
-- Behav-F (D1) + Obs-Nat (T2)/Obs-Pres (T3) need homomorphisms (R4), deferred; Prod-Conn/Coal-Term commentary.

-- R3.1.D2 (PV-Obs), unweighted: PV(orbit(x)) = orbit length = IsOrbitDepth.
PathValuation : {Carrier : Set} → (Carrier → Carrier) → Carrier → Nat → Set
PathValuation projection x n = IsOrbitDepth projection x n
-- R3.1.D4 (AD-Obs): aspect discriminator, WF half (NWF = IsPersistent).
AspectWF : {Carrier : Set} → (Carrier → Carrier) → Carrier → Set
AspectWF projection x = IsConvergent projection x
-- R3.1.D3 (HC-Obs): same six-class horizon label (agree on Q1/Q2/Q3).
SameHorizonClass : {Carrier : Set} → (Carrier → Carrier) → Carrier → Carrier → Set
SameHorizonClass projection x y =
  (IsFixpoint projection x ↔ IsFixpoint projection y)
  × ((KernelHorizon projection x ↔ KernelHorizon projection y)
     × (InvariantHorizon projection x ↔ InvariantHorizon projection y))
-- R3.1.D5 (Obs-Triple)/R3.1.R3 (Disc-Obs): observational indiscernibility (kernel of 𝒪).
SameObservable : {Carrier : Set} → (Carrier → Carrier) → Carrier → Carrier → Set
SameObservable projection x y =
  ((n : Nat) → PathValuation projection x n ↔ PathValuation projection y n)
  × (SameHorizonClass projection x y × (AspectWF projection x ↔ AspectWF projection y))

-- R3.1.R3 (Disc-Obs): SameObservable is an equivalence relation.
sameObservable-refl : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → SameObservable projection x x
sameObservable-refl projection x =
  ( (λ n → ((λ h → h) , (λ h → h)))
  , ( (((λ h → h) , (λ h → h)) , (((λ h → h) , (λ h → h)) , ((λ h → h) , (λ h → h))))
    , ((λ h → h) , (λ h → h)) ) )
sameObservable-symm : {Carrier : Set} (projection : Carrier → Carrier) (x y : Carrier) → SameObservable projection x y → SameObservable projection y x
sameObservable-symm projection x y (hpv , ((hf , (hk , hi)) , ha)) =
  ( (λ n → (snd (hpv n) , fst (hpv n)))
  , ( ((snd hf , fst hf) , ((snd hk , fst hk) , (snd hi , fst hi)))
    , (snd ha , fst ha) ) )
sameObservable-trans : {Carrier : Set} (projection : Carrier → Carrier) (x y z : Carrier) → SameObservable projection x y → SameObservable projection y z → SameObservable projection x z
sameObservable-trans projection x y z (p1 , ((f1 , (k1 , i1)) , a1)) (p2 , ((f2 , (k2 , i2)) , a2)) =
  ( (λ n → ((λ h → fst (p2 n) (fst (p1 n) h)) , (λ h → snd (p1 n) (snd (p2 n) h))))
  , ( ( ((λ h → fst f2 (fst f1 h)) , (λ h → snd f1 (snd f2 h)))
      , ( ((λ h → fst k2 (fst k1 h)) , (λ h → snd k1 (snd k2 h)))
        , ((λ h → fst i2 (fst i1 h)) , (λ h → snd i1 (snd i2 h))) ) )
    , ((λ h → fst a2 (fst a1 h)) , (λ h → snd a1 (snd a2 h))) ) )

-- R3.1.D5 (Obs-Triple), invariance: the aspect D is ≃_M-invariant (≃_M does not cross aspects).
aspect-churchRosser-invariant : {Carrier : Set} (projection : Carrier → Carrier) (x y : Carrier) → ObservableEquivalence projection x y → (AspectWF projection x ↔ AspectWF projection y)
aspect-churchRosser-invariant projection x y (f , (hxf , hyf)) = ((λ _ → (f , hyf)) , (λ _ → (f , hxf)))

-- path-valuation witnesses on the linear orbit Px → Py → Pz: PV(Px)=2, PV(Py)=1.
Pt3-depth-Px : IsOrbitDepth qprojection Px 2
Pt3-depth-Px = (refl , bound)
  where
    bound : (m : Nat) → m < 2 → ¬ IsFixpoint qprojection (iterate qprojection m Px)
    bound zero _ = λ ()
    bound (suc zero) _ = λ ()
    bound (suc (suc k)) (s≤s (s≤s ()))
Pt3-depth-Py : IsOrbitDepth qprojection Py 1
Pt3-depth-Py = (refl , bound)
  where
    bound : (m : Nat) → m < 1 → ¬ IsFixpoint qprojection (iterate qprojection m Py)
    bound zero _ = λ ()
    bound (suc k) (s≤s ())
Pt3-not-depth-Py2 : ¬ IsOrbitDepth qprojection Py 2
Pt3-not-depth-Py2 h = oneNeqTwo (orbitDepth-unique qprojection Py 1 2 Pt3-depth-Py h)
  where
    oneNeqTwo : ¬ (1 ≡ 2)
    oneNeqTwo ()

-- R3.1.D5 (Obs-Triple), refinement: 𝒪 strictly finer than ≃_M — Px ≃_M Py but PV(Px)=2 ≠ 1=PV(Py).
observer-refines-churchRosser : ObservableEquivalence qprojection Px Py × ¬ SameObservable qprojection Px Py
observer-refines-churchRosser = ( (Pz , (reachesFixpoint-Px , reachesFixpoint-Py)) , contra )
  where
    contra : ¬ SameObservable qprojection Px Py
    contra (hpv , _) = Pt3-not-depth-Py2 (fst (hpv 2) Pt3-depth-Px)

-- ════════ R3.2 — Aspect Reachability: Gateway Structure (π := ρ_M, structural relation →_σ) ════════
-- GW (R3.2.D1; engine is_gateway) = convergent element with a one-step →_σ-step to a persistent element.
-- GR (Gateway Reachability) = every non-fixpoint convergent element has a →_σ*-path into ∞_M
-- (ReductionReachable = generic reflexive-transitive closure, on →_σ); not a PA-* axiom, vacuous when
-- ∞_M=∅.  Cross-aspect reachability needs →_σ not →_ρ: projection keeps convergent convergent (↓_M
-- ρ_M-closed R1.9.T1), so no →_ρ-step is a gateway (R3.2.R1 GR-vs-Reach).  Asp-Conn (R3.2.T1): under GR,
-- ↓_M and ∞_M are →_σ*-connected — direct from GR + RT* closure.

-- R3.2.D1 (GW): gateway = convergent element with a one-step →_σ-step to a persistent element.
Gateway : {Carrier : Set} → (Carrier → Carrier) → (Carrier → Carrier → Set) → Carrier → Set
Gateway {Carrier} projection structural x = IsConvergent projection x × Σ Carrier (λ y → IsPersistent projection y × structural x y)
-- R3.2.D1 (GR): every non-fixpoint convergent element has a →_σ*-path into ∞_M.
GatewayReachability : {Carrier : Set} → (Carrier → Carrier) → (Carrier → Carrier → Set) → Set
GatewayReachability {Carrier} projection structural = (x : Carrier) → IsConvergent projection x → ¬ IsFixpoint projection x → Σ Carrier (λ y → IsPersistent projection y × ReductionReachable structural x y)

-- R3.2.R1 (GR-vs-Reach): projection keeps a convergent element convergent — →_ρ never crosses to ∞_M.
projection-preserves-convergent : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier) → IsConvergent projection x → IsConvergent projection (projection x)
projection-preserves-convergent projection x h = convN→conv projection (projection x) (convergent-closed projection x (conv→convN projection x h))

-- R3.2.T1 (Asp-Conn): under GR, ↓_M and ∞_M are →_σ*-connected (direct from GR + RT* closure).
aspect-connected : {Carrier : Set} (projection : Carrier → Carrier) (structural : Carrier → Carrier → Set)
  → GatewayReachability projection structural → (x : Carrier) → IsConvergent projection x → ¬ IsFixpoint projection x → Σ Carrier (λ y → IsPersistent projection y × ReductionReachable structural x y)
aspect-connected projection structural gr x hc hnf = gr x hc hnf

-- ════════ R3.3 — Projection Valuation (π := ρ_M, WF core) ════════
-- ρ_M deterministic ⇒ the operative PV is over the single canonical orbit: the multiplicative
-- accumulation of step weights (PV-WF R3.3.D4 / PV1C R3.3.C1; engine path_valuation/observe_length),
-- valued in the multiplicative monoid (V,·,1) of the value semiring V (R3.3.D1 VS; additive part for
-- non-deterministic history-trees omitted).  PV1 (T1): PV multiplicative over concatenation (PV-mult).
-- PV-Dual (T3): PV factors at the canonical form.  PV is NOT ≃_M-invariant (strictly accumulates,
-- refines ≃_M; R3.1.D5).  PV∞ (D6/T2 topologised limit) + non-deterministic sum-over-histories deferred.

-- R3.3.D1 (VS), multiplicative reduct — the value monoid (V,·,1) of the value semiring.
record ValueMonoid : Set₁ where
  field
    Val : Set
    vmul : Val → Val → Val
    vone : Val
    vone-mul : (a : Val) → vmul vone a ≡ a
    vmul-one : (a : Val) → vmul a vone ≡ a
    vmul-assoc : (a b c : Val) → vmul (vmul a b) c ≡ vmul a (vmul b c)
open ValueMonoid

-- R3.3.D4 (PV-WF)/C1 (PV1C): deterministic orbit valuation — product of step weights along n orbit steps.
orbitValuation : {Carrier : Set} (S : ValueMonoid) (projection : Carrier → Carrier) (w : Carrier → Carrier → Val S) → Nat → Carrier → Val S
orbitValuation S projection w zero x = vone S
orbitValuation S projection w (suc n) x = vmul S (w x (projection x)) (orbitValuation S projection w n (projection x))

-- R3.3.T1 (PV1), PV-mult: orbit valuation multiplicative over path concatenation.
orbitValuation-mult : {Carrier : Set} (S : ValueMonoid) (projection : Carrier → Carrier) (w : Carrier → Carrier → Val S) (n m : Nat) (x : Carrier)
  → orbitValuation S projection w (n + m) x ≡ vmul S (orbitValuation S projection w n x) (orbitValuation S projection w m (iterate projection n x))
orbitValuation-mult S projection w zero m x = sym (vone-mul S (orbitValuation S projection w m x))
orbitValuation-mult S projection w (suc k) m x
  rewrite orbitValuation-mult S projection w k m (projection x)
        | iterate-shift projection k x
        | vmul-assoc S (w x (projection x)) (orbitValuation S projection w k (projection x)) (orbitValuation S projection w m (projection (iterate projection k x)))
  = refl

-- R3.3.T3 (PV-Dual): PV factors at the canonical form — PV(x) = w-path(x,f) · PV^fix(f).
pv-dual : {Carrier : Set} (S : ValueMonoid) (projection : Carrier → Carrier) (w : Carrier → Carrier → Val S) (x f : Carrier) (d : Nat)
  → iterate projection d x ≡ f → (m : Nat) → orbitValuation S projection w (d + m) x ≡ vmul S (orbitValuation S projection w d x) (orbitValuation S projection w m f)
pv-dual S projection w x f d hf m rewrite orbitValuation-mult S projection w d m x | hf = refl

-- ════════ R3.4 — Duality Theorems (π := ρ_M) ════════
-- The aspect partition is the μ/ν decomposition on (𝒫(𝒰),⊆).  Pre_ρ (R3.4.D1; engine predecessor),
-- T_conv = Fix∪Pre_ρ, T_pers = (𝒰∖Fix)∩Pre_ρ (R3.4.D2; engine t_conv/t_pers) + monotonicity (R3.4.L1)
-- are the R1.9 PreImage/Tconv/Tpers/tconv-mono/tpepo-mono (reused).  Asp-FP (R3.4.T1; engine
-- least_fixpoint_convergent/greatest_fixpoint_persistent): ↓_M = μT_conv (convergentInSteps-tconv-fixpoint
-- + tconv-least, RP-2) and ∞_M = νT_pers (isPersistent-tpers-fixpoint + tpers-greatest, CP-2 Park
-- coinduction = Ind-CoInd R3.4.T3).  FP-Dual/PV-Dual-14/Fold-Unfold/RP-CP conventions/DU-4/DU-5 commentary.

-- R3.4.T1 (Asp-FP), convergent fixpoint: ↓_M is a fixpoint of T_conv.
convergentInSteps-tconv-fixpoint : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
  → ConvergentInSteps projection x ↔ Tconv projection (ConvergentInSteps projection) x
convergentInSteps-tconv-fixpoint projection x = (fwd , bwd)
  where
    fwd : ConvergentInSteps projection x → Tconv projection (ConvergentInSteps projection) x
    fwd (zero , hn) = inl hn
    fwd (suc k , hn) = inr (k , subst (λ t → IsFixpoint projection t) (sym (iterate-shift projection k x)) hn)
    bwd : Tconv projection (ConvergentInSteps projection) x → ConvergentInSteps projection x
    bwd (inl hfix) = (zero , hfix)
    bwd (inr (n , hn)) = (suc n , subst (λ t → IsFixpoint projection t) (iterate-shift projection n x) hn)

-- R3.4.T1 (Asp-FP), convergent leastness (RP-2): ↓_M is the least fixpoint of T_conv.
tconv-least : {Carrier : Set} (projection : Carrier → Carrier) {X : Carrier → Set}
  → ((z : Carrier) → Tconv projection X z → X z) → (x : Carrier) → ConvergentInSteps projection x → X x
tconv-least {Carrier} projection {X} h x (n , hn) = key n x hn
  where
    key : (n : Nat) (x : Carrier) → IsFixpoint projection (iterate projection n x) → X x
    key zero x hx = h x (inl hx)
    key (suc k) x hx = h x (inr (key k (projection x) (subst (λ t → IsFixpoint projection t) (sym (iterate-shift projection k x)) hx)))

-- R3.4.T1 (Asp-FP), persistent fixpoint: ∞_M is a fixpoint of T_pers.
isPersistent-tpers-fixpoint : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
  → IsPersistent projection x ↔ Tpers projection (IsPersistent projection) x
isPersistent-tpers-fixpoint projection x = (fwd , bwd)
  where
    fwd : IsPersistent projection x → Tpers projection (IsPersistent projection) x
    fwd hx = ( fst (persistent-iff-forall projection x) hx 0
             , snd (persistent-iff-forall projection (projection x))
                   (λ n → subst (λ t → ¬ IsFixpoint projection t) (sym (iterate-shift projection n x))
                                (fst (persistent-iff-forall projection x) hx (suc n))) )
    bwd : Tpers projection (IsPersistent projection) x → IsPersistent projection x
    bwd (hnf , hp) = snd (persistent-iff-forall projection x) bound
      where
        bound : (n : Nat) → ¬ IsFixpoint projection (iterate projection n x)
        bound zero = hnf
        bound (suc k) = subst (λ t → ¬ IsFixpoint projection t) (iterate-shift projection k x)
                              (fst (persistent-iff-forall projection (projection x)) hp k)

-- R3.4.T1 (Asp-FP) persistent greatestness / R3.4.T3 (Ind-CoInd, CP-2): ∞_M is the greatest fixpoint of
-- T_pers — Park's coinduction principle for T_pers.
tpers-greatest : {Carrier : Set} (projection : Carrier → Carrier) {X : Carrier → Set}
  → ((z : Carrier) → X z → Tpers projection X z) → (x : Carrier) → X x → IsPersistent projection x
tpers-greatest {Carrier} projection {X} h x hx = snd (persistent-iff-forall projection x) (λ n → fst (h (iterate projection n x) (key n)))
  where
    key : (n : Nat) → X (iterate projection n x)
    key zero = hx
    key (suc k) = snd (h (iterate projection k x) (key k))

-- ════════ R3.5 — Projection Depth and Inversion Horizon (π := ρ_M, WF core) ════════
-- PD3 (R3.5.C1, d_M decrement) = R1.10.T2 orbitDepth-step; IH1.1 (C2, finite) = d_M Nat-valued.
-- IH1.2 (C3): H_S = one-step inversion ambiguity (kernelHorizon-iff-nonunique-preimage).
-- PD4/IH (T1/T2): beyond the horizon the orbit collapses x's fiber —
-- inversionHorizon-preimage-subset (⊆ NFC_M(CFix x)) + fiber-eventually-collapsed (every fiber-mate
-- identified once j passes both depths — exhaustion / the real non-injectivity).  The co-projection depth
-- CPD (D1), CPD-Fin (T3), CIH (T4) follow below: IsCoProjectionDepth / coProjectionDepth-exists / coInversionHorizon.

-- small Nat facts (z≤n/s≤s order):
≤-trans : {a b c : Nat} → a ≤ b → b ≤ c → a ≤ c
≤-trans z≤n _ = z≤n
≤-trans (s≤s ab) (s≤s bc) = s≤s (≤-trans ab bc)
≤-add-r : (n k : Nat) → n ≤ n + k
≤-add-r zero k = z≤n
≤-add-r (suc n) k = s≤s (≤-add-r n k)

-- R3.5.C3 (IH1.2): H_S = one-step inversion ambiguity.
kernelHorizon-iff-nonunique-preimage : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
  → KernelHorizon projection x ↔ Σ Carrier (λ y → (projection y ≡ projection x) × ¬ (y ≡ x))
kernelHorizon-iff-nonunique-preimage projection x = ((λ h → h) , (λ h → h))

-- R3.5.T1 (PD4)/T2 (IH), ⊆: the j-step coincidence set is contained in NFC_M(CFix x).
inversionHorizon-preimage-subset : {Carrier : Set} (projection : Carrier → Carrier) (x y f : Carrier) (j : Nat)
  → IsFixpoint projection f → iterate projection j x ≡ f → iterate projection j y ≡ iterate projection j x → NormalFormFiber projection f y
inversionHorizon-preimage-subset projection x y f j hf hx hy = (hf , (j , trans hy hx))

-- R3.5.T1 (PD4)/T2 (IH), exhaustion: every fiber-mate is identified once j passes both depths.
fiber-eventually-collapsed : {Carrier : Set} (projection : Carrier → Carrier) (x y f : Carrier)
  → ReachesFixpoint projection x f → ReachesFixpoint projection y f → Σ Nat (λ J → (j : Nat) → J ≤ j → iterate projection j x ≡ iterate projection j y)
fiber-eventually-collapsed projection x y f (hf , (dx , hdx)) (_ , (dy , hdy)) =
  (dx + dy , λ j hj →
    trans (iterate-const-after-fixpoint projection x f dx hf hdx j (≤-trans (≤-add-r dx dy) hj))
          (sym (iterate-const-after-fixpoint projection y f dy hf hdy j (≤-trans (≤-add-l dx dy) hj))))

-- p ≥ 1 is an eventual period of the persistent orbit of x: from some onset a on, ρ^(n+a) x ≈ ρ^(n+a+p) x.
IsEventualPeriod : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Nat → Set
IsEventualPeriod S x p = (1 ≤ p)
  × Σ Nat (λ a → (n : Nat) → po-bisimilar S (iterate (po-projection S) (n + a) x) (iterate (po-projection S) (n + a + p) x))

-- R3.5.D1 (CPD): the co-projection depth (canonical period) — the minimal eventual period.
IsCoProjectionDepth : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Nat → Set
IsCoProjectionDepth S x p = IsEventualPeriod S x p × ((q : Nat) → IsEventualPeriod S x q → p ≤ q)

-- R3.5.T3 (CPD-Fin): under SC-4, CPD exists — SC4-EP gives a period; well-ordering gives the least.
coProjectionDepth-exists : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
  → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
  → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
  → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
  → {x : Carrier} → satisfies-SC4 S x → Σ Nat (λ p → IsCoProjectionDepth S x p)
coProjectionDepth-exists em S decBisim htrans hsymm {x} h
  with satisfiesSC4-eventually-periodic em S decBisim htrans hsymm h
... | (a , (b , (hab , hb))) =
  let (p , (hp1 , hbap)) = <→diff hab
      per = λ n → subst (λ z → po-bisimilar S (iterate (po-projection S) (n + a) x) (iterate (po-projection S) z x))
                    (trans (cong (λ z → n + z) hbap) (sym (+-assoc n a p))) (hb n)
      (m , (hm , hmin)) = natWellOrder em (IsEventualPeriod S x) (p , (hp1 , (a , per)))
  in (m , (hm , λ q hq → min-le hmin q hq))

-- R3.5.T4 (CIH): co-inversion horizon — onset N + period CPD; periodic from N (∀ n, ρ^(n+N) ≈ ρ^(n+N+p)).
coInversionHorizon : {Carrier : Set} (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
  → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
  → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
  → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
  → {x : Carrier} → satisfies-SC4 S x
  → Σ Nat (λ N → Σ Nat (λ p → IsCoProjectionDepth S x p
      × ((n : Nat) → po-bisimilar S (iterate (po-projection S) (n + N) x) (iterate (po-projection S) (n + N + p) x))))
coInversionHorizon em S decBisim htrans hsymm {x} h =
  let (p , hcpd) = coProjectionDepth-exists em S decBisim htrans hsymm h
      (a , ha) = snd (fst hcpd)
  in (a , (p , (hcpd , ha)))

-- ════════ R3.6 — Self-Projection (π := ρ_M, WF core) ════════
-- SP1 (R3.6.T1, WF closure / Case 1): iterating ρ_M keeps a convergent element convergent
-- (convergentInSteps-iterate); full 4-case SP1 over RP-1/CP-1 operators + NWF deferred.  SP2 (R3.6.T2):
-- ρ_M idempotent on fixpoints (selfProjection-idempotent-at-fixpoint) + every convergent element yields
-- a self-projection fixpoint (selfProjection-exists).  Enc (D1) + SP3 (T3) term-encoding metatheory, deferred.

-- R3.6.T1 (SP1), WF closure: iterating ρ_M keeps a convergent element convergent.
convergentInSteps-iterate : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
  → ConvergentInSteps projection x → (n : Nat) → ConvergentInSteps projection (iterate projection n x)
convergentInSteps-iterate projection x h zero = h
convergentInSteps-iterate projection x h (suc k) = convergent-closed projection (iterate projection k x) (convergentInSteps-iterate projection x h k)

-- R3.6.T2 (SP2): ρ_M idempotent on its fixpoints.
selfProjection-idempotent-at-fixpoint : {Carrier : Set} (projection : Carrier → Carrier) (f : Carrier)
  → IsFixpoint projection f → projection (projection f) ≡ projection f
selfProjection-idempotent-at-fixpoint projection f hf = cong projection hf

-- R3.6.T2 (SP2): every convergent element yields a self-projection fixpoint (its canonical form).
selfProjection-exists : {Carrier : Set} (projection : Carrier → Carrier) (x : Carrier)
  → IsConvergent projection x → Σ Carrier (λ y → projection (projection y) ≡ projection y)
selfProjection-exists projection x (f , (hf , _)) = (f , cong projection hf)

-- ════════ R3.7 — Coherent Perturbation (π := ρ_M, finite-support core) ════════
-- A perturbation of ρ_M (R3.7.D1 Perturb) differs from ρ_M at finitely many points (agrees outside a
-- finite list).  Backbone — the finite-support relation is an equivalence (refl/symm/trans: []/same/++)
-- = the "perturbations form a group under composition" content.  The existence layer over CNF∞ (R2.3.D6):
-- CPEP (R3.7.D2), the reflective/absorbing definitions (R3.7.D3), and the dichotomy Refl-Abs-T (R3.7.T2,
-- reflective ⟹ CPEP, absorbing ⟹ ¬CPEP).  The PA-* independence CPEP-Ind (R3.7.T1) rests on its
-- M_cohere/M_absorb witness instances; SP3-Enc (R3.6.R1) encoding commentary.

_++L_ : {A : Set} → List A → List A → List A
[] ++L ys = ys
(x ∷ xs) ++L ys = x ∷ (xs ++L ys)

-- x does not occur in the finite list l.
NotInList : {Carrier : Set} → Carrier → List Carrier → Set
NotInList x [] = ¬ ⊥
NotInList x (a ∷ as) = ¬ (x ≡ a) × NotInList x as

notInList-++ : {Carrier : Set} (x : Carrier) (l1 l2 : List Carrier) → NotInList x (l1 ++L l2) → NotInList x l1 × NotInList x l2
notInList-++ x [] l2 h = ((λ z → z) , h)
notInList-++ x (a ∷ as) l2 (hne , hrest) = let (h1 , h2) = notInList-++ x as l2 hrest in ((hne , h1) , h2)

-- R3.7.D1 (Perturb), finite-support relation: ρ' agrees with ρ outside a finite list.
IsPerturbation : {Carrier : Set} → (Carrier → Carrier) → (Carrier → Carrier) → Set
IsPerturbation {Carrier} projection projection' = Σ (List Carrier) (λ l → (x : Carrier) → NotInList x l → projection' x ≡ projection x)

-- R3.7.D1 (Perturb): the finite-support relation is an equivalence (group backbone).
isPerturbation-refl : {Carrier : Set} (projection : Carrier → Carrier) → IsPerturbation projection projection
isPerturbation-refl projection = ([] , (λ x _ → refl))
isPerturbation-symm : {Carrier : Set} (projection projection' : Carrier → Carrier) → IsPerturbation projection projection' → IsPerturbation projection' projection
isPerturbation-symm projection projection' (l , hl) = (l , (λ x hx → sym (hl x hx)))
isPerturbation-trans : {Carrier : Set} (projection projection' projection'' : Carrier → Carrier) → IsPerturbation projection projection' → IsPerturbation projection' projection'' → IsPerturbation projection projection''
isPerturbation-trans {Carrier} projection projection' projection'' (l1 , h1) (l2 , h2) = (l1 ++L l2 , bridge)
  where
    bridge : (x : Carrier) → NotInList x (l1 ++L l2) → projection'' x ≡ projection x
    bridge x hx = let (hx1 , hx2) = notInList-++ x l1 l2 hx in trans (h2 x hx2) (h1 x hx1)

-- A coherent perturbation of a convergent non-fixpoint x toward x': a perturbed operator S' (agreeing with
-- S off a finite set, same bisimilarity), whose orbit carries x to a persistent x' whose CNF∞_{M'}(x') is
-- bisimilar to x's convergent canonical form CFix_M(x).
CoherentPerturbation : {Carrier : Set} → ProjectionOperator Carrier → Carrier → Carrier → Set₁
CoherentPerturbation {Carrier} S x x' =
  Σ (ProjectionOperator Carrier) (λ S' →
    IsPerturbation (po-projection S) (po-projection S')
    × ((a b : Carrier) → (po-reduction S' a b ↔ po-reduction S a b))
    × ((a b : Carrier) → (po-bisimilar S' a b ↔ po-bisimilar S a b))
    × (Σ Nat (λ n → iterate (po-projection S') n x ≡ x'))
    × IsPersistent (po-projection S') x'
    × Σ Carrier (λ c → Σ Carrier (λ f →
        IsCanonicalOrbitInvariant S' x' c × ReachesFixpoint (po-projection S) x f × po-bisimilar S c f)))

-- R3.7.D2 (CPEP): the Coherent Perturbation Existence Property — every convergent non-fixpoint element
-- admits a coherent perturbation into the persistent aspect matching its convergent canonical form.
CPEP : {Carrier : Set} → ProjectionOperator Carrier → Set₁
CPEP {Carrier} S = (x : Carrier) → IsConvergent (po-projection S) x → ¬ IsFixpoint (po-projection S) x
  → Σ Carrier (λ x' → CoherentPerturbation S x x')

-- R3.7.D3 (Refl-Abs-D), reflective (= CPEP).
Reflective : {Carrier : Set} → ProjectionOperator Carrier → Set₁
Reflective S = CPEP S

-- R3.7.D3 (Refl-Abs-D), absorbing: no convergent non-fixpoint element admits any such perturbation.
Absorbing : {Carrier : Set} → ProjectionOperator Carrier → Set₁
Absorbing {Carrier} S = (x : Carrier) → IsConvergent (po-projection S) x → ¬ IsFixpoint (po-projection S) x
  → (x' : Carrier) → ¬ CoherentPerturbation S x x'

-- R3.7.T2 (Refl-Abs-T): reflective ⟹ CPEP (reflective is CPEP).
reflective-imp-cpep : {Carrier : Set} (S : ProjectionOperator Carrier) → Reflective S → CPEP S
reflective-imp-cpep S h = h

-- R3.7.T2 (Refl-Abs-T): absorbing ⟹ ¬CPEP (with a convergent non-fixpoint witness x0).
absorbing-imp-not-cpep : {Carrier : Set} (S : ProjectionOperator Carrier) {x0 : Carrier}
  → IsConvergent (po-projection S) x0 → ¬ IsFixpoint (po-projection S) x0 → Absorbing S → ¬ CPEP S
absorbing-imp-not-cpep S {x0} hconv hnf h hcpep with hcpep x0 hconv hnf
... | (x' , hx') = h x0 hconv hnf x' hx'

-- ## R3 — deferred-item registry (audit trail).
-- Every R3 item is formalized above or deferred-by-nature (R4 Hom / R2.3 topology+bisimulation+CNF∞ /
-- R5 OT / encoding metatheory / commentary); none is stubbed.
--   R3.1.D1 Behav-F; T2 Obs-Nat; T3 Obs-Pres   — behavioral functor + naturality/preservation → R4.
--   R3.1.R1 Prod-Conn; R2 Coal-Term            — commentary.
--   R3.3.D3 FRH + sum-PV1; D5 IRH-x; D6 PV∞; T2 PV2 — non-det history tree / topologised limit → R2.3.
--   R3.4.T2 FP-Dual; T4 PV-Dual-14; T5 Fold-Unfold; D3/D4 RP-CP; DU-4/DU-5 — duality narrative on μ/ν core.
--   R3.6.D1 Enc; T3 SP3; R1 SP3-Enc; full SP1 — term-encoding + lattice projection-operator metatheory.
--   R3.7.T1 CPEP-Ind — CPEP independence from the PA-* axioms: the M_cohere (CPEP) / M_absorb (¬CPEP)
--                      witness instances, each satisfying all PA-*.

-- ════════ R4.1 — Instance Algebra (the CRPT-instance operations) ════════
-- Product M₁ × M₂ (R4.1.D3 Inst-×): projection componentwise (prodProjection), reduction interleaves
-- (prodRel), →_ρ ⊆ →_σ lifts componentwise (prodRel-mono); projections fst/snd are homomorphisms
-- (R4.1.T3 Prod-Proj: prodProjection-fst/-snd); product symmetric monoidal (R4.1.T2 ×-Mon): swap/reassoc
-- isos commute with the projection (prodProjection-comm/-assoc).  ∩-Dec (R4.1.T1):
-- instanceIntersection-subset-left/right.  CRPT-Inst (D1 = R1.1 Substrate), lattice ops (D2/D4/D5/D6),
-- Dist-Laws (T4), CNF∞-BQF (T5 → R2.3 bisimulation) deferred.

-- R4.1.D3 (Inst-×): product projection operator (ρ componentwise).
prodProjection : {A B : Set} → (A → A) → (B → B) → (A × B) → (A × B)
prodProjection projA projB p = (projA (fst p) , projB (snd p))

-- R4.1.D3 (Inst-×): interleaved product reduction relation →_ρ^×.
prodRel : {A B : Set} → (A → A → Set) → (B → B → Set) → (A × B) → (A × B) → Set
prodRel r1 r2 p q = (r1 (fst p) (fst q) × (snd p ≡ snd q)) ⊎ ((fst p ≡ fst q) × r2 (snd p) (snd q))

-- R4.1.D3 (Inst-×): the substrate inclusion →_ρ ⊆ →_σ lifts componentwise.
prodRel-mono : {A B : Set} {r1 s1 : A → A → Set} {r2 s2 : B → B → Set}
  → ((a a' : A) → r1 a a' → s1 a a') → ((b b' : B) → r2 b b' → s2 b b')
  → (p q : A × B) → prodRel r1 r2 p q → prodRel s1 s2 p q
prodRel-mono h1 h2 p q (inl (hr , he)) = inl (h1 (fst p) (fst q) hr , he)
prodRel-mono h1 h2 p q (inr (he , hr)) = inr (he , h2 (snd p) (snd q) hr)

-- R4.1.T3 (Prod-Proj): fst/snd are homomorphisms (Φ_ρ).
prodProjection-fst : {A B : Set} (projA : A → A) (projB : B → B) (p : A × B) → fst (prodProjection projA projB p) ≡ projA (fst p)
prodProjection-fst projA projB p = refl
prodProjection-snd : {A B : Set} (projA : A → A) (projB : B → B) (p : A × B) → snd (prodProjection projA projB p) ≡ projB (snd p)
prodProjection-snd projA projB p = refl

-- R4.1.T2 (×-Mon), commutativity: swap commutes with the product projection.
prodSwap : {A B : Set} → (A × B) → (B × A)
prodSwap p = (snd p , fst p)
prodProjection-comm : {A B : Set} (projA : A → A) (projB : B → B) (p : A × B) → prodSwap (prodProjection projA projB p) ≡ prodProjection projB projA (prodSwap p)
prodProjection-comm projA projB p = refl

-- R4.1.T2 (×-Mon), associativity: reassoc commutes with the product projection.
prodAssoc : {A B C : Set} → ((A × B) × C) → (A × (B × C))
prodAssoc p = (fst (fst p) , (snd (fst p) , snd p))
prodProjection-assoc : {A B C : Set} (projA : A → A) (projB : B → B) (projC : C → C) (p : (A × B) × C)
  → prodAssoc (prodProjection (prodProjection projA projB) projC p) ≡ prodProjection projA (prodProjection projB projC) (prodAssoc p)
prodProjection-assoc projA projB projC p = refl

-- R4.1.T1 (∩-Dec): instance intersection decreases the universe.
instanceIntersection-subset-left : {A : Set} (U1 U2 : A → Set) (x : A) → (U1 x × U2 x) → U1 x
instanceIntersection-subset-left U1 U2 x h = fst h
instanceIntersection-subset-right : {A : Set} (U1 U2 : A → Set) (x : A) → (U1 x × U2 x) → U2 x
instanceIntersection-subset-right U1 U2 x h = snd h

-- R4.1.T5 (CNF∞-BQF): CNF∞ as a bisimulation-quotient fixpoint — under SC-1 the persistent canonical form
-- CNF∞_M(x) is a fixpoint of the induced quotient map ρ̄_M([x]_≈) = [ρ_M(x)]_≈, i.e. ρ_M(CNF∞) ≈ CNF∞.
-- (ρ̄_M is well-defined by C2 bisimulation-equivariance po-equivariance; SC-1 stabilises the ω-limit class.)
canonicalOrbitInvariant-quotientFixpoint : {Carrier : Set} (S : ProjectionOperator Carrier)
  → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
  → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
  → {x c : Carrier} → satisfies-SC1 S x → IsCanonicalOrbitInvariant S x c
  → po-bisimilar S (po-projection S c) c
canonicalOrbitInvariant-quotientFixpoint S hsymm htrans {x} {c} (Nx , hNx) hc =
  htrans _ _ _ (po-equivariance S _ _ hcx)
    (htrans _ _ _ (hNx (suc Nx) (Pigeon.n≤sucn Nx)) (hsymm _ _ hcx))
  where
    hstabx : IsCanonicalOrbitInvariant S x (iterate (po-projection S) Nx x)
    hstabx N' = (Nx + N' , (m≤n+m Nx N' , hNx (Nx + N') (n≤n+m Nx N')))
    hcx : po-bisimilar S c (iterate (po-projection S) Nx x)
    hcx = canonicalOrbitInvariant-unique S hsymm htrans (Nx , hNx) hc hstabx

-- ════════ R4.2 — Instance Homomorphisms and the category Inst_CRPT ════════
-- Hom (R4.2.D1; engine Homomorphism) = R0.9 IsProjectionMorphism (Φ_R/Φ_E/Φ_ρ); Φ_LA model-theoretic
-- compatibility (R4.2.R1) deferred.  Inst-Cat (R4.2.T1) = R0.9 category laws (projectionMorphism-id/
-- -composition/-assoc/-id-left/-id-right; CRPT-InstCat R0.9.T2) with ≃-residue preserved by
-- projectionMorphism-reflexiveObservableEquivalence (Obs-Nat R3.1.T2 ≃-part).  Authored: Iso (R4.2.D2).
-- Deferred: Φ_ZC/Φ_CH/Φ_ZH (T2-T4), Iso-Hor (T5), Coll-Fix (T6), Inst-Emb (D4), A-Iso/A-Iso∞ (D3/D5,
-- T7/T8 → R5), Obs-Pres H/PV non-preservation (R3.1.T3 → instances/R6).

-- R4.2.D2 (Iso): a CRPT instance isomorphism — mutually-inverse homomorphisms.
record IsInstanceIsomorphism {Carrier1 Carrier2 : Set} (projection1 : Carrier1 → Carrier1) (structural1 : Carrier1 → Carrier1 → Set)
    (projection2 : Carrier2 → Carrier2) (structural2 : Carrier2 → Carrier2 → Set)
    (f : Carrier1 → Carrier2) (g : Carrier2 → Carrier1) : Set where
  field
    iso-forward : IsProjectionMorphism projection1 structural1 projection2 structural2 f
    iso-backward : IsProjectionMorphism projection2 structural2 projection1 structural1 g
    iso-leftInverse : (x : Carrier1) → g (f x) ≡ x
    iso-rightInverse : (y : Carrier2) → f (g y) ≡ y
open IsInstanceIsomorphism

-- R4.2.D2 (Iso): the identity is an isomorphism (M ≅ M).
instanceIso-id : {Carrier1 : Set} (projection : Carrier1 → Carrier1) (structural : Carrier1 → Carrier1 → Set)
  → IsInstanceIsomorphism projection structural projection structural (λ x → x) (λ x → x)
instanceIso-id projection structural = record
  { iso-forward = projectionMorphism-id projection structural
  ; iso-backward = projectionMorphism-id projection structural
  ; iso-leftInverse = λ x → refl
  ; iso-rightInverse = λ y → refl }

-- R4.2.D2 (Iso): isomorphism is symmetric.
instanceIso-symm : {Carrier1 Carrier2 : Set} (projection1 : Carrier1 → Carrier1) (structural1 : Carrier1 → Carrier1 → Set)
    (projection2 : Carrier2 → Carrier2) (structural2 : Carrier2 → Carrier2 → Set) (f : Carrier1 → Carrier2) (g : Carrier2 → Carrier1)
  → IsInstanceIsomorphism projection1 structural1 projection2 structural2 f g
  → IsInstanceIsomorphism projection2 structural2 projection1 structural1 g f
instanceIso-symm projection1 structural1 projection2 structural2 f g h = record
  { iso-forward = iso-backward h
  ; iso-backward = iso-forward h
  ; iso-leftInverse = iso-rightInverse h
  ; iso-rightInverse = iso-leftInverse h }

-- ════════ R4.3 — T_CRPT and Model-Correspondence (model-theory metatheory — deferred) ════════
-- R4.3 frames CRPT model-theoretically: standard imported model theory (Lang-Sig D1, L-Str D2, L-Th D3,
-- sat D4, L-Mod D5, SO-Ext D6, Rel-Sent D7, L-Hom D8, L-ModCat D9), the CRPT signature Σ_CRPT (D10) and
-- theory T_CRPT (D11), scope-aware satisfaction Scope-Sat (D12), model correspondence Mod-Corr
-- (T1, Mod(T_CRPT) ≃ Inst_CRPT), Term-Just1 (C1), Hom-Corr (T2), C2-SOL (R1).  Metatheory about CRPT as a
-- (second-order) logical theory; needs a formalized satisfaction relation; deferred-by-nature (cf. R0.7
-- SOL metatheorems).  Here PA-* are Prop predicates (R1.2), scope statuses are ScopedOn (R1.5.D1),
-- CRPT/L-homs are IsProjectionMorphism (R0.9/R4.2) — so Mod-Corr holds by construction (the profile
-- predicates ARE the T_CRPT axioms), and Hom-Corr's structural part is IsProjectionMorphism (CNF clause =
-- Obs-Nat R3.1.T2 → R6.11).

-- ════════ R4.4 — Instance Order ════════
-- Refinement ⊑ (R4.4.D1): partial order (R4.4.T1 ⊑-PO: refinement-refl/-trans/-antisymm-universe).
-- Expressiveness ⪯ (R4.4.D2): injective homomorphism — preorder (R4.4.T2 ⪯-Pre: expressiveness-refl/-trans).
-- PA-* profile space = bounded lattice (R4.4.T3 Ax-Lat: profileMeet/Join glb/lub, profileBot/Top bounds).
-- Sub-Ord (R4.4.T4, ⊑ descends to iso classes) needs the instance quotient — deferred.

-- R4.4.D1 (⊑): refinement order.
Refinement : {Carrier : Set} (U1 : Carrier → Set) (r1 e1 : Carrier → Carrier → Set) (U2 : Carrier → Set) (r2 e2 : Carrier → Carrier → Set) → Set
Refinement {Carrier} U1 r1 e1 U2 r2 e2 =
  ((x : Carrier) → U1 x → U2 x)
  × (((x y : Carrier) → U1 x → U1 y → r2 x y → r1 x y)
     × ((x y : Carrier) → U1 x → U1 y → e1 x y → e2 x y))

refinement-refl : {Carrier : Set} (U : Carrier → Set) (r e : Carrier → Carrier → Set) → Refinement U r e U r e
refinement-refl U r e = ((λ x h → h) , ((λ x y hx hy h → h) , (λ x y hx hy h → h)))
refinement-trans : {Carrier : Set} (U1 U2 U3 : Carrier → Set) (r1 e1 r2 e2 r3 e3 : Carrier → Carrier → Set)
  → Refinement U1 r1 e1 U2 r2 e2 → Refinement U2 r2 e2 U3 r3 e3 → Refinement U1 r1 e1 U3 r3 e3
refinement-trans U1 U2 U3 r1 e1 r2 e2 r3 e3 (hu1 , (hr1 , he1)) (hu2 , (hr2 , he2)) =
  ( (λ x hx → hu2 x (hu1 x hx))
  , ( (λ x y hx hy hr → hr1 x y hx hy (hr2 x y (hu1 x hx) (hu1 y hy) hr))
    , (λ x y hx hy he → he2 x y (hu1 x hx) (hu1 y hy) (he1 x y hx hy he)) ) )
refinement-antisymm-universe : {Carrier : Set} (U1 U2 : Carrier → Set) (r1 e1 r2 e2 : Carrier → Carrier → Set)
  → Refinement U1 r1 e1 U2 r2 e2 → Refinement U2 r2 e2 U1 r1 e1 → (x : Carrier) → U1 x ↔ U2 x
refinement-antisymm-universe U1 U2 r1 e1 r2 e2 (hu1 , _) (hu2 , _) x = (hu1 x , hu2 x)

-- R4.4.D2 (⪯): expressiveness via injective homomorphism.
IsInjective : {A B : Set} → (A → B) → Set
IsInjective {A} f = (x y : A) → f x ≡ f y → x ≡ y
Expressiveness : {A B : Set} (projection1 : A → A) (structural1 : A → A → Set) (projection2 : B → B) (structural2 : B → B → Set) → Set
Expressiveness {A} {B} projection1 structural1 projection2 structural2 = Σ (A → B) (λ f → IsProjectionMorphism projection1 structural1 projection2 structural2 f × IsInjective f)

expressiveness-refl : {A : Set} (projection : A → A) (structural : A → A → Set) → Expressiveness projection structural projection structural
expressiveness-refl projection structural = ((λ x → x) , (projectionMorphism-id projection structural , (λ x y h → h)))
expressiveness-trans : {A B C : Set} (p1 : A → A) (s1 : A → A → Set) (p2 : B → B) (s2 : B → B → Set) (p3 : C → C) (s3 : C → C → Set)
  → Expressiveness p1 s1 p2 s2 → Expressiveness p2 s2 p3 s3 → Expressiveness p1 s1 p3 s3
expressiveness-trans p1 s1 p2 s2 p3 s3 (f , (hf , hfi)) (g , (hg , hgi)) =
  ( projectionCompose g f
  , ( projectionMorphism-composition p1 s1 p2 s2 p3 s3 f g hf hg
    , (λ x y h → hfi x y (hgi (f x) (f y) h)) ) )

-- R4.4.T3 (Ax-Lat): PA-* profile space is a bounded lattice.
data AxiomTag : Set where
  weakNormalization confluence fixpointsAreNormalForms nonWellFounded coInduction productivity weakNormalizationTop bisimulationCongruence horizonStabilization : AxiomTag
AxiomProfile : Set₁
AxiomProfile = AxiomTag → Set
profileSubset : AxiomProfile → AxiomProfile → Set
profileSubset S T = (a : AxiomTag) → S a → T a
profileMeet : AxiomProfile → AxiomProfile → AxiomProfile
profileMeet S T = λ a → S a × T a
profileJoin : AxiomProfile → AxiomProfile → AxiomProfile
profileJoin S T = λ a → S a ⊎ T a
profileBot : AxiomProfile
profileBot = λ _ → ⊥
profileTop : AxiomProfile
profileTop = λ _ → (⊥ → ⊥)
profileMeet-le-left : (S T : AxiomProfile) → profileSubset (profileMeet S T) S
profileMeet-le-left S T a h = fst h
profileMeet-le-right : (S T : AxiomProfile) → profileSubset (profileMeet S T) T
profileMeet-le-right S T a h = snd h
profileMeet-glb : (Q S T : AxiomProfile) → profileSubset Q S → profileSubset Q T → profileSubset Q (profileMeet S T)
profileMeet-glb Q S T hS hT a ha = (hS a ha , hT a ha)
profileJoin-le-left : (S T : AxiomProfile) → profileSubset S (profileJoin S T)
profileJoin-le-left S T a h = inl h
profileJoin-le-right : (S T : AxiomProfile) → profileSubset T (profileJoin S T)
profileJoin-le-right S T a h = inr h
profileJoin-lub : (Q S T : AxiomProfile) → profileSubset S Q → profileSubset T Q → profileSubset (profileJoin S T) Q
profileJoin-lub Q S T hS hT a (inl h) = hS a h
profileJoin-lub Q S T hS hT a (inr h) = hT a h
profileBot-least : (S : AxiomProfile) → profileSubset profileBot S
profileBot-least S a h = ⊥-elim h
profileTop-greatest : (S : AxiomProfile) → profileSubset S profileTop
profileTop-greatest S a h = λ z → z

-- ════════ R4.5 — The Category of CRPT Instances ════════
-- Inst_CRPT (R4.5.D1) = R0.9 projection-morphism category: Id-Mor (D2) = projectionMorphism-id,
-- Comp-Closed (T1) = projectionMorphism-composition, Cat-Laws (T2) = projectionMorphism-assoc/-id-left/
-- -id-right (R0.9.T1/T2).  D1/D2/T1/T2 discharged by R0.9.  Authored: a Hom-Pres (R4.5.T3) fragment —
-- a homomorphism sends a fixpoint to a ≃-fixpoint; depth/class/aspect + on-the-nose preservation are the
-- up-to-≃ profile (Obs-Pres R3.1.T3 / Asp-Nat R6.11), deferred.

-- R4.5.T3 (Hom-Pres), fixpoint clause (up to ≃): a homomorphism sends a fixpoint to a ≃-fixpoint.
hom-preserves-fixpoint-upto : {A B : Set} (pi1 : A → A) (sig1 : A → A → Set) (pi2 : B → B) (sig2 : B → B → Set) (f : A → B) (x : A)
  → IsProjectionMorphism pi1 sig1 pi2 sig2 f → IsFixpoint pi1 x → ReflexiveObservableEquivalence pi2 (f x) (pi2 (f x))
hom-preserves-fixpoint-upto pi1 sig1 pi2 sig2 f x hf hx =
  subst (λ t → ReflexiveObservableEquivalence pi2 (f t) (pi2 (f x))) hx (mpi hf x)

-- ## R4 — deferred-item registry (audit trail).
-- Every R4 item is formalized above or deferred-by-nature (R1.1 restatement / set-lattice bookkeeping /
-- R2.3 bisimulation-CNF∞ / R5 aspect invariants / R6.11 preservation / model-theory metatheory); none stubbed.
--   R4.1.D1 CRPT-Inst            — = R1.1 Substrate / R1.8 ProjectionOperator.
--   R4.1.D2/D4/D5/D6; T4         — ∩/quot/∪/Spec, Dist-Laws: set/lattice bookkeeping.
--   R4.2.R1 Φ_LA; T2-T4/T5/T6/D4/D3/D5/T7/T8 — foundational correspondences / faithful embedding /
--                                 aspect-restricted isos (need d_M/CNF/CPer/AOI) → R5; model-theoretic Φ_LA.
--   R4.3 (all)                  — T_CRPT / Model-Correspondence: model-theory metatheory (needs sat) → deferred.
--   R4.4.T4 Sub-Ord            — ⊑ descends to isomorphism classes (instance quotient).
--   R4.5.T3 Hom-Pres (i)/(iii)/(iv) + on-the-nose preservation — up-to-≃ profile → R6.11.

-- ════════════════════════════ R5 — Persistent Orbit Invariants ════════════════════════════

-- ## R5.1 — Asymptotic Orbit Invariants (AOI).
-- The orbit trace OT(x) is the sequence of bisimulation classes visited by the projection orbit; the
-- bisimulation-invariance theorem AOI1-BisInv is the analysis-layer floor of the persistent aspect.  The
-- orbit spectrum OS_M (asymptotic class frequencies / probability measure), orbit complexity OC (Borel
-- rank of {OT(x)} in Q_M^ω), and the AOI master theorem need real-analysis / descriptive-set-theory
-- infrastructure and a decidable bisimulation quotient; they are in the R5 deferred-item registry.

module R5-1 {Carrier : Set} where

  -- R5.1.D1 (OT): orbit trace as the orbit sequence n ↦ ρ_M^n(x); up to bisimilarity, the sequence of
  -- bisimulation classes.  Trace equality OT(x)=OT(y) = pointwise bisimilarity (same-orbit-trace).
  orbit-trace : ProjectionOperator Carrier → Carrier → Nat → Carrier
  orbit-trace S x n = iterate (po-projection S) n x

  same-orbit-trace : ProjectionOperator Carrier → Carrier → Carrier → Set
  same-orbit-trace S x y = (n : Nat) → po-bisimilar S (orbit-trace S x n) (orbit-trace S y n)

  -- R5.1.T1 (AOI1-BisInv): the orbit trace is invariant under bisimilarity, x ≈ y → OT(x)=OT(y).
  -- Proof = C2 (bisimulation-equivariance, R1.8.D1) iterated along the orbit.
  orbit-trace-bisimulation-invariant : (S : ProjectionOperator Carrier) {x y : Carrier}
    → po-bisimilar S x y → same-orbit-trace S x y
  orbit-trace-bisimulation-invariant S h n = bisimilar-iterate S h n

  -- R5.1.T2 (AOI3-Ext): under SC-1 the orbit trace is eventually constant in a single, well-defined
  -- bisimulation class (the stable class, named CNF∞_M(x) in R2.3 — identification deferred there): any two
  -- iterates beyond the fixation index are bisimilar.  Uses symmetry/transitivity of ≈ (R1.1.L2).
  orbit-trace-eventually-single-class : (S : ProjectionOperator Carrier) {x : Carrier}
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → satisfies-SC1 S x
    → Σ Nat (λ N → (m n : Nat) → N ≤ m → N ≤ n →
        po-bisimilar S (iterate (po-projection S) m x) (iterate (po-projection S) n x))
  orbit-trace-eventually-single-class S hsymm htrans (N , hN) =
    N , λ m n hm hn → htrans _ _ _ (hN m hm) (hsymm _ _ (hN n hn))

-- ## R5.2 — Orbit-Type Classification of ∞_M.
-- An unconditional partition of the persistent aspect (PA-NWF + PA-Bisim only — no scope condition, no
-- PA-WN_top) into three orbit types by qualitative long-run behaviour: Periodic (SC-1), Eventually
-- Periodic (SC-4 but not SC-1), Aperiodic (not SC-4).  SC-4 ("finitely many bisimulation classes
-- visited") is rendered list-free as "all visited classes are represented within a bounded orbit
-- prefix", equivalent to |{[ρ_M^n(x)]_≈}| < ∞.

module R5-2 {Carrier : Set} where

  -- R5.2.D1 (OTC): the three orbit types.
  orbit-type-periodic : ProjectionOperator Carrier → Carrier → Set
  orbit-type-periodic S x = satisfies-SC1 S x

  orbit-type-eventually-periodic : ProjectionOperator Carrier → Carrier → Set
  orbit-type-eventually-periodic S x = satisfies-SC4 S x × ¬ satisfies-SC1 S x

  orbit-type-aperiodic : ProjectionOperator Carrier → Carrier → Set
  orbit-type-aperiodic S x = ¬ satisfies-SC4 S x

  -- R5.2.T1 (OT-Part), exhaustiveness.
  orbitType-partition-exhaustive : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier) (x : Carrier)
    → orbit-type-periodic S x ⊎ (orbit-type-eventually-periodic S x ⊎ orbit-type-aperiodic S x)
  orbitType-partition-exhaustive em S x with em (satisfies-SC4 S x)
  ... | inr hnsc4 = inr (inr hnsc4)
  ... | inl hsc4 with em (satisfies-SC1 S x)
  ...   | inl hsc1  = inl hsc1
  ...   | inr hnsc1 = inr (inl (hsc4 , hnsc1))

  -- R5.2.T1 (OT-Part), pairwise disjointness.
  orbitType-periodic-not-eventuallyPeriodic : (S : ProjectionOperator Carrier) {x : Carrier}
    → orbit-type-periodic S x → orbit-type-eventually-periodic S x → ⊥
  orbitType-periodic-not-eventuallyPeriodic S hP (_ , hn) = hn hP

  orbitType-periodic-not-aperiodic : (S : ProjectionOperator Carrier) → ((a : Carrier) → po-bisimilar S a a)
    → {x : Carrier} → orbit-type-periodic S x → orbit-type-aperiodic S x → ⊥
  orbitType-periodic-not-aperiodic S hrefl hP hAP = hAP (satisfiesSC1-imp-satisfiesSC4 S hrefl hP)

  orbitType-eventuallyPeriodic-not-aperiodic : (S : ProjectionOperator Carrier) {x : Carrier}
    → orbit-type-eventually-periodic S x → orbit-type-aperiodic S x → ⊥
  orbitType-eventuallyPeriodic-not-aperiodic S (h4 , _) hAP = hAP h4

-- ## R5.1 / R5.2 — deferred-item registry.
--   R5.1.T4 AOI-Mast          — the AOI master theorem: minimality/completeness of the three-level OT/OS/OC
--                               hierarchy (a metatheorem over all bisimulation invariants).
--   R5.2.D2 3-Tier / T2 Tier-Compat / R1 NonConv-Answer / R2 ThreeTier-Rel — organizational schema over
--                               CNF∞/CPD/topology.
--   R5.2.T3 AP-Irred          — (i) definitional; (ii) cardinality metatheorem, (iii) OC, (iv) PA-WN_top
--                               twelve-class — deferred.

-- Nat-arithmetic helpers for tail-equivalence transitivity (local; +-assoc is top-level above).
+-suc : (a b : Nat) → a + suc b ≡ suc (a + b)
+-suc zero    b = refl
+-suc (suc a) b = cong suc (+-suc a b)

+-comm : (a b : Nat) → a + b ≡ b + a
+-comm zero    b = sym (plus0 b)
+-comm (suc a) b = trans (cong suc (+-comm a b)) (sym (+-suc b a))

add-comm-mid : (a b c : Nat) → (a + b) + c ≡ (c + b) + a
add-comm-mid a b c = trans (+-comm (a + b) c) (trans (cong (c +_) (+-comm a b)) (sym (+-assoc c b a)))

-- ## R5.3 — AOI Full Proofs (Level 1: orbit trace, tail equivalence, AOI₁).
-- Single-Class Impossibility (SC-Imp) and the Level-1 orbit-trace invariant AOI₁ (tail-equivalence class
-- of the orbit trace).  Level 2 (orbit spectrum — Cesàro/Birkhoff frequency measures) and Level 3 (orbit
-- complexity — Cantor–Bendixson / Borel rank) are real-analysis / descriptive-set-theory metatheory and
-- are in the R5 deferred-item registry, with the CNF∞ bridges (T4/C1), computability remark (T5), and
-- stream-instance witness (T6).

module R5-3 {Carrier : Set} where

  -- A shift-invariant, orbit-tracking single-class assignment forces the orbit into one class.
  singleClass-shiftInvariant-forces-single-class : (S : ProjectionOperator Carrier)
    → ((a : Carrier) → po-bisimilar S a a)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier} (Phi : Carrier → Carrier)
    → ((y : Carrier) → po-bisimilar S (Phi (po-projection S y)) (Phi y))
    → ((y : Carrier) → po-bisimilar S (Phi y) y)
    → (n : Nat) → po-bisimilar S (iterate (po-projection S) n x) x
  singleClass-shiftInvariant-forces-single-class S hrefl hsymm htrans {x} Phi shiftInv tracks n =
    htrans _ _ _ (hsymm _ _ (tracks (iterate (po-projection S) n x)))
                 (htrans _ _ _ (hPhi n) (tracks x))
    where
      hPhi : (m : Nat) → po-bisimilar S (Phi (iterate (po-projection S) m x)) (Phi x)
      hPhi zero    = hrefl _
      hPhi (suc k) = htrans _ _ _ (shiftInv (iterate (po-projection S) k x)) (hPhi k)

  -- R5.3.T1 (SC-Imp): Single-Class Impossibility for aperiodic orbits.
  no-singleClass-for-aperiodic : (S : ProjectionOperator Carrier)
    → ((a : Carrier) → po-bisimilar S a a)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier} → Σ Nat (λ n → ¬ po-bisimilar S (iterate (po-projection S) n x) x)
    → ¬ Σ (Carrier → Carrier) (λ Phi →
         ((y : Carrier) → po-bisimilar S (Phi (po-projection S y)) (Phi y))
         × ((y : Carrier) → po-bisimilar S (Phi y) y))
  no-singleClass-for-aperiodic S hrefl hsymm htrans {x} (n , hn) (Phi , (shiftInv , tracks)) =
    hn (singleClass-shiftInvariant-forces-single-class S hrefl hsymm htrans {x} Phi shiftInv tracks n)

  -- R5.3.D2 (Tail-Eq): tail equivalence of orbit traces.
  tail-equivalent-trace : ProjectionOperator Carrier → Carrier → Carrier → Set
  tail-equivalent-trace S x y =
    Σ Nat (λ m → Σ Nat (λ n → (k : Nat) → po-bisimilar S (iterate (po-projection S) (m + k) x) (iterate (po-projection S) (n + k) y)))

  -- R5.3.L1 (Tail-EqRel): tail equivalence is an equivalence relation.
  tail-equivalent-trace-refl : (S : ProjectionOperator Carrier) → ((a : Carrier) → po-bisimilar S a a)
    → (x : Carrier) → tail-equivalent-trace S x x
  tail-equivalent-trace-refl S hrefl x = 0 , (0 , λ k → hrefl _)

  tail-equivalent-trace-symm : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → {x y : Carrier} → tail-equivalent-trace S x y → tail-equivalent-trace S y x
  tail-equivalent-trace-symm S hsymm (m , (n , hk)) = n , (m , λ k → hsymm _ _ (hk k))

  tail-equivalent-trace-trans : (S : ProjectionOperator Carrier)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x y z : Carrier} → tail-equivalent-trace S x y → tail-equivalent-trace S y z → tail-equivalent-trace S x z
  tail-equivalent-trace-trans S htrans {x} {y} {z} (m1 , (n1 , h1)) (m2 , (n2 , h2)) =
    (m1 + m2) , ((n2 + n1) , go)
    where
      e1 : (k : Nat) → po-bisimilar S (iterate (po-projection S) (m1 + (m2 + k)) x) (iterate (po-projection S) (n1 + (m2 + k)) y)
      e1 k = h1 (m2 + k)
      e2 : (k : Nat) → po-bisimilar S (iterate (po-projection S) (m2 + (n1 + k)) y) (iterate (po-projection S) (n2 + (n1 + k)) z)
      e2 k = h2 (n1 + k)
      eqy : (k : Nat) → (n1 + (m2 + k)) ≡ (m2 + (n1 + k))
      eqy k = trans (sym (+-assoc n1 m2 k)) (trans (cong (λ w → w + k) (+-comm n1 m2)) (+-assoc m2 n1 k))
      go : (k : Nat) → po-bisimilar S (iterate (po-projection S) ((m1 + m2) + k) x) (iterate (po-projection S) ((n2 + n1) + k) z)
      go k = subst (λ j → po-bisimilar S (iterate (po-projection S) j x) (iterate (po-projection S) ((n2 + n1) + k) z))
                   (sym (+-assoc m1 m2 k))
                   (subst (λ j → po-bisimilar S (iterate (po-projection S) (m1 + (m2 + k)) x) (iterate (po-projection S) j z))
                          (sym (+-assoc n2 n1 k))
                          (htrans _ _ _
                            (subst (λ j → po-bisimilar S (iterate (po-projection S) (m1 + (m2 + k)) x) (iterate (po-projection S) j y))
                                   (eqy k) (e1 k))
                            (e2 k)))

  -- R5.3.D3 (AOI₁): equality of AOI₁ values = tail-equivalence of traces.  T2 (AOI₁-WD) = the equivalence
  -- lemmas above (so the classes are well-defined).
  same-AOI1 : ProjectionOperator Carrier → Carrier → Carrier → Set
  same-AOI1 S x y = tail-equivalent-trace S x y

  -- R5.3.T3 (AOI-BisInv): AOI₁ is bisimulation-invariant (pointwise via C2, a fortiori tail-equivalent).
  aoi1-bisimulation-invariant : (S : ProjectionOperator Carrier) {x y : Carrier}
    → po-bisimilar S x y → same-AOI1 S x y
  aoi1-bisimulation-invariant S {x} {y} h = 0 , (0 , λ k → bisimilar-iterate S h k)

  -- R5.3.T4 (AOI-CNF∞): AOI₁ extends CNF∞ — for SC-1 elements x, y with the same AOI₁ (tail-equivalent
  -- traces), their persistent canonical forms coincide, CNF∞(x) ≈ CNF∞(y).
  aoi1-determines-cnfInfinity : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x y c c' : Carrier} → satisfies-SC1 S x → satisfies-SC1 S y
    → same-AOI1 S x y
    → IsCanonicalOrbitInvariant S x c → IsCanonicalOrbitInvariant S y c' → po-bisimilar S c c'
  aoi1-determines-cnfInfinity S hsymm htrans {x} {y} {c} {c'} (Nx , hNx) (Ny , hNy) (m , (n , htk)) hc hc' =
    htrans _ _ _ hcx (htrans _ _ _ hstab (hsymm _ _ hcy))
    where
      hstabx : IsCanonicalOrbitInvariant S x (iterate (po-projection S) Nx x)
      hstabx N' = (Nx + N' , (m≤n+m Nx N' , hNx (Nx + N') (n≤n+m Nx N')))
      hstaby : IsCanonicalOrbitInvariant S y (iterate (po-projection S) Ny y)
      hstaby N' = (Ny + N' , (m≤n+m Ny N' , hNy (Ny + N') (n≤n+m Ny N')))
      hcx : po-bisimilar S c (iterate (po-projection S) Nx x)
      hcx = canonicalOrbitInvariant-unique S hsymm htrans (Nx , hNx) hc hstabx
      hcy : po-bisimilar S c' (iterate (po-projection S) Ny y)
      hcy = canonicalOrbitInvariant-unique S hsymm htrans (Ny , hNy) hc' hstaby
      hstab : po-bisimilar S (iterate (po-projection S) Nx x) (iterate (po-projection S) Ny y)
      hstab = htrans _ _ _
                (hsymm _ _ (hNx (m + (Nx + Ny)) (Pigeon.≤-trans (n≤n+m Nx Ny) (m≤n+m m (Nx + Ny)))))
                (htrans _ _ _ (htk (Nx + Ny)) (hNy (n + (Nx + Ny)) (Pigeon.≤-trans (m≤n+m Nx Ny) (m≤n+m n (Nx + Ny)))))

  -- R5.3.C1 (CNF∞⊂AOI₁), well-definedness: SC-1 elements with the same CNF∞ have the same AOI₁ — with
  -- aoi1-determines-cnfInfinity (injectivity) this makes ι : CNF∞ ↪ AOI₁ a well-defined embedding.
  cnfInfinity-determines-aoi1 : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x y c c' : Carrier} → satisfies-SC1 S x → satisfies-SC1 S y
    → IsCanonicalOrbitInvariant S x c → IsCanonicalOrbitInvariant S y c'
    → po-bisimilar S c c' → same-AOI1 S x y
  cnfInfinity-determines-aoi1 S hsymm htrans {x} {y} {c} {c'} (Nx , hNx) (Ny , hNy) hc hc' hcc =
    ( Nx , (Ny , λ k → htrans _ _ _ (hNx (Nx + k) (n≤n+m Nx k))
      (htrans _ _ _ hxy (hsymm _ _ (hNy (Ny + k) (n≤n+m Ny k)))) ) )
    where
      hstabx : IsCanonicalOrbitInvariant S x (iterate (po-projection S) Nx x)
      hstabx N' = (Nx + N' , (m≤n+m Nx N' , hNx (Nx + N') (n≤n+m Nx N')))
      hstaby : IsCanonicalOrbitInvariant S y (iterate (po-projection S) Ny y)
      hstaby N' = (Ny + N' , (m≤n+m Ny N' , hNy (Ny + N') (n≤n+m Ny N')))
      hcx : po-bisimilar S c (iterate (po-projection S) Nx x)
      hcx = canonicalOrbitInvariant-unique S hsymm htrans (Nx , hNx) hc hstabx
      hcy : po-bisimilar S c' (iterate (po-projection S) Ny y)
      hcy = canonicalOrbitInvariant-unique S hsymm htrans (Ny , hNy) hc' hstaby
      hxy : po-bisimilar S (iterate (po-projection S) Nx x) (iterate (po-projection S) Ny y)
      hxy = htrans _ _ _ (hsymm _ _ hcx) (htrans _ _ _ hcc hcy)

  -- R5.3.T18 (AOI-ω), AOI₁ clause / R5.3.T20(c): AOI₁ is shift-invariant — every shift of the orbit has a
  -- tail-equivalent trace, so AOI₁(ρ_M^n(x)) = AOI₁(x).  (AOI₂/AOI₃ stabilisation clauses defer.)
  aoi1-shift-invariant : (S : ProjectionOperator Carrier) → ((a : Carrier) → po-bisimilar S a a)
    → (m n : Nat) (x : Carrier)
    → tail-equivalent-trace S (iterate (po-projection S) m x) (iterate (po-projection S) n x)
  aoi1-shift-invariant S hrefl m n x = n , (m , go)
    where
      go : (k : Nat) → po-bisimilar S (iterate (po-projection S) (n + k) (iterate (po-projection S) m x))
                                       (iterate (po-projection S) (m + k) (iterate (po-projection S) n x))
      go k = subst (λ w → po-bisimilar S w (iterate (po-projection S) (m + k) (iterate (po-projection S) n x)))
                   (sym (iterate-compose (po-projection S) (n + k) m x))
                   (subst (λ w → po-bisimilar S (iterate (po-projection S) ((n + k) + m) x) w)
                          (sym (iterate-compose (po-projection S) (m + k) n x))
                          (subst (λ j → po-bisimilar S (iterate (po-projection S) ((n + k) + m) x) (iterate (po-projection S) j x))
                                 (add-comm-mid n k m)
                                 (hrefl _)))

-- Nat arithmetic for the Cesàro-limit spectrum (monotonicity / distributivity over multiplication).
≤-plus-l : (c : Nat) {d : Nat} → d ≤ c + d
≤-plus-l zero    = Pigeon.≤-refl _
≤-plus-l (suc c) = Pigeon.≤-trans (≤-plus-l c) (Pigeon.n≤sucn _)

≤-plus-r : (a b : Nat) → a ≤ a + b
≤-plus-r zero    b = z≤n
≤-plus-r (suc a) b = s≤s (≤-plus-r a b)

+-mono-l : (c : Nat) {a b : Nat} → a ≤ b → c + a ≤ c + b
+-mono-l zero    h = h
+-mono-l (suc c) h = s≤s (+-mono-l c h)

+-mono-r : {a b : Nat} → a ≤ b → (c : Nat) → a + c ≤ b + c
+-mono-r {a} {b} z≤n c = ≤-plus-l b
+-mono-r (s≤s h) c = s≤s (+-mono-r h c)

+-mono : {a b c d : Nat} → a ≤ b → c ≤ d → a + c ≤ b + d
+-mono {a} {b} {c} {d} hab hcd = Pigeon.≤-trans (+-mono-r hab c) (+-mono-l b hcd)

*-mono-r : {a b : Nat} → a ≤ b → (k : Nat) → a * k ≤ b * k
*-mono-r z≤n     k = z≤n
*-mono-r (s≤s h) k = +-mono-l k (*-mono-r h k)

*-distrib-r : (a b k : Nat) → (a + b) * k ≡ a * k + b * k
*-distrib-r zero    b k = refl
*-distrib-r (suc a) b k = trans (cong (k +_) (*-distrib-r a b k)) (sym (+-assoc k (a * k) (b * k)))

*-one : (a : Nat) → a * 1 ≡ a
*-one zero    = refl
*-one (suc a) = cong suc (*-one a)

one-* : (a : Nat) → 1 * a ≡ a
one-* zero    = refl
one-* (suc a) = cong suc (one-* a)

≤?-split : (a b : Nat) → (a ≤ b) ⊎ (suc b ≤ a)
≤?-split zero    b       = inl z≤n
≤?-split (suc a) zero    = inr (s≤s z≤n)
≤?-split (suc a) (suc b) with ≤?-split a b
... | inl h = inl (s≤s h)
... | inr h = inr (s≤s h)

+-rearrange : (a b c d : Nat) → (a + b) + (c + d) ≡ (a + c) + (b + d)
+-rearrange a b c d =
  trans (+-assoc a b (c + d))
    (trans (cong (a +_)
              (trans (sym (+-assoc b c d))
                (trans (cong (_+ d) (+-comm b c)) (+-assoc c b d))))
      (sym (+-assoc a c (b + d))))

+-cancel-l : (c : Nat) {a b : Nat} → c + a ≡ c + b → a ≡ b
+-cancel-l zero    h = h
+-cancel-l (suc c) h = +-cancel-l c (suc-injective h)

*-mono-l : (k : Nat) {a b : Nat} → a ≤ b → k * a ≤ k * b
*-mono-l zero    h = z≤n
*-mono-l (suc k) h = +-mono h (*-mono-l k h)

*-mono : {a b c d : Nat} → a ≤ b → c ≤ d → a * c ≤ b * d
*-mono {a} {b} {c} {d} hab hcd = Pigeon.≤-trans (*-mono-r hab c) (*-mono-l b hcd)

*-distrib-l : (k a b : Nat) → k * (a + b) ≡ k * a + k * b
*-distrib-l zero    a b = refl
*-distrib-l (suc k) a b =
  trans (cong (λ z → (a + b) + z) (*-distrib-l k a b)) (+-rearrange a b (k * a) (k * b))

≤-of-≡ : {a b : Nat} → a ≡ b → a ≤ b
≤-of-≡ {a} refl = Pigeon.≤-refl a

swap-mid : (x y z : Nat) → (x + y) + z ≡ (x + z) + y
swap-mid x y z = trans (+-assoc x y z) (trans (cong (x +_) (+-comm y z)) (sym (+-assoc x z y)))

*-zero-r : (a : Nat) → a * 0 ≡ 0
*-zero-r zero    = refl
*-zero-r (suc a) = *-zero-r a

*-suc-r : (a b : Nat) → a * suc b ≡ a + a * b
*-suc-r zero    b = refl
*-suc-r (suc a) b =
  trans (cong (λ z → suc b + z) (*-suc-r a b))
        (cong suc (trans (sym (+-assoc b a (a * b))) (trans (cong (_+ (a * b)) (+-comm b a)) (+-assoc a b (a * b)))))

*-comm : (a b : Nat) → a * b ≡ b * a
*-comm a zero    = *-zero-r a
*-comm a (suc b) = trans (*-suc-r a b) (cong (a +_) (*-comm a b))

-- halving: a+a ≤ b+b ⟹ a ≤ b (the cancellation behind the ε/2 argument).
≤-half : {a b : Nat} → a + a ≤ b + b → a ≤ b
≤-half {zero}  {b}     _ = z≤n
≤-half {suc a} {zero}  ()
≤-half {suc a} {suc b} h =
  s≤s (≤-half (Pigeon.≤-unsuc (Pigeon.≤-unsuc
    (subst (λ z → z ≤ suc (suc (b + b))) (cong suc (+-suc a a))
      (subst (λ z → suc a + suc a ≤ z) (cong suc (+-suc b b)) h)))))

-- ε/2 combinators: a +1-bounded perturbation of a Cesàro-convergent sequence keeps the same limit.
eps2 : {X Y Z c w : Nat} → X ≤ Y + c → Y + Y ≤ (Z + Z) + w → c + c ≤ w → X ≤ Z + w
eps2 {X} {Y} {Z} {c} {w} hXY hYZ hcw =
  ≤-half (Pigeon.≤-trans (+-mono hXY hXY)
    (Pigeon.≤-trans (≤-of-≡ (+-rearrange Y c Y c))
      (Pigeon.≤-trans (+-mono hYZ hcw)
        (≤-of-≡ (trans (+-assoc (Z + Z) w w) (+-rearrange Z Z w w))))))

eps2' : {X Y Z c w : Nat} → X + X ≤ (Y + Y) + w → Y ≤ Z + c → c + c ≤ w → X ≤ Z + w
eps2' {X} {Y} {Z} {c} {w} hXY hYZ hcw =
  ≤-half (Pigeon.≤-trans hXY
    (Pigeon.≤-trans (+-mono (Pigeon.≤-trans (+-mono hYZ hYZ) (≤-of-≡ (+-rearrange Z c Z c))) (Pigeon.≤-refl w))
      (Pigeon.≤-trans (+-mono (+-mono-l (Z + Z) hcw) (Pigeon.≤-refl w))
        (≤-of-≡ (trans (+-assoc (Z + Z) w w) (+-rearrange Z Z w w))))))

-- ## R5.3 — Level 2 (orbit spectrum): visit counts + AOI5-Spec bisimulation-invariance.
-- OS_M(x)(C) is the Cesàro limit of visit-count/n; its bisimulation-invariance is exact finite
-- combinatorics (equal traces → equal visit counts).  Decidability of ≈ (instance-level) is a hypothesis.
module R5-3-spectrum {Carrier : Set} where

  visit-count : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) → Nat → Nat
  visit-count S decBisim x C zero = zero
  visit-count S decBisim x C (suc k) with decBisim (iterate (po-projection S) k x) C
  ... | inl _ = suc (visit-count S decBisim x C k)
  ... | inr _ = visit-count S decBisim x C k

  -- R5.1.T3 (AOI5-Spec) / R5.3-L2 (OS-BisInv): the orbit spectrum is bisimulation-invariant.
  orbit-spectrum-bisimulation-invariant : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x y : Carrier} → R5-1.same-orbit-trace S x y → (C : Carrier) (n : Nat)
    → visit-count S decBisim x C n ≡ visit-count S decBisim y C n
  orbit-spectrum-bisimulation-invariant S decBisim hsymm htrans hxy C zero = refl
  orbit-spectrum-bisimulation-invariant S decBisim hsymm htrans {x} {y} hxy C (suc k)
    with decBisim (iterate (po-projection S) k x) C | decBisim (iterate (po-projection S) k y) C
  ... | inl _   | inl _   = cong suc (orbit-spectrum-bisimulation-invariant S decBisim hsymm htrans hxy C k)
  ... | inl htx | inr hfy = ⊥-elim (hfy (htrans _ _ _ (hsymm _ _ (hxy k)) htx))
  ... | inr hfx | inl hty = ⊥-elim (hfx (htrans _ _ _ (hxy k) hty))
  ... | inr _   | inr _   = orbit-spectrum-bisimulation-invariant S decBisim hsymm htrans hxy C k

  -- a counted step increments the count by exactly one; an uncounted step leaves it fixed.
  visit-count-succ-of-bisim : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → (x C : Carrier) (k : Nat) → po-bisimilar S (iterate (po-projection S) k x) C
    → visit-count S decBisim x C (suc k) ≡ suc (visit-count S decBisim x C k)
  visit-count-succ-of-bisim S decBisim x C k h with decBisim (iterate (po-projection S) k x) C
  ... | inl _  = refl
  ... | inr hf = ⊥-elim (hf h)

  visit-count-succ-of-not-bisim : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → (x C : Carrier) (k : Nat) → ¬ po-bisimilar S (iterate (po-projection S) k x) C
    → visit-count S decBisim x C (suc k) ≡ visit-count S decBisim x C k
  visit-count-succ-of-not-bisim S decBisim x C k h with decBisim (iterate (po-projection S) k x) C
  ... | inl ht = ⊥-elim (h ht)
  ... | inr _  = refl

  -- at most n of the first n positions are counted.
  visit-count-le-self : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → (x C : Carrier) (n : Nat) → visit-count S decBisim x C n ≤ n
  visit-count-le-self S decBisim x C zero    = z≤n
  visit-count-le-self S decBisim x C (suc k) with decBisim (iterate (po-projection S) k x) C
  ... | inl _ = s≤s (visit-count-le-self S decBisim x C k)
  ... | inr _ = Pigeon.≤-trans (visit-count-le-self S decBisim x C k) (Pigeon.n≤sucn k)

  -- if every position from N on lands in class C, the count plus the N-prefix covers everything.
  visit-count-stable-bound : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → {x C : Carrier} {N : Nat}
    → ((j : Nat) → N ≤ j → po-bisimilar S (iterate (po-projection S) j x) C)
    → (n : Nat) → n ≤ visit-count S decBisim x C n + N
  visit-count-stable-bound S decBisim hstab zero = z≤n
  visit-count-stable-bound S decBisim {x} {C} {N} hstab (suc k) with ≤?-split N k
  ... | inl N≤k = subst (λ z → suc k ≤ z + N) (sym (visit-count-succ-of-bisim S decBisim x C k (hstab k N≤k)))
                    (s≤s (visit-count-stable-bound S decBisim hstab k))
  ... | inr sk≤N = Pigeon.≤-trans sk≤N (≤-plus-l _)

  -- if no position from N on lands in class C, the count never exceeds N.
  visit-count-le-const : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → {x C : Carrier} {N : Nat}
    → ((j : Nat) → N ≤ j → ¬ po-bisimilar S (iterate (po-projection S) j x) C)
    → (n : Nat) → visit-count S decBisim x C n ≤ N
  visit-count-le-const S decBisim hns zero = z≤n
  visit-count-le-const S decBisim {x} {C} {N} hns (suc k) with ≤?-split N k
  ... | inl N≤k = subst (λ z → z ≤ N) (sym (visit-count-succ-of-not-bisim S decBisim x C k (hns k N≤k)))
                    (visit-count-le-const S decBisim hns k)
  ... | inr sk≤N = Pigeon.≤-trans (visit-count-le-self S decBisim x C (suc k)) sk≤N

  -- R5.1.D2 (OS): OS_M(x)(C) = p/q means visit-count/n Cesàro-converges to p/q (two-sided ε = 1/k, ℚ-free).
  OrbitSpectrumValue : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → Carrier → Carrier → Nat → Nat → Set
  OrbitSpectrumValue S decBisim x C p q =
    (1 ≤ q) × ((k : Nat) → 1 ≤ k → Σ Nat (λ M → (n : Nat) → M ≤ n →
      (visit-count S decBisim x C n * q * k ≤ p * n * k + n * q)
      × (p * n * k ≤ visit-count S decBisim x C n * q * k + n * q)))

  -- R5.1.T3 (AOI5-Spec): the orbit spectrum is bisimulation-invariant at the level of the Cesàro limit.
  orbitSpectrumValue-bisimulation-invariant : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x y : Carrier} → R5-1.same-orbit-trace S x y → (C : Carrier) (p q : Nat)
    → OrbitSpectrumValue S decBisim x C p q ↔ OrbitSpectrumValue S decBisim y C p q
  orbitSpectrumValue-bisimulation-invariant S decBisim hsymm htrans {x} {y} hxy C p q =
    ( (λ osx → (fst osx , λ k hk → let (M , hM) = snd osx k hk
                  in (M , λ n hn → let (h1 , h2) = hM n hn in
                       ( subst (λ z → z * q * k ≤ p * n * k + n * q) (hvc n) h1
                       , subst (λ z → p * n * k ≤ z * q * k + n * q) (hvc n) h2 ))))
    , (λ osy → (fst osy , λ k hk → let (M , hM) = snd osy k hk
                  in (M , λ n hn → let (h1 , h2) = hM n hn in
                       ( subst (λ z → z * q * k ≤ p * n * k + n * q) (sym (hvc n)) h1
                       , subst (λ z → p * n * k ≤ z * q * k + n * q) (sym (hvc n)) h2 )))) )
    where
      hvc : (n : Nat) → visit-count S decBisim x C n ≡ visit-count S decBisim y C n
      hvc n = orbit-spectrum-bisimulation-invariant S decBisim hsymm htrans hxy C n

  -- R5.1.T3 (AOI5-Spec), periodic concentration: under SC-1 the stable class gets frequency 1/1.
  orbitSpectrum-concentration-stable : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → {x C : Carrier} {N : Nat}
    → ((j : Nat) → N ≤ j → po-bisimilar S (iterate (po-projection S) j x) C)
    → OrbitSpectrumValue S decBisim x C 1 1
  orbitSpectrum-concentration-stable S decBisim {x} {C} {N} hstab =
    (s≤s z≤n , λ k hk → (N * k + N , λ n hn → (conj1 k n , conj2 k n hn)))
    where
      conj1 : (k n : Nat) → visit-count S decBisim x C n * 1 * k ≤ 1 * n * k + n * 1
      conj1 k n rewrite *-one (visit-count S decBisim x C n) | one-* n | *-one n =
        Pigeon.≤-trans (*-mono-r (visit-count-le-self S decBisim x C n) k) (≤-plus-r (n * k) n)
      conj2 : (k n : Nat) → N * k + N ≤ n → 1 * n * k ≤ visit-count S decBisim x C n * 1 * k + n * 1
      conj2 k n hn rewrite *-one (visit-count S decBisim x C n) | one-* n | *-one n =
        Pigeon.≤-trans
          (subst (λ z → n * k ≤ z) (*-distrib-r (visit-count S decBisim x C n) N k)
            (*-mono-r (visit-count-stable-bound S decBisim hstab n) k))
          (+-mono-l (visit-count S decBisim x C n * k) (Pigeon.≤-trans (≤-plus-r (N * k) N) hn))

  -- R5.1.T3 (AOI5-Spec), periodic concentration: a class no late iterate is bisimilar to gets frequency 0/1.
  orbitSpectrum-concentration-other : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → {x C : Carrier} {N : Nat}
    → ((j : Nat) → N ≤ j → ¬ po-bisimilar S (iterate (po-projection S) j x) C)
    → OrbitSpectrumValue S decBisim x C 0 1
  orbitSpectrum-concentration-other S decBisim {x} {C} {N} hns =
    (s≤s z≤n , λ k hk → (N * k + N , λ n hn → (conj1 k n hn , z≤n)))
    where
      conj1 : (k n : Nat) → N * k + N ≤ n → visit-count S decBisim x C n * 1 * k ≤ 0 * n * k + n * 1
      conj1 k n hn rewrite *-one (visit-count S decBisim x C n) | *-one n =
        Pigeon.≤-trans (*-mono-r (visit-count-le-const S decBisim hns n) k)
          (Pigeon.≤-trans (≤-plus-r (N * k) N) hn)

  -- R5.3.D6 (Spec-Def): spectrum-definiteness — every visited bisimulation class has a defined asymptotic
  -- frequency.  Existence, not normalisation (no sum condition; cf. Freq-Sum).
  SpectrumDefinite : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → Carrier → Set
  SpectrumDefinite S decBisim x =
    (C : Carrier) → Σ Nat (λ n → po-bisimilar S (iterate (po-projection S) n x) C)
      → Σ Nat (λ p → Σ Nat (λ q → OrbitSpectrumValue S decBisim x C p q))

  -- under SC-1 every orbit is spectrum-definite: each visited class is the stable class (frequency 1) or a
  -- transient one (frequency 0), and both limits exist.
  satisfiesSC1-spectrumDefinite : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier} → satisfies-SC1 S x → SpectrumDefinite S decBisim x
  satisfiesSC1-spectrumDefinite em S decBisim hsymm htrans {x} (N , hN) C _hvisited
    with em (po-bisimilar S (iterate (po-projection S) N x) C)
  ... | inl hstab = (1 , (1 , orbitSpectrum-concentration-stable S decBisim {x} {C} {N}
                            (λ j hj → htrans _ _ _ (hN j hj) hstab)))
  ... | inr hns   = (0 , (1 , orbitSpectrum-concentration-other S decBisim {x} {C} {N}
                            (λ j hj hjc → hns (htrans _ _ _ (hsymm _ _ (hN j hj)) hjc))))

  -- the single-class indicator [y ≈ C] — the exact term visit-count increments by.
  indStep : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → Carrier → Carrier → Nat
  indStep S decBisim y C with decBisim y C
  ... | inl _ = 1
  ... | inr _ = 0

  -- sums over a list of class representatives.
  sumVisitCount : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → Carrier → Nat → List Carrier → Nat
  sumVisitCount S decBisim x n []       = 0
  sumVisitCount S decBisim x n (C ∷ Cs) = visit-count S decBisim x C n + sumVisitCount S decBisim x n Cs

  sumIndicator : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → Carrier → List Carrier → Nat
  sumIndicator S decBisim y []       = 0
  sumIndicator S decBisim y (C ∷ Cs) = indStep S decBisim y C + sumIndicator S decBisim y Cs

  -- one orbit step increments visit-count by the indicator of the new position.
  visitCount-succ-eq : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (n : Nat)
    → visit-count S decBisim x C (suc n) ≡ visit-count S decBisim x C n + indStep S decBisim (iterate (po-projection S) n x) C
  visitCount-succ-eq S decBisim x C n with decBisim (iterate (po-projection S) n x) C
  ... | inl _ = +-comm 1 (visit-count S decBisim x C n)
  ... | inr _ = sym (plus0 (visit-count S decBisim x C n))

  sumVisitCount-zero : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x : Carrier) (Cs : List Carrier)
    → sumVisitCount S decBisim x 0 Cs ≡ 0
  sumVisitCount-zero S decBisim x []       = refl
  sumVisitCount-zero S decBisim x (C ∷ Cs) = sumVisitCount-zero S decBisim x Cs

  -- one orbit step adds, to the total count, the number of listed classes the new position lands in.
  sumVisitCount-succ : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x : Carrier) (n : Nat) (Cs : List Carrier)
    → sumVisitCount S decBisim x (suc n) Cs
      ≡ sumVisitCount S decBisim x n Cs + sumIndicator S decBisim (iterate (po-projection S) n x) Cs
  sumVisitCount-succ S decBisim x n []       = refl
  sumVisitCount-succ S decBisim x n (C ∷ Cs)
    rewrite visitCount-succ-eq S decBisim x C n
          | sumVisitCount-succ S decBisim x n Cs
    = +-rearrange (visit-count S decBisim x C n) (indStep S decBisim (iterate (po-projection S) n x) C)
                  (sumVisitCount S decBisim x n Cs) (sumIndicator S decBisim (iterate (po-projection S) n x) Cs)

  -- R5.3.L2 (Freq-Sum), per-horizon identity: if the orbit positions partition into the listed classes Cs
  -- (each lands in exactly one, hpart), the visit counts sum to n at every horizon.  Dividing by n makes the
  -- empirical distribution sum to 1; for finite Cs the Cesàro limit is the spec's ∑_C freq_x(C) = 1.
  sumVisitCount-eq : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x : Carrier) (Cs : List Carrier)
    → ((k : Nat) → sumIndicator S decBisim (iterate (po-projection S) k x) Cs ≡ 1)
    → (n : Nat) → sumVisitCount S decBisim x n Cs ≡ n
  sumVisitCount-eq S decBisim x Cs hpart zero    = sumVisitCount-zero S decBisim x Cs
  sumVisitCount-eq S decBisim x Cs hpart (suc k)
    rewrite sumVisitCount-succ S decBisim x k Cs
          | sumVisitCount-eq S decBisim x Cs hpart k
          | hpart k
    = +-comm k 1

  -- R5.3.R3 (OS-Push): the horizon-class (five-class) spectrum is the push-forward of the ≈-class spectrum
  -- along cl : 𝒰_M/≈ → {A,B,C,D,E} (cl_*(OS)(K) = ∑_{cl(C)=K} OS(C)); it inherits bisimulation-invariance
  -- from OS-BisInv — the push-forward count over any list of class reps is bisim-invariant.
  sumVisitCount-bisimulation-invariant : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x y : Carrier} → R5-1.same-orbit-trace S x y → (n : Nat) (Cs : List Carrier)
    → sumVisitCount S decBisim x n Cs ≡ sumVisitCount S decBisim y n Cs
  sumVisitCount-bisimulation-invariant S decBisim hsymm htrans hxy n []       = refl
  sumVisitCount-bisimulation-invariant S decBisim hsymm htrans {x} {y} hxy n (C ∷ Cs)
    rewrite orbit-spectrum-bisimulation-invariant S decBisim hsymm htrans hxy C n
          | sumVisitCount-bisimulation-invariant S decBisim hsymm htrans hxy n Cs
    = refl

  -- ### SC-4 ⟹ spectrum-definite (period-average / Birkhoff), Stage 1: period structure.
  -- An SC-4 orbit is eventually periodic (SC4-EP R2.3.T1); its class-C visit count grows by exactly the
  -- per-period count pv = sumIndStepRange a p each period beyond a.

  -- indStep is bisimulation-invariant in its element argument.
  indStep-bisim : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → (C : Carrier) {y y' : Carrier} → po-bisimilar S y y' → indStep S decBisim y C ≡ indStep S decBisim y' C
  indStep-bisim S decBisim hsymm htrans C {y} {y'} h with decBisim y C | decBisim y' C
  ... | inl _  | inl _  = refl
  ... | inl hy | inr hy' = ⊥-elim (hy' (htrans _ _ _ (hsymm _ _ h) hy))
  ... | inr hy | inl hy' = ⊥-elim (hy (htrans _ _ _ h hy'))
  ... | inr _  | inr _  = refl

  -- window count: number of class-C visits in [k, k+j).
  sumIndStepRange : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → Carrier → Carrier → Nat → Nat → Nat
  sumIndStepRange S decBisim x C k zero    = 0
  sumIndStepRange S decBisim x C k (suc j) =
    indStep S decBisim (iterate (po-projection S) k x) C + sumIndStepRange S decBisim x C (suc k) j

  sumIndStepRange-succ-r : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (k j : Nat)
    → sumIndStepRange S decBisim x C k (suc j)
      ≡ sumIndStepRange S decBisim x C k j + indStep S decBisim (iterate (po-projection S) (k + j) x) C
  sumIndStepRange-succ-r S decBisim x C k zero rewrite plus0 k = plus0 (indStep S decBisim (iterate (po-projection S) k x) C)
  sumIndStepRange-succ-r S decBisim x C k (suc j)
    rewrite sumIndStepRange-succ-r S decBisim x C (suc k) j
          | +-suc k j
    = sym (+-assoc (indStep S decBisim (iterate (po-projection S) k x) C)
                   (sumIndStepRange S decBisim x C (suc k) j)
                   (indStep S decBisim (iterate (po-projection S) (suc (k + j)) x) C))

  -- the visit count splits at any horizon.
  visitCount-add : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (k j : Nat)
    → visit-count S decBisim x C (k + j) ≡ visit-count S decBisim x C k + sumIndStepRange S decBisim x C k j
  visitCount-add S decBisim x C k zero rewrite plus0 k = sym (plus0 (visit-count S decBisim x C k))
  visitCount-add S decBisim x C k (suc j)
    rewrite +-suc k j
          | visitCount-succ-eq S decBisim x C (k + j)
          | visitCount-add S decBisim x C k j
          | sumIndStepRange-succ-r S decBisim x C k j
    = +-assoc (visit-count S decBisim x C k) (sumIndStepRange S decBisim x C k j)
              (indStep S decBisim (iterate (po-projection S) (k + j) x) C)

  -- under period-p recurrence from a, sliding the window by one leaves its count unchanged.
  sumIndStepRange-shift : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x C : Carrier} {a p : Nat}
    → ((k : Nat) → a ≤ k → po-bisimilar S (iterate (po-projection S) k x) (iterate (po-projection S) (k + p) x))
    → {k : Nat} → a ≤ k
    → sumIndStepRange S decBisim x C (suc k) p ≡ sumIndStepRange S decBisim x C k p
  sumIndStepRange-shift S decBisim hsymm htrans {x} {C} {a} {p} hper {k} hk =
    +-cancel-l (indStep S decBisim (iterate (po-projection S) k x) C)
      (trans (sumIndStepRange-succ-r S decBisim x C k p)
        (trans (cong (sumIndStepRange S decBisim x C k p +_)
                  (sym (indStep-bisim S decBisim hsymm htrans C (hper k hk))))
               (+-comm (sumIndStepRange S decBisim x C k p)
                       (indStep S decBisim (iterate (po-projection S) k x) C))))

  -- under period-p recurrence from a, every later window has the same count as the base window.
  sumIndStepRange-const : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x C : Carrier} {a p : Nat}
    → (hper : (k : Nat) → a ≤ k → po-bisimilar S (iterate (po-projection S) k x) (iterate (po-projection S) (k + p) x))
    → (d : Nat) → sumIndStepRange S decBisim x C (a + d) p ≡ sumIndStepRange S decBisim x C a p
  sumIndStepRange-const S decBisim hsymm htrans {x} {C} {a} {p} hper zero rewrite plus0 a = refl
  sumIndStepRange-const S decBisim hsymm htrans {x} {C} {a} {p} hper (suc d)
    rewrite +-suc a d =
    trans (sumIndStepRange-shift S decBisim hsymm htrans hper {a + d} (≤-plus-r a d))
          (sumIndStepRange-const S decBisim hsymm htrans hper d)

  -- period structure (Birkhoff core): the visit count grows by pv = sumIndStepRange a p each period beyond a.
  visitCount-period : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x C : Carrier} {a p : Nat}
    → (hper : (k : Nat) → a ≤ k → po-bisimilar S (iterate (po-projection S) k x) (iterate (po-projection S) (k + p) x))
    → {k : Nat} → a ≤ k
    → visit-count S decBisim x C (k + p) ≡ visit-count S decBisim x C k + sumIndStepRange S decBisim x C a p
  visitCount-period S decBisim hsymm htrans {x} {C} {a} {p} hper {k} hk =
    trans (visitCount-add S decBisim x C k p)
          (cong (visit-count S decBisim x C k +_) (hconst (≤→diff hk)))
    where
      hconst : Σ Nat (λ d → k ≡ a + d)
             → sumIndStepRange S decBisim x C k p ≡ sumIndStepRange S decBisim x C a p
      hconst (d , hd) = trans (cong (λ z → sumIndStepRange S decBisim x C z p) hd)
                              (sumIndStepRange-const S decBisim hsymm htrans hper d)

  -- Stage 2: the Cesàro bound (period-reduction on fuel) ⟹ the spectrum value pv/p.

  indStep-le-one : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (y C : Carrier)
    → indStep S decBisim y C ≤ 1
  indStep-le-one S decBisim y C with decBisim y C
  ... | inl _ = s≤s z≤n
  ... | inr _ = z≤n

  sumIndStepRange-le : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (k j : Nat)
    → sumIndStepRange S decBisim x C k j ≤ j
  sumIndStepRange-le S decBisim x C k zero    = z≤n
  sumIndStepRange-le S decBisim x C k (suc j) =
    +-mono (indStep-le-one S decBisim (iterate (po-projection S) k x) C) (sumIndStepRange-le S decBisim x C (suc k) j)

  -- the base window [a, a+p) satisfies the bound (deviation ≤ (a+p)²).
  visitCount-bound-base : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → (x C : Carrier) {a p n : Nat} → a ≤ n → suc n ≤ a + p
    → (visit-count S decBisim x C n * p ≤ sumIndStepRange S decBisim x C a p * n + (a + p) * (a + p))
    × (sumIndStepRange S decBisim x C a p * n ≤ visit-count S decBisim x C n * p + (a + p) * (a + p))
  visitCount-bound-base S decBisim x C {a} {p} {n} hn hlt =
    ( Pigeon.≤-trans (*-mono (Pigeon.≤-trans (visit-count-le-self S decBisim x C n) n≤ap) p≤ap)
                     (≤-plus-l (sumIndStepRange S decBisim x C a p * n))
    , Pigeon.≤-trans (*-mono (Pigeon.≤-trans (sumIndStepRange-le S decBisim x C a p) p≤ap) n≤ap)
                     (≤-plus-l (visit-count S decBisim x C n * p)) )
    where
      n≤ap : n ≤ a + p
      n≤ap = Pigeon.≤-trans (Pigeon.n≤sucn n) hlt
      p≤ap : p ≤ a + p
      p≤ap = ≤-plus-l a

  -- the Cesàro bound, by recursion on a fuel ≥ n with period-reduction (n ≥ a+p reduces to n−p ≡ a+d).
  visitCount-bound-fuel : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → (x C : Carrier) {a p : Nat} → 1 ≤ p
    → ((k : Nat) → a ≤ k → po-bisimilar S (iterate (po-projection S) k x) (iterate (po-projection S) (k + p) x))
    → (fuel n : Nat) → n ≤ fuel → a ≤ n
    → (visit-count S decBisim x C n * p ≤ sumIndStepRange S decBisim x C a p * n + (a + p) * (a + p))
    × (sumIndStepRange S decBisim x C a p * n ≤ visit-count S decBisim x C n * p + (a + p) * (a + p))
  visitCount-bound-fuel S decBisim hsymm htrans x C {a} {p} hp hper zero n hf hn =
    visitCount-bound-base S decBisim x C hn n<ap
    where
      n<ap : suc n ≤ a + p
      n<ap with Pigeon.≤0→≡0 hf
      ... | refl with Pigeon.≤0→≡0 hn
      ...   | refl = hp
  visitCount-bound-fuel S decBisim hsymm htrans x C {a} {p} hp hper (suc fuel) n hf hn with ≤?-split (a + p) n
  ... | inr hlt = visitCount-bound-base S decBisim x C hn hlt
  ... | inl hge with ≤→diff hge
  ...   | (d , hd) =
    ( Pigeon.≤-trans (≤-of-≡ heqU) (Pigeon.≤-trans (+-mono (fst ih) (Pigeon.≤-refl (pv * p))) (≤-of-≡ heqU2))
    , Pigeon.≤-trans (≤-of-≡ heqL) (Pigeon.≤-trans (+-mono (snd ih) (Pigeon.≤-refl (pv * p))) (≤-of-≡ heqL2)) )
    where
      m : Nat
      m = a + d
      pv : Nat
      pv = sumIndStepRange S decBisim x C a p
      hmpn : m + p ≡ n
      hmpn = trans (+-assoc a d p) (trans (cong (a +_) (+-comm d p)) (trans (sym (+-assoc a p d)) (sym hd)))
      hrec : visit-count S decBisim x C n ≡ visit-count S decBisim x C m + pv
      hrec = trans (cong (λ z → visit-count S decBisim x C z) (sym hmpn))
                   (visitCount-period S decBisim hsymm htrans hper (≤-plus-r a d))
      hmfuel : m ≤ fuel
      hmfuel = Pigeon.≤-unsuc (subst (λ z → z ≤ suc fuel) (+-comm m 1)
                 (Pigeon.≤-trans (+-mono-l m hp) (subst (λ z → z ≤ suc fuel) (sym hmpn) hf)))
      ih : (visit-count S decBisim x C m * p ≤ pv * m + (a + p) * (a + p))
         × (pv * m ≤ visit-count S decBisim x C m * p + (a + p) * (a + p))
      ih = visitCount-bound-fuel S decBisim hsymm htrans x C hp hper fuel m hmfuel (≤-plus-r a d)
      heqU : visit-count S decBisim x C n * p ≡ visit-count S decBisim x C m * p + pv * p
      heqU = trans (cong (λ z → z * p) hrec) (*-distrib-r (visit-count S decBisim x C m) pv p)
      heqU2 : (pv * m + (a + p) * (a + p)) + pv * p ≡ pv * n + (a + p) * (a + p)
      heqU2 = trans (swap-mid (pv * m) ((a + p) * (a + p)) (pv * p))
                    (cong (λ z → z + (a + p) * (a + p)) (trans (sym (*-distrib-l pv m p)) (cong (λ z → pv * z) hmpn)))
      heqL : pv * n ≡ pv * m + pv * p
      heqL = trans (cong (λ z → pv * z) (sym hmpn)) (*-distrib-l pv m p)
      heqL2 : (visit-count S decBisim x C m * p + (a + p) * (a + p)) + pv * p
            ≡ visit-count S decBisim x C n * p + (a + p) * (a + p)
      heqL2 = trans (swap-mid (visit-count S decBisim x C m * p) ((a + p) * (a + p)) (pv * p))
                    (cong (λ z → z + (a + p) * (a + p)) (sym heqU))

  -- R5.1.D2 / R5.3.D6 (SC-4 ⟹ spectrum-definite): under SC-4 every visited class has a defined asymptotic
  -- frequency -- the orbit is eventually periodic (SC4-EP) and each class gets the period-average pv/p.
  satisfiesSC4-spectrumDefinite : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier} → satisfies-SC4 S x → SpectrumDefinite S decBisim x
  satisfiesSC4-spectrumDefinite em S decBisim hsymm htrans {x} h C _hvis
    with satisfiesSC4-eventually-periodic em S decBisim htrans hsymm h
  ... | (a , (b , (hab , hb))) with <→diff hab
  ...   | (p , (hp , hbap)) =
    ( sumIndStepRange S decBisim x C a p
    , (p , (hp , λ k hk → (a + (a + p) * (a + p) * k , λ n hn →
        let han : a ≤ n
            han = Pigeon.≤-trans (≤-plus-r a ((a + p) * (a + p) * k)) hn
            bf = visitCount-bound-fuel S decBisim hsymm htrans x C hp hper n n (Pigeon.≤-refl n) han
            hnp : n ≤ n * p
            hnp = subst (λ z → z ≤ n * p) (*-one n) (*-mono-l n hp)
            hBknp : (a + p) * (a + p) * k ≤ n * p
            hBknp = Pigeon.≤-trans (Pigeon.≤-trans (≤-plus-l a) hn) hnp
        in ( Pigeon.≤-trans
               (Pigeon.≤-trans (*-mono-r (fst bf) k)
                 (≤-of-≡ (*-distrib-r (sumIndStepRange S decBisim x C a p * n) ((a + p) * (a + p)) k)))
               (+-mono-l (sumIndStepRange S decBisim x C a p * n * k) hBknp)
           , Pigeon.≤-trans
               (Pigeon.≤-trans (*-mono-r (snd bf) k)
                 (≤-of-≡ (*-distrib-r (visit-count S decBisim x C n * p) ((a + p) * (a + p)) k)))
               (+-mono-l (visit-count S decBisim x C n * p * k) hBknp) ))) ) )
    where
      hper : (j : Nat) → a ≤ j → po-bisimilar S (iterate (po-projection S) j x) (iterate (po-projection S) (j + p) x)
      hper j hj with ≤→diff hj
      ... | (d , refl) rewrite +-comm a d | trans (+-assoc d a p) (cong (d +_) (sym hbap)) = hb d

  -- R5.3.L3 (Spec-Shift): orbit spectrum shift-invariance OS_M(ρ_M(x)) = OS_M(x).  The visit counts of x
  -- and ρ_M(x) differ by at most one, so their Cesàro limits coincide (an ε/2 argument).

  visitCount-shift-eq : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (n : Nat)
    → visit-count S decBisim (po-projection S x) C n + indStep S decBisim x C ≡ visit-count S decBisim x C (suc n)
  visitCount-shift-eq S decBisim x C zero with decBisim x C
  ... | inl _ = refl
  ... | inr _ = refl
  visitCount-shift-eq S decBisim x C (suc n)
    rewrite visitCount-succ-eq S decBisim (po-projection S x) C n
          | iterate-projection-swap S n x
          | visitCount-succ-eq S decBisim x C (suc n)
    = trans (swap-mid (visit-count S decBisim (po-projection S x) C n)
                      (indStep S decBisim (iterate (po-projection S) (suc n) x) C)
                      (indStep S decBisim x C))
            (cong (λ z → z + indStep S decBisim (iterate (po-projection S) (suc n) x) C)
                  (visitCount-shift-eq S decBisim x C n))

  visitCount-shift-le : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (n : Nat)
    → visit-count S decBisim (po-projection S x) C n ≤ visit-count S decBisim x C n + 1
  visitCount-shift-le S decBisim x C n =
    Pigeon.≤-trans (≤-plus-r (visit-count S decBisim (po-projection S x) C n) (indStep S decBisim x C))
      (Pigeon.≤-trans (≤-of-≡ (visitCount-shift-eq S decBisim x C n))
        (Pigeon.≤-trans (≤-of-≡ (visitCount-succ-eq S decBisim x C n))
          (+-mono-l (visit-count S decBisim x C n) (indStep-le-one S decBisim (iterate (po-projection S) n x) C))))

  visitCount-shift-ge : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → (x C : Carrier) (n : Nat)
    → visit-count S decBisim x C n ≤ visit-count S decBisim (po-projection S x) C n + 1
  visitCount-shift-ge S decBisim x C n =
    Pigeon.≤-trans (≤-plus-r (visit-count S decBisim x C n) (indStep S decBisim (iterate (po-projection S) n x) C))
      (Pigeon.≤-trans (≤-of-≡ (sym (visitCount-succ-eq S decBisim x C n)))
        (Pigeon.≤-trans (≤-of-≡ (sym (visitCount-shift-eq S decBisim x C n)))
          (+-mono-l (visit-count S decBisim (po-projection S x) C n) (indStep-le-one S decBisim x C))))

  -- R5.3.L3 (Spec-Shift): the orbit spectrum is shift-invariant.
  orbitSpectrumValue-shift : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → {x C : Carrier} {p q : Nat}
    → OrbitSpectrumValue S decBisim (po-projection S x) C p q ↔ OrbitSpectrumValue S decBisim x C p q
  orbitSpectrumValue-shift S decBisim {x} {C} {p} {q} = (fwd , bwd)
    where
      dir : (vcA vcB : Nat → Nat) → ((m : Nat) → vcA m ≤ vcB m + 1) → ((m : Nat) → vcB m ≤ vcA m + 1)
          → ((k : Nat) → 1 ≤ k → Σ Nat (λ M → (n : Nat) → M ≤ n
              → (vcB n * q * k ≤ p * n * k + n * q) × (p * n * k ≤ vcB n * q * k + n * q)))
          → (k : Nat) → 1 ≤ k → Σ Nat (λ M → (n : Nat) → M ≤ n
              → (vcA n * q * k ≤ p * n * k + n * q) × (p * n * k ≤ vcA n * q * k + n * q))
      dir vcA vcB hAB hBA hB k hk with hB (k + k) (Pigeon.≤-trans hk (≤-plus-r k k))
      ... | (M , hM) = (M + (k + k) , λ n hn →
        let hMn : M ≤ n
            hMn = Pigeon.≤-trans (≤-plus-r M (k + k)) hn
            hkkn : k + k ≤ n
            hkkn = Pigeon.≤-trans (≤-plus-l M) hn
            hB12 = hM n hMn
            eqAB : (vcB n + 1) * q * k ≡ vcB n * q * k + q * k
            eqAB = trans (cong (λ z → z * k) (trans (*-distrib-r (vcB n) 1 q) (cong (λ z → vcB n * q + z) (one-* q))))
                         (*-distrib-r (vcB n * q) q k)
            eqBA : (vcA n + 1) * q * k ≡ vcA n * q * k + q * k
            eqBA = trans (cong (λ z → z * k) (trans (*-distrib-r (vcA n) 1 q) (cong (λ z → vcA n * q + z) (one-* q))))
                         (*-distrib-r (vcA n * q) q k)
            hABmul : vcA n * q * k ≤ vcB n * q * k + q * k
            hABmul = subst (λ z → vcA n * q * k ≤ z) eqAB (*-mono-r (*-mono-r (hAB n) q) k)
            hBAmul : vcB n * q * k ≤ vcA n * q * k + q * k
            hBAmul = subst (λ z → vcB n * q * k ≤ z) eqBA (*-mono-r (*-mono-r (hBA n) q) k)
            hqk : q * k + q * k ≤ n * q
            hqk = subst (λ z → q * k + q * k ≤ z) (*-comm q n)
                    (subst (λ z → z ≤ q * n) (*-distrib-l q k k) (*-mono-l q hkkn))
            hB1' : vcB n * q * k + vcB n * q * k ≤ (p * n * k + p * n * k) + n * q
            hB1' = subst (λ z → vcB n * q * k + vcB n * q * k ≤ z + n * q) (*-distrib-l (p * n) k k)
                     (subst (λ z → z ≤ p * n * (k + k) + n * q) (*-distrib-l (vcB n * q) k k) (fst hB12))
            hB2' : (p * n * k + p * n * k) ≤ (vcB n * q * k + vcB n * q * k) + n * q
            hB2' = subst (λ z → p * n * k + p * n * k ≤ z + n * q) (*-distrib-l (vcB n * q) k k)
                     (subst (λ z → z ≤ vcB n * q * (k + k) + n * q) (*-distrib-l (p * n) k k) (snd hB12))
        in ( eps2 {vcA n * q * k} {vcB n * q * k} {p * n * k} {q * k} {n * q} hABmul hB1' hqk
           , eps2' {p * n * k} {vcB n * q * k} {vcA n * q * k} {q * k} {n * q} hB2' hBAmul hqk ))
      fwd : OrbitSpectrumValue S decBisim (po-projection S x) C p q → OrbitSpectrumValue S decBisim x C p q
      fwd (hq , hB) = (hq , dir (visit-count S decBisim x C) (visit-count S decBisim (po-projection S x) C)
        (visitCount-shift-ge S decBisim x C) (visitCount-shift-le S decBisim x C) hB)
      bwd : OrbitSpectrumValue S decBisim x C p q → OrbitSpectrumValue S decBisim (po-projection S x) C p q
      bwd (hq , hB) = (hq , dir (visit-count S decBisim (po-projection S x) C) (visit-count S decBisim x C)
        (visitCount-shift-le S decBisim x C) (visitCount-shift-ge S decBisim x C) hB)

  -- ===== R5.3 Level 3 — orbit complexity =====
  -- OC_M(x) = (κ(x), ρ(x)) pairs a finite complexity class κ ∈ {0,1,2,ω} with the ordinal
  -- Cantor–Bendixson rank ρ.  Here: the recurrence taxonomy (Rec-Set, Rec-Type) and the complexity
  -- class κ, read off the tail via the scope conditions (B̃ finite ⟺ SC-4 by SC4-EP; singleton tail
  -- ⟺ SC-1; aperiodic orbits split by spectrum-definiteness).

  -- R5.3.D7 (Rec-Set): the recurrence set Rec_x(C) = { n | iterateⁿ x ≈ C }.
  RecurrenceSet : (S : ProjectionOperator Carrier) → Carrier → Carrier → Nat → Set
  RecurrenceSet S x C n = po-bisimilar S (iterate (po-projection S) n x) C

  -- R5.3.D8 (Rec-Type), transient: C visited only finitely often.
  TransientClass : (S : ProjectionOperator Carrier) → Carrier → Carrier → Set
  TransientClass S x C =
    Σ Nat (λ N → (n : Nat) → N ≤ n → ¬ po-bisimilar S (iterate (po-projection S) n x) C)

  -- R5.3.D8 (Rec-Type), recurrent: C visited infinitely often (= membership in the AOI ω-limit).
  RecurrentClass : (S : ProjectionOperator Carrier) → Carrier → Carrier → Set
  RecurrentClass S x C = InOmegaLimitBisim S x C

  -- R5.3.D8 (Rec-Type), periodic: eventually p-periodic visit pattern (eventual constant gap).
  PeriodicRecurrence : (S : ProjectionOperator Carrier) → Carrier → Carrier → Set
  PeriodicRecurrence S x C =
    Σ Nat (λ N → Σ Nat (λ p → (1 ≤ p)
      × ((n : Nat) → N ≤ n → (RecurrenceSet S x C n ↔ RecurrenceSet S x C (n + p)))))

  -- R5.3.D8 (Rec-Type), syndetic: bounded return time (a single gap g bounds the wait from every position).
  SyndeticRecurrence : (S : ProjectionOperator Carrier) → Carrier → Carrier → Set
  SyndeticRecurrence S x C =
    Σ Nat (λ g → (n : Nat) → Σ Nat (λ m → (n ≤ m) × ((m ≤ n + g) × RecurrenceSet S x C m)))

  -- R5.3.D8 (Rec-Type), dense: positive upper density (ratio p/q>0 met by visit-count/n infinitely often).
  DenseRecurrence : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → Carrier → Carrier → Set
  DenseRecurrence S decBisim x C =
    Σ Nat (λ p → Σ Nat (λ q → (1 ≤ p) × ((1 ≤ q)
      × ((N : Nat) → Σ Nat (λ n → (N ≤ n) × ((1 ≤ n) × (p * n ≤ q * visit-count S decBisim x C n)))))))

  -- R5.3.D8 (Rec-Type), thick: arbitrarily long runs of consecutive visit times.
  ThickRecurrence : (S : ProjectionOperator Carrier) → Carrier → Carrier → Set
  ThickRecurrence S x C =
    (L : Nat) → Σ Nat (λ s → (i : Nat) → i < L → RecurrenceSet S x C (s + i))

  -- R5.3.D8 (Rec-Type), recurrence dichotomy: every class is recurrent (in the AOI ω-limit) or transient.
  recurrent-or-transient : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier) (x C : Carrier)
    → RecurrentClass S x C ⊎ TransientClass S x C
  recurrent-or-transient em S x C with em (InOmegaLimitBisim S x C)
  ... | inl h = inl h
  ... | inr h with em (TransientClass S x C)
  ...   | inl ht = inr ht
  ...   | inr ht = ⊥-elim (h (λ N → notTrans→omega N))
        where
          notTrans→omega : (N : Nat)
            → Σ Nat (λ n → (N ≤ n) × po-bisimilar S (iterate (po-projection S) n x) C)
          notTrans→omega N with em (Σ Nat (λ n → (N ≤ n) × po-bisimilar S (iterate (po-projection S) n x) C))
          ... | inl hn = hn
          ... | inr hn = ⊥-elim (ht (N , (λ n hnle hb → hn (n , (hnle , hb)))))

  -- R5.3.D8 (Rec-Type): syndetic ⟹ recurrent (bounded gaps force infinitely many visits).
  syndeticRecurrence-imp-recurrent : (S : ProjectionOperator Carrier) {x C : Carrier}
    → SyndeticRecurrence S x C → RecurrentClass S x C
  syndeticRecurrence-imp-recurrent S {x} {C} (g , hg) N with hg N
  ... | (m , (hNm , (_ , hm))) = (m , (hNm , hm))

  -- R5.3.D8 (Rec-Type): thick ⟹ recurrent (arbitrarily long runs force infinitely many visits).
  thickRecurrence-imp-recurrent : (S : ProjectionOperator Carrier) {x C : Carrier}
    → ThickRecurrence S x C → RecurrentClass S x C
  thickRecurrence-imp-recurrent S {x} {C} h N with h (suc N)
  ... | (s , hs) = (s + N , (≤-plus-l s {N} , hs N (Pigeon.≤-refl (suc N))))

  -- the four complexity classes κ ∈ {0,1,2,ω} of R5.3.D9 (OC-21B).
  data ComplexityClass : Set where
    Zero One Two Omega : ComplexityClass

  -- R5.3.D9 (OC-21B), complexity class κ(x): Zero SC-1 (singleton tail); One eventually periodic period > 1
  -- (B̃ finite, tail not singleton); Two aperiodic yet spectrum-definite; Omega aperiodic, not
  -- spectrum-definite.  B̃ finite ⟺ SC-4 (by SC4-EP); singleton tail ⟺ SC-1.
  hasComplexityClass : (S : ProjectionOperator Carrier)
    → ((a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) → Carrier → ComplexityClass → Set
  hasComplexityClass S decBisim x Zero     = satisfies-SC1 S x
  hasComplexityClass S decBisim x One     = satisfies-SC4 S x × (¬ satisfies-SC1 S x)
  hasComplexityClass S decBisim x Two     = (¬ satisfies-SC4 S x) × SpectrumDefinite S decBisim x
  hasComplexityClass S decBisim x Omega = (¬ satisfies-SC4 S x) × (¬ SpectrumDefinite S decBisim x)

  -- R5.3.T10 (OC-WD), existence: every persistent orbit has a complexity class.
  orbitComplexity-classified : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) (x : Carrier)
    → Σ ComplexityClass (λ k → hasComplexityClass S decBisim x k)
  orbitComplexity-classified em S decBisim x with em (satisfies-SC4 S x)
  ... | inl h4 with em (satisfies-SC1 S x)
  ...   | inl h1 = (Zero , h1)
  ...   | inr h1 = (One , (h4 , h1))
  orbitComplexity-classified em S decBisim x | inr h4 with em (SpectrumDefinite S decBisim x)
  ...   | inl hs = (Two , (h4 , hs))
  ...   | inr hs = (Omega , (h4 , hs))

  -- R5.3.T10 (OC-WD), uniqueness: the complexity class is uniquely determined (SC-1 ⟹ SC-4 removes the
  -- only potential overlap), so κ(x) is well-defined.
  orbitComplexity-unique : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a : Carrier) → po-bisimilar S a a) → {x : Carrier} {k k' : ComplexityClass}
    → hasComplexityClass S decBisim x k → hasComplexityClass S decBisim x k' → k ≡ k'
  orbitComplexity-unique S decBisim hrefl {x} {Zero}     {Zero}     h h' = refl
  orbitComplexity-unique S decBisim hrefl {x} {Zero}     {One}     h h' = ⊥-elim (snd h' h)
  orbitComplexity-unique S decBisim hrefl {x} {Zero}     {Two}     h h' = ⊥-elim (fst h' (satisfiesSC1-imp-satisfiesSC4 S hrefl h))
  orbitComplexity-unique S decBisim hrefl {x} {Zero}     {Omega} h h' = ⊥-elim (fst h' (satisfiesSC1-imp-satisfiesSC4 S hrefl h))
  orbitComplexity-unique S decBisim hrefl {x} {One}     {Zero}     h h' = ⊥-elim (snd h h')
  orbitComplexity-unique S decBisim hrefl {x} {One}     {One}     h h' = refl
  orbitComplexity-unique S decBisim hrefl {x} {One}     {Two}     h h' = ⊥-elim (fst h' (fst h))
  orbitComplexity-unique S decBisim hrefl {x} {One}     {Omega} h h' = ⊥-elim (fst h' (fst h))
  orbitComplexity-unique S decBisim hrefl {x} {Two}     {Zero}     h h' = ⊥-elim (fst h (satisfiesSC1-imp-satisfiesSC4 S hrefl h'))
  orbitComplexity-unique S decBisim hrefl {x} {Two}     {One}     h h' = ⊥-elim (fst h (fst h'))
  orbitComplexity-unique S decBisim hrefl {x} {Two}     {Two}     h h' = refl
  orbitComplexity-unique S decBisim hrefl {x} {Two}     {Omega} h h' = ⊥-elim (snd h' (snd h))
  orbitComplexity-unique S decBisim hrefl {x} {Omega} {Zero}     h h' = ⊥-elim (fst h (satisfiesSC1-imp-satisfiesSC4 S hrefl h'))
  orbitComplexity-unique S decBisim hrefl {x} {Omega} {One}     h h' = ⊥-elim (fst h (fst h'))
  orbitComplexity-unique S decBisim hrefl {x} {Omega} {Two}     h h' = ⊥-elim (snd h (snd h'))
  orbitComplexity-unique S decBisim hrefl {x} {Omega} {Omega} h h' = refl

  -- R5.3.T11 (OC-Per): a periodic orbit (SC-1: singleton tail) has complexity class κ = 0.
  orbitComplexity-periodic : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) (x : Carrier)
    → satisfies-SC1 S x → hasComplexityClass S decBisim x Zero
  orbitComplexity-periodic S decBisim x h = h

  -- R5.3.T12 (OC-EP): an eventually periodic orbit with period > 1 (SC-4 but not SC-1) has κ = 1.
  orbitComplexity-eventuallyPeriodic : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) (x : Carrier)
    → satisfies-SC4 S x → ¬ satisfies-SC1 S x → hasComplexityClass S decBisim x One
  orbitComplexity-eventuallyPeriodic S decBisim x h4 h1 = (h4 , h1)

  -- ===== R5.3.D9b — recurrence rank ρ(x) = Cantor–Bendixson height of the tail space =====
  -- Tails(x) = { OT_M(ρ^n x) | n } as streams; ρ(x) is the CB-height: ρ=0 ⟺ D(Tails)=∅ (no limit
  -- points), ρ≥1 ⟺ D(Tails)≠∅.  Stated theorems assert only ρ=0 (T11/T12, finite tails) or ρ≥1
  -- (T13, an accumulating tail); the exact ordinal for ρ≥1 is instance-dependent.

  -- the n-th orbit tail as a stream: OT_M(ρ^n x) at position m is ρ^{n+m}(x).
  tailStream : (S : ProjectionOperator Carrier) → Carrier → Nat → Nat → Carrier
  tailStream S x n m = iterate (po-projection S) (n + m) x

  -- R5.3.D9 (OC-21B), CB-derivative: the N-th tail is a limit point of Tails(x).
  TailLimitPoint : (S : ProjectionOperator Carrier) → Carrier → Nat → Set
  TailLimitPoint S x N =
    (k : Nat) → Σ Nat (λ n →
      ((i : Nat) → i < k → po-bisimilar S (tailStream S x n i) (tailStream S x N i)) ×
      (¬ ((m : Nat) → po-bisimilar S (tailStream S x n m) (tailStream S x N m))))

  -- R5.3.D9b (OC-21B), recurrence rank zero: ρ(x)=0, D(Tails(x))=∅ (every tail isolated).
  CBRankZero : (S : ProjectionOperator Carrier) → Carrier → Set
  CBRankZero S x = (N : Nat) → ¬ TailLimitPoint S x N

  -- an eventually periodic orbit (pre-period a, period b−a from a<b) has ρ=0: uniform isolating prefix
  -- b, agreement there forces full stream equality by stepping each index b+d down to a+d via hb.
  eventuallyPeriodic-cbRankZero : (S : ProjectionOperator Carrier)
    → ((u v : Carrier) → po-bisimilar S u v → po-bisimilar S v u)
    → ((u v w : Carrier) → po-bisimilar S u v → po-bisimilar S v w → po-bisimilar S u w)
    → {x : Carrier} {a b : Nat} → a < b
    → ((n : Nat) → po-bisimilar S (iterate (po-projection S) (n + a) x) (iterate (po-projection S) (n + b) x))
    → CBRankZero S x
  eventuallyPeriodic-cbRankZero S hsymm htrans {x} {a} {b} a<b hb N hLP with hLP b
  ... | (n , hagree , hnsame) = hnsame (λ m → key (suc m) m (≤-plus-l b {suc m}))
    where
      P : Nat → Set
      P m = po-bisimilar S (iterate (po-projection S) (n + m) x) (iterate (po-projection S) (N + m) x)
      key : (d m : Nat) → m < b + d → P m
      key zero m hm = hagree m (subst (λ z → suc m ≤ z) (plus0 b) hm)
      key (suc d) m hm with <-trichotomy m (b + d)
      ... | inl m<bd     = key d m m<bd
      ... | inr (inr bd<m) =
              ⊥-elim (Pigeon.n≮n (b + d)
                (Pigeon.≤-trans bd<m (Pigeon.≤-unsuc (subst (λ z → suc m ≤ z) (+-suc b d) hm))))
      ... | inr (inl m≡bd) = subst P (sym m≡bd) Pbd
        where
          e1 : (n + d) + a ≡ n + (a + d)
          e1 = trans (swap-mid n d a) (+-assoc n a d)
          e2 : (n + d) + b ≡ n + (b + d)
          e2 = trans (swap-mid n d b) (+-assoc n b d)
          f1 : (N + d) + a ≡ N + (a + d)
          f1 = trans (swap-mid N d a) (+-assoc N a d)
          f2 : (N + d) + b ≡ N + (b + d)
          f2 = trans (swap-mid N d b) (+-assoc N b d)
          hLfwd : po-bisimilar S (iterate (po-projection S) (n + (a + d)) x) (iterate (po-projection S) (n + (b + d)) x)
          hLfwd = subst (λ z → po-bisimilar S (iterate (po-projection S) (n + (a + d)) x) (iterate (po-projection S) z x)) e2
                    (subst (λ z → po-bisimilar S (iterate (po-projection S) z x) (iterate (po-projection S) ((n + d) + b) x)) e1 (hb (n + d)))
          hRfwd : po-bisimilar S (iterate (po-projection S) (N + (a + d)) x) (iterate (po-projection S) (N + (b + d)) x)
          hRfwd = subst (λ z → po-bisimilar S (iterate (po-projection S) (N + (a + d)) x) (iterate (po-projection S) z x)) f2
                    (subst (λ z → po-bisimilar S (iterate (po-projection S) z x) (iterate (po-projection S) ((N + d) + b) x)) f1 (hb (N + d)))
          Pad : P (a + d)
          Pad = key d (a + d) (+-mono-r a<b d)
          Pbd : P (b + d)
          Pbd = htrans _ _ _ (hsymm _ _ hLfwd) (htrans _ _ _ Pad hRfwd)

  -- R5.3.T11/T12 (OC-Per/OC-EP), rank component: an SC-4 orbit (finite B~, hence eventually periodic)
  -- has ρ(x)=0.  With the class computations this gives OC=(0,0) for SC-1 and OC=(1,0) for period>1.
  satisfiesSC4-cbRankZero : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → {x : Carrier} → satisfies-SC4 S x → CBRankZero S x
  satisfiesSC4-cbRankZero em S decBisim htrans hsymm {x} h with satisfiesSC4-eventually-periodic em S decBisim htrans hsymm h
  ... | (a , b , a<b , hb) = eventuallyPeriodic-cbRankZero S hsymm htrans {x} {a} {b} a<b hb

  -- R5.3.T13 (Aper-Spec-Defi), structural direction: a limit point forces aperiodicity (ρ≥1 ⟹ ¬SC-4).
  tailLimitPoint-imp-not-satisfiesSC4 : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b)
    → ((a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → ((a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → {x : Carrier} {N : Nat} → TailLimitPoint S x N → ¬ satisfies-SC4 S x
  tailLimitPoint-imp-not-satisfiesSC4 em S decBisim htrans hsymm {x} {N} hLP h =
    satisfiesSC4-cbRankZero em S decBisim htrans hsymm h N hLP

  -- R5.3.T13 (Aper-Spec-Defi): an aperiodic, spectrum-definite orbit with an accumulating tail (a limit
  -- point, e.g. Champernowne) has κ=2 and ρ(x)≥1 (¬CBRankZero): OC=(2,ρ) with ρ≥1.
  orbitComplexity-aperiodic-spectrumDefinite : (S : ProjectionOperator Carrier)
    → (decBisim : (a b : Carrier) → po-bisimilar S a b ⊎ ¬ po-bisimilar S a b) {x : Carrier}
    → ¬ satisfies-SC4 S x → SpectrumDefinite S decBisim x
    → {N : Nat} → TailLimitPoint S x N
    → hasComplexityClass S decBisim x Two × (¬ CBRankZero S x)
  orbitComplexity-aperiodic-spectrumDefinite S decBisim {x} h4 hsd {N} hLP =
    ((h4 , hsd) , (λ hz → hz N hLP))

-- ## R5.3 — deferred-item registry.
-- These R5.3 items are not formalized in this file; each rests on machinery beyond the persistent orbit
-- theory developed above:
--   R5.3.T5 AOI-Const — computability of AOI₁ from finite prefixes (a Π⁰₂ arithmetic-hierarchy metatheorem).
--   R5.3.T6 AOI₁>CNF∞ — a strict-refinement witness over a concrete stream instance.
--   R5.3.D10 AOI-Unif / T14 AOI-Ref / T15 AOI-Mast-21B — the AOI master theorem: minimality and completeness
--     of the three-level OT/OS/OC hierarchy (a metatheorem over all bisimulation invariants).
--   R5.3.D11 SC-∞ / T16 SC∞>SC1 / T17 SC-Hier / D12 SC-k / T18 AOI₂/AOI₃ — the SC-2/SC-3/SC-∞ scope-condition
--     hierarchy and the AOI₂/AOI₃ stabilisation clauses (valuation/spectrum stabilisation).
--   R5.3.T19 AOI-Stream / T20 AOI-ℕ / R5 ℕ-Worst — concrete instance verifications (stream / (ℕ,succ)).

-- ## R5.4 — NWF Horizon Partition.
-- The convergent six-class stratification (R0.4/R2.2) dualized to ∞_M.  H_S* uses only asymptotic
-- invariants (≈ and ≃∞ = PersistentEquivalenceBisim, the bisimulation-quotient ω-limit); H_O* = (CPD = 1)
-- is exactly SC-1 (period-1 stable tail).  H_I* is sig_M* = (H_S*, d*) uniformity over the co-kernel, with
-- d* = co-derivation-height (the d_M-dual); Class-F* is provably empty (classFstar-empty).

module R5-4 {Carrier : Set} where

  -- R5.4.D1 (H_S*): NWF structural co-horizon.  The ≃∞ is the bisimulation-quotient ω-limit equivalence
  -- (PersistentEquivalenceBisim, AOI form) — ≈-classes visited infinitely often, not the equality shadow.
  nwf-structural-horizon : ProjectionOperator Carrier → Carrier → Set
  nwf-structural-horizon S x =
    Σ Carrier (λ y → (¬ po-bisimilar S y x) × PersistentEquivalenceBisim S (po-projection S y) (po-projection S x))

  -- R5.4.D3 (H_O*): NWF depth co-horizon — CPD(x)=1, i.e. SC-1 (period-1 stable tail).
  nwf-depth-horizon : ProjectionOperator Carrier → Carrier → Set
  nwf-depth-horizon S x = satisfies-SC1 S x

  -- R5.4.T1 (NWF-6P), exhaustiveness: A*-F* (truth-combinations of (H_O*,H_S*,H_I*) with H_I* → H_S*)
  -- cover ∞_M.  H_I* is abstracted by the property it supplies to the partition.
  nwfSixClass-exhaustive : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier)
    → (nwf-invariant-horizon : Carrier → Set)
    → ((z : Carrier) → nwf-invariant-horizon z → nwf-structural-horizon S z)
    → (x : Carrier)
    → ((¬ nwf-depth-horizon S x) × ((¬ nwf-structural-horizon S x) × (¬ nwf-invariant-horizon x)))
    ⊎ (((¬ nwf-depth-horizon S x) × (nwf-structural-horizon S x × (¬ nwf-invariant-horizon x)))
    ⊎ (((¬ nwf-depth-horizon S x) × (nwf-structural-horizon S x × nwf-invariant-horizon x))
    ⊎ ((nwf-depth-horizon S x × ((¬ nwf-structural-horizon S x) × (¬ nwf-invariant-horizon x)))
    ⊎ ((nwf-depth-horizon S x × (nwf-structural-horizon S x × (¬ nwf-invariant-horizon x)))
    ⊎ (nwf-depth-horizon S x × (nwf-structural-horizon S x × nwf-invariant-horizon x))))))
  nwfSixClass-exhaustive em S hi hImpS x with em (nwf-depth-horizon S x) | em (nwf-structural-horizon S x) | em (hi x)
  ... | inl hO | inl hS | inl hI = inr (inr (inr (inr (inr (hO , (hS , hI))))))
  ... | inl hO | inl hS | inr hI = inr (inr (inr (inr (inl (hO , (hS , hI))))))
  ... | inl hO | inr hS | inl hI = ⊥-elim (hS (hImpS x hI))
  ... | inl hO | inr hS | inr hI = inr (inr (inr (inl (hO , (hS , hI)))))
  ... | inr hO | inl hS | inl hI = inr (inr (inl (hO , (hS , hI))))
  ... | inr hO | inl hS | inr hI = inr (inl (hO , (hS , hI)))
  ... | inr hO | inr hS | inl hI = ⊥-elim (hS (hImpS x hI))
  ... | inr hO | inr hS | inr hI = inl (hO , (hS , hI))

  -- R5.4 (co-fixpoint): dual of IsFixpoint — x is bisimilar to its own one-step image.
  IsCoFixpoint : ProjectionOperator Carrier → Carrier → Set
  IsCoFixpoint S x = po-bisimilar S (po-projection S x) x

  -- R5.4 (co-derivation-height d*): the exact dual of IsOrbitDepth — least n reaching a co-fixpoint.
  -- Total on period-1 orbits, undefined on period ≥ 2 (as d_M is undefined on ∞_M): keeps C* occupied, F* empty.
  IsCoDerivationHeight : ProjectionOperator Carrier → Carrier → Nat → Set
  IsCoDerivationHeight S x n =
    IsCoFixpoint S (iterate (po-projection S) n x)
    × ((m : Nat) → m < n → ¬ IsCoFixpoint S (iterate (po-projection S) m x))

  -- R5.4.D2 (sig_M* equality): same structural co-horizon and same co-derivation-height d*.
  SameNwfSignature : ProjectionOperator Carrier → Carrier → Carrier → Set
  SameNwfSignature S x y =
    (nwf-structural-horizon S x ↔ nwf-structural-horizon S y)
    × ((n : Nat) → IsCoDerivationHeight S x n ↔ IsCoDerivationHeight S y n)

  -- R5.4.D2 H_I* : NWF invariant co-horizon over the whole co-kernel {y : ρ_M(y) ≃∞ ρ_M(x)} (contains x).
  nwf-invariant-horizon : ProjectionOperator Carrier → Carrier → Set
  nwf-invariant-horizon S x =
    nwf-structural-horizon S x
    × ((y : Carrier) → PersistentEquivalenceBisim S (po-projection S y) (po-projection S x) → SameNwfSignature S x y)

  -- a co-fixpoint's orbit is class-constant: every iterate is bisimilar to x.
  coFixpoint-orbit-const : (S : ProjectionOperator Carrier)
    → (hrefl : (a : Carrier) → po-bisimilar S a a)
    → (htrans : (a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier} → IsCoFixpoint S x → (k : Nat) → po-bisimilar S (iterate (po-projection S) k x) x
  coFixpoint-orbit-const S hrefl htrans {x} h zero    = hrefl x
  coFixpoint-orbit-const S hrefl htrans {x} h (suc j) =
    htrans _ _ _ (po-equivariance S _ _ (coFixpoint-orbit-const S hrefl htrans h j)) h

  -- for a co-fixpoint the AOI ω-limit is exactly its own class: C ∈ ω_≈(x) ↔ x ≈ C.
  coFixpoint-omegaLimit : (S : ProjectionOperator Carrier)
    → (hrefl : (a : Carrier) → po-bisimilar S a a)
    → (hsymm : (a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → (htrans : (a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier} → IsCoFixpoint S x → (C : Carrier)
    → InOmegaLimitBisim S x C ↔ po-bisimilar S x C
  coFixpoint-omegaLimit S hrefl hsymm htrans {x} h C =
    ( (λ hlim → let (n , (_ , hb)) = hlim 0
                in htrans _ _ _ (hsymm _ _ (coFixpoint-orbit-const S hrefl htrans h n)) hb)
    , (λ hxC N → (N , (Pigeon.≤-refl N , htrans _ _ _ (coFixpoint-orbit-const S hrefl htrans h N) hxC))) )

  -- every orbit point is ≃∞ its origin: ρ_M^k(x) ≃∞ x.
  persistentEquivalenceBisim-iterate : (S : ProjectionOperator Carrier) (x : Carrier) (k : Nat)
    → PersistentEquivalenceBisim S (iterate (po-projection S) k x) x
  persistentEquivalenceBisim-iterate S x zero    C = persistentEquivalenceBisim-refl S x C
  persistentEquivalenceBisim-iterate S x (suc j) C =
    let ih = persistentEquivalenceBisim-iterate S x j
        sh = inOmegaLimitBisim-shift S (iterate (po-projection S) j x) C
    in ( (λ hh → fst (ih C) (fst sh hh)) , (λ hh → snd sh (snd (ih C) hh)) )

  -- R5.4.T1 (NWF-6P), F*-empty: Class F* (period-1 co-fixpoint with full co-horizon) is empty in every
  -- projection system — the co-fixpoint dual of classF-empty (R0.4).
  classFstar-empty : (S : ProjectionOperator Carrier)
    → (hrefl : (a : Carrier) → po-bisimilar S a a)
    → (hsymm : (a b : Carrier) → po-bisimilar S a b → po-bisimilar S b a)
    → (htrans : (a b c : Carrier) → po-bisimilar S a b → po-bisimilar S b c → po-bisimilar S a c)
    → {x : Carrier}
    → ¬ (nwf-depth-horizon S x × (nwf-structural-horizon S x × nwf-invariant-horizon S x))
  classFstar-empty S hrefl hsymm htrans {x} (hO , (_ , hI)) =
    let (N0 , hN0) = hO
        hpcofix = hN0 (suc N0) (Pigeon.n≤sucn N0)
        hpck = persistentEquivalenceBisim-trans S (iterate (po-projection S) (suc N0) x) x (iterate (po-projection S) 1 x)
                 (persistentEquivalenceBisim-iterate S x (suc N0))
                 (persistentEquivalenceBisim-symm S (iterate (po-projection S) 1 x) x (persistentEquivalenceBisim-iterate S x 1))
        hxcofix = fst (snd ((snd (snd hI (iterate (po-projection S) N0 x) hpck)) 0) (hpcofix , λ m ()))
        (w , (hwx , hwck)) = fst hI
        hwcofix = fst (fst ((snd (snd hI w hwck)) 0) (hxcofix , λ m ()))
    in hwx (fst (coFixpoint-omegaLimit S hrefl hsymm htrans hwcofix x)
              (fst (inOmegaLimitBisim-shift S w x)
                (snd (hwck x)
                  (snd (inOmegaLimitBisim-shift S x x)
                    (snd (coFixpoint-omegaLimit S hrefl hsymm htrans hxcofix x) (hrefl x))))))

  -- R5.4.T1 (NWF-6P), concrete: the partition at the genuine H_I* (nwf-invariant-horizon), whose defining
  -- H_I* → H_S* discharges the abstract hypothesis.
  nwfSixClass-exhaustive-concrete : (em : (P : Set) → P ⊎ ¬ P) (S : ProjectionOperator Carrier) (x : Carrier)
    → ((¬ nwf-depth-horizon S x) × ((¬ nwf-structural-horizon S x) × (¬ nwf-invariant-horizon S x)))
    ⊎ (((¬ nwf-depth-horizon S x) × (nwf-structural-horizon S x × (¬ nwf-invariant-horizon S x)))
    ⊎ (((¬ nwf-depth-horizon S x) × (nwf-structural-horizon S x × nwf-invariant-horizon S x))
    ⊎ ((nwf-depth-horizon S x × ((¬ nwf-structural-horizon S x) × (¬ nwf-invariant-horizon S x)))
    ⊎ ((nwf-depth-horizon S x × (nwf-structural-horizon S x × (¬ nwf-invariant-horizon S x)))
    ⊎ (nwf-depth-horizon S x × (nwf-structural-horizon S x × nwf-invariant-horizon S x))))))
  nwfSixClass-exhaustive-concrete em S x =
    nwfSixClass-exhaustive em S (nwf-invariant-horizon S) (λ z h → fst h) x

-- ## R5.4 — status.
--   R5.4.D2 H_I* — nwf-invariant-horizon: sig_M* = (H_S*, d*) with d* = IsCoDerivationHeight, uniform over
--                  the co-kernel.  Concrete.
--   R5.4.D4 A*-F* (concrete) — nwfSixClass-exhaustive-concrete: the partition at the genuine H_I*.
--   R5.4.T1 NWF-6P, F*-empty — classFstar-empty: Class F* empty in every projection system (co-fixpoint
--                  dual of classF-empty, R0.4).  Disjointness of A*-F* is immediate (distinct combos).

-- ## R5.5 — Aspect-Type Determinacy.
-- A substrate's aspect type — WF (∞_M=∅), NWF (↓_M=∅), Mixed (both non-empty) — is a structural
-- consequence of its projection operator: the three types are predicates of projection alone, so ATD-Det
-- (T1) holds by construction.  The trichotomy (T5) is proved here.  Decidability on finite substrates
-- (ATD-Dec T2), undecidability (ATD-Und T3, Rice), and non-internalisability (ATD-NI T4) are
-- computability/meta-level theorems, deferred (registry below).

module R5-5 {Carrier : Set} where

  -- R5.5.D1 (ATD): WF / NWF / Mixed aspect types.
  aspect-type-WF : (Carrier → Carrier) → Set
  aspect-type-WF projection = (x : Carrier) → ¬ IsPersistent projection x

  aspect-type-NWF : (Carrier → Carrier) → Set
  aspect-type-NWF projection = (x : Carrier) → ¬ ConvergentInSteps projection x

  aspect-type-Mixed : (Carrier → Carrier) → Set
  aspect-type-Mixed projection =
    (Σ Carrier (λ x → ConvergentInSteps projection x)) × (Σ Carrier (λ x → IsPersistent projection x))

  -- R5.5.T5 (AspType-Tri), exhaustiveness: every substrate is WF, NWF, or Mixed.
  aspectType-trichotomy-exhaustive : (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier)
    → aspect-type-WF projection ⊎ (aspect-type-NWF projection ⊎ aspect-type-Mixed projection)
  aspectType-trichotomy-exhaustive em projection with em (Σ Carrier (λ x → IsPersistent projection x))
  ... | inr hnP = inl (λ x hpx → hnP (x , hpx))
  ... | inl hP with em (Σ Carrier (λ x → ConvergentInSteps projection x))
  ...   | inl hC  = inr (inr (hC , hP))
  ...   | inr hnC = inr (inl (λ x hcx → hnC (x , hcx)))

  -- R5.5.T5 (AspType-Tri), pairwise exclusivity (WF/NWF needs a non-empty witness).
  aspectType-WF-not-NWF : (projection : Carrier → Carrier) (x0 : Carrier)
    → aspect-type-WF projection → aspect-type-NWF projection → ⊥
  aspectType-WF-not-NWF projection x0 hWF hNWF = hWF x0 (hNWF x0)

  aspectType-WF-not-Mixed : (projection : Carrier → Carrier)
    → aspect-type-WF projection → aspect-type-Mixed projection → ⊥
  aspectType-WF-not-Mixed projection hWF (_ , (x , hpx)) = hWF x hpx

  aspectType-NWF-not-Mixed : (projection : Carrier → Carrier)
    → aspect-type-NWF projection → aspect-type-Mixed projection → ⊥
  aspectType-NWF-not-Mixed projection hNWF ((x , hcx) , _) = hNWF x hcx

  -- R5.5.T1 (ATD-Det): the aspect type is determined by the substrate — the predicates are functions of
  -- projection alone (no PA-* axiom), and on a non-empty substrate exactly one holds (total + single-valued).
  aspectType-determined : (em : (P : Set) → P ⊎ ¬ P) (projection : Carrier → Carrier) (x0 : Carrier)
    → (aspect-type-WF projection ⊎ (aspect-type-NWF projection ⊎ aspect-type-Mixed projection))
      × ((¬ (aspect-type-WF projection × aspect-type-NWF projection))
      × ((¬ (aspect-type-WF projection × aspect-type-Mixed projection))
      × (¬ (aspect-type-NWF projection × aspect-type-Mixed projection))))
  aspectType-determined em projection x0 =
    ( aspectType-trichotomy-exhaustive em projection
    , ( (λ { (hWF , hNWF) → aspectType-WF-not-NWF projection x0 hWF hNWF })
      , ( (λ { (hWF , hMixed) → aspectType-WF-not-Mixed projection hWF hMixed })
        , (λ { (hNWF , hMixed) → aspectType-NWF-not-Mixed projection hNWF hMixed }) )))

-- ## R5.5 — deferred-item registry.
--   R5.5.T2 ATD-Dec — decidable on finite substrates (bounded orbit + pigeonhole); needs finiteness model.
--   R5.5.T3 ATD-Und — undecidable in general (Rice): computability metatheorem.
--   R5.5.T4 ATD-NI  — non-internalisability: meta-language schema over all substrates (and Enc, R3.6).

-- ## R5.6 — Instance Classification and Degeneracy.
-- Mostly a meta-level classification instrument.  The one structural result: an injective projection
-- operator collapses the structural horizon (H_S false everywhere), so the six-class partition degenerates
-- to Classes A and D (the spec's canonical degeneracy example, D1/R2).  Class-Meta (T1) existence = R2.2
-- six-class partition; its minimality/meta-level clause, ClassTable-Meta (C1), and remarks R1/R3/R4 are
-- meta-level, deferred (registry below).

module R5-6 {Carrier : Set} where

  -- R5.6.D1 (Dege-Inv) / R5.6.R2 (Deg-OK): degeneracy witness — an injective projection operator has H_S
  -- false everywhere (ker is a singleton), collapsing the partition to Classes A and D.  Permitted.
  injective-imp-no-kernelHorizon : {projection : Carrier → Carrier}
    → IsInjective projection → (x : Carrier) → ¬ KernelHorizon projection x
  injective-imp-no-kernelHorizon hinj x (z , (hz , hzx)) = hzx (hinj z x hz)

-- ## R5.6 — deferred-item registry.
--   R5.6.R1 Class-Inst       — five-class canonical instantiations (= R2.2 occupancy classA..E-inhabited).
--   R5.6.D1 Dege-Inv (full)  — per-invariant degeneracy profile is a meta-level instrument; the structural-
--                              horizon case is injective-imp-no-kernelHorizon.
--   R5.6.T1 Class-Meta       — every instance has a (possibly degenerate) partition: existence = R2.2
--                              stratification; minimality + meta-level clauses rest on ATD-NI (R5.5.T4).
--   R5.6.C1 ClassTable-Meta; R3 Emp-Status; R4 Class-Ref — meta-level classification-table / refinement.

-- ════════════════════════════ R6 — The CRPT Tower ════════════════════════════

-- ## R6.1 — Abstraction as Epimorphism / Collapse.
-- CRPT's abstraction-concretisation duality is a Galois insertion α_M ⊣ γ_M with α_M(x)=CFix(ρ_M)(x)
-- (= ReachesFixpoint), γ_M = inclusion.  GC (T1) is RP=Abs (R1.8.T4) in α/γ notation; the kernel of the
-- collapse map is exactly ≃_M (Ker-Fib T2).  Reuses R1.8/R1.10/R1.12.  The quotient set Q_M / π_M
-- (D2/D3/L1), the Collapse(M) instance (T3/D4/T4/R3/C4), and the persistent α∞ ⊣ γ∞ (D5/T5/R4) are
-- deferred (registry below).

module R6-1 {Carrier : Set} where

  -- R6.1.T1 (GC): Galois connection biconditional — for a fixpoint f, CFix(x)=f iff x ≤_ρ f.
  galoisConnection : (projection : Carrier → Carrier) (x f : Carrier) → IsFixpoint projection f
    → (ReachesFixpoint projection x f → ReachableVia projection x f)
      × (ReachableVia projection x f → ReachesFixpoint projection x f)
  galoisConnection projection x f hf = ( (λ h → snd h) , (λ h → (hf , h)) )

  -- R6.1.C1 (GC1): retraction — a fixpoint abstracts to itself (CFix(f)=f).
  abstraction-retraction : (projection : Carrier → Carrier) (f : Carrier) → IsFixpoint projection f
    → ReachesFixpoint projection f f
  abstraction-retraction projection f hf = (hf , (0 , refl))

  -- R6.1.C2 (GC2): round-trip — x is observationally equivalent to its canonical form.
  abstraction-roundtrip : (projection : Carrier → Carrier) (x f : Carrier)
    → ReachesFixpoint projection x f → ObservableEquivalence projection x f
  abstraction-roundtrip projection x f h = (f , (h , abstraction-retraction projection f (fst h)))

  -- R6.1.T2 (Ker-Fib) / R6.1.C3 (GC3): the kernel of the abstraction map is ≃_M — for x,y reaching f,g,
  -- x ≃_M y iff f = g.
  kernel-is-observableEquivalence : (projection : Carrier → Carrier) (x y f g : Carrier)
    → ReachesFixpoint projection x f → ReachesFixpoint projection y g
    → (ObservableEquivalence projection x y → f ≡ g) × (f ≡ g → ObservableEquivalence projection x y)
  kernel-is-observableEquivalence projection x y f g hx hy = (fwd , bwd)
    where
      fwd : ObservableEquivalence projection x y → f ≡ g
      fwd (h , (hxh , hyh)) =
        trans (reaches-unique projection x f h hx hxh) (sym (reaches-unique projection y g h hy hyh))
      bwd : f ≡ g → ObservableEquivalence projection x y
      bwd e = (f , (hx , subst (λ w → ReachesFixpoint projection y w) (sym e) hy))

-- ## R6.1 — deferred-item registry.
--   R6.1.D1 GI / R1 GC-vs-R1.8 — the adjoint pair (= the lemmas above in structure form).
--   R6.1.D2 Quot-Proj / D3 Ab-Quot / L1 π-Sur — quotient set Q_M = ↓_M/≃_M and surjection π_M.
--   R6.1.T3 Abs-Coll / R2 2-Frame / D4 Collapse-Def / T4 Collapse-Instance / R3 Collapse-DegHor / C4
--        Collapse-Hom          — the Collapse(M) instance on Q_M and π_M as an instance homomorphism.
--   R6.1.D5 GI∞ / T5 GC∞ / R4 Graded-Abs — persistent Galois insertion α∞ ⊣ γ∞ (∞_M quotient by ≃∞).
