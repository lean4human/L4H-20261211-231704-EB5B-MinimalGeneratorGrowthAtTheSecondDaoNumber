import Mathlib

open IsLocalRing

def wishpool_target_prop : Prop :=
  ∀ (R : Type*) [CommRing R] [regular : IsRegularLocalRing R]
    [Infinite (ResidueField R)] (hdim : ringKrullDim R = 2) (I : Ideal R),
    I.radical = maximalIdeal R →
    let m := maximalIdeal R
    let cotangentDimension : Module.finrank (ResidueField R) (CotangentSpace R) = 2 := by
      have h := (IsRegularLocalRing.iff_finrank_cotangentSpace R).mp regular
      rw [hdim] at h
      exact_mod_cast h
    let coordinates := (Module.finBasisOfFinrankEq _ _ cotangentDimension).equivFun
    let fullThresholds : Set ℕ :=
      {a | ∀ n ≥ a,
        let J := I * m ^ n
        ∃ p : MvPolynomial (Fin 2) (ResidueField R), p ≠ 0 ∧
          ∀ x : m, MvPolynomial.eval (coordinates (m.toCotangent x)) p ≠ 0 →
            J.colon ({(x : R)} : Set R) = J.colon (m : Set R)}
    let weaklyFullThresholds : Set ℕ :=
      {a | ∀ n ≥ a, ((I * m ^ n) * m).colon (m : Set R) = I * m ^ n}
    let generatorCount (J : Ideal R) : ℕ :=
      sInf {n : ℕ | ∃ generators : Finset R,
        generators.card = n ∧ Ideal.span (generators : Set R) = J}
    let t := sInf fullThresholds
    1 ≤ sInf weaklyFullThresholds →
      generatorCount (I * m ^ (t + 1)) = generatorCount (I * m ^ t) + 1
