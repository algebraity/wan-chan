"""Unbounded original histogram inputs and complete bounded-digit reconstruction."""
from pathlib import Path
from itertools import product
import hashlib
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REF=ROOT/'lean/sl3_F_2/semisimple_minimal12_point_upper8_18'
PINS={'CountArithmeticCore.lean':'4abbdaa4e95660f60c0a67930ca309c629f7a7fd7b58a210b18fa6d8d1d1fa73','ActualCounts.lean':'d853bc657cbc09c32a5a6c0ca8ae1d5d344a260b0d8fc181bbc919472c6f7465'}
def export():
 for p,h in PINS.items():assert hashlib.sha256((REF/p).read_bytes()).hexdigest()==h,p
 old=(REF/'CountArithmeticCore.lean').read_text()
 definition=old[old.index('def HighWeightCounts'):old.index('\ntheorem six_small_special_cases')]
 definition=definition.replace('HighWeightCounts','SevenEightCounts').replace('(9≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14)', '(7≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) ∧\n  (n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14≤8)')
 specials=sorted((p for p in product(range(3),repeat=5)if sum(p)<=2),key=lambda p:(sum(p),p));assert len(specials)==21
 def cover_proof(prefix=(),indent='  '):
  if len(prefix)==5:
   return indent+'exact ⟨'+str(specials.index(prefix))+',by decide +kernel⟩\n'
  variable='abcde'[len(prefix)];remaining=2-sum(prefix)
  if remaining==0:
   return indent+f'have hcase_{variable} : {variable}=0 := by omega\n'+indent+f'subst {variable}\n'+cover_proof(prefix+(0,),indent)
  choices=range(remaining+1)
  text=indent+f'have hcase_{variable} : '+' ∨ '.join(variable+'='+str(v)for v in choices)+' := by omega\n'
  text+=indent+f'rcases hcase_{variable} with '+' | '.join('hcase_'+variable+str(v)for v in choices)+'\n'
  for v in choices:text+=indent+'· subst '+variable+'\n'+cover_proof(prefix+(v,),indent+'  ')
  return text
 arr=lambda xs:'!['+','.join(map(str,xs))+']'
 text='''import sl3_F_2.semisimple_minimal12_point_upper8_18.CountArithmeticCore

namespace Sl3Rank.Sem12SevenEightArithmetic
open Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

'''+definition+'''
private theorem scalar_seven_special_bound (k s : ℕ) (hk : 7≤k) (hs : k+2*s≤12) :
    s≤2 := by omega

theorem seven_eight_special_small (n : Fin 15 → ℕ)
    (hk : 7≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14)
    (h0 : n 2+n 3+n 6≤2) (h1 : n 2+n 11+n 14≤2)
    (h2 : n 4+n 9+n 14≤2) (h3 : n 6+n 9+n 12≤2)
    (h4 : n 5+n 8+n 14≤2) (h5 : n 6+n 8+n 13≤2) :
    n 2+n 6+n 8+n 9+n 14≤2 := by
  have hs : (n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14)+
      2*(n 2+n 6+n 8+n 9+n 14)≤12 := by
    calc
      _ = ((n 2+n 3+n 6)+(n 2+n 11+n 14))+
          (((n 4+n 9+n 14)+(n 6+n 9+n 12))+((n 5+n 8+n 14)+(n 6+n 8+n 13))) := by ring
      _ ≤ (2+2)+((2+2)+(2+2)) :=
        Nat.add_le_add (Nat.add_le_add h0 h1)
          (Nat.add_le_add (Nat.add_le_add h2 h3) (Nat.add_le_add h4 h5))
      _ = 12 := by decide
  exact scalar_seven_special_bound _ _ hk hs

private theorem complementary_even_five (n : Fin 15 → ℕ)
    (ht : n 0+n 1+n 2+n 3+n 4+n 5+n 6+n 7+n 8+n 9+n 10+n 11+n 12+n 13+n 14=12)
    (hk : 7≤n 3+n 4+n 5+n 6+n 11+n 12+n 13+n 14) :
    n 0≤5 ∧ n 1≤5 ∧ n 10≤5 := by omega

theorem seven_eight_small_caps (n : Fin 15 → ℕ) (h : SevenEightCounts n) :
    n 0≤5 ∧ n 1≤5 ∧ n 7≤2 ∧ n 10≤5 ∧
    n 3≤2 ∧ n 4≤2 ∧ n 5≤2 ∧ n 11≤2 ∧ n 12≤2 ∧ n 13≤2 ∧
    n 2+n 6+n 8+n 9+n 14≤2 := by
  rcases h with ⟨h0,hlo,hhi,'''+','.join('h'+str(i)for i in range(2,55))+'''⟩
  have he : n 0≤5 ∧ n 1≤5 ∧ n 10≤5 := complementary_even_five n h0 hlo
  exact ⟨he.1,he.2.1,(each_le_triple h31).2.1,he.2.2,
    (each_le_triple h32).2.1,(each_le_triple h42).1,(each_le_triple h45).1,
    (each_le_triple h34).2.1,(each_le_triple h43).2.2,(each_le_triple h47).2.2,
    seven_eight_special_small n hlo h32 h34 h42 h43 h45 h47⟩

def specialDigit (s : Fin 21) (j : Fin 5) : ℕ :=
  ('''+arr(arr(p)for p in specials)+''' s) j

theorem special_digits_cover (a b c d e : ℕ) (h : a+b+c+d+e≤2) :
    ∃ s : Fin 21,a=specialDigit s 0 ∧ b=specialDigit s 1 ∧ c=specialDigit s 2 ∧
      d=specialDigit s 3 ∧ e=specialDigit s 4 := by
'''+cover_proof()
 generated=old[old.index('def generatedCounts'):old.index('\ntheorem base3_six_digits')]
 generated=generated.replace('(s : Fin 6)','(s : Fin 21)').replace('(a b : Fin 4)','(a b : Fin 6)')
 text+='\n'+generated+'\n'
 reconstruction=old[old.index('theorem all_high_counts_have_bounded_parameters'):old.index('\ndef uniqueCounts')]
 reconstruction=reconstruction.replace('all_high_counts_have_bounded_parameters','all_seven_eight_counts_have_bounded_parameters').replace('HighWeightCounts','SevenEightCounts').replace('high_weight_small_caps','seven_eight_small_caps').replace('(s : Fin 6)','(s : Fin 21)').replace('(a b : Fin 4)','(a b : Fin 6)').replace('let a : Fin 4','let a : Fin 6').replace('let b : Fin 4','let b : Fin 6')
 text+=reconstruction+'''
instance sevenEightCountsDecidable (n : Fin 15 → ℕ) : Decidable (SevenEightCounts n) := by
  unfold SevenEightCounts
  infer_instance

end Sl3Rank.Sem12SevenEightArithmetic
#print axioms Sl3Rank.Sem12SevenEightArithmetic.seven_eight_special_small
#print axioms Sl3Rank.Sem12SevenEightArithmetic.seven_eight_small_caps
#print axioms Sl3Rank.Sem12SevenEightArithmetic.special_digits_cover
#print axioms Sl3Rank.Sem12SevenEightArithmetic.all_seven_eight_counts_have_bounded_parameters
'''
 for theorem,following in [('seven_eight_special_small','theorem seven_eight_small_caps'),('seven_eight_small_caps','def specialDigit'),('special_digits_cover','def generatedCounts')]:
  line='#print axioms Sl3Rank.Sem12SevenEightArithmetic.'+theorem+'\n'
  assert text.count(line)==1;text=text.replace(line,'');text=text.replace(following,line+'\n'+following,1)
 actual=(REF/'ActualCounts.lean').read_text().replace('import sl3_F_2.semisimple_minimal12_point_upper8_18.CountArithmeticCore','import sl3_F_2.'+NAME+'.CountBounds').replace('namespace Sl3Rank.Sl3.Sem12HighPoint','namespace Sl3Rank.Sl3.Sem12SevenEightActualCounts').replace('end Sl3Rank.Sl3.Sem12HighPoint','end Sl3Rank.Sl3.Sem12SevenEightActualCounts').replace('Sl3Rank.Sl3.Sem12HighPoint.original_canonical_high_weight_counts','Sl3Rank.Sl3.Sem12SevenEightActualCounts.original_canonical_seven_eight_counts').replace('original_canonical_high_weight_counts','original_canonical_seven_eight_counts').replace('Sl3Rank.Sem12Upper8Arithmetic','Sl3Rank.Sem12SevenEightArithmetic').replace('HighWeightCounts','SevenEightCounts').replace('(hown : 9≤D.wt2 (canonicalPoint 4))','(hown : 7≤D.wt2 (canonicalPoint 4) ∧ D.wt2 (canonicalPoint 4)≤8)').replace('exact ⟨ht0,hown,hf2','exact ⟨ht0,hown.1,hown.2,hf2')
 actual=actual.replace('count_total_reordered (','Sl3Rank.Sem12Upper8Arithmetic.count_total_reordered (')
 return {'CountBounds.lean':text,'ActualCounts.lean':actual}

if __name__=='__main__':
 p=ROOT/'lean/sl3_F_2'/NAME
 for name,text in export().items():
  target=p/name
  if target.exists():assert target.read_text()==text,target
  else:target.write_text(text)
 print('Prepared original seven/eight count inputs and unbounded bounded-digit reconstruction; not yet compiled.')
