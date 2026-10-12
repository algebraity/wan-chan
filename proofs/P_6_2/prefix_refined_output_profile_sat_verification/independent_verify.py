#!/usr/bin/env python3
"""Independent literal/mask review of the saved necessary prefix-profile SAT."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'code/P_6_2'))
from prefix_profile_reconstruct import reconstruct_prefix_profile

RESULTS = ROOT / 'results/P_6_2/prefix_refined_output_profile'
EXPECTED = {
    'status.json': '81d75f9a62828179ef47f3860c78162355a06a9d337e8da832544906038d8db7',
    'sat_model.json': '14d86b327f4922c5dcb0192689ef7c6e642590250b7701f1a8623ca59c5d4c2f',
    'witness.json': '0ff5e8e0b904195739e6023ea86477c04e150dbeb063f1994d99d6b241583cf2',
    'sat_verification.json': 'e155ccc0f0f5fed1efbe73bcf28219af6e93770bde1d15077d349f6536f291ce',
}
CNF_SHA = '71a7492fdfa847adc1adb694c78c0b9b24c0cd0fd120905fa31593c8ed7ea419'
PREFIX_WORDS = [143, 62, 151]
OUTPUT_WORDS = [27,31,78,83,90,105,119,153,166,180,210,216,234]


def sha(path):
    with path.open('rb') as stream:
        return hashlib.file_digest(stream, 'sha256').hexdigest()


def dot(word, mask):
    result = 0
    for bit in range(8):
        result ^= ((word >> bit) & 1) * ((mask >> bit) & 1)
    return result


def tail_atom(mask, row):
    if mask & (mask-1) == 0:
        return 25 + 8*row + mask.bit_length()-1
    return 129 + 247*row + mask-1-mask.bit_length()


def prefix_atom(mask, row):
    if mask & (mask-1) == 0:
        return 1 + 8*row + mask.bit_length()-1
    return 3496 + 247*row + mask-1-mask.bit_length()


def main():
    paths = {RESULTS/name for name in EXPECTED}
    for name, expected in EXPECTED.items():
        assert sha(RESULTS/name) == expected
    manifest, saved_model, witness, root_report = [json.loads((RESULTS/name).read_text())
        for name in ['status.json','sat_model.json','witness.json','sat_verification.json']]
    assert manifest['status'] == 'PROFILE_SAT_VERIFIED'
    assert manifest['constraint_packets'] == [] and manifest['decisive_epoch'] == 0
    assert manifest['stopped_utc'] == '2026-10-12T01:05:57.041217+00:00'
    assert (manifest['decisive_variables'],manifest['decisive_clauses'],manifest['primary_variables']) == (4236,430961,128)
    for field in ['baseline_artifact_sha256','implementation_sha256']:
        for relative, expected in manifest[field].items():
            p=ROOT/relative;assert sha(p)==expected;paths.add(p)
    cnf, reconstruction, packets = reconstruct_prefix_profile(manifest)
    assert not packets and (cnf.variables,len(cnf.clauses)) == (4236,430961)
    fingerprint=hashlib.sha256(f'p cnf {cnf.variables} {len(cnf.clauses)}\n'.encode())
    values=[None]*(cnf.variables+1)
    assert (saved_model['source_algebra'],saved_model['tensor'])==('P_6_2','prefix_refined_output_weight_profile')
    assert len(saved_model['model'])==4236
    for literal in saved_model['model']:
        assert type(literal) is int and 1<=abs(literal)<=4236
        assert values[abs(literal)] is None
        values[abs(literal)] = literal>0
    assert all(value is not None for value in values[1:])
    literal_count=0
    for index,clause in enumerate(cnf.clauses):
        assert clause
        satisfied=False
        for literal in clause:
            assert type(literal) is int and 1<=abs(literal)<=4236
            satisfied |= values[literal] if literal>0 else not values[-literal]
        assert satisfied, ('falsified clause',index)
        fingerprint.update((' '.join(str(v) for v in clause)+' 0\n').encode())
        literal_count += len(clause)
    assert fingerprint.hexdigest()==reconstruction['cnf_sha256']==manifest['cnf_sha256']==CNF_SHA
    assert literal_count==3760452
    prefixes=[sum(int(values[1+8*row+bit])<<bit for bit in range(8)) for row in range(3)]
    outputs=[sum(int(values[25+8*row+bit])<<bit for bit in range(8)) for row in range(13)]
    assert prefixes==witness['prefix_words']==PREFIX_WORDS
    assert outputs==witness['output_words']==OUTPUT_WORDS==sorted(outputs)
    weights={mask:sum(dot(word,mask) for word in outputs) for mask in range(1,256)}
    assert {str(mask):weight for mask,weight in weights.items()}==witness['weights']
    checked_variables=set()
    for mask in range(1,256):
        for row,word in enumerate(outputs):
            atom=tail_atom(mask,row);assert values[atom]==bool(dot(word,mask));checked_variables.add(atom)
        for row,word in enumerate(prefixes):
            atom=prefix_atom(mask,row);assert values[atom]==bool(dot(word,mask));checked_variables.add(atom)
    assert len(checked_variables)==4080
    # Check all comparator states from the actual unsigned-word comparison.
    for row in range(12):
        x,y=outputs[row],outputs[row+1]
        cursor=3340+13*row
        difference=((x>>7)&1)^((y>>7)&1)
        assert values[cursor]==bool(difference);checked_variables.add(cursor);cursor+=1
        equal_prefix=not difference
        for bit in range(6,0,-1):
            difference=((x>>bit)&1)^((y>>bit)&1)
            assert values[cursor]==bool(difference);checked_variables.add(cursor);cursor+=1
            equal_prefix=equal_prefix and not difference
            assert values[cursor]==bool(equal_prefix);checked_variables.add(cursor);cursor+=1
        assert cursor==3353+13*row
    assert checked_variables==set(range(1,4237))
    quotient_path=ROOT/'proofs/P_6_2/output_quotient_tail_support/certificate.json'
    conditional_path=ROOT/'proofs/P_6_2/all_prefix_conditional_output_support/certificate.json'
    quotient=json.loads(quotient_path.read_text())['all_nonzero_quotient_words']
    conditional=json.loads(conditional_path.read_text())['conditional_bounds']
    assert [record['coordinate_word'] for record in quotient]==list(range(1,256))
    assert len(conditional)==342
    for record in quotient:
        assert weights[record['coordinate_word']] >= record['lower']
    active=0
    for record in conditional:
        row,mask,value=record['prefix_slot'],record['coordinate_word'],record['prefix_evaluation']
        assert row in range(3) and mask in range(1,256) and value in [0,1]
        if dot(prefixes[row],mask)==value:
            active+=1
            assert weights[mask]>=record['conditional_lower']
    assert root_report['status']=='SAVED_PREFIX_PROFILE_SAT_RECHECKED'
    assert root_report['prefix_words']==prefixes and root_report['output_words']==outputs
    for key,value in [('manifest_sha256',EXPECTED['status.json']),('model_sha256',EXPECTED['sat_model.json']),
                      ('witness_sha256',EXPECTED['witness.json']),('cnf_sha256',CNF_SHA),
                      ('variables_checked',4236),('original_clauses_checked',430961),
                      ('unconditional_weights_checked',255),('conditional_bounds_checked',342)]:
        assert root_report[key]==value
    checker=ROOT/'code/P_6_2/verify_prefix_profile_sat.py'
    reconstruct=ROOT/'code/P_6_2/prefix_profile_reconstruct.py'
    assert sha(checker)==root_report['checker_sha256']
    assert sha(reconstruct)==root_report['reconstruction_checker_sha256']
    paths.update([Path(__file__),HERE/'review.md',RESULTS/'sat_verification.md',checker,reconstruct,
                  ROOT/'code/P_6_2/reconstruct.py',quotient_path,conditional_path])
    for module in list(sys.modules.values()):
        file=getattr(module,'__file__',None)
        if file:
            p=Path(file).resolve()
            if p.is_relative_to(ROOT/'code/P_6_2') and p.suffix=='.py':paths.add(p)
    for relative,expected in manifest['baseline_artifact_sha256'].items():assert sha(ROOT/relative)==expected
    for relative,expected in manifest['implementation_sha256'].items():assert sha(ROOT/relative)==expected
    output=dict(status='INDEPENDENT_NECESSARY_PREFIX_PROFILE_SAT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in sorted(paths)},
        source_algebra='P_6_2',tensor='prefix_refined_output_weight_profile',decisive_epoch=0,
        variables_checked=4236,primary_variables=128,original_clauses_checked=430961,signed_literals_checked=literal_count,
        cnf_sha256=CNF_SHA,prefix_words=prefixes,output_words=outputs,weights={str(q):w for q,w in weights.items()},
        unconditional_bounds_checked=255,conditional_records_checked=342,active_conditional_records=active,
        tail_mask_atoms_checked=3315,prefix_mask_atoms_checked=765,comparator_states_checked=156,
        all4236_assignment_bits_independently_bound_to_actual_words_and_comparison=True,
        independent_literal_and_manual_bit_dot_evaluator=True,clause_reconstruction_shared_with_published_encoder=True,
        new_Lean_compilations=False,solver_invocations=False,tensor_formula_asserted=False,rank_bound_asserted=False,
        scope='Complete native SAT assignment for the necessary prefix/output profile only; no input factors, tensor formula or rank consequence.')
    destination=HERE/'agent4_binding.json';encoded=json.dumps(output,indent=2)+'\n'
    if destination.exists():assert destination.read_text()==encoded,'Refusing to change frozen receipt.'
    else:destination.write_text(encoded)
    print(json.dumps({k:v for k,v in output.items() if k not in ['artifact_sha256','weights']},indent=2))


if __name__=='__main__':
    main()
