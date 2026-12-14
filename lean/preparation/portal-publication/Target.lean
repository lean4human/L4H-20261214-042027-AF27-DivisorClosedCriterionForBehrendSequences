import Mathlib

def wishpool_target_prop : Prop := (
∀ A : Set ℕ,
  (∀ a ∈ A, 0 < a) →
    let prime : ℕ → ℕ := Nat.nth Nat.Prime
    let primePrefix := fun (j n : ℕ) =>
      (Finset.range j).prod (fun i => prime i ^ (Nat.factorization n) (prime i))
    let supported := fun (r s n : ℕ) =>
      0 < n ∧ ∀ i : ℕ, prime i ∣ n → r ≤ i ∧ i < s
    let blockWeight := fun (r s : ℕ) =>
      (Finset.Ico r s).prod (fun i => 1 - (1 : ℝ) / (prime i : ℝ))
    let admissible := fun (cuts : ℕ → ℕ) (levels : ℕ → Finset ℕ) =>
      StrictMono cuts ∧ levels 0 = {1} ∧
        ∀ k : ℕ,
          (∀ n ∈ levels (k + 1),
            supported (cuts 0) (cuts (k + 1)) n ∧
              (∀ d : ℕ, d ∣ n → d ∈ levels (k + 1)) ∧
              primePrefix (cuts k) n ∈ levels k) ∧
          (∀ m ∈ levels k, ∃ fiber : Finset ℕ,
            (∀ n : ℕ, n ∈ fiber ↔
              supported (cuts k) (cuts (k + 1)) n ∧ m * n ∈ levels (k + 1)) ∧
            blockWeight (cuts k) (cuts (k + 1)) *
              fiber.sum (fun n => (1 : ℝ) / (n : ℝ)) ≥
              1 - (1 : ℝ) / (2 : ℝ) ^ (k + 3))
    let multiples : Set ℕ := {n | 0 < n ∧ ∃ a ∈ A, a ∣ n}
    let densityOne : Prop :=
      Filter.Tendsto
        (fun x : ℕ => (Set.ncard (multiples ∩ Set.Icc 1 x) : ℝ) / (x : ℝ))
        Filter.atTop (nhds (1 : ℝ))
    densityOne ↔
      ∀ (cuts : ℕ → ℕ) (levels : ℕ → Finset ℕ), admissible cuts levels →
        ∃ k : ℕ, ∃ a ∈ A, a ∈ levels k
)
