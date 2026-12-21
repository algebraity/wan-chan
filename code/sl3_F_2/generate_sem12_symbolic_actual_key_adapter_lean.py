"""Project the existing proof-bearing metadata to literal original keys.

Each chunk projection is definitional equality, and generic List map/get laws
preserve its same bounded index. No ordinary obstruction leaf is changed.
"""
from pathlib import Path
import re,hashlib,json
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point6_actual_family_key_adapters18'
META='semisimple_minimal12_point6_multiple_minor_actual_targets18'
HEADER='''
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'

def export():
 p=ROOT/'lean/sl3_F_2'/META/'verification.json'
 assert hashlib.sha256(p.read_bytes()).hexdigest()=='573aabec1b9bc64ad312fa335c3e006bd082351a4375779ad33cec848628069a'
 receipt=json.loads(p.read_text());pins=receipt['formal_source_hashes'];result={};allkeys=[]
 for b in range(54):
  p=ROOT/'lean/sl3_F_2'/META/f'CollectionChunk{b:02d}.lean'
  assert hashlib.sha256(p.read_bytes()).hexdigest()==pins[str(p.relative_to(ROOT))]
  keys=[tuple(map(int,m))for m in re.findall(r'⟨\((\d+),(\d+),(\d+)\),',p.read_text())]
  assert len(keys)==(64 if b<53 else 34);allkeys+=keys
  literal='['+','.join('('+','.join(map(str,k))+')'for k in keys)+']'
  text=f'import sl3_F_2.{META}.CollectionChunk{b:02d}\nimport sl3_F_2.{NAME}.Family3Types\n'+HEADER
  text+=f'''def symbolicMultipleKeysChunk{b:02d} : List CaseKey := {literal}

theorem actual_multiple_minor_chunk{b:02d}_keys :
    multiple_minor_chunk{b:02d}.map (fun s => s.key)=symbolicMultipleKeysChunk{b:02d} := by rfl
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_multiple_minor_chunk{b:02d}_keys\n'
  result[f'SymbolicKeysChunk{b:02d}.lean']=text
 assert len(allkeys)==len(set(allkeys))==3426
 core=f'import sl3_F_2.{NAME}.Family3Types\n'+HEADER+'''theorem original_case_key_getD (xs : List CheckedMultipleMinorActualCase) (i : Fin xs.length) :
    (xs.get i).key=(xs.map (fun s => s.key)).getD i.val (0,0,0) := by
  calc
    _=(xs.map (fun s => s.key))[i.val]'(by simpa using i.isLt) := by simp
    _=_ := List.getElem_eq_getD _
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.original_case_key_getD\n'
 result['SymbolicKeyCore.lean']=core
 text='\n'.join(f'import sl3_F_2.{NAME}.SymbolicKeysChunk{b:02d}'for b in range(54))+'\n'+HEADER
 text+='def symbolicMultipleKeys : List CaseKey := '+'++'.join(f'symbolicMultipleKeysChunk{b:02d}'for b in range(54))+'\n\n'
 text+='''theorem actual_multiple_minor_all_keys :
    multiple_minor_case_list.map (fun s => s.key)=symbolicMultipleKeys := by
  simp only [multiple_minor_case_list,List.map_append,'''+','.join(f'actual_multiple_minor_chunk{b:02d}_keys'for b in range(54))+''',symbolicMultipleKeys]

theorem symbolic_multiple_key_codes :
    symbolicMultipleKeys.map (fun k => keyCode k.1 k.2.1 k.2.2)=familyKeyCodes 3 := by
  decide +kernel
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_multiple_minor_all_keys\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.symbolic_multiple_key_codes\n'
 result['SymbolicKeyData.lean']=text
 text=f'import sl3_F_2.{NAME}.SymbolicKeyCore\nimport sl3_F_2.{NAME}.SymbolicKeyData\n'+HEADER+'''theorem actual_family3_key_codes_symbolic (m : Fin 3426) :
    keyCode (actualFamily3Key m).1 (actualFamily3Key m).2.1 (actualFamily3Key m).2.2=
      (familyKeyCodes 3).getD m.val 0 := by
  have hk : actualFamily3Key m=symbolicMultipleKeys.getD m.val (0,0,0) := by
    change (multiple_minor_case_list.get _).key=_
    rw [original_case_key_getD,actual_multiple_minor_all_keys]
  have hc:=congrArg (fun xs : List ℕ => xs.getD m.val 0) symbolic_multiple_key_codes
  rw [List.getD_map] at hc
  exact (congrArg (fun k : CaseKey => keyCode k.1 k.2.1 k.2.2) hk).trans hc

theorem actual_family3_original_raw_obstructions_symbolic : FamilyOriginalRawObstructions 3 :=
  actual_family_obstructions_of_checked_key_map 3 actualFamily3Key rfl
    actual_family3_key_codes_symbolic actualFamily3Key_obstruction
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family3_key_codes_symbolic\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family3_original_raw_obstructions_symbolic\n'
 result['Family3SymbolicAdapter.lean']=text
 text='\n'.join(f'import sl3_F_2.{NAME}.Family{f}Adapter'for f in range(3))+f'\nimport sl3_F_2.{NAME}.Family3SymbolicAdapter\n'+HEADER+'''theorem four_completed_actual_families (f : Fin 4) :
    FamilyOriginalRawObstructions ⟨f.val,by have h:=f.isLt;omega⟩ := by
  fin_cases f
  · exact actual_family0_original_raw_obstructions
  · exact actual_family1_original_raw_obstructions
  · exact actual_family2_original_raw_obstructions
  · exact actual_family3_original_raw_obstructions_symbolic
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.four_completed_actual_families\n'
 result['FourFamilies.lean']=text
 return result
