import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.ActualRestriction
import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.EncodedRows
import Sl3Rank.Finite

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

def canonicalW : Fin 4 → Fin 8 → F2 := ![vec 8 1,vec 8 4,vec 8 64,vec 8 128]
def canonicalMiddleIndex : Fin 4 → Fin 8 := ![0,2,6,7]
def canonicalTargetCode : ℕ := 53920330446557727972496746269886785195386758843810436950984899952640

theorem canonical_W_single : ∀ h : Fin 4,
    canonicalW h=Pi.single (canonicalMiddleIndex h) 1 := by decide +kernel

theorem canonical_target_table : ∀ h : Fin 4,∀ i k : Fin 8,
    bitF (tauTab i (canonicalMiddleIndex h)) k=
      bitF canonicalTargetCode (64*h.val+8*i.val+k.val) := by decide +kernel

theorem canonical_target_eq : restrictionTarget canonicalW=literalTarget256 canonicalTargetCode := by
  funext h i k
  change tau.form (Pi.single i 1) (canonicalW h) (Pi.single k 1)=_
  rw [canonical_W_single,Tensor3.form_single,tau_eq_tab]
  exact canonical_target_table h i k

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.canonical_W_single
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.canonical_target_table
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.canonical_target_eq
