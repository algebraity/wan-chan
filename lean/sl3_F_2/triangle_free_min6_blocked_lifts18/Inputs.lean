import sl3_F_2.triangle_free_min6_blocked_lifts18.Values

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS

theorem truth_spec (q : Fin 5 → Fin 7 → F2) {s : St} (hs : Inv (env q) s) :
    GateSpec (env q) s (truthCircuit s) true := by
  have h := Holds.new_var (env q) s (.input 35)
  have hz : Holds (env q) (newVar (.input 35) s).2 (newVar (.input 35) s).1 true := by
    simpa only [evalDef,env_truth] using h
  obtain ⟨h1,h2⟩ := step_clause (Inv.new_var hs (.input 35)) (.cons hz .nil) (by simp)
  exact ⟨h1,(Ext.new_var (.input 35) s).trans h2,hz.ext h2⟩

theorem seven_nonzero : ∀ a : Fin 7 → F2,a≠0 →
    ((List.finRange 7).map fun i => decide (a i=1)).any id=true := by decide +kernel

theorem nonzero_spec (q : Fin 5 → Fin 7 → F2) (hnz : ∀ i,q i≠0) {s : St}
    (hs : Inv (env q) s) (he : Ext (TC.stInputs shape) s) :
    Inv (env q) (nonzeroCircuit s) ∧ Ext s (nonzeroCircuit s) := by
  unfold nonzeroCircuit
  exact forS_spec (env := env q) (fun t s => addClause (rawRow t) s) s (List.range 5)
    (fun t ht s' hs' hinv => by
      have ht5 := List.mem_range.1 ht
      exact step_clause hinv (row_holds q (he.trans hs') ⟨t,ht5⟩) (seven_nonzero (q ⟨t,ht5⟩) (hnz _)))
    s (Ext.refl _) hs

theorem pair_zip (t : ℕ) : (rawRow t).zip (rawRow (t+1))=
    (List.range 7).map fun i => (((7*t+i+1 : ℕ) : ℤ),((7*(t+1)+i+1 : ℕ) : ℤ)) := by
  unfold rawRow
  rw [List.zip_map,show (List.range 7).zip (List.range 7)=(List.range 7).map (fun i => (i,i)) from by decide +kernel,List.map_map]
  rfl

theorem xor_separates : ∀ a b : F2,a≠b → xor (decide (a=1)) (decide (b=1))=true := by decide +kernel

theorem forall2_comp {α β γ : Type} {R : α → β → Prop} {S : β → γ → Prop} {T : α → γ → Prop}
    {a : List α} {b : List β} {c : List γ} (h : List.Forall₂ R a b) (g : List.Forall₂ S b c)
    (hf : ∀ x y z,R x y → S y z → T x z) : List.Forall₂ T a c := by
  induction h generalizing c with
  | nil => cases g;exact .nil
  | cons hi hr ih => cases g with
    | cons gi gr => exact .cons (hf _ _ _ hi gi) (ih gr)

theorem forall2_right_map {α β : Type} (l : List α) (f : α → β) (R : α → β → Prop)
    (h : ∀ a∈l,R a (f a)) : List.Forall₂ R l (l.map f) := by
  induction l with
  | nil => exact .nil
  | cons a l ih => exact .cons (h a (by simp)) (ih (fun b hb => h b (by simp [hb])))

theorem order_spec (q : Fin 5 → Fin 7 → F2) (hord : StrictMono (fun i : Fin 5 => (code7 (q i)).val))
    {s : St} (hs : Inv (env q) s) (he : Ext (TC.stInputs shape) s) (t : Fin 4) :
    Inv (env q) (orderCircuit t.val s) ∧ Ext s (orderCircuit t.val s) := by
  let a := rawRow t.val
  let b := rawRow (t.val+1)
  let ta : Fin 5 := t.castSucc
  let tb : Fin 5 := t.succ
  obtain ⟨a1,a2⟩ := lexLe_spec hs
    (List.rel_reverse (row_holds q he ta)) (List.rel_reverse (row_holds q he tb))
    (by simp [rowValues]) (rows_lex q hord t)
  have ha : Inv (env q) (lexLe a.reverse b.reverse s) := a1
  let g := fun p : ℤ × ℤ => fun s : St => gXOR p.1 p.2 s
  let v := fun i : ℕ => xor (decide (q ta ⟨i%7,by omega⟩=1)) (decide (q tb ⟨i%7,by omega⟩=1))
  have hm : List.Forall₂ (fun i p => i<7 ∧ p=(((7*t.val+i+1 : ℕ) : ℤ),((7*(t.val+1)+i+1 : ℕ) : ℤ)))
      (List.range 7) (a.zip b) := by
    rw [show a.zip b=(List.range 7).map fun i => (((7*t.val+i+1 : ℕ) : ℤ),((7*(t.val+1)+i+1 : ℕ) : ℤ)) from pair_zip t.val]
    exact forall2_right_map (List.range 7) _ _ (by intro i hi;exact ⟨List.mem_range.1 hi,rfl⟩)
  have hall := mapS_spec (env := env q) g (lexLe a.reverse b.reverse s) (a.zip b)
    (fun p z s => ∀ i<7,p=(((7*t.val+i+1 : ℕ) : ℤ),((7*(t.val+1)+i+1 : ℕ) : ℤ)) → Holds (env q) s z (v i))
    (fun _ _ _ _ h e i hi hp => (h i hi hp).ext e)
    (by
      intro p hp s' hs' hinv
      rw [pair_zip t.val] at hp
      obtain ⟨i,hi,rfl⟩ := List.mem_map.1 hp
      have hi7 := List.mem_range.1 hi
      obtain ⟨h1,h2,h3⟩ := gXOR_spec hinv
        (raw_holds q (he.trans (a2.trans hs')) ta ⟨i,hi7⟩)
        (raw_holds q (he.trans (a2.trans hs')) tb ⟨i,hi7⟩)
      refine ⟨h1,h2,?_⟩
      intro j hj heq
      have heij : i=j := by
        have hh := congrArg (fun p : ℤ × ℤ => p.1) heq
        dsimp only at hh
        simp only [Int.natCast_inj] at hh
        omega
      subst j
      simpa [g,ta,tb,v,Nat.mod_eq_of_lt hi7] using h3)
    (lexLe a.reverse b.reverse s) (Ext.refl _) ha
  obtain ⟨g1,g2,g3⟩ := hall
  have hv : List.Forall₂ (Holds (env q) (mapS g (a.zip b) (lexLe a.reverse b.reverse s)).2)
      (mapS g (a.zip b) (lexLe a.reverse b.reverse s)).1 ((List.range 7).map v) := by
    have h := forall2_comp hm g3 (by
      intro i p z hp hz
      exact hz i hp.1 hp.2)
    exact forall2_holds_map h
  have hneq : q ta≠q tb := by
    intro hn
    have hh := hord (show ta<tb by simp [ta,tb])
    dsimp only at hh
    rw [hn] at hh
    omega
  have hex : ∃ i : Fin 7,q ta i≠q tb i := by
    by_contra hn
    apply hneq
    funext i
    by_contra hi
    exact hn ⟨i,hi⟩
  obtain ⟨i,hi⟩ := hex
  have htrue : ((List.range 7).map v).any id=true := by
    apply List.any_eq_true.2
    refine ⟨v i.val,List.mem_map.2 ⟨i.val,List.mem_range.2 i.isLt,rfl⟩,?_⟩
    simpa [v,Nat.mod_eq_of_lt i.isLt] using xor_separates _ _ hi
  obtain ⟨c1,c2⟩ := step_clause g1 hv htrue
  exact ⟨c1,a2.trans (g2.trans c2)⟩

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.order_spec
