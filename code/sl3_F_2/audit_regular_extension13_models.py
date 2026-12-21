"""Audit stored actual-U3 models against necessary global point/pencil bounds.

This is a conditional audit of the stored factors. It makes no universal
claim about other factorizations of the same restricted tensor.
"""
import hashlib
import importlib.util
import json
from pathlib import Path

import regular_plane_extension13_query as Q

ROOT = Path(__file__).resolve().parents[2]
CASES = ROOT / 'results/sl3_F_2/regular_plane_extension13_query/cases'


def main():
    source = ROOT / 'proofs/sl3_F_2/pencil_capacity18/data.json'
    floor_source = ROOT / 'proofs/sl3_F_2/plane65_capacity13_18/data.json'
    pencils = json.loads(source.read_text())
    floor = json.loads(floor_source.read_text())
    special = {tuple(sorted(p)) for p in floor['planes']}
    directions = set(floor['directions'])
    assert len(pencils['pencils']) == 10795 and len(special) == 8
    # Recompute all actual contraction ranks using the independent packed
    # matrix implementation rather than trusting the point-floor table.
    audit_source = ROOT / 'proofs/sl3_F_2/cross_mode_directions18/independent_audit.py'
    spec = importlib.util.spec_from_file_location('actual_sl3', audit_source)
    actual = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(actual)
    assert all(pencils['direction_floors'][x] == actual.RANK[x]
               for x in range(1, 256))
    point_bound = {x: max(actual.RANK[x], 8 if x in directions else 0)
                   for x in range(1, 256)}
    plane_bound = {
        tuple(p['points']): max(p['rank'],
                               (sum(point_bound[x] for x in p['points']) + 1) // 2,
                               13 if tuple(p['points']) in special else 0)
        for p in pencils['pencils']
    }
    records = []
    checked_models = []
    for candidate_path in sorted(CASES.glob('candidate*.json')):
        candidate = json.loads(candidate_path.read_text())
        metadata = candidate['metadata']
        terms = candidate['adapted_opposite_factors']
        bits = candidate['first_extension_bits']
        _, _, colors, targets, _, rebuilt = Q.build(metadata['extension_index'],
                                                   metadata['counts'])
        assert metadata == json.loads(json.dumps(rebuilt)) and colors == candidate['colors']
        assert Q.verify(terms, colors, bits, targets)
        basis = metadata['physical_basis']
        to_physical = {
            sum(Q.Q.dot(f, x) << j for j, x in enumerate(basis)): f
            for f in range(256)
        }
        assert len(to_physical) == 256
        physical = [[to_physical[b], to_physical[c]] for b, c in terms]
        for mode in range(2):
            values = [t[mode] for t in physical]
            inside = values[:13]
            points = []
            planes = []
            impossible = []
            for x, bound in point_bound.items():
                weight = sum(Q.Q.dot(f, x) for f in values)
                wi = sum(Q.Q.dot(f, x) for f in inside)
                row = dict(type='point', vectors=[x], bound=bound,
                           weight=weight, inside_weight=wi,
                           required_from_five=bound-wi)
                if weight < bound:
                    points.append(row)
                if bound-wi > 5:
                    impossible.append(row)
            for plane, bound in plane_bound.items():
                live = sum(any(Q.Q.dot(f, x) for x in plane) for f in values)
                li = sum(any(Q.Q.dot(f, x) for x in plane) for f in inside)
                row = dict(type='pencil', vectors=list(plane), bound=bound,
                           live=live, inside_live=li,
                           required_from_five=bound-li)
                if live < bound:
                    planes.append(row)
                if bound-li > 5:
                    impossible.append(row)
            records.append(dict(record=candidate['record'],
                                extension_vector=metadata['extension_vector'],
                                counts=metadata['counts'], opposite_mode=mode+1,
                                candidate_sha256=hashlib.sha256(candidate_path.read_bytes()).hexdigest(),
                                physical_inside=inside,
                                point_violations=points,
                                pencil_violations=planes,
                                unrepairable_by_any_five=impossible))
        checked_models.append(candidate['record'])
    assert len(checked_models) == 18 and len(records) == 36
    report = dict(status='STORED_U3_MODELS_GLOBAL_FLOORS_AUDITED',
                  scope='18 stored local models, 36 fixed opposite inside families',
                  global_rank_claim=None,
                  actual_restricted_coefficients_checked=18*192,
                  point_checks=36*255, pencil_checks=36*10795,
                  fixed_inside_obstructions=sum(bool(r['unrepairable_by_any_five']) for r in records),
                  sources_sha256={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
                                  for p in (source, floor_source, audit_source, Path(__file__))},
                  records=records)
    destination = ROOT / 'results/sl3_F_2/regular_plane_extension13_query/global_floor_audit.json'
    destination.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k != 'records'}))
    for row in records:
        print(row['record'], row['opposite_mode'], len(row['point_violations']),
              len(row['pencil_violations']), len(row['unrepairable_by_any_five']))


if __name__ == '__main__':
    main()
