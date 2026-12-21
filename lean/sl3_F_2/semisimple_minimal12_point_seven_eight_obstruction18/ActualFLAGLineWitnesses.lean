import sl3_F_2.semisimple_minimal12_exclusion18.Extraction
import sl3_F_2.flag_slack_lines18.Main

namespace Sl3Rank.Sl3.Sem12SevenEightFLAGLines
open Matrix Finset Bits MinimalLive
set_option maxHeartbeats 6000000

/-- A positive original restricted column realizes the given common line,
so the full original zero evaluation also holds on that line. -/
theorem original_common_line_point_zero {r : ℕ}
    (L : Matrix (Fin 4) (Fin 8) F2) (f : Fin r → Fin 8 → F2)
    (S : Finset (Fin r)) (u delta : Fin 4 → F2) (x : Fin 8 → F2)
    (hline : ∀ t∈S,L*ᵥf t=0 ∨ L*ᵥf t=u)
    (hpos : 0<(FlagSlack.activeLive L f S).card)
    (hzero : ∀ t∈S,f t ⬝ᵥx=0) (hx : delta ᵥ*L=x) : u ⬝ᵥdelta=0 := by
  classical
  obtain ⟨t,ht⟩:=Finset.card_pos.1 hpos
  have htS : t∈S := (Finset.mem_filter.1 ht).1
  have ht0 : L*ᵥf t≠0 := (Finset.mem_filter.1 ht).2
  have htu : L*ᵥf t=u := (hline t htS).resolve_left ht0
  rw [←htu,dotProduct_comm,Matrix.dotProduct_mulVec,hx,dotProduct_comm]
  exact hzero t htS

