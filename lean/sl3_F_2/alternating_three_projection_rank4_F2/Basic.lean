import sl3_F_2.alternating_three_rank5_F2.Main

namespace Sl3Rank.AltThree.ProjectionTwo
open Matrix Bits Finset
set_option maxHeartbeats 1600000
set_option maxRecDepth 100000

abbrev V2 := Fin 2 → F2

def product (u : V2) (v : V3) : V6 := fun i => u (Fin.ofNat 2 (i.val/3))*v (Fin.ofNat 3 (i.val%3))
def productCode (u v : ℕ) : ℕ := packBits 6 fun i => u.testBit (i/3) && v.testBit (i%3)

theorem product_code : ∀ u : Fin 4,∀ v : Fin 8,vec 6 (productCode u.val v.val)=product (vec 2 u.val) (vec 3 v.val) := by
  decide +kernel

def rows (a b : ℕ) : Matrix (Fin 2) (Fin 3) F2 := ![vec 3 a,vec 3 b]
def projectedTensor (a b : ℕ) : Tensor3 (Fin 3) (Fin 2) (Fin 3) := tensor.map 1 (rows a b) 1

def slice (T : Tensor3 (Fin 3) (Fin 2) (Fin 3)) (i : Fin 3) : V6 :=
  fun j => T i (Fin.ofNat 2 (j.val/3)) (Fin.ofNat 3 (j.val%3))

def productSpan {r : ℕ} (a : Fin r → V2) (b : Fin r → V3) : Submodule F2 V6 :=
  Submodule.span F2 (Set.range fun t => product (a t) (b t))

def dotMap (v : V6) : V6 →ₗ[F2] F2 where
  toFun w := v ⬝ᵥ w
  map_add' w z := dotProduct_add v w z
  map_smul' c w := dotProduct_smul c v w

theorem reduce_zero_mem {n m : ℕ} (B : List ℕ) (h : reduce (echelon n B) m=0) : vec n m∈spanL n B := by
  have hs : spanL n ((echelon n B).map Prod.snd)=spanL n B := by
    have hh := (echelon_good_span n B [] ⟨by simp,List.Pairwise.nil⟩).2
    simpa only [echelon,List.map_nil,List.append_nil] using hh
  have hh := reduce_sub_mem n (echelon n B) m
  rw [h,vec_zero,zero_sub,hs] at hh
  exact (Submodule.neg_mem_iff _).1 hh

structure Rec where
  a : ℕ
  b : ℕ
  slices : List ℕ
  annihilators : List ℕ
  rankone : List ℕ

def Rec.good (p : Rec) : Prop :=
  (0<p.a ∧ p.a<8) ∧ (0<p.b ∧ p.b<8) ∧ p.a≠p.b ∧ p.slices.length=3 ∧
  rankRows 6 p.slices=3 ∧ rankRows 6 p.rankone≤2 ∧
  (∀ z∈p.annihilators,∀ m∈p.slices,vec 6 z ⬝ᵥ vec 6 m=0) ∧
  (∀ i : Fin 3,slice (projectedTensor p.a p.b) i=vec 6 (p.slices.getD i.val 0)) ∧
  ∀ u : Fin 4,∀ v : Fin 8,
    (∀ z∈p.annihilators,vec 6 z ⬝ᵥ product (vec 2 u.val) (vec 3 v.val)=0) →
    reduce (echelon 6 p.rankone) (productCode u.val v.val)=0

instance (p : Rec) : Decidable p.good := by unfold Rec.good;infer_instance

def Rec.ready (p : Rec) : Bool := decide p.good

theorem Rec.good_of_ready (p : Rec) (hp : p.ready=true) : p.good := of_decide_eq_true hp

theorem Rec.rankone_mem {u : V2} {v : V3} (p : Rec) (hp : p.good)
    (hm : product u v∈spanL 6 p.slices) : product u v∈spanL 6 p.rankone := by
  obtain ⟨a,ha,rfl⟩ := Sl3.exists_vec 2 u
  obtain ⟨b,hb,rfl⟩ := Sl3.exists_vec 3 v
  have hann (z : ℕ) (hz : z∈p.annihilators) : vec 6 z ⬝ᵥ product (vec 2 a) (vec 3 b)=0 := by
    have hspan : spanL 6 p.slices≤LinearMap.ker (dotMap (vec 6 z)) :=
      spanL_le_iff.2 (by
        intro m hm
        change vec 6 z ⬝ᵥ vec 6 m=0
        exact hp.2.2.2.2.2.2.1 z hz m hm)
    exact hspan hm
  have hr := hp.2.2.2.2.2.2.2.2 ⟨a,ha⟩ ⟨b,hb⟩ hann
  rw [← product_code ⟨a,ha⟩ ⟨b,hb⟩]
  exact reduce_zero_mem p.rankone hr

end Sl3Rank.AltThree.ProjectionTwo
#print axioms Sl3Rank.AltThree.ProjectionTwo.Rec.rankone_mem
