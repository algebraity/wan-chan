"""Export nine exact full-coordinate remainder domains for all SEM centers."""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_six_nine_remainder_domains18'
OUT=ROOT/'lean/sl3_F_2'/NAME


def export():
    records=json.loads((ROOT/'proofs/sl3_F_2'/NAME/'data.json').read_text())['all28_actual_SEM_records']
    assert len(records)==28
    lines=[f'import sl3_F_2.{NAME}.Bridge','','namespace Sl3Rank.Sl3.Sem12NineRemainderDomains',
           'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderDomains','set_option maxRecDepth 100000','',
           'def nineContexts : Fin 28 → Fin 9 → NineRecord := ![']
    for i,rec in enumerate(records):
        cases=rec['all9_exact_remainder_spans'];assert len(cases)==9
        lines.append('  ![')
        for j,case in enumerate(cases):
            rows=case['exact_full_R_span_basis'];assert len(rows)==5
            lines.append('    ⟨'+str(case['kernel_point_y'])+',['+','.join(map(str,rows))+']⟩'+(',' if j<8 else ''))
        lines.append('  ]'+(',' if i<27 else ''))
    lines.extend([']','','end Sl3Rank.Sl3.Sem12NineRemainderDomains',''])
    exports={'Contexts.lean':'\n'.join(lines)}
    statements={
      'cover':'NineCover {i} (nineContexts {i})',
      'geometry':'NineGeometry {i} (nineContexts {i})',
      'points':'∀ k : Fin 9,(nineContexts {i} k).y<256 ∧ (nineContexts {i} k).y≠0 ∧\n    (nineContexts {i} k).y≠(semContexts {i}).x ∧ kernel8 (semContexts {i}).x (nineContexts {i} k).y=true ∧\n    rankRows 8 (List.ofFn (contrRows (nineContexts {i} k).y))=4',
      'distinct':'∀ k l : Fin 9,k≠l →\n    5<rankRows 8 ((nineContexts {i} k).basis5++(nineContexts {i} l).basis5)'}
    for i in range(28):
        lines=[f'import sl3_F_2.{NAME}.Contexts','','namespace Sl3Rank.Sl3.Sem12NineRemainderDomains',
               'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderDomains',
               'set_option maxHeartbeats 40000000','set_option maxRecDepth 100000','']
        for label,statement in statements.items():
            lines.append(f'theorem nine_{i}_{label} : '+statement.format(i=i)+' := by')
            if label in ['cover','geometry']:lines.append('  unfold Nine'+label.capitalize())
            lines.extend(['  decide +kernel',''])
        lines.append('end Sl3Rank.Sl3.Sem12NineRemainderDomains')
        lines.extend([f'#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_{i}_{label}' for label in statements])
        exports[f'Check{i}.lean']='\n'.join(lines)+'\n'
    lines=[f'import sl3_F_2.{NAME}.Check{i}' for i in range(28)]
    lines.extend(['','namespace Sl3Rank.Sl3.Sem12NineRemainderDomains',
                  'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderDomains',
                  'set_option maxHeartbeats 4000000','set_option maxRecDepth 100000',''])
    for label,statement in statements.items():
        lines.append(f'theorem nine_{label} (i : Fin 28) : '+statement.format(i='i')+' := by')
        lines.append('  fin_cases i')
        lines.extend([f'  exact nine_{i}_{label}' for i in range(28)])
        lines.append('')
    lines.append('end Sl3Rank.Sl3.Sem12NineRemainderDomains')
    lines.extend([f'#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.nine_{label}' for label in statements])
    exports['Checks.lean']='\n'.join(lines)+'\n'
    return exports


if __name__=='__main__':
    for name,text in export().items():(OUT/name).write_text(text)
