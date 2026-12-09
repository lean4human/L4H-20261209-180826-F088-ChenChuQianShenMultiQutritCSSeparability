import Mathlib

open Matrix MultilinearMap
open scoped BigOperators ComplexOrder

/-- A density matrix is positive semidefinite and has trace one. -/
def MultiQutritCS.IsDensity {d : ℕ}
    (ρ : Matrix (Fin d → Fin 3) (Fin d → Fin 3) ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

/-- Complete symmetry permits every permutation of the combined ket and bra indices. -/
def MultiQutritCS.IsCompletelySymmetric {d : ℕ}
    (ρ : Matrix (Fin d → Fin 3) (Fin d → Fin 3) ℂ) : Prop :=
  ∀ (π : Equiv.Perm (Fin d ⊕ Fin d)) (i j : Fin d → Fin 3),
    ρ (fun k => Sum.elim i j (π (Sum.inl k)))
      (fun k => Sum.elim i j (π (Sum.inr k))) = ρ i j

/-- Full separability is a finite convex combination of unit product projectors. -/
def MultiQutritCS.IsFullySeparable {d : ℕ}
    (ρ : Matrix (Fin d → Fin 3) (Fin d → Fin 3) ℂ) : Prop :=
  ∃ (n : ℕ) (wt : Fin n → ℝ) (v : Fin n → Fin d → Fin 3 → ℂ),
    (∀ i, 0 < wt i) ∧ (∑ i, wt i) = 1 ∧
    (∀ i k, ∑ j, Complex.normSq (v i k j) = 1) ∧
    ρ = ∑ i, (wt i : ℂ) •
      vecMulVec (piFamily (R := ℂ) (fun _ => .mkPiAlgebra ℂ (Fin d) ℂ) (v i))
        (star (piFamily (R := ℂ) (fun _ => .mkPiAlgebra ℂ (Fin d) ℂ) (v i)))

/-- Chen, Chu, Qian and Shen, arXiv:1812.04182v4, Section VI, item 2. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 3 ≤ d → ∀ ρ : Matrix (Fin d → Fin 3) (Fin d → Fin 3) ℂ,
    MultiQutritCS.IsDensity ρ → MultiQutritCS.IsCompletelySymmetric ρ →
      MultiQutritCS.IsFullySeparable ρ
