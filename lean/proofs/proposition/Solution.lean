-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Analytic.Probability.FiniteNegativeRegression
import D5.S3.Analytic.Probability.SuHuTable41

open D5.S3.Analytic.Probability in
theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · intro ι C _ _ _ _ p hNRD hNotNA
    change FiniteNegativeRegression.FullNRD p at hNRD
    change ¬ FiniteNegativeRegression.NA p at hNotNA
    change 81 ≤ FiniteNegativeRegression.marginalProduct p
    apply le_of_not_gt
    intro hSmall
    exact hNotNA (FiniteNegativeRegression.na_of_fullNRD_of_marginalProduct_lt_81
      p hNRD hSmall)
  · refine ⟨SuHuTable41.tablePMF, ?_⟩
    change (∀ x, 0 < SuHuTable41.tablePMF x) ∧
      FiniteNegativeRegression.marginalProduct SuHuTable41.tablePMF = 81 ∧
      FiniteNegativeRegression.FullNRD SuHuTable41.tablePMF ∧
      ¬ FiniteNegativeRegression.NA SuHuTable41.tablePMF
    exact SuHuTable41.table_attainment
