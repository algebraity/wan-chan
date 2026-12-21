"""Recover only unfinished finite profile dispatches using kernel-proved literal arrays.

The unchanged original List-key lookup is the conclusion. Each cached Array is
kernel-proved to have exactly that original list of keys; no lookup is assumed.
"""
from pathlib import Path
import hashlib,importlib.util
ROOT=Path(__file__).resolve().parents[2]
ORIGINAL=ROOT/'code/sl3_F_2/generate_sem12_obstruction_family_cover_lean.py'
ORIGINAL_SHA='d8baa779d515e311148dbe92f2a0a82a8d0bd695b501c8fcd383ba1d523d4b98'
NAME='semisimple_minimal12_point6_family_cover_cached18'
def export():
 assert hashlib.sha256(ORIGINAL.read_bytes()).hexdigest()==ORIGINAL_SHA
 spec=importlib.util.spec_from_file_location('frozen_original_family_export',ORIGINAL);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);groups,_=m.load()
 code=lambda k:(k[0]*27+k[1])*27+k[2]
 vec=lambda xs:'!['+','.join(map(str,xs))+']';arr=lambda xs:'#['+','.join(map(str,xs))+']'
 head='''
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

''';tail='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'
 source='import sl3_F_2.semisimple_minimal12_point6_family_cover18.Data\n'+head
 source+='def familyKeyArrays : Fin 7 → Array ℕ := '+vec(arr(map(code,g))for g in groups)+'\n'
 source+='''
theorem familyKeyArrays_toList : ∀ f : Fin 7,(familyKeyArrays f).toList=familyKeyCodes f := by decide +kernel

theorem family_array_lookup_eq (f : Fin 7) (n : ℕ) :
    (familyKeyArrays f).getD n 0=(familyKeyCodes f).getD n 0 := by
  rw [← familyKeyArrays_toList f]
  simp only [List.getD_eq_getElem?_getD,Array.getD_eq_getD_getElem?,Array.getElem?_toList]

def CachedCheckedFamilyDispatch (i : Fin 40) (a c : Fin 27) : Prop :=
  isRepresentativePair i a c=true →
    dispatchIndex i a c<familySize (dispatchFamily i a c) ∧
    (familyKeyArrays (dispatchFamily i a c)).getD (dispatchIndex i a c) 0=keyCode i a c

instance cachedCheckedFamilyDispatchDecidable (i : Fin 40) (a c : Fin 27) :
    Decidable (CachedCheckedFamilyDispatch i a c) := by unfold CachedCheckedFamilyDispatch;infer_instance

theorem original_dispatch_of_cached (i : Fin 40) (a c : Fin 27)
    (h : CachedCheckedFamilyDispatch i a c) : CheckedFamilyDispatch i a c := by
  intro hrep
  have hm:=h hrep
  exact ⟨hm.1,(family_array_lookup_eq _ _).symm.trans hm.2⟩
'''+tail+'\n'.join('#print axioms Sl3Rank.Sl3.Sem12FamilyCover.'+n for n in ['familyKeyArrays_toList','family_array_lookup_eq','original_dispatch_of_cached'])+'\n'
 result={'ArrayKeys.lean':source}
 for i in range(2,40):
  source='import sl3_F_2.'+NAME+'.ArrayKeys\n'+head+f'''theorem family_dispatch_cached_{i:02d} : ∀ a c : Fin 27,CheckedFamilyDispatch {i} a c := by
  have h : ∀ a c : Fin 27,CachedCheckedFamilyDispatch {i} a c := by decide +kernel
  intro a c
  exact original_dispatch_of_cached {i} a c (h a c)
'''+tail+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.family_dispatch_cached_{i:02d}\n'
  result[f'Chunk{i:02d}.lean']=source
 source='\n'.join('import sl3_F_2.'+('semisimple_minimal12_point6_family_cover18'if i<2 else NAME)+f'.Chunk{i:02d}'for i in range(40))+head+'''theorem all_family_dispatches_cached : ∀ i : Fin 40,∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro i
  fin_cases i
'''+''.join('  · exact family_dispatch_'+('cached_'if i>=2 else'')+f'{i:02d}\n'for i in range(40))+'''
theorem every_representative_in_named_family_cached (i : Fin 40) (a c : Fin 27)
    (hrep : isRepresentativePair i a c=true) :
    ∃ (family : Fin 7) (m : Fin (familySize family)),
      (familyKeyCodes family).getD m.val 0=keyCode i a c := by
  have h:=all_family_dispatches_cached i a c hrep
  exact ⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩
'''+tail+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_dispatches_cached\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_representative_in_named_family_cached\n'
 result['Main.lean']=source
 return result
