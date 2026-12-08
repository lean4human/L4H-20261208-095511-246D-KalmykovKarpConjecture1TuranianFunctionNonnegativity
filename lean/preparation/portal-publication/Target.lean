import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open scoped BigOperators

/-- The elementary symmetric polynomial on the indexed entries of a vector. -/
noncomputable def KalmykovKarpFunction.esymm {p : ℕ} (a : Fin p → ℝ) (k : ℕ) : ℝ :=
  ((Finset.univ : Finset (Fin p)).val.map a).esymm k

/-- The consecutive comparisons of the ratio chain in equation (13). -/
def KalmykovKarpFunction.cond13 {p q : ℕ} (a : Fin p → ℝ) (b : Fin q → ℝ) : Prop :=
  ∀ j : ℕ, j < p →
    esymm b (q - j) / esymm a (p - j) ≤
      esymm b (q - j - 1) / esymm a (p - j - 1)

/-- The shifted Gamma product ratio used in equation (10). -/
noncomputable def KalmykovKarpFunction.coeff {p q : ℕ}
    (a : Fin p → ℝ) (b : Fin q → ℝ) (t : ℝ) : ℝ :=
  (∏ i, Real.Gamma (a i + t)) / ∏ j, Real.Gamma (b j + t)

/-- The Gamma-normalized hypergeometric series in equation (10). -/
noncomputable def KalmykovKarpFunction.fval {p q : ℕ}
    (a : Fin p → ℝ) (b : Fin q → ℝ) (μ x : ℝ) : ℝ :=
  ∑' n : ℕ, coeff a b (μ + n) * x ^ n / (n.factorial : ℝ)

/-- The generalized Turanian in equation (9). -/
noncomputable def KalmykovKarpFunction.turanian {p q : ℕ}
    (a : Fin p → ℝ) (b : Fin q → ℝ) (μ α β x : ℝ) : ℝ :=
  fval a b (μ + α) x * fval a b (μ + β) x -
    fval a b μ x * fval a b (μ + α + β) x

/-- The function nonnegativity clause of Conjecture 1 in the range of equation (13). -/
def wishpool_target_prop : Prop :=
  ∀ (p q : ℕ) (a : Fin p → ℝ) (b : Fin q → ℝ),
    1 ≤ p → p ≤ q → (∀ i, 0 < a i) → (∀ j, 0 < b j) →
      KalmykovKarpFunction.cond13 a b →
      ∀ μ α β x : ℝ, 1 ≤ μ → 0 ≤ α → 0 ≤ β → 0 ≤ x →
        0 ≤ KalmykovKarpFunction.turanian a b μ α β x
