-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.QuantumBounds.NegativityReductionInclusionRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  apply D5.S3.QuantumBounds.NegativityReductionInclusionRefutation.result
  unfold D5.S3.QuantumBounds.NegativityReductionInclusionRefutation.claim
  intro a b fintypeA decEqA fintypeB decEqB ρ χ hρ htrace hχ ha hb hneg
  have sameNegativity :
      negativityReductionNegativity ρ =
        D5.S3.QuantumBounds.NegativityReductionInclusionRefutation.negativity ρ := rfl
  have hbound : negativityReductionNegativity ρ ≤ ((χ : ℝ) - 1) / 2 :=
    le_of_eq (sameNegativity.trans hneg)
  exact @h a b fintypeA decEqA fintypeB decEqB ρ χ hρ htrace hχ ha hb hbound
