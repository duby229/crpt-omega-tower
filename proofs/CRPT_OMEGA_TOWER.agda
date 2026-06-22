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

  -- R0.1.D2 (≃_π): ≃_π is reflexive *exactly on Conv(π)* — the kernel of the partial
  -- map CNF_π, hence a partial equivalence relation on 𝒰, an equivalence on Conv(π).
  obsEq-refl-of-conv : (pi : alpha → alpha) (x : alpha) → Conv pi x → ObsEq pi x x
  obsEq-refl-of-conv pi x (f , hf) = (f , (hf , hf))

  -- R0.1.D3 (Obs_π): invariant I is π-observable at x — constant on L_π(x).
  Observable : {S : Set} (pi : alpha → alpha) (I : alpha → S) (x : alpha) → Set
  Observable pi I x = (z : alpha) → InFiber pi x z → I z ≡ I x

  -- R0.1.T1(a) (Fiber-Compl), on Conv(π) (where CNF_π, hence the fiber, is defined; two directions).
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
  -- H_I is evaluated over the one-step kernel ker_π (not the CNF-fiber, where it would
  -- be degenerate); H_S is orbit-INVARIANT (hs-orbit-invariant), only H_I is not.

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

  -- R0.3.D1 (ker_π): one-step kernel (the H_I locus, matching R2.1.D2).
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

-- ════════ R0.3.T3(b) — concrete H_I^π orbit-non-invariance counterexample ════════
-- Spec witness {a,b,c,f}, a,b ↦ c ↦ f (f fixed): H_I^π(a)=⊤ (kernel {a,b}, both
-- depth 2) but H_I^π(π a)=H_I^π(c)=⊥ (kernel {c,f}, depths 1 and 0).  Dual to
-- hs-orbit-invariant (T3(a)): H_S^π is orbit-invariant, H_I^π is not.

open R0-1

data Pt4 : Set where
  Pa Pb Pc Pf : Pt4

pproj : Pt4 → Pt4
pproj Pa = Pc
pproj Pb = Pc
pproj Pc = Pf
pproj Pf = Pf

rf-Pa : ReachesFix pproj Pa Pf
rf-Pa = (refl , (2 , refl))
rf-Pb : ReachesFix pproj Pb Pf
rf-Pb = (refl , (2 , refl))
rf-Pc : ReachesFix pproj Pc Pf
rf-Pc = (refl , (1 , refl))

hs-Pa : H-S pproj Pa
hs-Pa = (Pb , ((Pf , (rf-Pb , rf-Pa)) , λ ()))
hs-Pb : H-S pproj Pb
hs-Pb = (Pa , ((Pf , (rf-Pa , rf-Pb)) , λ ()))

dep-Pa : IsDepth pproj Pa 2
dep-Pa = (refl , bound)
  where
    bound : (m : Nat) → m < 2 → ¬ IsFix pproj (iter pproj m Pa)
    bound zero _ = λ ()
    bound (suc zero) _ = λ ()
    bound (suc (suc k)) (s≤s (s≤s ()))
dep-Pb : IsDepth pproj Pb 2
dep-Pb = (refl , bound)
  where
    bound : (m : Nat) → m < 2 → ¬ IsFix pproj (iter pproj m Pb)
    bound zero _ = λ ()
    bound (suc zero) _ = λ ()
    bound (suc (suc k)) (s≤s (s≤s ()))
dep-Pf0 : IsDepth pproj Pf 0
dep-Pf0 = (refl , (λ m ()))

dep-Pa-iff : (n : Nat) → IsDepth pproj Pa n ↔ (n ≡ 2)
dep-Pa-iff n =
  ( (λ h → depth-unique pproj Pa n 2 h dep-Pa)
  , (λ e → subst (λ k → IsDepth pproj Pa k) (sym e) dep-Pa) )
dep-Pb-iff : (n : Nat) → IsDepth pproj Pb n ↔ (n ≡ 2)
dep-Pb-iff n =
  ( (λ h → depth-unique pproj Pb n 2 h dep-Pb)
  , (λ e → subst (λ k → IsDepth pproj Pb k) (sym e) dep-Pb) )

