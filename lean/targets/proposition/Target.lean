import Mathlib

open Module

/-- The subspace distance from Section 1 of Basu and Kashyap. -/
noncomputable def BasuKashyapSubspaceCode.distance {F V : Type*}
    [Field F] [AddCommGroup V] [Module F V] (X Y : Submodule F V) : ℤ :=
  (finrank F X : ℤ) + finrank F Y - 2 * finrank F ↥(X ⊓ Y)

/-- Definition 11, using dimension in the ambient vector space. -/
def BasuKashyapSubspaceCode.Indecomposable {F V : Type*}
    [Field F] [AddCommGroup V] [Module F V] {U : Set (Submodule F V)}
    (op : U → U → U) (x : U) : Prop :=
  x.val ≠ ⊥ ∧ ¬ ∃ y z : U,
    x = op y z ∧ finrank F y.val < finrank F x.val ∧ finrank F z.val < finrank F x.val

/-- A basis over the code's binary addition, presented as a set of codewords. -/
def BasuKashyapSubspaceCode.IsBasis {A : Type*}
    (zero : A) (op : A → A → A)
    (assoc : ∀ x y z, op (op x y) z = op x (op y z))
    (comm : ∀ x y, op x y = op y x) (S : Finset A) : Prop :=
  letI : Std.Associative op := ⟨assoc⟩
  letI : Std.Commutative op := ⟨comm⟩
  ∀ x : A, ∃! T : Finset A, T ⊆ S ∧ Finset.fold op zero id T = x

/-- The full biconditional of Basu–Kashyap Conjecture 6.1. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) (_ : Field F) (_ : Fintype F) (n : ℕ)
    (U : Set (Submodule F (Fin n → F))) (botMem : (⊥ : Submodule F (Fin n → F)) ∈ U),
    let zero : U := ⟨⊥, botMem⟩
    ∀ (op : U → U → U)
      (assoc : ∀ x y z, op (op x y) z = op x (op y z))
      (comm : ∀ x y, op x y = op y x)
      (_ : ∀ x, op zero x = x)
      (_ : ∀ x, op x zero = x)
      (_ : ∀ x, ∃ y, op x y = zero ∧ op y x = zero)
      (_ : ∀ x, op x x = zero)
      (_ : ∀ x y z, BasuKashyapSubspaceCode.distance (op x y).val (op x z).val =
        BasuKashyapSubspaceCode.distance y.val z.val),
      (∃! S : Finset U, BasuKashyapSubspaceCode.IsBasis zero op assoc comm S ∧
        ∀ x ∈ S, BasuKashyapSubspaceCode.Indecomposable op x) ↔ InfClosed U
