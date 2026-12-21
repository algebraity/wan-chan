"""Generate all 140 actual SEM/regular common-radical pencil records.

The old immutable pencil capacity catalogue supplies every plane bound.
All new finite coverage and readiness facts are checked by Lean's kernel.
"""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_six_kernel_point_rank4_18'
OUT=ROOT/'lean/sl3_F_2'/NAME

def export():
    exports={}
    previous=json.loads((ROOT/'proofs/sl3_F_2/semisimple_minimal12_outside_active_span18/data.json').read_text())
    pencils=json.loads((ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json').read_text())
    byplane={tuple(x['points']):x for x in pencils['pencils']}
    records=previous['all28_actual_SEM_records'];assert len(records)==28
    lines=['import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.PointCore','','namespace Sl3Rank.Sl3.Sem12KernelPoint','open Bits PC Sem12Point5 CommonPlanes','set_option maxRecDepth 100000','','def regularContexts : Fin 28 → Fin 5 → CommonPlanes.Rec := ![']
    for k,rec in enumerate(records):
        x=rec['SEM_input'];ys=sorted({t['common_kernel_point'] for t in rec['all168_kernel_line_choices'] if t['point_matrix_rank']==6});assert len(ys)==5
        lines.append('  ![')
        for i,y in enumerate(ys):
            plane=sorted([x,y,x^y]);p=byplane[tuple(plane)];assert p['rank']==8
            z=','.join(map(str,[*plane,p['rank'],p['witness']]))
            lines.append('    ⟨⟨'+z+'⟩,['+str(y)+'],false⟩'+(',' if i<4 else ''))
        lines.append('  ]'+(',' if k<27 else ''))
    lines.extend([']','','end Sl3Rank.Sl3.Sem12KernelPoint',''])
    exports['Contexts.lean']='\n'.join(lines)
    for i in range(28):
        lines=['import sl3_F_2.semisimple_minimal12_six_kernel_point_rank4_18.Contexts','','namespace Sl3Rank.Sl3.Sem12KernelPoint','open Bits PC Sem12Point5 CommonPlanes','set_option maxHeartbeats 16000000','set_option maxRecDepth 100000',f'theorem regular_context_{i}_ready : ∀ j : Fin 5,(regularContexts {i} j).ready=true := by','  decide +kernel',f'theorem regular_context_{i}_cover : ∀ y : Fin 256,y.val≠0 → y.val∉rank4 →',f'    kernel8 (semContexts {i}).x y.val=true → ∃ j : Fin 5,y.val∈(regularContexts {i} j).regular := by','  decide +kernel','end Sl3Rank.Sl3.Sem12KernelPoint',f'#print axioms Sl3Rank.Sl3.Sem12KernelPoint.regular_context_{i}_ready',f'#print axioms Sl3Rank.Sl3.Sem12KernelPoint.regular_context_{i}_cover','']
        exports[f'Check{i}.lean']='\n'.join(lines)
    lines=[f'import sl3_F_2.{NAME}.Check{i}' for i in range(28)]
    lines.extend(['','namespace Sl3Rank.Sl3.Sem12KernelPoint','open Bits PC Sem12Point5 CommonPlanes','set_option maxHeartbeats 3000000','set_option maxRecDepth 100000','theorem regular_contexts_ready (i : Fin 28) (j : Fin 5) : (regularContexts i j).ready=true := by','  fin_cases i'])
    lines.extend([f'  exact regular_context_{i}_ready j' for i in range(28)])
    lines.extend(['','theorem regular_contexts_cover (i : Fin 28) (y : Fin 256) (hy0 : y.val≠0) (hyr : y.val∉rank4)','    (hyW : kernel8 (semContexts i).x y.val=true) : ∃ j : Fin 5,y.val∈(regularContexts i j).regular := by','  fin_cases i'])
    lines.extend([f'  exact regular_context_{i}_cover y hy0 hyr hyW' for i in range(28)])
    lines.extend(['','end Sl3Rank.Sl3.Sem12KernelPoint','#print axioms Sl3Rank.Sl3.Sem12KernelPoint.regular_contexts_ready','#print axioms Sl3Rank.Sl3.Sem12KernelPoint.regular_contexts_cover',''])
    exports['Checks.lean']='\n'.join(lines)
    return exports

if __name__=='__main__':
    for filename,text in export().items():(OUT/filename).write_text(text)
