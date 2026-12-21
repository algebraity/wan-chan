#!/usr/bin/env python3
"""Read-only T7 replay preparation review; all synthetic events stay in RAM.

Audits the concrete five-packet prefix and native build. No production T7
solver replay or mathematical rank conclusion is started by this program.
"""
import argparse
from collections import Counter
import contextlib
import copy
from datetime import datetime
import fcntl
import hashlib
import importlib.util
import io
import json
import os
from pathlib import Path
import stat
import subprocess
import sys
from unittest.mock import patch

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
BUILD = ROOT / '.work/agent1/T_7_2/verification-bin'
SPECS = [
    ('normalization_injection.json', 'proofs/T_7_2/bilateral_socle_normalization/agent4_packet_binding.json', 'e3f1387339a10782a8e9ded19a89e36f932c617135d9f5fccc0b74828cb3e798'),
    ('residual_projection_injection.json', 'proofs/T_7_2/residual_projection_support/agent4_packet_binding.json', '2c64e2da110c41b71ec347880e58ddf2e333623da1f5e05859a631e14523c2fb'),
    ('residual_monomial_injection.json', 'proofs/T_7_2/normalized_residual_support/agent4_monomial_binding.json', '7f802979cf2449e4fffcadaa4fc8643a25de812919fff2c50cd9d744cf4842bd'),
    ('residual_input_injection.json', 'proofs/T_7_2/residual_hyperplane_multiplicities/agent4_input_binding.json', '580c8a1e6a511699be4937178a0eec3ca8f2f5b441a36755706966cd33a44baa'),
    ('small_output_injection.json', 'proofs/T_7_2/normalized_residual_support/agent4_small_output_binding.json', 'b347c5a075d07ea7de952331d8cac32262bac657499153c0c2c5817010e5d4b7'),
]
FIELDS = {'name', 'tensor', 'dimension', 'output_dimension', 'field', 'rank', 'input_variables', 'variables', 'clauses'}


def digest(p):
    p = Path(p)
    assert p.is_file() and not p.is_symlink(), str(p)
    return hashlib.sha256(p.read_bytes()).hexdigest()


def load(name,p):
    spec = importlib.util.spec_from_file_location(name,p)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def independent_baseline():
    rows=[]
    def conjunction(x,y,z):
        rows.extend([[-z,x],[-z,y],[z,-x,-y]])
    def exclusive(x,y,z):
        rows.extend([[x,y,-z],[x,-y,z],[-x,y,z],[-x,-y,-z]])
    for term in range(17):
        for i in range(7):
            for j in range(7):
                conjunction(1+7*term+i,120+7*term+j,358+49*term+7*i+j)
    for i in range(7):
        for j in range(7):
            for k in range(7):
                start=1191+32*(49*i+7*j+k)
                for term in range(17):
                    conjunction(358+49*term+7*i+j,239+7*term+k,start+term)
                previous=start
                for term in range(1,16):
                    state=start+16+term
                    exclusive(previous,start+term,state)
                    previous=state
                last=start+16
                rows.extend([[previous,last],[-previous,-last]] if i+j==k else [[previous,-last],[-previous,last]])
    assert len(rows)==41258
    return rows


def dimacs(variables,rows):
    return (f'p cnf {variables} {len(rows)}\n'+''.join(' '.join(map(str,row))+' 0\n' for row in rows)).encode()


