import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainCheck00
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainCheck01
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainCheck02
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainCheck03
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainCheck04
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainCheck05
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.StatsCheck00
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.StatsCheck01
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.StatsCheck02
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.StatsCheck03
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.StatsCheck04
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
theorem all_domains_goodCode (i : Fin 192) : (domains i).goodCode := by
 by_cases h0 : i.val < 32
 · exact domain_good_00 i (by omega) h0
 by_cases h1 : i.val < 64
 · exact domain_good_01 i (by omega) h1
 by_cases h2 : i.val < 96
 · exact domain_good_02 i (by omega) h2
 by_cases h3 : i.val < 128
 · exact domain_good_03 i (by omega) h3
 by_cases h4 : i.val < 160
 · exact domain_good_04 i (by omega) h4
 exact domain_good_05 i (by omega) i.isLt
theorem all_stats_good (i : Fin 146) : statsGood i := by
 by_cases h0 : i.val < 32
 · exact stats_good_00 i (by omega) h0
 by_cases h1 : i.val < 64
 · exact stats_good_01 i (by omega) h1
 by_cases h2 : i.val < 96
 · exact stats_good_02 i (by omega) h2
 by_cases h3 : i.val < 128
 · exact stats_good_03 i (by omega) h3
 exact stats_good_04 i (by omega) i.isLt
theorem all_domains_good (i : Fin 192) : (domains i).good := (domains i).good_of_goodCode (all_domains_goodCode i)
theorem point_capacity_cached (ix : Fin 13 → Fin 146) (q : Fin 7) :
 basisCapacity7 (fun t => bases (ix t)) (vec 7 (quotientPointMasks q))=
 boolSlotCount (fun t => pointStat (ix t) q) := by
 apply point_capacity_eq_cached bases ix (vec 7 (quotientPointMasks q)) (fun d => pointStat d q)
 intro d
 rw [← pointDomainCode_eq]
 exact (all_stats_good d).1 q
theorem live_capacity_cached (ix : Fin 13 → Fin 146) :
 basisLiveCapacity7 (fun t => bases (ix t)) (ofRows 7 liveRows)=
 boolSlotCount (fun t => liveStat (ix t)) := by
 apply live_capacity_eq_cached bases ix (ofRows 7 liveRows) liveStat
 intro d
 rw [← projectionDomainCode_eq]
 exact (all_stats_good d).2
end Sl3Rank.BinaryMinor.Rep26
