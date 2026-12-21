import sl3_F_2.minimal_pair_products_capacity18.CNF

namespace Sl3Rank.Sat.MinimalPairProductsCapacity
open TC SharedCounters Sl3Rank.Sl3
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS modeDiff pairDiff toCNF AffineCap12.encode TriangleFreeLifts.encode
variable (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (ch : ℕ → Bool)
local notation "ENV" => TC.envD (P := shape18) D ch

def diffBit (p : ℕ × ℕ) (m i : ℕ) : Bool :=
  xor (TC.fbD (P := shape18) D p.1 m i) (TC.fbD (P := shape18) D p.2 m i)

def ModeSpec (p : ℕ × ℕ) (m : ℕ) (row : List ℤ) (s : St) : Prop :=
  List.Forall₂ (fun i z => Holds ENV s z (diffBit D p m i)) (List.range 8) row

theorem ModeSpec.ext {p : ℕ × ℕ} {m : ℕ} {row : List ℤ} {s s' : St}
    (h : ModeSpec D ch p m row s) (he : Ext s s') : ModeSpec D ch p m row s' :=
  h.imp fun _ _ h => Holds.ext h he

def PairSpec (p : ℕ × ℕ) (rows : List (List ℤ)) (s : St) : Prop :=
  ∀ m : Fin 3,ModeSpec D ch p m.val (rows.getD m.val []) s

theorem PairSpec.ext {p : ℕ × ℕ} {rows : List (List ℤ)} {s s' : St}
    (h : PairSpec D ch p rows s) (he : Ext s s') : PairSpec D ch p rows s' :=
  fun m => ModeSpec.ext D ch (h m) he

theorem termPairs_bounds (p : ℕ × ℕ) (hp : p∈termPairs) : p.1<p.2 ∧ p.2<18 := by
  have h : termPairs.all (fun p => decide (p.1<p.2 ∧ p.2<18))=true := by rfl
  exact of_decide_eq_true (List.all_eq_true.1 h p hp)

theorem modePairs_bounds (p : ℕ × ℕ) (hp : p∈modePairs) : p.1<p.2 ∧ p.2<3 := by
  have h : modePairs.all (fun p => decide (p.1<p.2 ∧ p.2<3))=true := by rfl
  exact of_decide_eq_true (List.all_eq_true.1 h p hp)

theorem modeDiff_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (p : ℕ × ℕ) (hp : p.1<p.2 ∧ p.2<18) (m : Fin 3) :
    Inv ENV (modeDiff p m.val s).2 ∧ Ext s (modeDiff p m.val s).2 ∧
      ModeSpec D ch p m.val (modeDiff p m.val s).1 (modeDiff p m.val s).2 := by
  unfold modeDiff
  apply mapS_spec (env := ENV) _ s (List.range 8)
    (fun i z s => Holds ENV s z (diffBit D p m.val i))
    (fun _ _ _ _ h he => Holds.ext h he)
  · intro i hi s' he hinv
    have hm : shape18.dimOf m.val=8 := by fin_cases m <;> rfl
    have hii : i<shape18.dimOf m.val := by rw [hm];exact List.mem_range.1 hi
    exact gXOR_spec hinv
      ((TC.holds_fLit (P := shape18) D ch (show p.1<18 by omega) m.isLt hii).ext (h0.trans he))
      ((TC.holds_fLit (P := shape18) D ch hp.2 m.isLt hii).ext (h0.trans he))
  · exact Ext.refl _
  · exact hs

theorem pairDiff_spec {s : St} (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s)
    (p : ℕ × ℕ) (hp : p.1<p.2 ∧ p.2<18) :
    Inv ENV (pairDiff p s).2 ∧ Ext s (pairDiff p s).2 ∧
      PairSpec D ch p (pairDiff p s).1 (pairDiff p s).2 := by
  unfold pairDiff
  obtain ⟨h1,h2,h3⟩ := mapS_spec (env := ENV) (modeDiff p) s (List.range 3)
    (fun m row s => ∀ hm : m<3,ModeSpec D ch p m row s)
    (fun _ _ _ _ h he hm => ModeSpec.ext D ch (h hm) he)
    (by
      intro m hm s' he hinv
      obtain ⟨a1,a2,a3⟩ := modeDiff_spec D ch hinv (h0.trans he) p hp ⟨m,List.mem_range.1 hm⟩
      exact ⟨a1,a2,fun _ => a3⟩)
    s (Ext.refl _) hs
  exact ⟨h1,h2,fun m => (forall2_range [] h3).2 m.val m.isLt m.isLt⟩

theorem forall2_mem_right {α β : Type} {R : α → β → Prop} {l : List α} {u : List β}
    (h : List.Forall₂ R l u) {b : β} (hb : b∈u) : ∃ a∈l,R a b := by
  induction h with
  | nil => simp at hb
  | @cons a b' l u hab h ih =>
    rcases List.mem_cons.1 hb with rfl | hb
    · exact ⟨a,by simp,hab⟩
    · obtain ⟨a',ha',hr⟩ := ih hb
      exact ⟨a',by simp [ha'],hr⟩

theorem holds_append {s : St} {a b : List ℤ} {c d : List Bool}
    (h : List.Forall₂ (Holds ENV s) a c) (k : List.Forall₂ (Holds ENV s) b d) :
    List.Forall₂ (Holds ENV s) (a++b) (c++d) := by
  induction h with
  | nil => exact k
  | cons h hs ih => exact .cons h ih

theorem guards_sound (hmin : 18≤tau.rank) (hD : D.eval=tau) (p : ℕ × ℕ)
    (hp : p.1<p.2 ∧ p.2<18) {rows : List (List ℤ)} {s : St} (hs : PairSpec D ch p rows s)
    (c : List ℤ) (hc : c∈guards rows) :
    ∃ bs,List.Forall₂ (Holds ENV s) c bs ∧ bs.any id=true := by
  obtain ⟨m,hm,rfl⟩ := List.mem_map.1 hc
  obtain ⟨hmn,hn3⟩ := modePairs_bounds m hm
  let a : Fin 3 := ⟨m.1,by omega⟩
  let b : Fin 3 := ⟨m.2,hn3⟩
  have ha := forall2_holds_map (hs a)
  have hb := forall2_holds_map (hs b)
  let va := (List.range 8).map (diffBit D p m.1)
  let vb := (List.range 8).map (diffBit D p m.2)
  refine ⟨va++vb,holds_append D ch ha hb,?_⟩
  have hst : (⟨p.1,by omega⟩ : Fin 18)≠⟨p.2,hp.2⟩ := by intro he;have h := Fin.mk.inj he;omega
  have hv := MinimalPairProducts.pair_diff_exists hmin D hD hst a b (by exact hmn)
  rw [List.any_append]
  rw [Bool.or_eq_true]
  rcases hv with ⟨i,hi⟩ | ⟨i,hi⟩
  · left
    exact List.any_eq_true.2 ⟨true,List.mem_map.2 ⟨i.val,List.mem_range.2 i.isLt,hi⟩,rfl⟩
  · right
    exact List.any_eq_true.2 ⟨true,List.mem_map.2 ⟨i.val,List.mem_range.2 i.isLt,hi⟩,rfl⟩

theorem append_spec (hmin : 18≤tau.rank) (hD : D.eval=tau) {s : St}
    (hs : Inv ENV s) (h0 : Ext (TC.stInputs shape18) s) : Inv ENV (append s) ∧ Ext s (append s) := by
  let q := mapS pairDiff termPairs s
  obtain ⟨q1,q2,q3⟩ := mapS_spec (env := ENV) pairDiff s termPairs
    (fun p rows s => PairSpec D ch p rows s)
    (fun _ _ _ _ h he => PairSpec.ext D ch h he)
    (by
      intro p hp s' he hinv
      exact pairDiff_spec D ch hinv (h0.trans he) p (termPairs_bounds p hp))
    s (Ext.refl _) hs
  obtain ⟨g1,g2⟩ := forS_spec (env := ENV) (fun c s => addClause c s) q.2 (q.1.flatMap guards)
    (by
      intro c hc s' he hinv
      obtain ⟨rows,hr,hc⟩ := List.mem_flatMap.1 hc
      obtain ⟨p,hp,hps⟩ := forall2_mem_right q3 hr
      obtain ⟨bs,hbs,ht⟩ := guards_sound D ch hmin hD p (termPairs_bounds p hp) hps c hc
      exact step_clause hinv (Forall₂_ext hbs he) ht)
    q.2 (Ext.refl _) q1
  exact ⟨g1,q2.trans g2⟩

end Sl3Rank.Sat.MinimalPairProductsCapacity
#print axioms Sl3Rank.Sat.MinimalPairProductsCapacity.append_spec
