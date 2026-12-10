import Mathlib

open Filter Finset
open scoped Topology

def a082489Sequence (n : ℕ) : ℕ :=
  ∑ k ∈ range (n + 1), ∏ j ∈ range 5, (n + j * k).choose k

noncomputable def a082489GrowthPolynomial (d : ℝ) : ℝ :=
  (d - 1)^5 - 3125 * d^4

noncomputable def a082489ConstantPolynomial (d : ℝ) : ℝ :=
  -72*d^4 + 225344*d^3 + 49360*d^2 + 561*d - 193

noncomputable def a082489QuotedConstant (d : ℝ) : ℝ :=
  Real.sqrt (a082489ConstantPolynomial d / Real.pi^4) / 100

def wishpool_target_prop : Prop :=
  (∃! d : ℝ, 1 < d ∧ a082489GrowthPolynomial d = 0) ∧
  ∀ d : ℝ, 1 < d → a082489GrowthPolynomial d = 0 →
    0 < a082489QuotedConstant d ∧
    Tendsto (fun n : ℕ => (n : ℝ)^2 * (a082489Sequence n : ℝ) / d^n)
      atTop (𝓝 (a082489QuotedConstant d))
