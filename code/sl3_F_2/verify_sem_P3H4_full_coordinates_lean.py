"""Fresh ordinary full-coordinate converse formulas for P3/H4.

This proves the outside C and H-middle parameter formulas from exact full
matrix equations. Original frame/dual-input extraction and full H-plane
classification are upstream, explicit obligations. No finite marker or
projected lift replaces an original full factor.
"""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_near5_thirteen_mu1_point7_P3H4_full_form18'
REL=Path('lean/sl3_F_2')/NAME/'FullCoordinates.lean'


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=57)
    args=parser.parse_args()
    output=ROOT/args.output
    output.mkdir(parents=True,exist_ok=True)
    assert not (output/'FullCoordinates.olean').exists(),'Fresh output object required'
    source=ROOT/REL
    pins=closure(source)
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in
               [Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']}
    inputs={}
    for filename in ['data.json','verify.py']:
        path=ROOT/'proofs/sl3_F_2'/NAME/filename
        inputs[str(path.relative_to(ROOT))]=sha(path)
    cache=ROOT/'lean/.lake/build/lib/lean'
    cached={}
    for key in pins:
        if key==str(REL):
            continue
        obj=cache/Path(key).relative_to('lean').with_suffix('.olean')
        if obj.is_file():
            cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[cache,MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    started=utc()
    tick=time.monotonic()
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(output/'FullCoordinates.olean'),str(source)],
                      cwd=ROOT,env=env,capture_output=True,text=True)
    text=cp.stdout+cp.stderr
    (output/'FullCoordinates.log').write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-10000:]
    gates={name:{x.strip() for x in raw.split(',')} for name,raw in
           re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    assert len(gates)==2 and all(values==STD for values in gates.values()),gates
    for table in [pins,tool_pins,inputs,cached]:
        for key,expected in table.items():
            assert sha(ROOT/key)==expected,key
    result=dict(status='FULL_ORIGINAL_P3H4_OUTSIDE_C_AND_H_MIDDLE_COORDINATE_CONVERSE_FORMULAS_LEAN_PASS',
                started_utc=started,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                source=str(REL),rebuilt_olean_sha256=sha(output/'FullCoordinates.olean'),
                compile_log_sha256=sha(output/'FullCoordinates.log'),formal_source_hashes=pins,
                reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                inherited_cached_dependency_olean_hashes=cached,
                exact_public_axiom_gates={k:sorted(v) for k,v in gates.items()},qualified_axioms=sorted(STD),
                new_native_premises=0,
                complete_full_outside_C_common_lift_formula_derived=True,
                complete_full_H_middle_two_free_lift_formula_derived=True,
                ordinary_full_matrix_equations_used=True,projected_or_Boolean_square_reduction_used=False,
                original_frame_and_physical_dual_input_extraction_formalized=False,
                full_H_plane_image_and_multiplicity_classification_formalized=False,
                all_full_P3H4_normal_forms_covered=False,
                production_changed=False,extension_field_formalization=False,global_rank_claim=None)
    destination=ROOT/args.result
    destination.parent.mkdir(parents=True,exist_ok=True)
    assert not destination.exists(),'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
                    ['formal_source_hashes','inherited_cached_dependency_olean_hashes','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':
    main()
