#!/usr/bin/env python3
"""Authenticate the conditional exact ordinary rank endpoint and actual witness."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
HELPER = HERE.parent / 'output_graph_branch_cover_verification/bind_fiber_masks.py'
spec = importlib.util.spec_from_file_location('helper', HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    path = ROOT / 'results/P_6_2/rank_17_certification/conditional_formal_verification.json'
    assert helper.sha(path) == 'ec89a1a5ef5b696c90d235a67dc12cef06caf8cac65ef2713538f04f48eba80e'
    audits, resolved, records, axioms = {}, {}, {}, set()

    def load(p):
        if p not in audits:
            a = json.loads(p.read_text())
            assert a['status'] == 'CHECKED'
            audits[p] = a
        return audits[p]

    def resolve(p, source, wanted, stack=()):
        assert p not in stack
        key = (p, source, wanted)
        if key in resolved:
            return resolved[key]
        a = load(p)
        direct = [r for r in a.get('checks', []) if r['source'] == source]
        assert len(direct) <= 1
        if direct:
            row = direct[0]
            if source not in records:
                axioms.update(helper.checked_record(row))
        else:
            reused = [r for r in a.get('reused_compilations', []) if r['source'] == source]
            assert len(reused) == 1
            link = reused[0]
            previous = ROOT / link['audit']
            assert helper.sha(previous) == link['audit_sha256']
            row = resolve(previous, source, (link['source_sha256'], link['olean_sha256']), stack + (p,))
        assert (row['source_sha256'], row['olean_sha256']) == wanted
        if source in records:
            assert (records[source]['source_sha256'], records[source]['olean_sha256']) == wanted
        records[source] = row
        resolved[key] = row
        return row

    audit = load(path)
    assert len(audit['checks']) == 1 and len(audit['reused_compilations']) == 337
    scope = set()
    for item in audit['checks'] + audit['reused_compilations']:
        source = item['source']
        assert source not in scope
        scope.add(source)
        resolve(path, source, (item['source_sha256'], item['olean_sha256']))
    assert len(scope) == 338
    for source in scope:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in scope
    endpoint = 'lean/P_6_2/rank_17_certification/Conditional.lean'
    source_text = (ROOT / endpoint).read_text()
    names = ['no_sixteen', 'ordinary_coefficient_lower', 'ordinary_full_polynomial_lower',
             'exact_ordinary_seventeen', 'exact_full_polynomial_seventeen']
    for name in names:
        assert 'theorem ' + name + ' (a : FinalCodeCover.Certificate)' in source_text
        assert '.' + name in records[endpoint]['stdout']
    assert 'ZeroPadding.extend_sixteen u v w he hr' in source_text
    assert '(u v : Fin r → VecIn) (w : Fin r → VecOut)' in source_text
    witness = ROOT / 'lean/P_6_2/rank_17_upper_bound/Witness.lean'
    text = witness.read_text()
    values = {}
    for name, n in [('alpha', 6), ('beta', 6), ('gamma', 11)]:
        body = re.search(r'def ' + name + r' : Fin 17 → Vec(?:In|Out) :=\s*(.*?)(?=\ndef |\ntheorem )', text, re.S).group(1).strip()
        raw = re.findall(r'!\[([01](?:, [01])*)\]', body)
        vectors = [[int(x) for x in row.split(', ')] for row in raw]
        assert len(vectors) == 17 and all(len(v) == n for v in vectors)
        assert body == '![' + ', '.join('![' + ', '.join(map(str, v)) + ']' for v in vectors) + ']'
        values[name] = vectors
    identities = 0
    for i in range(6):
        for j in range(6):
            for k in range(11):
                actual = sum(values['alpha'][s][i] * values['beta'][s][j] * values['gamma'][s][k]
                             for s in range(17)) % 2
                assert actual == int(i + j == k)
                identities += 1
    assert identities == 396
    documents = [HERE / 'agent4_conditional_endpoint_review.md', HERE / 'rank_endpoint_corollary.md',
                 ROOT / 'lean/P_6_2/rank_17_certification/conditional_semantics.md',
                 HERE.parent / 'final_code_cover_composition/agent4_lean_chain_binding.json',
                 HERE.parent / 'final_code_cover_composition/agent4_ordinary_rank_scope_binding.json']
    artifacts = [Path(__file__), HELPER, *audits, *documents, *(ROOT / p for p in scope)]
    result = dict(
        status='INDEPENDENT_CONDITIONAL_EXACT_ORDINARY_SEVENTEEN_ENDPOINT_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in artifacts},
        authenticated_source_object_records=338,
        root_audit_fresh_witness_compilations=1, root_audit_authenticated_reuses=337,
        conditional_endpoints_authenticated=names,
        independent_actual_seventeen_term_witness_coefficient_checks=identities,
        arbitrary_independent_input_families_and_full_eleven_output_coordinates_reviewed=True,
        arbitrary_length_zero_padding_including_zero_reviewed=True,
        every_project_local_import_and_recursive_reuse_commitment_authenticated=True,
        explicit_complete_Certificate_premise_preserved_in_every_lower_endpoint=True,
        complete_concrete_Certificate_constructed=False,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        released_unconditional_ordinary_rank_conclusion=False,
        scope='Conditional exact ordinary-rank theorem from a complete concrete Certificate, together with the unconditional actual seventeen-term upper witness. Remaining concrete finite components are separate.')
    output = HERE / 'agent4_conditional_endpoint_binding.json'
    encoded = json.dumps(result, indent=2) + '\n'
    if output.exists():
        assert output.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        output.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
