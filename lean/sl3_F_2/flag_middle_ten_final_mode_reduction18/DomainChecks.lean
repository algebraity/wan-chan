import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck00
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck01
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck02
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck03
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck04
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck05
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck06
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck07
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck08
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck09
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck10
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck11
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck12
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck13
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck14
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck15
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck16
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck17
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck18
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck19
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck20
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck21
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck22
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck23
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck24
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck25
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck26
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck27
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck28
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck29
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck30
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck31
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck32
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck33
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck34
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck35
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck36
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck37
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck38
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck39
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck40
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck41
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck42
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck43
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck44
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck45
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck46
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck47
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck48
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck49
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck50
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck51
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck52
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck53
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck54
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck55
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck56
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck57
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck58
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck59
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck60
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck61
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck62
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck63
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck64
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck65
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck66
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck67
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck68
import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck69
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000
theorem all_domain_checks (d : Fin 2226) : (domains d).goodCode ∧ statsGood d := by
 by_cases h0 : d.val<32
 · exact domain_check_00 d (by omega) h0
 by_cases h1 : d.val<64
 · exact domain_check_01 d (by omega) h1
 by_cases h2 : d.val<96
 · exact domain_check_02 d (by omega) h2
 by_cases h3 : d.val<128
 · exact domain_check_03 d (by omega) h3
 by_cases h4 : d.val<160
 · exact domain_check_04 d (by omega) h4
 by_cases h5 : d.val<192
 · exact domain_check_05 d (by omega) h5
 by_cases h6 : d.val<224
 · exact domain_check_06 d (by omega) h6
 by_cases h7 : d.val<256
 · exact domain_check_07 d (by omega) h7
 by_cases h8 : d.val<288
 · exact domain_check_08 d (by omega) h8
 by_cases h9 : d.val<320
 · exact domain_check_09 d (by omega) h9
 by_cases h10 : d.val<352
 · exact domain_check_10 d (by omega) h10
 by_cases h11 : d.val<384
 · exact domain_check_11 d (by omega) h11
 by_cases h12 : d.val<416
 · exact domain_check_12 d (by omega) h12
 by_cases h13 : d.val<448
 · exact domain_check_13 d (by omega) h13
 by_cases h14 : d.val<480
 · exact domain_check_14 d (by omega) h14
 by_cases h15 : d.val<512
 · exact domain_check_15 d (by omega) h15
 by_cases h16 : d.val<544
 · exact domain_check_16 d (by omega) h16
 by_cases h17 : d.val<576
 · exact domain_check_17 d (by omega) h17
 by_cases h18 : d.val<608
 · exact domain_check_18 d (by omega) h18
 by_cases h19 : d.val<640
 · exact domain_check_19 d (by omega) h19
 by_cases h20 : d.val<672
 · exact domain_check_20 d (by omega) h20
 by_cases h21 : d.val<704
 · exact domain_check_21 d (by omega) h21
 by_cases h22 : d.val<736
 · exact domain_check_22 d (by omega) h22
 by_cases h23 : d.val<768
 · exact domain_check_23 d (by omega) h23
 by_cases h24 : d.val<800
 · exact domain_check_24 d (by omega) h24
 by_cases h25 : d.val<832
 · exact domain_check_25 d (by omega) h25
 by_cases h26 : d.val<864
 · exact domain_check_26 d (by omega) h26
 by_cases h27 : d.val<896
 · exact domain_check_27 d (by omega) h27
 by_cases h28 : d.val<928
 · exact domain_check_28 d (by omega) h28
 by_cases h29 : d.val<960
 · exact domain_check_29 d (by omega) h29
 by_cases h30 : d.val<992
 · exact domain_check_30 d (by omega) h30
 by_cases h31 : d.val<1024
 · exact domain_check_31 d (by omega) h31
 by_cases h32 : d.val<1056
 · exact domain_check_32 d (by omega) h32
 by_cases h33 : d.val<1088
 · exact domain_check_33 d (by omega) h33
 by_cases h34 : d.val<1120
 · exact domain_check_34 d (by omega) h34
 by_cases h35 : d.val<1152
 · exact domain_check_35 d (by omega) h35
 by_cases h36 : d.val<1184
 · exact domain_check_36 d (by omega) h36
 by_cases h37 : d.val<1216
 · exact domain_check_37 d (by omega) h37
 by_cases h38 : d.val<1248
 · exact domain_check_38 d (by omega) h38
 by_cases h39 : d.val<1280
 · exact domain_check_39 d (by omega) h39
 by_cases h40 : d.val<1312
 · exact domain_check_40 d (by omega) h40
 by_cases h41 : d.val<1344
 · exact domain_check_41 d (by omega) h41
 by_cases h42 : d.val<1376
 · exact domain_check_42 d (by omega) h42
 by_cases h43 : d.val<1408
 · exact domain_check_43 d (by omega) h43
 by_cases h44 : d.val<1440
 · exact domain_check_44 d (by omega) h44
 by_cases h45 : d.val<1472
 · exact domain_check_45 d (by omega) h45
 by_cases h46 : d.val<1504
 · exact domain_check_46 d (by omega) h46
 by_cases h47 : d.val<1536
 · exact domain_check_47 d (by omega) h47
 by_cases h48 : d.val<1568
 · exact domain_check_48 d (by omega) h48
 by_cases h49 : d.val<1600
 · exact domain_check_49 d (by omega) h49
 by_cases h50 : d.val<1632
 · exact domain_check_50 d (by omega) h50
 by_cases h51 : d.val<1664
 · exact domain_check_51 d (by omega) h51
 by_cases h52 : d.val<1696
 · exact domain_check_52 d (by omega) h52
 by_cases h53 : d.val<1728
 · exact domain_check_53 d (by omega) h53
 by_cases h54 : d.val<1760
 · exact domain_check_54 d (by omega) h54
 by_cases h55 : d.val<1792
 · exact domain_check_55 d (by omega) h55
 by_cases h56 : d.val<1824
 · exact domain_check_56 d (by omega) h56
 by_cases h57 : d.val<1856
 · exact domain_check_57 d (by omega) h57
 by_cases h58 : d.val<1888
 · exact domain_check_58 d (by omega) h58
 by_cases h59 : d.val<1920
 · exact domain_check_59 d (by omega) h59
 by_cases h60 : d.val<1952
 · exact domain_check_60 d (by omega) h60
 by_cases h61 : d.val<1984
 · exact domain_check_61 d (by omega) h61
 by_cases h62 : d.val<2016
 · exact domain_check_62 d (by omega) h62
 by_cases h63 : d.val<2048
 · exact domain_check_63 d (by omega) h63
 by_cases h64 : d.val<2080
 · exact domain_check_64 d (by omega) h64
 by_cases h65 : d.val<2112
 · exact domain_check_65 d (by omega) h65
 by_cases h66 : d.val<2144
 · exact domain_check_66 d (by omega) h66
 by_cases h67 : d.val<2176
 · exact domain_check_67 d (by omega) h67
 by_cases h68 : d.val<2208
 · exact domain_check_68 d (by omega) h68
 exact domain_check_69 d (by omega) d.isLt
