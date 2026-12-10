import Mathlib

open PowerSeries
open scoped BigOperators

/-- The Jacobi theta series with sign `(-1)^N` in degree `N` at each square contribution. -/
noncomputable def HannaA379764.theta4 : PowerSeries ℚ :=
  mk fun N => ∑ n ∈ Finset.Icc (-(N : ℤ)) N, if n ^ 2 = (N : ℤ) then (-1 : ℚ) ^ N else 0

/-- The summand uses integer powers in the rational Laurent series field. -/
noncomputable def HannaA379764.term (A : PowerSeries ℚ) (n : ℤ) : LaurentSeries ℚ :=
  let B : LaurentSeries ℚ := HahnSeries.ofPowerSeries ℤ ℚ A
  ((4 : LaurentSeries ℚ) ^ n * B ^ n - 4 * B) ^ (n + 1)

/-- A normalized solution satisfies the coefficient identity in every specified symmetric window. -/
def HannaA379764.IsGF (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 0 ∧ coeff 1 A = 1 ∧
    ∀ N K : ℕ, N + 1 ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K, (HannaA379764.term A j).coeff (N : ℤ)) =
        2 * coeff N HannaA379764.theta4

/-- Existence and the two coefficient conjectures in the COMMENTS of OEIS A379764. -/
def wishpool_target_prop : Prop :=
  (∃ A, HannaA379764.IsGF A) ∧
    ∀ A, HannaA379764.IsGF A → ∀ n : ℕ, 0 < n → ∃ m : ℤ, coeff n A = m ∧
      (Odd m ↔ IsSquare n) ∧
      (m ≡ (-1) ^ (n - 1) [ZMOD 4] ↔ IsSquare n) ∧ (¬ IsSquare n → (4 : ℤ) ∣ m)
