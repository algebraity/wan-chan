import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.CacheStagedData
namespace Sl3Rank.BinaryMinor.Rep5.StagedTest
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def factLinkCode (k : Fin 54108) (h q u v : ℕ) : Bool :=
  (((separatorRows (separatorFacts k).row).mask.val==h) &&
    ((separatorRows (separatorFacts k).row).input.val==q)) &&
  (((separatorFacts k).left.val==u) && ((separatorFacts k).right.val==v))

theorem factLinks_of_code (k : Fin 54108) (h : Fin 583) (q : Fin 16) (u v : Fin 164)
    (hc : factLinkCode k h.val q.val u.val v.val=true) : factLinks k h q u v := by
  simp only [factLinkCode,Bool.and_eq_true,beq_iff_eq] at hc
  exact ⟨Fin.ext hc.1.1,Fin.ext hc.1.2,Fin.ext hc.2.1,Fin.ext hc.2.2⟩

def pairLinkCode (i j : Fin 248) (t : Fin 13) : Bool :=
  if (pairMask i j).val<583 then
    factLinkCode (pairFacts i j t) (pairMask i j).val (firstCodes 5 t).val
      (retainedBasis i t).val (retainedBasis j t).val
  else true

theorem pair_link_of_code (i j : Fin 248) (h : (pairMask i j).val<583) (t : Fin 13)
    (hc : pairLinkCode i j t=true) :
    factLinks (pairFacts i j t) ⟨(pairMask i j).val,h⟩ (firstCodes 5 t)
      (retainedBasis i t) (retainedBasis j t) := by
  unfold pairLinkCode at hc
  rw [if_pos h] at hc
  exact factLinks_of_code _ _ _ _ _ hc
end Sl3Rank.BinaryMinor.Rep5.StagedTest
#print axioms Sl3Rank.BinaryMinor.Rep5.StagedTest.pair_link_of_code