def build_review():
    receipt_path=BUILD/'build_receipt.json'
    receipt=json.loads(receipt_path.read_bytes())
    assert receipt['status']=='BUILT' and receipt['all_inputs_unchanged'] is True
    checker=ROOT/'code/C_6_2/rup_check.cpp'
    adapter=ROOT/'code/T_6_2/replay_cadical.cpp'
    commands=receipt['commands']
    assert len(commands)==2
    assert commands[0]['command']==['c++','-O2','-std=c++17',str(checker),'-o',str(BUILD/'rup_check')]
    native_root=Path(commands[1]['command'][3][2:]).parent
    assert commands[1]['command']==['c++','-O2','-std=c++17','-I'+str(native_root/'src'),str(adapter),str(native_root/'build/libcadical.a'),'-o',str(BUILD/'replay_cadical')]
    expected_inputs=[checker,adapter,native_root/'src/cadical.hpp',native_root/'src/tracer.hpp',native_root/'build/libcadical.a']
    assert set(receipt['inputs_pinned_before_commands'])==set(map(str,expected_inputs))
    for p,expected in receipt['inputs_pinned_before_commands'].items():
        assert digest(p)==expected
    assert set(receipt['binary_sha256'])=={'rup_check','replay_cadical'}
    for name,expected in receipt['binary_sha256'].items():
        assert digest(BUILD/name)==expected
    assert receipt['build_source_sha256']==digest(ROOT/'code/T_7_2/build_replay.py')
    for command in commands:
        assert command['exitcode']==0
        assert datetime.fromisoformat(receipt['started_utc']) <= datetime.fromisoformat(command['started_utc']) <= datetime.fromisoformat(command['stopped_utc']) <= datetime.fromisoformat(receipt['stopped_utc'])
    assert commands[0]['stopped_utc'] <= commands[1]['started_utc']
    version=subprocess.run(['c++','--version'],capture_output=True,text=True,check=True).stdout.splitlines()[0]
    assert version==receipt['compiler_version']
    return {'status':'EXACT_ACTUAL_REPLAY_BUILD_ARTIFACTS_AUTHENTICATED',
            'actual_build_receipt':str(receipt_path.relative_to(ROOT)),
            'actual_build_receipt_sha256':digest(receipt_path),
            'actual_checker_source':'code/C_6_2/rup_check.cpp',
            'actual_unlimited_adapter_source':'code/T_6_2/replay_cadical.cpp',
            'checker_compile_command_links_no_CaDiCaL_library':True,
            'successful_original_commands':commands,
            'all_original_input_sha256':receipt['inputs_pinned_before_commands'],
            'actual_binary_sha256':receipt['binary_sha256'],'compiler_version':version}


