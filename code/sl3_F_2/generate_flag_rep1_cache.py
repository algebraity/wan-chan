#!/usr/bin/env python3
"""Transparent packed-ID exact separator data for actual representative1.
All finite semantic claims remain separate Lean kernel checks after decoding.
"""
from pathlib import Path
import argparse
from flag_rep1_inputs import build
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep1_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True);d=build();B=153;N=2560;F=18498;P=256;T=130
assert (len(d['bases']),len(d['separator_rows']),len(d['separator_facts']),len(d['separator_pool']),len(d['retained']))==(B,N,F,P,T)
vec=lambda xs:'!['+','.join(map(str,xs))+']';cube=lambda xs:vec([vec([vec(xs[49*a+7*b:49*a+7*b+7])for b in range(7)])for a in range(7)])
ns='Sl3Rank.BinaryMinor.Rep1';pre='sl3_F_2.flag_middle_ten_rep1_mode_reduction18.'
head='import '+pre+'DomainData\nimport sl3_F_2.flag_near5_exclusion18.CachedSeparators\nnamespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
import subprocess,sys
subprocess.run([sys.executable,str(R/'code/sl3_F_2/generate_flag_pair_cache_packed.py'),'--case','1','--output',str(out),'--file','CacheData','--namespace',''],check=True)
im='import '+pre+'CacheData\nnamespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range(80):
 (out/f'RowCheck{k:02}.lean').write_text(im+f'''theorem row_good_{k:02} : ∀ i : Fin 32,(separatorRows ⟨{32*k}+i.val,by omega⟩).good separatorPool := by decide +kernel
end {ns}
#print axioms {ns}.row_good_{k:02}
''')
for k in range(145):
 n=min(128,F-128*k)
 (out/f'FactCheck{k:03}.lean').write_text(im+f'''theorem fact_good_{k:03} : ∀ i : Fin {n},(separatorFacts ⟨{128*k}+i.val,by omega⟩).good separatorRows bases := by decide +kernel
end {ns}
#print axioms {ns}.fact_good_{k:03}
''')
for k in range(130):
 (out/f'PairRow{k:03}.lean').write_text(im+f'''theorem pair_row_link_{k:03} : ∀ j : Fin 130,∀ h : (pairMask {k} j).val<256,∀ t : Fin 13,
 factLinks (pairFacts {k} j t) ⟨(pairMask {k} j).val,h⟩ (firstCodes 1 t) (retainedBasis {k} t) (retainedBasis j t) := by decide +kernel
end {ns}
#print axioms {ns}.pair_row_link_{k:03}
''')
(out/'TargetCheck.lean').write_text(im+'''theorem all_targets : ∀ h : Fin 256,tensorFunctional (separatorPool h) (tau.map R Q Q)=1 := by decide +kernel
end '''+ns+'\n#print axioms '+ns+'.all_targets\n')
print('Packed cache:2560 matrices/18498 basis facts/16164 negative pair bindings; no native premises')
