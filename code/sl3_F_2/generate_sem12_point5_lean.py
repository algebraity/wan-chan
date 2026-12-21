"""Deterministic export of all 28 SEM contexts and 784 avoiding pencils.

Every finite fact is checked by Lean's kernel.  This export grants no
assumption to a proof and does not alter the frozen analytic records.
"""
import argparse,hashlib,json
from pathlib import Path

ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point5_obstruction18'
DATA=ROOT/'proofs/sl3_F_2'/NAME/'data.json'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def export():
    rows=json.loads(DATA.read_text())['all28_actual_SEM_records']
    assert len(rows)==28
    entries=[]
    for r in rows:
        W={0}
        for b in r['radical_basis']:W|={a^b for a in list(W)}
        assert len(W)==16 and len(r['all28_avoiding_pencils'])==28
        ps=[]
        for p in r['all28_avoiding_pencils']:
            a,b,z=p['points'];assert z==a^b and p['lower']>=8
            ps.append(f"⟨{a},{b},{z},{p['lower']},{p['witness']}⟩")
        entries.append('  ⟨'+str(r['SEM_input'])+',!['+','.join(map(str,sorted(W)))+'],![\n'+',\n'.join('    '+s for s in ps)+']⟩')
    base='sl3_F_2.'+NAME
    out={}
    out['PencilContexts.lean']='import '+base+'''.PencilCover

namespace Sl3Rank.Sl3.Sem12Point5
open Matrix Finset Bits Sat.SharedCounters

def semContexts : Fin 28 → SemPencilContext := ![
'''+',\n'.join(entries)+''']

end Sl3Rank.Sl3.Sem12Point5
'''
    for i in range(28):
        out[f'PencilCheck{i}.lean']='import '+base+'''.PencilContexts

namespace Sl3Rank.Sl3.Sem12Point5
set_option maxHeartbeats 24000000
set_option maxRecDepth 100000
theorem sem_context_'''+str(i)+'''_ready : (semContexts '''+str(i)+''').ready := by
  unfold SemPencilContext.ready pairCondition
  decide +kernel
end Sl3Rank.Sl3.Sem12Point5
#print axioms Sl3Rank.Sl3.Sem12Point5.sem_context_'''+str(i)+'_ready\n'
    out['PencilChecks.lean']=''.join('import '+base+f'.PencilCheck{i}\n' for i in range(28))+'''
namespace Sl3Rank.Sl3.Sem12Point5
theorem sem_contexts_ready (i : Fin 28) : (semContexts i).ready := by
  fin_cases i
'''+''.join(f'  exact sem_context_{i}_ready\n' for i in range(28))+'''
end Sl3Rank.Sl3.Sem12Point5
#print axioms Sl3Rank.Sl3.Sem12Point5.sem_contexts_ready
'''
    return out


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();args.output.mkdir(parents=True,exist_ok=True)
    exports=export()
    for name,source in exports.items():(args.output/name).write_text(source)
    print(json.dumps(dict(exports=len(exports),SEM_contexts=28,actual_avoiding_pencils=784,
                         input_sha256=sha(DATA),source_sha256=sha(Path(__file__))),indent=2))


if __name__=='__main__':main()
