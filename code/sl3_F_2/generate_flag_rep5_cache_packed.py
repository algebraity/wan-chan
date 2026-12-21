#!/usr/bin/env python3
"""Pack literal finite separator IDs with balanced lookup; every semantic fact is kernel checked."""
from pathlib import Path
import argparse,importlib
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--case',type=int,choices=[5],required=True);ap.add_argument('--output',type=Path,required=True);ap.add_argument('--file',default='CachePackedData');ap.add_argument('--namespace',default='PackedTest');a=ap.parse_args();d=importlib.import_module(f'flag_rep{a.case}_inputs').build();out=a.output;out.mkdir(parents=True,exist_ok=True)
B=len(d['bases']);N=len(d['separator_rows']);F=len(d['separator_facts']);P=len(d['separator_pool']);T=len(d['retained']);ns=f'Sl3Rank.BinaryMinor.Rep{a.case}'+('.'+a.namespace if a.namespace else'');vec=lambda xs:'!['+','.join(map(str,xs))+']'
s=f'''import sl3_F_2.flag_middle_ten_rep{a.case}_mode_reduction18.DomainData
import sl3_F_2.flag_near5_exclusion18.CachedSeparators
namespace {ns}
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
/-- This is a transparent integer decoder. All finite semantic claims are
separately checked after decoding; no native computation premise is used. -/
def unpack64 (data : Array ℕ) (width index : ℕ) : ℕ :=
 ((data.getD (index/64) 0) >>> (width*(index%64))) % (2^width)
def separatorPool : Fin {P} → ℕ := '''+vec(d['separator_pool'])+'\n'
def packed(name,vals):
 global s
 width=max(vals).bit_length()or 1;vs=[]
 for i in range(0,len(vals),64):vs.append(sum(x<<(width*j)for j,x in enumerate(vals[i:i+64])))
 def tree(items):
  if len(items)==1:return items[0][2]
  mid=len(items)//2
  return f'(if i<{items[mid][0]} then {tree(items[:mid])} else {tree(items[mid:])})'
 items=[(j,j+1,str(w))for j,w in enumerate(vs)];level=0
 while len(items)>1:
  nxt=[]
  for j in range(0,len(items),16):
   group=items[j:j+16];fn=f'{name}Level{level}_{j//16:04}'
   s+=f'def {fn} (i : ℕ) : ℕ := '+tree(group)+'\n'
   nxt.append((group[0][0],group[-1][1],fn+' i'))
  items=nxt;level+=1
 s+=f'def {name}Chunk (i : ℕ) : ℕ := if i<{len(vs)} then '+items[0][2]+' else 0\n'
 s+=f'def {name} (i : ℕ) : ℕ := (({name}Chunk (i/64)) >>> ({width}*(i%64))) % (2^{width})\n'
packed('rowData',[z for r in d['separator_rows']for z in [r['mask'],r['q']]+r['rows']])
packed('factData',[z for f in d['separator_facts']for z in [f['row'],f['left'],f['right']]])
packed('pairMaskData',[z for r in d['pair_separator_indices']for z in r])
packed('pairFactData',[z for aa in d['negative_slot_facts']for bb in aa for z in bb])
packed('modeFactData',[z for r in d['mode_slot_facts']for z in r])
packed('retainedBasisData',[d['raw_domains'][di]['basis']for k in d['retained']for di in d['slot_domains'][k]])
s+=f'''def separatorRows (i : Fin {N}) : SeparatorRows7 {P} :=
 ⟨⟨rowData (9*i.val)%{P},by omega⟩,⟨rowData (9*i.val+1)%16,by omega⟩,
   fun r => rowData (9*i.val+2+r.val)⟩
def separatorFacts (i : Fin {F}) : SeparatorFact7 {N} {B} :=
 ⟨⟨factData (3*i.val)%{N},by omega⟩,⟨factData (3*i.val+1)%{B},by omega⟩,
   ⟨factData (3*i.val+2)%{B},by omega⟩⟩
def retainedA (i : Fin {T}) : Fin 7 := ⟨(retained i).val/49,by have := (retained i).isLt;omega⟩
def retainedB (i : Fin {T}) : Fin 7 := ⟨((retained i).val/7)%7,by omega⟩
def retainedC (i : Fin {T}) : Fin 7 := ⟨(retained i).val%7,by omega⟩
def retainedBasis (i : Fin {T}) (t : Fin 13) : Fin {B} :=
 ⟨retainedBasisData (13*i.val+t.val)%{B},by omega⟩
def modeFacts (a b c : Fin 7) (t : Fin 13) : Fin {F} :=
 ⟨modeFactData (13*(49*a.val+7*b.val+c.val)+t.val)%{F},by omega⟩
def pairMask (i j : Fin {T}) : Fin {P+1} := ⟨pairMaskData ({T}*i.val+j.val)%{P+1},by omega⟩
def pairFacts (i j : Fin {T}) (t : Fin 13) : Fin {F} :=
 ⟨pairFactData (13*({T}*i.val+j.val)+t.val)%{F},by omega⟩
def factLinks (i : Fin {F}) (h : Fin {P}) (q : Fin 16) (u v : Fin {B}) : Prop :=
 (separatorRows (separatorFacts i).row).mask=h ∧ (separatorRows (separatorFacts i).row).input=q ∧
 (separatorFacts i).left=u ∧ (separatorFacts i).right=v
instance (i : Fin {F}) (h : Fin {P}) (q : Fin 16) (u v : Fin {B}) : Decidable (factLinks i h q u v) := by unfold factLinks;infer_instance
theorem retained_basis_checked : ∀ i : Fin {T},∀ t : Fin 13,
 retainedBasis i t=domainBasis (slotIndex (retainedA i) (retainedB i) (retainedC i) t) := by decide +kernel
end {ns}
#print axioms {ns}.retained_basis_checked
''';(out/(a.file+'.lean')).write_text(s)
print(dict(case=a.case,source_bytes=len(s.encode()),rows=N,facts=F,retained=T,decoder='transparent64-entry packedNat chunks'))
