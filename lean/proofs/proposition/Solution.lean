-- trureturing-ref: e0c6ad76025f45d29ce045d1803deae001ca55a6
-- Target SHA-256: 956f9d9394cdb151ad39ecc5ceacbf81c4ce7de029497e22f0d055394ff374dc

import Target
import D5.S3.Arith.Additive.WesleyFibonacciFourColoring

open D5.S3.Arith.Additive.FibonacciSuperAccessibility (fibSet HasDiffSeq)

/-- Restrict the single global coloring to the frozen positive interval. -/
theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨c, hcRange, hcAvoid⟩ :=
    D5.S3.Arith.Additive.WesleyFibonacciFourColoring.result
  unfold wishpool_target_prop
  intro N _hN
  let color : Set.Icc (1 : ℕ) N → Fin 4 := fun n =>
    ⟨c n.val - 1, by
      have hLower := (hcRange n.val).1
      have hUpper := (hcRange n.val).2
      omega⟩
  have color_eq (u v : Set.Icc (1 : ℕ) N) (h : color u = color v) :
      c u.val = c v.val := by
    have hVal := congrArg (fun a : Fin 4 => a.val) h
    change c u.val - 1 = c v.val - 1 at hVal
    have hu := (hcRange u.val).1
    have hv := (hcRange v.val).1
    omega
  refine ⟨color, ?_⟩
  intro x y z hxy hyz gapXY gapYZ hMono
  have hColorXY := color_eq x y hMono.1
  have hColorYZ := color_eq y z hMono.2
  have hGapXY : y.val - x.val ∈ fibSet := by
    obtain ⟨i, hi, hFib⟩ := gapXY
    exact ⟨i, hi, hFib⟩
  have hGapYZ : z.val - y.val ∈ fibSet := by
    obtain ⟨j, hj, hFib⟩ := gapYZ
    exact ⟨j, hj, hFib⟩
  let seq : ℕ → ℕ := fun k =>
    match k with
    | 0 => x.val
    | 1 => y.val
    | _ => z.val
  have hSeq : HasDiffSeq fibSet {n : ℕ | c n = c x.val} 3 := by
    refine ⟨seq, ?_, ?_, ?_⟩
    · change 1 ≤ x.val
      exact (show 1 ≤ x.val ∧ x.val ≤ N from x.property).1
    · intro k hk
      have hCases : k = 0 ∨ k = 1 := by omega
      rcases hCases with rfl | rfl
      · change x.val < y.val ∧ y.val - x.val ∈ fibSet
        exact ⟨hxy, hGapXY⟩
      · change y.val < z.val ∧ z.val - y.val ∈ fibSet
        exact ⟨hyz, hGapYZ⟩
    · intro k hk
      have hCases : k = 0 ∨ k = 1 ∨ k = 2 := by omega
      rcases hCases with rfl | rfl | rfl
      · change c x.val = c x.val
        rfl
      · change c y.val = c x.val
        exact hColorXY.symm
      · change c z.val = c x.val
        exact (hColorXY.trans hColorYZ).symm
  exact hcAvoid (c x.val) (hcRange x.val).1 (hcRange x.val).2 hSeq
