-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Estimation.ChenFixedOrder.FixedOrderWitness

open ChenFixedOrderSampling
open D5.S3.Estimation.ChenFixedOrder.FixedOrderWitness
open D5.S3.Analytic.Probability.MomentPerturbation (standardGaussian)

theorem wishpool_solution : wishpool_target_prop := by
  intro r hr
  have hWitness := fixedOrderWitness_holds
  unfold fixedOrderWitness at hWitness
  obtain ⟨hSize, hPopulation, _, hOrders⟩ := hWitness
  obtain ⟨P, Q, ν, _, hMatch, hP, hQ, hNe⟩ := hOrders r hr
  have hValid (m : ℕ) : 0 < sampleSize m ∧ sampleSize m ≤ Fintype.card (Population m) := by
    refine ⟨sampleSize_pos m, ?_⟩
    simp only [Population, Fintype.card_prod, Fintype.card_fin]
    exact (sampleSize_le_stratumSize m).trans (by omega)
  have hEstimator (m : ℕ) :
      estimator m = chenCenteredSampleMean (sampleSize m) (populationValue m) := by
    funext S
    rfl
  refine ⟨Population, fun _ => inferInstance, sampleSize, populationValue,
    hSize, hPopulation, hValid, P, Q, standardGaussian, ν, ?_, ?_, ?_, hNe⟩
  · simpa only [inclusion] using hMatch
  · exact hP.congr (fun m => congrArg (fun f => (P m).map f) (hEstimator m))
  · exact hQ.congr (fun m => congrArg (fun f => (Q m).map f) (hEstimator m))
