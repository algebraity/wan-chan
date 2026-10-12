import P_6_2.output_graph_branch_cover_verification.NatDescriptors
import P_6_2.output_graph_branch_cover_verification.CachedState
import P_6_2.output_graph_six_symmetry_normalization.Complete

namespace TanukiP62.OutputGraphBranchCover
open BooleanField DistinctOutputProfile OutputGraphSymmetry BitMasks
noncomputable section
set_option maxHeartbeats 0

structure ActualMaskSystem (e : MaskSystem) : Prop where
  lower_actual : ∀ v,e.lower v=lowerWord v
  action_actual : ∀ g v,e.action g v=wordAction g v

/-- Cache meanings are conditional state invariants, propagated only on the
root path supplied by a hypothetical embedding. -/
structure CacheValid (e : MaskSystem) (n : Node) (spanIndex stab : Nat) : Prop where
  span_meaning : ∀ q : Fin 256,mem (e.spans spanIndex) q.val ↔ decodeWord q ∈ projectedSpan n
  stabilizer_meaning : ∀ g : Fin 6,mem stab g.val ↔ prefixStabilizer n g

/-- Every query in the descriptor is a selected genuine low-word inequality.
No claim about unselected colors or exact survivor equality is required. -/
def QueriesBound (n : Node) (p : Nat) (w : Fin 256 → Nat) (d : RawBranchDescriptor) : Prop :=
  ∀ t ∈ d.queries.toList,∃ q : Fin 256,∃ hq : Low n.depth q,
    q ∈ n.tests ∧ t.1=prefixSpanNat p n.depth.val q.val ∧ t.2=w (nextWord n.depth q hq)

private theorem lower_decode (v : Word) : lower (decode v)=lowerWord v := by
  rw [lower,OutputGraphSymmetry.encode_decode]

theorem typed_survives_descriptor (e : MaskSystem) (he : ActualMaskSystem e)
    (n : Node) (p : Nat) (w : Fin 256 → Nat) (d : RawBranchDescriptor)
    (hn : n.images=prefixImages p) (hb : d.basisBound=w (unitWord n.depth))
    (hvld : CacheValid e n d.spanIndex d.stabilizerMask) (hq : QueriesBound n p w d)
    (v : Word) (hv : Survives lower w n (decode v)) : DescriptorSurvives e d v := by
  refine ⟨⟨⟨?_,?_⟩,?_⟩,?_,?_⟩
  · rw [he.lower_actual,hb]
    simpa only [lower_decode] using hv.basis_color
  · by_contra h
    have hsmall : v.val<8 := by omega
    have hquot : quotientWord v=0 := Fin.ext (Nat.div_eq_of_lt hsmall)
    have hz : quotient (decode v)=0 := by rw [quotient_decode,hquot,decode_zero]
    exact hv.outside hz
  · intro hmem
    have hspan : quotient (decode v) ∈ projectedSpan n := by
      rw [quotient_decode]
      exact (hvld.span_meaning (quotientWord v)).mp hmem
    obtain ⟨q,hlo,heq⟩ := projectedSpan_low_witness n _ hspan
    exact hv.independent q hlo heq
  · intro g hg
    have hstab := (hvld.stabilizer_meaning g).mp hg
    have hc := hv.stabilizer g hstab
    rw [he.action_actual]
    rw [OutputGraphSymmetry.encode_decode,encode_action,OutputGraphSymmetry.encode_decode] at hc
    exact hc
  · intro t ht
    obtain ⟨q,hlo,hqt,hu,hbound⟩ := hq t ht
    have hword : maskWord t.1=prefixSpanWord p n.depth.val q.val := by
      apply Fin.ext
      change t.1%2048=prefixSpanNat p n.depth.val q.val
      rw [hu,Nat.mod_eq_of_lt (prefixSpanNat_bounded _ _ _)]
    have hx : decode (maskXor v (maskWord t.1))=prefixSum n.images n.depth q+decode v := by
      change decode (OutputGraphSymmetry.xor v (maskWord t.1))=_
      rw [OutputGraphSymmetry.decode_xor,hword,prefixSpan_binding,← hn,add_comm]
    rw [he.lower_actual,← lower_decode,hx,hbound]
    exact hv.colors q hqt hlo

theorem checked_descriptor_covers_typed (e : MaskSystem) (he : ActualMaskSystem e)
    (n : Node) (p : Nat) (w : Fin 256 → Nat) (d : RawBranchDescriptor)
    (hn : n.images=prefixImages p) (hb : d.basisBound=w (unitWord n.depth))
    (hvld : CacheValid e n d.spanIndex d.stabilizerMask) (hq : QueriesBound n p w d)
    (hc : descriptorCover e d=true) (v : Word) (hv : Survives lower w n (decode v)) :
    v.val ∈ d.childCandidates.toList :=
  descriptor_cover_sound e d hc v (typed_survives_descriptor e he n p w d hn hb hvld hq v hv)

#print axioms typed_survives_descriptor
#print axioms checked_descriptor_covers_typed
end
end TanukiP62.OutputGraphBranchCover
