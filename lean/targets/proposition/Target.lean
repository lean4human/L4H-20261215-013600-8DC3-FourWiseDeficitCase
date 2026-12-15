import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def degree {n : ℕ} (F : Family n) (x : Fin n) : ℕ :=
  (F.filter fun A => x ∈ A).card

def covering {n : ℕ} (F : Family n) : Prop :=
  ∀ x : Fin n, ∃ A ∈ F, x ∈ A

def downset {n : ℕ} (F : Family n) : Prop :=
  ∀ A ∈ F, ∀ B ⊆ A, B ∈ F

def unionDeficitAtLeast {n : ℕ} (F : Family n) (r d : ℕ) : Prop :=
  ∀ A : Fin r → Finset (Fin n), (∀ i, A i ∈ F) →
    ((Finset.univ.biUnion A).card : ℕ) + d ≤ n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ F : Family n, covering F → downset F → unionDeficitAtLeast F 4 1 →
    unionDeficitAtLeast F 3 2 → ¬ unionDeficitAtLeast F 3 3 →
    unionDeficitAtLeast F 2 4 → ∃ x : Fin n, 32 * degree F x < 2 ^ n
