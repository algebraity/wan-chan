import sl3_F_2.flag_near5_eight_obstruction18.FourCompression

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits Superspaces Sat
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000

def halfLeft (a : Fin 7) (t : Fin 6) : V3 := planeBasis a (Fin.ofNat 2 (t.val/3))
def halfRight (t : Fin 6) : V3 := FlagLine.basisThree (Fin.ofNat 3 (t.val%3))
def coefficientSix (a : Fin 7) (u v : V3) (t : Fin 6) : F2 :=
  (FlagLine.coord a (Fin.ofNat 2 (t.val/3)) ⬝ᵥ u)*v (Fin.ofNat 3 (t.val%3))

theorem half_codes_length : ∀ a : Fin 7,(halfCodes a).length=6 := by decide +kernel

theorem half_ith : ∀ a : Fin 7,∀ i : Fin 6,
    productVector (halfLeft a i) (halfRight i)=vec 9 ((halfCodes a).getD i.val 0) := by decide +kernel

theorem half_family_span (a : Fin 7) : productSpan (halfLeft a) halfRight=halfSpace a := by
  apply le_antisymm
  · apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change productVector (halfLeft a t) (halfRight t)∈halfSpace a
    rw [half_ith]
    apply vec_mem_spanL
    have hi : t.val<(halfCodes a).length := by rw [half_codes_length];exact t.isLt
    rw [getD_of_lt _ 0 hi]
    exact List.getElem_mem hi
  · apply spanL_le_iff.2
    intro m hm
    obtain ⟨i,hi,he⟩ := List.getElem_of_mem hm
    have hi6 : i<6 := by rw [← half_codes_length a];exact hi
    have hh := half_ith a ⟨i,hi6⟩
    rw [getD_of_lt _ 0 hi,he] at hh
    rw [← hh]
    exact Submodule.subset_span ⟨⟨i,hi6⟩,rfl⟩

theorem sum_six (f : Fin 6 → F2) : (∑ t,f t)=f 0+f 1+f 2+f 3+f 4+f 5 := by
  simp only [Fin.sum_univ_succ]
  abel

theorem six_decompose_checked : ∀ a : Fin 7,∀ u v : Fin 8,∀ j k : Fin 3,
    vec 3 (a.val+1) ⬝ᵥ vec 3 u.val=0 →
    vec 3 u.val j*vec 3 v.val k=∑ t : Fin 6,
      coefficientSix a (vec 3 u.val) (vec 3 v.val) t*halfLeft a t j*halfRight t k := by
  decide +kernel

theorem six_decompose (a : Fin 7) (u v : V3)
    (hu : vec 3 (a.val+1) ⬝ᵥ u=0) (j k : Fin 3) :
    u j*v k=∑ t : Fin 6,coefficientSix a u v t*halfLeft a t j*halfRight t k := by
  obtain ⟨i,hi,rfl⟩ := Sl3.exists_vec 3 u
  obtain ⟨l,hl,rfl⟩ := Sl3.exists_vec 3 v
  exact six_decompose_checked a ⟨i,hi⟩ ⟨l,hl⟩ j k hu

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.six_decompose
#print axioms Sl3Rank.AltThree.PlaneGeometry.half_family_span
