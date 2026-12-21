import sl3_F_2.semisimple_minimal12_point5_obstruction18.Main
import sl3_F_2.minimal_restriction_live18.Basis
import sl3_F_2.flag_no5_live14_fresh_capacity18.Main

namespace Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity
open TC SharedCounters Sl3Rank.Sl3 MinimalLive Bits Matrix PC
set_option maxHeartbeats 24000000
set_option maxRecDepth 100000

def semRecords : List FlagRec := [
  ⟨63,[25,38,69,142]⟩,
  ⟨64,[1,4,64,128]⟩,
  ⟨66,[1,12,66,130]⟩,
  ⟨72,[3,4,72,128]⟩,
  ⟨74,[3,12,69,129]⟩,
  ⟨80,[4,33,80,144]⟩,
  ⟨92,[4,59,88,144]⟩,
  ⟨96,[1,20,96,128]⟩,
  ⟨99,[1,62,92,130]⟩,
  ⟨112,[20,33,69,132]⟩,
  ⟨128,[8,32,64,128]⟩,
  ⟨129,[10,32,64,129]⟩,
  ⟨130,[8,33,66,130]⟩,
  ⟨131,[10,33,66,131]⟩,
  ⟨132,[8,48,64,132]⟩,
  ⟨142,[8,55,66,134]⟩,
  ⟨144,[12,32,80,144]⟩,
  ⟨148,[12,48,80,148]⟩,
  ⟨177,[31,32,79,142]⟩,
  ⟨192,[2,16,64,128]⟩,
  ⟨193,[2,48,64,129]⟩,
  ⟨196,[10,16,64,132]⟩,
  ⟨200,[2,20,72,128]⟩,
  ⟨203,[2,61,72,129]⟩,
  ⟨204,[10,20,66,132]⟩,
  ⟨224,[3,16,96,128]⟩,
  ⟨225,[3,48,80,129]⟩,
  ⟨244,[16,47,79,132]⟩
]

def semReady (p : FlagRec) : Bool := decide
  (p.x∈rank4 ∧ p.x∉flagsL ∧ 0<p.x ∧ p.x<256 ∧ p.rows.length=4 ∧
    ∀ y∈p.rows,0<y ∧ y<256) && p.rows.all (kernel8 p.x) &&
  (List.range 256).all (fun y => !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))

theorem semRecords_ready : semRecords.all semReady=true := by decide +kernel

theorem semRecords_keys : semRecords.map FlagRec.x=rank4.filter (fun x => decide (x∉flagsL)) := by decide +kernel

theorem sem_facts (p : FlagRec) (hp : p∈semRecords) :
    p.x∈rank4 ∧ p.x∉flagsL ∧ 0<p.x ∧ p.x<256 ∧ p.rows.length=4 ∧
      (∀ y∈p.rows,0<y ∧ y<256) ∧ spanL 8 p.rows=radical tau (vec 8 p.x) := by
  have hs := List.all_eq_true.1 semRecords_ready p hp
  have hparts : (p.x∈rank4 ∧ p.x∉flagsL ∧ 0<p.x ∧ p.x<256 ∧ p.rows.length=4 ∧
      ∀ y∈p.rows,0<y ∧ y<256) ∧ p.rows.all (kernel8 p.x)=true ∧
      (List.range 256).all (fun y => !kernel8 p.x y || decide (reduce (echelon 8 p.rows) y=0))=true := by
    simpa only [semReady,Bool.and_eq_true,decide_eq_true_eq,and_assoc] using hs
  rcases hparts with ⟨⟨hx,hn,hx0,hx256,hlen,hrow⟩,hker,hcov⟩
  refine ⟨hx,hn,hx0,hx256,hlen,hrow,le_antisymm ?_ ?_⟩
  · apply Submodule.span_le.2
    intro v hv
    obtain ⟨y,hy,rfl⟩ := hv
    exact kernel8_sound p.x y (List.all_eq_true.1 hker y hy)
  · intro v hv
    obtain ⟨y,hy,rfl⟩ := exists_vec 8 v
    have hk := MinimalLive.kernel8_complete p.x y hv
    have hc := List.all_eq_true.1 hcov y (List.mem_range.2 (by simpa using hy))
    have hr : reduce (echelon 8 p.rows) y=0 := by simpa [hk] using hc
    exact vec_mem_spanL_of_reduce_zero p.rows y hr

theorem sem_vanish_iff (p : FlagRec) (hp : p∈semRecords) (f : Fin 8 → F2) :
    (∀ w∈radical tau (vec 8 p.x),f ⬝ᵥ w=0) ↔ ∀ y∈p.rows,f ⬝ᵥ vec 8 y=0 := by
  rcases sem_facts p hp with ⟨_,_,_,_,_,_,hspan⟩
  rw [← hspan]
  exact vanish_spanL_iff f p.rows

theorem sem_live_eq {r : ℕ} (p : FlagRec) (hp : p∈semRecords) (f : Fin r → Fin 8 → F2) :
    listLive f p=subspaceLive f (radical tau (vec 8 p.x)) := by
  classical
  unfold listLive subspaceLive
  congr 1
  ext t
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,sem_vanish_iff p hp]
  push Not
  rfl

end Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.semRecords_ready
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.semRecords_keys
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.sem_facts
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.sem_vanish_iff
#print axioms Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.sem_live_eq
