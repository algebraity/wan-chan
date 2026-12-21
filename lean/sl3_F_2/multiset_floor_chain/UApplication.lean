import sl3_F_2.multiset_floor_chain.UChecks
import sl3_F_2.multiset_floor_chain.ULocal
import sl3_F_2.multiset_floor_chain.C3Local

namespace Sl3Rank.Sl3
open Bits Matrix PC
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

structure UApplication where
  geometry : ℕ
  bound : ℕ
  isC3 : Bool
  cert : ℕ
  aut : ℕ

def UApplication.g (a : UApplication) : UGeometry :=
  chainUGeometries.getD a.geometry ⟨0,0,0,[]⟩
def UApplication.dual (a : UApplication) : UCoverCert :=
  uCoverCertificates.getD a.cert ⟨0,0,[],[]⟩
def UApplication.c3Basis (a : UApplication) : List ℕ :=
  [applyAut (autImgs.getD a.aut []) ((chainSub3Rec a.cert).1.getD 0 0),
   applyAut (autImgs.getD a.aut []) ((chainSub3Rec a.cert).1.getD 1 0),
   applyAut (autImgs.getD a.aut []) ((chainSub3Rec a.cert).1.getD 2 0)]

def uApplicationOK (fl eff : List ℕ) (a : UApplication) : Bool :=
  decide (a.geometry < chainUGeometries.length) &&
  if a.isC3 then
    decide (a.cert < 23 ∧ a.cert ≠ 13 ∧ a.aut < 336 ∧ a.bound ≤ (chainSub3Rec a.cert).2.1) &&
      spanEqOK a.c3Basis [a.g.a,a.g.b,a.g.c]
  else decide (a.cert < uCoverCertificates.length ∧ a.bound ≤ a.dual.bound ∧
    ∀ i : Fin 14, a.dual.b i ≤ ((uRowFloors fl eff a.g).getD i 0 : ℤ))

theorem uApplication_sound (fl eff : List ℕ) (hB : ChainBounds fl eff) (hC3 : C3Bounds)
    (a : UApplication) (ha : uApplicationOK fl eff a = true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3) :
    a.bound ≤ live3F (famT D m) (vec 8 a.g.a) (vec 8 a.g.b) (vec 8 a.g.c) := by
  simp only [uApplicationOK,Bool.and_eq_true] at ha
  have hgi := of_decide_eq_true ha.1
  cases hc : a.isC3
  · simp only [hc,Bool.false_eq_true,ite_false] at ha
    obtain ⟨hi,hbound,hrhs⟩ := of_decide_eq_true ha.2
    have hg : uGeometryOK a.g = true := List.all_eq_true.1 chainUGeometries_checked a.g
      (by exact getD_mem_of_lt (⟨0,0,0,[]⟩ : UGeometry) hgi)
    have hd : uCoverCertOK a.dual = true := List.all_eq_true.1 uCoverCertificates_checked a.dual
      (by exact getD_mem_of_lt (⟨0,0,[],[]⟩ : UCoverCert) hi)
    exact hbound.trans (u_dual_step fl eff hB a.g hg a.dual hd hrhs D hD m)
  · simp only [hc,ite_true,Bool.and_eq_true] at ha
    obtain ⟨hi,hne,hai,hbound⟩ := of_decide_eq_true ha.2.1
    exact c3_actual hC3 ⟨a.cert,hi⟩ hne a.aut a.g.a a.g.b a.g.c a.bound hai hbound ha.2.2 D hD m

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.uApplication_sound
