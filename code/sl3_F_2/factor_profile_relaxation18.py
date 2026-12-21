"""Delete only tensor equations from the authenticated six-stage formula.

Every actual length18 model still satisfies the resulting subformula. A
positive model is a necessary-condition profile, never a tensor witness.
Negative histories remain in RAM for the subsequent Lean subset audit.
"""
import argparse
import hashlib
import itertools
import json
import os
import time
from pathlib import Path

import pencil_capacity18 as circuits
import check_centralizer as cc
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc
from sl3 import GRAM, TAU


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--out', required=True)
    parser.add_argument('--release', required=True)
    parser.add_argument('--seconds', type=float, default=180)
    parser.add_argument('--cpu', type=int, default=18)
    args = parser.parse_args()
    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    release = Path(args.release)
    assert not release.exists()
    manifest_path = REPO/'.work/sl3_F_2/admitted_tau18.json'
    manifest_blob = manifest_path.read_bytes()
    manifest = json.loads(manifest_blob)
    assert [m['name'] for m in manifest] == [
        'plane65_capacity18', 'minimal_factors18', 'pencil_capacity18',
        'fresh_capacity18', 'plane13_capacity18', 'two_eights_capacity18']
    cc.TERMS = 18
    full = cc.encode(TAU)
    prefix = cc.CNF()
    factors = [[[prefix.var() for _ in range(8)] for _ in range(3)]
               for _ in range(18)]
    ab = [[[prefix.AND(t[0][i], t[1][j]) for j in range(8)]
           for i in range(8)] for t in factors]
    for i, j, k in itertools.product(range(8), repeat=3):
        prods = [prefix.AND(ab[t][i][j], factors[t][2][k]) for t in range(18)]
        value = prefix.xor_all(prods)
        prefix.clauses.append([value] if TAU[i][j][k] else [-value])
    assert (prefix.n, len(prefix.clauses)) == (19504, 66432)
    assert full.clauses[:66432] == prefix.clauses
    for entry in manifest:
        path = Path(entry['clauses_file'])
        blob = path.read_bytes()
        assert hashlib.sha256(blob).hexdigest() == entry['clauses_sha256']
        packet = json.loads(blob)
        assert packet['start_var'] == full.n
        full.n = packet['variables']
        full.clauses.extend(packet['clauses'])
    assert (full.n, len(full.clauses)) == (552517, 1665994)
    full_bytes = (f'p cnf {full.n} {len(full.clauses)}\n'+
                  ''.join(' '.join(map(str,c))+' 0\n' for c in full.clauses)).encode()
    full_sha = hashlib.sha256(full_bytes).hexdigest()
    assert full_sha == manifest[-1]['full_cnf_sha256']
    assert full_sha == '1b78686d1e69e6eecfb7a18fd1a56b3db6e773a20ebb5fb7dc6c6b9f478c5c73'
    relaxed = full.clauses[66432:]
    assert len(relaxed) == 1599562
    record = dict(status='PREPARING', holder_pid=os.getpid(),
                  global_rank_claim=None, actual_tensor_equations_present=False,
                  admitted_stages=[m['name'] for m in manifest],
                  source_full_cnf_sha256=full_sha, deleted_prefix_clauses=66432,
                  manifest_sha256=hashlib.sha256(manifest_blob).hexdigest(),
                  driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                  scope='Necessary-condition subformula; positive is only a profile',
                  release_file=str(release))
    def save():
        (out/'status.json').write_text(json.dumps(record, indent=2)+'\n')
    def started(details):
        record.update(details, status='RUNNING')
        save()
    answer = solve_cnf_capture(full.n, relaxed, timeout=args.seconds,
                               cpu=args.cpu, on_started=started, validate_sat=True)
    model = answer.pop('model', None)
    answer.pop('solver_output', None)
    record.update(answer)
    if record['status'] == 'SAT_CNF_VERIFIED':
        raw = [[sum((1 << i) for i in range(8) if model[24*t+8*m+i+1])
                for m in range(3)] for t in range(18)]
        mismatches = sum(
            (sum(((raw[t][0] >> i) & 1)*((raw[t][1] >> j) & 1)*
                 ((raw[t][2] >> k) & 1) for t in range(18)) % 2) != TAU[i][j][k]
            for i,j,k in itertools.product(range(8), repeat=3))
        record.update(status='SAT_NECESSARY_PROFILE_VERIFIED',
                      trace_tensor_coefficient_mismatches=mismatches,
                      raw_trace_covector_factors=raw,
                      actual_rank18_witness=(mismatches == 0))
    save()
    print(json.dumps({k:record.get(k) for k in
                     ('status','variables','clauses','started_utc','stopped_utc',
                      'elapsed_s','trace_tensor_coefficient_mismatches')}), flush=True)
    if 'proof_fd' in record:
        try:
            while not release.exists():
                time.sleep(1)
        finally:
            os.close(record['proof_fd'])
            record.update(released_utc=utc())
            save()


if __name__ == '__main__':
    main()
