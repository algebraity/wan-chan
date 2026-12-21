import Sl3Rank.Bits
import Sl3Rank.Pencil

namespace Sl3Rank.CodeTightDomains
open Matrix Finset Bits
set_option maxHeartbeats 1200000

def xorRows (rows : List ℕ) : List ℕ → ℕ
  | [] => 0
  | i::is => rows.getD i 0 ^^^ xorRows rows is

def rowEquation {n : ℕ} (v : Fin n → F2) (row rhs : ℕ) : Prop :=
  vec n row ⬝ᵥ v=bitF rhs 0

/-- Exact sparse row combinations preserve the binary equation. Static
certificates need only check their XORed row and right-hand-side masks. -/
theorem combine_rows {n : ℕ} (v : Fin n → F2) (rows rhs refs : List ℕ)
    (h : ∀ i∈refs,rowEquation v (rows.getD i 0) (rhs.getD i 0)) :
    rowEquation v (xorRows rows refs) (xorRows rhs refs) := by
  induction refs with
  | nil => simp [rowEquation,xorRows,vec_zero,bitF]
  | cons i is ih =>
    have hi := h i (List.mem_cons_self)
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem i hj))
    unfold rowEquation at hi ht ⊢
    rw [xorRows,xorRows,vec_xor,add_dotProduct,hi,ht,bitF_xor]

theorem certificate_relation {n : ℕ} (v : Fin n → F2) (rows rhs refs : List ℕ)
    (row result : ℕ) (hrow : xorRows rows refs=row) (hrhs : xorRows rhs refs=result)
    (h : ∀ i∈refs,rowEquation v (rows.getD i 0) (rhs.getD i 0)) :
    rowEquation v row result := by
  have hh := combine_rows v rows rhs refs h
  rwa [hrow,hrhs] at hh

theorem pair_mask_vec (i : Fin 17) : vec 18 ((1 <<< (i.val+1)) ^^^ 1)=
    Pi.single (⟨i.val+1,by omega⟩ : Fin 18) 1+Pi.single 0 1 := by
  revert i
  decide +kernel

theorem pair_mask_readout (v : Fin 18 → F2) (i : Fin 17) :
    vec 18 ((1 <<< (i.val+1)) ^^^ 1) ⬝ᵥ v=v ⟨i.val+1,by omega⟩+v 0 := by
  rw [pair_mask_vec,add_dotProduct,single_dotProduct,single_dotProduct]
  simp only [one_mul]

theorem pair_relation_value (v : Fin 18 → F2) (i : Fin 17) (rhs : ℕ)
    (h : rowEquation v ((1 <<< (i.val+1)) ^^^ 1) rhs) :
    v ⟨i.val+1,by omega⟩=v 0+bitF rhs 0 := by
  unfold rowEquation at h
  rw [pair_mask_readout] at h
  have he : ∀ a b c : F2,a+b=c → a=b+c := by decide +kernel
  exact he _ _ _ h

end Sl3Rank.CodeTightDomains
#print axioms Sl3Rank.CodeTightDomains.certificate_relation
