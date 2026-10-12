#!/usr/bin/env python3
"""Authenticate the accepted common masks and typed branch-semantics bridge."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('helper', HERE/'bind_fiber_masks.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    resultdir = ROOT/'results/P_6_2/output_graph_branch_cover_verification'
    names = ['common_base_accepted_formal_verification.json',
             'common_transition_meanings_formal_verification.json',
             'common_concrete_bridge_formal_verification.json']
    audits = {}
    records = {}
    axioms = set()

    def resolve(path, source, wanted=None, stack=()):
        assert path not in stack
        audit = json.loads(path.read_text())
        assert audit['status'] == 'CHECKED'
        audits[path] = audit
        direct = [r for r in audit['checks'] if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            axioms.update(helper.checked_record(row))
        else:
            reused = [r for r in audit['reused_compilations'] if r['source'] == source]
            assert len(reused) == 1
            link = reused[0]
            previous = ROOT/link['audit']
            assert helper.sha(previous) == link['audit_sha256']
            row = resolve(previous, source, (link['source_sha256'], link['olean_sha256']), stack+(path,))
        if wanted:
            assert (row['source_sha256'], row['olean_sha256']) == wanted
        if source in records:
            old = records[source]
            assert (old['source_sha256'], old['olean_sha256']) == (row['source_sha256'], row['olean_sha256'])
        records[source] = row
        return row

    counts = []
    for name in names:
        path = resultdir/name
        audit = json.loads(path.read_text())
        seen = set()
        for row in audit['checks']+audit['reused_compilations']:
            assert row['source'] not in seen
            seen.add(row['source'])
            resolve(path, row['source'], (row['source_sha256'], row['olean_sha256']))
        for source in seen:
            for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT/source).read_text(), re.M):
                assert 'lean/'+module.replace('.', '/')+'.lean' in seen
        counts.append(len(seen))
    assert counts == [274, 349, 356]
    leaf = 'lean/P_6_2/output_graph_branch_cover_verification/'
    endpoints = {
        'CommonBaseAccepted.lean': ['all_base_blocks', 'base_checked'],
        'CommonTransitionMeanings.lean': ['checked_projected_transition'],
        'CommonConcreteBridge.lean': ['certified_mask_system_actual', 'certified_branch_semantics'],
    }
    for source, decls in endpoints.items():
        for decl in decls:
            assert 'CommonMasks.'+decl in records[leaf+source]['stdout']
    base = (ROOT/(leaf+'CommonBaseAccepted.lean')).read_text()
    assert 'theorem base_checked : BaseChecked' in base
    assert 'v.val/32' in base and 'v.val%32' in base and 'Fin 64' in base
    transition = (ROOT/(leaf+'CommonTransitionMeanings.lean')).read_text()
    assert '(ha : a<256)' in transition and '(hv : v.val/8=a)' in transition
    assert 'SpanTransition e parent child v' in transition
    bridge = (ROOT/(leaf+'CommonConcreteBridge.lean')).read_text()
    for premise in ['(hd : ∀ i,dependencies i=fiberMask (spans i))',
                    '(hcovers : ∀ i : Nat,i<c.descriptorCount',
                    '(htransitions : ∀ t : Nat,t<c.transitionCount',
                    '(hfix : ∀ v : Word,c.fixedMask v.val=fixedMasks[v.val]!)']:
        assert premise in bridge
    assert 'certifiedMaskSystem base_checked normalization_check spans dependencies hd' in bridge
    assert 'exact checked_projected_transition _ _ _ _ ha he v hv' in bridge
    prior = HERE/'agent4_common_mask_meanings_binding.json'
    previous = json.loads(prior.read_text())
    for name in ['CommonMaskData.lean', 'CommonMaskMeanings.lean']:
        assert previous['artifact_sha256'][leaf+name] == records[leaf+name]['source_sha256']
    paths = [Path(__file__), HERE/'bind_fiber_masks.py', *audits,
             *(ROOT/source for source in records), prior,
             HERE/'agent4_span_fiber_chunks_binding.json',
             HERE/'agent4_updated_generic_bridges_binding.json', HERE/'cached_masks.md']
    result = dict(
        status='INDEPENDENT_ACCEPTED_COMMON_MASKS_AND_CONDITIONAL_TYPED_BRANCH_SEMANTICS_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in paths},
        accepted_base_assembly_closure=274,
        projected_transition_meaning_closure=349,
        certified_branch_semantics_closure=356,
        authenticated_unique_source_object_records=len(records),
        all_project_local_imports_and_exact_reuse_commitments_authenticated=True,
        accepted_all_2048_actual_base_rows_and_64_stabilizer_intersections=True,
        numerical_quotient_transition_to_typed_span_union_reviewed=True,
        all_natural_fiber_and_descriptor_and_transition_and_fixed_lookup_premises_explicit=True,
        actual_mask_system_endpoint_authenticated=True,
        conditional_typed_branch_semantics_endpoint_authenticated=True,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        all_concrete_descriptor_or_row_acceptance_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Authenticate accepted actual common mask meanings and the exact bridge to typed branch semantics. Every supplied dependency getter identity, descriptor cover, numerical transition and fixed lookup remains explicit. Literal all-case row acceptance and the final ordinary-rank theorem remain separate.')
    out = HERE/'agent4_common_concrete_bridge_binding.json'
    encoded = json.dumps(result, indent=2)+'\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
