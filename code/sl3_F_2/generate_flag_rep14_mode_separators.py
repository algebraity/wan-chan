#!/usr/bin/env python3
"""Export the 315 reviewed one-mode linear separators; no solver or native proof."""
from pathlib import Path
import argparse,json,hashlib,re
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_static_ram_replacements18');ns=ap.parse_args();out=ns.output;out.mkdir(parents=True,exist_ok=True)
p=R/'proofs/sl3_F_2/flag_middle_ten_rep14_mode_reduction18/data.json'
assert hashlib.sha256(p.read_bytes()).hexdigest()=='cbd75c866c578ab6d90fc7d4e778649e5cad3bf242fadbd612fea9bd4745e77c'
d=json.loads(p.read_text())
for name,digest in d['dependencies'].items():assert hashlib.sha256((R/name).read_bytes()).hexdigest()==digest,name
rows=d['all343_single_mode_choices'];assert len(rows)==343
masks=[r.get('separator196',0) for r in rows]
keep=[r['mode_choice'] for r in rows if r['kind']=='RETAINED']
fail=[r['mode_choice'] for r in rows if r['kind']=='SINGLE_POINT_CAPACITY']
assert sum(bool(m) for m in masks)==315 and len(keep)==16 and len(fail)==12
vec=lambda xs:'!['+','.join(map(str,xs))+']'
lst=lambda xs:'['+','.join(map(str,xs))+']'
s='''import sl3_F_2.flag_middle_ten_static_ram_replacements18.DomainData
import sl3_F_2.flag_near5_exclusion18.OneModeSeparator
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

def modeSeparators14 : Fin 343 → ℕ := '''+vec(masks)+'''
def retainedModeChoices14 : List (Fin 343) := '''+lst(keep)+'''
def literalTarget196 : Tensor3 (Fin 4) (Fin 7) (Fin 7) :=
  fun k i j => bitF target196 (49*k.val+7*i.val+j.val)

def modeSeparatorGood14 (c : Fin 343) : Prop :=
  tensorFunctional (modeSeparators14 c) literalTarget196=1 ∧
    ∀ t : Fin 13,∀ j : Fin 7,
      ((domains14 (slotDomain14 c t)).basisMasks.all
        (fun b => decide (vec 7 b ⬝ᵥ separatorRow (modeSeparators14 c)
          (vec 4 (firstCodes 14 t).val) j=0)))=true
instance (c : Fin 343) : Decidable (modeSeparatorGood14 c) := by
  unfold modeSeparatorGood14
  infer_instance
end Sl3Rank.BinaryMinor.Rep14Domains
'''
(out/'ModeSeparatorData.lean').write_text(s)
for n in range(22):
 lo=16*n;hi=min(343,lo+16)
 s=f'''import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorData
namespace Sl3Rank.BinaryMinor.Rep14Domains
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000
theorem mode_separator_good_{n:02d} : ∀ c : Fin 343,{lo}≤c.val → c.val<{hi} →
    modeSeparators14 c≠0 → modeSeparatorGood14 c := by decide +kernel
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.mode_separator_good_{n:02d}
'''
 (out/f'ModeSeparatorCheck{n:02d}.lean').write_text(s)
print('315 one-mode separators;22 kernel check chunks')
