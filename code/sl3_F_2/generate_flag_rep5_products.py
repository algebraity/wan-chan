#!/usr/bin/env python3
"""Export 846 immutable case5 certificates on the original ordinary source vector."""
from pathlib import Path
import argparse,json,importlib.util,itertools
from flag_rep5_inputs import build
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep5_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
d=build();P=R/'proofs/sl3_F_2/flag_middle_ten_six_line_obstruction18';sp=importlib.util.spec_from_file_location('rep5_product_frozen',P/'verify.py');M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);V=M.V;first=d['first'];pairs=list(itertools.combinations(range(7),2));ln=lambda a:'['+','.join(map(str,a))+']';vec=lambda a:'!['+','.join(map(str,a))+']';receipts=[]
s='import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.DomainData\nimport sl3_F_2.flag_near5_exclusion18.EncodedGeneratorRows\nimport sl3_F_2.flag_minimal_live13_middle_ten_codes18.OrbitTarget\nnamespace Sl3Rank.BinaryMinor.Rep5\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxRecDepth 100000\ndef literalTarget196 := smallTarget\n'
s+='def canonicalChoices : Fin 846 → Fin 2 → Fin 343 := '+vec([vec(l['pair'])for l in d['canonical_leaves']])+'\n'
s+='def canonicalMode (k : Fin 846) (side : Fin 2) : Fin 13 → List ℕ := fun t => '+"modeBasis ⟨(canonicalChoices k side).val/49,by have := (canonicalChoices k side).isLt;omega⟩ ⟨((canonicalChoices k side).val/7)%7,by omega⟩ ⟨(canonicalChoices k side).val%7,by omega⟩ t"+'\n'
s+='def canonicalU (k : Fin 846) := canonicalMode k 0\ndef canonicalV (k : Fin 846) := canonicalMode k 1\ntheorem literalTarget196_packed : literalTarget196=Sl3Rank.BinaryMinor.literalTensor196 191982856507078656350356518887040823309953989183938560 := by decide +kernel\nend Sl3Rank.BinaryMinor.Rep5\n';(out/'ProductBasis.lean').write_text(s)
for choice,l in enumerate(d['canonical_leaves']):
 r=l['certificate'];tag=f'Chain{choice:02}';ns=f'Sl3Rank.BinaryMinor.Rep5Chain{choice:02}'
 dom={name:[{'basis_covectors8':[b<<1 for b in d['bases'][d['raw_domains'][di]['basis']]]}for di in d['slot_domains'][l['pair'][side]]]for side,name in enumerate(['U','V'])}
 labels,gs=V.generators(first,dom);n=len(gs);eq=V.equations(gs,V.target());baseeq=eq.copy();sy=r['affine_system'];sub=V.check_system(eq,sy);es=V.entries(labels,sub);raw=V.entries(labels,[1]+[1<<i for i in range(1,n+1)]);freeAt=sy['free'];records=[]
 for rnd,round in enumerate(r['rounds']):
  assert len(freeAt)==round['free'];sybase=V.row_system(eq,n);assert sybase['free']==freeAt;assert V.entries(labels,V.check_system(eq,sybase))==es
  prefix_len=len(eq)
  for hint in round['linear_consequences']:
   minors=[];h=hint['minor_mask']
   while h:
    b=h&-h;idx=b.bit_length()-1;h^=b;t=idx//441;rr=idx%441;i,j=pairs[rr//21];k,l=pairs[rr%21];readouts=[]
    for pos in [7*i+k,7*i+l,7*j+k,7*j+l]:
     z=raw[t][pos];refs=0
     for p in sybase['pivots']:
      if z>>p['pivot']&1:z^=p['row'];refs^=p['source_mask']
     form=es[t][pos];lifted=form&1
     for v,orig in enumerate(freeAt):
      if form>>(v+1)&1:lifted^=1<<orig
     assert z==lifted and V.xors(eq,refs)==raw[t][pos]^lifted
     readouts.append(dict(mask=raw[t][pos]>>1,form=form,refs=[j for j in range(prefix_len)if refs>>j&1]))
    minors.append(dict(slot=t,rows=[i,j],cols=[k,l],readouts=readouts))
   row=hint['row'];target=0
   for j,orig in enumerate(freeAt):
    if row>>(j+1)&1:target^=1<<(orig-1)
   records.append(dict(number=len(records),round=rnd,freeAt=[j-1 for j in freeAt],source_prefix=len(eq),minors=minors,targetRow=target,targetRhs=row&1,targetForm=row));eq.append((target<<1)|(row&1))
  if 'substitution'in round:
   ss=round['substitution'];ssub=V.check_system([h['row']for h in round['linear_consequences']],ss);es=[[V.xors(ssub,e)for e in row]for row in es];freeAt=[freeAt[j-1]for j in ss['free']]
 offsets=[];offset=0
 for t in range(13):offsets.append(offset);offset+=len(dom['U'][t]['basis_covectors8'])*len(dom['V'][t]['basis_covectors8'])
 assert offset==n
 N=len(records);assert records[-1]['targetRow']==0 and records[-1]['targetRhs']==1
 s=f'''import sl3_F_2.flag_near5_exclusion18.OrdinaryMinorChain
import sl3_F_2.flag_near5_exclusion18.EncodedSourceStep
import sl3_F_2.flag_near5_exclusion18.EncodedGeneratorRows
import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.ProductBasis
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep5
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000

def originalRows : List ℕ := '''+ln([e>>1 for e in baseeq])+'''\ndef originalRhs : List ℕ := '''+ln([e&1 for e in baseeq])+'\n'
 params=[]
 for t in range(13):
  for b,c in itertools.product(dom['U'][t]['basis_covectors8'],dom['V'][t]['basis_covectors8']):params.append((t,b>>1,c>>1))
 s+=f'def generators : Fin {n} → SourceGenerator := '+vec(['⟨'+','.join(map(str,a))+'⟩'for a in params])+'\n'
 for rec in records:
  i=rec['number'];f=len(rec['freeAt']);mm=rec['minors'];s+=f'''\ndef step{i:03} : SourceMinorStep {n} := {{
 free := {f}
 freeAt := {vec(rec['freeAt'])}
 count := {len(mm)}
 readouts := {vec([vec(['⟨'+str(a['mask'])+','+str(a['form'])+','+ln(a['refs'])+'⟩'for a in m['readouts']])for m in mm])}
 targetRow := {rec['targetRow']}
 targetRhs := {rec['targetRhs']}
 targetForm := {rec['targetForm']}
}}
def labels{i:03} : Fin {len(mm)} → SlotMinor := {vec(['⟨'+','.join(map(str,[m['slot']]+m['rows']+m['cols']))+'⟩'for m in mm])}
'''
 s+=f'\ndef steps : Fin {N} → SourceMinorStep {n} := '+vec([f'step{i:03}'for i in range(N)])+'\n'
 s+=f'''def stepAt (i : ℕ) : SourceMinorStep {n} := steps ⟨i%{N},Nat.mod_lt _ (by decide)⟩
def labels (i : Fin {N}) : Fin (steps i).count → SlotMinor := match i with
'''+''.join(f' | ⟨{i},_⟩ => labels{i:03}\n'for i in range(N))+f' | ⟨n+{N},h⟩ => False.elim (by omega)\n'
 s+=f'end {ns}\n';(out/(tag+'Data.lean')).write_text(s)
 for i in range(N):
  (out/f'{tag}Check{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.{tag}Data
namespace {ns}
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
instance instDecidableMatches{i:03} : Decidable (step{i:03}.matchesCode generators labels{i:03}) :=
 instDecidableSourceMinorStepMatchesCode step{i:03} generators labels{i:03}
theorem step_good_{i:03} : step{i:03}.encodedGood (sourcePrefix originalRows stepAt {i})
 (rhsPrefix originalRhs stepAt {i}) ∧ step{i:03}.matchesCode generators labels{i:03} := by decide +kernel
end {ns}
#print axioms {ns}.step_good_{i:03}
''')
 (out/(tag+'Original.lean')).write_text(f'''import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.{tag}Data
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep5
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem original_rows_code_good : GeneratorRowsCodeGood generators
 (fun t => (firstCodes 5 t).val) 191982856507078656350356518887040823309953989183938560 originalRows originalRhs := by decide +kernel
theorem original_rows_good : GeneratorRowsGood generators
 (fun t => vec 4 (firstCodes 5 t).val) literalTarget196 originalRows originalRhs := by
 rw [literalTarget196_packed]
 exact generator_rows_good_of_code generators _ _ _ _ original_rows_code_good

def coverageOffsets : Fin 13 → ℕ := {vec(offsets)}
def coverageIndex (t : Fin 13) (i : Fin (canonicalU {choice} t).length)
 (j : Fin (canonicalV {choice} t).length) : Fin {n} :=
 ⟨(coverageOffsets t+i.val*(canonicalV {choice} t).length+j.val)%{n},by omega⟩
theorem generator_grid : ∀ t i j,(generators (coverageIndex t i j)).slot=t ∧
 (generators (coverageIndex t i j)).left=(canonicalU {choice} t).get i ∧
 (generators (coverageIndex t i j)).right=(canonicalV {choice} t).get j := by decide +kernel
theorem generator_coverage : ∀ t,∀ u∈canonicalU {choice} t,∀ v∈canonicalV {choice} t,
 ∃ p,(generators p).slot=t ∧ (generators p).left=u ∧ (generators p).right=v := by
 exact generator_coverage_of_grid generators (canonicalU {choice}) (canonicalV {choice}) coverageIndex generator_grid
end {ns}
#print axioms {ns}.original_rows_good
#print axioms {ns}.generator_coverage
''')
 s=''.join(f'import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.{tag}Check{i:02}\n'for i in range(N))+f'''import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.{tag}Original
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep5 CodeTightDomains
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_step_checks (i : Fin {N}) : (steps i).encodedGood
 (sourcePrefix originalRows stepAt i.val) (rhsPrefix originalRhs stepAt i.val) ∧
 (steps i).matches generators (labels i) := by
 fin_cases i
'''+''.join(f' · exact ⟨step_good_{i:03}.1,step{i:03}.matches_of_code generators labels{i:03} step_good_{i:03}.2⟩\n'for i in range(N))+f'''
theorem stepAt_eq (i : Fin {N}) : stepAt i.val=steps i := by
 unfold stepAt
 exact congrArg steps (Fin.ext (Nat.mod_eq_of_lt i.isLt))

theorem last_step : (steps {N-1}).targetRow=0 ∧ (steps {N-1}).targetRhs=1 := by decide +kernel

/-- Actual ordinary coefficients, rather than arbitrary satisfying matrices,
instantiate every zero minor on the same original source vector. -/
theorem ordinary_impossible (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (heval : E.eval=literalTarget196) (hfirst : ∀ t,E.a t=vec 4 (firstCodes 5 t).val)
 (hb : ∀ t,E.b t∈spanL 7 (canonicalU {choice} t))
 (hc : ∀ t,E.c t∈spanL 7 (canonicalV {choice} t)) : False := by
 obtain ⟨v,hv⟩ := actual_source_coefficients E (canonicalU {choice})
   (canonicalV {choice}) generators hb hc (by
   intro t u hu w hw
   exact generator_coverage t u hu w hw)
 have hs := actual_original_source_holds E generators v hv
   (fun t => vec 4 (firstCodes 5 t).val) (funext hfirst) literalTarget196
   heval originalRows originalRhs original_rows_good
 have hg (i : ℕ) (hi : i<{N}) : (stepAt i).good
   (sourcePrefix originalRows stepAt i) (rhsPrefix originalRhs stepAt i) := by
   let j : Fin {N} := ⟨i,hi⟩
   have he : stepAt i=steps j := stepAt_eq j
   have hh := (steps j).good_of_encoded _ _ (all_step_checks j).1
   simpa only [he] using hh
 have hm (i : ℕ) (hi : i<{N}) : ∀ m : Fin (stepAt i).count,
   (vec {n} ((stepAt i).readouts m 0).mask ⬝ᵥ v)*(vec {n} ((stepAt i).readouts m 3).mask ⬝ᵥ v)+
   (vec {n} ((stepAt i).readouts m 1).mask ⬝ᵥ v)*(vec {n} ((stepAt i).readouts m 2).mask ⬝ᵥ v)=0 := by
   let j : Fin {N} := ⟨i,hi⟩
   have he : stepAt i=steps j := stepAt_eq j
   have hh := (steps j).ordinary_minors generators (labels j) (all_step_checks j).2 E v hv
   rw [he]
   exact hh
 have hlen : originalRows.length=originalRhs.length :=
   original_rows_good.1.trans original_rows_good.2.1.symm
 have hp := source_chain_sound originalRows originalRhs stepAt hlen {N-1} v hs
   (fun i hi => hg i (by omega)) (fun i hi => hm i (by omega))
 have hf := (stepAt {N-1}).sound _ _ (hg {N-1} (by omega)) v hp (hm {N-1} (by omega))
 have he : stepAt {N-1}=steps ({N-1} : Fin {N}) := stepAt_eq ({N-1} : Fin {N})
 rw [he] at hf
 unfold rowEquation at hf
 rw [last_step.1,last_step.2,vec_zero,zero_dotProduct] at hf
 have hone : bitF 1 0=1 := by decide +kernel
 rw [hone] at hf
 exact zero_ne_one hf
end {ns}
#print axioms {ns}.ordinary_impossible
''';(out/(tag+'Main.lean')).write_text(s)
 receipts.append(dict(choice=choice,original_variables=n,consequences=N,selected_minors=sum(len(rec['minors'])for rec in records),rounds=[len(rnd['linear_consequences'])for rnd in r['rounds']]))
s=''.join(f'import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.Chain{i:02}Main\n'for i in range(846))+'''namespace Sl3Rank.BinaryMinor.Rep5
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
theorem ordinary_product_impossible (k : Fin 846)
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (he : E.eval=literalTarget196) (hq : ∀ t,E.a t=vec 4 (firstCodes 5 t).val)
 (hu : ∀ t,E.b t∈spanL 7 (canonicalU k t))
 (hv : ∀ t,E.c t∈spanL 7 (canonicalV k t)) : False := by
 fin_cases k
'''+''.join(f' · exact Rep5Chain{i:02}.ordinary_impossible E he hq hu hv\n'for i in range(846))+'''end Sl3Rank.BinaryMinor.Rep5
#print axioms Sl3Rank.BinaryMinor.Rep5.ordinary_product_impossible
'''
(out/'Products.lean').write_text(s)
(out/'minor_export_receipt.json').write_text(json.dumps(receipts,indent=2)+'\n');print(json.dumps(receipts,indent=2))
