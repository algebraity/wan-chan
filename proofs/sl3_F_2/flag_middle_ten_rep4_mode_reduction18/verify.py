"""Rep4:56 base linear duals, two neighbor caps, six complete7x7 line covers."""
from pathlib import Path
from itertools import product
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
PARENT = P/'flag_middle_ten_static_ram_replacements18/verify.py'


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def read(p):
    return json.loads(p.read_text())


def compute():
    sp = importlib.util.spec_from_file_location('pinned_rep4_full_domains', PARENT)
    M = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(M)
    V = M.V
    old = read(PARENT.parent/'data.json')
    assert old['verifier_sha256'] == sha(PARENT)
    first = M.select(4)
    orig = next(r for r in old['cases'] if r['index'] == 4)
    assert first == orig['fixed_first']
    floorpath = P/'flag_middle_ten_rep14_mode_reduction18/residual_floor_data.json'
    floor = read(floorpath)
    assert floor['point_x'] == 1 and floor['neighbor_FLAG_pair'] == [2, 3]
    assert floor['conclusion_inside_count_at_least'] == 6
    flags = M.S.flags()
    assert flags == [{'local': 2, 'physical': 2, 'rank': 4, 'radical_basis': [1, 2, 8, 192]}]
    target = V.target()
    records = []
    line_bases = []
    cap_choices = []
    stats = {'BASE_LINEAR': 0, 'NEIGHBOR_INSIDE_CAPACITY': 0, 'COMPLETE_LINE_PAIRS': 0}
    pairings = 0
    for choice in range(64):
        base = V.D.branch_domains(first, choice)
        assert base['near'] == orig['near']
        _, gens = V.generators(first, base)
        h = V.membership(gens, target)
        rec = {'near_choice': choice, 'full_base_domains': base}
        if h is not None:
            assert 0 < h < 1 << 196 and V.parity(h, target)
            assert all(not V.parity(h, g) for g in gens)
            rec.update(kind='BASE_LINEAR', separator196=h, matrix_generator_count=len(gens))
            pairings += len(gens)
        else:
            caps = [(mode, sum(any(V.parity(b, 2) for b in slot['basis_covectors8'])
                               for slot in base[mode])) for mode in ('U', 'V')]
            bad = next(((mode, cap) for mode, cap in caps if cap < 6), None)
            if bad is not None:
                mode, cap = bad
                assert cap == 5
                rec.update(kind='NEIGHBOR_INSIDE_CAPACITY', mode=mode, physical_input=2,
                           direct_full_domain_capacity=cap, required_inside_floor=6)
                cap_choices.append(choice)
            else:
                us = M.mode_table(first, base, 'U')
                vs = M.mode_table(first, base, 'V')
                assert len(us) == len(vs) == 7
                # Preserve all choices, including ones previously discarded
                # by a capacity predicate. Only full domains are used below.
                rec.update(kind='COMPLETE_LINE_PAIRS',
                           all7_U_choices=[{'index': r['index'], 'line_masks': r['line_masks'],
                                            'full_slot_domains': r['domains']} for r in us],
                           all7_V_choices=[{'index': r['index'], 'line_masks': r['line_masks'],
                                            'full_slot_domains': r['domains']} for r in vs])
                leaves = []
                for a, b in product(range(7), repeat=2):
                    dom = M.pairdom(us, vs, a, b)
                    _, gs = V.generators(first, dom)
                    sep = V.membership(gs, target)
                    assert sep is not None and 0 < sep < 1 << 196 and V.parity(sep, target)
                    assert all(not V.parity(sep, g) for g in gs)
                    leaves.append({'U_choice': a, 'V_choice': b, 'separator196': sep,
                                   'matrix_generator_count': len(gs)})
                    pairings += len(gs)
                assert len(leaves) == 49
                rec['all49_ordered_line_pair_duals'] = leaves
                line_bases.append(choice)
        stats[rec['kind']] += 1
        records.append(rec)
    assert stats == {'BASE_LINEAR': 56, 'NEIGHBOR_INSIDE_CAPACITY': 2, 'COMPLETE_LINE_PAIRS': 6}
    assert cap_choices == [10, 53] and line_bases == [5, 21, 26, 37, 42, 58]
    deps = dict(M.deps())
    deps.update({str(p.relative_to(ROOT)): sha(p) for p in
                 (PARENT, PARENT.parent/'data.json', floorpath,
                  floorpath.parent/'verify_residual_floor.py')})
    for p, h in floor['dependencies'].items():
        assert sha(ROOT/p) == h
        deps[p] = h
    return {
        'scope': 'WholeFLAGmiddle-ten representative4 excluded by56 base linear duals,2 inside-neighbor caps and294 complete line-pair duals; no old capacity split or product minors.',
        'source_sha256': sha(HERE/'verify.py'), 'immutable_dependencies': deps,
        'first_code_index': 4, 'fixed_first': first, 'near_input_order': orig['near'],
        'single_FLAG6_input': flags[0], 'all64_near_orientation_records': records,
        'counts': stats, 'line_pair_duals': 294, 'dual_generator_pairings': pairings,
        'uses_inside_neighbor6': True, 'uses_inside_live11': False,
        'uses_common_I_line_eight_way_split': False,
        'uses_FLAG6_marker_support_or_parity': False,
        'uses_original_global_FLAG_no5_master': False,
        'uses_earlier_commuting_trigger_exclusion': True,
        'all_original_full_factor_lifts_retained': True,
        'zero_and_repeated_full_factors_allowed': True,
        'whole_rep4_excluded_here': True, 'solver_calls': 0,
        'formal_pending': True, 'global_rank_claim': None,
    }


def main():
    started = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    d = compute()
    if args.freeze:
        (HERE/'data.json').write_text(json.dumps(d, indent=2)+'\n')
    else:
        assert d == read(HERE/'data.json')
    out = {'status': 'REP4_56_BASE_DUALS_2_NEIGHBOR_CAPS_294_LINE_PAIR_DUALS_PASS',
           'data_sha256': sha(HERE/'data.json'), 'source_sha256': sha(HERE/'verify.py'),
           **d['counts'], 'line_pair_duals': 294,
           'dual_generator_pairings': d['dual_generator_pairings'],
           'whole_rep4_excluded_here': True, 'seconds': time.monotonic()-started}
    (HERE/'verification.json').write_text(json.dumps(out, indent=2)+'\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
