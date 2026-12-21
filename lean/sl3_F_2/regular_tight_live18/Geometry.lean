import sl3_F_2.minimal_restriction_live18.Basis

namespace Sl3Rank.Sl3.RegularTightLive
open Matrix Bits Sat PC Finset Sat.SharedCounters
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

structure Rec where
  x : ℕ
  rows : List ℕ
  regular : Bool
  witness : ℕ
deriving DecidableEq

def Rec.d (p : Rec) : ℕ := if p.regular then 6 else 4
def Rec.rho (p : Rec) : ℕ := if p.regular then 8 else 12
def Rec.liveLower (p : Rec) : ℕ := p.rho+1

def Rec.pencil (p : Rec) : PencilRec :=
  ⟨p.rows.getD 0 0,p.rows.getD 1 0,p.rows.getD 0 0 ^^^ p.rows.getD 1 0,8,p.witness⟩

def Rec.geometryOK (p : Rec) : Bool := decide
  (0<p.x ∧ p.x<256 ∧ ∀ y∈p.rows,0<y ∧ y<256) &&
  p.rows.all (kernel8 p.x) && (List.range 256).all (fun y =>
    !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))

def Rec.ready (p : Rec) : Bool := p.geometryOK &&
  if p.regular then decide (p.rows.length=2 ∧ p.x∉rank4) && p.pencil.geometryOK
  else decide (p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL)

theorem Rec.geometry (p : Rec) (hp : p.geometryOK=true) :
    0<p.x ∧ p.x<256 ∧ (∀ y∈p.rows,0<y ∧ y<256) ∧
      spanL 8 p.rows=radical tau (vec 8 p.x) := by
  have hparts : (0<p.x ∧ p.x<256 ∧ ∀ y∈p.rows,0<y ∧ y<256) ∧
      p.rows.all (kernel8 p.x)=true ∧ (List.range 256).all (fun y =>
        !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))=true := by
    simpa only [Rec.geometryOK,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hp
  refine ⟨hparts.1.1,hparts.1.2.1,hparts.1.2.2,le_antisymm ?_ ?_⟩
  · apply Submodule.span_le.2
    intro v hv
    obtain ⟨y,hy,rfl⟩ := hv
    exact kernel8_sound p.x y (List.all_eq_true.1 hparts.2.1 y hy)
  · intro v hv
    obtain ⟨y,hy,rfl⟩ := exists_vec 8 v
    have hk := MinimalLive.kernel8_complete p.x y hv
    have hc := List.all_eq_true.1 hparts.2.2 y (List.mem_range.2 (by simpa using hy))
    have hr : reduce (echelon 8 p.rows) y=0 := by simpa [hk] using hc
    exact vec_mem_spanL_of_reduce_zero p.rows y hr

theorem Rec.ready_parts (p : Rec) (hp : p.ready=true) : p.geometryOK=true ∧
    (if p.regular then decide (p.rows.length=2 ∧ p.x∉rank4) && p.pencil.geometryOK
      else decide (p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL))=true := by
  simpa only [Rec.ready,Bool.and_eq_true] using hp

theorem Rec.geometry_ready (p : Rec) (hp : p.ready=true) : p.geometryOK=true :=
  (p.ready_parts hp).1

theorem Rec.rank_floor (p : Rec) (hp : p.ready=true) :
    p.d≤(tau.contract1 (vec 8 p.x)).rank := by
  have hg := p.geometry (p.geometry_ready hp)
  have hs := (p.ready_parts hp).2
  by_cases hb : p.regular=true
  · have hf : (p.rows.length=2 ∧ p.x∉rank4) ∧ p.pencil.geometryOK=true := by
      simpa only [hb,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] using hs
    simpa [Rec.d,hb] using rank_contract_ge_six p.x hg.2.1 (by omega) hf.1.2
  · have hf : p.regular=false := Bool.eq_false_iff.2 hb
    simpa [Rec.d,hf] using rank_contract_ge_four (vec 8 p.x) (vec_ne_zero (by norm_num;omega) (by omega))

theorem Rec.restriction_floor (p : Rec) (hp : p.ready=true) :
    p.rho≤tau.rrank (radical tau (vec 8 p.x)) ⊤ ⊤ := by
  have hg := p.geometry (p.geometry_ready hp)
  have hs := (p.ready_parts hp).2
  by_cases hb : p.regular=true
  · have hf : (p.rows.length=2 ∧ p.x∉rank4) ∧ p.pencil.geometryOK=true := by
      simpa only [hb,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] using hs
    obtain ⟨a,b,he⟩ := List.length_eq_two.1 hf.1.1
    have hbound := p.pencil.plane_bound hf.2
    have hw : plane (vec 8 p.pencil.x) (vec 8 p.pencil.y)=radical tau (vec 8 p.x) := by
      rw [← hg.2.2.2,he,spanL_pair_eq_plane]
      simp [Rec.pencil,he]
    rw [hw] at hbound
    simpa [Rec.rho,hb,Rec.pencil] using hbound
  · have hn : p.regular=false := Bool.eq_false_iff.2 hb
    have hf : p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL := by
      simpa [hn] using hs
    simpa [Rec.rho,hn] using rrank_radical_ge_12 p.x hf.2.1

end Sl3Rank.Sl3.RegularTightLive
#print axioms Sl3Rank.Sl3.RegularTightLive.Rec.restriction_floor
