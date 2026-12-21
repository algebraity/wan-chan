#!/usr/bin/env python3
"""Assemble verified full-domain and cached-statistic interpretation lemmas."""
from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
ns='Sl3Rank.BinaryMinor.FinalModes';N=2226
imports=['Geometry']+[f'DomainCheck{k:02}'for k in range(70)]+[f'BaseEquation{c}_{k}'for c in range(2)for k in range(8)]+[f'ModeEquation{k:02}'for k in range(28)]
s=''.join('import sl3_F_2.flag_middle_ten_final_mode_reduction18.'+p+'\n'for p in imports)
s+='namespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 4000000\nset_option maxRecDepth 100000\n'
s+=f'theorem all_domain_checks (d : Fin {N}) : (domains d).goodCode ∧ statsGood d := by\n'
for k in range(69):
 s+=f' by_cases h{k} : d.val<{32*(k+1)}\n · exact domain_check_{k:02} d (by omega) h{k}\n'
s+=' exact domain_check_69 d (by omega) d.isLt\n'
s+='''theorem all_domains_good (d : Fin 2226) : (domains d).good :=
 LinearDomain7.good_of_goodCode _ (all_domain_checks d).1
theorem all_stats_good (d : Fin 2226) : statsGood d := (all_domain_checks d).2

theorem all_base_equations (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13) :
 ((baseDomain c m side t).equations.all
 (fun z => decide (z∈(rawBase c m side t).map (fun w => w/2))))=true := by
 fin_cases c
'''
for c in range(2):
 s+=' ·\n'
 for k in range(7):
  s+=f'   by_cases h{k} : m.val<{8*(k+1)}\n   · exact base_equations_{c}_{k} m (by omega) h{k} side t\n'
 s+=f'   exact base_equations_{c}_7 m (by omega) m.isLt side t\n'
s+='''theorem all_mode_equations (i : Fin 28) (a b c : Fin 7) (t : Fin 13) :
 ((modeDomain i a b c t).equations.all
 (fun z => decide (z∈(rawMode i a b c t).map (fun w => w/2))))=true := by
 fin_cases i
'''
for k in range(28):s+=f' · exact mode_equations_{k:02} a b c t\n'
s+='''theorem base_member (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13)
 (v : Fin 7 → F2) (hv : ∀ z∈rawBase c m side t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (baseBasis c m side t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_base_equations c m side t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_base_bounded c m side t w hw)]
 exact hv w hw

theorem mode_member (i : Fin 28) (a b c : Fin 7) (t : Fin 13)
 (v : Fin 7 → F2) (hv : ∀ z∈rawMode i a b c t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (modeBasis i a b c t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_mode_equations i a b c t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_mode_bounded i a b c t w hw)]
 exact hv w hw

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
end '''+ns+'\n'
for th in ['all_domains_good','base_member','mode_member','point_capacity_cached','activity_capacity_cached']:
 s+='#print axioms '+ns+'.'+th+'\n'
body=s[s.index('theorem all_domain_checks'):s.index('end '+ns)]
start=body.index('theorem all_base_equations');end=body.index('theorem point_stat_sound')
checks=body[:start]+body[end:]
raw=body[start:end]
header='namespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 4000000\nset_option maxRecDepth 100000\n'
cs=''.join('import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainCheck'+f'{i:02}'+'\n'for i in range(70))+header+checks+'end '+ns+'\n'
cs+=''.join('#print axioms '+ns+'.'+th+'\n'for th in ['all_domains_good','point_capacity_cached','activity_capacity_cached'])
(out/'DomainChecks.lean').write_text(cs)
rs='import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainChecks\n'+''.join('import sl3_F_2.flag_middle_ten_final_mode_reduction18.'+p+'\n'for p in imports if not p.startswith('DomainCheck'))+header+raw+'end '+ns+'\n'
rs+=''.join('#print axioms '+ns+'.'+th+'\n'for th in ['base_member','mode_member'])
(out/'DomainBasics.lean').write_text(rs)
