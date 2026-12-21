import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualProfile14Entry
import sl3_F_2.radical_live_pairs19.Pairs
import sl3_F_2.flag_near5_exclusion18.Main

namespace Sl3Rank.Sl3.Sem12SevenEightCapacityFloors
open Matrix Finset Bits PC Sl3Rank.Sat SharedCounters
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def capacityRows : Fin 11 → List ℕ := ![[1,64],[5,10],[5,64],[5,65],[64,133],[1,4,64,128],[5,10,48,64],[10,32,64,129],[8,48,64,132],[2,48,64,129],[10,16,64,132]]

def capacityLower : Fin 11 → ℕ := ![8,10,8,10,8,13,14,12,12,12,12]

def capacitySpace (j : Fin 11) : Submodule F2 (Fin 8 → F2) := spanL 8 (capacityRows j)

/-- Direct actual geometry calibration using the inherited encoded kernel
and finite-span soundness primitives. No restriction-rank premise is used. -/
theorem actual_radical_span_of_kernel_checks (x : ℕ) (rows : List ℕ)
    (hrows : rows.all (kernel8 x)=true)
    (hcover : (List.range 256).all (fun y=>!kernel8 x y ||
      decide (reduce (echelon 8 rows) y=0))=true) :
    spanL 8 rows=radical tau (vec 8 x) := by
  apply le_antisymm
  · apply Submodule.span_le.2
    intro v hv
    obtain ⟨y,hy,rfl⟩:=hv
    exact kernel8_sound x y (List.all_eq_true.1 hrows y hy)
  · intro v hv
    obtain ⟨y,hy,rfl⟩:=exists_vec 8 v
    have hk:=MinimalLive.kernel8_complete x y hv
    have hc:=List.all_eq_true.1 hcover y (List.mem_range.2 (by simpa using hy))
    have hr : reduce (echelon 8 rows) y=0 := by simpa [hk] using hc
    exact vec_mem_spanL_of_reduce_zero rows y hr

theorem outer_live_lower_of_intrinsic {r lower : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (W : Submodule F2 (Fin 8 → F2)) (hR : lower≤tau.rrank W ⊤ ⊤) :
    lower≤subspaceLive D.a W ∧ lower≤subspaceLive D.c W := by
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  exact ⟨subspaceLive_ge tau_isSymm D.swap12 h12 W hR,
    subspaceLive_ge tau_isSymm D.swap23 h23 W hR⟩

/-- The selected SEM floor13 is a full-completion consequence of middle live12,
not an intrinsic restriction rank claim. -/
theorem selected_sem_outer_lives_ge_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) :
    13≤subspaceLive D.a (radical tau (vec 8 64)) ∧
    13≤subspaceLive D.c (radical tau (vec 8 64)) := by
  have hp:=radical_live_all_pairs_strict (ρ:=12) (d:=4) tau_isSymm D hD (vec 8 64)
    (radical tau (vec 8 64)) le_rfl (self_mem_radical tau_isSymm tau_alt _)
    (rrank_radical_ge_12 64 (by decide +kernel))
    (rank_contract_ge_four _ (vec_ne_zero (by decide) (by decide))) (by omega)
  constructor
  · rcases hp.1 with ha | hb
    · exact ha
    · omega
  · rcases hp.2.2 with hb | hc
    · omega
    · exact hc

