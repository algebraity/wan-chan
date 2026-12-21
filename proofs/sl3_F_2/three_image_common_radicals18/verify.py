"""Check common radicals for the three formerly binary-image leaves.

The frozen parent minor chain gives a field-generic necessary homogeneous
parameter space. This supplement checks every tensor generator of that
space, rather than enumerating its binary image.
"""
from pathlib import Path
from itertools import product
import hashlib
import importlib.util
import json
import time


HERE = Path(__file__).resolve().parent
PARENT = HERE.parent / 'six_low_rankone_minor_obstruction18'
PARENT_DATA_SHA = 'f0f620852f51b771d4b9fbf15be8006a2ca0b7727f1ef86506a81ce25b36d931'
PARENT_AUDIT_SHA = '60f96b0b9485a6c1e6343089dc167512a48438b22c8a4c705c82d0da7f817da0'
EXPECTED = {
    (0, (1, 6, 11, 12, 18, 21)): 31,
    (1, (1, 3, 4, 6, 29, 225)): 254,
    (1, (1, 3, 4, 29, 44, 225)): 254,
}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = time.monotonic()
    assert sha(PARENT / 'data.json') == PARENT_DATA_SHA
    assert sha(PARENT / 'independent_audit.py') == PARENT_AUDIT_SHA
    spec = importlib.util.spec_from_file_location('CommonRadicalParentArrays',
                                               PARENT / 'independent_audit.py')
    arrays = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(arrays)
    f, c = arrays.F, arrays.C
    data = json.loads((HERE / 'data.json').read_text())
    source = json.loads((PARENT / 'data.json').read_text())
    cases = {(r['code_index'], tuple(r['exceptional_inputs'])): r for r in source['cases']}
    assert data['parent_data_sha256'] == PARENT_DATA_SHA
    assert data['parent_independent_audit_sha256'] == PARENT_AUDIT_SHA
    keys = [(r['code_index'], tuple(r['exceptional_inputs'])) for r in data['cases']]
    assert len(keys) == len(set(keys)) == 3 and set(keys) == set(EXPECTED)
    counts = dict(cases=0, source_slot_tensor_generators=0,
                  final_parameter_tensor_generators=0, zero_radical_entries=0)
    for record, key in zip(data['cases'], keys):
        parent = cases[key]
        assert parent['obstruction_kind'] == 'binary_tensor_image_leaf'
        x, w = record['contraction_input'], record['common_radical_basis']
        assert x == EXPECTED[key] and 0 < x < 256
        assert len(w) == c.rank(w) == 6 and all(0 < v < 256 for v in w)
        tensors = []
        for t, slot in enumerate(parent['slots']):
            assert slot['slot'] == t
            ids = []
            for b, z in product(slot['domain_basis'], repeat=2):
                ids.append(len(tensors))
                tensors.append(f.elementary(parent['code_columns'][t], b, z)[0])
            assert ids == slot['coefficient_parameter_indices']
        assert len(tensors) == record['source_slot_tensor_generators']
        final = [f.app(tensors, k) for k in parent['final_kernel_basis']]
        assert len(final) == record['final_parameter_tensor_generators']
        assert all(0 <= k < (1 << len(tensors)) for k in parent['final_kernel_basis'])
        for tensor in final:
            for row in f.contraction(tensor, x):
                for v in w:
                    assert c.dot(row, v) == 0
                    counts['zero_radical_entries'] += 1
        counts['cases'] += 1
        counts['source_slot_tensor_generators'] += len(tensors)
        counts['final_parameter_tensor_generators'] += len(final)
    assert counts['final_parameter_tensor_generators'] == 129
    assert counts['zero_radical_entries'] == 6192
    assert sha(PARENT / 'data.json') == PARENT_DATA_SHA
    report = dict(status='THREE_COMPLETE_PARAMETER_SPACES_COMMON_RADICAL_PASS',
                  data_sha256=sha(HERE / 'data.json'), verifier_sha256=sha(Path(__file__)),
                  parent_data_sha256=PARENT_DATA_SHA,
                  parent_independent_audit_sha256=PARENT_AUDIT_SHA,
                  counts=counts, forced_contraction_rank_upper_bound=2,
                  field_scope='Every characteristic-two field with the fixed binary first factors',
                  binary_parameter_enumeration_used=False,
                  parent_minor_chain_replay_required=True, formalization_pending=True,
                  complete_six_exception_cover_claim=False, global_rank_claim=None,
                  solver_calls=0, seconds=round(time.monotonic()-started, 6))
    (HERE / 'verification.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
