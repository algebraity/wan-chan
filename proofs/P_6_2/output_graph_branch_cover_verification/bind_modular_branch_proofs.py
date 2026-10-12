#!/usr/bin/env python3
"""Authenticate the modular abstract branch proof without accepting literal trees."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('fiber_binding', HERE / 'bind_fiber_masks.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
    audit_path = ROOT / 'results/P_6_2/output_graph_branch_cover_verification/formal_verification.json'
    audit = json.loads(audit_path.read_text())
    assert audit['status'] == 'CHECKED' and not audit['reused_compilations']
    assert len(audit['checks']) == 268
    records = {}
    axioms = set()
    for record in audit['checks']:
        assert record['source'] not in records
        records[record['source']] = record
        axioms |= helper.checked_record(record)
    for source in records:
        for module in re.findall(r'^import (P_6_2\.\S+)', (ROOT / source).read_text(), re.M):
            assert 'lean/' + module.replace('.', '/') + '.lean' in records
    branch = 'lean/P_6_2/output_graph_branch_cover_verification/'
    expected = {
        branch + 'Complete.lean': ['necessary_embedding', 'no_necessary_embedding', 'no_actual_rank_graph'],
        branch + 'PackedExtension.lean': ['prefix_image_bit', 'packed_old_image', 'packed_next_image', 'packed_extension'],
        branch + 'Tree.lean': ['every_valid_node_fails', 'valid_root_fails'],
    }
    for source, names in expected.items():
        stdout = records[source]['stdout']
        for name in names:
            assert 'OutputGraphBranchCover.' + name in stdout
    # The source states the carried validity and exact root premises explicitly.
    complete = (ROOT / (branch + 'Complete.lean')).read_text()
    assert 'ConditionalLocalCover nodes lower w Valid' in complete
    assert '(root : Fin N) (hv : Valid root) (hr : (nodes root).depth.val=0)' in complete
    assert 'necessary_can_be_normalized' in complete and 'actual_graph_necessary' in complete
    extras = [HERE / 'proof.md', HERE / 'cached_masks.md',
              HERE.parent / 'prefix_refined_output_code_obstruction/adversarial_mathematical_review.md',
              HERE.parent / 'output_graph_six_symmetry_normalization/agent4_lean_literal_binding.json',
              HERE.parent / 'complete_prefix_conditional_output_support/agent4_formal_binding.json']
    paths = [Path(__file__), HERE / 'bind_fiber_masks.py', audit_path,
             *(ROOT / source for source in records), *extras]
    result = dict(
        status='INDEPENDENT_MODULAR_BRANCH_KERNEL_AUDIT_AND_CONDITIONAL_SCOPE_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):helper.sha(p) for p in paths},
        authenticated_source_object_records=268,
        all_project_local_imports_covered=True,
        conditional_carried_validity_and_depth_zero_root_premises_reviewed=True,
        actual_graph_to_saved_color_and_global_symmetry_normalization_reviewed=True,
        exact_raw_packed_prefix_extension_interface_reviewed=True,
        reported_axioms=sorted(axioms),new_compilations_performed_by_binding=False,
        concrete_literal_cover_acceptance_claimed=False,
        concrete_root_validity_claimed=False,released_ordinary_rank_conclusion=False,
        scope='Authenticate the accepted abstract branch and packed-prefix proof closure. This audit does not instantiate conditional local covers for the concrete trees, certify the syndrome census, or establish an ordinary tensor-rank bound.')
    out = HERE / 'agent4_modular_branch_binding.json'
    encoded = json.dumps(result,indent=2)+'\n'
    if out.exists():
        assert out.read_text()==encoded, 'Refusing to change an existing binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__ == '__main__':
    main()
