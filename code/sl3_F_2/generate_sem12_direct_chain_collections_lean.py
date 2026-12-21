"""Small authenticated metadata chunks for complete original minor-chain families."""
from pathlib import Path

def export(cases,mapping,augmented=False,chunk_size=64):
 count=len(cases);tag='AugmentedDirect'if augmented else'MultiRoundDirect';low='augmented_direct'if augmented else'multi_round_direct'
 name='semisimple_minimal12_point6_'+('augmented_direct_stage_targets18'if augmented else'multi_round_direct_stage_targets18')
 cls='OriginalAugmentedMinorChainTarget'if augmented else'OriginalMinorChainTarget'
 bridge='AugmentedActual'if augmented else'AlgebraicActual'
 imports='import sl3_F_2.semisimple_minimal12_point6_count_cover18.'+bridge+'\n'
 head='''\nnamespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000
\n'''
 tail='\nend Sl3Rank.Sl3.Sem12ProfileCounts\n'
 shared=imports+head+f'''structure Checked{tag}Case where
  key : Fin 40 × Fin 27 × Fin 27
  leaf : {cls}
  good : leaf.good
  profiles_eq : leaf.profiles=canonicalProfile key.1
  left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2
  right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2
  target_eq : leaf.target=canonicalTargetCode
'''
 if augmented:shared+='''  point_eq : leaf.point=canonicalPairPoint key.2.1
  same_point : canonicalPairPoint key.2.1=canonicalPairPoint key.2.2
  middle_count : 2≤(profileMiddleSupport (canonicalProfile key.1) (canonicalPairPointCoordinates key.2.1)).card
  slots_zero : ∀ k,bitF (canonicalProfile key.1 (leaf.slots k)) 2=0
'''
 if augmented:
  shared+=f'''
theorem checked_{low}_actual_raw_impossible (s : Checked{tag}Case)
    {{r : ℕ}} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (hc : CanonicalOriginalRawCase D e s.key.1 s.key.2.1 s.key.2.2) : False := by
  exact augmented_minor_target_actual_original_raw_impossible s.leaf s.good hr D hD e
    s.key.1 s.key.2.1 s.key.2.2 s.profiles_eq s.left_eq s.right_eq s.target_eq
    s.point_eq s.same_point s.middle_count s.slots_zero hc
'''
 else:
  shared+=f'''
theorem checked_{low}_actual_raw_impossible (s : Checked{tag}Case)
    {{r : ℕ}} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e s.key.1 s.key.2.1 s.key.2.2) : False := by
  exact multi_round_minor_target_actual_original_raw_impossible s.leaf s.good D e
    s.key.1 s.key.2.1 s.key.2.2 s.profiles_eq s.left_eq s.right_eq s.target_eq hc
'''
 shared+=tail+'#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.checked_'+low+'_actual_raw_impossible\n'
 result={'CollectionTypes.lean':shared};chunks=[]
 for n,offset in enumerate(range(0,count,chunk_size)):
  cases_chunk=cases[offset:offset+chunk_size];entries=[];imps=['import sl3_F_2.'+name+'.CollectionTypes']
  for case in cases_chunk:
   p=mapping[case];imps.append('import '+'.'.join(p.relative_to('lean').with_suffix('').parts))
   leaf=('augmentedMinor_'if augmented else'multiRoundMinor_')+'_'.join(map(str,case))
   entries.append('⟨('+','.join(map(str,case))+'),'+leaf+','+leaf+'_good,'+
     'by decide +kernel,by decide +kernel,by decide +kernel,rfl'+
     (',by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel'if augmented else'')+'⟩')
  chunk=f'{low}_chunk{n:02d}';chunks.append(chunk)
  result[f'CollectionChunk{n:02d}.lean']='\n'.join(imps)+head+f'def {chunk} : List Checked{tag}Case :=\n  ['+',\n    '.join(entries)+']\n'+f'\ntheorem {chunk}_length : {chunk}.length={len(entries)} := by decide +kernel\n'+tail+'#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.'+chunk+'_length\n'
 main='\n'.join('import sl3_F_2.'+name+f'.CollectionChunk{n:02d}'for n in range(len(chunks)))+head
 main+=f'def {low}_case_list : List Checked{tag}Case := '+('++'.join(chunks))+'\n'
 main+=f'''\ntheorem {low}_case_list_length : {low}_case_list.length={count} := by
  simp only [{low}_case_list,List.length_append,{','.join(c+'_length'for c in chunks)}]
\ndef checked{tag}Cases (m : Fin {count}) : Checked{tag}Case :=
  {low}_case_list.get ⟨m.val,by rw [{low}_case_list_length];exact m.isLt⟩
\ntheorem all_{low}_good (m : Fin {count}) : (checked{tag}Cases m).leaf.good :=
  (checked{tag}Cases m).good
'''
 if augmented:
  main+=f'''\ntheorem all{count}_{low}_actual_original_raw_impossible (m : Fin {count})
    {{r : ℕ}} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (checked{tag}Cases m).key.1
      (checked{tag}Cases m).key.2.1 (checked{tag}Cases m).key.2.2) : False := by
  exact checked_{low}_actual_raw_impossible (checked{tag}Cases m) hr D hD e hc
'''
 else:
  main+=f'''\ntheorem all{count}_{low}_actual_original_raw_impossible (m : Fin {count})
    {{r : ℕ}} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (checked{tag}Cases m).key.1
      (checked{tag}Cases m).key.2.1 (checked{tag}Cases m).key.2.2) : False := by
  exact checked_{low}_actual_raw_impossible (checked{tag}Cases m) D e hc
'''
 main+=tail+'\n'.join('#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.'+n for n in [low+'_case_list_length','all_'+low+'_good','all'+str(count)+'_'+low+'_actual_original_raw_impossible'])+'\n'
 result['Main.lean']=main
 return result
