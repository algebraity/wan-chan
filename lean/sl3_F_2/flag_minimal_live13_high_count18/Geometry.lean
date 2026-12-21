import sl3_F_2.flag_minimal_live13_high_count18.Counting
import sl3_F_2.centralizer_tight_clusters18.Kernel
import sl3_F_2.flag_near5_live_profile18.Main

namespace Sl3Rank.Sl3.FlagHighCount
open Matrix Bits PC Sat.SharedCounters
set_option maxHeartbeats 1200000
set_option maxRecDepth 100000

structure Rec where
  x : ℕ
  pencils : Fin 4 → PencilRec

def Rec.ready (p : Rec) : Bool := decide
  (p.x∈flagsL ∧
   (∀ i : Fin 4,(p.pencils i).bound=10 ∧ (p.pencils i).geometryOK=true ∧
     kernel8 p.x (p.pencils i).x=true ∧ kernel8 p.x (p.pencils i).y=true) ∧
   ∀ v : Fin 256,vec 8 v.val ⬝ᵥ vec 8 p.x=1 → ∃ i : Fin 4,
     vec 8 v.val ⬝ᵥ vec 8 (p.pencils i).x=0 ∧ vec 8 v.val ⬝ᵥ vec 8 (p.pencils i).y=0)

theorem Rec.facts (p : Rec) (hp : p.ready=true) :
    p.x∈flagsL ∧
    (∀ i : Fin 4,(p.pencils i).bound=10 ∧ (p.pencils i).geometryOK=true ∧
      kernel8 p.x (p.pencils i).x=true ∧ kernel8 p.x (p.pencils i).y=true) ∧
    ∀ v : Fin 256,vec 8 v.val ⬝ᵥ vec 8 p.x=1 → ∃ i : Fin 4,
      vec 8 v.val ⬝ᵥ vec 8 (p.pencils i).x=0 ∧ vec 8 v.val ⬝ᵥ vec 8 (p.pencils i).y=0 :=
  of_decide_eq_true hp

theorem Rec.first_point_le_twelve {r : ℕ} (p : Rec) (hp : p.ready=true)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hL : subspaceLive D.a (radical tau (vec 8 p.x))=13) : D.wt1 (vec 8 p.x)≤12 := by
  obtain ⟨hx,hplanes,hcover⟩ := p.facts hp
  let P := fun i : Fin 4 => plane (vec 8 (p.pencils i).x) (vec 8 (p.pencils i).y)
  have hP (i : Fin 4) : P i≤radical tau (vec 8 p.x) :=
    plane_le_radical_of_kernel8 _ _ _ (hplanes i).2.2.1 (hplanes i).2.2.2
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hcap (i : Fin 4) : 10≤subspaceLive D.a (P i) := by
    have hh := (p.pencils i).plane_bound (hplanes i).2.1
    rw [(hplanes i).1] at hh
    exact subspaceLive_ge tau_isSymm D.swap12 h12 (P i) hh
  apply point_weight_le_twelve_of_four_pencils D.a (vec 8 p.x) (radical tau (vec 8 p.x))
    (self_mem_radical tau_isSymm tau_alt _) P hP hL hcap
  intro t ht
  obtain ⟨v,hv,heq⟩ := exists_vec 8 (D.a t)
  obtain ⟨i,hi⟩ := hcover ⟨v,hv⟩ (by rwa [heq])
  exact ⟨i,by rw [← heq];exact vanish_plane hi.1 hi.2⟩

end Sl3Rank.Sl3.FlagHighCount
#print axioms Sl3Rank.Sl3.FlagHighCount.Rec.first_point_le_twelve
