"""Replay fixed centralizer variants through independent RAM LRAT checks."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
from pathlib import Path
import threading

import centralizer_variants18 as variants
from ram_cdcl import REPO, solve_cnf, utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--input', default=str(REPO / 'proofs/sl3_F_2/centralizer_glue18/variants.json'))
    p.add_argument('--out', required=True)
    p.add_argument('--cpus', default='15,23')
    p.add_argument('--seconds', type=float, default=10)
    a = p.parse_args()
    cpus = [int(x) for x in a.cpus.split(',')]
    source = Path(a.input)
    inputs = json.loads(source.read_text())['variants']
    out = Path(a.out)
    out.mkdir(parents=True, exist_ok=True)
    state = dict(status='RUNNING', started_utc=utc(), input=str(source),
                 input_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),
                 encoder_sha256=hashlib.sha256(Path(variants.__file__).read_bytes()).hexdigest(),
                 driver_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
                 scope='Fixed centralizer extension ansatze; no unrestricted lower bound',
                 global_rank_claim=None, records=[])
    lock = threading.Lock()

    def save():
        tmp = out / 'verification.json.tmp'
        tmp.write_text(json.dumps(state, indent=2) + '\n')
        tmp.replace(out / 'verification.json')

    save()

    def run(item):
        i = item['index']
        enc, factors, meta = variants.build_for(item['terms'])
        assert enc.n == item['variables'] and len(enc.clauses) == item['clauses']
        assert meta['variant_terms_sha256'] == item['sha256']
        result = solve_cnf(enc.n, enc.clauses, timeout=a.seconds, cpu=cpus[i % len(cpus)])
        model = result.pop('model', None)
        result.pop('solver_output', None)
        if result['status'] == 'SAT_CNF_VERIFIED':
            from sl3 import TENSOR
            trace_terms = variants.G.decode(model, factors)
            assert variants.G.verify(trace_terms)
            terms = [t for t in variants.G.bracket_terms(trace_terms) if all(t)]
            assert all(TENSOR[x][y][z] == sum((b >> x & 1) * (c >> y & 1) * (d >> z & 1)
                       for b, c, d in terms) % 2
                       for x in range(8) for y in range(8) for z in range(8))
            witness = dict(field=2, shape=[8,8,8], rank=len(terms),
                           terms=[{key:[(value >> j) & 1 for j in range(8)]
                                   for key,value in zip('abc',t)} for t in terms])
            (out / f'decomposition{i:03}.json').write_text(json.dumps(witness, indent=2) + '\n')
            result.update(status='SAT_BRACKET_VERIFIED', rank=len(terms), bracket_coefficients_checked=512)
        elif result['status'] == 'UNSAT_VERIFIED':
            result['status'] = 'FIXED_VARIANT_UNSAT_LRAT_VERIFIED'
        result.update(variant=i, variant_terms_sha256=item['sha256'], raw_factor_variables=meta['raw_factor_variables'])
        with lock:
            state['records'].append(result)
            state['counts'] = dict(Counter(r['status'] for r in state['records']))
            save()
        print(json.dumps({k:result[k] for k in ('variant','status','elapsed_s','variables','clauses')}), flush=True)

    with ThreadPoolExecutor(len(cpus)) as pool:
        list(pool.map(run, inputs))
    state.update(status='COMPLETE_ANSATZ_VARIANT_BATCH', stopped_utc=utc())
    state['records'].sort(key=lambda r:r['variant'])
    save()
    print(json.dumps({'status':state['status'],'counts':state['counts']}), flush=True)


if __name__ == '__main__':
    main()
