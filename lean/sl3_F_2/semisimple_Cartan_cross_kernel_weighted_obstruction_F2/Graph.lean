import Sl3Rank.Finite

namespace Sl3Rank.CartanGraph
open Matrix Bits
set_option maxHeartbeats 12000000
set_option maxRecDepth 100000

abbrev V3 := Fin 3 → F2
abbrev V6 := Fin 6 → F2

/-- The six independent off-diagonal coordinates of the actual Cartan cross
map, once its matching axes have been identified. -/
def cross (u v : V3) : V6 :=
  ![u 0*v 1,u 0*v 2,u 1*v 0,u 1*v 2,u 2*v 0,u 2*v 1]

def axisI : Fin 6 → ℕ := ![0,0,1,1,2,2]
def axisJ : Fin 6 → ℕ := ![1,2,0,2,0,1]

def imageCode (a b c x : ℕ) : ℕ :=
  xorSel x (fun i => if i=0 then a else if i=1 then b else c) 3

def crossCode (a b c x : ℕ) : ℕ :=
  packBits 6 fun k => x.testBit (axisI ⟨k%6,by omega⟩) &&
    (imageCode a b c x).testBit (axisJ ⟨k%6,by omega⟩)

def codedMatrix (a b c : ℕ) : Matrix (Fin 3) (Fin 3) F2 :=
  (ofRows 3 ![a,b,c])ᵀ

def graphRows (M : Matrix (Fin 3) (Fin 3) F2) : Matrix (Fin 8) (Fin 6) F2 :=
  fun x => cross (vec 3 x.val) (M*ᵥvec 3 x.val)

/-- Closed finite computation with ordinary kernel reduction. All 512 maps
and all eight binary inputs are covered. This is a coordinate equality,
not a Gaussian converse or a premise about an arbitrary code catalogue. -/
theorem cross_code_checked : ∀ a b c x : Fin 8,
    cross (vec 3 x.val) (codedMatrix a.val b.val c.val*ᵥvec 3 x.val)=
      vec 6 (crossCode a.val b.val c.val x.val) := by
  decide +kernel

/-- Every one of the 168 invertible binary maps has graph output span
dimension at least three. The verified rankRows function supplies the
mathematical interpretation of this finite positive bound. -/
theorem rank_checked : ∀ a b c : Fin 8,
    rankRows 3 [a.val,b.val,c.val]=3 →
      3≤rankRows 6 (List.ofFn fun x : Fin 8 => crossCode a.val b.val c.val x.val) := by
  decide +kernel

theorem coded_rank (a b c : ℕ) :
    (codedMatrix a b c).rank=rankRows 3 [a,b,c] := by
  rw [codedMatrix,Matrix.rank_transpose,rank_ofRows]
  rfl

theorem coded_graph (a b c : Fin 8) :
    graphRows (codedMatrix a.val b.val c.val)=
      ofRows 6 (fun x : Fin 8 => crossCode a.val b.val c.val x.val) := by
  funext x
  exact cross_code_checked a b c x

/-- The theorem is about an arbitrary actual linear map F2^3→F2^3;
the caller supplies only its ordinary full rank. -/
theorem graph_rank_ge_three (M : Matrix (Fin 3) (Fin 3) F2) (hM : M.rank=3) :
    3≤(graphRows M).rank := by
  obtain ⟨a,ha,hea⟩ := Sl3.exists_vec 3 (fun i => M i 0)
  obtain ⟨b,hb,heb⟩ := Sl3.exists_vec 3 (fun i => M i 1)
  obtain ⟨c,hc,hec⟩ := Sl3.exists_vec 3 (fun i => M i 2)
  have he : M=codedMatrix a b c := by
    ext i j
    fin_cases j
    · exact (congrFun hea i).symm
    · exact (congrFun heb i).symm
    · exact (congrFun hec i).symm
  rw [he,coded_rank] at hM
  rw [he,coded_graph ⟨a,ha⟩ ⟨b,hb⟩ ⟨c,hc⟩,rank_ofRows]
  exact rank_checked ⟨a,ha⟩ ⟨b,hb⟩ ⟨c,hc⟩ hM

theorem graph_image_dimension_ge_three (M : Matrix (Fin 3) (Fin 3) F2) (hM : M.rank=3) :
    3≤Module.finrank F2 (Submodule.span F2 (Set.range fun v : V3 => cross v (M*ᵥv))) := by
  have hr := graph_rank_ge_three M hM
  rw [Matrix.rank_eq_finrank_span_row] at hr
  have hs : Set.range (graphRows M).row=Set.range (fun v : V3 => cross v (M*ᵥv)) := by
    ext y
    constructor
    · rintro ⟨x,rfl⟩
      exact ⟨vec 3 x.val,rfl⟩
    · rintro ⟨v,rfl⟩
      obtain ⟨x,hx,rfl⟩ := Sl3.exists_vec 3 v
      exact ⟨⟨x,hx⟩,rfl⟩
  rw [← hs]
  exact hr

theorem graph_not_in_dimension_two (M : Matrix (Fin 3) (Fin 3) F2) (hM : M.rank=3)
    (Z : Submodule F2 V6) (hZ : Module.finrank F2 Z≤2)
    (himage : ∀ v : V3,cross v (M*ᵥv)∈Z) : False := by
  have hs : Submodule.span F2 (Set.range fun v : V3 => cross v (M*ᵥv))≤Z := by
    apply Submodule.span_le.2
    rintro _ ⟨v,rfl⟩
    exact himage v
  have hm := Submodule.finrank_mono hs
  have hr := graph_image_dimension_ge_three M hM
  omega

/-- The common weighted word is the original unweighted product on every
covered coordinate, including a coordinate with one zero weight. -/
theorem weighted_coordinate_product (r s b c : F2) (hcover : r=1 ∨ s=1)
    (hmatch : r*b=s*c) : b*c=r*b := by
  have table : ∀ r s b c : F2,(r=1 ∨ s=1) → r*b=s*c → b*c=r*b := by
    decide +kernel
  exact table r s b c hcover hmatch

end Sl3Rank.CartanGraph
#print axioms Sl3Rank.CartanGraph.graph_rank_ge_three
#print axioms Sl3Rank.CartanGraph.graph_image_dimension_ge_three
#print axioms Sl3Rank.CartanGraph.graph_not_in_dimension_two
#print axioms Sl3Rank.CartanGraph.weighted_coordinate_product
