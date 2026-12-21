"""Reproduce an empty-clause acceptance flaw using anonymous RAM only.

Literal tiny control generation is repository code; no CNF/proof history is
written to disk. This script runs proof checkers, never a SAT solver.
"""
from pathlib import Path
from datetime import datetime, timezone
from itertools import product
import hashlib
import json
import os
import subprocess
import time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
LEGACY=ROOT/'code/sat/drat-trim/lrat-check'
SOURCE=ROOT/'code/sat/drat-trim/lrat-check.c'
STRICT=ROOT/'code/search/build/live_rup_check'
STRICT_SOURCE=ROOT/'code/search/live_rup_check.cpp'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def memfd(data):
    fd=os.memfd_create('independent-tiny-checker-control')
    assert os.write(fd,data)==len(data)
    return fd
def run(binary,formula,proof):
    fd=memfd(formula)
    try:
        r=subprocess.run([str(binary),f'/proc/{os.getpid()}/fd/{fd}'],input=proof,capture_output=True,timeout=10)
        return {'returncode':r.returncode,'stdout':r.stdout.decode(),'stderr':r.stderr.decode()}
    finally:os.close(fd)
def verified(r):return r['returncode']==0 and 'c VERIFIED' in r['stdout'] and 'NOT VERIFIED' not in r['stdout']
def live(clauses,events,conclusion):
    header=''.join('o '+str(i)+' '+' '.join(map(str,c))+' 0\n' for i,c in enumerate(clauses,1))
    return (header+events+f'z {conclusion}\n').encode()
def main():
    started=datetime.now(timezone.utc);tick=time.monotonic()
    clauses=[[1,2],[-1],[2],[3]]
    satmodels=[]
    for values in product([False,True],repeat=3):
        if all(any(values[abs(l)-1]==(l>0) for l in c) for c in clauses):satmodels.append([i+1 if v else -(i+1) for i,v in enumerate(values)])
    assert satmodels==[[-1,2,3]]
    dimacs=b'p cnf 3 4\n1 2 0\n-1 0\n2 0\n3 0\n'
    axioms=b'1 2 0\n-1 0\n2 0\n3 0\n'
    # Compile the exact source independently; existing binaries stay unchanged.
    build=ROOT/'.work/literature_recovery/lrat_checker_audit_build';build.mkdir(parents=True,exist_ok=True)
    compiled=build/'lrat_check_source'
    cc=subprocess.run(['gcc',str(SOURCE),'-std=c99','-DLONGTYPE','-O2','-o',str(compiled)],capture_output=True,timeout=30)
    assert cc.returncode==0,cc.stderr.decode()
    prefix='a 5 2 0 2 1 0\nd 1\na 6 2 0 5 0\nd 5\n'
    cases=[
        ('provided_five_line_counterexample',b'5 2 0 2 1 0\n5 d 1 0\n6 2 0 5 0\n6 d 5 0\n7 0 6 3 0\n',live(clauses,prefix+'a 7 0 6 3 0\n',20)),
        ('empty_clause_no_hints',b'5 0 0\n',live(clauses,'a 5 0 0\n',20)),
        ('empty_clause_consistent_unit_hints',b'5 0 2 3 4 0\n',live(clauses,'a 5 0 2 3 4 0\n',20)),
    ]
    reports=[]
    for name,proof,stream in cases:
        legacy=run(LEGACY,dimacs,proof);fresh=run(compiled,dimacs,proof);strict=run(STRICT,axioms,stream)
        assert verified(legacy) and verified(fresh)
        assert strict['returncode']!=0 and 'RUP failed' in strict['stderr']
        reports.append({'case':name,'lrat_bytes':len(proof),'lrat_sha256':hashlib.sha256(proof).hexdigest(),
                        'existing_lrat_check':legacy,'source_rebuilt_lrat_check':fresh,'strict_live_check':strict})
    # Earlier valid additions/deletions pass the strict checker, isolating the
    # invalid final empty step as the reason for rejection in the main case.
    prefix_ok=run(STRICT,axioms,live(clauses,prefix,10))
    assert prefix_ok['returncode']==0 and 'CHECKED_SAT_STREAM' in prefix_ok['stdout']
    # A genuine empty-clause RUP derivation passes all three checkers.
    unsat=b'p cnf 1 2\n1 0\n-1 0\n';proof=b'3 0 1 2 0\n'
    valid=[]
    for checker in (LEGACY,compiled):
        r=run(checker,unsat,proof);assert verified(r);valid.append(r)
    strict_ok=run(STRICT,b'1 0\n-1 0\n',live([[1],[-1]],'a 3 0 1 2 0\n',20))
    assert verified(strict_ok)
    stopped=datetime.now(timezone.utc)
    report={'status':'COUNTEREXAMPLE_CONFIRMED','started_utc':started.isoformat(),'stopped_utc':stopped.isoformat(),
            'generator_sha256':sha(Path(__file__)),'lrat_checker_source_sha256':sha(SOURCE),'existing_lrat_checker_binary_sha256':sha(LEGACY),
            'independently_rebuilt_lrat_checker_binary_sha256':sha(compiled),'strict_checker_source_sha256':sha(STRICT_SOURCE),'strict_checker_binary_sha256':sha(STRICT),
            'satisfiable_formula_variables':3,'satisfiable_formula_clauses':clauses,'exhaustive_assignments_checked':8,'satisfying_models':satmodels,
            'invalid_empty_derivation_cases':reports,'valid_prefix_strict_control':prefix_ok,'valid_unsat_legacy_controls':valid,'valid_unsat_strict_control':strict_ok,
            'all_formula_and_proof_bytes_anonymous_RAM_only':True,'solver_calls':0,'frozen_checker_sources_modified':False,
            'independent_Lean_certificate_validity_not_inferred':True,'global_tensor_bound_changed':False,'seconds':round(time.monotonic()-tick,6)}
    (HERE/'checker_empty_clause_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()
