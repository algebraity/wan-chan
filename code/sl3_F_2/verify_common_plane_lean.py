"""Compile actual common-radical geometry checks on caller-selected CPUs."""
import argparse,concurrent.futures,hashlib,json,subprocess,time
from pathlib import Path
from ram_cdcl import REPO,utc

def main():
    p=argparse.ArgumentParser();p.add_argument('--cpus',default='12,13,14')
    a=p.parse_args();cpus=list(map(int,a.cpus.split(',')))
    directory=REPO/'lean/sl3_F_2/centralizer_tight_clusters18'
    out=directory/'finite_verification.json'
    report={'status':'RUNNING','started_utc':utc(),'checks':[]}
    def check(name,cpu):
        f=directory/f'{name}.lean';o=REPO/f'lean/.lake/build/lib/lean/sl3_F_2/centralizer_tight_clusters18/{name}.olean'
        t=time.monotonic();run=subprocess.run(['taskset','-c',str(cpu),'python',str(REPO/'.work/agent3/run_lean.py'),'-o',str(o),str(f)],cwd=REPO,capture_output=True,text=True)
        d=dict(module=name,exit_code=run.returncode,source_sha256=hashlib.sha256(f.read_bytes()).hexdigest(),lean_output=run.stdout+run.stderr,elapsed_s=round(time.monotonic()-t,3))
        assert d['exit_code']==0 and 'sorryAx' not in d['lean_output'] and '_native.' not in d['lean_output'],d
        return d
    try:
        report['checks'].append(check('Data',cpus[0]))
        out.write_text(json.dumps(report,indent=2)+'\n')
        with concurrent.futures.ThreadPoolExecutor(len(cpus)) as pool:
            jobs=[pool.submit(check,f'Check{i:02}',cpus[i%len(cpus)]) for i in range(9)]
            for f in concurrent.futures.as_completed(jobs):
                d=f.result();report['checks'].append(d);out.write_text(json.dumps(report,indent=2)+'\n')
                print('COMMON_PLANE_KERNEL_VERIFIED',d['module'],d['elapsed_s'],flush=True)
        report['checks'].append(check('Checks',cpus[0]))
        report['status']='ALL141_ACTUAL_COMMON_RADICAL_PLANES_KERNEL_VERIFIED'
    except BaseException as e:
        report.update(status='FAILED',error=str(e));raise
    finally:
        report['stopped_utc']=utc();out.write_text(json.dumps(report,indent=2)+'\n')
    print(report['status'],flush=True)

if __name__=='__main__':main()