def reconstruction_review(manifest,reconstruction,packets):
    assert len(manifest['constraint_packets']) >= 5
    rows=independent_baseline()
    variables=12166
    expected_prefixes=[(variables,copy.deepcopy(rows))]
    assert hashlib.sha256(dimacs(variables,rows)).hexdigest()=='d67e71b46a6c3538e5dec7675b15ee2fef21e5854252420e1f665158769ae734'
    receipts=[]
    for number,(receipt_name,binding_name,binding_hash) in enumerate(SPECS,1):
        receipt_path=ROOT/'results/T_7_2/rank17'/receipt_name
        receipt=json.loads(receipt_path.read_bytes())
        assert receipt['epoch']==number and receipt['independent_binding']==binding_name
        assert receipt['independent_binding_sha256']==binding_hash==digest(ROOT/binding_name)
        binding=json.loads((ROOT/binding_name).read_bytes())
        assert binding['status'].startswith('INDEPENDENT_T7_') and binding['status'].endswith('_PASSED')
        for name,expected in binding['artifact_sha256'].items():
            assert digest(ROOT/name)==expected
        certificate=ROOT/receipt['literal_certificate']
        assert digest(certificate)==receipt['literal_certificate_sha256']
        packet=json.loads(certificate.read_bytes())
        assert set(packet)==FIELDS
        mathematical=hashlib.sha256(json.dumps(packet,sort_keys=True,separators=(',',':')).encode()).hexdigest()
        assert mathematical==receipt['mathematical_packet_sha256']==binding['mathematical_packet_sha256']
        assert packet['input_variables']==variables
        formal=ROOT/receipt['formal_audit']
        assert digest(formal)==receipt['formal_audit_sha256']
        assert json.loads(formal.read_bytes())['status']=='CHECKED'
        assert digest(ROOT/receipt['constraint_generator'])==receipt['constraint_generator_sha256']
        entry=manifest['constraint_packets'][number-1]
        assert entry['epoch']==number and entry['clauses']==len(packet['clauses'])==receipt['added_clauses']
        assert entry['sha256']==receipt['applied_packet_sha256']
        assert packet['variables']==receipt['variables']
        variables=packet['variables']
        rows.extend(packet['clauses'])
        assert len(rows)==receipt['clauses']
        prefix_hash=hashlib.sha256(dimacs(variables,rows)).hexdigest()
        assert [value for key,value in receipt.items() if key.endswith('_dimacs_sha256')]==[prefix_hash]
        if packets is not None:
            original_path=packets/entry['file']
            assert digest(original_path)==entry['sha256']
            original=json.loads(original_path.read_bytes())
            assert original['lean_verified'] is True
            assert {key:original[key] for key in FIELDS}==packet
        expected_prefixes.append((variables,copy.deepcopy(rows)))
        receipts.append({'epoch':number,'public_insertion_receipt':str(receipt_path.relative_to(ROOT)),
                         'public_insertion_receipt_sha256':digest(receipt_path),
                         'literal_certificate':receipt['literal_certificate'],
                         'literal_certificate_sha256':digest(certificate),
                         'independent_binding':binding_name,'independent_binding_sha256':binding_hash,
                         'formal_audit':receipt['formal_audit'],'formal_audit_sha256':digest(formal),
                         'mathematical_packet_sha256':mathematical,'applied_packet_sha256':entry['sha256']})
    prefix_reports=[]
    for epoch,(expected_variables,expected_rows) in enumerate(expected_prefixes):
        actual,report=reconstruction.reconstruct(manifest,epoch=epoch)
        assert actual.variables==expected_variables and actual.clauses==expected_rows
        expected_bytes=dimacs(expected_variables,expected_rows)
        assert actual.dimacs().encode()==expected_bytes
        if packets is not None:
            private,_=reconstruction.reconstruct(manifest,epoch=epoch,packet_directory=packets)
            assert private.dimacs().encode()==expected_bytes
        prefix_reports.append({'epoch':epoch,'variables':actual.variables,'clauses':len(actual.clauses),
                               'cnf_sha256':hashlib.sha256(expected_bytes).hexdigest()})
    assert prefix_reports[5]['cnf_sha256']=='ca0675c297470518d8c9900257fae94735fd18ec2a903def767ed0e318b35629'
    older=copy.deepcopy(manifest)
    older.update(status='UNSAT_VERIFIED',decisive_epoch=4,decisive_variables=12292,decisive_clauses=68188)
    old_cnf,old_report=reconstruction.reconstruct(older)
    assert old_report['epoch']==4 and old_cnf.dimacs().encode()==dimacs(*expected_prefixes[4])
    negative_cases={}
    for name,change in {
        'wrong_field':{'field':3},'wrong_tensor':{'tensor':'cyclic'},
        'wrong_dimensions':{'tensor_dimensions':[6,6,7]},'wrong_primary_allocation':{'primary_variables':356},
        'changed_base_hash':{'base_cnf_sha256':'0'*64},
        'wrong_current_counts':{'clauses':manifest['clauses']+1}}.items():
        altered=copy.deepcopy(manifest)
        altered.update(change)
        try:
            reconstruction.reconstruct(altered,epoch=len(altered['constraint_packets']))
        except ValueError:
            negative_cases[name]='REJECTED'
        else:
            raise AssertionError('Malformed reconstruction accepted: '+name)
    try:
        reconstruction.reconstruct(older,epoch=-1)
    except ValueError:
        negative_cases['negative_epoch']='REJECTED'
    else:
        raise AssertionError('Negative epoch accepted')
    return {'status':'INDEPENDENT_EXACT_FIVE_PACKET_PREFIX_RECONSTRUCTION_PASSED',
            'prefixes':prefix_reports,'public_receipt_bindings':receipts,
            'closed_index_baseline_reconstructed_without_importing_emitter':True,
            'all_ordered_original_clauses_and_exact_dimacs_bytes_compared':True,
            'all_six_public_only_prefixes_checked':True,
            'all_six_retained_approved_packet_prefixes_checked':packets is not None,
            'older_decisive_epoch_memory_only_copy_selected':4,
            'malformed_manifest_cases':negative_cases,
            'synthetic_older_status_is_not_a_T7_UNSAT_result':True}