theorem all11_capacity_cut_outer_lives {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) :
    ∀ j : Fin 11,
      capacityLower j≤subspaceLive D.a (capacitySpace j) ∧
      capacityLower j≤subspaceLive D.c (capacitySpace j) := by
  intro j
  fin_cases j
  · change 8≤subspaceLive D.a (spanL 8 [1,64]) ∧ 8≤subspaceLive D.c (spanL 8 [1,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨1,64,65,8,5394⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [5,10]) ∧ 10≤subspaceLive D.c (spanL 8 [5,10])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨5,10,15,10,3552⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [5,64]) ∧ 8≤subspaceLive D.c (spanL 8 [5,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨5,64,69,8,5466⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [5,65]) ∧ 10≤subspaceLive D.c (spanL 8 [5,65])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨5,65,68,10,21194⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [64,133]) ∧ 8≤subspaceLive D.c (spanL 8 [64,133])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨64,133,197,8,19739⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 13≤subspaceLive D.a (spanL 8 [1,4,64,128]) ∧ 13≤subspaceLive D.c (spanL 8 [1,4,64,128])
    have hg : spanL 8 [1,4,64,128]=radical tau (vec 8 64) :=
      actual_radical_span_of_kernel_checks 64 [1,4,64,128] (by decide +kernel) (by decide +kernel)
    rw [hg]
    exact selected_sem_outer_lives_ge_thirteen hr D hD hl
  · change 14≤subspaceLive D.a (spanL 8 [5,10,48,64]) ∧ 14≤subspaceLive D.c (spanL 8 [5,10,48,64])
    have hg : spanL 8 [5,10,48,64]=radical tau (vec 8 69) :=
      actual_radical_span_of_kernel_checks 69 [5,10,48,64] (by decide +kernel) (by decide +kernel)
    rw [hg]
    have hh:=FlagNoFive.all_radical_lives_ge_fourteen hr D hD 69 (by decide +kernel)
    exact ⟨hh.1,hh.2.2⟩
  · change 12≤subspaceLive D.a (spanL 8 [10,32,64,129]) ∧ 12≤subspaceLive D.c (spanL 8 [10,32,64,129])
    have hg : spanL 8 [10,32,64,129]=radical tau (vec 8 129) :=
      actual_radical_span_of_kernel_checks 129 [10,32,64,129] (by decide +kernel) (by decide +kernel)
    rw [hg]
    exact outer_live_lower_of_intrinsic D hD _ (rrank_radical_ge_12 129 (by decide +kernel))
  · change 12≤subspaceLive D.a (spanL 8 [8,48,64,132]) ∧ 12≤subspaceLive D.c (spanL 8 [8,48,64,132])
    have hg : spanL 8 [8,48,64,132]=radical tau (vec 8 132) :=
      actual_radical_span_of_kernel_checks 132 [8,48,64,132] (by decide +kernel) (by decide +kernel)
    rw [hg]
    exact outer_live_lower_of_intrinsic D hD _ (rrank_radical_ge_12 132 (by decide +kernel))
  · change 12≤subspaceLive D.a (spanL 8 [2,48,64,129]) ∧ 12≤subspaceLive D.c (spanL 8 [2,48,64,129])
    have hg : spanL 8 [2,48,64,129]=radical tau (vec 8 193) :=
      actual_radical_span_of_kernel_checks 193 [2,48,64,129] (by decide +kernel) (by decide +kernel)
    rw [hg]
    exact outer_live_lower_of_intrinsic D hD _ (rrank_radical_ge_12 193 (by decide +kernel))
  · change 12≤subspaceLive D.a (spanL 8 [10,16,64,132]) ∧ 12≤subspaceLive D.c (spanL 8 [10,16,64,132])
    have hg : spanL 8 [10,16,64,132]=radical tau (vec 8 196) :=
      actual_radical_span_of_kernel_checks 196 [10,16,64,132] (by decide +kernel) (by decide +kernel)
    rw [hg]
    exact outer_live_lower_of_intrinsic D hD _ (rrank_radical_ge_12 196 (by decide +kernel))

end Sl3Rank.Sl3.Sem12SevenEightCapacityFloors
#print axioms Sl3Rank.Sl3.Sem12SevenEightCapacityFloors.outer_live_lower_of_intrinsic
#print axioms Sl3Rank.Sl3.Sem12SevenEightCapacityFloors.selected_sem_outer_lives_ge_thirteen
#print axioms Sl3Rank.Sl3.Sem12SevenEightCapacityFloors.all11_capacity_cut_outer_lives
#print axioms Sl3Rank.Sl3.Sem12SevenEightCapacityFloors.actual_radical_span_of_kernel_checks
