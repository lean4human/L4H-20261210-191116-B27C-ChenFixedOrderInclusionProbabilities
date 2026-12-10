import Mathlib

open Filter MeasureTheory
open scoped BigOperators Topology

abbrev ChenFixedSizeSample (U : Type) (n : ℕ) :=
  {S : Finset U // S.card = n}

noncomputable def chenCenteredSampleMean {U : Type} [Fintype U]
    (n : ℕ) (y : U → ℝ) (S : ChenFixedSizeSample U n) : ℝ :=
  Real.sqrt (n : ℝ) *
    ((∑ i ∈ S.val, y i) / (n : ℝ) - (∑ i : U, y i) / (Fintype.card U : ℝ))

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 0 < r →
    ∃ (U : ℕ → Type) (populationFintype : ∀ m, Fintype (U m))
      (n : ℕ → ℕ) (y : (m : ℕ) → U m → ℝ),
      Tendsto n atTop atTop ∧
      Tendsto (fun m => @Fintype.card (U m) (populationFintype m)) atTop atTop ∧
      (∀ m, 0 < n m ∧ n m ≤ @Fintype.card (U m) (populationFintype m)) ∧
      ∃ (P Q : (m : ℕ) → ProbabilityMeasure (ChenFixedSizeSample (U m) (n m)))
        (μ ν : ProbabilityMeasure ℝ),
        (∀ m (A : Finset (U m)), A.card ≤ r →
          (P m : Measure (ChenFixedSizeSample (U m) (n m))) {S | A ⊆ S.val} =
          (Q m : Measure (ChenFixedSizeSample (U m) (n m))) {S | A ⊆ S.val}) ∧
        Tendsto (fun m => (P m).map
          (@chenCenteredSampleMean (U m) (populationFintype m) (n m) (y m))) atTop (𝓝 μ) ∧
        Tendsto (fun m => (Q m).map
          (@chenCenteredSampleMean (U m) (populationFintype m) (n m) (y m))) atTop (𝓝 ν) ∧
        ν ≠ μ
