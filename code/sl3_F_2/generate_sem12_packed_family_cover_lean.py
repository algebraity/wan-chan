"""Exact finite lookup via kernel-checked base32768/base65536 numeral encodings.

Only profiles17--39 are new. All packed digits are proved equal to the original
List lookups by a generic theorem, with closed bounds and encoding identities.
"""
from pathlib import Path
import importlib.util,hashlib
ROOT=Path(__file__).resolve().parents[2];NAME='semisimple_minimal12_point6_family_cover_packed18'
ORIGINAL=ROOT/'code/sl3_F_2/generate_sem12_obstruction_family_cover_lean.py'
ORIGINAL_SHA='d8baa779d515e311148dbe92f2a0a82a8d0bd695b501c8fcd383ba1d523d4b98'
HEAD='''
namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'
def export():
 assert hashlib.sha256(ORIGINAL.read_bytes()).hexdigest()==ORIGINAL_SHA
 spec=importlib.util.spec_from_file_location('frozen_family_export',ORIGINAL);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);groups,_=m.load();code=lambda k:(k[0]*27+k[1])*27+k[2];lookup={k:10000*f+j for f,g in enumerate(groups)for j,k in enumerate(g)}
 vec=lambda xs:'!['+','.join(map(str,xs))+']'
 def pack(xs,bits):
  xs=list(xs);assert all(0<=x<1<<bits for x in xs)
  return '0x'+format(sum(x<<(bits*j)for j,x in enumerate(xs)),'x')
 core='''import Mathlib.Data.List.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Tactic

namespace Sl3Rank.Sl3.Sem12FamilyCover
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def packDigits (base : ℕ) : List ℕ → ℕ
  | []=>0
  | x::xs=>x+base*packDigits base xs

def packedDigit (base packed index : ℕ) : ℕ := packed/base^index%base

theorem packDigits_lookup (base : ℕ) (hb : 0<base) (xs : List ℕ)
    (hbound : ∀ x∈xs,x<base) (index : ℕ) :
    packedDigit base (packDigits base xs) index=xs.getD index 0 := by
  unfold packedDigit
  induction xs generalizing index with
  | nil => simp [packDigits]
  | cons x xs ih =>
    have hx : x<base:=hbound x (by simp)
    have hxs : ∀ y∈xs,y<base:=fun y hy=>hbound y (by simp only [List.mem_cons];exact Or.inr hy)
    cases index with
    | zero => simp [packDigits,Nat.add_mod,Nat.mod_eq_of_lt hx]
    | succ index =>
      change (x+base*packDigits base xs)/base^(index+1)%base=xs.getD index 0
      have hd : (x+base*packDigits base xs)/base=packDigits base xs := by
        rw [Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt hx]
        simp
      rw [Nat.pow_succ,Nat.mul_comm (base^index) base,← Nat.div_div_eq_div_mul,hd]
      exact ih hxs index

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.packDigits_lookup
'''
 data='import sl3_F_2.'+NAME+'.PackedLookup\nimport sl3_F_2.semisimple_minimal12_point6_family_cover18.Data\n'+HEAD
 data+='def familyPackedKeys : Fin 7 → ℕ := '+vec(pack(map(code,g),15)for g in groups)+'\n'
 data+='def familyPackedDispatch : Fin 40 → ℕ := '+vec(pack((lookup.get((i,a,c),0)for a in range(27)for c in range(27)),16)for i in range(40))+'\n'
 data+='''
theorem familyPackedKeys_eq : ∀ f : Fin 7,packDigits 32768 (familyKeyCodes f)=familyPackedKeys f := by decide +kernel

theorem familyPackedDispatch_eq : ∀ i : Fin 40,packDigits 65536 (familyDispatchRows i)=familyPackedDispatch i := by decide +kernel

theorem familyKeyCode_bounds : ∀ f : Fin 7,(familyKeyCodes f).all (fun n=>decide (n<32768))=true := by decide +kernel

theorem familyDispatchCode_bounds : ∀ i : Fin 40,(familyDispatchRows i).all (fun n=>decide (n<65536))=true := by decide +kernel

theorem packed_family_lookup_eq (f : Fin 7) (n : ℕ) :
    packedDigit 32768 (familyPackedKeys f) n=(familyKeyCodes f).getD n 0 := by
  rw [← familyPackedKeys_eq f]
  apply packDigits_lookup _ (by decide)
  intro x hx
  exact of_decide_eq_true (List.all_eq_true.1 (familyKeyCode_bounds f) x hx)

