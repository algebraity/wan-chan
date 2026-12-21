"""Bounded one-mode diagnostic for an unresolved SEM12 minor branch.

This keeps the reviewed full factor/gate encoding but asserts only its256
W-middle coefficients. A positive is a local restriction, not a full tensor.
All negative proof text remains in RAM and still needs Lean semantics.
"""
import argparse
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import time
from ram_cdcl import REPO, utc, write_all
from ram_capture import solve_cnf_capture

BASE = REPO/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', type=Path, required=True)
    ap.add_argument('--release', type=Path, required=True)
    ap.add_argument('--seconds', type=float, default=30)
    ns = ap.parse_args()
    assert not ns.release.exists() and not (ns.out/'status.json').exists()
    review = json.loads((REPO/'results/sl3_F_2/semisimple_minimal12_six_completion_query18/parent_preparation_audit.json').read_text())
    for name, digest in review['pins'].items():
        assert hashlib.sha256((BASE/name).read_bytes()).hexdigest() == digest
    sp = importlib.util.spec_from_file_location('local_probe_query', BASE/'query.py')
    Q = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(Q)
    params = dict(rep=0, source_A_line=1, y_A=4, source_C_line=2, y_C=1)
    q = Q.encode_case(**params)
    # W=[e0,e2,e6,e7]; all other coordinates remain physically free.
    indices = [64*i+8*j+k for i in range(8) for j in (0,2,6,7) for k in range(8)]
    mask = sum(1 << i for i in indices)

    def clauses(target):
        return q.clauses[:q.equation_clause_start] + [
            (q.output_literals[i] if target >> i & 1 else -q.output_literals[i],) for i in indices]

    # Concrete controls retain the same complete gate graph and full factors.
    for bits in (0, (1 << 276)-1):
        model = q.intended_model(bits)
        ts = Q.terms_from_coefficients(q.factor_layout, bits)
        target = Q.tensor_bits(ts)
        assert all(any(model[abs(v)] == (v > 0) for v in c) for c in clauses(target))
    ns.out.mkdir(parents=True)
    held = []
    state = dict(status='RUNNING', started_utc=utc(), holder_pid=os.getpid(),
        parameters=params, actual_W_equations=256, full_tensor_equations_asserted=False,
        source_encoder_sha256=review['pins']['query.py'], root_review_pins=review['pins'],
        probe_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(), global_rank_claim=None)

    def save():
        (ns.out/'status.json').write_text(json.dumps(state, indent=2)+'\n')

    save()
    try:
        result = solve_cnf_capture(q.nvars, clauses(q.target), timeout=ns.seconds, cpu=26, validate_sat=True)
        fd = result.pop('proof_fd', None)
        if fd is not None:
            held.append(fd)
        model = result.pop('model', None)
        result.pop('solver_output', None)
        if result['status'] == 'SAT_CNF_VERIFIED':
            val = lambda l: model[abs(l)] == (l > 0)
            ts = [tuple(sum(int(val(l)) << i for i,l in enumerate(f)) for f in t) for t in q.raw_literals]
            actual = Q.tensor_bits(ts)
            assert (actual ^ q.target) & mask == 0
            assert all(not (t[0] & 64) and not (t[2] & 64) for t in ts[:12])
            witness = dict(status='LOCAL_W256_RESTRICTION_WITNESS_VERIFIED', terms=ts[:12],
                full512_matched=actual == q.target, full512_mismatched_cells=(actual ^ q.target).bit_count(),
                original_factor_layout= q.factor_layout, global_rank_claim=None)
            assert witness['full512_matched'] is False
            (ns.out/'local_witness.json').write_text(json.dumps(witness, indent=2)+'\n')
            result['status'] = 'SAT_LOCAL_W256_ONLY_NO_FULL_TENSOR_CLAIM'
        elif fd is not None:
            cnf = os.memfd_create('sl3-local-W-probe-cnf')
            held.append(cnf)
            body = (f'p cnf {q.nvars} {len(clauses(q.target))}\n' + ''.join(
                ' '.join(map(str,c))+' 0\n' for c in clauses(q.target))).encode()
            write_all(cnf, body)
            assert hashlib.sha256(body).hexdigest() == result['cnf_sha256']
            result['cnf_path'] = f'/proc/{os.getpid()}/fd/{cnf}'
            strict = REPO/'.work/sl3_F_2/check_positive_lrat'
            assert hashlib.sha256(strict.read_bytes()).hexdigest() == '3ab378b24de5f68200f4d1ae413c0bac200f1b7850523fbeb0af7a258d5ea04d'
            cp = subprocess.run([str(strict), result['cnf_path'], result['proof_path']], capture_output=True, text=True, timeout=180)
            result.update(strict_checker_exit=cp.returncode, strict_checker_output=cp.stdout+cp.stderr)
            result['status'] = ('UNSAT_LOCAL_W256_STRICT_VERIFIED_LEAN_PENDING' if cp.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in cp.stdout else 'NEGATIVE_RETAINED_STRICT_REPLAY_FAILED')
        state.update(result)
        save()
        (ns.out/'REPORT.md').write_text('# One-mode SEM12 diagnostic\n\n'
            f"Status: {state['status']}. Started {state['started_utc']}, stopped {state['stopped_utc']}; "
            f"{state['variables']}variables, {state['clauses']}clauses. See [status.json](status.json).\n\n"
            'Only the256 actual W-middle cells are asserted. A local positive is not a full eighteen-term decomposition. '
            'A strict negative still requires Lean semantics. The certified global rank remains18–19.\n')
        print(json.dumps(state), flush=True)
    finally:
        if held:
            state['proof_holder_alive'] = True
            save()
            while not ns.release.exists():
                time.sleep(1)
            for fd in held:
                os.close(fd)


if __name__ == '__main__':
    main()
