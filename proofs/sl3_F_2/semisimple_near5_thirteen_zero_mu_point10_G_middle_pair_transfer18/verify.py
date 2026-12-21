"""Exact common-full-middle transfer and complete h10 G-frame/lift census."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse
import hashlib
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
P = HERE.parent
ROOT = HERE.parents[2]
PINS = {
    'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/data.json':
        'c161e0709dc32978d5864c6e62a9a17e357418ac0049b35a7526b4f58e8c08a0',
    'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/verify.py':
        '9b514cce4de0220f72b11babf036c0b462279bed89f74bfcab279c466bb5f632',
    'semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/data.json':
        '2f6edc08e581d5be31472407a5a6cdb8e7ff35b552d91ecb4fbc87731c9d6026',
    'semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/verify.py':
        'e5bdf1f55b238f1fb50ae8f541d0679a2514d4f8f556dee6c30bd78576fb0210',
    'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json':
        '774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57',
    'sem12_three_FLAG4_obstruction18/independent_audit.py':
        '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef',
}


def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()


def xx(vs):
    r = 0
    for v in vs:
        r ^= v
    return r


def rank(vs):
    piv = {}
    for v in vs:
        while v:
            k = v.bit_length() - 1
            if k in piv:
                v ^= piv[k]
            else:
                piv[k] = v
                break
    return len(piv)


def basis(vs):
    b = []
    for v in sorted(vs):
        if rank(b + [v]) > len(b):
            b.append(v)
    return b


def span(vs):
    out = {0}
    for v in vs:
        out |= {w ^ v for w in tuple(out)}
    return out


def dot(a, b):
    return (a & b).bit_count() % 2


def formal_two_slot_identity():
    # Free mode-specific vector symbols; these coefficient triples are ordinary
    # tensor monomials, never Boolean polynomial evaluations.
    left = {('a1', 'b', 'c1'), ('a2', 'b', 'c2')}
    right = set()
    for aa, cc in [(['a1', 'a2'], ['c1']), (['a2'], ['c1', 'c2'])]:
        for a, c in product(aa, cc):
            t = (a, 'b', c)
            right.symmetric_difference_update({t})
    assert left == right
    for bits in product(range(2), repeat=5):
        a1, a2, b, c1, c2 = bits
        assert (a1*b*c1) ^ (a2*b*c2) == ((a1 ^ a2)*b*c1) ^ (a2*b*(c1 ^ c2))
    words = []
    for i, j in combinations(range(3), 2):
        a = [1, 1, 1]
        a[i] ^= a[j]
        assert sum(a) == 2
        cs = [1, 2, 4]
        cs[j] ^= cs[i]
        assert rank(cs) == 3
        words.append(dict(repeated_pair=[i, j], new_E_first_values=a,
                          full_C_change_images=cs))
    return words


def lift_census():
    records = []
    for k in [3, 5, 6, 7]:
        for offset in range(16):
            good = 0
            pivot = next(j for j in range(3) if k >> j & 1)
            free = [j for j in range(3) if j != pivot]
            solved = set()
            for a, b in product(range(16), repeat=2):
                ns = [0, 0, 0]
                ns[free[0]], ns[free[1]] = a, b
                ns[pivot] = offset ^ xx(ns[j] for j in free if k >> j & 1)
                solved.add(tuple(ns))
            for ns in product(range(16), repeat=3):
                zero = offset == xx(ns[j] for j in range(3) if k >> j & 1)
                assert zero == (ns in solved)
                good += zero
            assert good == len(solved) == 256
            records.append(dict(restricted_relation=k, section_offset4=offset,
                                all_rank2_lifts=256, all_rank3_lifts=3840))
    return records


def compute():
    for rel, pin in PINS.items():
        assert sha(P / rel) == pin, rel
    hp = P / 'sem12_three_FLAG4_obstruction18/independent_audit.py'
    sp = importlib.util.spec_from_file_location('h10_full_middle_actual', hp)
    A = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(A)
    old = json.loads((P / 'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json').read_text())
    frontier = json.loads((P / 'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/data.json').read_text())
    originals = {r['SEM_input']: r for r in old['all28_actual_SEM_records']}
    allrecords = []
    totals = Counter()
    coefficient_checks = 0
    for sr in frontier['all28_actual_frontier_records']:
        x = sr['SEM_input']
        wb = originals[x]['W_basis']
        W = span(wb)
        assert len(W) == 16 and W == A.radical(x)
        fibres = {k: [] for k in range(16)}
        for q in range(256):
            fibres[sum(dot(q, w) << i for i, w in enumerate(wb))].append(q)
        assert all(len(f) == 16 for f in fibres.values())
        N = set(fibres[0])
        nb = basis(N)
        assert len(nb) == 4
        ncoords = {xx(nb[j] for j in range(4) if k >> j & 1): k for k in range(16)}
        groups = []
        for er in sr['all3_Cartan_plane_domain_reductions']:
            E = set(er['Cartan_E_points']) | {0}
            u, z = er['other_SEM_inputs']
            assert E == span([x, u]) and z == x ^ u
            images = [sum(dot(row, w) << i for i, row in enumerate(A.rows(u))) for w in wb]
            D = span(images)
            assert len(D) == 4
            for rr in er['retained_full_CG_domains15']:
                sb = rr['full_CG_three_space_basis']
                S = span(sb)
                assert len(S) == 8 and D <= S
                assert all(not dot(c, e) for c in S for e in E)
                records = []
                rejected = []
                for cs in combinations(sorted(S - {0}), 3):
                    if rank(cs) != 3:
                        continue
                    coords = {xx(cs[j] for j in range(3) if k >> j & 1): k for k in range(8)}
                    codes = [sum(((coords[im] >> j) & 1) << i for i, im in enumerate(images)) for j in range(3)]
                    assert rank(codes) == 2
                    if 0 in codes:
                        rejected.append(list(cs))
                        continue
                    reps = [fibres[c][0] for c in codes]
                    assert all(not dot(b, e) for b in reps for e in E)
                    k = next(k for k in range(1, 8) if not xx(codes[j] for j in range(3) if k >> j & 1))
                    assert k in [3, 5, 6, 7]
                    offset = xx(reps[j] for j in range(3) if k >> j & 1)
                    assert offset in N
                    for w in W:
                        actual = sum(dot(row, w) << i for i, row in enumerate(A.rows(u)))
                        supplied = xx(c for b, c in zip(reps, cs) if dot(b, w))
                        assert supplied == actual
                        coefficient_checks += 8
                    records.append(dict(full_C_basis3=list(cs), forced_middle_W_codes3=codes,
                                        full_middle_sections3=reps, relation_word=k,
                                        full_lift_relation_offset4=ncoords[offset],
                                        rank2_lifts_transfer_to_mu1=(k.bit_count() == 2)))
                    totals[k.bit_count()] += 1
                assert len(records) == 16 and len(rejected) == 12
                assert Counter(r['relation_word'].bit_count() for r in records) == {2: 12, 3: 4}
                groups.append(dict(E_points=sorted(E - {0}), full_output_S_basis3=sb,
                                   all12_excluded_zero_middle_bases=rejected,
                                   all16_full_C_bases_and_middle_restrictions=records))
        assert len(groups) == 45
        allrecords.append(dict(SEM_input=x, W_basis4=wb, all_full_middle_lift_basis4=nb,
                               all45_centered_domain_frames=groups))
    assert len(allrecords) == 28 and totals == {2: 15120, 3: 5040}
    assert coefficient_checks == 2580480
    return dict(scope='Common full G-middle pair transfers precise zero-mu h10 to mu1; untransferred full B_G rank2 has only the three-circuit relation.',
                source_sha256=sha(HERE / 'verify.py'),
                immutable_dependencies={str((P / r).relative_to(ROOT)): h for r, h in PINS.items()},
                ordinary_two_slot_identity_cases=formal_two_slot_identity(),
                all64_complete_four_bit_lift_equations=lift_census(),
                all28_actual_frame_covers=allrecords,
                complete_actual_centered_domains=1260, all_unordered_C_bases_tested=35280,
                retained_full_C_frames=20160, actual_contraction_coefficient_checks=coefficient_checks,
                canonical_full_C_frames=720, canonical_weight2_relation_frames=540,
                canonical_weight3_relation_frames=180, full_middle_lifts_per_frame=4096,
                rank2_middle_lifts_per_frame=256, rank3_middle_lifts_per_frame=3840,
                canonical_full_middle_triples_transferred_to_mu1=138240,
                canonical_remaining_rank3_middle_triples=2764800,
                canonical_remaining_rank2_circuit_triples=46080,
                all_full_lifts_retained=True, only_full_middle_equality_used_for_rewrite=True,
                mu1_targets_remain_open=True, solver_calls=0, formal_pending=True,
                global_rank_claim=None, global_certified_interval=[18, 19])


def main():
    st = time.monotonic()
    ap = argparse.ArgumentParser()
    ap.add_argument('--freeze', action='store_true')
    args = ap.parse_args()
    data = compute()
    p = HERE / 'data.json'
    if args.freeze:
        assert not p.exists()
        p.write_text(json.dumps(data, indent=2) + '\n')
    else:
        assert data == json.loads(p.read_text())
    out = dict(status='ZERO_MU_H10_FULL_MIDDLE_PAIR_TRANSFER_AND_COMPLETE_FRAME_CENSUS_PASS',
               data_sha256=sha(p), source_sha256=sha(HERE / 'verify.py'),
               actual_full_output_frames=20160, canonical_full_output_frames=720,
               canonical_full_middle_lifts_transferred=138240,
               solver_calls=0, formal_pending=True, global_rank_claim=None,
               seconds=time.monotonic() - st)
    (HERE / 'verification.json').write_text(json.dumps(out, indent=2) + '\n')
    print(json.dumps(out, indent=2))


if __name__ == '__main__':
    main()
