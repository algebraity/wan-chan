#!/usr/bin/env python3
"""Export 192 reviewed pair separators; all domain inputs remain explicit."""
from pathlib import Path
import argparse,json,hashlib
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18');ns=ap.parse_args();out=ns.output;out.mkdir(parents=True,exist_ok=True)
p=R/'proofs/sl3_F_2/flag_middle_ten_static_ram_replacements18/data.json';assert hashlib.sha256(p.read_bytes()).hexdigest()=='668ef6a86dcc755cf425c54b6b0fc5e6fe2b37335ed2a4316ea952b4ec08ace9';d=json.loads(p.read_text())
for path,digest in d['dependencies'].items():assert hashlib.sha256((R/path).read_bytes()).hexdigest()==digest,path
c=d['cases'][1]['orientations'][0];xs=c['U_survivors'];assert xs==c['V_survivors'];rows=c['pair_leaves'];masks=[];leafindices=[];n=0
for i in range(16):
 row=[];nr=[]
 for j in range(16):
  r=rows[16*i+j];assert r['U']==xs[i] and r['V']==xs[j]
  row.append(r.get('separator196',0));nr.append(n if r['kind']=='MINOR_CONTRADICTION' else 0)
  if r['kind']=='MINOR_CONTRADICTION':n+=1
 masks.append(row);leafindices.append(nr)
assert n==64 and sum(bool(m) for row in masks for m in row)==192
v=lambda xs:'!['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorData
import sl3_F_2.flag_near5_exclusion18.TwoModeSeparator
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

def retainedAt14 : Fin 16 → Fin 343 := '''+v(xs)+'''
def pairSeparators14 : Fin 16 → Fin 16 → ℕ := '''+v([v(r) for r in masks])+'''
def pairProductIndex14 : Fin 16 → Fin 16 → Fin 64 := '''+v([v(r) for r in leafindices])+'''

def pairSeparatorGood14 (a b : Fin 16) : Prop :=
  tensorFunctional (pairSeparators14 a b) literalTarget196=1 ∧
  ∀ t : Fin 13,((domains14 (slotDomain14 (retainedAt14 a) t)).basisMasks.all
    (fun u => (domains14 (slotDomain14 (retainedAt14 b) t)).basisMasks.all
      (fun v => decide (vec 7 u ⬝ᵥ (separatorMatrix (pairSeparators14 a b)
        (vec 4 (firstCodes 14 t).val)*ᵥ vec 7 v)=0))))=true
instance (a b : Fin 16) : Decidable (pairSeparatorGood14 a b) := by
  unfold pairSeparatorGood14
  infer_instance
end Sl3Rank.BinaryMinor.Rep14Domains
''';(out/'PairSeparatorData.lean').write_text(s)
for i in range(16):
 (out/f'PairSeparatorCheck{i:02d}.lean').write_text(f'''import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorData
namespace Sl3Rank.BinaryMinor.Rep14Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem pair_separator_good_{i:02d} : ∀ b : Fin 16,pairSeparators14 {i} b≠0 →
    pairSeparatorGood14 {i} b := by decide +kernel
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.pair_separator_good_{i:02d}
''')
print('192 pair separators;16 check chunks')
