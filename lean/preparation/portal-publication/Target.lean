import Mathlib

open scoped BigOperators

private abbrev Step := ℤ × ℤ
private abbrev Point := ℝ × ℝ

private def nonsingular (S : Finset Step) : Prop :=
  ∀ u v : ℝ, (u ≠ 0 ∨ v ≠ 0) →
    ∃ s ∈ S, u * (s.1 : ℝ) + v * (s.2 : ℝ) < 0

private noncomputable def moment (S : Finset Step) (w factor : Step → ℝ) (p : Point) : ℝ :=
  ∑ s ∈ S, w s * p.1 ^ s.1 * p.2 ^ s.2 * factor s

private noncomputable def inventory (S : Finset Step) (w : Step → ℝ) (p : Point) : ℝ :=
  moment S w (fun _ => 1) p

/-- In positive coordinates, each logarithmic derivative has the sign of the ordinary derivative. -/
private noncomputable def logGradient (S : Finset Step) (w : Step → ℝ) (p : Point) : Point :=
  (moment S w (fun s => (s.1 : ℝ)) p, moment S w (fun s => (s.2 : ℝ)) p)

/-- At a positive critical point the normalized logarithmic Hessian gives Equation 39. -/
private noncomputable def coneExponent (S : Finset Step) (w : Step → ℝ) (p : Point) : ℝ :=
  let xx := moment S w (fun s => (s.1 : ℝ) ^ (2 : ℕ)) p
  let yy := moment S w (fun s => (s.2 : ℝ) ^ (2 : ℕ)) p
  let xy := moment S w (fun s => (s.1 : ℝ) * (s.2 : ℝ)) p
  Real.pi / Real.arccos (-(xy / Real.sqrt (xx * yy)))

private def inMinimizationCone (p : Point) : Prop :=
  1 ≤ p.1 ∧ 1 ≤ p.2

private noncomputable def walkTotal (S : Finset Step) (w : Step → ℝ) (n : ℕ) : ℝ := by
  classical
  exact ∑ f : Fin n → {s : Step // s ∈ S},
    let vertices := (List.ofFn f).scanl
      (fun (p : Step) s => (p.1 + s.val.1, p.2 + s.val.2)) (0, 0)
    if ∀ p ∈ vertices, 0 ≤ p.1 ∧ 0 ≤ p.2 then
      ∏ k : Fin n, w (f k).val
    else 0

/-- Eventual bounds by positive multiples allow periodic leading factors. -/
private def hasGrowth (q : ℕ → ℝ) (ρ α : ℝ) : Prop :=
  0 < ρ ∧ ∃ lower upper : ℝ, 0 < lower ∧ 0 < upper ∧
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → 0 < n →
      lower * (ρ ^ n * Real.rpow (n : ℝ) (-α)) ≤ q n ∧
      q n ≤ upper * (ρ ^ n * Real.rpow (n : ℝ) (-α))

private def tableThree (S : Finset Step) (w : Step → ℝ) (critical minimum : Point) : Prop :=
  let gradient := logGradient S w minimum
  let corner := minimum = (1, 1)
  let edge := (minimum.1 = 1 ∧ 1 < minimum.2) ∨ (1 < minimum.1 ∧ minimum.2 = 1)
  let interior := 1 < minimum.1 ∧ 1 < minimum.2
  let zero := gradient = (0, 0)
  let onePositive := (gradient.1 = 0 ∧ 0 < gradient.2) ∨
    (0 < gradient.1 ∧ gradient.2 = 0)
  let twoPositive := 0 < gradient.1 ∧ 0 < gradient.2
  let p₁ := coneExponent S w critical
  let growth := hasGrowth (walkTotal S w) (inventory S w minimum)
  (corner ∧ zero ∧ growth (p₁ / 2)) ∨             -- balanced
  (corner ∧ onePositive ∧ growth (1 / 2)) ∨        -- axial
  (corner ∧ twoPositive ∧ growth 0) ∨             -- free
  (edge ∧ zero ∧ growth (p₁ / 2 + 1)) ∨           -- transitional
  (edge ∧ onePositive ∧ growth (3 / 2)) ∨         -- directed
  (interior ∧ zero ∧ growth (p₁ + 1))             -- reluctant

def wishpool_target_prop : Prop :=
  ∀ S : Finset Step, nonsingular S →
    ∀ w : Step → ℝ, (∀ s ∈ S, 0 < w s) →
      ∃ critical minimum : Point,
        0 < critical.1 ∧ 0 < critical.2 ∧ logGradient S w critical = (0, 0) ∧
        inMinimizationCone minimum ∧
        (∀ p : Point, inMinimizationCone p → inventory S w minimum ≤ inventory S w p) ∧
        tableThree S w critical minimum
