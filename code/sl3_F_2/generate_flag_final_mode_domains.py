#!/usr/bin/env python3
"""Export the complete frozen 0/10 domains and kernel-check chunks."""
from pathlib import Path
import json, importlib.util, hashlib, argparse

R=Path('/hdd/math/sl3_tensor_rank')
P=R/'proofs/sl3_F_2/flag_middle_ten_final_mode_reduction18'
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_final_mode_reduction18');args=ap.parse_args();out=args.output
assert hashlib.sha256((P/'data.json').read_bytes()).hexdigest()=='d9aa88a8b48b65cc0970d0068ac704583e871f0ac5aa17552d5f88de72c130d6'
d=json.loads((P/'data.json').read_text())
for p,h in d['immutable_dependencies'].items():assert hashlib.sha256((R/p).read_bytes()).hexdigest()==h,p
out.mkdir(parents=True,exist_ok=True)
sp=importlib.util.spec_from_file_location('final_mode_parent',R/'proofs/sl3_F_2/flag_middle_ten_final_near_lines18/verify.py')
M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);V=M.V
rows=[dict(index=r['index'],near=r['near_choice'],mode=r['mode'])for r in d['all28_complete343_mode_tables']]
assert hashlib.sha256((P/'domain_catalogue.json').read_bytes()).hexdigest()=='a398eabc5a503f14441c12901b791ce5baa5f94f3059d6d2d35186f2c802ff63'
cat=json.loads((P/'domain_catalogue.json').read_text())
N=len(cat); assert N==2226
ids={(tuple(d['equations']),tuple(d['basis'])):i for i,d in enumerate(cat)}
def ln(xs):return '['+','.join(map(str,xs))+']'
def vec(xs):return '!['+','.join(map(str,xs))+']'
def bl(b):return 'true' if b else 'false'
def domid(raw,basis):return ids[tuple(sorted(set(z>>1 for z in raw))),tuple(z>>1 for z in basis)]
def wi(g):return '⟨'+str(g['local'])+','+str(g['physical'])+','+str(g['rank'])+','+ln(g['radical_basis'])+'⟩'
caseids=[0,10];firsts=[];tightall=[];nearall=[];baseall=[];modeall=[]
for index in caseids:
 first=M.select(index);firsts.append(first)
 flags=M.S.flags();opts=[M.S.options(f['radical_basis'])for f in flags]
 assert [f['local'] for f in flags]==[2,3,5]
 z=V.D.branch_domains(first,0)
 tight=[g for g in V.D.GEOMETRY if g['local']in z['tight']]
 near=[g for g in V.D.GEOMETRY if g['local']in z['near']]
 assert len(near)==6
 tightall.append(tight);nearall.append(near)
 def raw(m,side,t):
  return [w for g in tight if V.parity(first[t],g['local'])for w in g['radical_basis']]+[w for i,g in enumerate(near)if bool(m>>i&1)==side and V.parity(first[t],g['local'])for w in g['radical_basis']]
 base=[]
 for m in range(64):
  bs=V.D.branch_domains(first,m)
  base.append([[domid(raw(m,side,t),bs['U'if side else'V'][t]['basis_covectors8'])for t in range(13)]for side in [False,True]])
 baseall.append(base)
 expected=d['all128_near_orientation_cases'][caseids.index(index)]['all64_near_orientations']
 assert all(base[m][int(side)]==expected[m][('U'if side else'V')+'_base_domains']for m in range(64)for side in [False,True])
 for r in rows:
  if r['index']!=index:continue
  m=r['near'];side=r['mode']=='U';bs=V.D.branch_domains(first,m);table=M.mode_table(first,bs,r['mode']);tab=[]
  for c in table:
   ch=[c['index']//49,(c['index']//7)%7,c['index']%7]
   tab.append([domid(raw(m,side,t)+[w for f,o,k in zip(flags,opts,ch)if V.parity(first[t],f['local'])for w in o[k]['kernel_inputs']],c['domains'][t])for t in range(13)])
  modeall.append(tab)
  expected=d['all28_complete343_mode_tables'][len(modeall)-1]['all343_line_choices']
  assert tab==[r['full_domain_ids']for r in expected]

ns='Sl3Rank.BinaryMinor.FinalModes'
head='''import sl3_F_2.flag_near5_exclusion18.EncodedDomainStatistics
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionContext
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ProjectionInputs
namespace '''+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
'''
s=head+'''structure Input where
 input : Fin 16
 physical : ℕ
 rank : ℕ
 kernelInputs : List ℕ
structure ModeRecord where
 caseIndex : Fin 2
 near : Fin 64
 side : Bool
def caseIds : Fin 2 → Fin 64 := ![0,10]
def tightInputs : Fin 2 → List Input := '''+vec([ln([wi(g)for g in gs])for gs in tightall])+'''
def nearInputs : Fin 2 → Fin 6 → Input := '''+vec([vec([wi(g)for g in gs])for gs in nearall])+'''
def choice (m : Fin 64) (f : Fin 6) : Bool := m.val.testBit f.val
def rawBase (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13) : List ℕ :=
 (tightInputs c).flatMap (fun p => if incidenceFlags p.input (firstCodes (caseIds c) t)=true then p.kernelInputs else []) ++
 (List.finRange 6).flatMap (fun f => if choice m f=side ∧ incidenceFlags (nearInputs c f).input (firstCodes (caseIds c) t)=true
   then (nearInputs c f).kernelInputs else [])
def flags : Fin 3 → FlagRec := '''+vec(['⟨'+str(f['physical'])+','+ln(f['radical_basis'])+'⟩'for f in flags])+'''
def flagInputs : Fin 3 → Fin 16 := '''+vec([f['local']for f in flags])+'''
def lineKernels : Fin 3 → Fin 7 → List ℕ := '''+vec([vec([ln(o['kernel_inputs'])for o in oo])for oo in opts])+'''
def modeRecords : Fin 28 → ModeRecord := '''+vec(['⟨'+str(caseids.index(r['index']))+','+str(r['near'])+','+bl(r['mode']=='U')+'⟩'for r in rows])+'''
def choiceVector (a b c : Fin 7) : Fin 3 → Fin 7 := ![a,b,c]
def rawMode (i : Fin 28) (a b c : Fin 7) (t : Fin 13) : List ℕ :=
 rawBase (modeRecords i).caseIndex (modeRecords i).near (modeRecords i).side t ++
 (List.finRange 3).flatMap (fun f => if incidenceFlags (flagInputs f)
   (firstCodes (caseIds (modeRecords i).caseIndex) t)=true then lineKernels f (choiceVector a b c f) else [])
'''
chunks=[]
for lo in range(0,N,32):
 ch=cat[lo:lo+32];ch=ch+[cat[0]]*(32-len(ch))
 name=f'domainChunk{lo//32:02}';chunks.append(name)
 s+='def '+name+' : Fin 32 → LinearDomain7 := '+vec(['⟨'+ln(d['equations'])+','+ln(d['basis'])+'⟩'for d in ch])+'\n'
s+='def domainChunks : Fin '+str(len(chunks))+' → Fin 32 → LinearDomain7 := '+vec(chunks)+'\n'
s+='def domains (d : Fin '+str(N)+') : LinearDomain7 := domainChunks ⟨d.val/32,by omega⟩ ⟨d.val%32,by omega⟩\n'
s+='def baseIndex : Fin 2 → Fin 64 → Bool → Fin 13 → Fin '+str(N)+' := '+vec([vec(['fun side => if side then '+vec(b[1])+' else '+vec(b[0])for b in case])for case in baseall])+'\n'
modeNames=[]
for mi,tab in enumerate(modeall):
 name=f'modeIndex{mi:02}';modeNames.append(name)
 s+='@[noinline] def '+name+' : Fin 7 → Fin 7 → Fin 7 → Fin 13 → Fin '+str(N)+' := '+vec([vec([vec([vec(tab[49*a+7*b+c])for c in range(7)])for b in range(7)])for a in range(7)])+'\n'
s+='def modeIndex : Fin 28 → Fin 7 → Fin 7 → Fin 7 → Fin 13 → Fin '+str(N)+' := '+vec(modeNames)+'\n'
s+='''def baseDomain (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13) := domains (baseIndex c m side t)
def modeDomain (i : Fin 28) (a b c : Fin 7) (t : Fin 13) := domains (modeIndex i a b c t)
def baseBasis (c : Fin 2) (m : Fin 64) (side : Bool) (t : Fin 13) := (baseDomain c m side t).basisMasks
def modeBasis (i : Fin 28) (a b c : Fin 7) (t : Fin 13) := (modeDomain i a b c t).basisMasks
def pointMasks : Fin 7 → ℕ := ![1,16,17,32,33,48,49]
def liveRows : Fin 4 → ℕ := ![0,1,16,32]
def activityRows : Fin 3 → Fin 4 → ℕ := ![![0,1,4,96],![0,1,36,84],![0,16,40,65]]
'''
expectedStats=d['catalogue_statistic_codes']
stat=[]
for d in cat:
 bs=d['basis'];bits=[any(V.parity(b,q)for b in bs)for q in [1,16,17,32,33,48,49]]
 bits+=[any(b&49 for b in bs)]
 bits +=[any(any(V.parity(b,q)for q in qs)for b in bs)for qs in [[0,1,4,96],[0,1,36,84],[0,16,40,65]]]
 stat.append(sum(int(b)<<i for i,b in enumerate(bits)))
assert stat==expectedStats
sc=[]
for lo in range(0,N,32):
 vals=stat[lo:lo+32];vals +=[stat[0]]*(32-len(vals));name=f'statChunk{lo//32:02}';sc.append(name)
 s+='def '+name+' : Fin 32 → ℕ := '+vec(vals)+'\n'
s+='def statChunks : Fin '+str(len(sc))+' → Fin 32 → ℕ := '+vec(sc)+'\n'
s+='def statCode (d : Fin '+str(N)+') : ℕ := statChunks ⟨d.val/32,by omega⟩ ⟨d.val%32,by omega⟩\n'
s+='''def pointStats (d : Fin '''+str(N)+''') (q : Fin 7) : Bool := (statCode d).testBit q.val
def liveStats (d : Fin '''+str(N)+''') : Bool := (statCode d).testBit 7
def activityStats (d : Fin '''+str(N)+''') (f : Fin 3) : Bool := (statCode d).testBit (8+f.val)
def statsGood (d : Fin '''+str(N)+''') : Prop :=
 (∀ q : Fin 7,pointDomainCode (domains d).basisMasks (pointMasks q)=pointStats d q) ∧
 projectionDomainCode (domains d).basisMasks liveRows=liveStats d ∧
 ∀ f : Fin 3,projectionDomainCode (domains d).basisMasks (activityRows f)=activityStats d f
instance (d : Fin '''+str(N)+''') : Decidable (statsGood d) := by unfold statsGood;infer_instance
end '''+ns+'\n'
(out/'DomainData.lean').write_text(s)
im='import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainData\nnamespace '+ns+'\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k,lo in enumerate(range(0,N,32)):
 hi=min(N,lo+32)
 text=im+f'''theorem domain_check_{k:02} : ∀ d : Fin {N},{lo}≤d.val → d.val<{hi} →
 (domains d).goodCode ∧ statsGood d := by decide +kernel
end {ns}
#print axioms {ns}.domain_check_{k:02}
'''
 (out/f'DomainCheck{k:02}.lean').write_text(text)
for ci in range(2):
 for k in range(8):
  lo=8*k;hi=lo+8
  text=im+f'''theorem base_equations_{ci}_{k} : ∀ m : Fin 64,{lo}≤m.val → m.val<{hi} →
 ∀ side : Bool,∀ t : Fin 13,((baseDomain {ci} m side t).equations.all
 (fun z => decide (z∈(rawBase {ci} m side t).map (fun w => w/2))))=true := by decide +kernel
end {ns}
#print axioms {ns}.base_equations_{ci}_{k}
'''
  (out/f'BaseEquation{ci}_{k}.lean').write_text(text)
for k in range(28):
 text=im+f'''theorem mode_equations_{k:02} : ∀ a b c : Fin 7,∀ t : Fin 13,
 ((modeDomain {k} a b c t).equations.all
 (fun z => decide (z∈(rawMode {k} a b c t).map (fun w => w/2))))=true := by decide +kernel
end {ns}
#print axioms {ns}.mode_equations_{k:02}
'''
 (out/f'ModeEquation{k:02}.lean').write_text(text)
print(json.dumps(dict(domains=N,mode_tables=len(modeall),stat_codes=len(set(stat)),source_bytes=len(s),generated_checks=70+16+28)))
