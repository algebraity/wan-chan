import sl3_F_2.triangle_free_min6_blocked_lifts18.Lookup
import sl3_F_2.triangle_free_min6_blocked_lifts18.Clauses

namespace Sl3Rank.Sat.TriangleFreeLifts
open Sl3Rank.TriangleFreeLifts Bits Matrix Finset
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS

/-- Every normalized valid lift outside the frozen168 rows has a model of the
byte-exact blocked query. All auxiliary values have their intended semantics. -/
theorem encode_sat (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (hq : Valid k q)
    (hn : ∀ r∈listed k,q≠listedForms r) : ∃ σ : ℕ → Bool,(toCNF (encode k)).eval σ=true := by
  let start := TC.stInputs shape
  let a := truthCircuit start
  have hi : Inv (env q) start := TC.inv_inputs shape (env q)
  obtain ⟨a1,a2,a3⟩ := truth_spec q hi
  obtain ⟨b1,b2⟩ := nonzero_spec q hq.nonzero a1 a2
  let b := nonzeroCircuit a.2
  have e0 : Ext start b := a2.trans b2
  obtain ⟨c1,c2⟩ := forS_spec (env := env q) orderCircuit b (List.range 4)
    (by
      intro t ht s hs hinv
      exact order_spec q hq.ordered hinv (e0.trans hs) ⟨t,List.mem_range.1 ht⟩)
    b (Ext.refl _) b1
  let c := ordersCircuit b
  have ec : Ext start c := e0.trans c2
  have ht : Holds (env q) c a.1 true := a3.ext (b2.trans c2)
  obtain ⟨d1,d2,d3⟩ := mapS_spec (env := env q) (directionCircuit a.1) c (directions k)
    (RowFacts q) (fun _ _ _ _ h e => h.ext e)
    (by
      intro d hd s hs hinv
      exact direction_spec k q hq hinv (ec.trans hs) a.1 (ht.ext hs) d hd)
    c (Ext.refl _) c1
  let d := mapS (directionCircuit a.1) (directions k) c
  obtain ⟨e1,e2⟩ := AffineCap12.appendCs_spec d1
    ((triples k).map (tripleClause a.1 (directions k) d.1)) (by
      intro cl hc
      obtain ⟨g,hg,rfl⟩ := List.mem_map.1 hc
      obtain ⟨hg0,hgxy,hgyz,hgz,hgeq⟩ := triples_ready k g hg
      let vx := decide (liftWeight k q g.1=6)
      let vy := decide (liftWeight k q g.2.1=6)
      let vz := decide (liftWeight k q g.2.2=6)
      refine ⟨[!vx,!vy,!vz],?_,?_⟩
      · exact .cons (flag_holds k q a.1 (ht.ext d2) d.1 d3 g.1 hg0 (by omega)).neg
          (.cons (flag_holds k q a.1 (ht.ext d2) d.1 d3 g.2.1 (by omega) (by omega)).neg
            (.cons (flag_holds k q a.1 (ht.ext d2) d.1 d3 g.2.2 (by omega) hgz).neg .nil))
      · by_cases hx : liftWeight k q g.1=6
        · by_cases hy : liftWeight k q g.2.1=6
          · have hz := hq.noTriple g.1 g.2.1 (by omega) (by omega) (by omega) hx hy
            rw [hgeq] at hz
            simp [vx,vy,vz,hx,hy,hz]
          · simp [vx,vy,vz,hx,hy]
        · simp [vx,vy,vz,hx])
  let e := AffineCap12.appendCs ((triples k).map (tripleClause a.1 (directions k) d.1)) d.2
  obtain ⟨f1,f2⟩ := odd_spec q hq.oddRow e1 (ec.trans (d2.trans e2))
  let f := oddCircuit e
  obtain ⟨g1,g2⟩ := AffineCap12.appendCs_spec f1 ((listed k).map blockClause) (by
    intro cl hc
    obtain ⟨r,hr,rfl⟩ := List.mem_map.1 hc
    exact ⟨blockValues q r,block_holds q (ec.trans (d2.trans (e2.trans f2))) r,block_true q r (hn r hr)⟩)
  exact ⟨_,sat_of_inv g1⟩

/-- The two finite refutations, once replayed, discharge only this normalized
classification leaf; this theorem introduces no additional proof premise. -/
theorem listed_of_unsat (hu : ∀ k : Fin 2,(toCNF (encode k)).Unsat)
    (k : Fin 2) (q : Fin 5 → Fin 7 → F2) (hq : Valid k q) :
    ∃ r∈listed k,q=listedForms r := by
  classical
  by_contra hn
  have hnot : ∀ r∈listed k,q≠listedForms r := by
    intro r hr he
    exact hn ⟨r,hr,he⟩
  obtain ⟨σ,hσ⟩ := encode_sat k q hq hnot
  have hf := hu k σ
  rw [hσ] at hf
  contradiction

end Sl3Rank.Sat.TriangleFreeLifts
#print axioms Sl3Rank.Sat.TriangleFreeLifts.encode_sat
#print axioms Sl3Rank.Sat.TriangleFreeLifts.listed_of_unsat
