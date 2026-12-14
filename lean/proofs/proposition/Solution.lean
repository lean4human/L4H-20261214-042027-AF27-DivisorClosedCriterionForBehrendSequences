import Mathlib
import Target
import BehrendAllowed

/- The proof transports the published finite-test criterion to the frozen target. -/
open Filter
open scoped Topology BigOperators
open Erdos691.Adaptive

private theorem BehrendBridge.supported_iff (lo hi n : ℕ) :
    SupportedOn lo hi n ↔ (0 < n ∧ ∀ i : ℕ, Nat.nth Nat.Prime i ∣ n → lo ≤ i ∧ i < hi) := by
  constructor
  · rintro ⟨pos, h⟩
    refine ⟨pos, fun i hi' => ?_⟩
    obtain ⟨j, hlo, hhi, heq⟩ :=
      h _ ((prime_is_prime i).mem_primeFactors hi' pos.ne')
    have eq : j = i := prime_injective heq
    subst j
    exact ⟨hlo, hhi⟩
  · rintro ⟨pos, h⟩
    refine ⟨pos, fun q hq => ?_⟩
    let i := Nat.count Nat.Prime q
    have eq : prime i = q := Nat.nth_count (Nat.prime_of_mem_primeFactors hq)
    have divides : prime i ∣ n := eq.symm ▸ Nat.dvd_of_mem_primeFactors hq
    obtain ⟨hlo, hhi⟩ := h i divides
    exact ⟨i, hlo, hhi, eq⟩

private theorem BehrendBridge.density_iff (A : Set ℕ) (pos : ∀ a ∈ A, 0 < a) :
    HasMultiplesDensityOne A ↔
      Tendsto
        (fun x : ℕ => (Set.ncard ({n | 0 < n ∧ ∃ a ∈ A, a ∣ n} ∩ Set.Icc 1 x) : ℝ) / (x : ℝ))
        atTop (𝓝 1) := by
  classical
  rw [← tendsto_add_atTop_iff_nat 1]
  unfold HasMultiplesDensityOne
  have multiples_eq : multiples A = {n | 0 < n ∧ ∃ a ∈ A, a ∣ n} := by
    ext n
    exact ⟨fun ⟨hn, a, ha, _, hd⟩ => ⟨hn, a, ha, hd⟩,
      fun ⟨hn, a, ha, hd⟩ => ⟨hn, a, ha, pos a ha, hd⟩⟩
  have density_eq (N : ℕ) :
      densitySequence (multiples A) N =
        (Set.ncard ({n | 0 < n ∧ ∃ a ∈ A, a ∣ n} ∩ Set.Icc 1 (N + 1)) : ℝ) / (↑(N + 1) : ℝ) := by
    unfold densitySequence
    rw [← Set.ncard_coe_finset]
    push_cast
    congr 3
    ext n
    simp [multiples_eq, and_comm]
  exact tendsto_congr density_eq

private def BehrendBridge.isAdmissible (cuts : ℕ → ℕ) (levels : ℕ → Finset ℕ) : Prop :=
  StrictMono cuts ∧ levels 0 = {1} ∧
    ∀ k : ℕ,
      (∀ n ∈ levels (k + 1),
        SupportedOn (cuts 0) (cuts (k + 1)) n ∧
          (∀ d : ℕ, d ∣ n → d ∈ levels (k + 1)) ∧
          primePrefix (cuts k) n ∈ levels k) ∧
      (∀ m ∈ levels k, ∃ F : Finset ℕ,
        (∀ n : ℕ, n ∈ F ↔ SupportedOn (cuts k) (cuts (k + 1)) n ∧ m * n ∈ levels (k + 1)) ∧
        1 - loss k ≤ blockNormalization (cuts k) (cuts (k + 1)) *
            F.sum (fun n => (1 : ℝ) / (n : ℝ)))

