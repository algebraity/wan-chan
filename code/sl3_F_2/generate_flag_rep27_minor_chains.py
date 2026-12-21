#!/usr/bin/env python3
"""Export the ten rep27 minor chains over one original ordinary coefficient vector."""
from pathlib import Path
import argparse,hashlib,json,importlib.util,itertools
R=Path(__file__).resolve().parents[2];P=R/'proofs/sl3_F_2/flag_middle_ten_minor_obstruction18';ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep27_mode_reduction18');args=ap.parse_args();out=args.output;out.mkdir(parents=True,exist_ok=True)
d=json.loads((P/'data.json').read_text());assert hashlib.sha256((P/'verify.py').read_bytes()).hexdigest()==d['verifier_sha256']=='91a2945ce51d6f06e8c5b7242ca2ed83e259afef536db245f4301a6800988c36'
for p,h in d['dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
sp=importlib.util.spec_from_file_location('frozen_rep27_minor_helper',P/'verify.py');V=importlib.util.module_from_spec(sp);sp.loader.exec_module(V)
c=d['cases'][1];assert c['index']==27;first=V.C['survivors'][27]['fixed_first'];pairs=list(itertools.combinations(range(7),2));ln=lambda a:'['+','.join(map(str,a))+']';vec=lambda a:'!['+','.join(map(str,a))+']';receipts=[]
for r in c['orientations']:
 if r['kind']!='MINOR_CONTRADICTION':continue
 choice=r['choice'];tag=f'Chain{choice:02}';ns=f'Sl3Rank.BinaryMinor.Rep27Chain{choice:02}';dom=V.D.branch_domains(first,choice);labels,gs=V.generators(first,dom);n=len(gs);eq=V.equations(gs,V.target());baseeq=eq.copy();sy=r['affine_system'];sub=V.check_system(eq,sy);es=V.entries(labels,sub);raw=V.entries(labels,[1]+[1<<i for i in range(1,n+1)]);freeAt=sy['free'];records=[]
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
 N=len(records);assert records[-1]['targetRow']==0 and records[-1]['targetRhs']==1
 s=f'''import sl3_F_2.flag_near5_exclusion18.OrdinaryMinorChain
import sl3_F_2.flag_near5_exclusion18.EncodedSourceStep
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorData
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep27Domains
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
  (out/f'{tag}Check{i:02}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.{tag}Data
namespace {ns}
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
instance instDecidableMatches{i:03} : Decidable (step{i:03}.matches generators labels{i:03}) :=
 instDecidableSourceMinorStepMatches step{i:03} generators labels{i:03}
theorem step_good_{i:03} : step{i:03}.encodedGood (sourcePrefix originalRows stepAt {i})
 (rhsPrefix originalRhs stepAt {i}) ∧ step{i:03}.matches generators labels{i:03} := by decide +kernel
end {ns}
#print axioms {ns}.step_good_{i:03}
''')
 (out/(tag+'Original.lean')).write_text(f'''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.{tag}Data
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep27Domains
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem original_rows_good : GeneratorRowsGood generators
 (fun t => vec 4 (firstCodes 27 t).val) literalTarget196 originalRows originalRhs := by decide +kernel

theorem generator_coverage : ∀ t : Fin 13,(basisAt27 {choice} true t).all (fun u =>
 (basisAt27 {choice} false t).all (fun v => decide (∃ p,(generators p).slot=t ∧
 (generators p).left=u ∧ (generators p).right=v)))=true := by decide +kernel
end {ns}
#print axioms {ns}.original_rows_good
#print axioms {ns}.generator_coverage
''')
 s=''.join(f'import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.{tag}Check{i:02}\n'for i in range(N))+f'''import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.{tag}Original
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep27Domains CodeTightDomains
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_step_checks (i : Fin {N}) : (steps i).encodedGood
 (sourcePrefix originalRows stepAt i.val) (rhsPrefix originalRhs stepAt i.val) ∧
 (steps i).matches generators (labels i) := by
 fin_cases i
'''+''.join(f' · exact step_good_{i:03}\n'for i in range(N))+f'''
theorem stepAt_eq (i : Fin {N}) : stepAt i.val=steps i := by
 unfold stepAt
 exact congrArg steps (Fin.ext (Nat.mod_eq_of_lt i.isLt))

theorem last_step : (steps {N-1}).targetRow=0 ∧ (steps {N-1}).targetRhs=1 := by decide +kernel

/-- Actual ordinary coefficients, rather than arbitrary satisfying matrices,
instantiate every zero minor on the same original source vector. -/
theorem ordinary_impossible (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (heval : E.eval=literalTarget196) (hfirst : ∀ t,E.a t=vec 4 (firstCodes 27 t).val)
 (hb : ∀ t,E.b t∈spanL 7 (basisAt27 {choice} true t))
 (hc : ∀ t,E.c t∈spanL 7 (basisAt27 {choice} false t)) : False := by
 obtain ⟨v,hv⟩ := actual_source_coefficients E (basisAt27 {choice} true)
   (basisAt27 {choice} false) generators hb hc (by
   intro t u hu w hw
   exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1
     (generator_coverage t) u hu) w hw))
 have hs := actual_original_source_holds E generators v hv
   (fun t => vec 4 (firstCodes 27 t).val) (funext hfirst) literalTarget196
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
(out/'minor_export_receipt.json').write_text(json.dumps(receipts,indent=2)+'\n');print(json.dumps(receipts,indent=2))
