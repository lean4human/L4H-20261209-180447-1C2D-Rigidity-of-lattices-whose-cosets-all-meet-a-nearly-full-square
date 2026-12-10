import Mathlib

-- Lemma (rigidity of a nearly full square), note.tex Section 3.
-- L is a subgroup of ℤ² of index n² - δ (0 ≤ δ < n, so the index is positive
-- and L has finite index); every coset of L meets {0,…,n-1}².
def wishpool_target_prop : Prop :=
  ∀ (n δ : ℕ) (L : AddSubgroup (ℤ × ℤ)),
    2 ≤ n → δ < n → L.index = n ^ 2 - δ →
    (∀ z : ℤ × ℤ, ∃ q : ℤ × ℤ,
        0 ≤ q.1 ∧ q.1 < (n : ℤ) ∧ 0 ≤ q.2 ∧ q.2 < (n : ℤ) ∧ z - q ∈ L) →
    ∃ A B : ℕ, A < n ∧ B < n ∧ ∃ ε : ℤ, (ε = 1 ∨ ε = -1) ∧
      A * B = δ ∧
      L = AddSubgroup.closure
        ({((n : ℤ), -ε * (B : ℤ)), (-(A : ℤ), ε * (n : ℤ))} : Set (ℤ × ℤ))