private theorem BehrendBridge.fiber_iff {base old next : ℕ} {level : Finset ℕ} {m n : ℕ}
    (hm : SupportedOn base old m) (hs : ∀ a ∈ level, SupportedOn base next a) :
    n ∈ fiber level old m ↔ SupportedOn old next n ∧ m * n ∈ level := by
  constructor
  · intro hn
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hn
    obtain ⟨haT, hprefix⟩ := Finset.mem_filter.mp ha
    have haS := hs a haT
    have hma : m ∣ a := by rw [← hprefix]; exact primePrefix_dvd _ haS.1
    have hmul : m * (a / m) = a := Nat.mul_div_cancel' hma
    have hquot : 0 < a / m := by
      by_contra h
      have hz : a / m = 0 := Nat.eq_zero_of_not_pos h
      rw [hz, mul_zero] at hmul
      exact haS.1.ne' hmul.symm
    refine ⟨⟨hquot, ?_⟩, ?_⟩
    · intro q hq
      have hprime := Nat.prime_of_mem_primeFactors hq
      have hqd : q ∣ a / m := Nat.dvd_of_mem_primeFactors hq
      have hqa : q ∣ a := by rw [← hmul]; exact dvd_mul_of_dvd_right hqd m
      have hqA : q ∈ a.primeFactors := hprime.mem_primeFactors hqa haS.1.ne'
      obtain ⟨i, _, hi, he⟩ := haS.2 q hqA
      refine ⟨i, ?_, hi, he⟩
      by_contra hbefore
      have hlt : i < old := Nat.lt_of_not_ge hbefore
      have hpref := congrFun (decode_primePrefix old a) ⟨i, hlt⟩
      change (primePrefix old a).factorization (prime i) = a.factorization (prime i) at hpref
      rw [hprefix, he] at hpref
      have hzero : (a / m).factorization q = 0 := by
        rw [Nat.factorization_div hma, Finsupp.tsub_apply, hpref, tsub_self]
      exact (Finsupp.mem_support_iff.mp hq) hzero
    · simpa only [hmul] using haT
  · rintro ⟨hn, hmn⟩
    apply Finset.mem_image.mpr
    refine ⟨m * n, ?_, Nat.mul_div_cancel_left n hm.1⟩
    exact Finset.mem_filter.mpr ⟨hmn, prefix_of_block_product hm hn⟩

private theorem BehrendBridge.level_supported
    {cuts : ℕ → ℕ} {levels : ℕ → Finset ℕ} (h : BehrendBridge.isAdmissible cuts levels)
    (k m : ℕ) (hm : m ∈ levels k) : SupportedOn (cuts 0) (cuts k) m := by
  cases k with
  | zero =>
    rw [h.2.1, Finset.mem_singleton] at hm
    simpa [hm] using supportedOn_one (cuts 0) (cuts 0)
  | succ k => exact ((h.2.2 k).1 m hm).1

private def BehrendBridge.testOf
    (cuts : ℕ → ℕ) (levels : ℕ → Finset ℕ) (h : BehrendBridge.isAdmissible cuts levels) :
    AdmissibleTest where
  cutoff := cuts
  increasing := h.1
  level := levels
  start := h.2.1
  supported := BehrendBridge.level_supported h
  downward
    | 0, m, hm, d, _, hd => by
      rw [h.2.1, Finset.mem_singleton] at hm ⊢
      exact Nat.dvd_one.mp (hm ▸ hd)
    | k + 1, m, hm, d, _, hd => ((h.2.2 k).1 m hm).2.1 d hd
  projects k m hm := ((h.2.2 k).1 m hm).2.2
  retention k m hm := by
    obtain ⟨F, hF, weight⟩ := (h.2.2 k).2 m hm
    have eq : fiber (levels (k + 1)) (cuts k) m = F := by
      ext n
      rw [BehrendBridge.fiber_iff (BehrendBridge.level_supported h k m hm)
        (BehrendBridge.level_supported h (k + 1)), hF n]
    rwa [eq]

private theorem BehrendBridge.test_isAdmissible (T : AdmissibleTest) :
    BehrendBridge.isAdmissible T.cutoff T.level := by
  refine ⟨T.increasing, T.start, fun k => ⟨?_, ?_⟩⟩
  · intro n hn
    refine ⟨T.supported (k + 1) n hn, fun d hd => ?_, T.projects k n hn⟩
    have hnpos := (T.supported (k + 1) n hn).1
    exact T.downward (k + 1) n hn d (Nat.pos_of_dvd_of_pos hd hnpos) hd
  · intro m hm
    exact ⟨fiber (T.level (k + 1)) (T.cutoff k) m, exact_fiber_characterization T k m hm, T.retention k m hm⟩

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro A pos
  simp only [← BehrendBridge.supported_iff]
  change (Tendsto _ atTop (𝓝 1)) ↔
    ∀ cuts levels, BehrendBridge.isAdmissible cuts levels → ∃ k, ∃ a ∈ A, a ∈ levels k
  rw [← BehrendBridge.density_iff A pos, Erdos691.Adaptive.erdos691]
  constructor
  · intro h cuts levels hAdmissible
    obtain ⟨k, a, ha, hA⟩ := h (BehrendBridge.testOf cuts levels hAdmissible)
    exact ⟨k, a, hA, ha⟩
  · intro h T
    obtain ⟨k, a, hA, ha⟩ := h T.cutoff T.level (BehrendBridge.test_isAdmissible T)
    exact ⟨k, a, ha, hA⟩
