import sl3_F_2.affine_cap12_query.Data

namespace Sl3Rank.Sat.AffineCap12
open Bits Matrix TC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000
attribute [local irreducible] Inv forS

def inputShape : Shp := ⟨31,0,1⟩
def raw : List ℤ := (List.range 31).map fun i => ((i+1 : ℕ) : ℤ)
def tripleClause (g : ℕ × ℕ × ℕ) : List ℤ := [-((g.1 : ℕ) : ℤ),-((g.2.1 : ℕ) : ℤ),-((g.2.2 : ℕ) : ℤ)]
def kernelClause (g : ℕ × List ℕ) : List ℤ := g.2.map fun (x : ℕ) => (x : ℤ)
def appendCs (cs : List (List ℤ)) (s : St) : St := forS (fun c s => addClause c s) cs s

def encode : St :=
  let q := atLeast raw 12 (TC.stInputs inputShape)
  appendCs ((triples.map tripleClause)++(kernels.map kernelClause)) (addClause [q.1] q.2)

theorem forall2_maps {α : Type} {R : ℤ → Bool → Prop} {f : α → ℤ} {g : α → Bool}
    (l : List α) (h : ∀ a∈l,R (f a) (g a)) : List.Forall₂ R (l.map f) (l.map g) := by
  induction l with
  | nil => exact .nil
  | cons a l ih => exact .cons (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem point_holds (b : ℕ → Bool) {s : St} (he : Ext (TC.stInputs inputShape) s)
    (x : ℕ) (h1 : 1≤x) (h31 : x≤31) : Holds b s (x : ℤ) (b (x-1)) :=
  (TC.holds_input inputShape b h1 (by simpa [inputShape,Shp.w] using h31)).ext he

theorem appendCs_spec {b : ℕ → Bool} {s : St} (hs : Inv b s) (cs : List (List ℤ))
    (hc : ∀ c∈cs,∃ bs,List.Forall₂ (Holds b s) c bs ∧ bs.any id=true) :
    Inv b (appendCs cs s) ∧ Ext s (appendCs cs s) := by
  unfold appendCs
  exact forS_spec (env := b) (fun c s => addClause c s) s cs
    (fun c _ s' he hinv => by
      obtain ⟨bs,hbs,htrue⟩ := hc c (by assumption)
      exact step_clause hinv (Forall₂_ext hbs he) htrue) s (Ext.refl _) hs

/-- The exact finite query has a model whenever the intended31 membership
bits satisfy the cardinality, sum-free, and non-affine hypotheses. -/
theorem encode_sat (b : ℕ → Bool) (hcount : 12≤cntT ((List.range 31).map b))
    (htriple : ∀ g∈triples,[!b (g.1-1),!b (g.2.1-1),!b (g.2.2-1)].any id=true)
    (hkernel : ∀ g∈kernels,(g.2.map fun x => b (x-1)).any id=true) :
    ∃ σ : ℕ → Bool,(toCNF encode).eval σ=true := by
  have hi := TC.inv_inputs inputShape b
  have hr : List.Forall₂ (Holds b (TC.stInputs inputShape)) raw ((List.range 31).map b) := by
    apply forall2_maps
    intro i hi
    have hh := point_holds b (Ext.refl _) (i+1) (by omega) (by have := List.mem_range.1 hi;omega)
    simpa only [Nat.add_sub_cancel] using hh
  obtain ⟨q1,q2,q3⟩ := atLeast_spec hi hr 12
  have qtrue : Holds b (atLeast raw 12 (TC.stInputs inputShape)).2
      (atLeast raw 12 (TC.stInputs inputShape)).1 true := q3.of_eq (decide_eq_true hcount)
  obtain ⟨u1,u2⟩ := step_clause q1 (.cons qtrue .nil) (by simp)
  have h0 := q2.trans u2
  obtain ⟨v1,_⟩ := appendCs_spec u1 ((triples.map tripleClause)++(kernels.map kernelClause)) (by
    intro c hc
    rcases List.mem_append.1 hc with ht | hk
    · obtain ⟨g,hg,rfl⟩ := List.mem_map.1 ht
      obtain ⟨h1,h12,h23,h31,_⟩ := triples_ready g hg
      refine ⟨[!b (g.1-1),!b (g.2.1-1),!b (g.2.2-1)],?_,htriple g hg⟩
      exact .cons (point_holds b h0 g.1 h1 (by omega)).neg
        (.cons (point_holds b h0 g.2.1 (by omega) (by omega)).neg
          (.cons (point_holds b h0 g.2.2 (by omega) h31).neg .nil))
    · obtain ⟨g,hg,rfl⟩ := List.mem_map.1 hk
      refine ⟨g.2.map fun x => b (x-1),?_,hkernel g hg⟩
      unfold kernelClause
      apply forall2_maps
      intro x hx
      have hh := (kernels_ready g hg).2.2.1 x hx
      exact point_holds b h0 x hh.1 hh.2)
  exact ⟨_,sat_of_inv v1⟩

end Sl3Rank.Sat.AffineCap12
#print axioms Sl3Rank.Sat.AffineCap12.encode_sat
