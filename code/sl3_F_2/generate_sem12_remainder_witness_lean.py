"""Export complete actual full-covector witness checks for SEM remainder rank."""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_six_remainder_ranks18'
OUT=ROOT/'lean/sl3_F_2'/NAME


def export():
    records=json.loads((ROOT/'proofs/sl3_F_2'/NAME/'data.json').read_text())['all28_actual_SEM_records']
    assert len(records)==28
    exports={}
    lines=[f'import sl3_F_2.{NAME}.PhysicalWitness','','namespace Sl3Rank.Sl3.Sem12RemainderActual',
           'open Matrix Finset Bits PC Sem12Point5','set_option maxRecDepth 100000','',
           'def actualTriples : Fin 28 → Fin 7 → Triple := ![']
    for i,rec in enumerate(records):
        triples=rec['all7_active_line_kernels'];assert len(triples)==7
        lines.append('  ![')
        for j,t in enumerate(triples):
            u,v,w=t['nonzero_actual_triple'];assert t['target']==1
            lines.append(f'    ⟨{u},{v},{w}⟩'+(',' if j<6 else ''))
        lines.append('  ]'+(',' if i<27 else ''))
    lines.extend([']','','end Sl3Rank.Sl3.Sem12RemainderActual',''])
    exports['Contexts.lean']='\n'.join(lines)
    for i in range(28):
        lines=[f'import sl3_F_2.{NAME}.Contexts','','namespace Sl3Rank.Sl3.Sem12RemainderActual',
               'open Matrix Finset Bits PC Sem12Point5','set_option maxHeartbeats 24000000','set_option maxRecDepth 100000',
               f'theorem actual_witness_{i}_cover : ∀ a : Fin 256,bitDot a.val (semContexts {i}).x=false →',
               f'    (∃ j : Fin 16,bitDot a.val ((semContexts {i}).codes j)=true) →',
               f'    ∃ t : Fin 7,(actualTriples {i} t).eligible a.val := by',
               '  unfold Triple.eligible','  decide +kernel','',
               f'theorem actual_witness_{i}_positive : ∀ t : Fin 7,(actualTriples {i} t).positive (semContexts {i}).x := by',
               '  unfold Triple.positive','  decide +kernel','',
               'end Sl3Rank.Sl3.Sem12RemainderActual',
               f'#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_witness_{i}_cover',
               f'#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_witness_{i}_positive','']
        exports[f'Check{i}.lean']='\n'.join(lines)
    lines=[f'import sl3_F_2.{NAME}.Check{i}' for i in range(28)]
    lines.extend(['','namespace Sl3Rank.Sl3.Sem12RemainderActual','open Matrix Finset Bits PC Sem12Point5',
                  'set_option maxHeartbeats 3000000','set_option maxRecDepth 100000','',
                  'theorem actual_witness_cover (i : Fin 28) : ∀ a : Fin 256,bitDot a.val (semContexts i).x=false →',
                  '    (∃ j : Fin 16,bitDot a.val ((semContexts i).codes j)=true) →',
                  '    ∃ t : Fin 7,(actualTriples i t).eligible a.val := by','  fin_cases i'])
    lines.extend([f'  exact actual_witness_{i}_cover' for i in range(28)])
    lines.extend(['','theorem actual_witness_positive (i : Fin 28) : ∀ t : Fin 7,(actualTriples i t).positive (semContexts i).x := by',
                  '  fin_cases i'])
    lines.extend([f'  exact actual_witness_{i}_positive' for i in range(28)])
    lines.extend(['','end Sl3Rank.Sl3.Sem12RemainderActual',
                  '#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_witness_cover',
                  '#print axioms Sl3Rank.Sl3.Sem12RemainderActual.actual_witness_positive',''])
    exports['Checks.lean']='\n'.join(lines)
    return exports


if __name__=='__main__':
    for name,text in export().items():(OUT/name).write_text(text)