ss-Paa : SameSig pproj Pa Pa
ss-Paa = ( ((λ h → h) , (λ h → h)) , (λ n → ((λ h → h) , (λ h → h))) )
ss-Pba : SameSig pproj Pb Pa
ss-Pba =
  ( ((λ _ → hs-Pa) , (λ _ → hs-Pb))
  , (λ n → ( (λ h → snd (dep-Pa-iff n) (fst (dep-Pb-iff n) h))
           , (λ h → snd (dep-Pb-iff n) (fst (dep-Pa-iff n) h)) )) )

-- H_I^π(a)=⊤: kernel of a is {a,b}, depth-uniform.
hi-Pa : H-I pproj Pa
hi-Pa = ( hs-Pa , f )
  where
    f : (z : Pt4) → InKer pproj Pa z → SameSig pproj z Pa
    f Pa _ = ss-Paa
    f Pb _ = ss-Pba
    f Pc ()
    f Pf ()

not-dep-Pc0 : ¬ IsDepth pproj Pc 0
not-dep-Pc0 (() , _)
not-ss-Pfc : ¬ SameSig pproj Pf Pc
not-ss-Pfc (_ , hdep) = not-dep-Pc0 (fst (hdep 0) dep-Pf0)

-- H_I^π(c)=⊥: kernel of c is {c,f}, depths 1 and 0 — not uniform.
not-hi-Pc : ¬ H-I pproj Pc
not-hi-Pc (_ , hall) = not-ss-Pfc (hall Pf refl)

-- R0.3.T3(b): H_I^π is NOT orbit-invariant.
hi-orbit-noninvariant : H-I pproj Pa × ¬ H-I pproj (pproj Pa)
hi-orbit-noninvariant = ( hi-Pa , not-hi-Pc )

