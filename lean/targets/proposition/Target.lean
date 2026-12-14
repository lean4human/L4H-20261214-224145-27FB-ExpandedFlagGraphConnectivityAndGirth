import Mathlib

universe u v w

abbrev FrasserFlag {P : Type u} {B : Type v} (I : P → B → Prop) :=
  {f : P × B // I f.1 f.2}

abbrev FrasserExpandedFlagVertex {P : Type u} {B : Type v} (I : P → B → Prop) (K : ℕ) :=
  (P × Fin K) ⊕ FrasserFlag I

abbrev frasserExpandedFlagAdj {P : Type u} {B : Type v} {I : P → B → Prop} {K : ℕ} :
    FrasserExpandedFlagVertex I K → FrasserExpandedFlagVertex I K → Prop
  | .inl x, .inl y => x.1 = y.1 ∧ x ≠ y
  | .inl x, .inr f => x.1 = f.val.1
  | .inr f, .inl x => x.1 = f.val.1
  | .inr f, .inr g => f.val.2 = g.val.2 ∧ f ≠ g

abbrev frasserExpandedFlagGraph {P : Type u} {B : Type v} (I : P → B → Prop) (K : ℕ) :
    SimpleGraph (FrasserExpandedFlagVertex I K) where
  Adj := frasserExpandedFlagAdj
  symm := ⟨by
    rintro (x | f) (y | g) h
    · exact ⟨h.1.symm, h.2.symm⟩
    · exact h
    · exact h
    · exact ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨by rintro (x | f) h <;> exact h.2 rfl⟩

abbrev frasserVertexCutSizes {V : Type w} [Fintype V] [DecidableEq V] (G : SimpleGraph V) :
    Set ℕ :=
  {n | ∃ cut : Finset V, cut.card = n ∧
    ((Finset.univ \ cut).card ≤ 1 ∨ ¬ (G.induce {x | x ∉ cut}).Preconnected)}

def wishpool_target_prop : Prop :=
  ∀ (P : Type u) (B : Type v) (I : P → B → Prop) (K k : ℕ)
    [Fintype P] [Finite B] [Nonempty P] [DecidableEq (FrasserExpandedFlagVertex I K)],
    Nat.card P = Nat.card B →
    3 ≤ k →
    (∀ ⦃p q : P⦄, p ≠ q → ∃! b : B, I p b ∧ I q b) →
    (∀ b : B, Nat.card {p : P // I p b} = k) →
    0 < K →
    letI : Fintype (FrasserFlag I) := Fintype.ofFinite _
    let G := frasserExpandedFlagGraph I K
    sInf (frasserVertexCutSizes G) = k ∧
      IsGreatest {n : ℕ | G.IsEdgeConnected n} (min (k + K - 1) (k * (k - 1))) ∧
      G.girth = 3
