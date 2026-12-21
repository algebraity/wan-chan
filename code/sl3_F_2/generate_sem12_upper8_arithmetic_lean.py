"""Finite small-parameter cover for the actual SEM12 high-point inequalities."""
NAME='semisimple_minimal12_point_upper8_18'
HEAD='''
namespace Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sem12Upper8Arithmetic\n'
def export():
 result={}
 for s in range(6):
  for b in range(23):
   name=f'high_point_block_{s}_{b:02d}'
   text=f'import sl3_F_2.{NAME}.CountArithmeticCore\n'+HEAD+f'''theorem {name} :
    ∀ j : Fin 32,∀ a b : Fin 4,∀ c : Fin 3,
      HighWeightCounts (generatedCounts {s} (boundedOddIndex {b} j) a b c) →
        ∀ i : Fin 15,generatedCounts {s} (boundedOddIndex {b} j) a b c i=uniqueCounts i := by
  decide +kernel
'''+TAIL+f'#print axioms Sl3Rank.Sem12Upper8Arithmetic.{name}\n'
   result[f'HighPointBlock{s}_{b:02d}.lean']=text
 text='\n'.join(f'import sl3_F_2.{NAME}.HighPointBlock{s}_{b:02d}'for s in range(6)for b in range(23))+'\n'+HEAD
 text+='''theorem every_bounded_high_parameter_is_unique
    (s : Fin 6) (o : Fin 729) (a b : Fin 4) (c : Fin 3)
    (h : HighWeightCounts (generatedCounts s o a b c)) :
    ∀ i : Fin 15,generatedCounts s o a b c i=uniqueCounts i := by
  have hall (s : Fin 6) (block : Fin 23) (j : Fin 32) (a b : Fin 4) (c : Fin 3) :
      HighWeightCounts (generatedCounts s (boundedOddIndex block.val j) a b c) →
        ∀ i : Fin 15,generatedCounts s (boundedOddIndex block.val j) a b c i=uniqueCounts i := by
    fin_cases s <;> fin_cases block
'''+''.join(f'    · exact high_point_block_{s}_{b:02d} j a b c\n'for s in range(6)for b in range(23))+'''  let block : Fin 23:=⟨o.val/32,by have ho:=o.isLt;omega⟩
  let j : Fin 32:=⟨o.val%32,Nat.mod_lt _ (by decide)⟩
  have ho : boundedOddIndex block.val j=o := by
    apply Fin.ext
    change (32*(o.val/32)+o.val%32)%729=o.val
    have he : 32*(o.val/32)+o.val%32=o.val := by omega
    rw [he,Nat.mod_eq_of_lt o.isLt]
  have hh:=hall s block j a b c
  rw [ho] at hh
  exact hh h

theorem every_natural_high_count_is_unique (n : Fin 15 → ℕ) (h : HighWeightCounts n) :
    n=uniqueCounts := by
  obtain ⟨s,o,a,b,c,hn⟩:=all_high_counts_have_bounded_parameters n h
  rw [hn] at h ⊢
  funext i
  exact every_bounded_high_parameter_is_unique s o a b c h i
'''+TAIL+'#print axioms Sl3Rank.Sem12Upper8Arithmetic.every_bounded_high_parameter_is_unique\n#print axioms Sl3Rank.Sem12Upper8Arithmetic.every_natural_high_count_is_unique\n'
 result['ArithmeticMain.lean']=text
 return result
