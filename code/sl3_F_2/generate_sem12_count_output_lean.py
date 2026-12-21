"""Export an exact 268-count trie and small exhaustive predicate-check chunks."""
import argparse, hashlib, json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
NAME = 'semisimple_minimal12_point6_count_cover18'
DATA = ROOT / 'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
DATA_SHA = '959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7'


def bounded(caps,total):
    if not caps:
        return [[]] if total==0 else []
    return [[x]+tail for x in range(min(caps[0],total)+1)
            for tail in bounded(caps[1:],total-x)]


def trie(rows):
    if not rows:
        return '.reject'
    if not rows[0]:
        assert rows==[[]]
        return '.accept'
    return '(.node '+ ' '.join('('+trie([r[1:] for r in rows if r[0]==v])+')' for v in range(3))+')'


def export():
    assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
    data=json.loads(DATA.read_text())
    rows=sorted(data['all268_conditional_codes'])
    assert len(rows)==len({tuple(r) for r in rows})==268
    assert all(len(r)==15 and all(0<=v<=2 for v in r) for r in rows)
    odd=bounded([2,2,2,1,2,2,2,1],6)
    even=bounded([2,2,1,2,1,1,2],6)
    assert (len(odd),len(even))==(483,131)
    chunks=[odd[j:j+16] for j in range(0,len(odd),16)]
    assert len(chunks)==31
    fmt=lambda x:'['+','.join(map(str,x))+']'
    fmts=lambda xs:'['+','.join(fmt(x) for x in xs)+']'
    flags=[]
    for v in data['FLAG_locals']:
        terms=['n '+str(q-1) for q in range(1,16) if (q&v).bit_count()%2]
        flags.append('('+ '+'.join(terms)+'≠5)')
    finite=f'''import sl3_F_2.{NAME}.BoundedCompositions
import sl3_F_2.{NAME}.CountTrie

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 90000000
set_option maxRecDepth 200000

def countTrie268 : CountTrie := {trie(rows)}

def literalCountRows268 : List (List ℕ) := {fmts(rows)}

theorem countTrie268_rows : countTrie268.rows=literalCountRows268 := by decide +kernel

theorem literalCountRows268_length : literalCountRows268.length=268 := by decide +kernel

def NoFlagFiveCounts (n : Fin 15 → ℕ) : Prop :=
  '''+' ∧\n  '.join(flags)+'''

instance (n : Fin 15 → ℕ) : Decidable (NecessaryCounts n) := by
  unfold NecessaryCounts
  infer_instance

instance (n : Fin 15 → ℕ) : Decidable (NoFlagFiveCounts n) := by
  unfold NoFlagFiveCounts
  infer_instance

def goodCountPair (a b : List ℕ) : Bool :=
  if NecessaryCounts (joinCounts a b) ∧ NoFlagFiveCounts (joinCounts a b) then
    countTrie268.accepts (List.ofFn (joinCounts a b)) else true

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.countTrie268_rows
#print axioms Sl3Rank.Sem12CountCover.literalCountRows268_length
'''
    result={'FiniteData.lean':finite}
    for index,chunk in enumerate(chunks):
        label=str(index).zfill(2)
        result['CountChunk'+label+'.lean']=f'''import sl3_F_2.{NAME}.FiniteData

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 400000000
set_option maxRecDepth 200000

def oddChunk{label} : List (List ℕ) := {fmts(chunk)}

theorem countChunk{label}_good : oddChunk{label}.all
    (fun a => (boundedCompositions evenCaps 6).all (goodCountPair a))=true := by decide +kernel

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.countChunk{label}_good
'''
    imports='\n'.join('import sl3_F_2.'+NAME+'.CountChunk'+str(j).zfill(2) for j in range(31))
    chunk_names=','.join('oddChunk'+str(j).zfill(2) for j in range(31))
    good_names=','.join('countChunk'+str(j).zfill(2)+'_good' for j in range(31))
    result['Main.lean']=imports+'''

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 90000000
set_option maxRecDepth 200000

def allOddChunks : List (List (List ℕ)) := ['''+chunk_names+''']

theorem odd_chunks_complete : allOddChunks.flatten=boundedCompositions oddCaps 6 := by
  decide +kernel

theorem all_odd_chunks_good : allOddChunks.all (fun chunk => chunk.all
    (fun a => (boundedCompositions evenCaps 6).all (goodCountPair a)))=true := by
  simp only [allOddChunks,List.all_cons,List.all_nil,'''+good_names+''',Bool.true_and]

theorem finite_count_check : (boundedCompositions oddCaps 6).all
    (fun a => (boundedCompositions evenCaps 6).all (goodCountPair a))=true := by
  rw [← odd_chunks_complete,all_flatten_eq]
  exact all_odd_chunks_good

/-- Every natural count tuple satisfying the explicit point/pencil and
no-FLAG-five inequalities is one of the exact268 literal output tuples. -/
theorem necessary_noFlag_counts_cover268 (n : Fin 15 → ℕ)
    (hn : NecessaryCounts n) (hf : NoFlagFiveCounts n) :
    List.ofFn n∈literalCountRows268 := by
  have hc := necessary_counts_bounded_cover n hn
  have ho := List.all_eq_true.1 finite_count_check (oddCounts n) hc.1
  have he := List.all_eq_true.1 ho (evenCounts n) hc.2.1
  have ht : countTrie268.accepts (List.ofFn n)=true := by
    simpa only [goodCountPair,join_odd_even,if_pos (And.intro hn hf)] using he
  rw [← countTrie268_rows]
  exact CountTrie.accepts_mem_rows countTrie268 (List.ofFn n) ht

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.odd_chunks_complete
#print axioms Sl3Rank.Sem12CountCover.all_odd_chunks_good
#print axioms Sl3Rank.Sem12CountCover.finite_count_check
#print axioms Sl3Rank.Sem12CountCover.necessary_noFlag_counts_cover268
'''
    assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
    return result


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args()
    args.output.mkdir(parents=True,exist_ok=True)
    for name,text in export().items():
        (args.output/name).write_text(text)
