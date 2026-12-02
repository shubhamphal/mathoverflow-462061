module

public import Mathlib.CategoryTheory.Limits.Preserves.Shapes.BinaryProducts
public import Mathlib.Order.Category.HeytAlg

/-!
# Challenge Declarations for MathOverflow 462061

Target theorem signatures for the simultaneous negative resolution of both halves (left adjoint
and right adjoint) of MathOverflow question 462061 (asked by `user713327` on January 12, 2024,
`https://mathoverflow.net/questions/462061`): coproduct injections of Heyting algebras need have
neither a left adjoint nor a right adjoint.
-/

open CategoryTheory CategoryTheory.Limits

universe u

@[expose] public section

namespace Mathoverflow462061

/-- Strengthened simultaneous two-sided negative resolution of MathOverflow 462061: in every
universe `u`, there exist countable, two-generated Heyting algebras `A, B : HeytAlg.{u}` and a
surjective Heyting homomorphism `q : A ⟶ B` such that `A` and `B` possess a colimit binary cofan in
`HeytAlg.{u}` and, for every colimit binary cofan `c` of `A` and `B`, the first injection
`c.inl : A ⟶ c.pt` has neither a left adjoint nor a right adjoint. -/
theorem exists_two_generated_coproduct_inl_no_left_no_right_adjoint :
    ∃ (A B : HeytAlg.{u}) (q : A ⟶ B),
      Function.Surjective q ∧
      (∃ eA : ℕ → A, Function.Surjective eA) ∧
      (∃ eB : ℕ → B, Function.Surjective eB) ∧
      (∃ a₁ a₂ : A, ∀ a : A, ∀ S : Set A,
        a₁ ∈ S → a₂ ∈ S → ⊤ ∈ S → ⊥ ∈ S →
        (∀ x ∈ S, ∀ y ∈ S, x ⊔ y ∈ S ∧ x ⊓ y ∈ S ∧ x ⇨ y ∈ S) → a ∈ S) ∧
      (∃ b₁ b₂ : B, ∀ b : B, ∀ S : Set B,
        b₁ ∈ S → b₂ ∈ S → ⊤ ∈ S → ⊥ ∈ S →
        (∀ x ∈ S, ∀ y ∈ S, x ⊔ y ∈ S ∧ x ⊓ y ∈ S ∧ x ⇨ y ∈ S) → b ∈ S) ∧
      (∃ c : BinaryCofan A B, Nonempty (IsColimit c)) ∧
      ∀ (c : BinaryCofan A B), IsColimit c →
        (¬ ∃ l : c.pt → A, GaloisConnection l c.inl) ∧
        (¬ ∃ r : c.pt → A, GaloisConnection c.inl r) :=
  sorry

/-- Negative resolution of MathOverflow 462061: it is not the case that for all Heyting algebras
`A, B : HeytAlg.{u}` and every colimit binary cofan `c` of `A` and `B`, the first coproduct
injection `c.inl : A ⟶ c.pt` has both a left adjoint and a right adjoint. -/
theorem mathoverflow_462061 :
    ¬ ∀ (A B : HeytAlg.{u}) (c : BinaryCofan A B), IsColimit c →
      (∃ l : c.pt → A, GaloisConnection l c.inl) ∧
      (∃ r : c.pt → A, GaloisConnection c.inl r) :=
  sorry

end Mathoverflow462061

end