def stream_refusal_review(manifest):
    stream=load('independent_t7_stream_refusal',ROOT/'code/T_7_2/stream_verify.py')
    fake_manifest=ROOT/'.work/agent4/T_7_2/ram_replay_review/memory_only_manifest.json'
    fake_output=ROOT/'.work/agent4/T_7_2/ram_replay_review/must_not_exist.json'
    assert not fake_output.exists()
    original_read=Path.read_bytes
    refusals={}
    for status in ['RUNNING','SAT_VERIFIED','UNSAT_UNVERIFIED']:
        memory=copy.deepcopy(manifest)
        memory['status']=status
        encoded=json.dumps(memory).encode()
        def read(p):
            return encoded if p==fake_manifest else original_read(p)
        stderr=io.StringIO()
        with patch.object(Path,'read_bytes',read),patch.object(sys,'argv',[
            str(ROOT/'code/T_7_2/stream_verify.py'),'--manifest',str(fake_manifest),
            '--build',str(BUILD),'--output',str(fake_output)]),\
            patch.object(subprocess,'Popen',side_effect=AssertionError('Production process launch forbidden in refusal check')),contextlib.redirect_stderr(stderr):
            try:
                stream.main()
            except SystemExit as error:
                assert error.code==2
            else:
                raise AssertionError('Non-UNSAT manifest was not refused')
        assert 'actual completed inline-verified UNSAT search' in stderr.getvalue()
        assert not fake_output.exists()
        refusals[status]='REFUSED_BEFORE_ANY_SOLVER_OR_CHECKER_PROCESS'
    return {'status':'ACTUAL_STREAM_ENTRY_REFUSALS_CHECKED_IN_MEMORY_ONLY',
            'manifest_statuses':refusals,'any_production_process_started':False,
            'any_fake_manifest_or_replay_report_written':False}


def synthetic_review():
    shared=load('independent_t7_shared_transport_review',ROOT/'code/C_6_2/stream_verify.py')
    shared.SCRATCH=BUILD
    def originals(clauses):
        return ''.join(f'o {i} '+' '.join(map(str,clause))+' 0\n' for i,clause in enumerate(clauses,1))
    def added(identifier,clause,hints):
        return f'a {identifier} '+' '.join(map(str,clause))+' 0 '+' '.join(map(str,hints))+' 0\n'
    contradictory=[[1],[-1]]
    valid=originals(contradictory)+added(3,[],[1,2])+'z 20\n'
    restore_axioms=[[1],[-1,2],[-2]]
    restore_prefix=originals(restore_axioms)+added(4,[2],[1,2])+'w 4\nd 4\n'
    cases=[
        ('valid_contradictory_units',contradictory,valid,0),
        ('unauthorized_original',contradictory,originals([[2]])+'z 20\n',1),
        ('unknown_hint',contradictory,originals(contradictory)+added(3,[],[99])+'z 20\n',1),
        ('unproved_empty',contradictory,originals(contradictory)+added(3,[],[])+'z 20\n',1),
        ('omitted_original',contradictory+[[2]],valid,1),
        ('nonunit_antecedent',[[1,2]],originals([[1,2]])+added(2,[],[1])+'z 20\n',1),
        ('no_checked_empty',contradictory,originals(contradictory)+'z 20\n',1),
        ('events_after_conclusion',contradictory,valid+'d 1\n',1),
        ('valid_saved_restoration',restore_axioms,restore_prefix+'r 4 2 0\n'+added(5,[],[4,3])+'z 20\n',0),
        ('changed_saved_restoration',restore_axioms,restore_prefix+'r 4 -2 0\n'+added(5,[],[4,3])+'z 20\n',1),
    ]
    summaries={}
    seals=fcntl.F_SEAL_WRITE|fcntl.F_SEAL_GROW|fcntl.F_SEAL_SHRINK|fcntl.F_SEAL_SEAL
    for name,axioms,events,expected in cases:
        descriptor,contents=shared.sealed_axioms(axioms)
        try:
            assert fcntl.fcntl(descriptor,fcntl.F_GET_SEALS)&seals==seals
            assert os.pread(descriptor,len(contents),0)==contents
            try:
                os.write(descriptor,b' ')
            except PermissionError:
                pass
            else:
                raise AssertionError('Sealed originals writable')
            run=subprocess.run([str(BUILD/'rup_check'),f'/proc/self/fd/{descriptor}'],
                               input=events.encode(),capture_output=True,pass_fds=(descriptor,),timeout=10)
            assert run.returncode==expected,name
            if expected==0:
                assert run.stdout.startswith(b'UNSAT_RUP_RAM_CHECKED ')
            else:
                assert run.stderr.startswith(b'REJECTED: ')
            summaries[name]={'expected_exitcode':expected,'actual_exitcode':run.returncode,
                             'statistics':run.stdout.decode(),'diagnostic':run.stderr.decode()}
        finally:
            os.close(descriptor)

    native_popen=subprocess.Popen
    descriptors=[]
    def observed_popen(command,*args,**kwargs):
        if Path(command[0]).name=='rup_check':
            assert stat.S_ISFIFO(os.fstat(kwargs['stdin']).st_mode)
            fd=int(command[1].rsplit('/',1)[1])
            assert kwargs['pass_fds']==(fd,)
            assert fcntl.fcntl(fd,fcntl.F_GET_SEALS)&seals==seals
            descriptors.append('checker: anonymous_pipe_stdin; sealed_original_memfd')
        elif Path(command[0]).name=='replay_cadical':
            fd=int(command[1])
            assert stat.S_ISFIFO(os.fstat(fd).st_mode) and kwargs['pass_fds']==(fd,)
            descriptors.append('adapter: anonymous_pipe_proof_output')
        else:
            raise AssertionError('Unexpected native process')
        return native_popen(command,*args,**kwargs)
    tiny=shared.CNF()
    tiny.variables=1
    tiny.clauses=contradictory
    with patch.object(subprocess,'Popen',observed_popen):
        result=shared.replay(tiny,seconds=2,seed=0)
    assert result['status']=='UNSAT_INDEPENDENT_RUP_RAM_CHECKED'
    assert (result['variables'],result['clauses'],result['solver_exitcode'],result['checker_exitcode'])==(1,2,20,0)
    assert len(descriptors)==2
    return {'status':'SYNTHETIC_ONLY_RAM_CHECKER_AND_ADAPTER_CALIBRATION_PASSED',
            'checker_cases':summaries,'actual_memfd_seals_and_write_rejection_checked':True,
            'actual_observed_descriptors':descriptors,
            'tiny_synthetic_adapter_roundtrip':{k:result[k] for k in ['status','variables','clauses','solver_exitcode','checker_exitcode','solver_statistics','checker_statistics','proof_transport']},
            'actual_adapter_source':'code/T_6_2/replay_cadical.cpp',
            'all_synthetic_events_generated_and_consumed_in_memory':True,
            'proof_bytes_written_to_disk':False,'any_T7_unsat_or_rank_conclusion_claimed':False}


