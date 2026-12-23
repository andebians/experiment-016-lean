import SpernerPowers.Definitions

namespace SpernerPowers

/-- **Uniform-Layer Isolation Lemma** (combinatorial engine of Theorem 2 and sharpness in Theorem 4(a)).
Two distinct finsets of equal cardinality have neither contained in the other, hence each contains
an element absent from the other. -/
theorem exists_mem_notMem_of_card_eq {α : Type*} [DecidableEq α] {A B : Finset α}
    (hcard : A.card = B.card) (hne : A ≠ B) :
    ∃ j ∈ B, j ∉ A := by
  by_contra hsub
  push_neg at hsub
  have hBA : B ⊆ A := fun j hj => hsub j hj
  have hEq : B = A := Finset.eq_of_subset_of_card_le hBA (by rw [hcard])
  exact hne hEq.symm

theorem sized_layer_isAntichain {α : Type*} (r : ℕ) :
    IsAntichain (· ⊆ ·) {A : Finset α | A.card = r} := by
  classical
  intro A hA B hB hne hsub
  obtain ⟨j, hjB, hjA⟩ := exists_mem_notMem_of_card_eq (hA.trans hB.symm) hne.symm
  exact hjA (hsub hjB)

end SpernerPowers
