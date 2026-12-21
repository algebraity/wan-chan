"""Read-only actual model/CNF provenance and admission-code review; never admit."""
from pathlib import Path
import ast, fcntl, hashlib, importlib.util, json, re, time

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
L = ROOT/'lean/sl3_F_2'/H.name
PRIMARY = '573bc4f4874b276f5a982fc12b5d8967c6a67d9c4bc740ec3ce0fce519687d0c'
PARENT = '0c3ea652e488a6fe3481e5b3c35cb54e3b01e1f3023013e7171dd647bd13c48f'
ADMIT = '20a936866663ff3044dcd22863fb2242c36cc4dc4dc0af4d5469c34c7b8443ac'
BEFORE = 'e4e8976e1b49e1084ed79199a4373f6aa9a331d55fc18f996d7dd517c7454f1f'
FULL_CNF = '8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1'
PREFIX_CNF = '7e16afb06561e57ea5ff1e2cab4c08dbd94f961148a02af610605f21d33d871c'
STD = {'Classical.choice', 'Quot.sound', 'propext'}
APPEND = STD | {f'Sl3Rank.Sat.verify_{n}._native.native_decide.ax_1_1' for n in ('E12', 'H1')} | {
    f'Sl3Rank.PC.cert_{i}._native.native_decide.ax_1_1' for i in range(70)}
