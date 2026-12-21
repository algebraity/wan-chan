#!/usr/bin/env python3
"""Export complete necessary separator facts with transparent balanced lookup."""
from pathlib import Path
import argparse,subprocess,sys
from flag_rep5_inputs import build
R=Path(__file__).resolve().parents[2];ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep5_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
d=build();N=6358;F=54108;P=583;T=248
assert (len(d['separator_rows']),len(d['separator_facts']),len(d['separator_pool']),len(d['retained']))==(N,F,P,T)
subprocess.run([sys.executable,str(R/'code/sl3_F_2/generate_flag_rep5_cache_packed.py'),'--case','5','--output',str(out),'--file','CacheData','--namespace',''],check=True)
ns='Sl3Rank.BinaryMinor.Rep5';im='import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.CacheData\nnamespace '+ns+'\nopen Matrix Finset Bits Sl3 Sl3.FlagTenCodes\nset_option maxHeartbeats 64000000\nset_option maxRecDepth 100000\n'
for k in range((N+31)//32):
 n=min(32,N-32*k)
 (out/f'RowCheck{k:03}.lean').write_text(im+f'''theorem row_good_{k:03} : ∀ i : Fin {n},(separatorRows ⟨{32*k}+i.val,by omega⟩).good separatorPool := by decide +kernel
end {ns}
#print axioms {ns}.row_good_{k:03}
''')
for k in range((F+127)//128):
 n=min(128,F-128*k)
 (out/f'FactCheck{k:03}.lean').write_text(im+f'''theorem fact_good_{k:03} : ∀ i : Fin {n},(separatorFacts ⟨{128*k}+i.val,by omega⟩).good separatorRows bases := by decide +kernel
end {ns}
#print axioms {ns}.fact_good_{k:03}
''')
for k in range(7):
 (out/f'ModeLink{k}.lean').write_text(im+f'''theorem mode_link_{k} : ∀ b c : Fin 7,modeLinear {k} b c=true → ∀ t : Fin 13,
 factLinks (modeFacts {k} b c t) (modeMask {k} b c) (firstCodes 5 t)
 (domainBasis (slotIndex {k} b c t)) (domainBasis (baseIndex t)) := by decide +kernel
end {ns}
#print axioms {ns}.mode_link_{k}
''')
for k in range(T):
 (out/f'PairRow{k:03}.lean').write_text(im.replace('CacheData','OccurrenceCodes')+f'''theorem pair_code_{k:03} : ∀ j : Fin 248,∀ t : Fin 13,pairLinkCode {k} j t=true := by decide +kernel

theorem pair_row_link_{k:03} : ∀ j : Fin 248,∀ h : (pairMask {k} j).val<583,∀ t : Fin 13,
 factLinks (pairFacts {k} j t) ⟨(pairMask {k} j).val,h⟩ (firstCodes 5 t)
 (retainedBasis {k} t) (retainedBasis j t) := by
 intro j h t
 exact pair_link_of_code {k} j h t (pair_code_{k:03} j t)
end {ns}
#print axioms {ns}.pair_row_link_{k:03}
''')
(out/'TargetCheck.lean').write_text(im+'''theorem all_targets : ∀ h : Fin 583,tensorFunctional (separatorPool h) (tau.map R Q Q)=1 := by decide +kernel
end '''+ns+'\n#print axioms '+ns+'.all_targets\n')
print('Complete case5 separator rows, basis facts and original occurrence bindings; no native premises.')
