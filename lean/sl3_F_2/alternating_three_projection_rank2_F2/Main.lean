import sl3_F_2.alternating_three_rank5_F2.Main

namespace Sl3Rank.AltThree.ProjectionOne
open Matrix Bits Finset
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

def rows (a : ℕ) : Matrix (Fin 1) (Fin 3) F2 := fun _ => vec 3 a
def projectedTensor (a : ℕ) : Tensor3 (Fin 3) (Fin 1) (Fin 3) := tensor.map 1 (rows a) 1

def contractionRows (a : ℕ) : Fin 3 → ℕ := fun i =>
  xorSel a (fun j => (sliceCodes i >>> (3*j)) &&& 7) 3

def unit : Fin 1 → F2 := fun _ => 1

theorem contraction_checked : ∀ a : Fin 7,
    (projectedTensor (a.val+1)).contract2 unit=ofRows 3 (contractionRows (a.val+1)) := by
  decide +kernel

theorem rank_checked : ∀ a : Fin 7,rankRows 3 (List.ofFn (contractionRows (a.val+1)))=2 := by
  decide +kernel

theorem contraction_rank_two (a : ℕ) (ha0 : 0<a) (ha : a<8) :
    ((projectedTensor a).contract2 unit).rank=2 := by
  let i : Fin 7 := ⟨a-1,by omega⟩
  have he : i.val+1=a := by dsimp [i];omega
  have hh := contraction_checked i
  have hr := rank_checked i
  rw [he] at hh hr
  rw [hh,rank_ofRows,hr]

theorem decomposition_length_ge_two {r : ℕ} (a : ℕ) (ha0 : 0<a) (ha : a<8)
    (D : Decomp (Fin 3) (Fin 1) (Fin 3) r) (hD : D.eval=projectedTensor a) : 2≤r := by
  have hf := D.rank_contract2_le_wt2 unit
  rw [hD,contraction_rank_two a ha0 ha] at hf
  have hw : D.wt2 unit≤r := by
    unfold Decomp.wt2
    simpa using card_le_univ (univ.filter fun t => D.b t ⬝ᵥ unit=1)
  exact hf.trans hw

theorem rank_ge_two (a : ℕ) (ha0 : 0<a) (ha : a<8) : 2≤(projectedTensor a).rank := by
  obtain ⟨D,hD⟩ := Tensor3.hasRankLE_rank (projectedTensor a)
  exact decomposition_length_ge_two a ha0 ha D hD

def canonicalUpper : Decomp (Fin 3) (Fin 1) (Fin 3) 2 :=
  ⟨fun t => vec 3 (([1,2] : List ℕ).getD t.val 0),
   fun _ => unit,
   fun t => vec 3 (([2,4] : List ℕ).getD t.val 0)⟩

theorem canonicalUpper_eval : canonicalUpper.eval=projectedTensor 1 := by decide +kernel

theorem canonical_rank_eq_two : (projectedTensor 1).rank=2 :=
  le_antisymm (Tensor3.rank_le_of_hasRankLE ⟨canonicalUpper,canonicalUpper_eval⟩)
    (rank_ge_two 1 (by omega) (by omega))

end Sl3Rank.AltThree.ProjectionOne
#print axioms Sl3Rank.AltThree.ProjectionOne.rank_ge_two
#print axioms Sl3Rank.AltThree.ProjectionOne.canonical_rank_eq_two
