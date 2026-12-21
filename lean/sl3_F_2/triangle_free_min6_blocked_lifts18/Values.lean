import sl3_F_2.triangle_free_min6_blocked_lifts18.CNF

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv

noncomputable def env (q : Fin 5 → Fin 7 → F2) (n : ℕ) : Bool :=
  if h : n<35 then decide (q ⟨n/7,by omega⟩ ⟨n%7,by omega⟩=1)
  else if n=35 then true
  else decide (countForms q (vec 7 ((n-36)/6))=(n-36)%6)

def rowValues (q : Fin 5 → Fin 7 → F2) (t : Fin 5) : List Bool :=
  (List.finRange 7).map fun i => decide (q t i=1)

theorem env_raw (q : Fin 5 → Fin 7 → F2) (t : Fin 5) (i : Fin 7) :
    env q (7*t.val+i.val)=decide (q t i=1) := by
  unfold env
  rw [dif_pos (by omega)]
  have ht : (⟨(7*t.val+i.val)/7,by omega⟩ : Fin 5)=t := by
    apply Fin.ext
    dsimp only
    omega
  have hi : (⟨(7*t.val+i.val)%7,by omega⟩ : Fin 7)=i := by
    apply Fin.ext
    dsimp only
    omega
  rw [ht,hi]

theorem env_truth (q : Fin 5 → Fin 7 → F2) : env q 35=true := by simp [env]

theorem env_exact (q : Fin 5 → Fin 7 → F2) (x : ℕ) (k : Fin 6) :
    env q (exactKey x k.val)=decide (countForms q (vec 7 x)=k.val) := by
  unfold env exactKey
  rw [dif_neg (by omega),if_neg (by omega)]
  have hk := k.isLt
  have hd : (36+6*x+k.val-36)/6=x := by omega
  have hm : (36+6*x+k.val-36)%6=k.val := by omega
  rw [hd,hm]

theorem raw_holds (q : Fin 5 → Fin 7 → F2) {s : St}
    (he : Ext (TC.stInputs shape) s) (t : Fin 5) (i : Fin 7) :
    Holds (env q) s (((7*t.val+i.val+1 : ℕ) : ℤ)) (decide (q t i=1)) := by
  have h := TC.holds_input shape (env q) (v := 7*t.val+i.val+1) (by omega) (by simp only [shape,TC.Shp.w];omega)
  rw [Nat.add_sub_cancel,env_raw] at h
  exact h.ext he

theorem row_holds (q : Fin 5 → Fin 7 → F2) {s : St}
    (he : Ext (TC.stInputs shape) s) (t : Fin 5) :
    List.Forall₂ (Holds (env q) s) (rawRow t.val) (rowValues q t) := by
  unfold rawRow rowValues
  rw [show List.range 7=(List.finRange 7).map Fin.val from by decide +kernel,List.map_map]
  apply AffineCap12.forall2_maps
  intro i hi
  exact raw_holds q he t i

theorem eval_values (a : Fin 7 → F2) (x : ℕ) :
    xorList (((List.range 7).filter fun i => x.testBit i).map fun i =>
      if h : i<7 then decide (a ⟨i,h⟩=1) else false)=decide (a ⬝ᵥ vec 7 x=1) := by
  apply bF_injective
  rw [xorList_select,bF_decide_eq_one]
  unfold dotProduct vec
  apply sum_congr rfl
  intro i hi
  rw [dif_pos i.isLt,bF_decide_eq_one,mul_comm]

theorem evaluation_holds (q : Fin 5 → Fin 7 → F2) {s : St}
    (hs : Inv (env q) s) (he : Ext (TC.stInputs shape) s) (t : Fin 5)
    (x : ℕ) (hx0 : 0<x) (hx : x<128) :
    GateSpec (env q) s (evaluation (rawRow t.val) x s) (decide (q t ⬝ᵥ vec 7 x=1)) := by
  unfold evaluation
  have hl : (rawRow t.val).length=7 := by simp [rawRow]
  rw [hl]
  have hm : List.Forall₂ (Holds (env q) s)
      (((List.range 7).filter fun i => x.testBit i).map fun i => (rawRow t.val).getD i 0)
      (((List.range 7).filter fun i => x.testBit i).map fun i => if h : i<7 then decide (q t ⟨i,h⟩=1) else false) := by
    apply AffineCap12.forall2_maps
    intro i hi
    have hi7 : i<7 := List.mem_range.1 (List.mem_filter.1 hi).1
    rw [dif_pos hi7,getD_of_lt (rawRow t.val) 0 (by simpa [hl] using hi7)]
    simpa [rawRow] using raw_holds q he t ⟨i,hi7⟩
  obtain ⟨h1,h2,h3⟩ := xorAll_spec hs hm (by
    obtain ⟨i,hi,hbit⟩ := exists_bit hx0 (show x<2^7 by simpa using hx)
    intro hn
    rw [List.map_eq_nil_iff,List.filter_eq_nil_iff] at hn
    have hf : x.testBit i≠true := by simpa using hn i (List.mem_range.2 hi)
    exact hf hbit)
  exact ⟨h1,h2,h3.of_eq (eval_values (q t) x)⟩

theorem count_booleans : ∀ bs : Fin 5 → Bool,cntT ((List.finRange 5).map bs)=
    (univ.filter fun i => bs i=true).card := by decide +kernel

theorem eval_count (q : Fin 5 → Fin 7 → F2) (u : Fin 7 → F2) :
    cntT ((List.finRange 5).map fun i => decide (q i ⬝ᵥ u=1))=countForms q u := by
  rw [count_booleans]
  simp only [decide_eq_true_eq,countForms]

theorem numeric_key : ∀ a : Fin 128,keyNat (((List.range 7).map fun i => a.val.testBit i).reverse)=a.val := by decide +kernel

theorem numeric_lex (a b : Fin 128) (hab : a.val≤b.val) :
    LexLeB (((List.range 7).map fun i => a.val.testBit i).reverse)
      (((List.range 7).map fun i => b.val.testBit i).reverse) := by
  apply lexLeB_of_key
  · simp
  · simpa only [numeric_key] using hab

theorem row_numeric (q : Fin 5 → Fin 7 → F2) (t : Fin 5) :
    rowValues q t=(List.range 7).map fun i => (code7 (q t)).val.testBit i := by
  unfold rowValues
  have h : (List.finRange 7).map (fun i => decide (q t i=1))=
      (List.finRange 7).map (fun i => (code7 (q t)).val.testBit i.val) := by
    apply List.map_congr_left
    intro i hi
    conv_lhs => rw [← vec_code7 (q t)]
    simp [vec,bitF_eq_one]
  rw [h,show List.range 7=(List.finRange 7).map Fin.val from by decide +kernel,List.map_map]
  rfl

theorem rows_lex (q : Fin 5 → Fin 7 → F2) (h : StrictMono (fun i : Fin 5 => (code7 (q i)).val))
    (t : Fin 4) : LexLeB (rowValues q t.castSucc).reverse (rowValues q t.succ).reverse := by
  rw [row_numeric,row_numeric]
  exact numeric_lex _ _ (h (by simp)).le

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.evaluation_holds
#print axioms Sl3Rank.Sat.TriangleFreeLifts.rows_lex