def verify(manifest_path,packets):
    sources=[ROOT/p for p in ['code/T_7_2/reconstruct.py','code/T_7_2/build_replay.py','code/T_7_2/stream_verify.py',
        'code/T_7_2/encode.py','code/C_6_2/encode.py','code/C_6_2/stream_verify.py','code/C_6_2/rup_check.cpp','code/T_6_2/replay_cadical.cpp']]
    source_pins={str(p.relative_to(ROOT)):digest(p) for p in sources}
    build=build_review()
    sys.path.insert(0,str(ROOT/'code/T_7_2'))
    import reconstruct
    contents=Path(manifest_path).read_bytes()
    manifest=json.loads(contents)
    prefixes=reconstruction_review(manifest,reconstruct,packets)
    refusals=stream_refusal_review(manifest)
    synthetic=synthetic_review()
    for p,expected in source_pins.items():
        assert digest(ROOT/p)==expected
    for p,expected in build['all_original_input_sha256'].items():
        assert digest(p)==expected
    for name,expected in build['actual_binary_sha256'].items():
        assert digest(BUILD/name)==expected
    return {'status':'INDEPENDENT_T7_RAM_REPLAY_PREPARATION_REVIEW_PASSED',
            'reviewed_packet_prefix_last_epoch':5,'observed_search_manifest_sha256':hashlib.sha256(contents).hexdigest(),
            'observed_search_manifest_status':manifest['status'],
            'build_authentication':build,'independent_reconstruction':prefixes,
            'actual_entry_refusal_checks':refusals,'synthetic_only_calibration':synthetic,
            'source_pinned_before_checks_and_unchanged_at_completion':source_pins,
            'all_build_inputs_and_binary_bytes_rehashed_after_calibration':True,
            'production_T7_replay_started':False,'T7_UNSAT_or_tensor_rank_claimed':False,
            'scope':'Actual code/protocol and concrete five-packet reconstruction preparation, plus explicitly synthetic-only native calibration. A decisive production replay and final ordinary-rank composition require separate actual receipts.'}


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--manifest',type=Path,default=ROOT/'results/T_7_2/rank17/status.json')
    parser.add_argument('--packets',type=Path)
    args=parser.parse_args()
    print(json.dumps(verify(args.manifest,args.packets),indent=2))
