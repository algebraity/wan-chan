"""Fresh scoped SEM point5/live12 actual model and exact whole CNF bridge.

All five new sources are rebuilt in isolation. Prior actual SEM source
receipts and the nineteen-packet prefix are authenticated without mutation.
The unconditional model theorem and whole DIMACS body exist only in owned
tmpfs; exact byte comparison and cleanup are mandatory. No solver is used.
"""
import argparse,ast,fcntl,hashlib,json,os,re,subprocess,sys,tempfile,time
from pathlib import Path
from verify_cartan_graph_lean import ROOT,LEAN,MATHLIB,STD,closure,sha,utc
from verify_sem12_point5_actual_lean import FULL

NAME='sem12_point5_live12_fresh_capacity18'
REL=Path('lean/sl3_F_2')/NAME
PREFIX='Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.'
PREFIX_MANIFEST_SHA='e4e8976e1b49e1084ed79199a4373f6aa9a331d55fc18f996d7dd517c7454f1f'
PREFIX_CNF_SHA='7e16afb06561e57ea5ff1e2cab4c08dbd94f961148a02af610605f21d33d871c'
POINT5_PRIMARY=Path('lean/sl3_F_2/semisimple_minimal12_point5_obstruction18/verification.json')
POINT5_ROOT=Path('results/sl3_F_2/semisimple_minimal12_point5_obstruction18/root_fresh_actual_lean_0724.json')


