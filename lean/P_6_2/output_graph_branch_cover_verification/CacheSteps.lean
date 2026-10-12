import P_6_2.output_graph_branch_cover_verification.TypedDescriptors

namespace TanukiP62.OutputGraphBranchCover
open BooleanField DistinctOutputProfile OutputGraphSymmetry BitMasks
noncomputable section
set_option maxHeartbeats 0

private theorem twice_zero (a : F2) : a+a=0 := by revert a;decide +kernel
private theorem vector_twice_zero (x : Coeff) : x+x=0 := by funext i;exact twice_zero (x i)

private theorem translated_member_iff (S : Submodule F2 Coeff) (r a : Coeff) :
    r+a ∈ S ↔ ∃ u ∈ S,r=a+u := by
  constructor
  · intro h
    refine ⟨r+a,h,?_⟩
    calc
      r = (a+a)+r := by rw [vector_twice_zero,zero_add]
      _ = a+(r+a) := by ac_rfl
  · rintro ⟨u,hu,hr⟩
    have he : (a+u)+a=u := by
      calc
        _ = (a+a)+u := by ac_rfl
        _ = u := by rw [vector_twice_zero,zero_add]
    rw [hr,he]
    exact hu

def SpanTransition (e : MaskSystem) (parent child : Nat) (v : Word) : Prop :=
  ∀ q : Fin 256,mem (e.spans child) q.val ↔
    mem (e.spans parent) q.val ∨
    mem (e.spans parent) (DistinctOutputProfile.xorWord q (quotientWord v)).val

/-- Checked projected-span and stabilizer transitions propagate both actual
cache meanings along an exact typed child edge. -/
theorem cache_valid_extension (e : MaskSystem) (n m : Node) (v : Word)
    (h : ChildBinding n m (decode v)) (parentSpan childSpan parentStab childStab fix : Nat)
    (hv : CacheValid e n parentSpan parentStab)
    (hs : SpanTransition e parentSpan childSpan v)
    (hst : childStab=parentStab &&& fix)
    (hf : ∀ g : Fin 6,mem fix g.val ↔ wordAction g v=v) :
    CacheValid e m childSpan childStab := by
  constructor
  · intro q
    rw [hs q,hv.span_meaning q,hv.span_meaning,
      DistinctOutputProfile.decode_xor,← quotient_decode,translated_member_iff]
    exact (projectedSpan_extension n m (decode v) h (decodeWord q)).symm
  · intro g
    rw [hst,mem_and,hv.stabilizer_meaning,hf g]
    have hfix : wordAction g v=v ↔ action g (decode v)=decode v := by
      rw [← action_word]
      exact (show Function.Injective decode from wordEquiv.injective).eq_iff.symm
    rw [hfix]
    exact (stabilizer_extension n m (decode v) h g).symm

theorem projectedSpan_root (n : Node) (h : n.depth.val=0) : projectedSpan n=⊥ := by
  have hz : prefixMap n=0 := by
    apply LinearMap.ext
    intro a
    change (∑ i : Fin 8,if i.val<n.depth.val then a i • n.images i else 0)=0
    apply Finset.sum_eq_zero
    intro i _
    simp [h]
  rw [projectedSpan,hz,LinearMap.comp_zero,LinearMap.range_zero]

theorem cache_valid_root (e : MaskSystem) (n : Node) (h : n.depth.val=0)
    (spanIndex stab : Nat) (hs : e.spans spanIndex=1) (hst : stab=63) :
    CacheValid e n spanIndex stab := by
  constructor
  · intro q
    rw [hs,projectedSpan_root n h,Submodule.mem_bot]
    have hb : ∀ q : Fin 256,mem 1 q.val ↔ q=0 := by unfold mem;decide +kernel
    rw [hb]
    constructor
    · intro hq;rw [hq,decode_zero]
    · intro hz
      have he := congrArg encodeWord hz
      have hzenc : encodeWord 0=0 := by
        apply DistinctOutputProfile.decode_injective
        rw [DistinctOutputProfile.decode_encode,decode_zero]
      simpa only [DistinctOutputProfile.encode_decode,hzenc] using he
  · intro g
    rw [hst]
    have hb : ∀ g : Fin 6,mem 63 g.val := by unfold mem;decide +kernel
    constructor
    · intro _ i hi
      omega
    · intro _
      exact hb g

#print axioms cache_valid_extension
#print axioms projectedSpan_root
#print axioms cache_valid_root
end
end TanukiP62.OutputGraphBranchCover
