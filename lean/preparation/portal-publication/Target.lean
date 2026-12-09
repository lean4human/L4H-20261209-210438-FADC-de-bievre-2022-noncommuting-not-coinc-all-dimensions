import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped BigOperators ComplexConjugate
open Matrix

/-- Matrix of the orthogonal projection onto the span of the selected basis vectors. -/
noncomputable def deBievreCoordinateProjector {d : ℕ} (b : (OrthonormalBasis (Fin d) ℂ (EuclideanSpace ℂ (Fin d)))) (S : Finset (Fin d)) : Matrix (Fin d) (Fin d) ℂ :=
  fun i j => ∑ k ∈ S, b k i * star (b k j)

def deBievreStrongNoncommutativity {d : ℕ} (a b : (OrthonormalBasis (Fin d) ℂ (EuclideanSpace ℂ (Fin d)))) : Prop :=
  ∀ S T : Finset (Fin d), S.Nonempty → S ≠ Finset.univ →
    T.Nonempty → T ≠ Finset.univ →
    deBievreCoordinateProjector a S * deBievreCoordinateProjector b T ≠ deBievreCoordinateProjector b T * deBievreCoordinateProjector a S

def deBievreCompletelyIncompatible {d : ℕ} (a b : (OrthonormalBasis (Fin d) ℂ (EuclideanSpace ℂ (Fin d)))) : Prop :=
  ∀ S T : Finset (Fin d), S.card + T.card ≤ d →
    Submodule.span ℂ (a '' (↑S : Set (Fin d))) ⊓
      Submodule.span ℂ (b '' (↑T : Set (Fin d))) = ⊥

def wishpool_target_prop : Prop := ∀ d : ℕ, 4 ≤ d → ∃ a b : (OrthonormalBasis (Fin d) ℂ (EuclideanSpace ℂ (Fin d))),
  deBievreStrongNoncommutativity a b ∧ ¬ deBievreCompletelyIncompatible a b
