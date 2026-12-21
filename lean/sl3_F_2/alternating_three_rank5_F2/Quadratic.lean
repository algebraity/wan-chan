import Sl3Rank.Finite

namespace Sl3Rank.AltThree
open Matrix Bits Finset
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

abbrev V9 := Fin 9 → F2
abbrev V6 := Fin 6 → F2
abbrev V3 := Fin 3 → F2

def sigma : V9 →ₗ[F2] V6 where
  toFun v := ![v 0,v 4,v 8,v 1+v 3,v 2+v 6,v 5+v 7]
  map_add' v w := by
    funext i
    fin_cases i <;> simp <;> abel
  map_smul' a v := by
    funext i
    fin_cases i <;> simp [smul_eq_mul,mul_add]

def altCodes : List ℕ := [10,68,160]
def altSpace : Submodule F2 V9 := spanL 9 altCodes

theorem alt_dimension : Module.finrank F2 altSpace=3 := by
  unfold altSpace
  rw [← rankRows_eq]
  decide +kernel

theorem kernel_check : ∀ m : Fin 512,sigma (vec 9 m.val)=0 →
    reduce (echelon 9 altCodes) m.val=0 := by decide +kernel

theorem basis_check : ∀ m∈altCodes,sigma (vec 9 m)=0 := by decide +kernel

theorem sigma_ker : LinearMap.ker sigma=altSpace := by
  apply le_antisymm
  · intro v hv
    obtain ⟨m,hm,rfl⟩ := Sl3.exists_vec 9 v
    have hh := kernel_check ⟨m,hm⟩ hv
    have hs : spanL 9 ((echelon 9 altCodes).map Prod.snd)=altSpace := by
      have hs := (echelon_good_span 9 altCodes [] ⟨by simp,List.Pairwise.nil⟩).2
      simpa only [echelon,List.map_nil,List.append_nil,altSpace] using hs
    have hmem := reduce_sub_mem 9 (echelon 9 altCodes) m
    rw [hh,vec_zero,zero_sub,hs] at hmem
    exact (Submodule.neg_mem_iff altSpace).1 hmem
  · apply Submodule.span_le.2
    intro v hv
    obtain ⟨m,hm,rfl⟩ := hv
    exact basis_check m hm

def productVector (u v : V3) : V9 := fun i => u (Fin.ofNat 3 (i.val/3))*v (Fin.ofNat 3 (i.val%3))

theorem product_zero_image_check : ∀ a b : Fin 8,
    sigma (productVector (vec 3 a.val) (vec 3 b.val))=0 →
      productVector (vec 3 a.val) (vec 3 b.val)=0 := by decide +kernel

theorem product_zero_image (u v : V3) (h : sigma (productVector u v)=0) : productVector u v=0 := by
  obtain ⟨a,ha,rfl⟩ := Sl3.exists_vec 3 u
  obtain ⟨b,hb,rfl⟩ := Sl3.exists_vec 3 v
  exact product_zero_image_check ⟨a,ha⟩ ⟨b,hb⟩ h

end Sl3Rank.AltThree
#print axioms Sl3Rank.AltThree.sigma_ker
#print axioms Sl3Rank.AltThree.product_zero_image
