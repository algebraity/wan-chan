#!/usr/bin/env python3
"""Export literal shared separator checks and exact occurrence links for case26."""
from pathlib import Path
import argparse,json
from flag_rep26_inputs import build
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep26_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True);d=build()
ln=lambda xs:'['+','.join(map(str,xs))+']';vec=lambda xs:'!['+','.join(map(str,xs))+']';cube=lambda xs:vec([vec([vec(xs[49*a+7*b:49*a+7*b+7])for b in range(7)])for a in range(7)])
ns='Sl3Rank.BinaryMinor.Rep26';head='''import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainData
import sl3_F_2.flag_near5_exclusion18.CachedSeparators
namespace '''+ns+'''
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
'''
import subprocess,sys
subprocess.run([sys.executable,str(R/'code/sl3_F_2/generate_flag_pair_cache_packed.py'),'--case','26','--output',str(out),'--file','CacheData','--namespace',''],check=True)
im='import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.CacheData\nnamespace '+ns+'\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range(48):
 hi=min(1530,32*k+32)
 (out/f'RowCheck{k:02}.lean').write_text(im+f'''theorem row_good_{k:02} : ∀ i : Fin 1530, {32*k} ≤ i.val → i.val < {hi} → (separatorRows i).good separatorPool := by decide +kernel
end {ns}
#print axioms {ns}.row_good_{k:02}
''')
for k in range(99):
 count=min(128,12645-128*k)
 (out/f'LocalFactCheck{k:02}.lean').write_text(im+f'''theorem fact_local_good_{k:02} : ∀ i : Fin {count},
 (separatorFacts ⟨{128*k}+i.val,by omega⟩).good separatorRows bases := by decide +kernel
end {ns}
#print axioms {ns}.fact_local_good_{k:02}
''')
for a in range(7):
 (out/f'ModeLink{a}.lean').write_text(im.replace('namespace '+ns+'\n','namespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\n')+f'''theorem mode_link_{a} : ∀ b c : Fin 7,modeLinear {a} b c=true → ∀ t : Fin 13,
 factLinks (modeFacts {a} b c t) (modeMask {a} b c) (firstCodes 26 t)
 (domainBasis (slotIndex {a} b c t)) (domainBasis (baseIndex t)) := by decide +kernel
end {ns}
#print axioms {ns}.mode_link_{a}
''')
for k in range(104):
 (out/f'PairRow{k:03}.lean').write_text(im.replace('namespace '+ns+'\n','namespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\n')+f'''theorem pair_row_link_{k:03} : ∀ j : Fin 104,∀ h : (pairMask {k} j).val<260,∀ t : Fin 13,
 factLinks (pairFacts {k} j t) ⟨(pairMask {k} j).val,h⟩ (firstCodes 26 t) (retainedBasis {k} t) (retainedBasis j t) := by decide +kernel
end {ns}
#print axioms {ns}.pair_row_link_{k:03}
''')
(out/'TargetCheck.lean').write_text(im+'''open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
 theorem all_targets : ∀ h : Fin 260,tensorFunctional (separatorPool h) (tau.map R Q Q)=1 := by decide +kernel
end '''+ns+'\n#print axioms '+ns+'.all_targets\n')
print('1530matrix rows,12645 basis-pair facts,28mode +10776negative-pair occurrence checks')
