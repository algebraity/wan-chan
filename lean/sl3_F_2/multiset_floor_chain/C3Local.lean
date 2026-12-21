import sl3_F_2.subspace3_capacity17.Main
import sl3_F_2.multiset_floor_chain.SpanChecks

namespace Sl3Rank.Sl3
open Matrix Bits PC

def chainSub3Rec (i : ℕ) : Sub3Rec := sub3Recs.getD i ([],0,0,[],[],0)

theorem chain_sub3_length : sub3Recs.length = 23 := by decide +kernel

theorem chain_sub3_triples : sub3Recs.all (fun r => decide
    (r.1 = [r.1.getD 0 0,r.1.getD 1 0,r.1.getD 2 0])) = true := by
  decide +kernel

/-- The finite restriction bounds discharged by RAM-only LRAT replay. -/
def C3Bounds : Prop :=
  ∀ i : Fin 23, (i : ℕ) ≠ 13 → (chainSub3Rec i).2.1 ≤
    tau.rrank (Submodule.span F2 (Set.range (rowsL 3 (chainSub3Rec i).1))) ⊤ ⊤

theorem c3_actual (hC3 : C3Bounds) (i : Fin 23) (hi : (i : ℕ) ≠ 13) (ai a b c bound : ℕ)
    (hai : ai < 336) (hr : bound ≤ (chainSub3Rec i).2.1)
    (he : spanEqOK [(applyAut (autImgs.getD ai []) ((chainSub3Rec i).1.getD 0 0)),
      (applyAut (autImgs.getD ai []) ((chainSub3Rec i).1.getD 1 0)),
      (applyAut (autImgs.getD ai []) ((chainSub3Rec i).1.getD 2 0))] [a,b,c] = true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) (m : Fin 3) :
    bound ≤ live3F (famT D m) (vec 8 a) (vec 8 b) (vec 8 c) := by
  have himg : autImgs.getD ai [] ∈ autImgs := getD_mem_of_lt [] (by rw [autImgs_length];exact hai)
  have hmem : chainSub3Rec i ∈ sub3Recs := getD_mem_of_lt _ (by rw [chain_sub3_length];exact i.2)
  have hb := of_decide_eq_true (List.all_eq_true.1 chain_sub3_triples _ hmem)
  have ht := le_rrank_span_aut (hC3 i hi) himg
  rw [hb] at ht
  simp only [List.map_cons,List.map_nil] at ht
  rw [span_rows_three] at ht
  rw [spanL_eq_of_span_check _ _ he] at ht
  have hl := rrank_le_liveRows D hD m (rowsL 3 [a,b,c])
  rw [span_rows_three,← live3_eq_rows] at hl
  exact hr.trans (ht.trans hl)

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.c3_actual
