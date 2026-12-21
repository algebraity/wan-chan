import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Extract

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

/-- Literal frozen coefficient target, flattening first/row/column in that order. -/
def target196 : ℕ := 191982856507078656350356518887040823309953989183938560

theorem target196_checked : ∀ k : Fin 4,∀ i j : Fin 7,
    bitF target196 (49*k.val+7*i.val+j.val)=(tau.map R Q Q) k i j := by
  decide +kernel

/-- The actual ordinary restriction supplies exactly the original196
coefficient equations used in every finite product-domain branch. -/
theorem restriction_equations
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (hE : E.eval=tau.map R Q Q) :
    ∀ k : Fin 4,∀ i j : Fin 7,
      ∑ t : Fin 13,E.a t k*(E.b t i*E.c t j)=bitF target196 (49*k.val+7*i.val+j.val) := by
  intro k i j
  rw [target196_checked]
  have hh := congrArg (fun T : Tensor3 (Fin 4) (Fin 7) (Fin 7) => T k i j) hE
  simpa only [Decomp.eval,mul_assoc] using hh

/-- Ordinary full slot products retain the zero-minor premise of the generic
certificate interpreter, including zero factors and repeated factors. -/
theorem restriction_slot_minors
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (t : Fin 13) (i i' j j' : Fin 7) :
    (E.b t i*E.c t j)*(E.b t i'*E.c t j')+
      (E.b t i*E.c t j')*(E.b t i'*E.c t j)=0 := by
  have he : (E.b t i*E.c t j)*(E.b t i'*E.c t j')=
      (E.b t i*E.c t j')*(E.b t i'*E.c t j) := by ring
  rw [he,F2.add_self]

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.target196_checked
#print axioms Sl3Rank.Sl3.FlagTenCodes.restriction_equations
