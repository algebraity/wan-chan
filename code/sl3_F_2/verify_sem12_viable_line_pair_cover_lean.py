"""Fresh viable-address, pair-dispatch and unchanged old-certificate metadata gates."""
import argparse,fcntl,importlib.util,json,os,re,subprocess,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc

NAME='semisimple_minimal12_point_seven_eight_obstruction18'
REL=Path('lean/sl3_F_2')/NAME
GEN=Path('code/sl3_F_2/generate_sem12_viable_line_pair_cover_lean.py')
PRE='Sl3Rank.Sl3.Sem12SevenEightLineModes.'
EXPECTED={'LineViablePairDefs':set(),**{'LineViableAddresses%03d'%j:{PRE+'viable_side_addresses_%03d'%j}for j in range(89)},**{'LineViablePairCase%02d'%j:{PRE+'viable_pair_dispatch_%02d'%j}for j in range(15)},**{'LineVerifiedApplications%02d'%j:{PRE+'verified_line_applications_%02d'%j}for j in range(34)}}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
    ap.add_argument('--result',type=Path,required=True);ap.add_argument('--cpu',type=int,default=55)
    ap.add_argument('--pilot',action='store_true')
    ap.add_argument('--reuse',type=Path);a=ap.parse_args()
    out,dest=ROOT/a.output,ROOT/a.result;assert not out.exists()and not dest.exists()
    expected={n:v for n,v in EXPECTED.items()if not a.pilot or n in ['LineViablePairDefs','LineViableAddresses000','LineViablePairCase00','LineVerifiedApplications00']}
    support={};object_by_source={};priorpins={}
    priors=[('line_certificate_application_verification.json','63735a1ace935ddc89d8f139f7bad94d7d502995d46ea34497d030c26c3757b8'),('actual_line_mode_choices_verification.json','996c417f502cd743d7880a69dcd51ef86ab4c7764b57fc65bfc4dc0cb0d62611')]
    def pin(p,h):
        if p in support:assert support[p]==h,p
        support[p]=h
    for name,digest in priors:
        path=REL/name;assert sha(ROOT/path)==digest
        r=json.loads((ROOT/path).read_text());assert r['status'].endswith('LEAN_PASS')and r['new_native_premises']==0
        priorpins[str(path)]=digest
        for key,table in r.items():
            if key.endswith('hashes')and isinstance(table,dict):
                for p,h in table.items():
                    if isinstance(h,str):pin(p,h)
        for source,item in r['rebuilt_objects_and_logs'].items():
            object_by_source[source]=item['olean_path']
            pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
    spec=importlib.util.spec_from_file_location('exact_line_mode_export',ROOT/GEN)
    generator=importlib.util.module_from_spec(spec);spec.loader.exec_module(generator)
    files=generator.export();assert set(files)=={n+'.lean'for n in EXPECTED}
    exports={}
    for name in expected:
        body=files[name+'.lean'];p=REL/(name+'.lean');assert(ROOT/p).read_text()==body;exports[str(p)]=sha(ROOT/p)
    pins=closure(ROOT/REL/'LineViablePairDefs.lean');pins.update(exports);own=set(exports)
    cache=ROOT/'lean/.lake/build/lib/lean';objects={};inherited={}
    for source,digest in pins.items():
        if source in own:continue
        assert support.get(source)==digest,source
        suffix=str(Path(source).relative_to('lean').with_suffix('.olean'))
        candidates=([object_by_source[source]]if source in object_by_source else[])+[str((cache/suffix).relative_to(ROOT))]+[p for p in support if p.endswith('/'+suffix)]
        if source=='lean/sl3_F_2/semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18/MinimalPairs.lean':
            candidates.append('.work/agent3/minimal_pair_kernel_fresh/MinimalPairs.olean')
        obj=next(p for p in candidates if p in support and(ROOT/p).is_file())
        assert sha(ROOT/obj)==support[obj],obj
        objects[source]=obj;inherited[obj]=support[obj]
    for p,h in support.items():assert sha(ROOT/p)==h,p
    out.mkdir(parents=True);lib=out/'lib';lib.mkdir()
    for source,obj in objects.items():
        target=lib/Path(source).relative_to('lean').with_suffix('.olean')
        target.parent.mkdir(parents=True,exist_ok=True);target.symlink_to(ROOT/obj)
    paths=[lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    tools={str(p):sha(ROOT/p)for p in [Path(__file__).resolve().relative_to(ROOT),GEN,
        Path('code/sl3_F_2/prepare_sem12_full_line_mode_bridge.py'),Path('code/sl3_F_2/prepare_sem12_line_certificate_cover.py'),Path('code/sl3_F_2/verify_cartan_graph_lean.py'),
        Path('code/sl3_F_2/generate_sem12_base_domain_extraction_lean.py')]}
    inputs={str(generator.PREP):generator.PREP_SHA,
        'proofs/sl3_F_2/'+NAME+'/data.json':'148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'}
    engines={str(LEAN):sha(LEAN),str(MATHLIB/'lake-manifest.json'):sha(MATHLIB/'lake-manifest.json')}
    reused={};built={};printed={};start,tick=utc(),time.monotonic()
    if a.reuse:
        path=ROOT/a.reuse;r=json.loads(path.read_text());priorpins[str(a.reuse)]=sha(path)
        for source,item in r['rebuilt_objects_and_logs'].items():
            assert source in own and sha(ROOT/source)==item['source_sha256']
            assert sha(ROOT/item['olean_path'])==item['olean_sha256']and sha(ROOT/item['log_path'])==item['log_sha256']
            target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
            target.symlink_to(ROOT/item['olean_path']);reused[source]=item
    for name,names in expected.items():
        source=REL/(name+'.lean')
        if str(source)in reused:item=reused[str(source)];text=(ROOT/item['log_path']).read_text()
        else:
            lock=(ROOT/'.work/agent3/sem12_short_metadata_serial.lock').open('a+')
            fcntl.flock(lock.fileno(),fcntl.LOCK_EX)
            while True:
                available=int(next(x.split()[1]for x in Path('/proc/meminfo').read_text().splitlines()if x.startswith('MemAvailable:')))/1024**2
                conflict=[]
                for proc in Path('/proc').iterdir():
                    if not proc.name.isdigit():continue
                    try:
                        args=(proc/'cmdline').read_bytes().split(b'\0')
                        if args[0].endswith(b'/bin/lean')and os.sched_getaffinity(int(proc.name))=={a.cpu}:conflict.append(proc.name)
                    except(FileNotFoundError,ProcessLookupError,PermissionError):pass
                if available>=26 and not conflict:break
                print('WAIT_HEADROOM_CPU',available,conflict,flush=True);time.sleep(10)
            target=lib/source.relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
            before=time.monotonic()
            cp=subprocess.run(['taskset','-c',str(a.cpu),str(LEAN),'-j1','--memory=6000','-o',str(target),str(ROOT/source)],cwd=ROOT,env=env,text=True,capture_output=True)
            lock.close();text=cp.stdout+cp.stderr;log=out/(name+'.log');log.write_text(text)
            assert cp.returncode==0 and'error:'not in text and'sorryAx'not in text,text[-18000:]
            item=dict(source_sha256=sha(ROOT/source),olean_path=str(target.relative_to(ROOT)),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),elapsed_seconds=time.monotonic()-before)
        gates={n:({x.strip()for x in raw.split(',')}if raw.strip()else set())for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        for n in re.findall(r"'([^']+)' does not depend on any axioms",text):assert n not in gates;gates[n]=set()
        assert set(gates)==names and all(v<=STD for v in gates.values()),gates
        built[str(source)]=item;printed.update(gates)
        (out/'accepted_source_progress.json').write_text(json.dumps(dict(status='PARTIAL_ACCEPTED_SOURCE_OBJECTS_ONLY',rebuilt_objects_and_logs=built,new_native_premises=0),indent=2)+'\n')
        print(name,'PASS',item.get('elapsed_seconds','retained_prior_object_no_timing'),flush=True)
    for table in [pins,support,priorpins,inherited,tools,inputs,engines,exports]:
        for p,h in table.items():assert sha(ROOT/p)==h,p
    for name in expected:assert(ROOT/REL/(name+'.lean')).read_text()==generator.export()[name+'.lean']
    result=dict(status=('FIRST_VIABLE_ADDRESS_PAIR_DISPATCH_AND_EIGHT_FULL_OLD_CERTIFICATE_MATCHES_LEAN_PASS'if a.pilot else'ALL_VIABLE_ADDRESSES_COMPATIBLE_PAIRS_AND266_FULL_OLD_CERTIFICATE_MATCHES_LEAN_PASS'),started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,
        formal_source_hashes=pins,reproducer_source_hashes=tools,authenticated_input_hashes=inputs,compiler_and_mathlib_manifest_hashes=engines,
        authenticated_prior_receipt_hashes=priorpins,authenticated_prior_source_object_log_and_input_hashes=support,
        inherited_dependency_olean_hashes=inherited,byte_checked_generated_export_hashes=exports,rebuilt_objects_and_logs=built,
        exact_public_axiom_gates={n:sorted(v)for n,v in printed.items()},new_native_premises=0,
        fresh_sources_compiled=len(built)-len(reused),reused_successful_source_objects=len(reused),
        same_original_full_factor_constraints_retained=True,finite_viable_address_pair_dispatch_and_metadata_only=True,pilot_only=a.pilot,
        full_finite_tables_proved=not a.pilot,all_ordinary395_certificate_proofs_reused_without_rebuild=True,full_actual_cover_pending=True,whole_point7_8_proved=False,
        production_changed=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=False)
    dest.parent.mkdir(parents=True,exist_ok=True);dest.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items()if not k.endswith('hashes')and k not in ['rebuilt_objects_and_logs','exact_public_axiom_gates']},indent=2))

if __name__=='__main__':main()
