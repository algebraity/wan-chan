#!/usr/bin/env python3
"""Authenticate actual heavy coverage and full original-slot graph transfer."""
import importlib.util
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BRANCH = HERE.parent/'output_graph_branch_cover_verification'
spec = importlib.util.spec_from_file_location('helper', BRANCH/'bind_fiber_masks.py')
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def main():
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
            links = [r for r in audit['reused_compilations'] if r['source'] == source]
            assert len(links) == 1
            link = links[0]
            old = ROOT/link['audit']
            assert helper.sha(old) == link['audit_sha256']
            row = resolve(old, source, (link['source_sha256'], link['olean_sha256']), stack+(path,))
        if wanted:
            assert (row['source_sha256'], row['olean_sha256']) == wanted
        if source in records:
            old = records[source]
            assert (old['source_sha256'], old['olean_sha256']) == (row['source_sha256'], row['olean_sha256'])
        records[source] = row
        return row

    counts = []
    for name in ['heavy_syndrome_shape_cover', 'prefix_refined_output_code_obstruction']:
        path = ROOT/'results/P_6_2'/name/'structural_formal_verification.json'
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
    assert counts == [140, 277]
    endpoints = {
        'lean/P_6_2/heavy_syndrome_shape_cover/Soundness.lean':
            ('HeavyShapeCover', ['columns_check_sound', 'actual_image', 'violation_check_false', 'transport_check_sound']),
        'lean/P_6_2/heavy_syndrome_shape_cover/Coverage.lean':
            ('HeavyShapeCover', ['shape_domain_card', 'domain_check_sound', 'frame_exhaustive', 'frame_shape_transport']),
        'lean/P_6_2/prefix_refined_output_code_obstruction/FullModel.lean':
            ('OutputCodeObstruction', ['ordinary_bound_implies_full_model']),
        'lean/P_6_2/prefix_refined_output_code_obstruction/Transport.lean':
            ('OutputCodeObstruction', ['permutation_weight', 'columns_transport', 'representative_kernel_membership',
                                     'transfer_image', 'labelEquiv', 'transfer_necessary', 'no_ordinary_bound_of_complete_code_cover']),
    }
    for source, (namespace, decls) in endpoints.items():
        for decl in decls:
            assert namespace+'.'+decl in records[source]['stdout']
    coverage = (ROOT/'lean/P_6_2/heavy_syndrome_shape_cover/Coverage.lean').read_text()
    assert 'checked : ∀ i,recordCheck marked k (get i)=true' in coverage
    assert 'strict : StrictMono (fun i => recordKey marked (get i))' in coverage
    assert 'cardinality : N=((31 : Nat).choose k)*(if marked then k else 1)' in coverage
    assert 'RawSyndromeCover.exhaustive_function' in coverage
    full = (ROOT/'lean/P_6_2/prefix_refined_output_code_obstruction/FullModel.lean').read_text()
    assert '∃ m : Model,∃ F : Coeff →ₗ[F2] Packed' in full
    assert 'm.phi (decodeWord q)' in full and 'actual_graph_necessary' in full
    transport = (ROOT/'lean/P_6_2/prefix_refined_output_code_obstruction/Transport.lean').read_text()
    assert 'toFun z := fun i => z (e.symm i)' in transport
    assert 'hcols : ∀ i,H (slotUnit i)=T (column m (e i))' in transport
    assert 'LinearMap.injective_iff_surjective_of_finrank_eq_finrank rfl' in transport
    assert '(hcover : ∀ m : Model,∃ (e : Equiv.Perm (Fin 13))' in transport
    assert 'Function.Injective G' in transport
    extra = [HERE/'adversarial_review_binding.json', HERE/'agent4_representative_transport_review.json',
             HERE/'agent4_domain_inverse_review.json',
             HERE.parent/'heavy_syndrome_shape_cover/agent4_review.json',
             HERE.parent/'heavy_syndrome_shape_cover/proof.md',
             ROOT/'lean/P_6_2/heavy_syndrome_shape_cover/semantic.md',
             ROOT/'lean/P_6_2/prefix_refined_output_code_obstruction/semantic.md']
    paths = [Path(__file__), BRANCH/'bind_fiber_masks.py', *audits,
             *(ROOT/source for source in records), *extra]
    result = dict(
        status='INDEPENDENT_ACTUAL_HEAVY_CARDINALITY_COVER_AND_ORIGINAL_SLOT_GRAPH_TRANSFER_BINDING_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)): helper.sha(p) for p in paths},
        heavy_structural_dependency_closure=140, full_model_transfer_dependency_closure=277,
        authenticated_unique_source_object_records=len(records),
        all_project_local_imports_and_exact_reuse_commitments_authenticated=True,
        actual_bounded_bitset_to_finite_field_image_and_inverse_soundness_reviewed=True,
        violation_witness_to_actual_heavy_sumfree_contradiction_reviewed=True,
        strict_key_injection_and_exact_cardinality_to_complete_shape_domain_reviewed=True,
        zero_and_repeated_generator_rows_and_coloop_syndromes_retained=True,
        full_original_thirteen_slot_model_and_saved_color_graph_reviewed=True,
        common_position_permutation_orientation_and_weight_preservation_reviewed=True,
        true_injective_generator_to_actual_kernel_and_label_equivalence_reviewed=True,
        conditional_complete_code_cover_join_point_authenticated=True,
        reported_axioms=sorted(axioms), new_compilations_performed_by_binding=False,
        literal_accepted_frames_or_complete_code_cover_claimed=False,
        released_ordinary_rank_conclusion=False,
        scope='Authenticate the structural proof on actual finite-field spaces. Shape coverage requires accepted literal frames with strict full order and exact cardinality. The final no-ordinary-bound join still requires a complete accepted code cover and all representative graph obstructions. No compressed-coordinate or native maximal-rank premise is used.')
    out = HERE/'agent4_structural_bridge_binding.json'
    encoded = json.dumps(result, indent=2)+'\n'
    if out.exists():
        assert out.read_text() == encoded, 'Refusing to change an existing binding.'
    else:
        out.write_text(encoded)
    print(json.dumps({k: v for k, v in result.items() if k != 'artifact_sha256'}, indent=2))


if __name__ == '__main__':
    main()
