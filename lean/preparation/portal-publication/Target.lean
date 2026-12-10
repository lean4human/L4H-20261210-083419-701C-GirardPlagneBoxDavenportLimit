import Mathlib

-- SPDX-License-Identifier: Apache-2.0
-- Formulation adapted from TrureTuring at 1161e97e2525bf5f234321685d4420c8c52f30a4.
-- https://github.com/the-omega-institute/trureturing/blob/1161e97e2525bf5f234321685d4420c8c52f30a4/D5/S3/Arith/Lattices/CofactorKernel.lean
-- https://github.com/the-omega-institute/trureturing/blob/1161e97e2525bf5f234321685d4420c8c52f30a4/D5/S3/Arith/Lattices/GirardPlagneBoxLimit.lean

def GirardPlagneBoxTarget.total {d : ℕ} (f : (Fin d → ℤ) →₀ ℕ) : Fin d → ℤ :=
  f.sum (fun v n => (n : ℤ) • v)

def GirardPlagneBoxTarget.isMinimalZeroSum {d : ℕ} (f : (Fin d → ℤ) →₀ ℕ) : Prop :=
  f ≠ 0 ∧ GirardPlagneBoxTarget.total f = 0 ∧
    ∀ g : (Fin d → ℤ) →₀ ℕ, g ≤ f → g ≠ 0 → g ≠ f → GirardPlagneBoxTarget.total g ≠ 0

def GirardPlagneBoxTarget.lengths (d m k : ℕ) : Set ℕ :=
  {L | ∃ f : (Fin d → ℤ) →₀ ℕ, GirardPlagneBoxTarget.isMinimalZeroSum f ∧
    (↑f.support : Set (Fin d → ℤ)) ⊆ {v : Fin d → ℤ | ∀ i, |v i| ≤ (m : ℕ)} ∧
    f.support.card = k ∧ (f.sum fun _ n => n) = L}

noncomputable def GirardPlagneBoxTarget.D (d m k : ℕ) : ℕ :=
  sSup (GirardPlagneBoxTarget.lengths d m k)

/-- Girard and Plagne, arXiv:2610.16562v1, §2, p. 4. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 1 ≤ d →
    (∀ m : ℕ, 1 ≤ m →
      (GirardPlagneBoxTarget.lengths d m (d + 1)).Nonempty ∧
        BddAbove (GirardPlagneBoxTarget.lengths d m (d + 1))) ∧
    ∃ L : ℝ, Filter.Tendsto
      (fun m : ℕ => (GirardPlagneBoxTarget.D d m (d + 1) : ℝ) / (m : ℝ) ^ d)
      Filter.atTop (nhds L)