def main():
    parser=argparse.ArgumentParser();parser.add_argument('--ram',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True);parser.add_argument('--result',type=Path,required=True)
    parser.add_argument('--cpu',type=int,default=58);args=parser.parse_args()
    output=ROOT/args.output;output.mkdir(parents=True,exist_ok=True);lib=output/'lib'
    assert not lib.exists(),'Require new isolated library'
    destination=ROOT/args.result;assert not destination.exists(),'Preserve frozen receipt'
    manifest=ROOT/'.work/sl3_F_2/admitted_tau18.json';manifest_bytes=manifest.read_bytes()
    prefix=json.loads(manifest_bytes)[:19];assert len(prefix)==19 and prefix[-1]['name']=='flag_no5_live14_fresh_capacity18'
    assert hashlib.sha256((json.dumps(prefix,indent=2)+'\n').encode()).hexdigest()==PREFIX_MANIFEST_SHA
    holder_path=ROOT/'results/sl3_F_2/flag_no5_live14_fresh_capacity18/packet_holder.json'
    holder=json.loads(holder_path.read_text());assert holder['packet_path']==prefix[-1]['clauses_file']
    def check_holder():
        stat=Path('/proc')/str(holder['holder_pid'])/'stat'
        assert int(stat.read_text().rsplit(') ',1)[1].split()[19])==holder['holder_start_ticks']
        fd=os.open(holder['packet_path'],os.O_RDONLY)
        try:assert fcntl.fcntl(fd,fcntl.F_GET_SEALS)==holder['memory_seals']==15
        finally:os.close(fd)
        assert sha(Path(holder['packet_path']))==holder['packet_sha256']==prefix[-1]['clauses_sha256']
    check_holder()
    ram_pins={str(args.ram/f):sha(args.ram/f) for f in ['Final.olean','BlockedLiftsFinal.olean']}
    prior_receipts={};support={};objects={}
    def pin(path,value):
        if path in support:assert support[path]==value,path
        support[path]=value
    for relative in [POINT5_PRIMARY,POINT5_ROOT]:
        file=ROOT/relative;j=json.loads(file.read_text());prior_receipts[str(relative)]=sha(file)
        assert j['status'].endswith('LEAN_PASS') and j['new_native_premises']==0
        assert set(j['qualified_actual_axioms'])==FULL and j['fresh_sources_compiled']==35
        for table in ['formal_source_hashes','reproducer_source_hashes','reviewed_input_hashes','inherited_cached_dependency_olean_hashes']:
            for path,value in j[table].items():pin(path,value)
        for source,item in j['rebuilt_objects_and_logs'].items():
            pin(item['olean_path'],item['olean_sha256']);pin(item['log_path'],item['log_sha256'])
            if relative==POINT5_PRIMARY:objects[source]=(item['olean_path'],item['olean_sha256'])
    assert len(objects)==35
    oldrel=Path('lean/sl3_F_2/flag_no5_live14_fresh_capacity18/verification.json')
    old=json.loads((ROOT/oldrel).read_text());prior_receipts[str(oldrel)]=sha(ROOT/oldrel)
    assert old['new_native_premises']==0 and old['full_CNF_sha256']==PREFIX_CNF_SHA
    allowed=set(old['qualified_axioms']);assert len(allowed)==127
    conditional=FULL|{'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
    for record in old['records'][:4]:
        source=str(Path(record['source']).relative_to(ROOT));pin(source,record['source_sha256'])
        obj=ROOT/'.work/agent3/no5_live14_fresh_bridge/full_primary/lib/sl3_F_2/flag_no5_live14_fresh_capacity18'/Path(source).with_suffix('.olean').name
        pin(str(obj.relative_to(ROOT)),record['output_olean_sha256'])
        objects[source]=(str(obj.relative_to(ROOT)),record['output_olean_sha256'])
    assert len(objects)==39
    for path,value in support.items():assert sha(ROOT/path)==value,path
    sources=[ROOT/REL/(stem+'.lean') for stem in ['Geometry','CNF','Points','Semantics','Main']]
    pins=closure(sources[-1]);own={str(s.relative_to(ROOT)) for s in sources}
    tools=[Path(__file__),ROOT/'code/sl3_F_2/verify_cartan_graph_lean.py',ROOT/'code/sl3_F_2/verify_sem12_point5_actual_lean.py',
           ROOT/'code/sl3_F_2/sem12_point5_live12_fresh_capacity18.py',ROOT/'code/sl3_F_2/pencil_capacity18.py',
           ROOT/'code/sl3_F_2/flag_six_common_lines_capacity18.py',ROOT/'code/sat/check_centralizer.py',ROOT/'code/verification/sl3.py']
    tool_pins={str(p.relative_to(ROOT)):sha(p) for p in tools}
    inputs={str(Path('proofs/sl3_F_2')/d/f):sha(ROOT/'proofs/sl3_F_2'/d/f) for d,f in [
        ('semisimple_minimal12_outside_active_span18','data.json'),('semisimple_minimal12_outside_active_span18','verify.py'),
        ('semisimple_minimal12_point5_obstruction18','data.json'),('semisimple_minimal12_point5_obstruction18','verify.py')]}
    sys.path.insert(0,str(ROOT/'code/sl3_F_2'));import sem12_point5_live12_fresh_capacity18 as suffix
    source_text=sources[0].read_text();literal=re.search(r'def semRecords : List FlagRec := \[([\s\S]*?)\]\n\n',source_text)
    assert literal is not None
    parsed_records=ast.literal_eval('['+literal.group(1).replace('⟨','(').replace('⟩',')')+']')
    assert parsed_records==[(row['x'],row['radical_basis']) for row in suffix.sem_rows()]
    lib.mkdir();cache=ROOT/'lean/.lake/build/lib/lean';cached={}
    for source,(object_path,_) in objects.items():
        target=lib/Path(source).relative_to('lean').with_suffix('.olean');target.parent.mkdir(parents=True,exist_ok=True)
        target.symlink_to(ROOT/object_path)
    (lib/'sl3_F_2'/NAME).mkdir(parents=True,exist_ok=True)
    for path in (cache/'sl3_F_2').iterdir():
        target=lib/'sl3_F_2'/path.name
        if not target.exists():target.symlink_to(path)
    for source in pins:
        if source in own or source in objects:continue
        obj=cache/Path(source).relative_to('lean').with_suffix('.olean');assert obj.is_file(),obj
        cached[str(obj.relative_to(ROOT))]=sha(obj)
    paths=[args.ram,lib,cache,MATHLIB/'.lake/build/lib/lean']+sorted((MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
    expected={PREFIX+'semRecords_ready':STD-{'Classical.choice'},PREFIX+'semRecords_keys':STD-{'Classical.choice'}}
    for n in ['sem_facts','sem_vanish_iff','sem_live_eq','liveSlot_spec','pointCircuit_spec']:expected[PREFIX+n]=STD
    expected.update({PREFIX+n:FULL for n in ['actual_scoped_guard','append_spec']});expected[PREFIX+'encode_sat']=conditional
    built={};parsed={};start=utc();tick=time.monotonic()
    def compile(source,target,name,wanted):
        before=time.monotonic();cmd=['taskset','-c',str(args.cpu),str(LEAN)]
        if not source.is_relative_to(ROOT):cmd+=['-R',str(source.parent)]
        cp=subprocess.run(cmd+['-o',str(target),str(source)],cwd=ROOT,env=env,capture_output=True,text=True)
        text=cp.stdout+cp.stderr;log=output/(name+'.log');log.write_text(text)
        assert cp.returncode==0 and 'error:' not in text and 'sorryAx' not in text,text[-20000:]
        gates={n:{a.strip() for a in raw.split(',')} for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
        assert gates==wanted,(name,gates,wanted)
        parsed.update(gates);built[name]=dict(source=str(source),source_sha256=sha(source),
            olean_path=str(target),olean_sha256=sha(target),log_path=str(log.relative_to(ROOT)),log_sha256=sha(log),
            elapsed_seconds=time.monotonic()-before)
        print(name,'PASS',round(built[name]['elapsed_seconds'],6),flush=True)
    bystem={'Geometry':['semRecords_ready','semRecords_keys','sem_facts','sem_vanish_iff','sem_live_eq'],
            'CNF':[],'Points':['liveSlot_spec','pointCircuit_spec'],'Semantics':['actual_scoped_guard','append_spec'],'Main':['encode_sat']}
    for source in sources:
        target=lib/source.relative_to(ROOT/'lean').with_suffix('.olean')
        compile(source,target,source.stem,{PREFIX+n:expected[PREFIX+n] for n in bystem[source.stem]})
    with tempfile.TemporaryDirectory(prefix='sl3-sem-point5-live12-',dir='/dev/shm') as temporary:
        ram=Path(temporary);dump=ram/'full.cnf';source=ram/'SemPointFiveLive12Final.lean'
        source.write_text(f'''import Final
import BlockedLiftsFinal
import sl3_F_2.sem12_point5_live12_fresh_capacity18.Main
namespace Sl3Rank.Sl3.RamSemPointFiveLive12
set_option pp.fullNames true
theorem model_unconditional (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ σ : ℕ → Bool,(Sat.toCNF Sat.Sem12PointFiveLive12FreshCapacity.encode).eval σ=true :=
  Sat.Sem12PointFiveLive12FreshCapacity.encode_sat RamAffineCap12.unsat
    RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#eval show IO Unit from do
  let s := Sat.Sem12PointFiveLive12FreshCapacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
end Sl3Rank.Sl3.RamSemPointFiveLive12
''')
        finalname='Sl3Rank.Sl3.RamSemPointFiveLive12.model_unconditional'
        compile(source,ram/'SemPointFiveLive12Final.olean','UnconditionalFinal',{finalname:allowed})
        sys.path.insert(0,str(ROOT/'code/sat'));sys.path.insert(0,str(ROOT/'code/verification'))
        import check_centralizer as cc
        from sl3 import TAU
        cc.TERMS=18;enc=cc.encode(TAU);assert(enc.n,len(enc.clauses))==(225133,667195)
        packet_pins={}
        for row in prefix:
            file=Path(row['clauses_file']);packet_pins[str(file)]=sha(file);assert packet_pins[str(file)]==row['clauses_sha256']
            packet=json.loads(file.read_bytes());assert packet['start_var']==enc.n
            enc.n=packet['variables'];enc.clauses.extend(packet['clauses'])
        assert(enc.n,len(enc.clauses))==(1179031,3271075)
        prefix_dimacs=(f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in enc.clauses)).encode()
        assert hashlib.sha256(prefix_dimacs).hexdigest()==PREFIX_CNF_SHA
        del prefix_dimacs
        tail,counts,origins=suffix.build();assert tail.n==1235953 and len(tail.clauses)==130668
        enc.n=tail.n;enc.clauses.extend(tail.clauses)
        expected_bytes=(f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in enc.clauses)).encode()
        actual=dump.read_bytes();assert actual==expected_bytes
        fullsha=hashlib.sha256(actual).hexdigest();suffixsha=hashlib.sha256(''.join(' '.join(map(str,c))+' 0\n' for c in tail.clauses).encode()).hexdigest()
        assert suffixsha=='9c0777b0b98e4df320656519e01b519bda99d260005181966278bb4c02a324c4'
        fullbytes=len(actual);fullclauses=len(enc.clauses);fullvars=enc.n
    for table in [pins,support,tool_pins,inputs,cached,prior_receipts,ram_pins,packet_pins]:
        for path,value in table.items():assert sha(ROOT/path)==value,path
    check_holder();assert manifest.read_bytes()==manifest_bytes
    result=dict(status='UNCONDITIONAL_RAW_ONLY_ACTUAL_SEM_POINT5_LIVE12_MODEL_EXACT_FULL_CNF_LEAN_PASS',
        started_utc=start,stopped_utc=utc(),elapsed_seconds=time.monotonic()-tick,fresh_sources_compiled=5,
        formal_source_hashes=pins,reproducer_source_hashes=tool_pins,reviewed_input_hashes=inputs,
        authenticated_prior_receipt_hashes=prior_receipts,authenticated_prior_source_object_log_and_input_hashes=support,
        authenticated_prior_objects=39,inherited_cached_dependency_olean_hashes=cached,
        rebuilt_objects_and_logs=built,exact_public_axiom_gates={n:sorted(a) for n,a in parsed.items()},
        qualified_actual_append_axioms=sorted(FULL),qualified_axioms=sorted(allowed),axiom_count=127,new_native_premises=0,
        existing_RAM_object_hashes=ram_pins,existing_sealed_prefix_holder=holder,admitted_packet_pins=packet_pins,
        admitted_prefix_packets=19,admitted_prefix_manifest_sha256=PREFIX_MANIFEST_SHA,prefix_CNF_sha256=PREFIX_CNF_SHA,
        counts=counts,full_variables=fullvars,full_clauses=fullclauses,full_CNF_bytes=fullbytes,
        full_CNF_sha256=fullsha,suffix_DIMACS_sha256=suffixsha,lean_python_byte_identical=True,
        checked_actual_radical_bases=28,guard_count=84,scope='exactly not(SEM ownpoint5 AND ownradicallive12)',
        raw_inputs_and_fresh_variables_only=True,original_factor_order_and_whole_mode_scope_preserved=True,
        all_CNF_bytes_tmpfs_only=True,owned_tmpfs_dump_removed=True,existing_RAM_sources_and_holders_unchanged=True,
        production_changed=False,production_admitted=False,solver_calls=0,intrinsic_SEM_rank13_claim=False,
        actual_whole_SEM12_completion_exclusion_proved=False,extension_field_formalization=False,global_rank_claim=None)
    destination.parent.mkdir(parents=True,exist_ok=True);destination.write_text(json.dumps(result,indent=2)+'\n')
    omit={'formal_source_hashes','authenticated_prior_source_object_log_and_input_hashes',
          'inherited_cached_dependency_olean_hashes','rebuilt_objects_and_logs','exact_public_axiom_gates',
          'qualified_axioms','qualified_actual_append_axioms','admitted_packet_pins','existing_sealed_prefix_holder'}
    print(json.dumps({k:v for k,v in result.items() if k not in omit},indent=2))


if __name__=='__main__':main()
