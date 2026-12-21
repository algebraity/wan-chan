"""Fresh proof of original near-five support extraction from completion floors.

The floor13 hypotheses concern full ordinary completions. The bare SEM
radical restriction has rank12; no intrinsic lower13 premise is used.
SEM12 completion exclusion and the remaining full-form parameter coverage
are explicit upstream obligations, not new assumptions in production.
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
REL=Path('lean/sl3_F_2')/NAME/'Extraction.lean'


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=57)
    args=parser.parse_args()
    output=ROOT/args.output
    output.mkdir(parents=True,exist_ok=True)
    assert not (output/'Extraction.olean').exists(),'Fresh compiled object required'
    source=ROOT/REL
    pins=closure(source)
    tools=[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={}
    for name in ['data.json','verify.py']:
        path=ROOT/'proofs/sl3_F_2'/NAME/name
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
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(output/'Extraction.olean'),str(source)],
                      cwd=ROOT,env=env,capture_output=True,text=True)
    text=cp.stdout+cp.stderr
    (output/'Extraction.log').write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-10000:]
    gates={name:{x.strip() for x in raw.split(',')} for name,raw in
           re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    assert len(gates)==8 and all(values==STD for values in gates.values()),gates
    for table in [pins,tool_pins,inputs,cached]:
        for key,expected in table.items():
            assert sha(ROOT/key)==expected,key
    result=dict(status='ACTUAL_NEAR_FIVE_ORIGINAL_SUPPORT_ORIENTATION_AND_P3_H4_G9_EXTRACTION_FROM_COMPLETION_FLOORS_LEAN_PASS',
                started_utc=started,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                source=str(REL),rebuilt_olean_sha256=sha(output/'Extraction.olean'),
                compile_log_sha256=sha(output/'Extraction.log'),formal_source_hashes=pins,
                reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                inherited_cached_dependency_olean_hashes=cached,
                exact_public_axiom_gates={k:sorted(v) for k,v in gates.items()},qualified_axioms=sorted(STD),
                new_native_premises=0,
                original_length18_from_actual_rank4_near5_and_completion_floors=True,
                full_original_zero_side_and_selected_live13_orientations_extracted=True,
                original_I5_P3_L2_H4_G9_support_counts_and_factor_facts_extracted=True,
                all_original_slots_covered=True,
                full_completion_B_C_live_floors13_are_explicit_hypotheses=True,
                intrinsic_SEM_radical_restriction_rank13_premise_used=False,
                actual_no_SEM_live_le12_completion_theorem_formalized=False,
                full_P3H4_parameterization_G_rank7_and_literal_context_coverage_formalized=False,
                production_changed=False,extension_field_formalization=False,global_rank_claim=None)
    destination=ROOT/args.result
    destination.parent.mkdir(parents=True,exist_ok=True)
    assert not destination.exists(),'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
                    ['formal_source_hashes','inherited_cached_dependency_olean_hashes','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':
    main()
