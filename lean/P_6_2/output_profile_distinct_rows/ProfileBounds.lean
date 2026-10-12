import P_6_2.output_profile_row_sorting.Sorting
import P_6_2.output_profile_distinct_rows.Finite

namespace TanukiP62.DistinctOutputProfile
open OutputProfile
noncomputable section
set_option maxHeartbeats 0

/-- In every standalone model, the complete subset clause family forces
its actual parity-flag support to meet the certificate lower bound. -/
theorem profile_support_bound (x : Rows) (st : States) (hp : Packet x st) (a : Fin 255) :
    (OutputQuotientSupport.bound a).lower ≤ (OutputProfileSorting.active x st a).card := by
  obtain ⟨hd,hc⟩ := (packet_exact x st).mp hp
  have hl := (OutputQuotientSupport.actual_record_scope a).2.2.2
  by_contra hn
  let active := OutputProfileSorting.active x st a
  have hz : 14-(OutputQuotientSupport.bound a).lower ≤ (Finset.univ \ active).card := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,Fintype.card_fin]
    change ¬(OutputQuotientSupport.bound a).lower ≤ active.card at hn
    omega
  obtain ⟨positions,hs,hcard⟩ := Finset.exists_subset_card_eq hz
  obtain ⟨s,hmem,htrue⟩ := hc a positions hcard
  have hzero := (Finset.mem_sdiff.mp (hs hmem)).2
  apply hzero
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,htrue⟩

theorem saved_profile_support_bound (x : Rows) (st : States) (hp : Packet x st) (a : Fin 255) :
    savedLower a ≤ (OutputProfileSorting.active x st a).card := by
  rw [lower_table_binding]
  exact profile_support_bound x st hp a

#print axioms profile_support_bound
#print axioms saved_profile_support_bound
end
end TanukiP62.DistinctOutputProfile
