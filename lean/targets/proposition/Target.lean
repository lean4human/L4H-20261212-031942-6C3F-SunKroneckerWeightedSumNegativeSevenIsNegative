import Mathlib

/-- The Kronecker symbol with numerator negative seven at positive denominators. -/
private def sunKroneckerNegSeven (n : ℕ) : ℤ :=
  let r := n % 7
  if r = 0 then 0
  else if r = 1 ∨ r = 2 ∨ r = 4 then 1
  else -1

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 1 ≤ x →
    Finset.sum (Finset.Icc (1 : ℕ) ⌊x⌋₊)
      (fun n => (-1 : ℤ) ^ (n - ArithmeticFunction.cardFactors n) *
        sunKroneckerNegSeven n) < 0
