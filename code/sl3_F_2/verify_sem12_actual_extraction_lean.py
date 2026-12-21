"""Fresh actual SEM12 completion extraction from the inherited true rank12 bound.

The original selected twelve slots keep their full A/C point-zero factors
and all full B restrictions; at most six original outside slots remain.
This is the actual entry point, not the five-case completion exclusion and
not an intrinsic restriction lower13 theorem.
"""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_exclusion18'
REL=Path('lean/sl3_F_2')/NAME/'Extraction.lean'
BASE=STD|{'Sl3Rank.Sat.verify_E12._native.native_decide.ax_1_1','Sl3Rank.Sat.verify_H1._native.native_decide.ax_1_1'}
PREFIX='Sl3Rank.Sl3.Sem12Actual.'


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=57)
    args=parser.parse_args()
    output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True)
    assert not (output/'Extraction.olean').exists(),'Fresh output object required'
    source=ROOT/REL;pins=closure(source)
    tools=[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={}
    for filename in ['data.json','verify.py']:
        p=ROOT/'proofs/sl3_F_2'/NAME/filename;inputs[str(p.relative_to(ROOT))]=sha(p)
    p=ROOT/'proofs/sl3_F_2/semisimple_centralizer_rank12_witness/data.json'
    inputs[str(p.relative_to(ROOT))]=sha(p)
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for key in pins:
        if key==str(REL):continue
        obj=cache/Path(key).relative_to('lean').with_suffix('.olean')
        if obj.is_file():cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)));start=utc();tick=time.monotonic()
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(output/'Extraction.olean'),str(source)],cwd=ROOT,env=env,capture_output=True,text=True)
    text=cp.stdout+cp.stderr;(output/'Extraction.log').write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-10000:]
    parsed={name:{x.strip() for x in raw.split(',')} for name,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    assert parsed=={PREFIX+'actual_rank4_live_ge_twelve':BASE,
                    PREFIX+'actual_live12_selected_opposites_point_zero':BASE,
                    PREFIX+'actual_live12_original_partition':STD,
                    PREFIX+'outside_middle_vanishes':STD,
                    PREFIX+'actual_selected_twelve_term_restriction':BASE},parsed
    for table in [pins,tool_pins,inputs,cached]:
        for key,expected in table.items():assert sha(ROOT/key)==expected,key
    result=dict(status='ACTUAL_RANK4_SEM12_ORIGINAL_SELECTED_TERMS_AND_FULL_OPPOSITE_POINT_ZERO_EXTRACTION_LEAN_PASS',
                started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,source=str(REL),
                rebuilt_olean_sha256=sha(output/'Extraction.olean'),compile_log_sha256=sha(output/'Extraction.log'),
                formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
                inherited_cached_dependency_olean_hashes=cached,qualified_axioms=sorted(BASE),
                exact_public_axiom_gates={k:sorted(v) for k,v in parsed.items()},new_native_premises=0,
                inherited_true_intrinsic_rank12_lower_bound_used=True,
                actual_D_evaluates_tau_and_actual_rank4_input_required=True,
                original_twelve_live_slots_extracted=True,
                actual_twelve_term_restriction_constructed_from_all_original_selected_slots=True,
                full_original_A_C_lifts_and_B_basis_restriction_preserved=True,all_original_selected_A_C_point_evaluations_zero=True,
                at_most_six_original_outside_slots_and_full_B_annihilation_proved=True,
                source_point_case_upper8_and_five_actual_case_exclusions_formalized=False,
                actual_no_SEM_live_le12_completion_theorem_formalized=False,
                intrinsic_SEM_restriction_rank13_claim=False,
                production_changed=False,extension_field_formalization=False,global_rank_claim=None)
    destination=ROOT/args.result;destination.parent.mkdir(parents=True,exist_ok=True)
    assert not destination.exists(),'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['formal_source_hashes','inherited_cached_dependency_olean_hashes','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':main()
