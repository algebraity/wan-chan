import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.FastKernel

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
set_option maxRecDepth 100000

def emptyCertificate : ℕ × List ℕ × Certificate := (0,[],.point ⟨true,[]⟩)
def indexedGood (cs : List (ℕ × List ℕ × Certificate)) (i : ℕ) : Prop :=
  let r := cs.getD i emptyCertificate
  r.2.2.fastGood r.2.1
instance (cs : List (ℕ × List ℕ × Certificate)) (i : ℕ) : Decidable (indexedGood cs i) := by
  unfold indexedGood;infer_instance

theorem all_of_indexed (cs : List (ℕ × List ℕ × Certificate)) (hlen : cs.length=220)
    (h : ∀ i : Fin 220,indexedGood cs i.val) :
    cs.all (fun r => decide (r.2.2.fastGood r.2.1))=true := by
  apply List.all_eq_true.2
  intro r hr
  obtain ⟨i,hi,he⟩ := List.getElem_of_mem hr
  have hi220 : i<220 := by omega
  have hh := h ⟨i,hi220⟩
  change (cs.getD i emptyCertificate).2.2.fastGood (cs.getD i emptyCertificate).2.1 at hh
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,Option.getD_some,he] at hh
  exact decide_eq_true hh

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.all_of_indexed
