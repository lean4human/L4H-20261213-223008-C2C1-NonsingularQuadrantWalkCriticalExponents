import Target

open scoped BigOperators

private def steps : Finset (ℤ × ℤ) := {(2, -1), (-1, 2), (-1, -1)}

private theorem not_halfspace (u v : ℝ) (nonzero : u ≠ 0 ∨ v ≠ 0) :
    ∃ s ∈ steps, u * (s.1 : ℝ) + v * (s.2 : ℝ) < 0 := by
  by_contra no
  push Not at no
  have h₁ := no (2, -1) (by simp [steps])
  have h₂ := no (-1, 2) (by simp [steps])
  have h₃ := no (-1, -1) (by simp [steps])
  norm_num at h₁ h₂ h₃
  rcases nonzero with hn | hn
  · apply hn
    linarith
  · apply hn
    linarith

private theorem not_first_step (s : ℤ × ℤ) (hs : s ∈ steps) :
    ¬ (0 ≤ s.1 ∧ 0 ≤ s.2) := by
  simp only [steps, Finset.mem_insert, Finset.mem_singleton] at hs
  rcases hs with rfl | rfl | rfl <;> norm_num

private noncomputable def walkWeight (n : ℕ) : ℝ := by
  classical
  exact ∑ f : Fin n → {s : ℤ × ℤ // s ∈ steps},
    let vertices := (List.ofFn f).scanl
      (fun (p : ℤ × ℤ) s => (p.1 + s.val.1, p.2 + s.val.2)) (0, 0)
    if ∀ p ∈ vertices, 0 ≤ p.1 ∧ 0 ≤ p.2 then
      ∏ k : Fin n, (fun _ : ℤ × ℤ => (1 : ℝ)) (f k).val
    else 0

private theorem no_walk (n : ℕ) : walkWeight (n + 1) = 0 := by
  classical
  unfold walkWeight
  apply Finset.sum_eq_zero
  intro f _
  apply ite_eq_right
  intro allNonneg
  have h := allNonneg (f 0).val (by
    rw [List.ofFn_succ, List.scanl_cons]
    apply List.mem_cons_of_mem
    generalize (List.ofFn fun i => f i.succ) = tail
    cases tail <;> simp [List.scanl_cons])
  exact not_first_step (f 0).val (f 0).property h

private theorem impossible (ρ α : ℝ)
    (h : 0 < ρ ∧ ∃ lower upper : ℝ, 0 < lower ∧ 0 < upper ∧
      ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 0 < n →
        lower * (ρ ^ n * Real.rpow (n : ℝ) (-α)) ≤ walkWeight n ∧
        walkWeight n ≤ upper * (ρ ^ n * Real.rpow (n : ℝ) (-α))) : False := by
  obtain ⟨hr, lower, upper, hlow, _, N, hN⟩ := h
  have hbound := (hN (N + 1) (Nat.le_succ _) (Nat.succ_pos _)).1
  rw [no_walk] at hbound
  exact (not_lt_of_ge hbound) (mul_pos hlow (mul_pos (pow_pos hr _)
    (Real.rpow_pos_of_pos (by exact_mod_cast (Nat.succ_pos N)) _)))

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨critical, minimum, _, _, _, _, _, htable⟩ :=
    h steps not_halfspace (fun _ => 1) (by intros; norm_num)
  rcases htable with h | h | h | h | h | h
  all_goals exact impossible _ _ h.2.2
