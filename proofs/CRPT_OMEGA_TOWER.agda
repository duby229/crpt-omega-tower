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

open import Agda.Primitive using (Level; lzero; lsuc; _⊔_)
open import Agda.Builtin.Equality using (_≡_; refl)
open import Agda.Builtin.Nat using (Nat; zero; suc; _+_)
open import Agda.Builtin.Sigma using (Σ; _,_; fst; snd)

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

-- ════════ RANK R0 — THE UNIVERSAL PROJECTION FRAMEWORK ════════

-- ── R0.1 — Projection Systems and Fibers ──
-- The universal layer: the one operation (`Min-Interp`, R1.1.R5) every rank
-- instantiates.  Developed on a carrier `alpha` with projection `pi`.
module R0-1 {alpha : Set} where

  -- R0.1.D1 (ProjSys): iterated projection π^n.
  iter : (alpha → alpha) → Nat → alpha → alpha
  iter pi zero    x = x
  iter pi (suc n) x = pi (iter pi n x)

  -- R0.1.D1: x ∈ Fix(π)  ⟺  π(x) = x.
  IsFix : (alpha → alpha) → alpha → Set
  IsFix pi x = pi x ≡ x

  -- a fixpoint absorbs all further iteration.
  iter-fix : (pi : alpha → alpha) (x : alpha) → IsFix pi x → (n : Nat) → iter pi n x ≡ x
  iter-fix pi x h zero    = refl
  iter-fix pi x h (suc n) = trans (cong pi (iter-fix pi x h n)) h

  -- self-contained nat arithmetic.
  add-0-r : (n : Nat) → n + 0 ≡ n
  add-0-r zero    = refl
  add-0-r (suc n) = cong suc (add-0-r n)

  add-suc-r : (n m : Nat) → n + suc m ≡ suc (n + m)
  add-suc-r zero    m = refl
  add-suc-r (suc n) m = cong suc (add-suc-r n m)

  -- additive laws of iteration (both associations).
  iter-add-l : (pi : alpha → alpha) (n m : Nat) (x : alpha)
             → iter pi (n + m) x ≡ iter pi m (iter pi n x)
  iter-add-l pi n zero    x rewrite add-0-r n     = refl
  iter-add-l pi n (suc m) x rewrite add-suc-r n m = cong pi (iter-add-l pi n m x)

  iter-add-r : (pi : alpha → alpha) (n m : Nat) (x : alpha)
             → iter pi (n + m) x ≡ iter pi n (iter pi m x)
  iter-add-r pi zero    m x = refl
  iter-add-r pi (suc n) m x = cong pi (iter-add-r pi n m x)

  -- R0.1.D1 (CNF_π): the orbit of x reaches the fixpoint f  (CNF_π(x) = f).
  -- A relation, because CNF_π exists only on Conv(π) (R0.2).
  ReachesFix : (alpha → alpha) → alpha → alpha → Set
  ReachesFix pi x f = IsFix pi f × Σ Nat (λ n → iter pi n x ≡ f)

  -- R0.2 (Conv), anticipated.
  Conv : (alpha → alpha) → alpha → Set
  Conv pi x = Σ alpha (λ f → ReachesFix pi x f)

  -- CNF_π is single-valued (π deterministic).
  reaches-unique : (pi : alpha → alpha) (x f g : alpha)
                 → ReachesFix pi x f → ReachesFix pi x g → f ≡ g
  reaches-unique pi x f g (hff , (n , hn)) (hgg , (m , hm)) =
    trans (sym (trans (iter-add-l pi n m x)
                      (trans (cong (iter pi m) hn) (iter-fix pi f hff m))))
          (trans (iter-add-r pi n m x)
                 (trans (cong (iter pi n) hm) (iter-fix pi g hgg n)))

  -- R0.1.D2 (≃_π): observable equivalence — both orbits reach a common fixpoint.
  ObsEq : (alpha → alpha) → alpha → alpha → Set
  ObsEq pi x y = Σ alpha (λ f → ReachesFix pi x f × ReachesFix pi y f)

  -- R0.1.D2 (L_π): fiber membership  z ∈ L_π(x)  ⟺  CNF_π(z) = CNF_π(x).
  InFiber : (alpha → alpha) → alpha → alpha → Set
  InFiber pi x z = ObsEq pi z x

  obsEq-symm : (pi : alpha → alpha) (x y : alpha) → ObsEq pi x y → ObsEq pi y x
  obsEq-symm pi x y (f , (hx , hy)) = (f , (hy , hx))

  obsEq-trans : (pi : alpha → alpha) (x y z : alpha)
              → ObsEq pi x y → ObsEq pi y z → ObsEq pi x z
  obsEq-trans pi x y z (f , (hxf , hyf)) (g , (hyg , hzg)) =
    (f , (hxf , subst (λ w → ReachesFix pi z w) (sym (reaches-unique pi y f g hyf hyg)) hzg))

  -- SPEC-FLAG resolved in rc9 (R0.1.D2): ≃_π reflexive *only on Conv(π)* (a PER).
  obsEq-refl-of-conv : (pi : alpha → alpha) (x : alpha) → Conv pi x → ObsEq pi x x
  obsEq-refl-of-conv pi x (f , hf) = (f , (hf , hf))

  -- R0.1.D3 (Obs_π): invariant I is π-observable at x — constant on L_π(x).
  Observable : {S : Set} (pi : alpha → alpha) (I : alpha → S) (x : alpha) → Set
  Observable pi I x = (z : alpha) → InFiber pi x z → I z ≡ I x

  -- R0.1.T1(a) (Fiber-Compl), scoped to Conv(π) per rc9 fix (two directions).
  fiber-compl-a-fwd : (pi : alpha → alpha) (x : alpha)
                    → ((z : alpha) → InFiber pi x z → z ≡ x)
                    → {S : Set} (I : alpha → S) → Observable pi I x
  fiber-compl-a-fwd pi x htriv I z hz = cong I (htriv z hz)

  fiber-compl-a-bwd : (pi : alpha → alpha) (x : alpha)
                    → ({S : Set} (I : alpha → S) → Observable pi I x)
                    → (z : alpha) → InFiber pi x z → z ≡ x
  fiber-compl-a-bwd pi x hall z hz = hall (λ w → w) z hz

  -- R0.1.T1(b) (Fiber-Compl): nontrivial fiber ⟺ some invariant unobservable.
  -- Forward witness = the spec's P_z(w) := (z ≡ w) : Set.
  fiber-compl-b-fwd : (pi : alpha → alpha) (x : alpha)
                    → Σ alpha (λ z → InFiber pi x z × ¬ (z ≡ x))
                    → Σ (Set) (λ S → Σ (alpha → S) (λ I →
                        Σ alpha (λ z → InFiber pi x z × ¬ (I z ≡ I x))))
  fiber-compl-b-fwd pi x (z , (hz , hzx)) =
    ( alpha , ((λ w → w) , (z , (hz , hzx))) )
  -- (identity invariant: (λ w → w) z ≡ (λ w → w) x  reduces to  z ≡ x,
  --  whose negation is exactly hzx — the cleanest unobservability witness.)

  fiber-compl-b-bwd : (pi : alpha → alpha) (x : alpha)
                    → Σ (Set) (λ S → Σ (alpha → S) (λ I →
                        Σ alpha (λ z → InFiber pi x z × ¬ (I z ≡ I x))))
                    → Σ alpha (λ z → InFiber pi x z × ¬ (z ≡ x))
  fiber-compl-b-bwd pi x (S , (I , (z , (hz , hIzx)))) =
    (z , (hz , (λ h → hIzx (cong I h))))

  -- R0.1.T1(c) (Fiber-Compl): π-observability ⟺ constancy on the fiber (def.).
  fiber-compl-c : {S : Set} (pi : alpha → alpha) (I : alpha → S) (x : alpha)
                → (Observable pi I x → ((z : alpha) → InFiber pi x z → I z ≡ I x))
                  × (((z : alpha) → InFiber pi x z → I z ≡ I x) → Observable pi I x)
  fiber-compl-c pi I x = ((λ h → h) , (λ h → h))

  -- R0.1.T2 (Reify-Mono): fibers monotone under refinement.
  reify-mono : (pi1 pi2 : alpha → alpha)
             → ((a b : alpha) → ObsEq pi1 a b → ObsEq pi2 a b)
             → (x z : alpha) → InFiber pi1 x z → InFiber pi2 x z
  reify-mono pi1 pi2 hfiner x z hz = hfiner z x hz

  -- ════════ R0.2 — Universal Orbit Fate Classification ════════
  -- Disjointness + π-closure of Conv are constructive; *exhaustiveness is
  -- classical* (spec: "follows from excluded middle"), so it takes EM as an
  -- explicit argument — faithful to "follows from EM" and --safe-clean.

  -- R0.2.D1 (Conv): convergent — ∃ n, π^n(x) ∈ Fix(π).
  ConvN : (alpha → alpha) → alpha → Set
  ConvN pi x = Σ Nat (λ n → IsFix pi (iter pi n x))

  -- R0.2.D1 (Pers): persistent — Pers(π) := 𝒰 \ Conv(π).
  Pers : (alpha → alpha) → alpha → Set
  Pers pi x = ¬ ConvN pi x

  -- the fate form agrees with the R0.1 reaches-a-fixpoint form Conv.
  convN→conv : (pi : alpha → alpha) (x : alpha) → ConvN pi x → Conv pi x
  convN→conv pi x (n , hn) = (iter pi n x , (hn , (n , refl)))
  conv→convN : (pi : alpha → alpha) (x : alpha) → Conv pi x → ConvN pi x
  conv→convN pi x (f , (hf , (n , hn))) = (n , subst (λ w → IsFix pi w) (sym hn) hf)

  -- π^k(π x) = π(π^k x) — projection commutes with iteration (shift).
  iter-shift : (pi : alpha → alpha) (k : Nat) (x : alpha)
             → iter pi k (pi x) ≡ pi (iter pi k x)
  iter-shift pi zero    x = refl
  iter-shift pi (suc j) x = cong pi (iter-shift pi j x)

  -- R0.2.L1 (Conv-Closed): Conv(π) is closed under π.
  conv-closed : (pi : alpha → alpha) (x : alpha) → ConvN pi x → ConvN pi (pi x)
  conv-closed pi x (n , hn) = (n , trans (cong pi hA) (trans hn (sym hA)))
    where
      hA : iter pi n (pi x) ≡ iter pi n x
      hA = trans (iter-shift pi n x) hn

  -- R0.2.T1 (Aspect-Dich): disjointness (constructive).
  aspect-dich-disjoint : (pi : alpha → alpha) (x : alpha) → ¬ (ConvN pi x × Pers pi x)
  aspect-dich-disjoint pi x (hc , hp) = hp hc

  -- R0.2.T1 (Aspect-Dich): exhaustiveness (classical; EM explicit).
  aspect-dich-exhaustive : ((P : Set) → P ⊎ ¬ P)
                         → (pi : alpha → alpha) (x : alpha) → ConvN pi x ⊎ Pers pi x
  aspect-dich-exhaustive em pi x = em (ConvN pi x)

  -- R0.2.T2 (Ax-Cov-U): metatheorem; formalizable kernel = the exhaustive
  -- dichotomy + conv-closed (π never crosses Conv→Pers; interface needs →_σ).
  ax-cov-kernel : ((P : Set) → P ⊎ ¬ P)
                → (pi : alpha → alpha) (x : alpha) → ConvN pi x ⊎ Pers pi x
  ax-cov-kernel em pi x = em (ConvN pi x)

  -- R0.2.R1 (Asp-PreAx, Remark): the dichotomy is pre-axiomatic (proofs use no
  -- projection-system axiom, only EM).  R0.2.T3 (CRPT-Aspects, Derived): the
  -- Instance theorem π := ρ_M (Conv = ↓_M, Pers = ∞_M), authored in the R1 block.

  -- ════════ R0.3 — Universal Horizon Predicates ════════
  -- rc9 fixes (found here): H_I over the one-step kernel ker_π (not the CNF-fiber,
  -- where it is degenerate); H_S is orbit-INVARIANT (hs-orbit-invariant).

  -- R0.3.D1 (H_S^π): structural ramification |L_π(x)| > 1.
  H-S : (alpha → alpha) → alpha → Set
  H-S pi x = Σ alpha (λ z → InFiber pi x z × ¬ (z ≡ x))

  -- R0.3.D1 (H_O^π).
  H-O : (alpha → alpha) → alpha → Set
  H-O pi x = IsFix pi x × H-S pi x

  -- R0.3.D1 (d_π, relational): least k with π^k(x) ∈ Fix(π).
  IsDepth : (alpha → alpha) → alpha → Nat → Set
  IsDepth pi x n = IsFix pi (iter pi n x) × ((m : Nat) → m < n → ¬ IsFix pi (iter pi m x))

  depth-unique : (pi : alpha → alpha) (x : alpha) (n m : Nat)
               → IsDepth pi x n → IsDepth pi x m → n ≡ m
  depth-unique pi x n m (hnf , hnl) (hmf , hml) with <-trichotomy n m
  ... | inl n<m       = ⊥-elim (hml n n<m hnf)
  ... | inr (inl n≡m) = n≡m
  ... | inr (inr m<n) = ⊥-elim (hnl m m<n hmf)

  -- R0.3.D1 (ker_π): one-step kernel (rc9-corrected H_I locus, matching R2.1.D2).
  InKer : (alpha → alpha) → alpha → alpha → Set
  InKer pi x z = pi z ≡ pi x

  SameSig : (alpha → alpha) → alpha → alpha → Set
  SameSig pi x z = (H-S pi x ↔ H-S pi z) × ((n : Nat) → IsDepth pi x n ↔ IsDepth pi z n)

  -- R0.3.D1 (H_I^π) over the kernel.
  H-I : (alpha → alpha) → alpha → Set
  H-I pi x = H-S pi x × ((z : alpha) → InKer pi x z → SameSig pi z x)

  -- R0.3.T1(a) (Horiz-Ind): H_S^π(x) ⟺ some invariant π-unobservable at x.
  horiz-ind-a-fwd : (pi : alpha → alpha) (x : alpha) → H-S pi x
                  → Σ Set (λ S → Σ (alpha → S) (λ I → Σ alpha (λ z → InFiber pi x z × ¬ (I z ≡ I x))))
  horiz-ind-a-fwd = fiber-compl-b-fwd
  horiz-ind-a-bwd : (pi : alpha → alpha) (x : alpha)
                  → Σ Set (λ S → Σ (alpha → S) (λ I → Σ alpha (λ z → InFiber pi x z × ¬ (I z ≡ I x))))
                  → H-S pi x
  horiz-ind-a-bwd = fiber-compl-b-bwd

  -- an orbit and its one-step tail reach the same fixpoints.
  reachesFix→ : (pi : alpha → alpha) (x f : alpha) → ReachesFix pi x f → ReachesFix pi (pi x) f
  reachesFix→ pi x f (hf , (zero  , hn)) = (hf , (zero , trans (cong pi hn) hf))
  reachesFix→ pi x f (hf , (suc k , hn)) = (hf , (k , trans (iter-shift pi k x) hn))
  reachesFix← : (pi : alpha → alpha) (x f : alpha) → ReachesFix pi (pi x) f → ReachesFix pi x f
  reachesFix← pi x f (hf , (m , hm)) = (hf , (suc m , trans (sym (iter-shift pi m x)) hm))

  -- the canonical fiber is constant along an orbit.
  obsEq-pi→ : (pi : alpha → alpha) (z x : alpha) → ObsEq pi z x → ObsEq pi z (pi x)
  obsEq-pi→ pi z x (f , (hz , hx)) = (f , (hz , reachesFix→ pi x f hx))
  obsEq-pi← : (pi : alpha → alpha) (z x : alpha) → ObsEq pi z (pi x) → ObsEq pi z x
  obsEq-pi← pi z x (f , (hz , hx)) = (f , (hz , reachesFix← pi x f hx))

  -- R0.3.T3(a) (corrected): H_S^π is ORBIT-INVARIANT for x ∈ Conv(π).
  hs-orbit-invariant : ((P : Set) → P ⊎ ¬ P) → (pi : alpha → alpha) (x : alpha) → Conv pi x
                     → (H-S pi x → H-S pi (pi x)) × (H-S pi (pi x) → H-S pi x)
  hs-orbit-invariant em pi x (f , hf) = (fwd , bwd)
    where
      hxpi : InFiber pi (pi x) x
      hxpi = (f , (hf , reachesFix→ pi x f hf))
      fwd : H-S pi x → H-S pi (pi x)
      fwd (z , (hz , hzx)) with em (z ≡ pi x)
      ... | inl hzpi = (x , (hxpi , λ hxeq → hzx (trans hzpi (sym hxeq))))
      ... | inr hzpi = (z , (obsEq-pi→ pi z x hz , hzpi))
      bwd : H-S pi (pi x) → H-S pi x
      bwd (z , (hz , hzpix)) with em (z ≡ x)
      ... | inl hzx = (pi x , (obsEq-symm pi x (pi x) hxpi , λ hpixeq → hzpix (trans hzx (sym hpixeq))))
      ... | inr hzx = (z , (obsEq-pi← pi z x hz , hzx))

  -- R0.3.T3(c): d_π strictly orbit-monotone — d_π(π x) = d_π(x) − 1.
  depth-step : (pi : alpha → alpha) (x : alpha) (n : Nat) → IsDepth pi x (suc n) → IsDepth pi (pi x) n
  depth-step pi x n (hf , hl) = (hf' , hl')
    where
      hf' : IsFix pi (iter pi n (pi x))
      hf' = subst (λ w → pi w ≡ w) (sym (iter-shift pi n x)) hf
      hl' : (m : Nat) → m < n → ¬ IsFix pi (iter pi m (pi x))
      hl' m m<n hcon = hl (suc m) (s≤s m<n) (subst (λ w → pi w ≡ w) (iter-shift pi m x) hcon)

  -- SameSig is an equivalence relation.
  sameSig-symm : (pi : alpha → alpha) (x z : alpha) → SameSig pi x z → SameSig pi z x
  sameSig-symm pi x z (h1 , h2) = ((snd h1 , fst h1) , (λ n → (snd (h2 n) , fst (h2 n))))
  sameSig-trans : (pi : alpha → alpha) (x y z : alpha)
                → SameSig pi x y → SameSig pi y z → SameSig pi x z
  sameSig-trans pi x y z (a1 , a2) (b1 , b2) =
    (((λ h → fst b1 (fst a1 h)) , (λ h → snd a1 (snd b1 h)))
    , (λ n → ((λ h → fst (b2 n) (fst (a2 n) h)) , (λ h → snd (a2 n) (snd (b2 n) h)))))

  -- R0.3.T2 (H_I-WD-U): H_I^π is well-defined — constant on each kernel.
  hi-wd : (pi : alpha → alpha) (x z : alpha) → InKer pi x z → (H-I pi x ↔ H-I pi z)
  hi-wd pi x z hxz = (fwd , bwd)
    where
      kzx : (w : alpha) → InKer pi z w → InKer pi x w
      kzx w h = trans h hxz
      kxz : (w : alpha) → InKer pi x w → InKer pi z w
      kxz w h = trans h (sym hxz)
      hzx : InKer pi z x
      hzx = sym hxz
      fwd : H-I pi x → H-I pi z
      fwd (hsx , hall) =
        ( snd (fst (hall z hxz)) hsx
        , (λ w hw → sameSig-trans pi w x z (hall w (kzx w hw)) (sameSig-symm pi z x (hall z hxz))) )
      bwd : H-I pi z → H-I pi x
      bwd (hsz , hall) =
        ( snd (fst (hall x hzx)) hsz
        , (λ w hw → sameSig-trans pi w z x (hall w (kxz w hw)) (sameSig-symm pi x z (hall x hzx))) )

  -- R0.3.R1/T1(b)(c)(d)/T3(b)/T4/T5: next increment / R2 block. Not stubbed.

-- R0.1.D1 (ProjSys): the projection system Π = (𝒰, π, →_σ) packaged.
record ProjSys : Set₁ where
  field
    Carrier  : Set
    proj     : Carrier → Carrier
    sigma    : Carrier → Carrier → Set
    elt      : Carrier            -- 𝒰 non-empty

-- R0.1.R1 (Fiber-InfoComp, Remark): fiber = information compression (commentary).
-- R0.1.T3 (CRPT-Fiber, Derived): the π:=ρ_M instance bridge — authored in the R1
-- block once ρ_M (R1.8) exists, as the engine defers it.  Not stubbed.
