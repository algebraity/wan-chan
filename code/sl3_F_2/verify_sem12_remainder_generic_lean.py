"""Fresh generic original-remainder dependence and full six-slot upper five.

The actual active-annihilator geometry and nonzero physical witness remain
explicit inputs. No actual SEM branch exclusion or new native input is claimed.
"""
import argparse,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
NAME='semisimple_minimal12_six_remainder_ranks18'
REL=Path('lean/sl3_F_2')/NAME/'Generic.lean'
PREFIX='Sl3Rank.Sem12Remainder.'


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True);parser.add_argument('--cpu',type=int,default=58)
    args=parser.parse_args();output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True);lib=output/'lib'
    assert not lib.exists(),'Fresh isolated output required'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    pins=closure(ROOT/REL)
    tools={str(Path(__file__).relative_to(ROOT)):sha(Path(__file__)),
           'code/sl3_F_2/verify_cartan_graph_lean.py':sha(ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py')}
    inputs={str(Path('proofs/sl3_F_2')/NAME/f):sha(ROOT/'proofs/sl3_F_2'/NAME/f) for f in ['data.json','verify.py']}
    cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for source in pins:
        if source==str(REL):continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    target=lib/REL.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    start=utc();tick=time.monotonic()
    cp=subprocess.run(['taskset','-c',str(args.cpu),str(LEAN),'-o',str(target),str(ROOT/REL)],cwd=ROOT,
        env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths))),capture_output=True,text=True)
    text=cp.stdout+cp.stderr;log=output/'Generic.log';log.write_text(text)
    assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-18000:]
    parsed={n:{x.strip() for x in raw.split(',')} for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
    expected={PREFIX+n:STD for n in ['linear_forms_zero_product_on_subspace','original_remainder_columns_dependent',
                                    'original_six_remainder_span_le_five']}
    assert parsed==expected,parsed
    for table in [pins,tools,inputs,cached]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    result=dict(status='GENERIC_ORIGINAL_REMAINDER_DEPENDENCE_AND_FULL_SIX_SLOT_UPPER_FIVE_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        source=str(REL),rebuilt_olean_path=str(target.relative_to(ROOT)),rebuilt_olean_sha256=sha(target),
        compile_log_path=str(log.relative_to(ROOT)),compile_log_sha256=sha(log),
        formal_source_hashes=pins,reproducer_source_hashes=tools,reviewed_input_hashes=inputs,
        inherited_cached_dependency_olean_hashes=cached,qualified_axioms=sorted(STD),
        exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},new_native_premises=0,
        pointwise_product_zero_linear_forms_core_valid_over_every_field=True,
        original_full_remainder_columns_not_replaced_by_projected_factors=True,
        zero_or_repeated_original_factors_allowed=True,
        actual_original_outside_and_active_annihilation_remain_explicit_inputs=True,
        actual_nonzero_subrestriction_witness_remains_explicit_input=True,
        uses_no_formal_polynomial_or_binary_square_linearization=True,
        actual_SEM_hyperplane_witness_coverage_formalized=False,
        complete_actual_SEM12_remainder_upper_five_proved=False,
        actual_whole_SEM12_point6_exclusion_proved=False,intrinsic_SEM_rank13_claim=False,
        solver_calls=0,production_changed=False,global_rank_claim=None,
        extension_field_tensor_rank_claim=False)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
