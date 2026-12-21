import sl3_F_2.flag_six_common_lines_capacity18.Rebase

namespace Sl3Rank.Sat.InputRebase
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

def inputPrefix (n : ℕ) : St := ⟨((List.range n).map VDef.input).toArray,#[]⟩

theorem inputPrefix_ext (s : St) (n : ℕ) (h : n≤s.n) : Ext (inputPrefix n) (rebase s) := by
  have he : s.n=n+(s.n-n) := by omega
  refine ⟨⟨((List.range (s.n-n)).map fun k => VDef.input (n+k)).toArray,?_⟩,⟨s.clauses,by simp [inputPrefix,rebase]⟩⟩
  apply Array.toList_inj.1
  simp only [rebase,inputPrefix,List.toList_toArray,Array.toList_append]
  rw [he,List.range_add,List.map_append,List.map_map]
  simp only [Nat.add_sub_cancel_left,Function.comp_def]

theorem inputPrefix_eq (P : TC.Shp) : inputPrefix (P.w*P.nT)=TC.stInputs P := by
  obtain ⟨hd,hc⟩ := forS_inputs (List.range (P.w*P.nT)) St.empty
  have hdefs : (inputPrefix (P.w*P.nT)).defs=(TC.stInputs P).defs := by
    apply Array.toList_inj.1
    simpa only [TC.stInputs,inputPrefix,List.toList_toArray,St.empty,Array.toList_empty,List.nil_append] using hd.symm
  have hclauses : (inputPrefix (P.w*P.nT)).clauses=(TC.stInputs P).clauses := by
    simpa only [TC.stInputs,inputPrefix,St.empty] using hc.symm
  cases hi : inputPrefix (P.w*P.nT) with
  | mk ds cs =>
    cases hs : TC.stInputs P with
    | mk es fs =>
      simp only [hi,hs] at hdefs hclauses
      cases hdefs
      cases hclauses
      rfl

theorem ext_inputs (P : TC.Shp) (s : St) (h : P.w*P.nT≤s.n) : Ext (TC.stInputs P) (rebase s) := by
  rw [← inputPrefix_eq]
  exact inputPrefix_ext s _ h

end Sl3Rank.Sat.InputRebase
#print axioms Sl3Rank.Sat.InputRebase.ext_inputs
