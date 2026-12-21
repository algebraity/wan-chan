import sl3_F_2.rankone_group_projection_F2.Main

namespace Sl3Rank.AltThree.Superspaces
open Matrix Bits Finset
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

def productCode (a b : ℕ) : ℕ := packBits 9 fun i => a.testBit (i/3) && b.testBit (i%3)

theorem product_code_checked : ∀ a b : Fin 8,vec 9 (productCode a.val b.val)=productVector (vec 3 a.val) (vec 3 b.val) := by
  decide +kernel

structure SpaceRec where
  annihilators : List ℕ
  points : List ℕ

def SpaceRec.good (p : SpaceRec) : Prop :=
  p.annihilators.length=3 ∧ rankRows 6 p.annihilators=3 ∧ p.points.Nodup ∧
  p.points.length≤13 ∧ (∀ m∈p.points,0<m ∧ m<512) ∧
  ∀ a b : Fin 8,0<a.val → 0<b.val →
    (∀ z∈p.annihilators,vec 6 z ⬝ᵥ sigma (productVector (vec 3 a.val) (vec 3 b.val))=0) →
    productCode a.val b.val∈p.points

instance (p : SpaceRec) : Decidable p.good := by unfold SpaceRec.good;infer_instance

def SpaceRec.ready (p : SpaceRec) : Bool := decide p.good

theorem SpaceRec.good_of_ready (p : SpaceRec) (hp : p.ready=true) : p.good := of_decide_eq_true hp

/-- The record's finite product list covers every nonzero rank-one matrix
whose quadratic image satisfies its three annihilator equations. -/
theorem SpaceRec.product_mem (p : SpaceRec) (hp : p.good) (a b : V3)
    (ha : a≠0) (hb : b≠0)
    (h : ∀ z∈p.annihilators,vec 6 z ⬝ᵥ sigma (productVector a b)=0) :
    ∃ m∈p.points,productVector a b=vec 9 m := by
  obtain ⟨a,ha8,rfl⟩ := Sl3.exists_vec 3 a
  obtain ⟨b,hb8,rfl⟩ := Sl3.exists_vec 3 b
  have ha0 : 0<a := by
    by_contra hn
    have he : a=0 := by omega
    exact ha (he ▸ vec_zero 3)
  have hb0 : 0<b := by
    by_contra hn
    have he : b=0 := by omega
    exact hb (he ▸ vec_zero 3)
  exact ⟨productCode a b,hp.2.2.2.2.2 ⟨a,ha8⟩ ⟨b,hb8⟩ ha0 hb0 h,
    (product_code_checked ⟨a,ha8⟩ ⟨b,hb8⟩).symm⟩

end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.SpaceRec.product_mem
