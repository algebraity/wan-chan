"""Export short exact integer bounds for the canonical SEM12 count premises.

Sparse supports were discovered separately; every implication is proved by
Lean's integer arithmetic tactic, without an LP premise or numerical oracle.
"""
import argparse, hashlib, json
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / 'proofs/sl3_F_2/semisimple_minimal12_rank7_count_diagnostic18/data.json'
DATA_SHA = '959685faf8bc07b68ae683a45513329dddfc07777834ebfa4f433bb19c8bf7a7'
CAPS = [2,2,1,2,2,2,1,2,1,1,2,2,2,2,1]
SUPPORTS = [[0,26,28,44,46],[0,20,22,40,41],[0,32,34,48,51],[32],[42],[45],
    [0,1,31,32,35,40,43,44,47],[0,17,19,25,31],[0,27,29,45,47],
    [0,21,23,42,43],[0,33,35,49,50],[34],[43],[47],
    [0,1,31,33,34,41,42,45,46]]


def export():
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    data = json.loads(DATA.read_text())
    term = lambda q: 'n '+str(q-1)
    total = lambda qs: '+'.join(term(q) for q in qs)
    constraints = [total(q for q in range(1,16) if q&4)+'=6',
                   total(q for q in range(1,16) if not q&4)+'=6']
    for v, floor in enumerate(data['point_floors15'],1):
        constraints.append(str(floor)+'≤'+total(q for q in range(1,16) if (q&v).bit_count()%2))
    for record in data['all35_actual_pencil_records']:
        constraints.append(total(record['zero_covectors'])+'≤'+str(12-record['lower']))
    assert len(constraints) == 52
    assert all(j in [0,1]+list(range(17,52)) for support in SUPPORTS for j in support)
    definition = lambda name,indices: 'def '+name+' (n : Fin 15 → ℕ) : Prop :=\n  '+\
        ' ∧\n  '.join('('+constraints[j]+')' for j in indices)+'\n'
    helpers = []
    for i, (support,cap) in enumerate(zip(SUPPORTS,CAPS)):
        hypotheses = '\n    '.join('(h'+str(j)+' : '+constraints[j]+')' for j in support)
        helpers.append('theorem small_bound_'+str(i)+' (n : Fin 15 → ℕ)\n    '+hypotheses+
                       ' : n '+str(i)+'≤'+str(cap)+' := by\n  omega\n')
    conclusion = ' ∧ '.join('n '+str(i)+'≤'+str(cap) for i,cap in enumerate(CAPS))
    proof = '⟨'+',\n    '.join('small_bound_'+str(i)+' n '+' '.join('h'+str(j) for j in support)
                            for i,support in enumerate(SUPPORTS))+'⟩'
    theorem = lambda name,predicate,indices: 'theorem '+name+\
        ' (n : Fin 15 → ℕ) (h : '+predicate+' n) :\n  '+conclusion+' := by\n  rcases h with ⟨'+\
        ','.join('h'+str(j) for j in indices)+'⟩\n  exact '+proof+'\n'
    text = 'import Mathlib.Tactic\n\nnamespace Sl3Rank.Sem12CountCover\n'+\
        'set_option maxHeartbeats 10000000\n\n'+definition('NecessaryCounts',range(52))+'\n'+\
        definition('PencilCounts',[0,1]+list(range(17,52)))+'\n'+'\n'.join(helpers)+'\n'+\
        theorem('pencil_counts_small','PencilCounts',[0,1]+list(range(17,52)))+'\n'+\
        theorem('necessary_counts_small','NecessaryCounts',range(52))+\
        '\nend Sl3Rank.Sem12CountCover\n'+\
        '#print axioms Sl3Rank.Sem12CountCover.pencil_counts_small\n'+\
        '#print axioms Sl3Rank.Sem12CountCover.necessary_counts_small\n'
    assert hashlib.sha256(DATA.read_bytes()).hexdigest() == DATA_SHA
    return {'NatBounds.lean':text}


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    for name,text in export().items():
        (args.output/name).write_text(text)