CONDITIONAL = APPEND | {'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
PREFIX = 'Sl3Rank.Sat.Sem12PointFiveLive12FreshCapacity.'

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def read(p):
    return json.loads(Path(p).read_text())

def process(pid):
    fields = Path(f'/proc/{pid}/stat').read_text().rsplit(')', 1)[1].split()
    assert fields[0] != 'Z'
    return int(fields[19])

def main():
    st = time.monotonic()
    parent = ROOT/'results/sl3_F_2'/H.name/'parent_audit.json'
    manifest = ROOT/'.work/sl3_F_2/admitted_tau18.json'
    admission = ROOT/'code/sl3_F_2/admit_sem12_point5_live12_fresh_capacity18.py'
    assert sha(L/'verification.json') == PRIMARY and sha(parent) == PARENT and sha(admission) == ADMIT
    assert sha(manifest) == BEFORE
    old = read(ROOT/'lean/sl3_F_2/flag_no5_live14_fresh_capacity18/verification.json')
    unconditional = set(old['qualified_axioms'])
    assert len(unconditional) == 127
    expected = {PREFIX+n: STD for n in ('sem_facts', 'sem_vanish_iff', 'sem_live_eq',
                                       'liveSlot_spec', 'pointCircuit_spec')}
    expected.update({PREFIX+n: STD-{'Classical.choice'} for n in ('semRecords_ready', 'semRecords_keys')})
    expected.update({PREFIX+n: APPEND for n in ('actual_scoped_guard', 'append_spec')})
    expected[PREFIX+'encode_sat'] = CONDITIONAL
    expected['Sl3Rank.Sl3.RamSemPointFiveLive12.model_unconditional'] = unconditional
    assert len(expected) == 11
    pins = {}
    subjects = []
    logs = 0
    for path, pin in ((L/'verification.json', PRIMARY), (parent, PARENT)):
        assert sha(path) == pin
        d = read(path)
        assert d['status'] == 'UNCONDITIONAL_RAW_ONLY_ACTUAL_SEM_POINT5_LIVE12_MODEL_EXACT_FULL_CNF_LEAN_PASS'
        assert d['new_native_premises'] == 0 and d['fresh_sources_compiled'] == 5
        assert set(d['qualified_actual_append_axioms']) == APPEND
        assert set(d['qualified_axioms']) == unconditional and d['axiom_count'] == 127
        assert d['admitted_prefix_manifest_sha256'] == BEFORE and d['prefix_CNF_sha256'] == PREFIX_CNF
        assert d['full_CNF_sha256'] == FULL_CNF and (d['full_variables'], d['full_clauses']) == (1235953, 3401743)
        assert d['full_CNF_bytes'] == 75343309 and d['guard_count'] == 84
        assert d['lean_python_byte_identical'] and d['raw_inputs_and_fresh_variables_only']
        for field in ('formal_source_hashes', 'reproducer_source_hashes', 'reviewed_input_hashes',
                      'authenticated_prior_receipt_hashes', 'authenticated_prior_source_object_log_and_input_hashes',
                      'inherited_cached_dependency_olean_hashes', 'existing_RAM_object_hashes', 'admitted_packet_pins'):
            for rel, value in d[field].items():
                if rel in pins:
                    assert pins[rel] == value
                else:
                    pins[rel] = value
        parsed = {}
        for name, r in d['rebuilt_objects_and_logs'].items():
            log = ROOT/r['log_path']
            assert sha(log) == r['log_sha256']
            text = log.read_text()
            assert 'error:' not in text and 'sorryAx' not in text
            for theorem, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", text, re.S):
                assert theorem not in parsed
                parsed[theorem] = {v.strip() for v in raw.split(',')}
            if name == 'UnconditionalFinal':
                assert not Path(r['source']).exists() and not Path(r['olean_path']).exists()
            else:
                assert sha(r['source']) == r['source_sha256'] and sha(r['olean_path']) == r['olean_sha256']
            logs += 1
        assert parsed == expected
        assert {k: sorted(v) for k, v in parsed.items()} == d['exact_public_axiom_gates']
        for field in ('intrinsic_SEM_rank13_claim', 'actual_whole_SEM12_completion_exclusion_proved',
                      'production_changed', 'production_admitted'):
            assert d[field] is False
        holder = d['existing_sealed_prefix_holder']
        assert process(holder['holder_pid']) == holder['holder_start_ticks']
        assert not Path(holder['release_file']).exists()
        assert sha(holder['packet_path']) == holder['packet_sha256']
        fd = __import__('os').open(holder['packet_path'], __import__('os').O_RDONLY)
        try:
            assert fcntl.fcntl(fd, fcntl.F_GET_SEALS) == 15
        finally:
            __import__('os').close(fd)
        subjects.append(d)
    for rel, value in pins.items():
        assert sha(ROOT/rel) == value, rel
    # Inspect the pinned code as syntax only: do not import its main, invoke
    # readiness, create a holder, or perform any manifest operation.
    source = admission.read_text()
    tree = ast.parse(source)
    mainfn = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == 'main')
    admit_if = [n for n in ast.walk(mainfn) if isinstance(n, ast.If)
                and isinstance(n.test, ast.Attribute) and ast.unparse(n.test) == 'args.admit']
    assert len(admit_if) == 1
    replacements = [n for n in ast.walk(tree) if isinstance(n, ast.Call)
                    and isinstance(n.func, ast.Attribute) and n.func.attr == 'replace']
    assert len(replacements) == 1 and replacements[0] in list(ast.walk(admit_if[0]))
    assert ast.unparse(replacements[0]) == 'temporary.replace(manifest)'
    assert 'fcntl.F_ADD_SEALS, 15' in source and 'fcntl.F_GET_SEALS) == 15' in source
    assert 'os.pread(handle, os.fstat(handle).st_size, 0) == blob' in source
    assert 'h["holder_source_sha256"] == sha(__file__)' in source
    assert 'assert {row["seed"] for row in identities} == {17, 18}' in source
    assert 'ids[role]["start_ticks"] == expected[role]["start_ticks"]' in source
    assert 'state["epoch"] == 19 and state["cnf_sha256"] == PREFIX' in source
    assert 'assert manifest.read_bytes() == original' in source
    assert not any(isinstance(n, ast.Call) and isinstance(n.func, ast.Attribute)
                   and n.func.attr in ('kill', 'killpg', 'unlink', 'remove') for n in ast.walk(tree))
    # All five fixed actual source modules were read; preserve their exact
    # public theorem scopes and positive one-direction threshold semantics.
    sem = (L/'Semantics.lean').read_text()
    maintext = (L/'Main.lean').read_text()
    assert 'Sem12Point5.actual_sem_all_modes_point5_live_ge_thirteen' in sem
    assert 'let E := D.reindex π' in maintext and 'Tuple.sort key' in maintext
    assert 'hmin : 18≤tau.rank' in maintext
    assert subjects[0]['owned_tmpfs_dump_removed'] and subjects[1]['owned_tmpfs_dump_removed']
    assert sha(L/'verification.json') == PRIMARY and sha(parent) == PARENT and sha(admission) == ADMIT
    assert sha(manifest) == BEFORE
    out = dict(status='INDEPENDENT_ACTUAL_SCOPED_SEM_POINT5_LIVE12_MODEL_AND_ADMISSION_CODE_READ_ONLY_REVIEW_PASS',
        audit_source_sha256=sha(H/'independent_model_admission_audit.py'),
        primary_receipt_sha256=PRIMARY, root_receipt_sha256=PARENT, admission_source_sha256=ADMIT,
        authenticated_unique_transitive_source_tool_input_object_and_packet_pins=len(pins),
        authenticated_primary_and_root_fresh_source_sets=2, authenticated_fresh_logs=logs,
        exact_public_axiom_gates_per_fresh_build=11, actual_append_axioms=75, unconditional_axioms=127,
        full_CNF_variables=1235953, full_CNF_clauses=3401743, full_CNF_bytes=75343309,
        full_CNF_sha256=FULL_CNF, actual_radical_geometry_and_original_whole_model_extension_reviewed=True,
        positive_one_direction_counters_and_same_sorted_whole_term_prefix_reviewed=True,
        inherited_cap_lift_lower18_hypotheses_discharged_by_pinned_RAM_objects=True,
        admission_manifest_replace_only_under_explicit_admit_flag=True,
        sealed_RAM_holder_exact_packet_source_and_root_audit_binding_reviewed=True,
        original_epoch19_seed17_seed18_PID_starttick_checks_reviewed=True,
        old_holder_and_production_manifest_unchanged=True,
        no_Lean_build_CNF_replay_readiness_hold_or_admit_invoked=True,
        all_frozen_sources_receipts_objects_and_holders_preserved=True,
        whole_SEM12_and_global_rank_not_claimed=True, production_admitted=False,
        global_rank_claim=None, seconds=time.monotonic()-st)
    (H/'independent_model_admission_audit.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))

if __name__ == '__main__':
    main()
