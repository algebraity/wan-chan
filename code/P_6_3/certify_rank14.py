#!/usr/bin/env python3
"""Fresh one-worker certification followed by independent RAM-only replay.

The historical twenty-worker run is preserved. This separate run reconstructs
its six reviewed packets, then adds the closed class-capacity packet to the
same new worker after its baseline acknowledgment. No proof bytes are saved.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

sys.dont_write_bytecode = True
from reconstruct import ROOT, reconstruct
from factor_class_capacity import factor_class_capacity_packet
from audit_factor_class_capacity import audit as literal_audit


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--historical', type=Path,
                   default=ROOT / 'results/P_6_3/rank14/status.json')
    p.add_argument('--formal-audit', type=Path,
                   default=ROOT / 'lean/P_6_3/rank_15_certification/release_verification.json')
    p.add_argument('--scratch', type=Path,
                   default=ROOT / '.work/agent1/P_6_3/final_certification')
    p.add_argument('--output', type=Path,
                   default=ROOT / 'results/P_6_3/rank14_certification')
    args = p.parse_args()
    scratch, output = args.scratch.resolve(), args.output.resolve()
    if not scratch.is_relative_to(ROOT / '.work'):
        p.error('solver inputs and logs belong under .work')
    if (scratch / 'worker_00.log').exists() or (output / 'status.json').exists():
        p.error('choose new scratch/output directories to preserve prior evidence')
    formal = json.loads(args.formal_audit.read_text())
    if formal.get('status') != 'CHECKED' or not formal.get('all_sources_and_objects_unchanged_during_audit'):
        p.error('a completed transitive Lean release audit is required')
    checks = formal['checks'] + formal['reused_compilations']
    sources = {c['source']: c['source_sha256'] for c in checks}
    for name, expected in sources.items():
        if digest(ROOT / name) != expected:
            p.error(f'formal source changed after checking: {name}')
    for endpoint in ('lean/P_6_3/rank_15_certification/Complete.lean',
                     'lean/P_6_3/factor_class_capacity/Complete.lean'):
        if not any(c['source'] == endpoint and c['exitcode'] == 0 for c in formal['checks']):
            p.error(f'missing freshly checked endpoint: {endpoint}')
    if literal_audit()['status'] != 'LITERAL_MAPPING_PASS':
        p.error('literal audit failed')
    historical = json.loads(args.historical.read_text())
    cnf, reconstruction, packets = reconstruct(historical)
    if len(packets) != 6:
        p.error('expected precisely six historical packets')
    artifacts = sorted(sources) + [str(args.formal_audit.resolve().relative_to(ROOT)),
        'lean/P_6_3/factor_class_capacity/complete_semantics.md',
        'code/P_6_3/factor_class_capacity.py', 'code/P_6_3/audit_factor_class_capacity.py']
    final = factor_class_capacity_packet(cnf.variables, artifacts, approved=True)
    packets.append(('0007_factor_class_capacity.json', (json.dumps(final) + '\n').encode()))
    scratch.mkdir(parents=True, exist_ok=True)
    output.mkdir(parents=True, exist_ok=True)
    packet_dir = scratch / 'packets'
    packet_dir.mkdir(exist_ok=True)
    if list(packet_dir.glob('*.json')):
        p.error('packet directory must initially be empty')
    provenance = {'started_utc': datetime.now(timezone.utc).isoformat(),
        'scope': 'Separate new one-worker certificate; historical portfolio not resumed',
        'historical_manifest_sha256': digest(args.historical),
        'formal_audit_sha256': digest(args.formal_audit),
        'historical_reconstruction': reconstruction,
        'new_packet_sha256': hashlib.sha256(packets[-1][1]).hexdigest(),
        'source_sha256': digest(Path(__file__))}
    (output / 'preparation.json').write_text(json.dumps(provenance, indent=2) + '\n')
    command = [sys.executable, str(ROOT / 'code/P_6_3/search.py'), '--workers', '1',
               '--seconds', '0', '--scratch', str(scratch), '--output', str(output)]
    log = scratch / 'worker_00.log'
    process = subprocess.Popen(command, cwd=ROOT)
    try:
        # One baseline acknowledgment; the controller sends its first solve
        # command while handling that acknowledgment, before this publication.
        while not log.exists() or 'added 0 ' not in log.read_text():
            if process.poll() is not None:
                raise RuntimeError('controller exited before baseline acknowledgment')
            time.sleep(0.2)
        for epoch, (name, contents) in enumerate(packets, 1):
            temporary = packet_dir / (name + '.tmp')
            temporary.write_bytes(contents)
            temporary.replace(packet_dir / name)
            if epoch < len(packets):
                # Wait for a complete solve interval before another addition.
                # Publishing multiple additions together would queue a run
                # for each acknowledgment and repeatedly interrupt solving.
                while not any(line.startswith(f'result 0 {epoch} ')
                              for line in log.read_text().splitlines()):
                    if process.poll() is not None:
                        raise RuntimeError(f'controller exited at epoch {epoch}')
                    time.sleep(0.2)
        print('Published seven reviewed packets to the same certification worker', flush=True)
        code = process.wait()
    finally:
        if process.poll() is None:
            (scratch / 'STOP').touch()
            process.wait()
    state = json.loads((output / 'status.json').read_text())
    if code or state['status'] != 'UNSAT_VERIFIED' or state.get('decisive_epoch') != 7:
        raise RuntimeError(f'no verified epoch-seven UNSAT: {state["status"]}')
    subprocess.run([sys.executable, str(ROOT / 'code/P_6_3/reconstruct.py'),
        '--manifest', str(output / 'status.json'), '--packets', str(packet_dir),
        '--output', str(output / 'reconstruction.json')], check=True, stdout=subprocess.DEVNULL)
    subprocess.run(['bash', str(ROOT / 'code/P_6_3/build_replay.sh')], check=True)
    subprocess.run([sys.executable, str(ROOT / 'code/P_6_3/stream_verify.py'),
        '--manifest', str(output / 'status.json'), '--packets', str(packet_dir),
        '--seconds', '0', '--output', str(output / 'independent_ram_verification.json')], check=True)
    subprocess.run([sys.executable, str(ROOT / 'code/P_6_3/record_status.py'),
        '--once', '--source', str(output / 'status.json'),
        '--destination', str(output)], check=True)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