/-- Every original point-active middle slot is one of the same original
selected slots, so both unchanged full outer factors vanish at64. -/
theorem actual_sem12_original_point_active_outer_zeros {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (y : Fin 8 → F2) (hy : y∈radical tau (vec 8 64)) :
    ∀ t∈FlagSlack.active D.swap12 y,
      D.a t ⬝ᵥvec 8 64=0 ∧ D.c t ⬝ᵥvec 8 64=0 := by
  classical
  have hz:=Sem12Actual.actual_live12_selected_opposites_point_zero D hD 64 (by decide +kernel) hl
  intro t ht
  apply hz t
  apply Finset.mem_filter.2
  refine ⟨Finset.mem_univ _,?_⟩
  intro hn
  have h0:=hn y hy
  have h1 : D.b t ⬝ᵥy=1 := (Finset.mem_filter.1 ht).2
  exact zero_ne_one (h0.symm.trans h1)

theorem actual_sem12_original_FLAG_six_even_lines {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (p : FlagRec) (hp : p∈flagRecords)
    (hy : vec 8 p.x∈radical tau (vec 8 64))
    (delta : Fin 4 → F2) (hd : delta ᵥ*FlagSlack.rows p=vec 8 64)
    (hw : D.wt2 (vec 8 p.x)=6) :
    ∃ u v : Fin 4 → F2,u≠0 ∧ v≠0 ∧ u ⬝ᵥdelta=0 ∧ v ⬝ᵥdelta=0 ∧
      (∀ t∈FlagSlack.active D.swap12 (vec 8 p.x),
        FlagSlack.rows p*ᵥD.a t=0 ∨ FlagSlack.rows p*ᵥD.a t=u) ∧
      (∀ t∈FlagSlack.active D.swap12 (vec 8 p.x),
        FlagSlack.rows p*ᵥD.c t=0 ∨ FlagSlack.rows p*ᵥD.c t=v) ∧
      2≤(FlagSlack.activeLive (FlagSlack.rows p) D.a
        (FlagSlack.active D.swap12 (vec 8 p.x))).card ∧
      2≤(FlagSlack.activeLive (FlagSlack.rows p) D.c
        (FlagSlack.active D.swap12 (vec 8 p.x))).card := by
  have hE : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  obtain ⟨u,v,hu,hv,hA,hC,hbs,hcs⟩:=FlagSlack.six_common_lines hr p hp D.swap12 hE hw
  change 2≤(FlagSlack.activeLive (FlagSlack.rows p) D.a (FlagSlack.active D.swap12 (vec 8 p.x))).card at hbs
  change 2≤(FlagSlack.activeLive (FlagSlack.rows p) D.c (FlagSlack.active D.swap12 (vec 8 p.x))).card at hcs
  have hz:=actual_sem12_original_point_active_outer_zeros D hD hl (vec 8 p.x) hy
  have hau:=original_common_line_point_zero (FlagSlack.rows p) D.a
    (FlagSlack.active D.swap12 (vec 8 p.x)) u delta (vec 8 64) hA (by omega)
    (fun t ht=>(hz t ht).1) hd
  have hcv:=original_common_line_point_zero (FlagSlack.rows p) D.c
    (FlagSlack.active D.swap12 (vec 8 p.x)) v delta (vec 8 64) hC (by omega)
    (fun t ht=>(hz t ht).2) hd
  exact ⟨u,v,hu,hv,hau,hcv,hA,hC,hbs,hcs⟩

theorem actual_sem12_original_FLAG_seven_even_line {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (p : FlagRec) (hp : p∈flagRecords)
    (hy : vec 8 p.x∈radical tau (vec 8 64))
    (delta : Fin 4 → F2) (hd : delta ᵥ*FlagSlack.rows p=vec 8 64)
    (hw : D.wt2 (vec 8 p.x)=7) :
    ((∃ u : Fin 4 → F2,u≠0 ∧ u ⬝ᵥdelta=0 ∧
      ∀ t∈FlagSlack.active D.swap12 (vec 8 p.x),
        FlagSlack.rows p*ᵥD.a t=0 ∨ FlagSlack.rows p*ᵥD.a t=u) ∨
    (∃ v : Fin 4 → F2,v≠0 ∧ v ⬝ᵥdelta=0 ∧
      ∀ t∈FlagSlack.active D.swap12 (vec 8 p.x),
        FlagSlack.rows p*ᵥD.c t=0 ∨ FlagSlack.rows p*ᵥD.c t=v)) ∧
      3≤(FlagSlack.activeLive (FlagSlack.rows p) D.a
        (FlagSlack.active D.swap12 (vec 8 p.x))).card ∧
      3≤(FlagSlack.activeLive (FlagSlack.rows p) D.c
        (FlagSlack.active D.swap12 (vec 8 p.x))).card := by
  have hE : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  obtain ⟨hrank,hbs,hcs⟩:=FlagSlack.seven_ranks_and_supports hr p hp D.swap12 hE hw
  change 3≤(FlagSlack.activeLive (FlagSlack.rows p) D.a (FlagSlack.active D.swap12 (vec 8 p.x))).card at hbs
  change 3≤(FlagSlack.activeLive (FlagSlack.rows p) D.c (FlagSlack.active D.swap12 (vec 8 p.x))).card at hcs
  have hz:=actual_sem12_original_point_active_outer_zeros D hD hl (vec 8 p.x) hy
  refine ⟨?_,hbs,hcs⟩
  rcases hrank with hA | hC
  · have hAr : (FlagSlack.rows p*columnMatrix (FlagSlack.active D.swap12 (vec 8 p.x)) D.a).rank≤1 := by
      change (FlagSlack.restriction p D.swap12 D.swap12.b).rank≤1
      omega
    obtain ⟨u,hu,hline⟩:=FlagSlack.common_line (FlagSlack.rows p) D.a
      (FlagSlack.active D.swap12 (vec 8 p.x)) hAr (by omega)
    refine Or.inl ⟨u,hu,?_,hline⟩
    exact original_common_line_point_zero (FlagSlack.rows p) D.a
      (FlagSlack.active D.swap12 (vec 8 p.x)) u delta (vec 8 64) hline (by omega)
      (fun t ht=>(hz t ht).1) hd
  · have hCr : (FlagSlack.rows p*columnMatrix (FlagSlack.active D.swap12 (vec 8 p.x)) D.c).rank≤1 := by
      change (FlagSlack.restriction p D.swap12 D.swap12.c).rank≤1
      omega
    obtain ⟨v,hv,hline⟩:=FlagSlack.common_line (FlagSlack.rows p) D.c
      (FlagSlack.active D.swap12 (vec 8 p.x)) hCr (by omega)
    refine Or.inr ⟨v,hv,?_,hline⟩
    exact original_common_line_point_zero (FlagSlack.rows p) D.c
      (FlagSlack.active D.swap12 (vec 8 p.x)) v delta (vec 8 64) hline (by omega)
      (fun t ht=>(hz t ht).2) hd

end Sl3Rank.Sl3.Sem12SevenEightFLAGLines
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.original_common_line_point_zero
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.actual_sem12_original_point_active_outer_zeros
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.actual_sem12_original_FLAG_six_even_lines
#print axioms Sl3Rank.Sl3.Sem12SevenEightFLAGLines.actual_sem12_original_FLAG_seven_even_line