theorem all_domains_good (d : Fin 2226) : (domains d).good :=
 LinearDomain7.good_of_goodCode _ (all_domain_checks d).1
theorem all_stats_good (d : Fin 2226) : statsGood d := (all_domain_checks d).2

theorem point_stat_sound (d : Fin 2226) (q : Fin 7) :
 (domains d).basisMasks.any (fun b => decide (vec 7 b ⬝ᵥ vec 7 (pointMasks q)=1))=pointStats d q := by
 rw [← pointDomainCode_eq]
 exact (all_stats_good d).1 q
theorem live_stat_sound (d : Fin 2226) :
 (domains d).basisMasks.any (fun b => decide (ofRows 7 liveRows*ᵥ vec 7 b≠0))=liveStats d := by
 rw [← projectionDomainCode_eq]
 exact (all_stats_good d).2.1
theorem activity_stat_sound (d : Fin 2226) (f : Fin 3) :
 (domains d).basisMasks.any (fun b => decide (ofRows 7 (activityRows f)*ᵥ vec 7 b≠0))=activityStats d f := by
 rw [← projectionDomainCode_eq]
 exact (all_stats_good d).2.2 f

theorem point_capacity_cached (ix : Fin 13 → Fin 2226) (q : Fin 7) :
 basisCapacity7 (fun t => (domains (ix t)).basisMasks) (vec 7 (pointMasks q))=
 boolSlotCount (fun t => pointStats (ix t) q) :=
 point_capacity_eq_cached (fun d => (domains d).basisMasks) ix _ _ (fun d => point_stat_sound d q)
theorem live_capacity_cached (ix : Fin 13 → Fin 2226) :
 basisLiveCapacity7 (fun t => (domains (ix t)).basisMasks) (ofRows 7 liveRows)=
 boolSlotCount (fun t => liveStats (ix t)) :=
 live_capacity_eq_cached (fun d => (domains d).basisMasks) ix _ _ live_stat_sound
theorem activity_capacity_cached (ix : Fin 13 → Fin 2226) (f : Fin 3) (X : Fin 13 → Bool) :
 basisActiveLiveCapacity (fun t => (domains (ix t)).basisMasks) (ofRows 7 (activityRows f)) X=
 boolSlotCount (fun t => X t && activityStats (ix t) f) :=
 active_capacity_eq_cached (fun d => (domains d).basisMasks) ix _ _ X (fun d => activity_stat_sound d f)
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.all_domains_good
#print axioms Sl3Rank.BinaryMinor.FinalModes.point_capacity_cached
#print axioms Sl3Rank.BinaryMinor.FinalModes.activity_capacity_cached
