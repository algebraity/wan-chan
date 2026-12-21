import sl3_F_2.regular_tight_live18.Main
import sl3_F_2.minimal_restriction_live18.Main

namespace Sl3Rank.Sl3.RadicalLivePairs
open Matrix Bits Sat PC Finset SharedCounters
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

structure Rec where
  x : ℕ
  rows : List ℕ
  kind : ℕ
  witness : ℕ
deriving DecidableEq

def Rec.d (p : Rec) : ℕ := if p.kind<2 then 4 else 6
def Rec.rho (p : Rec) : ℕ := if p.kind=0 then 13 else if p.kind=1 then 12 else if p.kind=2 then 8 else 9
def Rec.liveLower (p : Rec) : ℕ := p.rho+1
def Rec.pencil (p : Rec) : PencilRec :=
  ⟨p.rows.getD 0 0,p.rows.getD 1 0,p.rows.getD 0 0 ^^^ p.rows.getD 1 0,p.rho,p.witness⟩
def Rec.geometryOK (p : Rec) : Bool := decide
  (0<p.x ∧ p.x<256 ∧ ∀ y∈p.rows,0<y ∧ y<256) &&
  p.rows.all (kernel8 p.x) && (List.range 256).all (fun y =>
    !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))
def Rec.ready (p : Rec) : Bool := p.geometryOK && decide (p.kind<4) &&
  if p.kind=0 then decide (p.rows.length=4 ∧ p.x∈flagsL) else
  if p.kind=1 then decide (p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL) else
  decide (p.rows.length=2 ∧ p.x∉rank4) && p.pencil.geometryOK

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

theorem Rec.ready_parts (p : Rec) (hp : p.ready=true) :
    p.geometryOK=true ∧ p.kind<4 ∧
    (if p.kind=0 then decide (p.rows.length=4 ∧ p.x∈flagsL) else
      if p.kind=1 then decide (p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL) else
      decide (p.rows.length=2 ∧ p.x∉rank4) && p.pencil.geometryOK)=true := by
  simpa only [Rec.ready,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hp

theorem Rec.geometry_ready (p : Rec) (hp : p.ready=true) : p.geometryOK=true := (p.ready_parts hp).1

end Sl3Rank.Sl3.RadicalLivePairs
