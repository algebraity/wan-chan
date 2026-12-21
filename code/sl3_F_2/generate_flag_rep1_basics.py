from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep1_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
D=out;ns='Sl3Rank.BinaryMinor.Rep1';pre='sl3_F_2.flag_middle_ten_rep1_mode_reduction18.'
header='namespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack\nset_option maxHeartbeats 4000000\nset_option maxRecDepth 100000\n'
s=''.join('import '+pre+f'DomainCheck{i:02}\n'for i in range(8))+''.join('import '+pre+f'StatsCheck{i:02}\n'for i in range(5))+header
for name,N,size,k,fn in [('all_domains_goodCode',242,32,8,'domain_good'),('all_stats_good',153,32,5,'stats_good')]:
 typ='(domains i).goodCode'if N==242 else'statsGood i';s+=f'theorem {name} (i : Fin {N}) : {typ} := by\n'
 for j in range(k-1):s+=f' by_cases h{j} : i.val < {size*(j+1)}\n · exact {fn}_{j:02} i (by omega) h{j}\n'
 s+=f' exact {fn}_{k-1:02} i (by omega) i.isLt\n'
s+='theorem all_domains_good (i : Fin 242) : (domains i).good := (domains i).good_of_goodCode (all_domains_goodCode i)\n'
s+='''theorem point_capacity_cached (ix : Fin 13 → Fin 153) (q : Fin 7) :
 basisCapacity7 (fun t => bases (ix t)) (vec 7 (quotientPointMasks q))=
 boolSlotCount (fun t => pointStat (ix t) q) := by
 apply point_capacity_eq_cached bases ix (vec 7 (quotientPointMasks q)) (fun d => pointStat d q)
 intro d
 rw [← pointDomainCode_eq]
 exact (all_stats_good d).1 q
theorem live_capacity_cached (ix : Fin 13 → Fin 153) :
 basisLiveCapacity7 (fun t => bases (ix t)) (ofRows 7 liveRows)=
 boolSlotCount (fun t => liveStat (ix t)) := by
 apply live_capacity_eq_cached bases ix (ofRows 7 liveRows) liveStat
 intro d
 rw [← projectionDomainCode_eq]
 exact (all_stats_good d).2
end '''+ns+'\n';(D/'DomainChecks.lean').write_text(s.replace('open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack','open Matrix Finset Bits Sl3 Sl3.FlagTenCodes'))
# Geometry follows necessary equation provenance, no completeness computation.
s='import '+pre+'DomainData\n'+header+'''
theorem raw_base_bounded (t : Fin 13) (z : ℕ) (hz : z∈rawBase t) : z<256 := by
 unfold rawBase at hz
 obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
 split_ifs at hz with ha
 · exact ((tight_geometry p hp).2.2.2 z hz).1
 · simp at hz
theorem raw_mode_bounded (a b c : Fin 7) (t : Fin 13) (z : ℕ)
 (hz : z∈rawConstraints a b c t) : z<256 := by
 unfold rawConstraints at hz
 rcases List.mem_append.1 hz with hz | hz
 · exact raw_base_bounded t z hz
 · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
   split_ifs at hz with ha
   · exact (line_geometry f (choiceVector a b c f) z hz).1
   · simp at hz
end '''+ns+'\n';(D/'Geometry.lean').write_text(s)
s='import '+pre+'DomainChecks\nimport '+pre+'Geometry\nimport '+pre+'BaseEquation\n'+''.join('import '+pre+f'ModeEquation{i}\n'for i in range(7))+header
s+='''theorem all_mode_equations (a b c : Fin 7) (t : Fin 13) :
 (domainEquations (slotIndex a b c t)).all
 (fun z => decide (z∈(rawConstraints a b c t).map (fun w => w/2)))=true := by
 fin_cases a
'''+''.join(f' · exact mode_equations_{i} b c t\n'for i in range(7))
s+='''theorem base_member (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawBase t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) : v∈spanL 7 (baseBasis t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (base_equations t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_base_bounded t w hw)]
 exact hv w hw
theorem mode_member (a b c : Fin 7) (t : Fin 13) (v : Fin 7 → F2)
 (hv : ∀ z∈rawConstraints a b c t,(L*ᵥ v) ⬝ᵥ vec 8 z=0) :
 v∈spanL 7 (modeBasis a b c t) := by
 apply LinearDomain7.mem_of_good _ (all_domains_good _) v
 intro z hz
 have hm := of_decide_eq_true (List.all_eq_true.1 (all_mode_equations a b c t) z hz)
 obtain ⟨w,hw,rfl⟩ := List.mem_map.1 hm
 rw [← projected_input_dot v w (raw_mode_bounded a b c t w hw)]
 exact hv w hw
end '''+ns+'\n';(D/'DomainBasics.lean').write_text(s)
# Adapt semantic constraints from frozen0/10 without editing the source.
s=Path(R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18/Constraints.lean').read_text();s=s[s.index('theorem actual_tight_constraints'):];s=s[:s.index('end Sl3Rank.BinaryMinor.FinalModes')]
a=s[:s.index('theorem actual_raw_base')];b=s[s.index('theorem actual_line_choices'):]
a=a.replace('(c : Fin 2) (C : CompletionAt (caseIds c))','(C : CompletionAt 1)').replace('tightInputs c','tightInputs').replace('(caseIds c)','1').replace('tight_geometry c','tight_geometry')
b=b.replace('(c : Fin 2) (C : CompletionAt (caseIds c))','(C : CompletionAt 1)').replace('(caseIds c)','1').replace('flag_geometry c','flag_geometry')
mid='''theorem actual_raw_base (C : CompletionAt 1) : ∀ side : Bool,∀ t : Fin 13,
 ∀ z∈rawBase t,(L*ᵥ (if side then C.E.b t else C.E.c t)) ⬝ᵥ vec 8 z=0 := by
 intro side t z hz
 unfold rawBase at hz
 obtain ⟨p,hp,hz⟩ := List.mem_flatMap.1 hz
 split_ifs at hz with ha
 · have hh := actual_tight_constraints C p hp t ha z hz
   cases side
   · exact hh.2
   · exact hh.1
 · simp at hz
'''
(D/'Constraints.lean').write_text('import '+pre+'Geometry\n'+header+a+mid+b+'end '+ns+'\n#print axioms '+ns+'.actual_raw_base\n#print axioms '+ns+'.actual_line_choices\n')
s=Path(R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18/Domains.lean').read_text();s=s[s.index('theorem choiceVector_eta'):s.index('end Sl3Rank.BinaryMinor.FinalModes')];s=s[:s.index('/-- A single near')]+'''
theorem actual_domain_memberships (C : CompletionAt 1) : ∃ a b : Fin 3 → Fin 7,
 (∀ side : Bool,∀ t : Fin 13,(if side then C.E.b t else C.E.c t)∈spanL 7 (baseBasis t)) ∧
 (∀ side : Bool,let ch := if side then a else b
  ∀ t : Fin 13,(if side then C.E.b t else C.E.c t)∈spanL 7 (modeBasis (ch 0) (ch 1) (ch 2) t)) := by
 obtain ⟨a,b,hl⟩ := actual_line_choices C
 have hm := actual_raw_base C
 refine ⟨a,b,?_,?_⟩
 · intro side t
   exact base_member t _ (hm side t)
 · intro side
   dsimp only
   let ch := if side then a else b
   intro t
   apply mode_member (ch 0) (ch 1) (ch 2) t
   intro z hz
   unfold rawConstraints at hz
   rcases List.mem_append.1 hz with hz | hz
   · exact hm side t z hz
   · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
     by_cases hact : incidenceFlags (flagInputs f) (firstCodes 1 t)=true
     · rw [if_pos hact] at hz
       change z∈lineKernels f (choiceVector (ch 0) (ch 1) (ch 2) f) at hz
       rw [choiceVector_eta] at hz
       obtain ⟨hlt,q,heq,hzero⟩ := line_geometry f (ch f) z hz
       rw [heq]
       apply common_line_kernel_vanish (rows (flags f)) _
         (vec 4 (sevenLineMasks (ch f))) (vec 4 q.val) hzero
       simpa only [ch,ite_apply] using hl f side t hact
     · simp only [if_neg hact,List.not_mem_nil] at hz
'''
(D/'Domains.lean').write_text('import '+pre+'DomainBasics\nimport '+pre+'Constraints\n'+header+s+'end '+ns+'\n#print axioms '+ns+'.actual_domain_memberships\n')