theorem packed_dispatch_lookup_eq (i : Fin 40) (n : ℕ) :
    packedDigit 65536 (familyPackedDispatch i) n=(familyDispatchRows i).getD n 0 := by
  rw [← familyPackedDispatch_eq i]
  apply packDigits_lookup _ (by decide)
  intro x hx
  exact of_decide_eq_true (List.all_eq_true.1 (familyDispatchCode_bounds i) x hx)

def packedDispatchCode (i : Fin 40) (a c : Fin 27) : ℕ :=
  packedDigit 65536 (familyPackedDispatch i) (a.val*27+c.val)

def packedDispatchFamily (i : Fin 40) (a c : Fin 27) : Fin 7 :=
  ⟨(packedDispatchCode i a c/10000)%7,Nat.mod_lt _ (by decide)⟩

def packedDispatchIndex (i : Fin 40) (a c : Fin 27) : ℕ := packedDispatchCode i a c%10000

def PackedCheckedFamilyDispatch (i : Fin 40) (a c : Fin 27) : Prop :=
  isRepresentativePair i a c=true →
    packedDispatchIndex i a c<familySize (packedDispatchFamily i a c) ∧
    packedDigit 32768 (familyPackedKeys (packedDispatchFamily i a c)) (packedDispatchIndex i a c)=keyCode i a c

instance packedCheckedFamilyDispatchDecidable (i : Fin 40) (a c : Fin 27) :
    Decidable (PackedCheckedFamilyDispatch i a c) := by unfold PackedCheckedFamilyDispatch;infer_instance

theorem packedDispatchCode_eq (i : Fin 40) (a c : Fin 27) : packedDispatchCode i a c=dispatchCode i a c :=
  packed_dispatch_lookup_eq i _

theorem packedDispatchFamily_eq (i : Fin 40) (a c : Fin 27) : packedDispatchFamily i a c=dispatchFamily i a c := by
  apply Fin.ext
  simp only [packedDispatchFamily,dispatchFamily,packedDispatchCode_eq]

theorem packedDispatchIndex_eq (i : Fin 40) (a c : Fin 27) : packedDispatchIndex i a c=dispatchIndex i a c := by
  simp only [packedDispatchIndex,dispatchIndex,packedDispatchCode_eq]

theorem original_dispatch_of_packed (i : Fin 40) (a c : Fin 27)
    (h : PackedCheckedFamilyDispatch i a c) : CheckedFamilyDispatch i a c := by
  intro hrep
  have hh:=h hrep
  simpa only [packedDispatchFamily_eq,packedDispatchIndex_eq,packed_family_lookup_eq] using hh
'''+TAIL+'\n'.join('#print axioms Sl3Rank.Sl3.Sem12FamilyCover.'+n for n in ['familyPackedKeys_eq','familyPackedDispatch_eq','familyKeyCode_bounds','familyDispatchCode_bounds','packed_family_lookup_eq','packed_dispatch_lookup_eq','packedDispatchCode_eq','packedDispatchFamily_eq','packedDispatchIndex_eq','original_dispatch_of_packed'])+'\n'
 result={'PackedLookup.lean':core,'PackedData.lean':data}
 for i in range(17,40):
  source='import sl3_F_2.'+NAME+'.PackedData\n'+HEAD+f'''theorem family_dispatch_packed_{i:02d} : ∀ a c : Fin 27,CheckedFamilyDispatch {i} a c := by
  have h : ∀ a c : Fin 27,PackedCheckedFamilyDispatch {i} a c := by decide +kernel
  intro a c
  exact original_dispatch_of_packed {i} a c (h a c)
'''+TAIL+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.family_dispatch_packed_{i:02d}\n'
  result[f'Chunk{i:02d}.lean']=source
 source='\n'.join('import sl3_F_2.'+('semisimple_minimal12_point6_family_cover18'if i<2 else'semisimple_minimal12_point6_family_cover_cached18'if i<17 else NAME)+f'.Chunk{i:02d}'for i in range(40))+HEAD+'''theorem all_family_dispatches_packed : ∀ i : Fin 40,∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro i
  fin_cases i
'''+''.join('  · exact family_dispatch_'+(''if i<2 else'cached_'if i<17 else'packed_')+f'{i:02d}\n'for i in range(40))+'''
theorem every_representative_in_named_family_packed (i : Fin 40) (a c : Fin 27)
    (hrep : isRepresentativePair i a c=true) :
    ∃ (family : Fin 7) (m : Fin (familySize family)),
      (familyKeyCodes family).getD m.val 0=keyCode i a c := by
  have h:=all_family_dispatches_packed i a c hrep
  exact ⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩
'''+TAIL+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_dispatches_packed\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_representative_in_named_family_packed\n';result['Main.lean']=source
 return result
