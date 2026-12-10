import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Kronecker

def negativityReductionPartialTranspose {a b : Type}
    (ρ : Matrix (a × b) (a × b) ℂ) : Matrix (a × b) (a × b) ℂ :=
  fun i j => ρ (i.1, j.2) (j.1, i.2)

noncomputable def negativityReductionNegativity {a b : Type}
    [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  (RCLike.re (Matrix.trace
    (CFC.sqrt ((negativityReductionPartialTranspose ρ)ᴴ *
      negativityReductionPartialTranspose ρ))) - 1) / 2

noncomputable def negativityReductionPartialTraceRight {a b : Type} [Fintype b]
    (ρ : Matrix (a × b) (a × b) ℂ) : Matrix a a ℂ :=
  fun i j => ∑ k : b, ρ (i, k) (j, k)

def wishpool_target_prop : Prop :=
  ∀ (a b : Type) [Fintype a] [DecidableEq a] [Fintype b] [DecidableEq b]
    (ρ : Matrix (a × b) (a × b) ℂ) (χ : ℕ),
    ρ.PosSemidef → ρ.trace = 1 → 1 ≤ χ →
    χ ≤ Fintype.card a → χ ≤ Fintype.card b →
    negativityReductionNegativity ρ ≤ ((χ : ℝ) - 1) / 2 →
    (negativityReductionPartialTraceRight ρ ⊗ₖ (1 : Matrix b b ℂ) -
      ((χ : ℂ)⁻¹) • ρ).PosSemidef
