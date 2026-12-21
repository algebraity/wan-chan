import sl3_F_2.flag_near5_tight_four_obstruction18.PairedCounts

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC Finite.Leaves
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem canonical_paired_floors (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    PairedFloors (cubeDecomp D hD ha hb hc).a ∧ PairedFloors (cubeDecomp D hD ha hb hc).c := by
  classical
  have hk := tight_four_block D hD 1 (by decide +kernel) hb
  have hsa := shared_five_block D hD 1 (by decide +kernel) ha hc
  constructor
  · apply family_paired_floors D hD ha hb hc D.a
    · intro t ht
      exact (mem_filter.1 ht).2
    · intro t ht w hw
      exact (mem_filter.1 (show t∈zeroSlots D.a (radical tau (vec 8 1)) by rwa [hk.1])).2 w hw
    · intro t ht
      exact (remaining_facts D hD 1 (by decide +kernel) ha hb hc t ht).1
    · intro s hs t ht
      exact (quotient_common_on_I D hD ha hc s t hs ht).1
    · exact paired_floor D hD
  · apply family_paired_floors D hD ha hb hc D.c
    · intro t ht
      have ht' : t∈activeSlots D.c (vec 8 1) := by rw [hsa.2.1,← hsa.1];exact ht
      exact (mem_filter.1 ht').2
    · intro t ht w hw
      exact (mem_filter.1 (show t∈zeroSlots D.c (radical tau (vec 8 1)) by rwa [hk.2.1])).2 w hw
    · intro t ht
      exact (remaining_facts D hD 1 (by decide +kernel) ha hb hc t ht).2.2.1
    · intro s hs t ht
      exact (quotient_common_on_I D hD ha hc s t hs ht).2
    · let E := D.swap12.swap23.swap12
      have hE : E.eval=tau := by
        simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
      exact paired_floor E hE

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.canonical_paired_floors
