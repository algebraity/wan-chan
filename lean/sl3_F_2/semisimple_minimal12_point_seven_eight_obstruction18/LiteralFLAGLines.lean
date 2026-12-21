import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualFLAGLineWitnesses

namespace Sl3Rank.Sl3.Sem12SevenEightFLAGLines
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 6000000
set_option maxRecDepth 100000

def literalFLAG : Fin 3 → FlagRec :=
  ![⟨1,[1,2,32,64]⟩,⟨4,[4,8,16,64]⟩,⟨69,[5,10,48,64]⟩]

theorem literal_FLAG_records : ∀ j,literalFLAG j∈flagRecords := by decide +kernel

theorem literal_FLAG_commuting_kernel : ∀ j,
    tau.contract1 (vec 8 64)*ᵥvec 8 (literalFLAG j).x=0 := by decide +kernel

theorem literal_FLAG_center_coordinates : ∀ j,
    vec 4 8 ᵥ*FlagSlack.rows (literalFLAG j)=vec 8 64 := by decide +kernel

theorem all_nonzero_even_lines_have_seven_literal_codes :
    ∀ u : Fin 4 → F2,u≠0 → u ⬝ᵥvec 4 8=0 →
      ∃ n : Fin 7,u=vec 4 (n.val+1) := by decide +kernel

theorem actual_sem12_literal_FLAG_six_lines {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) (j : Fin 3)
    (hw : D.wt2 (vec 8 (literalFLAG j).x)=6) :
    ∃ a c : Fin 7,
      (∀ t∈FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x),
        FlagSlack.rows (literalFLAG j)*ᵥD.a t=0 ∨
          FlagSlack.rows (literalFLAG j)*ᵥD.a t=vec 4 (a.val+1)) ∧
      (∀ t∈FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x),
        FlagSlack.rows (literalFLAG j)*ᵥD.c t=0 ∨
          FlagSlack.rows (literalFLAG j)*ᵥD.c t=vec 4 (c.val+1)) ∧
      2≤(FlagSlack.activeLive (FlagSlack.rows (literalFLAG j)) D.a
        (FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x))).card ∧
      2≤(FlagSlack.activeLive (FlagSlack.rows (literalFLAG j)) D.c
        (FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x))).card := by
  obtain ⟨u,v,hu,hv,hud,hvd,hA,hC,hbs,hcs⟩:=
    actual_sem12_original_FLAG_six_even_lines hr D hD hl (literalFLAG j)
      (literal_FLAG_records j) (mem_radical.2 (literal_FLAG_commuting_kernel j))
      (vec 4 8) (literal_FLAG_center_coordinates j) hw
  obtain ⟨a,ha⟩:=all_nonzero_even_lines_have_seven_literal_codes u hu hud
  obtain ⟨c,hc⟩:=all_nonzero_even_lines_have_seven_literal_codes v hv hvd
  exact ⟨a,c,by simpa only [ha] using hA,by simpa only [hc] using hC,hbs,hcs⟩

theorem actual_sem12_literal_FLAG_seven_line {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) (j : Fin 3)
    (hw : D.wt2 (vec 8 (literalFLAG j).x)=7) :
    ((∃ a : Fin 7,∀ t∈FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x),
        FlagSlack.rows (literalFLAG j)*ᵥD.a t=0 ∨
          FlagSlack.rows (literalFLAG j)*ᵥD.a t=vec 4 (a.val+1)) ∨
      (∃ c : Fin 7,∀ t∈FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x),
        FlagSlack.rows (literalFLAG j)*ᵥD.c t=0 ∨
          FlagSlack.rows (literalFLAG j)*ᵥD.c t=vec 4 (c.val+1))) ∧
      3≤(FlagSlack.activeLive (FlagSlack.rows (literalFLAG j)) D.a
        (FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x))).card ∧
      3≤(FlagSlack.activeLive (FlagSlack.rows (literalFLAG j)) D.c
        (FlagSlack.active D.swap12 (vec 8 (literalFLAG j).x))).card := by
  obtain ⟨hh,hbs,hcs⟩:=actual_sem12_original_FLAG_seven_even_line hr D hD hl (literalFLAG j)
    (literal_FLAG_records j) (mem_radical.2 (literal_FLAG_commuting_kernel j))
    (vec 4 8) (literal_FLAG_center_coordinates j) hw
  refine ⟨?_,hbs,hcs⟩
  rcases hh with ⟨u,hu,hud,hA⟩ | ⟨v,hv,hvd,hC⟩
  · obtain ⟨a,ha⟩:=all_nonzero_even_lines_have_seven_literal_codes u hu hud
    exact Or.inl ⟨a,by simpa only [ha] using hA⟩
  · obtain ⟨c,hc⟩:=all_nonzero_even_lines_have_seven_literal_codes v hv hvd
    exact Or.inr ⟨c,by simpa only [hc] using hC⟩

end Sl3Rank.Sl3.Sem12SevenEightFLAGLines
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.literal_FLAG_records
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.literal_FLAG_commuting_kernel
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.literal_FLAG_center_coordinates
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.all_nonzero_even_lines_have_seven_literal_codes
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.actual_sem12_literal_FLAG_six_lines
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.actual_sem12_literal_FLAG_seven_line
