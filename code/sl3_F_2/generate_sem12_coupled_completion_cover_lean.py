"""Export all full-lift active domains and coupled original-factor choices."""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_six_completion_query18'
OUT=ROOT/'lean/sl3_F_2'/NAME


def export():
    source=json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_nine_remainder_domains18/data.json').read_text())
    images=json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_remainder_domains18/data.json').read_text())
    records=source['all28_actual_SEM_records'];image_records=images['all28_actual_SEM_records']
    query=json.loads((ROOT/'proofs/sl3_F_2'/NAME/'input.json').read_text())
    assert len(records)==len(image_records)==28
    lines=[f'import sl3_F_2.{NAME}.Profiles','','namespace Sl3Rank.Sl3.Sem12CompletionCover',
           'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual Sem12RemainderDomains Sem12NineRemainderDomains',
           'set_option maxRecDepth 100000','','def pairContexts : Fin 28 → Fin 27 → CoupledRecord := ![']
    for i,(rec,img) in enumerate(zip(records,image_records)):
        assert rec['SEM_input']==img['SEM_input'] and rec['W_basis']==img['W_basis']
        points=[r['kernel_point_y'] for r in rec['all9_exact_remainder_spans']]
        pairs=rec['all27_coupled_source_line_opposite_span_choices'];assert len(pairs)==27
        if rec['SEM_input']==query['canonical_SEM_input']:
            assert rec['W_basis']==query['W_basis'] and img['AnnW_basis']==query['AnnW_basis']
            assert {(p['source_active_line_W4'],p['opposite_R_kernel_point_y']) for p in pairs}=={
                (p['line_W4'],p['y']) for p in query['coupled_line_opposite_span_choices27']}
        lines.append('  ![')
        for j,p in enumerate(pairs):
            line=p['source_active_line_W4'];point=p['opposite_R_kernel_point_y'];idx=points.index(point)
            profile=lambda a:sum(((a&w).bit_count()%2)<<k for k,w in enumerate(rec['W_basis']))
            lift=next(a for a in range(256) if profile(a)==line)
            basis=img['AnnW_basis']+[lift];assert len(basis)==5
            if rec['SEM_input']==query['canonical_SEM_input']:
                assert lift==sum(w for k,w in enumerate(rec['W_basis']) if line>>k&1)
            lines.append('    ⟨'+str(line)+','+str(idx)+',['+','.join(map(str,basis))+']⟩'+(',' if j<26 else ''))
        lines.append('  ]'+(',' if i<27 else ''))
    lines.extend([']','','end Sl3Rank.Sl3.Sem12CompletionCover',''])
    exports={'PairContexts.lean':'\n'.join(lines)}
    statements={
      'cover':'CoupledCover {i} (pairContexts {i})',
      'membership':'CoupledMembership {i} (pairContexts {i})',
      'geometry':'∀ p : Fin 27,rankRows 8 (pairContexts {i} p).activeBasis5=5 ∧ (pairContexts {i} p).line≠0',
      'Wbasis':'∀ j : Fin 4,kernel8 (semContexts {i}).x ((imageContexts {i}).Wbasis.getD j.val 0)=true',
      'basisProfiles':'∀ p : Fin 27,∀ j : Fin 5,fullProfile {i} ((pairContexts {i} p).activeBasis5.getD j.val 0)=\n    if j.val=4 then (pairContexts {i} p).line else 0',
      'zeroProfile':'∀ a : Fin 256,fullProfile {i} a.val=0 →\n    ∀ j : Fin 16,bitDot a.val ((semContexts {i}).codes j)=false',
      'distinct':'∀ p q : Fin 27,p≠q →\n    (pairContexts {i} p).line≠(pairContexts {i} q).line ∨ (pairContexts {i} p).domain≠(pairContexts {i} q).domain'}
    for i in range(28):
        lines=[f'import sl3_F_2.{NAME}.PairContexts','','namespace Sl3Rank.Sl3.Sem12CompletionCover',
               'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual Sem12RemainderDomains Sem12NineRemainderDomains',
               'set_option maxHeartbeats 60000000','set_option maxRecDepth 100000','']
        for label,statement in statements.items():
            lines.append(f'theorem pair_{i}_{label} : '+statement.format(i=i)+' := by')
            if label in ['cover','membership']:lines.append('  unfold Coupled'+label.capitalize())
            lines.extend(['  decide +kernel',''])
        lines.append('end Sl3Rank.Sl3.Sem12CompletionCover')
        lines.extend([f'#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_{i}_{label}' for label in statements])
        exports[f'PairCheck{i}.lean']='\n'.join(lines)+'\n'
    lines=[f'import sl3_F_2.{NAME}.PairCheck{i}' for i in range(28)]
    lines.extend(['','namespace Sl3Rank.Sl3.Sem12CompletionCover',
                  'open Matrix Finset Bits PC Sem12Point5 Sem12RemainderActual Sem12RemainderDomains Sem12NineRemainderDomains',
                  'set_option maxHeartbeats 4000000','set_option maxRecDepth 100000',''])
    for label,statement in statements.items():
        lines.append(f'theorem pair_{label} (i : Fin 28) : '+statement.format(i='i')+' := by')
        lines.append('  fin_cases i')
        lines.extend([f'  exact pair_{i}_{label}' for i in range(28)])
        lines.append('')
    lines.append('end Sl3Rank.Sl3.Sem12CompletionCover')
    lines.extend([f'#print axioms Sl3Rank.Sl3.Sem12CompletionCover.pair_{label}' for label in statements])
    exports['PairChecks.lean']='\n'.join(lines)+'\n'
    return exports


if __name__=='__main__':
    for name,text in export().items():(OUT/name).write_text(text)
