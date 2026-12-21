"""Export literal full SEM remainder image checks without changing inputs."""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_six_remainder_domains18'
OUT=ROOT/'lean/sl3_F_2'/NAME


def export():
    records=json.loads((ROOT/'proofs/sl3_F_2'/NAME/'data.json').read_text())['all28_actual_SEM_records']
    assert len(records)==28
    lines=[f'import sl3_F_2.{NAME}.EncodedImage','','namespace Sl3Rank.Sl3.Sem12RemainderDomains',
           'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual','set_option maxRecDepth 100000','',
           'def imageContexts : Fin 28 → ImageContext := ![']
    fmt=lambda rows:'['+','.join(map(str,rows))+']'
    for i,rec in enumerate(records):
        contexts=rec['all7_full_image_checks'];assert len(contexts)==7
        lines.append('  ⟨'+fmt(rec['fixed_actual_D3_basis'])+','+fmt(rec['W_basis'])+',![')
        for j,case in enumerate(contexts):
            assert len(case['H_basis'])==3
            lines.append('    '+fmt(case['H_basis'])+(',' if j<6 else ''))
        lines.append('  ]⟩'+(',' if i<27 else ''))
    lines.extend([']','','end Sl3Rank.Sl3.Sem12RemainderDomains',''])
    exports={'Contexts.lean':'\n'.join(lines)}
    statements={
      'cover':'(imageContexts {i}).cover {i}',
      'geometry':'(imageContexts {i}).geometry (semContexts {i}).x',
      'full':'∀ j l : Fin 16,reduce (echelon 8 (imageContexts {i}).basis3)\n    (packedOutput ((semContexts {i}).codes j) ((semContexts {i}).codes l))=0',
      'rank':'rankRows 8 (imageContexts {i}).basis3=3',
      'common':'∀ a : Fin 256,kernel8 (semContexts {i}).x a.val=true →\n    (∀ d∈(imageContexts {i}).basis3,bitDot d a.val=false) → a.val=0 ∨ a.val=(semContexts {i}).x'}
    for i in range(28):
        lines=[f'import sl3_F_2.{NAME}.Contexts','','namespace Sl3Rank.Sl3.Sem12RemainderDomains',
               'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual',
               'set_option maxHeartbeats 40000000','set_option maxRecDepth 100000','']
        for label,statement in statements.items():
            lines.append(f'theorem image_{i}_{label} : '+statement.format(i=i)+' := by')
            if label in ['cover','geometry']:lines.append(f'  unfold ImageContext.{label}')
            lines.extend(['  decide +kernel',''])
        lines.append('end Sl3Rank.Sl3.Sem12RemainderDomains')
        lines.extend([f'#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_{i}_{label}' for label in statements])
        exports[f'Check{i}.lean']='\n'.join(lines)+'\n'
    lines=[f'import sl3_F_2.{NAME}.Check{i}' for i in range(28)]
    lines.extend(['','namespace Sl3Rank.Sl3.Sem12RemainderDomains',
                  'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual',
                  'set_option maxHeartbeats 4000000','set_option maxRecDepth 100000',''])
    for label,statement in statements.items():
        lines.append(f'theorem image_{label} (i : Fin 28) : '+statement.format(i='i')+' := by')
        lines.append('  fin_cases i')
        lines.extend([f'  exact image_{i}_{label}' for i in range(28)])
        lines.append('')
    lines.append('end Sl3Rank.Sl3.Sem12RemainderDomains')
    lines.extend([f'#print axioms Sl3Rank.Sl3.Sem12RemainderDomains.image_{label}' for label in statements])
    exports['Checks.lean']='\n'.join(lines)+'\n'
    return exports


if __name__=='__main__':
    for name,text in export().items():(OUT/name).write_text(text)
