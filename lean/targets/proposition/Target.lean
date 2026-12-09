import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.NumberTheory.Bernoulli

/-- The coefficient of index `j` in the `r`-th Catalan convolution power, by (1). -/
def CiglerConj8PenultimateResidue.catalanPowerCoeff (r j : ℕ) : ℚ :=
  (r : ℚ) / ((2 * j + r : ℕ) : ℚ) * ((2 * j + r).choose j : ℚ)

/-- The Hankel determinant `D_{r,0}(N)` of equation (2), with zero shift. -/
noncomputable def CiglerConj8PenultimateResidue.hankel (r N : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin N =>
    CiglerConj8PenultimateResidue.catalanPowerCoeff r (i.val + j.val)).det

/-- Cigler's Conjecture 8 for residue `k - 1`, equations (23) and (24). -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∃ p : Polynomial ℚ,
    (∀ n : ℕ, p.eval (n : ℚ) =
      (-1 : ℚ) ^ (n * k.choose 2 + (k + 2).choose 2) *
        CiglerConj8PenultimateResidue.hankel (2 * k) (k * n + (k - 1))) ∧
    p.degree = ((3 * (k - 2) : ℕ) : WithBot ℕ) ∧
    p.leadingCoeff = -(bernoulli (2 * k - 4) / ((2 * k - 4).factorial : ℚ)) *
      (2 * (k : ℚ)) ^ (2 * k - 4)
