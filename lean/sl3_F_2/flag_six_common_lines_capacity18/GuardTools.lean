import sl3_F_2.flag_six_common_lines_capacity18.FreeInputs

namespace Sl3Rank.Sat.FlagSixCommonLinesCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive PC
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

def ClauseReady (env : ℕ → Bool) (s : St) (c : List ℤ) : Prop :=
  ∃ bs,List.Forall₂ (Holds env s) c bs ∧ bs.any id=true

def GuardsReady (env : ℕ → Bool) (s : St) (cs : List (List ℤ)) : Prop :=
  ∀ c∈cs,ClauseReady env s c

theorem ClauseReady.ext {env : ℕ → Bool} {s s' : St} {c : List ℤ}
    (h : ClauseReady env s c) (he : Ext s s') : ClauseReady env s' c := by
  obtain ⟨bs,hb,ht⟩ := h
  exact ⟨bs,Forall₂_ext hb he,ht⟩

theorem GuardsReady.ext {env : ℕ → Bool} {s s' : St} {cs : List (List ℤ)}
    (h : GuardsReady env s cs) (he : Ext s s') : GuardsReady env s' cs :=
  fun c hc => (h c hc).ext he

theorem guardsReady_append {env : ℕ → Bool} {s : St} {cs ds : List (List ℤ)}
    (h : GuardsReady env s cs) (g : GuardsReady env s ds) : GuardsReady env s (cs++ds) := by
  intro c hc
  rcases List.mem_append.1 hc with hc | hc
  · exact h c hc
  · exact g c hc

theorem guards_spec {env : ℕ → Bool} {s : St} (hs : Inv env s) {cs : List (List ℤ)}
    (hg : GuardsReady env s cs) :
    Inv env (forS (fun c s => addClause c s) cs s) ∧ Ext s (forS (fun c s => addClause c s) cs s) := by
  exact forS_spec _ s cs (by
    intro c hc s' he hinv
    obtain ⟨bs,hb,ht⟩ := (hg c hc).ext he
    exact step_clause hinv hb ht) s (Ext.refl _) hs

theorem zip_same_map {α β γ : Type*} (l : List α) (f : α → β) (g : α → γ) :
    (l.map f).zip (l.map g)=l.map fun x => (f x,g x) := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.zip_cons_cons,ih]

theorem map_holds_get {env : ℕ → Bool} {s : St} {xs : List ℤ} {f : ℕ → Bool} {n : ℕ}
    (h : List.Forall₂ (Holds env s) xs ((List.range n).map f)) (i : ℕ) (hi : i<n) :
    Holds env s (xs.getD i 0) (f i) := by
  have hif : i<((List.range n).map f).length := by simpa using hi
  have hix : i<xs.length := by rw [h.length_eq];exact hif
  rw [getD_of_lt xs 0 hix]
  simpa only [List.get_eq_getElem,List.getElem_map,List.getElem_range] using h.get hix hif


theorem holds_append {env : ℕ → Bool} {s : St} {xs ys : List ℤ} {bs cs : List Bool}
    (h : List.Forall₂ (Holds env s) xs bs) (g : List.Forall₂ (Holds env s) ys cs) :
    List.Forall₂ (Holds env s) (xs++ys) (bs++cs) := by
  induction h with
  | nil => exact g
  | cons h _ ih => exact .cons h ih

def projectionBools (w : ℕ) (a marker line value : Bool) : List (List Bool) :=
  [[decide (w≤5),decide (7≤w),!a,!marker,!line,value],
   [decide (w≤5),decide (7≤w),!a,marker,!value],
   [decide (w≤5),decide (7≤w),!a,line,!value]]

theorem projectionBools_true (w : ℕ) (a marker line value : Bool)
    (h : w=6 → a=true → value=(marker&&line)) :
    ∀ bs∈projectionBools w a marker line value,bs.any id=true := by
  intro bs hb
  simp only [projectionBools,List.mem_cons,List.not_mem_nil,or_false] at hb
  rcases hb with rfl | rfl | rfl
  all_goals
    by_cases hw : w=6
    · subst w
      cases a <;> cases marker <;> cases line <;> cases value <;> simp_all
    · have hh : w≤5 ∨ 7≤w := by omega
      simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq,or_false]
      tauto

theorem lineBools_true (w : ℕ) (line : List Bool)
    (h : w=6 → line.any id=true) :
    ([decide (w≤5),decide (7≤w)]++line).any id=true := by
  by_cases hw : w=6
  · simpa [hw] using h hw
  · have hh : w≤5 ∨ 7≤w := by omega
    simp only [List.any_append,List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq,or_false]
    tauto

theorem supportBool_true (w n : ℕ) (h : w=6 → 2≤n) :
    [decide (w≤5),decide (7≤w),decide (2≤n)].any id=true := by
  simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq,or_false]
  omega

theorem parityBool_true (w : ℕ) (parity : Bool) (h : w=6 → parity=false) :
    [decide (w≤5),decide (7≤w),!parity].any id=true := by
  by_cases hw : w=6
  · simp [hw,h hw]
  · have hh : w≤5 ∨ 7≤w := by omega
    simp only [List.any_cons,List.any_nil,id_eq,Bool.or_eq_true,decide_eq_true_eq,or_false]
    tauto

end Sl3Rank.Sat.FlagSixCommonLinesCapacity
#print axioms Sl3Rank.Sat.FlagSixCommonLinesCapacity.guards_spec