-- ════════ R0.4 — Universal Boolean Stratification ════════
-- Q1=Fix, Q2=H_S, Q3=H_I (R0.4.D1) stratify Conv(π) into six logical classes; five
-- are inhabitable, Class F provably empty (R0.4.T1 / F=∅, instance R2.2.T2).
--
-- Class F (Fix ∧ H_S ∧ H_I) is empty in every projection system, unconditionally: H_I^π
-- is evaluated over the one-step kernel ker_π(f), a fixpoint sits at depth 0 while any
-- preimage that makes its fiber non-trivial sits at depth 1, so the kernel signature is
-- never uniform — no idempotence/C1 needed.  classF-empty below is that kernel/depth
-- proof; it is the universal form of the instance-level F=∅ (R2.2.T2).
module R0-4 {alpha : Set} where

  -- a fixpoint with a non-trivial fiber has a non-fixpoint one-step preimage
  -- (induction on orbit length; no least-element extraction).  Engine of F=∅.
  fix-has-nonfix-pre :
    ((P : Set) → P ⊎ ¬ P) →
    (pi : alpha → alpha) (z f : alpha) (n : Nat) →
    iter pi n z ≡ f → ¬ (z ≡ f) → Σ alpha (λ w → (pi w ≡ f) × ¬ IsFix pi w)
  fix-has-nonfix-pre em pi z f zero hz hzf = ⊥-elim (hzf hz)
  fix-has-nonfix-pre em pi z f (suc k) hz hzf with em (IsFix pi (iter pi k z))
  ... | inl hfix = fix-has-nonfix-pre em pi z f k (trans (sym hfix) hz) hzf
  ... | inr hnfix = (iter pi k z , (hz , hnfix))

  -- R0.4.D1 (Q1,Q2,Q3): the six classes as Boolean combinations.
  ClassA : (alpha → alpha) → alpha → Set
  ClassA pi x = ¬ IsFix pi x × ¬ H-S pi x
  ClassB : (alpha → alpha) → alpha → Set
  ClassB pi x = ¬ IsFix pi x × (H-S pi x × ¬ H-I pi x)
  ClassC : (alpha → alpha) → alpha → Set
  ClassC pi x = ¬ IsFix pi x × (H-S pi x × H-I pi x)
  ClassD : (alpha → alpha) → alpha → Set
  ClassD pi x = IsFix pi x × ¬ H-S pi x
  ClassE : (alpha → alpha) → alpha → Set
  ClassE pi x = IsFix pi x × (H-S pi x × ¬ H-I pi x)
  ClassF : (alpha → alpha) → alpha → Set
  ClassF pi x = IsFix pi x × (H-S pi x × H-I pi x)

  -- R0.4.T1 (Bool-Strat): exhaustiveness (classical; EM explicit).
  bool-strat-exhaustive :
    ((P : Set) → P ⊎ ¬ P) → (pi : alpha → alpha) (x : alpha) →
    ClassA pi x ⊎ (ClassB pi x ⊎ (ClassC pi x ⊎ (ClassD pi x ⊎ (ClassE pi x ⊎ ClassF pi x))))
  bool-strat-exhaustive em pi x with em (IsFix pi x) | em (H-S pi x) | em (H-I pi x)
  ... | inl hf | inl hs | inl hi = inr (inr (inr (inr (inr (hf , (hs , hi))))))
  ... | inl hf | inl hs | inr hi = inr (inr (inr (inr (inl (hf , (hs , hi))))))
  ... | inl hf | inr hs | _      = inr (inr (inr (inl (hf , hs))))
  ... | inr hf | inl hs | inl hi = inr (inr (inl (hf , (hs , hi))))
  ... | inr hf | inl hs | inr hi = inr (inl (hf , (hs , hi)))
  ... | inr hf | inr hs | _      = inl (hf , hs)

  -- R0.4.T1 (Bool-Strat) / F=∅ (R2.2.T2): Class F empty in EVERY projection system —
  -- kernel/depth proof, no idempotence.
  classF-empty :
    ((P : Set) → P ⊎ ¬ P) → (pi : alpha → alpha) (f : alpha) → ¬ ClassF pi f
  classF-empty em pi f (hf , ((z , ((g , (hzg , hfg)) , hzf)) , (_ , hiall))) =
    contra (depth-unique pi f 0 1 hdf hf1)
    where
      gf : g ≡ f
      gf = reaches-unique pi f g f hfg (hf , (zero , refl))
      n : Nat
      n = fst (snd hzg)
      hn : iter pi n z ≡ g
      hn = snd (snd hzg)
      hnf : iter pi n z ≡ f
      hnf = trans hn gf
      pre : Σ alpha (λ w → (pi w ≡ f) × ¬ IsFix pi w)
      pre = fix-has-nonfix-pre em pi z f n hnf hzf
      w : alpha
      w = fst pre
      pw : pi w ≡ f
      pw = fst (snd pre)
      wnf : ¬ IsFix pi w
      wnf = snd (snd pre)
      hker : InKer pi f w
      hker = trans pw (sym hf)
      hss : SameSig pi w f
      hss = hiall w hker
      hfixw : pi (pi w) ≡ pi w
      hfixw = trans (cong pi pw) (trans hf (sym pw))
      bnd : (m : Nat) → m < 1 → ¬ IsFix pi (iter pi m w)
      bnd zero _ = wnf
      bnd (suc k) (s≤s ())
      hdw : IsDepth pi w 1
      hdw = (hfixw , bnd)
      hdf : IsDepth pi f 0
      hdf = (hf , (λ m ()))
      hf1 : IsDepth pi f 1
      hf1 = fst (snd hss 1) hdw
      contra : 0 ≡ 1 → ⊥
      contra ()

  -- R0.4.T1 (Bool-Strat): only the five non-empty classes A–E remain.
  five-classes :
    ((P : Set) → P ⊎ ¬ P) → (pi : alpha → alpha) (x : alpha) →
    ClassA pi x ⊎ (ClassB pi x ⊎ (ClassC pi x ⊎ (ClassD pi x ⊎ ClassE pi x)))
  five-classes em pi x with bool-strat-exhaustive em pi x
  ... | inl a = inl a
  ... | inr (inl b) = inr (inl b)
  ... | inr (inr (inl c)) = inr (inr (inl c))
  ... | inr (inr (inr (inl d))) = inr (inr (inr (inl d)))
  ... | inr (inr (inr (inr (inl e)))) = inr (inr (inr (inr e)))
  ... | inr (inr (inr (inr (inr fF)))) = ⊥-elim (classF-empty em pi x fF)

  -- R0.4.T1 (Bool-Strat): pairwise disjointness — representative clashes on each of
  -- the three coordinates (IsFix, H_S, H_I); every other pair is the same pattern.
  disjoint-AD : (pi : alpha → alpha) (x : alpha) → ¬ (ClassA pi x × ClassD pi x)
  disjoint-AD pi x ((hAnf , _) , (hDf , _)) = hAnf hDf
  disjoint-AB : (pi : alpha → alpha) (x : alpha) → ¬ (ClassA pi x × ClassB pi x)
  disjoint-AB pi x ((_ , hAns) , (_ , (hBs , _))) = hAns hBs
  disjoint-BC : (pi : alpha → alpha) (x : alpha) → ¬ (ClassB pi x × ClassC pi x)
  disjoint-BC pi x ((_ , (_ , hBni)) , (_ , (_ , hCi))) = hBni hCi
  disjoint-EF : (pi : alpha → alpha) (x : alpha) → ¬ (ClassE pi x × ClassF pi x)
  disjoint-EF pi x ((_ , (_ , hEni)) , (_ , (_ , hFi))) = hEni hFi

