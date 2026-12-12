import Mathlib

def wishpool_target_prop : Prop :=
  let triangular : ℕ → ℕ := fun t => t * (t + 1) / 2
  let block : ℕ → ℕ := fun q => (Nat.sqrt (8 * q) + 1) / 2
  let isArray : (ℕ → ℕ → ℕ) → Prop := fun A =>
    (∀ k : ℕ, A 0 k = 1) ∧
    (∀ n : ℕ, 0 < n → A n 0 = 0) ∧
    (∀ n k : ℕ, 0 < n → 0 < k →
      A n k = A n (k - block k) + (n + block k - 1) * A (n - 1) k)
  (∃ A : ℕ → ℕ → ℕ, isArray A) ∧
    ∀ A : ℕ → ℕ → ℕ, isArray A →
      ∀ n k m : ℕ,
        Finset.sum (Finset.range (n + 1))
          (fun j => A (n - j) (k + triangular (k + m + j))) =
        A n (triangular (k + m + 1) - m)
