import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_near5_commuting_strict_live16_18.Main
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC FlagFour FlagTen
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def quotientPointMasks : Fin 7 → ℕ := ![1,16,17,32,33,48,49]
def quotientPhysicalPoints : Fin 7 → ℕ := ![2,32,34,64,66,96,98]
def uniformInsideFloors : Fin 7 → ℕ := ![6,6,7,5,5,5,5]

theorem uniform_point_geometry : ∀ q : Fin 7,
 vec 7 (quotientPointMasks q) ᵥ* Q=vec 8 (quotientPhysicalPoints q) ∧
 vec 8 1+vec 8 (quotientPhysicalPoints q)=vec 8 (quotientPhysicalPoints q+1) ∧
 ∀ b : Bool,let y:=quotientPhysicalPoints q+(if b then 1 else 0)
 y<256 ∧ vec 8 y≠0 ∧ kernel8 1 y=true ∧
 (uniformInsideFloors q≤rankRows 8 (List.ofFn (contrRows y))+1 ∨
   (y∈flagsL ∧ uniformInsideFloors q=6 ∧ rankRows 8 (List.ofFn (contrRows y))=4 ∧ 1≠y)) := by
 decide +kernel

theorem canonical_first_uniform_inside_floor
 (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
 (hl : subspaceLive T.b (radical tau (vec 8 1))=13) (q : Fin 7) :
 uniformInsideFloors q≤(inside T.a (selected T) (vec 7 (quotientPointMasks q) ᵥ* Q)).card := by
 have hp := canonical_profile T hT hl
 have ha := hp.1
 have hc := hp.2.2.1
 have hg := uniform_point_geometry q
 have hw (b : Bool) : uniformInsideFloors q≤
     T.wt1 (vec 8 (quotientPhysicalPoints q+(if b then 1 else 0))) := by
   obtain ⟨hlt,hnonzero,hker,hbound⟩ := hg.2.2 b
   have hmem := kernel8_sound _ _ hker
   have hs := FlagStrict.five_commuting_strict (by omega) T hT 1 (by decide +kernel)
     ha _ hmem hnonzero
   rw [rank_contract1_vec] at hs
   rcases hbound with hbound | ⟨hflag,hfloor,hrank,hne⟩
   · exact hbound.trans hs
   · have hn : T.wt1 (vec 8 (quotientPhysicalPoints q+(if b then 1 else 0)))≠5 := by
       intro hfive
       exact FlagDoubleTen.commuting_fives_impossible (by omega) T hT 1 _
         (by decide +kernel) hflag hne hmem ha hfive
     omega
 have hy := kernel8_sound _ _ (hg.2.2 false).2.2.1
 have h0 := hw false
 have h1 := hw true
 simp only [Bool.false_eq_true,↓reduceIte,add_zero] at h0 hy
 simp only [↓reduceIte] at h1
 have hh := inside_first_ge_bound T hT 1 (by decide +kernel) ha hc R
   (by exact canonical.R_rank canonical_good) (by intro i;exact canonical.rows_mem canonical_good i)
   (vec 8 (quotientPhysicalPoints q)) hy (uniformInsideFloors q) h0 (by rwa [hg.2.1])
 rw [hg.1,selected_eq_liveBlock T hT ha hc]
 exact hh

theorem CompletionAt.insideB_uniform_floors {j : Fin 64} (C : CompletionAt j) (q : Fin 7) :
 uniformInsideFloors q≤C.E.wt2 (vec 7 (quotientPointMasks q)) := by
 rw [selected_opposite_weight C.T C.E C.liveSet C.terms C.originB,C.liveSet_eq]
 exact canonical_first_uniform_inside_floor C.T C.actual C.live q

theorem CompletionAt.insideC_uniform_floors {j : Fin 64} (C : CompletionAt j) (q : Fin 7) :
 uniformInsideFloors q≤C.E.wt3 (vec 7 (quotientPointMasks q)) := by
 let T := C.T.swap12.swap23.swap12
 have hT : T.eval=tau := by
   simp only [T,Decomp.eval_swap12,Decomp.eval_swap23,C.actual,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
 change uniformInsideFloors q≤C.E.swap23.wt2 (vec 7 (quotientPointMasks q))
 rw [selected_opposite_weight T C.E.swap23 C.liveSet C.terms C.originC,C.liveSet_eq]
 exact canonical_first_uniform_inside_floor T hT C.live q
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideB_uniform_floors
#print axioms Sl3Rank.Sl3.FlagTenCodes.CompletionAt.insideC_uniform_floors
