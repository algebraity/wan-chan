"""Root support replay of two middle-ten structural lemmas; no rank claim."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc

PACKAGES = {
    'flag_minimal_live13_R3_independence18': {
        'data.json': '5a48da42ec436ac14bb770efc9952525c15226211f5f55774f08ff150deb5eca',
        'verify.py': '946bf43e10432c8589f3ce03b16329991c057ea984a062972c841a1637ab592a',
        'analytic_independent_audit.py': '571a5da8c5fc6c2a2c7811bf31f3c987e55a4a28062a96acfc086e4e4eab7f20',
    },
    'flag_commuting_any_near5_pair18': {
        'data.json': 'c2dc05f8471262def6e3e195e4729bf5ccaf33d6c0f017191aef1bb675b5630d',
        'verify.py': '558a21dca151b77ef1ccb2a22696c545ef9bae1bc7d738bcb2a21bf599522c18',
        'analytic_independent_audit.py': '6afb0ead630fd0c6ffa678a36cf01f5b02000cfea0ee79e070661c747181a741',
    },
}


def main():
    for name, pins in PACKAGES.items():
        package = REPO / 'proofs/sl3_F_2' / name
        for rel, digest in pins.items():
            assert hashlib.sha256((package/rel).read_bytes()).hexdigest() == digest
        report = dict(status='RUNNING', started_utc=utc(), pins=pins, global_rank_claim=None,
                      generic_mathematical_argument_read_and_reviewed=True,
                      proof_scope='Necessary actual full-completion structure over F2; no extension-field assertion',
                      parent_auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
        started = time.monotonic()
        target = REPO / 'results/sl3_F_2' / name / 'parent_audit.json'
        target.parent.mkdir(parents=True, exist_ok=True)
        try:
            outputs = {}
            for script in ['verify.py','analytic_independent_audit.py']:
                run = subprocess.run([sys.executable,'-B',str(package/script)],cwd=REPO,
                                     capture_output=True,text=True,timeout=120)
                assert run.returncode == 0, run.stdout+run.stderr
                value = json.loads(run.stdout)
                assert 'PASS' in value['status']
                outputs[script] = value
            report.update(status='INDEPENDENT_AND_ROOT_STRUCTURAL_SUPPORT_PASS_LEAN_PENDING',
                          primary=outputs['verify.py'],independent=outputs['analytic_independent_audit.py'],
                          production_admitted=False,formal_composition_pending=True)
        except BaseException as error:
            report.update(status='FAILED',error=repr(error))
            raise
        finally:
            report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6))
            target.write_text(json.dumps(report,indent=2)+'\n')
        print(json.dumps(dict(package=name,status=report['status'],started_utc=report['started_utc'],
                             stopped_utc=report['stopped_utc'],elapsed_s=report['elapsed_s'])))


if __name__ == '__main__':
    main()
