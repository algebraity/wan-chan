"""Future full tensor searches with compressed RAM retention and strict replay.

All usual tensor_rank_search arguments are accepted. Admitted packets still
append to one persistent CaDiCaL instance. On checked UNSAT the controller
holds the compressed stream, exact static CNF and normalized LRAT in RAM until
the release path is explicitly created after review. The solver result remains
pending Lean replay and the complete rank implication audit.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import time

import tensor_rank_search_cached as driver
from live_proof_ram import CapturedRoot, fd_sha256, final_cnf_memfd, normalize_live_lrat
from ram_cdcl import utc

ROOT = Path(__file__).resolve().parents[2]
STRICT = ROOT/'.work/sl3_F_2/check_positive_lrat'


def main():
    parser = argparse.ArgumentParser(add_help=False)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--max-proof-gib', type=float, default=8)
    parser.add_argument('--max-normalized-proof-gib', type=float, default=16)
    parser.add_argument('--release-proof-file', type=Path)
    args, remaining = parser.parse_known_args()
    assert args.max_proof_gib > 0 and args.max_normalized_proof_gib > 0
    out = args.out.resolve()
    release = (args.release_proof_file or out/'release_ram_proof').resolve()
    assert not release.exists(), 'stale proof-release marker'
    STRICT.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run(['g++','-std=c++17','-O2',
                    str(ROOT/'code/sl3_F_2/check_positive_lrat.cpp'),
                    '-o',str(STRICT)], check=True)

    class RetainedRoot(CapturedRoot):
        def close(self):
            self.capture_thread.join(timeout=10)
            state_path = out/'status.json'
            state = json.loads(state_path.read_text())
            state['proof_storage'] = 'compressed anonymous RAM; strict LRAT replay on negative result'
            if state['status'] != 'UNSAT_CNF_VERIFIED_PENDING_RANK_AUDIT':
                # A directly verified positive tensor is independent of the
                # negative proof capture. Normal timeouts also keep their
                # original meaning when stopping breaks the checker pipe.
                if self.capture_errors:
                    state['capture_errors']=self.capture_errors
                    if state['status']=='VERIFICATION_FAILED':
                        state['status']='RAM_PROOF_CAPTURE_FAILED'
                state_path.write_text(json.dumps(state,indent=2)+'\n')
                super().close()
                return
            if self.capture_errors or self.capture_thread.is_alive():
                state.update(status='RAM_PROOF_CAPTURE_FAILED',
                             capture_errors=self.capture_errors,
                             new_rank_claim=None)
                state_path.write_text(json.dumps(state,indent=2)+'\n')
                super().close()
                return
            held = []
            evidence = dict(started_utc=utc(), holder_pid=os.getpid(),
                            release_file=str(release), formal_status='PENDING_LEAN_REPLAY',
                            global_rank_claim=None)
            try:
                evidence.update(self.capture_info())
                cnf = final_cnf_memfd(self,state['variables'],state['clauses'])
                held.append(cnf)
                evidence.update(final_cnf_path=f'/proc/{os.getpid()}/fd/{cnf}',
                                final_cnf_sha256=fd_sha256(cnf))
                assert evidence['final_cnf_sha256'] == state['cnf_sha256']
                lrat = os.memfd_create('sl3-live-normalized-positive-lrat')
                held.append(lrat)
                evidence['normalized_lrat_path'] = f'/proc/{os.getpid()}/fd/{lrat}'
                evidence.update(normalize_live_lrat(evidence['proof_path'],
                    evidence['final_cnf_path'],lrat,
                    max_output_bytes=int(args.max_normalized_proof_gib*1024**3)))
                checked = subprocess.run([str(STRICT),evidence['final_cnf_path'],
                                          evidence['normalized_lrat_path']],
                                         capture_output=True,text=True)
                evidence.update(strict_checker_exit=checked.returncode,
                                strict_checker_output=checked.stdout+checked.stderr)
                assert checked.returncode == 0 and 'c VERIFIED_POSITIVE_LRAT' in checked.stdout
                state['status']='UNSAT_CNF_STRICT_REPLAY_VERIFIED_PENDING_LEAN_AND_RANK_AUDIT'
                evidence['status']='COMPRESSED_STREAM_AND_EXACT_STATIC_LRAT_REPLAY_VERIFIED'
            except Exception as error:
                state['status']='UNSAT_CNF_RETAINED_PROOF_AUDIT_FAILED'
                evidence.update(status='FAILED_RETAINED_FOR_REVIEW',error=repr(error))
            evidence['stopped_utc']=utc()
            sources=[Path(__file__),ROOT/'code/sl3_F_2/live_proof_ram.py',
                     ROOT/'code/sl3_F_2/tensor_rank_search_cached.py',
                     ROOT/'code/sl3_F_2/verified_packet_dependencies.py',
                     ROOT/'code/sl3_F_2/check_positive_lrat.cpp',
                     ROOT/'code/search/live_rup_check.cpp',STRICT]
            evidence['sources']={str(p.relative_to(ROOT)):
                hashlib.sha256(p.read_bytes()).hexdigest() for p in sources}
            state.update(retained_proof=evidence,proof_holder_alive=True,new_rank_claim=None)
            state_path.write_text(json.dumps(state,indent=2)+'\n')
            (out/'retained_proof.json').write_text(json.dumps(evidence,indent=2)+'\n')
            print(json.dumps({'retained_proof_status':evidence['status'],
                              'holder_pid':os.getpid(),'release_file':str(release),
                              'formal_status':'PENDING_LEAN_REPLAY'}),flush=True)
            try:
                while not release.exists():
                    time.sleep(1)
            finally:
                state['proof_holder_alive']=False
                state['proof_released_utc']=utc()
                state_path.write_text(json.dumps(state,indent=2)+'\n')
                for fd in held:
                    os.close(fd)
                super().close()

    def factory(name, include, exclude, cpu, n, formula, count, columns, freeze,
                epoch, mode='full', seed=0):
        assert not include and not exclude and not columns and mode=='full'
        return RetainedRoot(cpu,n,formula,count,freeze,epoch=epoch,seed=seed,
                            max_compressed_bytes=int(args.max_proof_gib*1024**3))

    # Only this fresh interpreter uses the captured root. Existing running
    # controllers and the frozen original driver source remain unchanged.
    driver.Leaf=factory
    sys.argv=[sys.argv[0],*remaining,'--out',str(out)]
    driver.main()


if __name__=='__main__':
    main()
