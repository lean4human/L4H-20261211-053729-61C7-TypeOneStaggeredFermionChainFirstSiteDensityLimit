import Mathlib

open scoped BigOperators Matrix Classical

def wishpool_target_prop : Prop :=
  let Config (n : ℕ) := Finset (Fin (3 * n))
  let admissible (n : ℕ) (s : Config n) : Prop :=
    ∀ i ∈ s, ∀ j ∈ s, i.val + 1 ≠ j.val
  let supercharge (n : ℕ) (y : ℝ) : Matrix (Config n) (Config n) ℂ :=
    fun s t =>
      if admissible n t then
        ∑ j : Fin (3 * n),
          if j ∈ t ∧ s = t.erase j then
            (if j.val % 3 = 1 then 1 else (y : ℂ)) *
              (-1 : ℂ) ^ (t.filter fun i => i.val < j.val).card
          else 0
      else 0
  let hamiltonian (n : ℕ) (y : ℝ) : Matrix (Config n) (Config n) ℂ :=
    let q := supercharge n y
    q * q.conjTranspose + q.conjTranspose * q
  let groundState (n : ℕ) (y : ℝ) (ψ : Config n → ℂ) : Prop :=
    ψ ≠ 0 ∧
      (∀ s, ψ s ≠ 0 → admissible n s ∧ s.card = n) ∧
      Matrix.mulVec (hamiltonian n y) ψ = 0
  let firstDensity (n : ℕ) (ψ : Config n → ℂ) : ℝ :=
    (∑ s : Config n,
      if ∃ i ∈ s, i.val = 0 then Complex.normSq (ψ s) else 0) /
      (∑ s : Config n, Complex.normSq (ψ s))
  let kink (n m : ℕ) : Config n :=
    Finset.univ.filter fun i : Fin (3 * n) =>
      i.val % 3 = (if i.val / 3 < m then 0 else 2)
  let zeroState (n : ℕ) (s : Config n) : ℂ :=
    ∑ m ∈ Finset.range (n + 1), if s = kink n m then 1 else 0
  let powerThreeHalves (x : ℝ) : ℝ := x * Real.sqrt x
  let limitDensity (r : ℝ) : ℝ :=
    if r ≤ 1 then
      (1 + 44 * r ^ 2 - 8 * r ^ 4 - powerThreeHalves (1 + 8 * r ^ 2)) /
        (32 * r ^ 2)
    else
      (1 + 12 * r ^ 2 - 8 * r ^ 4 + 8 * r * powerThreeHalves (r ^ 2 - 1)) /
        (16 * r ^ 2)
  (∀ y : ℝ, y ≠ 0 →
    (∀ n : ℕ, 0 < n → ∃ ψ : Config n → ℂ, groundState n y ψ) ∧
      ∀ ψ : (n : ℕ) → Config (n + 1) → ℂ,
        (∀ n : ℕ, groundState (n + 1) y (ψ n)) →
          Filter.Tendsto (fun n => firstDensity (n + 1) (ψ n)) Filter.atTop
            (nhds (limitDensity (abs y)))) ∧
  Filter.Tendsto (fun n : ℕ => firstDensity (n + 1) (zeroState (n + 1))) Filter.atTop
    (nhds (1 : ℝ))
