import sl3_F_2.flag_near5_eight_obstruction18.RankOneSup

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits Superspaces Sat
set_option maxHeartbeats 3400000
set_option maxRecDepth 100000

def planeBasis (a : Fin 7) (i : Fin 2) : V3 := if i=0 then FlagLine.planeA a else FlagLine.planeC a

def tensorLeft (a : Fin 7) (t : Fin 4) : V3 := planeBasis a (Fin.ofNat 2 (t.val/2))
def tensorRight (b : Fin 7) (t : Fin 4) : V3 := planeBasis b (Fin.ofNat 2 (t.val%2))
def coefficientFour (a b : Fin 7) (u v : V3) (t : Fin 4) : F2 :=
  (FlagLine.coord a (Fin.ofNat 2 (t.val/2)) ⬝ᵥ u)*
    (FlagLine.coord b (Fin.ofNat 2 (t.val%2)) ⬝ᵥ v)

theorem tensor_codes_length : ∀ a b : Fin 7,(tensorCodes a b).length=4 := by decide +kernel

theorem tensor_ith : ∀ a b : Fin 7,∀ i : Fin 4,
    productVector (tensorLeft a i) (tensorRight b i)=vec 9 ((tensorCodes a b).getD i.val 0) := by decide +kernel

theorem tensor_family_span (a b : Fin 7) : productSpan (tensorLeft a) (tensorRight b)=tensorSpace a b := by
  apply le_antisymm
  · apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change productVector (tensorLeft a t) (tensorRight b t)∈tensorSpace a b
    rw [tensor_ith]
    apply vec_mem_spanL
    have hi : t.val<(tensorCodes a b).length := by rw [tensor_codes_length];exact t.isLt
    rw [getD_of_lt _ 0 hi]
    exact List.getElem_mem hi
  · apply spanL_le_iff.2
    intro m hm
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem hm
    have hi4 : i<4 := by rw [← tensor_codes_length a b];exact hi
    have hh := tensor_ith a b ⟨i,hi4⟩
    rw [getD_of_lt _ 0 hi,he] at hh
    rw [← hh]
    exact Submodule.subset_span ⟨⟨i,hi4⟩,rfl⟩

theorem four_decompose (a b : Fin 7) (u v : V3)
    (hu : vec 3 (a.val+1) ⬝ᵥ u=0) (hv : vec 3 (b.val+1) ⬝ᵥ v=0) (j k : Fin 3) :
    u j*v k=∑ t : Fin 4,coefficientFour a b u v t*tensorLeft a t j*tensorRight b t k := by
  have hx := congrFun (FlagLine.plane_decompose a u hu) j
  have hy := congrFun (FlagLine.plane_decompose b v hv) k
  change u j=(FlagLine.coord a 0 ⬝ᵥ u)*FlagLine.planeA a j+(FlagLine.coord a 1 ⬝ᵥ u)*FlagLine.planeC a j at hx
  change v k=(FlagLine.coord b 0 ⬝ᵥ v)*FlagLine.planeA b k+(FlagLine.coord b 1 ⬝ᵥ v)*FlagLine.planeC b k at hy
  rw [Fin.sum_univ_four]
  norm_num [coefficientFour,tensorLeft,tensorRight,planeBasis]
  rw [hx,hy]
  ring

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.four_decompose
#print axioms Sl3Rank.AltThree.PlaneGeometry.tensor_family_span
