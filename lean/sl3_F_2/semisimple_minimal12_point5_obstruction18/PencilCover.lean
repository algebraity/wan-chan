import sl3_F_2.centralizer_tight_clusters18.Kernel
import sl3_F_2.semisimple_minimal12_point5_obstruction18.OutsideKernel

namespace Sl3Rank.Sl3.Sem12Point5
open Matrix Finset Bits Sat Sat.SharedCounters
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem kernel8_complete (x a : ℕ) (ha : vec 8 a∈radical tau (vec 8 x)) :
    kernel8 x a=true := by
  apply decide_eq_true
  intro i
  have hz := congrFun (mem_radical.1 ha) i
  rw [contract1_vec] at hz
  have hb := xorList_select 8 a (fun j => (contrRows x i).testBit j)
  have hbf : bF (xorList (((List.range 8).filter (fun j => a.testBit j)).map
      (fun j => (contrRows x i).testBit j)))=0 := by
    rw [hb]
    change (∑ j : Fin 8,bitF a j*bitF (contrRows x i) j)=0
    simpa only [Matrix.mulVec,dotProduct,ofRows,vec,Pi.zero_apply,mul_comm] using hz
  cases hk : xorList (((List.range 8).filter (fun j => a.testBit j)).map
      (fun j => (contrRows x i).testBit j)) with
  | false => rfl
  | true =>
    have h10 : (1 : F2)=0 := by simpa only [hk,bF,ite_true] using hbf
    exact (one_ne_zero h10).elim

structure SemPencilContext where
  x : ℕ
  codes : Fin 16 → ℕ
  pencils : Fin 28 → PencilRec

def pairCondition (x a b : ℕ) : Prop :=
  a≠0 ∧ b≠0 ∧ a≠b ∧ x≠a ∧ x≠b ∧ x≠a^^^b

def SemPencilContext.ready (c : SemPencilContext) : Prop :=
  (c.x∈rank4 ∧ rankRows 8 (List.ofFn (contrRows c.x))=4) ∧
  (∀ a : Fin 256,kernel8 c.x a=true → ∃ j : Fin 16,c.codes j=a.val) ∧
  (∀ i j : Fin 16,pairCondition c.x (c.codes i) (c.codes j) →
    ∃ k : Fin 28,spanEqOK [c.codes i,c.codes j] [(c.pencils k).x,(c.pencils k).y]=true) ∧
  (∀ k : Fin 28,(c.pencils k).geometryOK=true ∧ 8≤(c.pencils k).bound)

theorem SemPencilContext.actual_radical_cover (c : SemPencilContext) (hc : c.ready)
    (v : V) (hv : v∈radical tau (vec 8 c.x)) : ∃ j : Fin 16,v=vec 8 (c.codes j) := by
  obtain ⟨a,ha,rfl⟩ := exists_vec 8 v
  have hlt : a<256 := by norm_num at ha;exact ha
  obtain ⟨j,hj⟩ := hc.2.1 ⟨a,hlt⟩ (kernel8_complete c.x a hv)
  exact ⟨j,by rw [hj]⟩

theorem plane_eq_span_fin_two (g : Fin 2 → V) :
    plane (g 0) (g 1)=Submodule.span F2 (Set.range g) := by
  unfold plane
  congr 1
  ext v
  constructor
  · rintro (rfl | h)
    · exact ⟨0,rfl⟩
    · exact ⟨1,(Set.mem_singleton_iff.1 h).symm⟩
  · rintro ⟨i,rfl⟩
    fin_cases i <;> simp

/-- The finite cover is applied to a basis of an arbitrary unknown U.
Neither the plane nor its full original-factor kernel is selected in advance. -/
theorem SemPencilContext.every_actual_avoiding_two_plane_lower8
    (c : SemPencilContext) (hc : c.ready) (U : Submodule F2 V)
    (hd : Module.finrank F2 U=2) (hW : U≤radical tau (vec 8 c.x))
    (hn : vec 8 c.x∉U) : 8≤tau.rrank U ⊤ ⊤ := by
  classical
  obtain ⟨f,hf⟩ := exists_linearIndependent_of_le_finrank (show 2≤Module.finrank F2 U by omega)
  let g : Fin 2 → V := U.subtype ∘ f
  have hg : LinearIndependent F2 g := hf.map' U.subtype (LinearMap.ker_eq_bot.2 Subtype.val_injective)
  have hgin (i : Fin 2) : g i∈U := (f i).property
  have hspan : Submodule.span F2 (Set.range g)=U := by
    apply Submodule.eq_of_le_of_finrank_eq
    · apply Submodule.span_le.2
      rintro _ ⟨i,rfl⟩
      exact hgin i
    · simpa only [Fintype.card_fin,hd] using finrank_span_eq_card hg
  have hU : plane (g 0) (g 1)=U := (plane_eq_span_fin_two g).trans hspan
  obtain ⟨i,hi⟩ := c.actual_radical_cover hc (g 0) (hW (hgin 0))
  obtain ⟨j,hj⟩ := c.actual_radical_cover hc (g 1) (hW (hgin 1))
  have ha : c.codes i≠0 := by
    intro he
    have hz : g 0=0 := by rw [hi,he,vec_zero]
    exact hg.ne_zero 0 hz
  have hb : c.codes j≠0 := by
    intro he
    have hz : g 1=0 := by rw [hj,he,vec_zero]
    exact hg.ne_zero 1 hz
  have hab : c.codes i≠c.codes j := by
    intro he
    have heq : g 0=g 1 := by rw [hi,hj,he]
    have hn01 : (0 : Fin 2)≠1 := by decide
    exact hn01 (hg.injective heq)
  have hxa : c.x≠c.codes i := by
    intro he
    exact hn (by rw [he,← hi];exact hgin 0)
  have hxb : c.x≠c.codes j := by
    intro he
    exact hn (by rw [he,← hj];exact hgin 1)
  have hxab : c.x≠c.codes i^^^c.codes j := by
    intro he
    exact hn (by rw [he,vec_xor,← hi,← hj];exact U.add_mem (hgin 0) (hgin 1))
  obtain ⟨k,hk⟩ := hc.2.2.1 i j ⟨ha,hb,hab,hxa,hxb,hxab⟩
  have hs := spanL_eq_of_span_check [c.codes i,c.codes j]
    [(c.pencils k).x,(c.pencils k).y] hk
  rw [spanL_pair_eq_plane,spanL_pair_eq_plane,← hi,← hj,hU] at hs
  have hlow := (c.pencils k).plane_bound (hc.2.2.2 k).1
  rw [← hs] at hlow
  exact (hc.2.2.2 k).2.trans hlow

end Sl3Rank.Sl3.Sem12Point5
#print axioms Sl3Rank.Sl3.Sem12Point5.kernel8_complete
#print axioms Sl3Rank.Sl3.Sem12Point5.SemPencilContext.actual_radical_cover
#print axioms Sl3Rank.Sl3.Sem12Point5.plane_eq_span_fin_two
#print axioms Sl3Rank.Sl3.Sem12Point5.SemPencilContext.every_actual_avoiding_two_plane_lower8
