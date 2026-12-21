"""Check fixed local factors against the independently reviewed U14 floor.

The U14 theorem still awaits Lean composition. This conditional audit neither
admits solver clauses nor changes the certified ordinary rank interval.
"""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]


def main():
    models_path = ROOT/'results/sl3_F_2/regular_plane_extension13_query/global_floor_audit.json'
    spaces_path = ROOT/'proofs/sl3_F_2/regular_extension14_live18/data.json'
    old = json.loads(models_path.read_text())
    spaces = json.loads(spaces_path.read_text())['spaces']
    assert len(spaces) == 112
    assert len({tuple(s['points']) for s in spaces}) == 112
    assert all(s['first_family_live_floor'] == 14 and s['all_modes'] for s in spaces)
    records = []
    for row in old['records']:
        inside = row['physical_inside']
        assert len(inside) == 13
        obstructions = []
        for space in spaces:
            live = sum(any((f & x).bit_count() & 1 for x in space['basis'])
                       for f in inside)
            if live < 9:
                obstructions.append(dict(basis=space['basis'], points=space['points'],
                                         inside_live=live, bound=14,
                                         required_from_five=14-live))
        records.append(dict(record=row['record'], counts=row['counts'],
                            extension_vector=row['extension_vector'],
                            opposite_mode=row['opposite_mode'],
                            pencil_obstruction_present=bool(row['unrepairable_by_any_five']),
                            U14_obstructions=obstructions,
                            cannot_repair_with_five=bool(obstructions)))
    assert len(records) == 36
    excluded_models = sorted({r['record'] for r in records
                              if r['cannot_repair_with_five'] or r['pencil_obstruction_present']})
    report = dict(status='FIXED_INSIDE_U14_CONDITIONAL_AUDIT_COMPLETE',
                  semantic_Lean_coverage='PENDING_FOR_U14_THEOREM', global_rank_claim=None,
                  models=18, opposite_inside_families=36, U14_spaces=112,
                  exact_live_checks=36*112,
                  U14_unrepairable_families=sum(r['cannot_repair_with_five'] for r in records),
                  unrepairable_models_with_pencil_or_U14=excluded_models,
                  sources_sha256={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
                                  for p in (models_path, spaces_path, Path(__file__))},
                  records=records)
    out = ROOT/'results/sl3_F_2/regular_plane_extension13_query/U14_fixed_inside_audit.json'
    out.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k != 'records'}))
    for row in records:
        print(row['record'], row['opposite_mode'], len(row['U14_obstructions']))


if __name__ == '__main__':
    main()
