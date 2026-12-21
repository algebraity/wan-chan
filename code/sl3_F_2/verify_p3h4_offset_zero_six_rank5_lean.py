"""Fresh Lean audit of all588 physical positive-witness cover obstructions.

This proves an implication on full original factors for every reviewed
literal context. The original weight-six cross normal form's context/cover
bridge remains explicit and unformalized; no global rank claim follows.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import importlib.util
import json
import os
from pathlib import Path
import re
import subprocess
import time

from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18'
REL=Path('lean/sl3_F_2')/NAME
DATA=Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA='9c92be5a8792b737fd51bbee2b7b8bb5dde59322eca19be5aa5b917d51449a92'


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpus',default='58,59')
    args=parser.parse_args()
    cpus=[int(x) for x in args.cpus.split(',')]
    assert cpus and len(set(cpus))==len(cpus)
    output=ROOT/args.output
    output.mkdir(parents=True,exist_ok=True)
    assert not (output/'lib').exists(),'Fresh isolated library required'
    assert sha(ROOT/DATA)==DATA_SHA
    data=json.loads((ROOT/DATA).read_text())
    input_pins={str(DATA):DATA_SHA}
    input_pins.update(data['immutable_dependencies'])
    analytic=ROOT/'proofs/sl3_F_2'/NAME/'verify.py'
    input_pins[str(analytic.relative_to(ROOT))]=sha(analytic)
    generator=ROOT/'code/sl3_F_2/generate_p3h4_offset_zero_six_rank5_lean.py'
    tools=[Path(__file__),generator,ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    spec=importlib.util.spec_from_file_location('offset_six_rank5_export',generator)
    exporter=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(exporter)
    exported=exporter.exports()
    assert len(exported)==8
    for name,text in exported.items():
        assert (ROOT/REL/name).read_bytes()==text.encode(),name
    pins=closure(ROOT/REL/'Main.lean')
    cache=ROOT/'lean/.lake/build/lib/lean'
    lib=output/'lib'
    lib.mkdir()
    for p in cache.iterdir():
        if p.name!='sl3_F_2':
            (lib/p.name).symlink_to(p,target_is_directory=p.is_dir())
    package=lib/'sl3_F_2'
    package.mkdir()
    for p in (cache/'sl3_F_2').iterdir():
        if p.name!=NAME:
            (package/p.name).symlink_to(p,target_is_directory=p.is_dir())
    local=package/NAME
    local.mkdir()
    cached={}
    for key in pins:
        if Path(key).parent==REL:
            continue
        obj=cache/Path(key).relative_to('lean').with_suffix('.olean')
        if obj.is_file():
            cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    for table in [pins,input_pins,tool_pins,cached]:
        for key,expected in table.items():
            assert sha(ROOT/key)==expected,key
    started=utc()
    tick=time.monotonic()
    records=[]
    gates={}

    def compile(module,cpu):
        source=ROOT/REL/(module+'.lean')
        target=local/(module+'.olean')
        log=output/(module+'.log')
        began=time.monotonic()
        cp=subprocess.run(['taskset','-c',str(cpu),str(LEAN),'-o',str(target),str(source)],
                          cwd=ROOT,env=env,capture_output=True,text=True)
        text=cp.stdout+cp.stderr
        log.write_text(text)
        assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-10000:]
        parsed={name:{x.strip() for x in raw.split(',')} for name,raw in
                re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        assert parsed and all(values==STD for values in parsed.values()),parsed
        record=dict(source=str(source.relative_to(ROOT)),source_sha256=sha(source),cpu=cpu,
                    seconds=time.monotonic()-began,rebuilt_olean_sha256=sha(target),
                    compile_log_sha256=sha(log),exact_standard_three_gates=len(parsed))
        print(module,'PASS',record['seconds'],flush=True)
        return record,{k:sorted(v) for k,v in parsed.items()}

    def remember(result):
        record,parsed=result
        records.append(record)
        gates.update(parsed)

    remember(compile('Core',cpus[0]))

    def worker(index,cpu):
        return [compile(f'Witnesses{k}',cpu) for k in range(index,7,len(cpus))]

    with ThreadPoolExecutor(max_workers=len(cpus)) as pool:
        futures=[pool.submit(worker,i,cpu) for i,cpu in enumerate(cpus)]
        for future in futures:
            for result in future.result():
                remember(result)
    remember(compile('Main',cpus[0]))
    assert len(records)==9 and len(gates)==10
    for table in [pins,input_pins,tool_pins,cached]:
        for key,expected in table.items():
            assert sha(ROOT/key)==expected,key
    result=dict(status='ACTUAL_P3H4_OFFSET_ZERO_WEIGHT6_RANK5_ALL588_FULL_ORIGINAL_FACTOR_COVER_IMPLICATION_LEAN_PASS',
                started_utc=started,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
                records=records,formal_source_hashes=pins,reproducer_source_hashes=tool_pins,
                reviewed_input_hashes=input_pins,inherited_cached_dependency_olean_hashes=cached,
                exact_public_axiom_gates=gates,qualified_axioms=sorted(STD),new_native_premises=0,
                public_theorem='Sl3Rank.Sl3.OffsetZeroSixRankFive.all588_original_cover_impossible',
                literal_contexts=588,contexts_cover_old_SEM_centers=28,generated_exports_byte_checked=8,
                literal_y_equals_x_plus_t_kernel_checked=True,
                literal_y_in_actual_x_radical_kernel_checked=True,
                literal_full_L_basis_annihilation_and_positive_tau_coefficient_kernel_checked=True,
                original_full_factors_and_all_original_slots_retained=True,
                structural_cover=[
                    'original B annihilates actual W_x',
                    'or original B(x)=B(t)',
                    'or original A lies in the recorded full L span'],
                original_cross_normal_form_to_context_and_structural_cover_bridge_formalized=False,
                entire_weight6_rank5_stratum_exclusion_formalized=False,
                complete_actual_P3H4_obstruction_formalized=False,
                production_changed=False,extension_field_formalization=False,global_rank_claim=None)
    destination=ROOT/args.result
    destination.parent.mkdir(parents=True,exist_ok=True)
    assert not destination.exists(),'Preserve existing frozen receipt'
    destination.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in
                    ['records','formal_source_hashes','inherited_cached_dependency_olean_hashes','exact_public_axiom_gates']},indent=2))


if __name__=='__main__':
    main()
