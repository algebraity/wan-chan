"""Small literal equalities and append congruence avoid giant conversion proofs."""
from pathlib import Path
import hashlib,importlib.util,re
ROOT=Path(__file__).resolve().parents[2]
OLD=ROOT/'code/sl3_F_2/generate_sem12_isolated_packed_key_recovery_lean.py'
OLD_SHA='d2c1a1751f8866197a85923cad45ed74b25dbb953064f9291f9661bf7bd86e72'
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
 spec=importlib.util.spec_from_file_location('frozen_isolated_key_generation',OLD);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 result=m.export();data=result.pop('SymbolicPackedCodeProof.lean');adapter=result.pop('Family3IsolatedPackedAdapter.lean');four=result.pop('FourFamiliesIsolated.lean')
 plain=f'import sl3_F_2.{NAME}.SymbolicPlainPackedCodeData\n'+HEAD
 for b in range(54):
  s=result[f'SymbolicCodeChunk{b:02d}.lean'];literal=re.search(r'def symbolicMultipleCodesChunk\d+ : List ℕ := (\[[^]]*\])',s)[1]
  plain+=f'def symbolicPlainCodesChunk{b:02d} : List ℕ := {literal}\n'
 plain+='\ndef symbolicPlainCodesFromChunks : List ℕ := '+'++'.join(f'symbolicPlainCodesChunk{b:02d}'for b in range(54))+'\n\n'
 plain+='''theorem symbolic_plain_chunk_codes : symbolicPlainCodesFromChunks=symbolicPlainMultipleCodes := by
  decide +kernel

theorem symbolic_plain_chunk_lookup (i : ℕ) :
    symbolicPlainCodesFromChunks.getD i 0=(familyKeyCodes 3).getD i 0 := by
  rw [symbolic_plain_chunk_codes]
  exact symbolic_plain_codes_original_lookup i
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.symbolic_plain_chunk_codes\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.symbolic_plain_chunk_lookup\n'
 result['SymbolicPlainCodeChunks.lean']=plain
 for b in range(54):
  s=f'import sl3_F_2.{NAME}.SymbolicCodeChunk{b:02d}\nimport sl3_F_2.{NAME}.SymbolicPlainCodeChunks\n'+HEAD
  s+=f'theorem symbolic_code_congruence{b:02d} : symbolicMultipleCodesChunk{b:02d}=symbolicPlainCodesChunk{b:02d} := by rfl\n'
  s+=TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.symbolic_code_congruence{b:02d}\n';result[f'SymbolicCodeCongruence{b:02d}.lean']=s
 data=data[:data.index('theorem symbolic_codes_plain :')]
 data='\n'.join(f'import sl3_F_2.{NAME}.SymbolicCodeCongruence{b:02d}'for b in range(54))+'\n'+data
 proof='symbolic_code_congruence00'
 for b in range(1,54):proof=f'(congrArg₂ List.append {proof} symbolic_code_congruence{b:02d})'
 data+='''theorem symbolic_codes_plain_chunks : symbolicMultipleCodes=symbolicPlainCodesFromChunks := by
  unfold symbolicMultipleCodes symbolicPlainCodesFromChunks
  exact '''+proof+'''

theorem symbolic_codes_original_lookup (i : ℕ) :
    symbolicMultipleCodes.getD i 0=(familyKeyCodes 3).getD i 0 := by
  rw [symbolic_codes_plain_chunks]
  exact symbolic_plain_chunk_lookup i
'''+TAIL+''.join('#print axioms Sl3Rank.Sl3.Sem12FamilyCover.'+n+'\n'for n in ['symbolic_key_code_list','symbolic_codes_plain_chunks','symbolic_codes_original_lookup'])
 result['SymbolicCongruentCodeProof.lean']=data
 result['KeyMapGetD.lean']='import Mathlib.Tactic\n'+HEAD.replace('open Matrix Finset Bits Sem12ProfileCounts\n','')+"""theorem original_list_getD_map {α β : Type*} {l : List α} {d : α} {n : ℕ}
+    (f : α → β) : (l.map f).getD n (f d)=f (l.getD n d) := by
+  simp only [List.getD_eq_getElem?_getD,List.getElem?_map,Option.getD_map]
+""".replace('\n+','\n')+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.original_list_getD_map\n'
 result['Family3CongruentPackedAdapter.lean']=f'import sl3_F_2.{NAME}.KeyMapGetD\n'+adapter.replace('.SymbolicPackedCodeProof','.SymbolicCongruentCodeProof').replace('List.getD_map','original_list_getD_map')
 result['FourFamiliesCongruent.lean']=four.replace('.Family3IsolatedPackedAdapter','.Family3CongruentPackedAdapter')
 assert hashlib.sha256(OLD.read_bytes()).hexdigest()==OLD_SHA
 return result
