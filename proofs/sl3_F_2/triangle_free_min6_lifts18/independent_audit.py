"""Independent lift enumeration and every-word verification of its cover."""
from collections import Counter
import hashlib
import itertools
import json
from math import comb
from pathlib import Path
import subprocess
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
WORK=ROOT/'.work/literature_recovery/triangle_free_min6_lifts18'


def span(rows):
    out={0}
    for row in rows:
        out|={x^row for x in out}
    return out


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started=time.time()
    WORK.mkdir(parents=True,exist_ok=True)
    data=json.loads((HERE/'data.json').read_text())
    source=HERE.parent/'triangle_free_min6_residual18/data.json'
    assert sha(source)==data['residual_source_sha256']
    assert sha(HERE/'audit.cpp')==data['enumerator_sha256']
    residual=json.loads(source.read_text())['residual_codes']
    inputs=WORK/'input.txt'
    inputs.write_text(''.join(' '.join(map(str,[r['representative_index'],*r['generator_rows']]))+'\n'
                             for r in residual))
    binary=WORK/'audit'
    output=WORK/'cover.txt'
    subprocess.run(['g++','-std=c++17','-O3',str(HERE/'independent_audit.cpp'),'-o',str(binary)],check=True)
    result=subprocess.run([str(binary),str(inputs),str(output)],capture_output=True,text=True,check=True)
    reports=[list(map(int,line.split())) for line in result.stdout.splitlines()]
    assert reports==[[0,10009125,479376,100680,168,168],
                     [1,10009125,587160,119184,168,168]]
    assert comb(126,4)==10009125
    cover=[tuple(map(int,line.split())) for line in output.read_text().splitlines()]
    frozen={(q['residual_type'],*q['ordered_forms'],len(q['weight6_words']))
            for q in data['code_cases']}
    assert len(cover)==len(set(cover))==len(frozen)==336 and set(cover)==frozen
    signatures=Counter()
    for q in data['code_cases']:
        typ=q['residual_type']
        forms=q['ordered_forms']
        assert forms==sorted(set(forms)) and len(forms)==5 and 0<forms[0]<=forms[-1]<128
        rows=[63]
        for i,g in enumerate(residual[typ]['generator_rows']):
            left=sum(((f>>i)&1)<<j for j,f in enumerate(forms))
            rows.append(left|(g<<6))
        assert rows==q['generator_rows']
        words=span(rows)
        assert len(words)==256 and min(w.bit_count() for w in words if w)==6
        columns=[sum(((r>>j)&1)<<i for i,r in enumerate(rows)) for j in range(18)]
        assert columns==q['factor_columns'] and len(set(columns))==18 and all(columns)
        histogram=Counter(w.bit_count() for w in words)
        assert {str(k):v for k,v in histogram.items()}==q['weight_histogram']
        assert any(k%2 and v for k,v in histogram.items())
        lows={w for w in words if w.bit_count()==6}
        assert sorted(lows)==q['weight6_words'] and len(lows) in (19,20)
        assert all(a^b not in lows for a,b in itertools.combinations(lows,2))
        signatures[(typ,len(lows))]+=1
    assert signatures=={(0,19):96,(0,20):72,(1,19):144,(1,20):24}
    out=dict(status='PASS',scope='Complete normalized triangle-free code cover; physical GL8 orientation and Lean proof pending',
             data_sha256=sha(HERE/'data.json'),enumeration_reports=reports,
             four_form_prefixes_per_type=comb(126,4),normalized_domain_choices_per_type=comb(127,5),
             code_cases=336,codeword_checks=336*256,
             counts_by_residual_and_weight6=[dict(residual=k[0],A6=k[1],cases=v) for k,v in sorted(signatures.items())],
             independent_source_sha256=sha(HERE/'independent_audit.cpp'),
             seconds=time.time()-started,no_catalogue_premise=True,no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()
