import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualCapacityFloors

namespace Sl3Rank.Sl3.Sem12SevenEightLineCapacityFloors
open Matrix Finset Bits PC Sl3Rank.Sat SharedCounters Sem12SevenEightCapacityFloors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def lineCapacitySourceId : Fin 30 → ℕ := ![0,1,7,31,127,137,157,383,407,505,523,531,655,779,885,899,1019,1499,1851,2411,3627,4107,10767,10770,10772,10778,10780,10782,10793,10796]
def lineCapacityRows : Fin 30 → List ℕ := ![[1,2],[1,4],[1,16],[1,64],[2,4],[2,24],[2,64],[4,16],[4,64],[5,10],[5,48],[5,64],[6,64],[7,64],[8,34],[8,64],[9,64],[13,64],[16,64],[21,64],[32,64],[37,64],[1,2,32,64],[4,8,16,64],[2,8,69,129],[16,32,69,132],[1,4,64,128],[5,10,48,64],[10,32,64,129],[8,48,64,132]]
def lineCapacityLower : Fin 30 → ℕ := ![8,8,8,8,8,10,8,8,8,10,10,8,10,10,10,8,10,10,8,10,8,10,14,14,14,14,13,14,12,12]
def lineCapacitySpace (j : Fin 30) : Submodule F2 (Fin 8 → F2) := spanL 8 (lineCapacityRows j)

