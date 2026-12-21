"""Keep finite arithmetic free of the full proof-bearing metadata imports."""
from pathlib import Path
import hashlib,importlib.util,re
ROOT=Path(__file__).resolve().parents[2]
OLD=ROOT/'code/sl3_F_2/generate_sem12_packed_symbolic_key_recovery_lean.py'
OLD_SHA='173c0281acf51710538c8e4723746b08c6a1bda54006d5135ad7e9f90db74f69'
NAME='semisimple_minimal12_point6_actual_family_key_adapters18'
HEAD='''
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'
def export():
 assert hashlib.sha256(OLD.read_bytes()).hexdigest()==OLD_SHA
 spec=importlib.util.spec_from_file_location('frozen_packed_key_generation',OLD);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 result=m.export();data=result.pop('SymbolicPackedCodeData.lean');adapter=result.pop('Family3PackedAdapter.lean');four=result.pop('FourFamilies.lean')
 codes=[]
 for b in range(54):
  s=result[f'SymbolicCodeChunk{b:02d}.lean'];codes+=list(map(int,re.search(r'def symbolicMultipleCodesChunk\d+ : List ℕ := \[([^]]*)\]',s)[1].split(',')))
 assert len(codes)==3426
 plain='import sl3_F_2.semisimple_minimal12_point6_family_cover_packed18.PackedData\n'+HEAD
 plain+='def symbolicPlainMultipleCodes : List ℕ := ['+','.join(map(str,codes))+']\n\n'
 plain+='''theorem symbolic_plain_codes_packed : packDigits 32768 symbolicPlainMultipleCodes=familyPackedKeys 3 := by
  decide +kernel

theorem symbolic_plain_codes_bounded : symbolicPlainMultipleCodes.all (fun n=>decide (n<32768))=true := by
  decide +kernel

theorem symbolic_plain_codes_original_lookup (i : ℕ) :
    symbolicPlainMultipleCodes.getD i 0=(familyKeyCodes 3).getD i 0 := by
  have h:=packDigits_lookup 32768 (by decide) symbolicPlainMultipleCodes
    (fun x hx => of_decide_eq_true (List.all_eq_true.1 symbolic_plain_codes_bounded x hx)) i
  rw [symbolic_plain_codes_packed] at h
  exact h.symm.trans (packed_family_lookup_eq 3 i)
'''+TAIL+''.join('#print axioms Sl3Rank.Sl3.Sem12FamilyCover.'+n+'\n'for n in ['symbolic_plain_codes_packed','symbolic_plain_codes_bounded','symbolic_plain_codes_original_lookup'])
 result['SymbolicPlainPackedCodeData.lean']=plain
 math=data[:data.index('theorem symbolic_codes_packed')]
 math='import sl3_F_2.'+NAME+'.SymbolicPlainPackedCodeData\n'+math
 math+='''theorem symbolic_codes_plain : symbolicMultipleCodes=symbolicPlainMultipleCodes := by rfl

theorem symbolic_codes_original_lookup (i : ℕ) :
    symbolicMultipleCodes.getD i 0=(familyKeyCodes 3).getD i 0 := by
  rw [symbolic_codes_plain]
  exact symbolic_plain_codes_original_lookup i
'''+TAIL+''.join('#print axioms Sl3Rank.Sl3.Sem12FamilyCover.'+n+'\n'for n in ['symbolic_key_code_list','symbolic_codes_plain','symbolic_codes_original_lookup'])
 result['SymbolicPackedCodeProof.lean']=math
 result['Family3IsolatedPackedAdapter.lean']=adapter.replace('.SymbolicPackedCodeData','.SymbolicPackedCodeProof')
 result['FourFamiliesIsolated.lean']=four.replace('.Family3PackedAdapter','.Family3IsolatedPackedAdapter')
 assert hashlib.sha256(OLD.read_bytes()).hexdigest()==OLD_SHA
 return result
