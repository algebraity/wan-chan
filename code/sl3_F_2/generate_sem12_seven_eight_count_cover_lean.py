"""Kernel-only cover of every natural seven/eight histogram by the96 candidates."""
import hashlib,json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
DATA=Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'
HEAD='''
namespace Sl3Rank.Sem12SevenEightArithmetic
open Sl3Rank.Sem12Upper8Arithmetic
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

'''
TAIL='\nend Sl3Rank.Sem12SevenEightArithmetic\n'
PRE='Sl3Rank.Sem12SevenEightArithmetic.'

def export():
 assert hashlib.sha256((ROOT/DATA).read_bytes()).hexdigest()==DATA_SHA
 candidates=json.loads((ROOT/DATA).read_text())['all96_candidates']
 assert len(candidates)==len({tuple(n)for n in candidates})==96
 assert all(len(n)==15 and sum(n)==12 and max(n)<=2 and n[7]<=1 for n in candidates)
 core=f'import sl3_F_2.{NAME}.CountBounds\n'+HEAD+'''private theorem scalar_four_cap
    (x k : ℕ) (hk : 7≤k) (hx : 4*x+k≤16) : x≤2 := by omega

private theorem scalar_four_small_cap
    (x k : ℕ) (hk : 7≤k) (hx : 4*x+k≤14) : x≤1 := by omega

private theorem four_pencils_integer_cap
    (z a b c d e f g h : ℕ) (hlo : 7≤a+b+c+d+e+f+g+h)
    (h0 : z+a+b≤4) (h1 : z+c+d≤4) (h2 : z+e+f≤4) (h3 : z+g+h≤4) :
    z≤2 := by
  have hs : 4*z+(a+b+c+d+e+f+g+h)≤16 := by
    calc
      _ = ((z+a+b)+(z+c+d))+((z+e+f)+(z+g+h)) := by ring
      _ ≤ (4+4)+(4+4) := Nat.add_le_add (Nat.add_le_add h0 h1) (Nat.add_le_add h2 h3)
      _ = 16 := by decide
  exact scalar_four_cap z _ hlo hs

private theorem four_pencils_integer_small_cap
    (z a b c d e f g h : ℕ) (hlo : 7≤a+b+c+d+e+f+g+h)
    (h0 : z+a+b≤4) (h1 : z+c+d≤4) (h2 : z+e+f≤4) (h3 : z+g+h≤2) :
    z≤1 := by
  have hs : 4*z+(a+b+c+d+e+f+g+h)≤14 := by
    calc
      _ = ((z+a+b)+(z+c+d))+((z+e+f)+(z+g+h)) := by ring
      _ ≤ (4+4)+(4+2) := Nat.add_le_add (Nat.add_le_add h0 h1) (Nat.add_le_add h2 h3)
      _ = 14 := by decide
  exact scalar_four_small_cap z _ hlo hs

theorem seven_eight_tight_small_caps (n : Fin 15 → ℕ) (h : SevenEightCounts n) :
    n 0≤2 ∧ n 1≤2 ∧ n 7≤1 ∧ n 10≤2 := by
  rcases h with ⟨h0,hlo,hhi,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,h15,h16,h17,h18,h19,h20,h21,h22,h23,h24,h25,h26,h27,h28,h29,h30,h31,h32,h33,h34,h35,h36,h37,h38,h39,h40,h41,h42,h43,h44,h45,h46,h47,h48,h49,h50,h51,h52,h53,h54⟩
  have he0 : n 0≤2 := four_pencils_integer_cap (n 0) (n 3) (n 4) (n 11) (n 12)
    (n 5) (n 6) (n 13) (n 14) (by omega) h26 h28 h44 h46
  have he1 : n 1≤2 := four_pencils_integer_cap (n 1) (n 3) (n 5) (n 11) (n 13)
    (n 4) (n 6) (n 12) (n 14) (by omega) h20 h22 h40 h41
  have he7 : n 7≤1 := four_pencils_integer_small_cap (n 7) (n 3) (n 11) (n 5) (n 13)
    (n 4) (n 12) (n 6) (n 14) (by omega) (by omega) (by omega) (by omega) (by omega)
  have he10 : n 10≤2 := four_pencils_integer_cap (n 10) (n 3) (n 14) (n 6) (n 11)
    (n 5) (n 12) (n 4) (n 13) (by omega) (by omega) (by omega) (by omega) (by omega)
  exact ⟨he0,he1,he7,he10⟩

def smallGeneratedCounts (s : Fin 21) (o : Fin 729) (a b : Fin 3) (c : Fin 2) :
    Fin 15 → ℕ :=
  generatedCounts s o ⟨a.val,by omega⟩ ⟨b.val,by omega⟩ ⟨c.val,by omega⟩

theorem all_natural_seven_eight_counts_have_small_parameters (n : Fin 15 → ℕ)
    (h : SevenEightCounts n) :
    ∃ (s : Fin 21) (o : Fin 729) (a b : Fin 3) (c : Fin 2),
      n=smallGeneratedCounts s o a b c := by
  obtain ⟨s,o,a,b,c,hn⟩:=all_seven_eight_counts_have_bounded_parameters n h
  obtain ⟨ha,hb,hc,hd⟩:=seven_eight_tight_small_caps n h
  have ha0 : n 0=a.val := by simpa [generatedCounts] using congrFun hn 0
  have hb1 : n 1=b.val := by simpa [generatedCounts] using congrFun hn 1
  have hc7 : n 7=c.val := by simpa [generatedCounts] using congrFun hn 7
  refine ⟨s,o,⟨a.val,by omega⟩,⟨b.val,by omega⟩,⟨c.val,by omega⟩,?_⟩
  simpa [smallGeneratedCounts] using hn
'''+TAIL+''.join('#print axioms '+PRE+n+'\n'for n in [
  'seven_eight_tight_small_caps','all_natural_seven_eight_counts_have_small_parameters'])
 data=f'import sl3_F_2.{NAME}.CountSmallCaps\n'+HEAD
 data+='def candidateCounts (k : Fin 96) : Fin 15 → ℕ :=\n  (!['
 data+=',\n    '.join('!['+','.join(map(str,n))+']'for n in candidates)+'] k)\n\n'
 data+='''def candidateMatch (n : Fin 15 → ℕ) (k : Fin 96) : Bool :=
  (List.finRange 15).all fun i => decide (n i=candidateCounts k i)

def IsCountCandidate (n : Fin 15 → ℕ) : Prop :=
  (List.finRange 96).any (candidateMatch n)=true

instance countCandidateDecidable (n : Fin 15 → ℕ) : Decidable (IsCountCandidate n) := by
  unfold IsCountCandidate
  infer_instance

theorem countCandidate_spec (n : Fin 15 → ℕ) :
    IsCountCandidate n ↔ ∃ k : Fin 96,n=candidateCounts k := by
  unfold IsCountCandidate candidateMatch
  constructor
  · intro h
    obtain ⟨k,hk,he⟩:=List.any_eq_true.mp h
    refine ⟨k,funext fun i => ?_⟩
    exact of_decide_eq_true (List.all_eq_true.mp he i (by simp))
  · rintro ⟨k,hk⟩
    apply List.any_eq_true.mpr
    refine ⟨k,by simp,?_⟩
    apply List.all_eq_true.mpr
    intro i hi
    simpa only [decide_eq_true_eq] using congrFun hk i
'''+TAIL+f'#print axioms {PRE}countCandidate_spec\n'
 result={'CountSmallCaps.lean':core,'CountCandidates.lean':data}
 for s in range(21):
  for b in range(23):
   theorem=f'seven_eight_count_block_{s}_{b:02d}'
   text=f'import sl3_F_2.{NAME}.CountCandidates\n'+HEAD+f'''theorem {theorem} :
    ∀ j : Fin 32,∀ a b : Fin 3,∀ c : Fin 2,
      SevenEightCounts (smallGeneratedCounts {s} (boundedOddIndex {b} j) a b c) →
        IsCountCandidate (smallGeneratedCounts {s} (boundedOddIndex {b} j) a b c) := by
  decide +kernel
'''+TAIL+f'#print axioms {PRE}{theorem}\n'
   result[f'SevenEightCountBlock{s}_{b:02d}.lean']=text
 main='\n'.join(f'import sl3_F_2.{NAME}.SevenEightCountBlock{s}_{b:02d}'for s in range(21)for b in range(23))+'\n'+HEAD
 main+='''theorem every_bounded_seven_eight_count_is_candidate
    (s : Fin 21) (o : Fin 729) (a b : Fin 3) (c : Fin 2)
    (h : SevenEightCounts (smallGeneratedCounts s o a b c)) :
    IsCountCandidate (smallGeneratedCounts s o a b c) := by
  have hall (s : Fin 21) (block : Fin 23) (j : Fin 32) (a b : Fin 3) (c : Fin 2) :
      SevenEightCounts (smallGeneratedCounts s (boundedOddIndex block.val j) a b c) →
        IsCountCandidate (smallGeneratedCounts s (boundedOddIndex block.val j) a b c) := by
    fin_cases s <;> fin_cases block
'''+''.join(f'    · exact seven_eight_count_block_{s}_{b:02d} j a b c\n'for s in range(21)for b in range(23))+'''  let block : Fin 23:=⟨o.val/32,by have ho:=o.isLt;omega⟩
  let j : Fin 32:=⟨o.val%32,Nat.mod_lt _ (by decide)⟩
  have ho : boundedOddIndex block.val j=o := by
    apply Fin.ext
    change (32*(o.val/32)+o.val%32)%729=o.val
    have he : 32*(o.val/32)+o.val%32=o.val := by omega
    rw [he,Nat.mod_eq_of_lt o.isLt]
  have hh:=hall s block j a b c
  rw [ho] at hh
  exact hh h

theorem every_natural_seven_eight_count_is_candidate (n : Fin 15 → ℕ)
    (h : SevenEightCounts n) : IsCountCandidate n := by
  obtain ⟨s,o,a,b,c,hn⟩:=all_natural_seven_eight_counts_have_small_parameters n h
  rw [hn] at h ⊢
  exact every_bounded_seven_eight_count_is_candidate s o a b c h
'''+TAIL+''.join('#print axioms '+PRE+n+'\n'for n in [
  'every_bounded_seven_eight_count_is_candidate','every_natural_seven_eight_count_is_candidate'])
 result['CountCoverMain.lean']=main
 return result

if __name__=='__main__':
 for name,body in export().items():
  p=ROOT/'lean/sl3_F_2'/NAME/name
  if p.exists():assert p.read_text()==body,p
  else:p.write_text(body)