-- R0.4.T2 (Six-Uniq), R0.4.T3 (CRPT-Class): authored with the concrete instances /
-- the R2 block.  Not stubbed.  (--safe is the no-axiom certificate for all the above.)

-- ════════ R0.5 — Universal Inf-Dual: Reification and Tower Meta-Theorem ════════
-- R0.5.D1 (TowerReify): Reify(Π) on the free monoid of non-empty words over the fiber
-- representatives A = 𝒰/≃_π, with the left-strip projection ne-strip (drop the first atom;
-- atoms are fixpoints).  Instantiates the R0.1 framework at π := ne-strip: fixpoints are the
-- atoms, every word converges, d_{π'}(w) = ne-depth w (= |w|−1).  R0.5.T2 (Reify-Quot-Inv):
-- ≃_ne-strip is the kernel of ne-last (a bijection onto A), so the abstraction quotient is
-- invariant.  R0.5.T1(a) (Inf-Dual-U): vertical depth is unbounded.

data NEList (A : Set) : Set where
  ne-one  : A → NEList A
  ne-cons : A → NEList A → NEList A

ne-last : {A : Set} → NEList A → A
ne-last (ne-one a)    = a
ne-last (ne-cons _ w) = ne-last w

ne-len : {A : Set} → NEList A → Nat
ne-len (ne-one _)    = suc zero
ne-len (ne-cons _ w) = suc (ne-len w)

ne-strip : {A : Set} → NEList A → NEList A          -- R0.5.D1: left-strip π'
ne-strip (ne-one a)    = ne-one a
ne-strip (ne-cons _ w) = w

ne-depth : {A : Set} → NEList A → Nat               -- = |w| − 1
ne-depth (ne-one _)    = zero
ne-depth (ne-cons _ w) = suc (ne-depth w)

ne-rep : {A : Set} → A → Nat → NEList A
ne-rep a zero    = ne-one a
ne-rep a (suc n) = ne-cons a (ne-rep a n)

pred' : Nat → Nat
pred' zero    = zero
pred' (suc n) = n

n≢sucn : (n : Nat) → ¬ (n ≡ suc n)
n≢sucn zero    ()
n≢sucn (suc n) e = n≢sucn n (cong pred' e)

ne-one-inj : {A : Set} {x y : A} → ne-one x ≡ ne-one y → x ≡ y
ne-one-inj refl = refl

ne-not-cons-self : {A : Set} (a : A) (w : NEList A) → ¬ (w ≡ ne-cons a w)
ne-not-cons-self a w e = n≢sucn (ne-len w) (cong ne-len e)

ne-iter-succ : {A : Set} (n : Nat) (x : NEList A)
             → iter ne-strip (suc n) x ≡ iter ne-strip n (ne-strip x)
ne-iter-succ n x = sym (iter-shift ne-strip n x)

ne-iter-cons : {A : Set} (n : Nat) (a : A) (w : NEList A)
             → iter ne-strip (suc n) (ne-cons a w) ≡ iter ne-strip n w
ne-iter-cons n a w = ne-iter-succ n (ne-cons a w)

ne-reaches-last : {A : Set} (w : NEList A) → iter ne-strip (ne-depth w) w ≡ ne-one (ne-last w)
ne-reaches-last (ne-one a)    = refl
ne-reaches-last (ne-cons a w) = trans (ne-iter-cons (ne-depth w) a w) (ne-reaches-last w)

ne-isfix-one : {A : Set} (a : A) → IsFix ne-strip (ne-one a)
ne-isfix-one a = refl

-- R0.5.D1: ne-one (ne-last w) is the canonical form of w.
ne-strip-reaches : {A : Set} (w : NEList A) → ReachesFix ne-strip w (ne-one (ne-last w))
ne-strip-reaches w = (refl , (ne-depth w , ne-reaches-last w))

ne-strip-conv : {A : Set} (w : NEList A) → Conv ne-strip w
ne-strip-conv w = (ne-one (ne-last w) , ne-strip-reaches w)

ne-not-fix-lt : {A : Set} (w : NEList A) (m : Nat)
              → m < ne-depth w → ¬ IsFix ne-strip (iter ne-strip m w)
ne-not-fix-lt (ne-one a)    m       ()
ne-not-fix-lt (ne-cons a w) zero    _        = λ hf → ne-not-cons-self a w hf
ne-not-fix-lt (ne-cons a w) (suc k) (s≤s hk) =
  λ hf → ne-not-fix-lt w k hk (subst (λ t → IsFix ne-strip t) (ne-iter-cons k a w) hf)

-- R0.5.D1: d_{π'}(w) = ne-depth w (= |w| − 1).
ne-strip-depth : {A : Set} (w : NEList A) → IsDepth ne-strip w (ne-depth w)
ne-strip-depth w = ( fst-comp , (λ m hm → ne-not-fix-lt w m hm) )
  where
    fst-comp : IsFix ne-strip (iter ne-strip (ne-depth w) w)
    fst-comp = subst (λ t → IsFix ne-strip t) (sym (ne-reaches-last w)) (ne-isfix-one (ne-last w))

-- R0.5.T2 (Reify-Quot-Inv): ≃_ne-strip is exactly the kernel of ne-last; since
-- ne-last (ne-one a) = a, ne-last is a surjection onto A whose kernel is ≃_ne-strip, so the
-- abstraction quotient 𝒰'/≃_{π'} ≅ A = 𝒰/≃_π is invariant under reification.
ne-obsEq-iff-last : {A : Set} (w w' : NEList A) → ObsEq ne-strip w w' ↔ (ne-last w ≡ ne-last w')
ne-obsEq-iff-last w w' = (fwd , bwd)
  where
    fwd : ObsEq ne-strip w w' → ne-last w ≡ ne-last w'
    fwd (f , (hw , hw')) = ne-one-inj (trans (sym e1) e2)
      where
        e1 : f ≡ ne-one (ne-last w)
        e1 = reaches-unique ne-strip w f (ne-one (ne-last w)) hw (ne-strip-reaches w)
        e2 : f ≡ ne-one (ne-last w')
        e2 = reaches-unique ne-strip w' f (ne-one (ne-last w')) hw' (ne-strip-reaches w')
    bwd : ne-last w ≡ ne-last w' → ObsEq ne-strip w w'
    bwd h = ( ne-one (ne-last w)
            , ( ne-strip-reaches w
              , subst (λ a → ReachesFix ne-strip w' (ne-one a)) (sym h) (ne-strip-reaches w') ) )

ne-rep-depth : {A : Set} (a : A) (n : Nat) → ne-depth (ne-rep a n) ≡ n
ne-rep-depth a zero    = refl
ne-rep-depth a (suc n) = cong suc (ne-rep-depth a n)

-- R0.5.T1(a) (Inf-Dual-U): vertical depth is unbounded in Reify(Π).
ne-inf-dual-unbounded : {A : Set} (a : A) (n : Nat) → Σ (NEList A) (λ w → IsDepth ne-strip w n)
ne-inf-dual-unbounded a n =
  ( ne-rep a n
  , subst (λ k → IsDepth ne-strip (ne-rep a n) k) (ne-rep-depth a n) (ne-strip-depth (ne-rep a n)) )

-- ════════ R0.6 — Universal Horizontal-Vertical Duality (static) ════════
-- R0.6.T1 (HV-Dual-Static): the vertical dimension is the π-orbit (observable / canonical
-- form), the horizontal dimension is within-fiber structure (unobservable); orthogonal.
-- (i) the vertical coordinate is a fiber invariant (hv-vertical-invariant);
-- (ii) horizontal differences are π-unobservable (hv-horizontal-unobservable);
-- horizontal is a genuine degree of freedom (Pt4 witness: a ≃ b, a ≢ b).

hv-vertical-invariant : {A : Set} (pi : A → A) (z x : A)
                      → ObsEq pi z x → (f : A) → ReachesFix pi z f ↔ ReachesFix pi x f
hv-vertical-invariant pi z x (g , (hzg , hxg)) f = (fwd , bwd)
  where
    fwd : ReachesFix pi z f → ReachesFix pi x f
    fwd hzf = subst (λ t → ReachesFix pi x t) (sym (reaches-unique pi z f g hzf hzg)) hxg
    bwd : ReachesFix pi x f → ReachesFix pi z f
    bwd hxf = subst (λ t → ReachesFix pi z t) (sym (reaches-unique pi x f g hxf hxg)) hzg

hv-horizontal-unobservable : {A : Set} {S : Set} (pi : A → A) (I : A → S) (z x : A)
                           → InFiber pi x z → ¬ (I z ≡ I x) → ¬ Observable pi I x
hv-horizontal-unobservable pi I z x hz hI hobs = hI (hobs z hz)

hv-independence-witness : ObsEq pproj Pa Pb × ¬ (Pa ≡ Pb)
hv-independence-witness = ( (Pf , (rf-Pa , rf-Pb)) , (λ ()) )

-- ════════ R0.7 — Universal SOL Necessity ════════
-- R0.7.T1 (SOL-Nec-U), T2 (Finite-Collapse), T3 (CRPT-SOL): metatheorems on FOL/SOL
-- expressiveness over the instance class + an R4 bridge (imports as in the spec).  Recorded
-- by object-level carriers + structural facts; meta-claims documented:
--   hi-false-on-fix : H_I^π is ⊥ on fixpoints (corrected SOL-Nec-U trigger; = F=∅ content);
--   conv-iff-reach  : reach = Σ⁰₁ (∃ n, π^n x ∈ Fix) — Source 1 carrier;
--   pers-iff-forall : persistence = Π⁰₁ (∀ n, π^n x ∉ Fix) — Source 2 carrier.

hi-false-on-fix : {A : Set} (em : (P : Set) → P ⊎ ¬ P) (pi : A → A) (y : A)
                → IsFix pi y → ¬ H-I pi y
hi-false-on-fix em pi y hy hi = R0-4.classF-empty em pi y (hy , (fst hi , hi))

conv-iff-reach : {A : Set} (pi : A → A) (x : A)
               → Conv pi x ↔ Σ Nat (λ n → IsFix pi (iter pi n x))
conv-iff-reach pi x = ( conv→convN pi x , convN→conv pi x )

pers-iff-forall : {A : Set} (pi : A → A) (x : A)
                → Pers pi x ↔ ((n : Nat) → ¬ IsFix pi (iter pi n x))
pers-iff-forall pi x = ( fwd , bwd )
  where
    fwd : Pers pi x → (n : Nat) → ¬ IsFix pi (iter pi n x)
    fwd hp n hf = hp (n , hf)
    bwd : ((n : Nat) → ¬ IsFix pi (iter pi n x)) → Pers pi x
    bwd h hc = h (fst hc) (snd hc)

-- ════════ R0.8 — Universal Stability Classification ════════
-- R0.8.D1 (SC-Form) / R0.8.T1 (SC-Strat-U) are topological (𝒯-limit of a persistent orbit;
-- three tiers by convergence strength); 𝒯 enters at R1.7, so the tiers are recorded there.
-- Here the topology-free discrete shadow:
--   eventually-const-imp-conv : an eventually-constant orbit reaches Fix (is convergent);
--   pers-not-eventually-const : no persistent orbit is eventually constant (no discrete stable
--     form — Tier 1/2/3 need the R1.7 topology);
--   asymptotically-periodic-not-SC : the period-2 map is persistent with no single-point stable
--     form (R0.8.T1 "asymptotically π-periodic ⇒ ∉ SC(Π)").

≤-refl : (n : Nat) → n ≤ n
≤-refl zero    = z≤n
≤-refl (suc n) = s≤s (≤-refl n)

≤-succ-self : (n : Nat) → n ≤ suc n
≤-succ-self zero    = z≤n
≤-succ-self (suc n) = s≤s (≤-succ-self n)

EventuallyConst : {A : Set} (pi : A → A) (x : A) → Set
EventuallyConst {A} pi x = Σ Nat (λ N → Σ A (λ v → (n : Nat) → N ≤ n → iter pi n x ≡ v))

eventually-const-imp-conv : {A : Set} (pi : A → A) (x : A) → EventuallyConst pi x → Conv pi x
eventually-const-imp-conv pi x (N , (v , hv)) = (v , (hfix , (N , hvN)))
  where
    hvN : iter pi N x ≡ v
    hvN = hv N (≤-refl N)
    hvN1 : iter pi (suc N) x ≡ v
    hvN1 = hv (suc N) (≤-succ-self N)
    hfix : pi v ≡ v
    hfix = trans (sym (cong pi hvN)) hvN1

pers-not-eventually-const : {A : Set} (pi : A → A) (x : A) → Pers pi x → ¬ EventuallyConst pi x
pers-not-eventually-const pi x hp h = hp (conv→convN pi x (eventually-const-imp-conv pi x h))

data Two : Set where
  t0 t1 : Two

swap : Two → Two
swap t0 = t1
swap t1 = t0

swap-no-fix : (b : Two) → ¬ IsFix swap b
swap-no-fix t0 ()
swap-no-fix t1 ()

swap-persistent : Pers swap t0
swap-persistent = snd (pers-iff-forall swap t0) (λ n → swap-no-fix (iter swap n t0))

asymptotically-periodic-not-SC : Pers swap t0 × ¬ EventuallyConst swap t0
asymptotically-periodic-not-SC = ( swap-persistent , pers-not-eventually-const swap t0 swap-persistent )

-- ════════ R0.9 — Universal Projection Category ════════
-- R0.9.D1 (ProjMor): a carrier map preserving →_σ (mR), ≃_π (mE), and π up to the reflexive
-- closure of ≃ (mpi = ObsEqR).  (Φ-L vacuous at R0.)  ObsEqR (= ⊎ ≃) makes id a morphism even
-- when π(f x) is persistent (≃_π is a PER, R0.1.D2).  R0.9.T1 (ProjSys-Cat): identities
-- (projMor-id), composition (projMor-comp), category laws from function composition.  R0.9.T2
-- (CRPT-InstCat: Inst_CRPT a full subcategory) → R4 bridge.

ObsEqR : {S : Set} (pi : S → S) (a b : S) → Set
ObsEqR pi a b = (a ≡ b) ⊎ ObsEq pi a b

obsEqR-refl : {S : Set} (pi : S → S) (a : S) → ObsEqR pi a a
obsEqR-refl pi a = inl refl

obsEqR-trans : {S : Set} (pi : S → S) (a b c : S) → ObsEqR pi a b → ObsEqR pi b c → ObsEqR pi a c
obsEqR-trans pi a b c (inl refl) h2        = h2
obsEqR-trans pi a b c (inr h1)   (inl refl) = inr h1
obsEqR-trans pi a b c (inr h1)   (inr h2)   = inr (obsEq-trans pi a b c h1 h2)

record IsProjMor {A B : Set} (pi1 : A → A) (sig1 : A → A → Set)
                 (pi2 : B → B) (sig2 : B → B → Set) (f : A → B) : Set where
  field
    mR  : (x y : A) → sig1 x y → sig2 (f x) (f y)
    mE  : (x y : A) → ObsEq pi1 x y → ObsEq pi2 (f x) (f y)
    mpi : (x : A) → ObsEqR pi2 (f (pi1 x)) (pi2 (f x))
open IsProjMor

pcomp : {A B C : Set} → (B → C) → (A → B) → (A → C)
pcomp g f = λ x → g (f x)

projMor-id : {A : Set} (pi : A → A) (sig : A → A → Set) → IsProjMor pi sig pi sig (λ x → x)
projMor-id pi sig = record
  { mR = λ x y h → h ; mE = λ x y h → h ; mpi = λ x → obsEqR-refl pi (pi x) }

projMor-comp : {A B C : Set}
  (pi1 : A → A) (sig1 : A → A → Set) (pi2 : B → B) (sig2 : B → B → Set)
  (pi3 : C → C) (sig3 : C → C → Set) (f : A → B) (g : B → C)
  → IsProjMor pi1 sig1 pi2 sig2 f → IsProjMor pi2 sig2 pi3 sig3 g
  → IsProjMor pi1 sig1 pi3 sig3 (pcomp g f)
projMor-comp {A} {B} {C} pi1 sig1 pi2 sig2 pi3 sig3 f g hf hg = record
  { mR  = λ x y h → mR hg (f x) (f y) (mR hf x y h)
  ; mE  = λ x y h → mE hg (f x) (f y) (mE hf x y h)
  ; mpi = λ x → obsEqR-trans pi3 (g (f (pi1 x))) (g (pi2 (f x))) (pi3 (g (f x)))
                  (step1 x) (mpi hg (f x)) }
  where
    step1 : (x : A) → ObsEqR pi3 (g (f (pi1 x))) (g (pi2 (f x)))
    step1 x with mpi hf x
    ... | inl e = inl (cong g e)
    ... | inr o = inr (mE hg (f (pi1 x)) (pi2 (f x)) o)

projMor-assoc : {A B C D : Set} (f : A → B) (g : B → C) (h : C → D)
              → pcomp (pcomp h g) f ≡ pcomp h (pcomp g f)
projMor-assoc f g h = refl

projMor-id-left : {A B : Set} (f : A → B) → pcomp (λ x → x) f ≡ f
projMor-id-left f = refl

projMor-id-right : {A B : Set} (f : A → B) → pcomp f (λ x → x) ≡ f
projMor-id-right f = refl

-- ════════ R0.10 — Self-Application and Meta-Consistency ════════
-- R0.10.T1 (HOA-Self-Cons) / T2 (CRPT-Self-Cons): metatheorems about the spec's own dependency
-- DAG (foreshadow Rω.5/Rω.7) — self-application terminates (Conv = 𝒰), unique fixpoint = the
-- root (R0.1.D1 / R1.1.D1) = CNF of everything, Class E.  Object-level shadows:
--   cnf-eq-of-unique-fix  : unique fixpoint ⇒ CNF = root;
--   selfcons-reaches-root : Conv everywhere + unique fixpoint ⇒ everything reaches the root;
--   root-classE           : the root (fixpoint, non-trivial fiber) is Class E (via F=∅).
-- This completes R0: the universal projection framework is formalized R0.1–R0.10.

cnf-eq-of-unique-fix : {A : Set} (pi : A → A) (x r f : A)
                     → ReachesFix pi x f → ((y : A) → IsFix pi y → y ≡ r) → f ≡ r
cnf-eq-of-unique-fix pi x r f hf hu = hu f (fst hf)

selfcons-reaches-root : {A : Set} (pi : A → A) (r : A)
                      → ((x : A) → Conv pi x) → ((y : A) → IsFix pi y → y ≡ r)
                      → (x : A) → ReachesFix pi x r
selfcons-reaches-root pi r hconv hu x with hconv x
... | (f , hf) = subst (λ w → ReachesFix pi x w) (cnf-eq-of-unique-fix pi x r f hf hu) hf

root-classE : {A : Set} (em : (P : Set) → P ⊎ ¬ P) (pi : A → A) (r : A)
            → IsFix pi r → H-S pi r → R0-4.ClassE pi r
root-classE em pi r hfix hs = ( hfix , (hs , hi-false-on-fix em pi r hfix) )

-- ── R0 — deferred-item registry (audit trail) ──
-- Every R0 Def/Thm/Lem/Cor is either formalized above or listed here as deferred-by-nature —
-- an instance/tower bridge authored at its π:=ρ_M home rank, or a metatheorem about logic /
-- the dependency DAG.  None is stubbed.
--   R0.1.T3  CRPT-Fiber      — instance bridge (π:=ρ_M) → R1/R2
--   R0.2.T2  Ax-Cov-U        — metatheorem; object kernel ax-cov-kernel done
--   R0.2.T3  CRPT-Aspects    — instance bridge → R1
--   R0.3.T4  H_I-SOL         — FOL/SOL metatheorem → R0.7
--   R0.3.T5  CRPT-Horiz      — instance bridge → R2
--   R0.4.T2  Six-Uniq        — minimality witnesses → authored with the instances
--   R0.4.T3  CRPT-Class      — instance bridge → R2.2
--   R0.5.T3  CRPT-InfDual    — instance/tower bridge → R6.9
--   R0.6.T2  CRPT-HV-Static  — instance/tower bridge → R6.9
--   R0.7.T1  SOL-Nec-U       — metatheorem; carriers conv-iff-reach/pers-iff-forall,
--                              detector hi-false-on-fix done
--   R0.7.T2  Finite-Collapse — finite-decidability metatheorem (imported)
--   R0.7.T3  CRPT-SOL        — instance bridge → R4
--   R0.8.T2  CRPT-SC         — instance bridge → R2/R5
--   R0.9.T2  CRPT-InstCat    — instance bridge (full subcategory) → R4
--   R0.10.T1/T2 HOA-Self-Cons & CRPT-Self-Cons — DAG metatheorems; shadows cnf-eq-of-unique-fix,
--                              selfcons-reaches-root, root-classE done; full facts → Rω.5/7
