"""Actual FLAG geometry and independent finite scalar implication replay."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util
import json
import time

HERE = Path(__file__).resolve().parent
DATA_SHA = 'cddf743cd135e897bd610af81cd663e3592e7b3752138de8395f3915275d2b50'
SOURCE_SHA = '77e2302b4ef28d9a87c626b7a542ccfc79c997246e03f38bc7eed90fed724449'
spec = importlib.util.spec_from_file_location('OwnedActualTrace',HERE.parent/'rank4_segre_geometry_F2/verify.py')
G = importlib.util.module_from_spec(spec)
spec.loader.exec_module(G)

def main():
    started = time.monotonic()
    assert G.sha(HERE/'data.json') == DATA_SHA and G.sha(HERE/'verify.py') == SOURCE_SHA
    data = json.loads((HERE/'data.json').read_text())
    dep = {'minimal_restriction':HERE.parent/'minimal_restriction_live18/data.json',
           'radical_live_pair':HERE.parent/'radical_live_pairs19/data.json',
           'near5_frame_geometry':HERE.parent/'flag_near5_frames18/frames.json'}
    assert data['dependencies'] == {k:G.sha(p) for k,p in dep.items()}
    source = json.loads(dep['minimal_restriction'].read_text())
    records = [{k:r[k] for k in ('x','radical_basis','slice_rank','restriction_rank_lower')}
               for r in source['directions'] if r['type'] == 'flag']
    assert records == data['flag_records'] and len(records) == 21
    matrices = [G.matrix(1 << i) for i in range(8)]
    tensor = [[[G.tau(a,b,c) for c in matrices] for b in matrices] for a in matrices]
    actual_flags = []
    for x in range(1,256):
        m = G.matrix(x)
        if G.mul(m,m) == G.matrix(0):
            assert G.rank([sum(v << j for j,v in enumerate(row)) for row in m]) == 1
            actual_flags.append(x)
    assert len(actual_flags) == 21 and {r['x'] for r in records} == set(actual_flags)
    kernel_entries = 0
    for record in records:
        x,w = record['x'],record['radical_basis']
        assert record['slice_rank'] == 4 and record['restriction_rank_lower'] == 13
        rows = [sum((sum((x >> i & 1)*tensor[i][j][k] for i in range(8))%2) << k for k in range(8)) for j in range(8)]
        assert G.rank(rows) == 4 and len(w) == G.rank(w) == 4
        assert G.span(w) == {y for y in range(256) if all(G.dot(row,y) == 0 for row in rows)}
        assert x in G.span(w)
        kernel_entries += len(G.span(w))*8
    # This scalar replay encodes necessary lemmas only. It is not a
    #replacement for the written Sylvester/minimal-pair arguments.
    profiles = Counter()
    weight_sets = {}
    five_trigger_counts = Counter()
    for r in range(13,19):
        weights = set()
        for live in product(range(13,r+1),repeat=3):
            if sum(l == 13 for l in live) >= 2:
                continue
            for weight in product(range(4,r+1),repeat=3):
                if any(weight[i] > live[i] for i in range(3)):
                    continue
                legal = True
                for i in range(3):
                    opposite = [j for j in range(3) if j != i]
                    if weight[i] == 5:
                        # Near five: one opposite is zero on its five
                        #active slots and has live count at most r-5.
                        if min(live[j] for j in opposite) > r-5:
                            legal = False
                            break
                    elif min(live[j] for j in opposite) < 14:
                        # Strict tight-four or high-at-least-six theorem.
                        legal = False
                        break
                    if live[i] == 13 and any(weight[j] > r-13 for j in opposite):
                        # Minimal pair independence isolates opposite
                        #point support in the r-13 complementary slots.
                        legal = False
                        break
                if not legal:
                    continue
                fives = [i for i in range(3) if weight[i] == 5]
                assert len(fives) in (0,2)
                if fives:
                    assert r == 18
                    other = next(i for i in range(3) if i not in fives)
                    assert live[other] == 13 and all(live[i] >= 14 for i in fives)
                    assert weight[other] == 4 or 6 <= weight[other] <= 13
                    five_trigger_counts[r] += 1
                else:
                    assert min(live) >= 14
                profiles[r] += 1
                weights.add(weight)
        weight_sets[r] = len(weights)
    assert profiles[18] == 216675
    assert five_trigger_counts[18] > 0 and set(five_trigger_counts) == {18}
    # Scalar endpoint controls illustrate the permitted remaining weight.
    for weight in ((5,5,4),(5,5,13)):
        live = (14,14,13)
        assert all(weight[i] <= live[i] for i in range(3))
        assert weight[0] == weight[1] == 5 and weight[2] != 5
    assert G.sha(HERE/'data.json') == DATA_SHA and G.sha(HERE/'verify.py') == SOURCE_SHA
    report = {'status':'INDEPENDENT_FLAG_NEAR5_PROFILE_REVIEW_PASS',
              'data_sha256':DATA_SHA,'analytic_verifier_sha256':SOURCE_SHA,
              'independent_audit_sha256':G.sha(Path(__file__)),
              'dependencies':data['dependencies'],'actual_flag_points_reconstructed':21,
              'full_radical_scalar_entries_checked':kernel_entries,
              'abstract_profiles_by_unpadded_length':dict(profiles),
              'abstract_weight_profiles_by_length':weight_sets,
              'five_trigger_profiles_by_length':dict(five_trigger_counts),
              'scalar_replay_supplementary_only':True,'restriction_rank13_lower_bound_used_as_existing_premise':True,
              'genuine_rank13_centralizer_not_excluded':True,'near5_completion_not_excluded':True,
              'old30_solver_queries_not_rerun':True,'primary_files_unchanged':True,
              'global_min6_assumed':False,'solver_calls':0,'formalization_pending':True,
              'global_rank19_claim':False,'global_interval':[18,19],'seconds':time.monotonic()-started}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__ == '__main__': main()