theorem all30_line_capacity_cut_outer_lives {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12) :
    ∀ j : Fin 30,
      lineCapacityLower j≤subspaceLive D.a (lineCapacitySpace j) ∧
      lineCapacityLower j≤subspaceLive D.c (lineCapacitySpace j) := by
  intro j
  fin_cases j
  · change 8≤subspaceLive D.a (spanL 8 [1,2]) ∧ 8≤subspaceLive D.c (spanL 8 [1,2])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨1,2,3,8,0⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [1,4]) ∧ 8≤subspaceLive D.c (spanL 8 [1,4])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨1,4,5,8,4739⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [1,16]) ∧ 8≤subspaceLive D.c (spanL 8 [1,16])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨1,16,17,8,1825⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [1,64]) ∧ 8≤subspaceLive D.c (spanL 8 [1,64])
    exact all11_capacity_cut_outer_lives hr D hD hl 0
  · change 8≤subspaceLive D.a (spanL 8 [2,4]) ∧ 8≤subspaceLive D.c (spanL 8 [2,4])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨2,4,6,8,1745⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [2,24]) ∧ 10≤subspaceLive D.c (spanL 8 [2,24])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨2,24,26,10,1072⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [2,64]) ∧ 8≤subspaceLive D.c (spanL 8 [2,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨2,64,66,8,5106⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [4,16]) ∧ 8≤subspaceLive D.c (spanL 8 [4,16])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨4,16,20,8,56⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [4,64]) ∧ 8≤subspaceLive D.c (spanL 8 [4,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨4,64,68,8,5446⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [5,10]) ∧ 10≤subspaceLive D.c (spanL 8 [5,10])
    exact all11_capacity_cut_outer_lives hr D hD hl 1
  · change 10≤subspaceLive D.a (spanL 8 [5,48]) ∧ 10≤subspaceLive D.c (spanL 8 [5,48])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨5,48,53,10,3556⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [5,64]) ∧ 8≤subspaceLive D.c (spanL 8 [5,64])
    exact all11_capacity_cut_outer_lives hr D hD hl 2
  · change 10≤subspaceLive D.a (spanL 8 [6,64]) ∧ 10≤subspaceLive D.c (spanL 8 [6,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨6,64,70,10,16890⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [7,64]) ∧ 10≤subspaceLive D.c (spanL 8 [7,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨7,64,71,10,16870⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [8,34]) ∧ 10≤subspaceLive D.c (spanL 8 [8,34])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨8,34,42,10,1032⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [8,64]) ∧ 8≤subspaceLive D.c (spanL 8 [8,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨8,64,72,8,5066⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [9,64]) ∧ 10≤subspaceLive D.c (spanL 8 [9,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨9,64,73,10,16891⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [13,64]) ∧ 10≤subspaceLive D.c (spanL 8 [13,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨13,64,77,10,16818⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [16,64]) ∧ 8≤subspaceLive D.c (spanL 8 [16,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨16,64,80,8,5190⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [21,64]) ∧ 10≤subspaceLive D.c (spanL 8 [21,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨21,64,85,10,16946⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 8≤subspaceLive D.a (spanL 8 [32,64]) ∧ 8≤subspaceLive D.c (spanL 8 [32,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨32,64,96,8,5162⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 10≤subspaceLive D.a (spanL 8 [37,64]) ∧ 10≤subspaceLive D.c (spanL 8 [37,64])
    apply outer_live_lower_of_intrinsic D hD
    rw [spanL_pair_eq_plane]
    exact (⟨37,64,101,10,16914⟩ : PencilRec).plane_bound (by decide +kernel)
  · change 14≤subspaceLive D.a (spanL 8 [1,2,32,64]) ∧ 14≤subspaceLive D.c (spanL 8 [1,2,32,64])
    have hg : spanL 8 [1,2,32,64]=radical tau (vec 8 1) :=
      actual_radical_span_of_kernel_checks 1 [1,2,32,64] (by decide +kernel) (by decide +kernel)
    rw [hg]
    have hh:=FlagNoFive.all_radical_lives_ge_fourteen hr D hD 1 (by decide +kernel)
    exact ⟨hh.1,hh.2.2⟩
  · change 14≤subspaceLive D.a (spanL 8 [4,8,16,64]) ∧ 14≤subspaceLive D.c (spanL 8 [4,8,16,64])
    have hg : spanL 8 [4,8,16,64]=radical tau (vec 8 4) :=
      actual_radical_span_of_kernel_checks 4 [4,8,16,64] (by decide +kernel) (by decide +kernel)
    rw [hg]
    have hh:=FlagNoFive.all_radical_lives_ge_fourteen hr D hD 4 (by decide +kernel)
    exact ⟨hh.1,hh.2.2⟩
  · change 14≤subspaceLive D.a (spanL 8 [2,8,69,129]) ∧ 14≤subspaceLive D.c (spanL 8 [2,8,69,129])
    have hg : spanL 8 [2,8,69,129]=radical tau (vec 8 10) :=
      actual_radical_span_of_kernel_checks 10 [2,8,69,129] (by decide +kernel) (by decide +kernel)
    rw [hg]
    have hh:=FlagNoFive.all_radical_lives_ge_fourteen hr D hD 10 (by decide +kernel)
    exact ⟨hh.1,hh.2.2⟩
  · change 14≤subspaceLive D.a (spanL 8 [16,32,69,132]) ∧ 14≤subspaceLive D.c (spanL 8 [16,32,69,132])
    have hg : spanL 8 [16,32,69,132]=radical tau (vec 8 48) :=
      actual_radical_span_of_kernel_checks 48 [16,32,69,132] (by decide +kernel) (by decide +kernel)
    rw [hg]
    have hh:=FlagNoFive.all_radical_lives_ge_fourteen hr D hD 48 (by decide +kernel)
    exact ⟨hh.1,hh.2.2⟩
  · change 13≤subspaceLive D.a (spanL 8 [1,4,64,128]) ∧ 13≤subspaceLive D.c (spanL 8 [1,4,64,128])
    exact all11_capacity_cut_outer_lives hr D hD hl 5
  · change 14≤subspaceLive D.a (spanL 8 [5,10,48,64]) ∧ 14≤subspaceLive D.c (spanL 8 [5,10,48,64])
    exact all11_capacity_cut_outer_lives hr D hD hl 6
  · change 12≤subspaceLive D.a (spanL 8 [10,32,64,129]) ∧ 12≤subspaceLive D.c (spanL 8 [10,32,64,129])
    exact all11_capacity_cut_outer_lives hr D hD hl 7
  · change 12≤subspaceLive D.a (spanL 8 [8,48,64,132]) ∧ 12≤subspaceLive D.c (spanL 8 [8,48,64,132])
    exact all11_capacity_cut_outer_lives hr D hD hl 8

end Sl3Rank.Sl3.Sem12SevenEightLineCapacityFloors
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineCapacityFloors.all30_line_capacity_cut_outer_lives
