import sl3_F_2.flag_near5_upper10_capacity18.Main

namespace Sl3Rank.Sat.InputRebase
set_option maxHeartbeats 2200000
set_option maxRecDepth 100000

def rebase (s : St) : St := ⟨((List.range s.n).map VDef.input).toArray,s.clauses⟩

theorem n_eq (s : St) : (rebase s).n=s.n := by simp [rebase,St.n]
theorem clauses_eq (s : St) : (rebase s).clauses=s.clauses := rfl
theorem cnf_eq (s : St) : toCNF (rebase s)=toCNF s := rfl

/-- The input values of the rebased prefix are exactly the inherited intended
values, including every raw factor bit. -/
theorem vals_eq (env₀ env : ℕ → Bool) (s : St)
    (h : ∀ k<s.n,env k=(valsOf env₀ s.defs).getD k false) :
    valsOf env (rebase s).defs=valsOf env₀ s.defs := by
  apply Array.toList_inj.1
  change (List.foldl (stepVals env) #[] (((List.range s.n).map VDef.input).toArray.toList)).toList=_
  rw [List.toList_toArray,foldl_inputs]
  simp only [Array.toList_empty,List.nil_append]
  apply List.ext_getElem
  · simp [size_valsOf,St.n]
  · intro i hi₁ hi₂
    have hi : i<s.n := by simpa using hi₁
    simp only [List.getElem_map,List.getElem_range]
    rw [h i hi]
    have hiv : i<(valsOf env₀ s.defs).size := by rw [size_valsOf];exact hi
    simp [Array.getD_eq_getD_getElem?,Array.getElem?_eq_getElem hiv]

/-- Replacing only the internal definitions preserves every already true
prefix clause under its explicitly retained assignment. -/
theorem inv (env₀ env : ℕ → Bool) (s : St) (hs : Inv env₀ s)
    (h : ∀ k<s.n,env k=(valsOf env₀ s.defs).getD k false) : Inv env (rebase s) := by
  intro c hc
  obtain ⟨hok,htrue⟩ := hs c hc
  refine ⟨?_,?_⟩
  · simpa only [n_eq] using hok
  · rw [vals_eq env₀ env s h]
    exact htrue

/-- Raw-literal Holds statements transfer with their actual values; a bare
existential satisfying prefix model is not used. -/
theorem holds (env₀ env : ℕ → Bool) (s : St)
    (h : ∀ k<s.n,env k=(valsOf env₀ s.defs).getD k false)
    (l : ℤ) (b : Bool) (hl : Holds env₀ s l b) : Holds env (rebase s) l b := by
  refine ⟨?_,?_⟩
  · simpa only [n_eq] using hl.1
  · rw [vals_eq env₀ env s h]
    exact hl.2

end Sl3Rank.Sat.InputRebase
#print axioms Sl3Rank.Sat.InputRebase.inv
#print axioms Sl3Rank.Sat.InputRebase.holds
