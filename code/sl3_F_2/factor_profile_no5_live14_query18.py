"""Necessary-condition query: omit only tensor equations from the exact CNF.

The nineteen-packet formula is rebuilt in RAM from the eighteen-packet prefix
and the independently reviewed no-five/live-fourteen emitter. A SAT result is
only a factor profile. Every negative requires strict static LRAT replay and
remains pending Lean and the full rank audit. CNFs and proof histories stay RAM.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import time

import flag_no5_live14_capacity18 as suffix
import check_centralizer as cc
from ram_capture import solve_cnf_capture
from ram_cdcl import REPO, utc, write_all
from sl3 import TAU


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', type=Path, required=True)
    ap.add_argument('--release', type=Path, required=True)
    ap.add_argument('--seconds', type=float, default=180)
    ap.add_argument('--cpu', type=int, default=20)
    ap.add_argument('--checker-cpu', type=int, default=21)
    args = ap.parse_args()
    assert not args.release.exists()
    args.out.mkdir(parents=True, exist_ok=True)
    assert not (args.out / 'status.json').exists()
    manifest_path = REPO / '.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes = manifest_path.read_bytes()
    prefix = json.loads(manifest_bytes)[:18]
    prefix_bytes = (json.dumps(prefix, indent=2) + '\n').encode()
    assert hashlib.sha256(prefix_bytes).hexdigest() == 'a5ce52bc14c505a9e70712a5ef35678e4e64952b1594d2b1d2503f688fd0ac0c'
    source_hash = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    emitter_hash = hashlib.sha256(Path(suffix.__file__).read_bytes()).hexdigest()
    assert emitter_hash == 'e07855f83cad6b00814309f6c43ecf9d1011c2a10b0c0dbf4ddba5209055fa46'
    cc.TERMS = 18
    enc = cc.encode(TAU)
    assert (enc.n, len(enc.clauses)) == (225133, 667195)
    for row in prefix:
        p = Path(row['clauses_file'])
        blob = p.read_bytes()
        assert hashlib.sha256(blob).hexdigest() == row['clauses_sha256']
        packet = json.loads(blob)
        assert packet['start_var'] == enc.n
        enc.n = packet['variables']
        enc.clauses.extend(packet['clauses'])
    assert (enc.n, len(enc.clauses)) == (1143112, 3186367)
    tail, _, _ = suffix.build()
    enc.n = tail.n
    enc.clauses.extend(tail.clauses)
    assert (enc.n, len(enc.clauses)) == (1160923, 3232915)
    full = (f'p cnf {enc.n} {len(enc.clauses)}\n' +
            ''.join(' '.join(map(str, c)) + ' 0\n' for c in enc.clauses)).encode()
    digest = hashlib.sha256(full).hexdigest()
    assert digest == 'd0e8ff1ef58b41bb0c1734a64f66bda3a2ff4b2548fe51c3cf24ab63a5718719'
    # The original encoder puts exactly512 tensor-cell circuits/equalities first.
    # Removing their entire66432-clause prefix is an exact subformula operation.
    relaxed = enc.clauses[66432:]
    cnf = (f'p cnf {enc.n} {len(relaxed)}\n' +
           ''.join(' '.join(map(str, c)) + ' 0\n' for c in relaxed)).encode()
    cnf_fd = os.memfd_create('sl3-no5-factor-profile-exact-cnf')
    write_all(cnf_fd, cnf)
    record = dict(status='PREPARING', holder_pid=os.getpid(), source_sha256=source_hash,
                  started_utc=utc(), actual_tensor_equations_present=False,
                  scope='Necessary factor profile; a positive model is not a tensor decomposition.',
                  source_full_cnf_sha256=digest, removed_prefix_clauses=66432,
                  emitter_sha256=emitter_hash, prefix_manifest_sha256=hashlib.sha256(prefix_bytes).hexdigest(),
                  new_suffix_production_admitted=False, new_suffix_Lean_bridge_present=True,
                  global_rank_claim=None, release_file=str(args.release),
                  exact_cnf_path=f'/proc/{os.getpid()}/fd/{cnf_fd}',
                  exact_cnf_sha256=hashlib.sha256(cnf).hexdigest())

    def save():
        (args.out / 'status.json').write_text(json.dumps(record, indent=2) + '\n')

    def started(details):
        os.sched_setaffinity(details['checker_pid'], {args.checker_cpu})
        record.update(details, status='RUNNING')
        save()

    save()
    result = solve_cnf_capture(enc.n, relaxed, timeout=args.seconds, cpu=args.cpu,
                               on_started=started, validate_sat=True)
    model = result.pop('model', None)
    result.pop('solver_output', None)
    record.update(result)
    if model is not None:
        raw = [[sum(1 << i for i in range(8) if model[24*t+8*m+i+1])
                for m in range(3)] for t in range(18)]
        mismatch = sum((sum(((a >> i) & 1)*((b >> j) & 1)*((c >> k) & 1)
                            for a, b, c in raw) % 2) != TAU[i][j][k]
                       for i in range(8) for j in range(8) for k in range(8))
        record.update(status='EXACT_NECESSARY_FACTOR_PROFILE_FOUND', raw_factor_covectors=raw,
                      actual_tensor_coefficient_mismatches=mismatch,
                      actual_tensor_witness=(mismatch == 0))
    record['proof_retained'] = 'proof_fd' in record
    record['exact_cnf_retained'] = 'proof_fd' in record
    if 'proof_fd' in record:
        strict = REPO / '.work/sl3_F_2/check_positive_lrat'
        assert hashlib.sha256(strict.read_bytes()).hexdigest() == '3ab378b24de5f68200f4d1ae413c0bac200f1b7850523fbeb0af7a258d5ea04d'
        checked = subprocess.run(['taskset', '-c', str(args.checker_cpu), str(strict),
                                  record['exact_cnf_path'], record['proof_path']],
                                 capture_output=True, text=True)
        record.update(strict_checker_exit=checked.returncode,
                      strict_checker_output=checked.stdout + checked.stderr)
        record['status'] = ('UNSAT_STATIC_STRICT_VERIFIED_PENDING_LEAN_AND_RANK_AUDIT'
                            if checked.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in checked.stdout
                            else 'NEGATIVE_STRICT_AUDIT_FAILED_RETAINED')
    assert hashlib.sha256(Path(__file__).read_bytes()).hexdigest() == source_hash
    save()
    print(json.dumps({k: record.get(k) for k in ['status', 'variables', 'clauses',
          'started_utc', 'stopped_utc', 'elapsed_s', 'actual_tensor_coefficient_mismatches']}), flush=True)
    if 'proof_fd' in record:
        while not args.release.exists():
            time.sleep(1)
        os.close(record['proof_fd'])
        record.update(released_utc=utc())
        save()
    os.close(cnf_fd)


if __name__ == '__main__':
    main()
