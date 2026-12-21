"""Exact finite key maps from completed actual collections to the seven-family catalogue.

Each64-index block is kernel checked; a generic modular block cover proves no
family index is omitted. Actual source theorems keep the same original factors.
"""
SIZES=[896,1018,924,3426,2240,384,76]
INFO=[
 ('sl3_F_2.semisimple_minimal12_point6_count_cover18.CommonPointActual','commonPointRawKey m','all896_actual_original_raw_common_point_cases_impossible m hr D hD e hc'),
 ('sl3_F_2.semisimple_minimal12_point6_linear_compatible_targets18.Main','(checkedCompatibleLinearCases m).key','all1018_compatible_linear_actual_raw_impossible m D e hc'),
 ('sl3_F_2.semisimple_minimal12_point6_single_minor_targets18.Actual','(checkedActualSingleMinorCases m).key','all924_single_minor_actual_original_raw_impossible m D e hc'),
 ('sl3_F_2.semisimple_minimal12_point6_multiple_minor_actual_targets18.Main','(checkedMultipleMinorActualCases m).key','all3426_multiple_minor_actual_original_raw_impossible m D e hc'),
 ('sl3_F_2.semisimple_minimal12_point6_multi_round_direct_stage_targets18.Main','(checkedMultiRoundDirectCases m).key','all2240_multi_round_direct_actual_original_raw_impossible m D e hc'),
 ('sl3_F_2.semisimple_minimal12_point6_augmented_direct_stage_targets18.Main','(checkedAugmentedDirectCases m).key','all384_augmented_direct_actual_original_raw_impossible m hr D hD e hc'),
 ('sl3_F_2.semisimple_minimal12_point6_forced_zero_direct_stage_targets18.Main','(checkedForcedZeroCases m).key','all76_forced_zero_actual_original_raw_impossible m hr D hD e hc')]
NAME='semisimple_minimal12_point6_actual_family_key_adapters18'
HEADER='''
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'
def export(families=(0,1,2,3)):
 result={}
 for f in families:
  assert 0<=f<7;n=SIZES[f];blocks=(n+63)//64;module,keys,actual=INFO[f]
  types='import '+module+'\nimport sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.ActualGlue\n'+HEADER
  types+=f'''def actualFamily{f}Key (m : Fin {n}) : CaseKey := {keys}

theorem actualFamily{f}Key_obstruction (m : Fin {n}) :
    ActualRawKeyObstruction (actualFamily{f}Key m) := by
  intro r hr D hD e hc
  exact {actual}
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actualFamily{f}Key_obstruction\n'
  result[f'Family{f}Types.lean']=types
  for b in range(blocks):
   source=f'import sl3_F_2.{NAME}.Family{f}Types\n'+HEADER
   source+=f'''theorem actual_family{f}_key_block{b:02d} : ∀ j : Fin 64,
    let m:=familyChunkIndex {n} (by decide) {b} j
    packedDigit 32768 (familyPackedKeys {f}) m.val=
      keyCode (actualFamily{f}Key m).1 (actualFamily{f}Key m).2.1 (actualFamily{f}Key m).2.2 := by
  decide +kernel
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family{f}_key_block{b:02d}\n'
   result[f'Family{f}Block{b:02d}.lean']=source
  source='\n'.join(f'import sl3_F_2.{NAME}.Family{f}Block{b:02d}'for b in range(blocks))+HEADER
  source+=f'''theorem actual_family{f}_key_codes : ∀ m : Fin {n},
    keyCode (actualFamily{f}Key m).1 (actualFamily{f}Key m).2.1 (actualFamily{f}Key m).2.2=
      (familyKeyCodes {f}).getD m.val 0 := by
  have hblocks : ∀ block : Fin {blocks},∀ j : Fin 64,
      let m:=familyChunkIndex {n} (by decide) block.val j
      packedDigit 32768 (familyPackedKeys {f}) m.val=
        keyCode (actualFamily{f}Key m).1 (actualFamily{f}Key m).2.1 (actualFamily{f}Key m).2.2 := by
    intro block
    fin_cases block
'''+''.join(f'    · exact actual_family{f}_key_block{b:02d}\n'for b in range(blocks))+f'''  have h:=all_family_indices_of_checked_chunks (n:={n}) (blocks:={blocks}) (by decide) (by decide)
    (fun m => packedDigit 32768 (familyPackedKeys {f}) m.val=
      keyCode (actualFamily{f}Key m).1 (actualFamily{f}Key m).2.1 (actualFamily{f}Key m).2.2) hblocks
  intro m
  exact (h m).symm.trans (packed_family_lookup_eq {f} m.val)

theorem actual_family{f}_original_raw_obstructions : FamilyOriginalRawObstructions {f} :=
  actual_family_obstructions_of_checked_key_map {f} actualFamily{f}Key rfl
    actual_family{f}_key_codes actualFamily{f}Key_obstruction
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family{f}_key_codes\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family{f}_original_raw_obstructions\n'
  result[f'Family{f}Adapter.lean']=source
 return result
if __name__=='__main__':
 import argparse
 from pathlib import Path
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--families',default='0,1,2,3');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,a.families.split(',')))).items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)
