import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ), 0 < n → ∀ (group : Fin 3),
    let N : ℕ := 2 ^ n
    let d : ℕ := match group.val with
      | 0 => N ^ 2 - 1
      | 1 => N * (N - 1) / 2
      | _ => N * (N + 1) / 2
    let Bits := Fin n → Fin 2
    let Mat := Matrix Bits Bits ℂ
    let pauli : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ := fun a x y =>
      match a.val with
      | 0 => if x = y then 1 else 0
      | 1 => if x = y then 0 else 1
      | 2 => if x = y then 0 else if x.val = 0 then -Complex.I else Complex.I
      | _ => if x = y then (if x.val = 0 then 1 else -1) else 0
    let word : (Fin n → Fin 4) → Mat := fun a x y =>
      Finset.prod Finset.univ (fun q : Fin n => pauli (a q) (x q) (y q))
    let unitary : Mat → Prop := fun U => Matrix.conjTranspose U * U = 1
    let J : Mat := Complex.I • word (fun q => if q.val = 0 then 2 else 0)
    let inGroup : Mat → Prop := fun U =>
      unitary U ∧ (match group.val with
      | 0 => Matrix.det U = 1
      | 1 => Matrix.det U = 1 ∧ ∀ x y : Bits, (U x y).im = 0
      | _ => U * J * Matrix.transpose U = J)
    let isClifford : Mat → Prop := fun C =>
      unitary C ∧ ∀ a : Fin n → Fin 4, ∃ b : Fin n → Fin 4,
        C * word a * Matrix.conjTranspose C = word b ∨
        C * word a * Matrix.conjTranspose C = -word b
    let rotation : Fin 3 → Fin n → ℝ → Mat := fun a q t =>
      (Real.cos (t / 2) : ℂ) • (1 : Mat) -
      ((Real.sin (t / 2) : ℂ) * Complex.I) •
        word (fun r => if r = q then a.succ else 0)
    ∀ (C : Fin (d + 1) → Mat) (axis : Fin d → Fin 3) (wire : Fin d → Fin n),
    let F : (Fin d → ℝ) → Mat := fun θ =>
      C 0 * (List.ofFn (fun j : Fin d => rotation (axis j) (wire j) (θ j) * C j.succ)).prod
    let coordinates : (Fin d → ℝ) → (Bits → Bits → ℂ) := fun θ x y => F θ x y
    let rank : (Fin d → ℝ) → ℕ := fun θ =>
      Module.finrank ℝ (LinearMap.range (fderiv ℝ coordinates θ).toLinearMap)
    (∀ k, isClifford (C k)) →
    (∀ θ, inGroup (F θ)) →
    (MeasureTheory.volume : MeasureTheory.Measure (Fin d → ℝ)) {θ | rank θ ≠ d} = 0 →
    ∀ U, inGroup U → ∃ θ, F θ = U
