import P_6_2.output_graph_six_symmetry_normalization.Finite
import P_6_2.output_graph_six_symmetry_normalization.Orbit

namespace TanukiP62.OutputGraphSymmetry
open DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def lower (x : Packed) : Nat := lowerWord (encode x)

theorem lower_preserved (g : Fin 6) (x : Packed) : lower (action g x)=lower x := by
  unfold lower
  rw [encode_action]
  exact (all_word_facts (encode x)).2 g

/-- This is a lower bound on the rank of the actual Hankel contraction,
proved using every saved inverse minor, rather than an exact native rank. -/
theorem lower_actual_rank (x : Packed) : lower x≤(AlternatingMiddleOutput.contraction (unpack x)).rank := by
  have hb := (all_word_facts (encode x)).1
  by_cases hv : (encode x).val<8
  · have hz : lower x=0 := by simpa only [lower,sourceLower,dif_pos hv] using hb
    rw [hz]
    exact Nat.zero_le _
  · let i : Fin 2040 := ⟨(encode x).val-8,by have := (encode x).isLt;omega⟩
    have he : (⟨i.val+8,by omega⟩ : Word)=encode x := by
      apply Fin.ext
      dsimp only [i]
      omega
    have hp : unpack x=OutputQuotientSupport.adjusted (CompletePrefixConditional.label i)
        (CompletePrefixConditional.coefficients i) := by
      rw [← decode_encode x,← he,record_unpack]
    have hl : lower x=(CompletePrefixConditional.record i).lower := by
      simpa only [lower,sourceLower,dif_neg hv,i] using hb
    rw [hl,hp]
    exact CompletePrefixConditional.rank_lower i (CompletePrefixConditional.all_certificates i).1
      (CompletePrefixConditional.all_certificates i).2.1 _ rfl

/-- The graph predicate used by the finite failure checker. -/
structure Necessary (w : Fin 256 → Nat) (F : Coeff →ₗ[F2] Packed) : Prop where
  quotient_injective : Function.Injective (quotient.comp F)
  color_bound : ∀ q : Fin 256,lower (F (decodeWord q))≤w q

theorem necessary_postcompose (w : Fin 256 → Nat) (F : Coeff →ₗ[F2] Packed)
    (hF : Necessary w F) (g : Fin 6) : Necessary w ((action g).comp F) := by
  constructor
  · have he : quotient.comp ((action g).comp F)=(quotientAction g).comp (quotient.comp F) := by
      rw [← LinearMap.comp_assoc,quotient_factor,LinearMap.comp_assoc]
    rw [he]
    exact (quotientSymmetry g).injective.comp hF.quotient_injective
  · intro q
    change lower (action g (F (decodeWord q)))≤w q
    rw [lower_preserved]
    exact hF.color_bound q

theorem necessary_can_be_normalized (w : Fin 256 → Nat) (F : Coeff →ₗ[F2] Packed)
    (hF : Necessary w F) (basis : Fin 8 → Coeff) :
    ∃ g : Fin 6,Necessary w ((action g).comp F) ∧
      Normalized (fun i => ((action g).comp F) (basis i)) := by
  obtain ⟨g,hg⟩ := map_orbit_normalization F basis
  exact ⟨g,necessary_postcompose w F hF g,hg⟩

/-- An actual rank-bounded graph gives exactly the finite saved-color model. -/
theorem actual_graph_necessary (P : Coeff →ₗ[F2] VecOut) (A : Coeff ≃ₗ[F2] Coeff)
    (G : Matrix (Fin 13) (Fin 8) F2)
    (hpi : ∀ q,PrefixRefinedCode.projection (P q)=A q)
    (hr : ∀ q,(AlternatingMiddleOutput.contraction (P q)).rank≤PrefixRefinedCode.naturalWeight (G.mulVecLin q)) :
    Necessary (fun q => PrefixRefinedCode.naturalWeight (G.mulVecLin (decodeWord q))) (pack.comp P) := by
  constructor
  · intro q r h
    have hp : ∀ q,quotient (pack (P q))=A q := by
      intro q
      rw [← quotient_unpack,unpack_pack]
      exact hpi q
    change quotient (pack (P q))=quotient (pack (P r)) at h
    rw [hp,hp] at h
    exact A.injective h
  · intro q
    change lower (pack (P (decodeWord q)))≤_
    have hl := lower_actual_rank (pack (P (decodeWord q)))
    rw [unpack_pack] at hl
    exact hl.trans (hr _)

#print axioms lower_preserved
#print axioms lower_actual_rank
#print axioms necessary_postcompose
#print axioms necessary_can_be_normalized
#print axioms actual_graph_necessary
end
end TanukiP62.OutputGraphSymmetry
