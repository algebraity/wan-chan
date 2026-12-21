import sl3_F_2.alternating_three_rank5_F2.FibreCheck00
import sl3_F_2.alternating_three_rank5_F2.FibreCheck01
import sl3_F_2.alternating_three_rank5_F2.FibreCheck02
import sl3_F_2.alternating_three_rank5_F2.FibreCheck03
import sl3_F_2.alternating_three_rank5_F2.FibreCheck04
import sl3_F_2.alternating_three_rank5_F2.FibreCheck05
import sl3_F_2.alternating_three_rank5_F2.FibreCheck06
import sl3_F_2.alternating_three_rank5_F2.FibreCheck07
namespace Sl3Rank.AltThree
open Bits
set_option maxHeartbeats 1000000
theorem product_fibre_check : ∀ a b c d : Fin 8,
    sigma (productVector (vec 3 a.val) (vec 3 b.val))=sigma (productVector (vec 3 c.val) (vec 3 d.val)) →
    productVector (vec 3 a.val) (vec 3 b.val)=productVector (vec 3 c.val) (vec 3 d.val) ∨
    productVector (vec 3 a.val) (vec 3 b.val)=productVector (vec 3 d.val) (vec 3 c.val) := by
  intro a
  fin_cases a
  · exact fibre_check00
  · exact fibre_check01
  · exact fibre_check02
  · exact fibre_check03
  · exact fibre_check04
  · exact fibre_check05
  · exact fibre_check06
  · exact fibre_check07

theorem product_fibre (a b c d : V3) (h : sigma (productVector a b)=sigma (productVector c d)) :
    productVector a b=productVector c d ∨ productVector a b=productVector d c := by
  obtain ⟨i,hi,rfl⟩ := Sl3.exists_vec 3 a
  obtain ⟨j,hj,rfl⟩ := Sl3.exists_vec 3 b
  obtain ⟨k,hk,rfl⟩ := Sl3.exists_vec 3 c
  obtain ⟨l,hl,rfl⟩ := Sl3.exists_vec 3 d
  exact product_fibre_check ⟨i,hi⟩ ⟨j,hj⟩ ⟨k,hk⟩ ⟨l,hl⟩ h
end Sl3Rank.AltThree
#print axioms Sl3Rank.AltThree.product_fibre
