"""Chunked structural key projection plus generic checked numeral lookup."""
from pathlib import Path
import importlib.util,hashlib,re
ROOT=Path(__file__).resolve().parents[2]
OLD=ROOT/'code/sl3_F_2/generate_sem12_symbolic_actual_key_adapter_lean.py'
OLD_SHA='c0a353617f46afcaf055628aeb2d77bc0941988f73ef90af1cb8a562f78da604'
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
 spec=importlib.util.spec_from_file_location('preserved_symbolic_key_generation',OLD)
 m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);result=m.export()
 olddata=result.pop('SymbolicKeyData.lean');result.pop('Family3SymbolicAdapter.lean');result.pop('FourFamilies.lean')
 result['SymbolicKeyProjection.lean']=olddata.split('theorem symbolic_multiple_key_codes')[0]+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_multiple_minor_all_keys\n'
 for b in range(54):
  keys=[tuple(map(int,x))for x in re.findall(r'\((\d+),(\d+),(\d+)\)',result[f'SymbolicKeysChunk{b:02d}.lean'])]
  assert len(keys)==(64 if b<53 else 34)
  codes=[(i*27+a)*27+c for i,a,c in keys];literal='['+','.join(map(str,codes))+']'
  text=f'import sl3_F_2.{NAME}.SymbolicKeysChunk{b:02d}\n'+HEAD+f'''def symbolicMultipleCodesChunk{b:02d} : List ℕ := {literal}

theorem symbolic_code_chunk{b:02d} :
    symbolicMultipleKeysChunk{b:02d}.map (fun k => keyCode k.1 k.2.1 k.2.2)=symbolicMultipleCodesChunk{b:02d} := by rfl
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.symbolic_code_chunk{b:02d}\n'
  result[f'SymbolicCodeChunk{b:02d}.lean']=text
 text=f'import sl3_F_2.{NAME}.SymbolicKeyProjection\n'+'\n'.join(f'import sl3_F_2.{NAME}.SymbolicCodeChunk{b:02d}'for b in range(54))+'\n'+HEAD
 text+='def symbolicMultipleCodes : List ℕ := '+'++'.join(f'symbolicMultipleCodesChunk{b:02d}'for b in range(54))+'\n\n'
 text+='''theorem symbolic_key_code_list :
    symbolicMultipleKeys.map (fun k => keyCode k.1 k.2.1 k.2.2)=symbolicMultipleCodes := by
  simp only [symbolicMultipleKeys,List.map_append,'''+','.join(f'symbolic_code_chunk{b:02d}'for b in range(54))+''',symbolicMultipleCodes]

theorem symbolic_codes_packed : packDigits 32768 symbolicMultipleCodes=familyPackedKeys 3 := by
  decide +kernel

theorem symbolic_codes_bounded : symbolicMultipleCodes.all (fun n=>decide(n<32768))=true := by
  decide +kernel

theorem symbolic_codes_original_lookup (i : ℕ) :
    symbolicMultipleCodes.getD i 0=(familyKeyCodes 3).getD i 0 := by
  have h:=packDigits_lookup 32768 (by decide) symbolicMultipleCodes
    (fun x hx => of_decide_eq_true (List.all_eq_true.1 symbolic_codes_bounded x hx)) i
  rw [symbolic_codes_packed] at h
  exact h.symm.trans (packed_family_lookup_eq 3 i)
'''+TAIL+''.join('#print axioms Sl3Rank.Sl3.Sem12FamilyCover.'+n+'\n'for n in ['symbolic_key_code_list','symbolic_codes_packed','symbolic_codes_bounded','symbolic_codes_original_lookup'])
 result['SymbolicPackedCodeData.lean']=text
 text=f'import sl3_F_2.{NAME}.SymbolicKeyCore\nimport sl3_F_2.{NAME}.SymbolicPackedCodeData\n'+HEAD+'''theorem actual_family3_key_codes_packed (m : Fin 3426) :
    keyCode (actualFamily3Key m).1 (actualFamily3Key m).2.1 (actualFamily3Key m).2.2=
      (familyKeyCodes 3).getD m.val 0 := by
  have hk : actualFamily3Key m=symbolicMultipleKeys.getD m.val (0,0,0) := by
    change (multiple_minor_case_list.get _).key=_
    rw [original_case_key_getD,actual_multiple_minor_all_keys]
  have hmap : (symbolicMultipleKeys.map (fun k => keyCode k.1 k.2.1 k.2.2)).getD m.val 0=
      keyCode (symbolicMultipleKeys.getD m.val (0,0,0)).1
        (symbolicMultipleKeys.getD m.val (0,0,0)).2.1
        (symbolicMultipleKeys.getD m.val (0,0,0)).2.2 :=
    List.getD_map (d:=(0,0,0)) (fun k : CaseKey => keyCode k.1 k.2.1 k.2.2)
  have hc:=(congrArg (fun k : CaseKey => keyCode k.1 k.2.1 k.2.2) hk).trans hmap.symm
  rw [symbolic_key_code_list] at hc
  exact hc.trans (symbolic_codes_original_lookup m.val)

theorem actual_family3_original_raw_obstructions_packed : FamilyOriginalRawObstructions 3 :=
  actual_family_obstructions_of_checked_key_map 3 actualFamily3Key rfl
    actual_family3_key_codes_packed actualFamily3Key_obstruction
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family3_key_codes_packed\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family3_original_raw_obstructions_packed\n'
 result['Family3PackedAdapter.lean']=text
 text='\n'.join(f'import sl3_F_2.{NAME}.Family{f}Adapter'for f in range(3))+f'\nimport sl3_F_2.{NAME}.Family3PackedAdapter\n'+HEAD+'''theorem four_completed_actual_families (f : Fin 4) :
    FamilyOriginalRawObstructions ⟨f.val,by have h:=f.isLt;omega⟩ := by
  fin_cases f
  · exact actual_family0_original_raw_obstructions
  · exact actual_family1_original_raw_obstructions
  · exact actual_family2_original_raw_obstructions
  · exact actual_family3_original_raw_obstructions_packed
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.four_completed_actual_families\n'
 result['FourFamilies.lean']=text
 assert hashlib.sha256(OLD.read_bytes()).hexdigest()==OLD_SHA
 return result
