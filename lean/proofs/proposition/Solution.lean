-- trureturing-ref: c66646c018d135453a2acd22b2277da583319f4b
import Target
import D5.S3.Geometry.FiniteGeometry.FrasserFlagConnectivity

open D5.S3.Geometry.FiniteGeometry

universe u v

private theorem frasserExpandedFlagGraph_eq {P : Type u} {B : Type v}
    (I : P → B → Prop) (K : ℕ) :
    frasserExpandedFlagGraph I K = FrasserFlagAutomorphisms.graph I K := by
  ext x y <;> cases x <;> cases y <;> rfl

theorem wishpool_solution : wishpool_target_prop.{u, v} := by
  intro P B I K k pointFintype blockFinite pointNonempty vertexDecEq
    hsym hk hjoin hblock hK
  letI : Fintype (FrasserFlag I) := Fintype.ofFinite _
  change
    sInf (frasserVertexCutSizes (frasserExpandedFlagGraph I K)) = k ∧
    IsGreatest {n : ℕ | (frasserExpandedFlagGraph I K).IsEdgeConnected n}
      (min (k + K - 1) (k * (k - 1))) ∧
    (frasserExpandedFlagGraph I K).girth = 3
  rw [frasserExpandedFlagGraph_eq I K]
  letI : DecidableEq (FrasserFlagAutomorphisms.Vertex I K) := vertexDecEq
  exact FrasserFlagConnectivity.symmetricDesign_connectivity
    (I := I) (K := K) (k := k) hsym hk hjoin hblock hK
