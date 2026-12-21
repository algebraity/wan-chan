"""Separate 49-plane and actual full-domain reconstruction; no subject imports."""
from pathlib import Path
from itertools import product, combinations
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='f0e33c69b13c50f694b6a49861f3358b8cb5e37d93b7b64046677ced8094ce98'
SOURCE='27fde25147efd6afa00ef8c485defa599fbbebdf3ad8fe6ae1b10db1172828df'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_SHA='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    z={0}
    for v in vs:z|={w^v for w in z}
    return z
def rank(vs):
    piv={}
    for v in vs:
        while v:
            i=(v&-v).bit_length()-1
            if i in piv:v^=piv[i]
            else:piv[i]=v;break
    return len(piv)
def outer(a,c):return sum(((a>>i&1)*(c>>j&1))<<(3*i+j) for i,j in product(range(3),repeat=2))
def lin(bs,v):
    z=0
    for i,b in enumerate(bs):
        if v>>i&1:z^=b
    return z
def main():
    st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
    assert sha(HELPER)==HELPER_SHA
    d=read(HERE/'data.json')
    for path,pin in d['immutable_dependencies'].items():assert sha(ROOT/path)==pin
    sp=importlib.util.spec_from_file_location('independent_array_exact_middle',HELPER)
    A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    planes={frozenset((0,a,b,a^b)) for a,b in combinations(range(1,8),2)}
    assert len(planes)==7
    ALT=span([10,68,160]);r1={outer(a,c):(a,c) for a,c in product(range(1,8),repeat=2)}
    rr=d['all49_complete_active_plane_pair_records']
    assert len(rr)==49
    assert {(frozenset([0]+r['active_first_plane_nonzero_points']),frozenset([0]+r['active_third_plane_nonzero_points'])) for r in rr}==set(product(planes,repeat=2))
    equal=0;unequal=0;pointchecks=0
    for r in rr:
        p=frozenset([0]+r['active_first_plane_nonzero_points']);q=frozenset([0]+r['active_third_plane_nonzero_points'])
        assert span(r['active_first_plane_basis'])==p and span(r['active_third_plane_basis'])==q
        block={outer(a,c) for a,c in product(p,q)};BB=span(block);EE=span(list(ALT)+list(BB))
        assert len(BB)==16 and r['block_intersection_Alt3_points']==sorted(BB&ALT)
        assert span(r['all4_supplied_K_basis_pair_columns'])==BB
        assert r['block_plus_Alt3_full_space']==sorted(EE)
        pts=[v for v in r1 if v in EE]
        assert {z['matrix'] for z in r['all_rankone_points_in_block_plus_Alt3']}==set(pts)
        for z in r['all_rankone_points_in_block_plus_Alt3']:
            assert r1[z['matrix']]==(z['first'],z['third']);pointchecks+=1
        if p==q:
            equal+=1
            assert len(BB&ALT)==2 and len(EE)==64 and len(pts)==9 and span(pts)==BB
            assert r['equal_plane_dim6_not_rankone_generated'] is True
        else:
            unequal+=1
            assert len(BB&ALT)==1 and len(EE)==128 and len(pts)==21 and span(pts)==EE
        assert r['rankone_points_span_dimension']==rank(pts)
        assert r['supplied_full_pair_span_lower_bound']==7
    assert (equal,unequal)==(7,42)
    sem={x for x in range(1,256) if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
    records=d['all28_actual_exact_middle_domain_records']
    assert len(records)==28 and {r['SEM_input'] for r in records}==sem
    domains=0;fullvalues=0;livevalues=0
    for r in records:
        x=r['SEM_input'];W=A.radical(x)
        assert span(r['W_basis'])==W
        U=[]
        for w in sorted(W):
            if rank([x]+U+[w])>1+len(U):U.append(w)
        assert len(U)==3
        D=span(sum(A.tr(a,1<<j,c)<<j for j in range(8)) for a,c in product(U,repeat=2))
        N={v for v in range(256) if all(not A.dot(v,w) for w in W)}
        assert span(r['full_D_basis'])==D and span(r['full_N_basis'])==N
        assert len(D)==8 and len(N)==16 and D&N=={0}
        ds=r['all15_full_dv_exact_domains']
        assert len(ds)==15 and {v['full_nonzero_dv'] for v in ds}==N-{0}
        for v in ds:
            dv=v['full_nonzero_dv'];S=span(list(D)+[dv]);assert len(S)==16
            assert span(v['exact_full_middle_span_basis'])==S
            assert v['all16_allowed_weighted_K_coefficients']==sorted(S)
            live={b for b in S if any(A.dot(b,w) for w in W)}
            assert v['all14_allowed_original_B_R_and_b_values']==sorted(live) and len(live)==14
            assert S&N=={0,dv}
            domains+=1;fullvalues+=16;livevalues+=14
    assert domains==420
    # Exhaust all one-dimensional length-eight relation spaces whose first
    # coordinate is nonzero. This checks the zero-column consequence without
    # assuming that all initially supplied outer products were nonzero.
    kernelchecks=0
    for h in range(1,256,2):
        cols=[h>>1]+[1<<i for i in range(7)]
        assert rank(cols)==7
        ker=[v for v in range(256) if lin(cols,v)==0]
        assert ker==[0,h] and all(cols[i] for i in range(1,8))
        assert (cols[0]==0)==(h==1);kernelchecks+=256
    assert d['forced_full_outer_pair_span_dimension']==7 and d['forced_full_middle_coefficient_span_dimension']==4
    assert d['individual_original_B_K_not_claimed_in_exact_domain'] is True
    out=dict(status='INDEPENDENT_P4H3_OWN8_EXACT_MIDDLE_DOMAIN_PASS',
        primary_data_sha256=DATA,primary_source_sha256=SOURCE,independent_source_sha256=sha(Path(__file__)),
        actual_helper_sha256=HELPER_SHA,all_plane_pairs=49,equal_rank6_not_generated=7,
        unequal_rank7_spaces=42,complete_rankone_points=pointchecks,actual_centers=28,
        exact_physical_middle_domains=domains,weighted_full_covectors_checked=fullvalues,
        original_R_live_covectors_checked=livevalues,relation_word_checks=kernelchecks,
        full_coordinate_rank_argument_reviewed=True,zero_first_H_outer_product_retained=True,
        individual_B_K_lifts_retained=True,own8_negative_claim=False,
        formal_pending=True,global_rank_claim=None,primary_bytes_unchanged=True,seconds=time.monotonic()-st)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
