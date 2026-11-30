module

/- Adapted from the Apache-2.0 Left to Solve submissions credited in formalization.yaml. -/

public import Mathlib.RingTheory.PowerSeries.Inverse
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Order.LiminfLimsup
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Simultaneous density for a reciprocal pair over the field with two elements

Roland Bacher's MathOverflow question 121196 (2013) asks if the average proportion of ones
in two reciprocal series can approach one on arbitrarily long common prefixes.
The constant coefficient is one so the inverse exists. Digits are first read as integers,
then averaged in the reals. The theorem concerns arbitrary formal power series.
Bacher posed a separate question for rational functions.
-/

@[expose] public section

namespace BinaryReciprocals

/-- The partial density `(∑_{j < n} (α_j + β_j)) / (2n)` of ones in `A` and `A⁻¹`. -/
noncomputable def partialDensity (A : PowerSeries (ZMod 2)) (n : ℕ) : ℝ :=
  (∑ j ∈ Finset.range n,
      (((PowerSeries.coeff j A).val : ℝ) + ((PowerSeries.coeff j A⁻¹).val : ℝ))) / (2 * n)

/-- `δ(A)`: the upper density of ones in `A` and `A⁻¹` together. -/
noncomputable def delta (A : PowerSeries (ZMod 2)) : ℝ :=
  Filter.limsup (partialDensity A) Filter.atTop

/-- Each positive tolerance admits a series whose joint upper density of ones with its
reciprocal exceeds one minus that tolerance. -/
theorem dense_inverse_pair : ∀ ε : ℝ, 0 < ε →
    ∃ A : PowerSeries (ZMod 2), PowerSeries.constantCoeff A = 1 ∧ 1 - ε < delta A := by
  sorry

end BinaryReciprocals
