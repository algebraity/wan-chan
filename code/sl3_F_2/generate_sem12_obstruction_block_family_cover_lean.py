"""Complete only unfinished profiles17--39 in bounded three-row blocks.

Reuse original Data/Array equality and17completed profile proofs without edits.
Every block proves the original cached property; a generic3x9cover suppliesall27rows.
"""
NAME='semisimple_minimal12_point6_family_cover_blocks18'
HEAD='''
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'
def export():
 core='import sl3_F_2.semisimple_minimal12_point6_family_cover_cached18.ArrayKeys\n'+HEAD+'''def firstInThreeRowBlock (b : Fin 9) (j : Fin 3) : Fin 27 :=
  ⟨3*b.val+j.val,by have hb:=b.isLt;have hj:=j.isLt;omega⟩

theorem original_profile_of_three_row_blocks (i : Fin 40)
    (h : ∀ b : Fin 9,∀ j : Fin 3,∀ c : Fin 27,
      CachedCheckedFamilyDispatch i (firstInThreeRowBlock b j) c) :
    ∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro a c
  let b : Fin 9:=⟨a.val/3,by have ha:=a.isLt;omega⟩
  let j : Fin 3:=⟨a.val%3,Nat.mod_lt _ (by decide)⟩
  have he : firstInThreeRowBlock b j=a := by
    apply Fin.ext
    change 3*(a.val/3)+a.val%3=a.val
    omega
  apply original_dispatch_of_cached
  simpa only [he] using h b j c
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.original_profile_of_three_row_blocks\n'
 result={'Core.lean':core}
 for i in range(17,40):
  for b in range(9):
   source='import sl3_F_2.'+NAME+'.Core\n'+HEAD+f'''theorem family_dispatch_block_{i:02d}_{b} : ∀ j : Fin 3,∀ c : Fin 27,
    CachedCheckedFamilyDispatch {i} (firstInThreeRowBlock {b} j) c := by decide +kernel
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.family_dispatch_block_{i:02d}_{b}\n'
   result[f'RowBlock{i:02d}_{b}.lean']=source
  source='\n'.join(f'import sl3_F_2.{NAME}.RowBlock{i:02d}_{b}'for b in range(9))+HEAD+f'''theorem family_dispatch_blocked_{i:02d} : ∀ a c : Fin 27,CheckedFamilyDispatch {i} a c := by
  apply original_profile_of_three_row_blocks
  intro b
  fin_cases b
'''+''.join(f'  · exact family_dispatch_block_{i:02d}_{b}\n'for b in range(9))+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.family_dispatch_blocked_{i:02d}\n'
  result[f'Chunk{i:02d}.lean']=source
 source='\n'.join('import sl3_F_2.'+('semisimple_minimal12_point6_family_cover18'if i<2 else'semisimple_minimal12_point6_family_cover_cached18'if i<17 else NAME)+f'.Chunk{i:02d}'for i in range(40))+HEAD+'''theorem all_family_dispatches_blocked : ∀ i : Fin 40,∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro i
  fin_cases i
'''+''.join('  · exact family_dispatch_'+(''if i<2 else'cached_'if i<17 else'blocked_')+f'{i:02d}\n'for i in range(40))+'''
theorem every_representative_in_named_family_blocked (i : Fin 40) (a c : Fin 27)
    (hrep : isRepresentativePair i a c=true) :
    ∃ (family : Fin 7) (m : Fin (familySize family)),
      (familyKeyCodes family).getD m.val 0=keyCode i a c := by
  have h:=all_family_dispatches_blocked i a c hrep
  exact ⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_dispatches_blocked\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_representative_in_named_family_blocked\n'
 result['Main.lean']=source
 return result
