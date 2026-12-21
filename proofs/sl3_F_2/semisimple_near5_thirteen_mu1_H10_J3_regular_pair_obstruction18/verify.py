"""Standalone literal geometry and original binary point-pair activity.

Full mathematical specification precedes this code. Positive arithmetic only
was copied literally from source041fe029...; no runtime theorem dependencies,
negative verifier imports or exploratory inputs exist.
"""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse
import hashlib
import json
import time
HERE=Path(__file__).resolve().parent
WB=[1,4,64,128]
UNITS=[1<<i for i in range(8)]
ANNX=[1,2,4,8,16,32,128]
BM=[2,4,8,32,64,128,17,272]
X=64
SPEC='1ae20923a2ecd6ec1385ea504693265e107860a92fbbb3e32baa9edb76da97e5'

def dot(a, b):
    return (a & b).bit_count() & 1


def lin(bs, word):
    r = 0
    for i, b in enumerate(bs):
        if word >> i & 1:
            r ^= b
    return r


def span(bs):
    r = {0}
    for b in bs:
        r |= {x ^ b for x in tuple(r)}
    return r


def reduced(vs):
    p = {}
    for v in vs:
        for j in sorted(p, reverse=True):
            if v >> j & 1:
                v ^= p[j]
        if v:
            j = v.bit_length()-1
            for k in p:
                if p[k] >> j & 1:
                    p[k] ^= v
            p[j] = v
    return tuple(p[j] for j in sorted(p, reverse=True))


def rank(vs):
    return len(reduced(vs))


def ann(bs):
    bs = tuple(bs)
    return {v for v in range(256) if all(not dot(v, b) for b in bs)}


def subspaces(axes, k):
    for piv in combinations(range(len(axes)), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p+1, len(axes)) if j not in piv]
        for word in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for bit, (i, j) in enumerate(free):
                if word >> bit & 1:
                    rows[i] |= 1 << j
            yield [lin(axes, v) for v in rows]


def mul(a, b):
    r = 0
    for i, j, k in product(range(3), repeat=3):
        r ^= ((a >> (3*i+k) & 1) & (b >> (3*k+j) & 1)) << (3*i+j)
    return r


def trace(a):
    return (a ^ (a >> 4) ^ (a >> 8)) & 1


def actual():
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    primitive = [[sum(trace(mul(mul(a, b) ^ mul(b, a), c)) << i
                      for i, c in enumerate(bm)) for b in bm] for a in bm]
    table = [[lin([lin(row, b) for row in primitive], a) for b in range(256)]
             for a in range(256)]
    assert all(table[a][b] == table[b][a] for a in range(256) for b in range(256))
    return table


def full_transports(T):
    bm = [2, 4, 8, 32, 64, 128, 17, 272]
    mats = [lin(bm, word) for word in range(256)]
    coord = {m: i for i, m in enumerate(mats)}
    assert len(coord) == 256
    gl = []
    for cols in product(range(1, 8), repeat=3):
        if rank(cols) != 3:
            continue
        g = sum(((cols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        invcols = [next(v for v in range(1, 8) if lin(cols, v) == 1 << i) for i in range(3)]
        gi = sum(((invcols[j] >> i) & 1) << (3*i+j) for i, j in product(range(3), repeat=2))
        assert mul(g, gi) == mul(gi, g) == 273
        gl.append((g, gi))
    assert len(gl) == 168
    out, trace_cells, dual_cells = [], 0, 0
    for x in range(1, 256):
        if mul(mats[x], mats[x]) != mats[x] or rank(T[x][a] for a in UNITS) != 4:
            continue
        g, gi = next((g, gi) for g, gi in gl if mul(mul(g, mats[x]), gi) == mats[X])
        images = [coord[mul(mul(g, mats[a]), gi)] for a in UNITS]
        back = [coord[mul(mul(gi, mats[a]), g)] for a in UNITS]
        dualinv = {sum(dot(c, v) << i for i, v in enumerate(images)): c for c in range(256)}
        dual = [dualinv[a] for a in UNITS]
        assert lin(images, x) == X and all(lin(back, lin(images, v)) == v for v in range(256))
        assert {lin(images, v) for v in ann(T[x][a] for a in UNITS)} == span(WB)
        for i, j, k in product(range(8), repeat=3):
            assert dot(T[images[i]][images[j]], images[k]) == dot(T[UNITS[i]][UNITS[j]], UNITS[k])
            trace_cells += 1
        for c, i in product(range(256), range(8)):
            assert dot(lin(dual, c), images[i]) == dot(c, UNITS[i])
            dual_cells += 1
        out.append(dict(actual_semisimple_center=x, full_input_images=images,
                        full_inverse_input_images=back, full_original_covector_images=dual))
    assert len(out) == 28 and (trace_cells, dual_cells) == (14336, 57344)
    return out, trace_cells, dual_cells



def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def positive_minor(rows,d):
    chosen=[]
    for i,row in enumerate(rows):
        if rank([rows[j] for j in chosen]+[row])>len(chosen):chosen.append(i)
        if len(chosen)==d:break
    assert len(chosen)==d
    cols=next(cols for cols in combinations(range(8),d)
        if rank(sum(((rows[i]>>j)&1)<<k for k,j in enumerate(cols)) for i in chosen)==d)
    square=[sum(((rows[i]>>j)&1)<<k for k,j in enumerate(cols)) for i in chosen]
    assert rank(square)==d
    return dict(actual_row_indices=chosen,actual_column_indices=list(cols),literal_square_rows=square,determinant_F2=1)


def all_role_patterns():
    out=[]
    for bits in range(256):
        iv=[bits>>i&1 for i in range(5)];gv=[bits>>(5+i)&1 for i in range(3)]
        iz=[1^v for v in iv];gz=list(gv)
        av=iv+[0]*10+gv;az=iz+[0]*10+gz
        wv=sum(av);wz=sum(az)
        assert wv+wz==5+2*sum(gv)<=11
        assert not(wv>=6 and wz>=6)
        out.append(dict(original_I5_values_at_v=iv,original_G3_values_at_v=gv,
            all18_original_A_values_at_v=av,all18_original_A_values_at_z=az,
            source_activity_at_v=wv,source_activity_at_z=wz,
            exact_pair_activity=wv+wz,actual_rank6_floor_pair_cannot_both_hold=True))
    assert len(out)==256
    return out


def compute():
    assert sha(HERE/'README.md')==SPEC
    T=actual();mats=[lin(BM,v) for v in range(256)]
    gram=[sum(trace(mul(a,b))<<i for i,b in enumerate(BM)) for a in BM]
    assert rank(gram)==8
    rows={v:[T[v][u] for u in UNITS] for v in range(256)}
    ranks={v:rank(rs) for v,rs in rows.items()}
    assert Counter(ranks[v] for v in range(1,256))=={4:49,6:206}
    assert ann(rows[X])==span(WB)
    allplanes=[];selected=[];census=Counter()
    for index,S in enumerate(subspaces(ANNX,6)):
        E=ann(S);assert len(E)==4 and X in E
        v=min(E-{0,X});z=X^v
        J=[T[v][w] for w in WB];jr=rank(J)
        both=sorted([ranks[v],ranks[z]])
        rec=dict(S6_index=index,full_original_S6_basis=S,full_E2_basis=[X,v],
            v=v,z=z,all4_actual_Wx_third_outputs=J,actual_J_rank=jr,
            actual_non_source_contraction_ranks=both)
        allplanes.append(rec);census['J'+str(jr)]+=1
        if jr==3:
            assert both in [[4,6],[6,6]]
            census['J3_regular_regular' if both==[6,6] else 'J3_mixed']+=1
        if jr!=3 or both!=[6,6]:continue
        selected.append(dict(rec,actual_v_full_contraction_rows=rows[v],
            actual_z_full_contraction_rows=rows[z],
            positive_v_rank6_minor=positive_minor(rows[v],6),
            positive_z_rank6_minor=positive_minor(rows[z],6)))
    assert len(allplanes)==127 and census=={'J2':13,'J3':36,'J4':78,'J3_regular_regular':9,'J3_mixed':27}
    assert sorted(r['v'] for r in selected)==[18,24,26,34,40,42,50,56,58]
    normal,nt,nd=full_transports(T)
    physical=[]
    for ni,n in enumerate(normal):
        x=n['actual_semisimple_center'];im=n['full_input_images'];back=n['full_inverse_input_images'];dual=n['full_original_covector_images']
        wx=[lin(back,w) for w in WB];assert span(wx)==ann(rows[x])
        for r in selected:
            v=lin(back,r['v']);z=x^v
            assert z==lin(back,r['z']) and x!=v!=z!=x
            originalS=[sum(dot(a,u)<<i for i,u in enumerate(im)) for a in r['full_original_S6_basis']]
            assert len(span(originalS))==64 and ann(originalS)=={0,x,v,z}
            assert {lin(dual,a) for a in span(originalS)}==span(r['full_original_S6_basis'])
            J=[T[v][w] for w in wx]
            assert rank(J)==3 and {lin(dual,a) for a in span(J)}==span(r['all4_actual_Wx_third_outputs'])
            assert ranks[v]==ranks[z]==6
            restrictions=Counter();I=[[],[]];G=[[],[]];H=[]
            for a in range(256):
                ax,av,az=[dot(a,t) for t in [x,v,z]]
                assert az==ax^av
                if ax:
                    assert av+az==1;I[av].append(a)
                else:
                    assert av==az and av+az==2*av;G[av].append(a)
                    if not av:H.append(a)
                restrictions[(ax,av,az)]+=1
            assert sorted(restrictions.values())==[64]*4 and all(len(xs)==64 for xs in I+G) and len(H)==64
            assert set(H)==ann([x,v]) and all(not dot(a,z) for a in H)
            physical.append(dict(original_SEM_x=x,original_v=v,original_z=z,
                canonical_S6_index=r['S6_index'],normalization_index=ni,
                full_original_S6_basis=originalS,full_original_Wx_basis=wx,
                all4_original_Wx_third_outputs=J,
                original_v_actual_full_contraction_rows=rows[v],original_z_actual_full_contraction_rows=rows[z],
                positive_v_rank6_minor=positive_minor(rows[v],6),positive_z_rank6_minor=positive_minor(rows[z],6),
                all128_original_I_covectors_by_v_value=I,all128_original_G_covectors_by_v_value=G,
                all64_original_H_covectors_killing_E=H))
    assert len(physical)==252
    keys={(r['original_SEM_x'],tuple(sorted([r['original_v'],r['original_z']]))) for r in physical}
    assert len(keys)==252
    expected=set()
    for n in normal:
        x=n['actual_semisimple_center'];wx=ann(rows[x])
        for v in range(1,256):
            z=x^v
            if not z or v>=z or ranks[v]!=6 or ranks[z]!=6:continue
            if rank(T[v][w] for w in wx)==3:expected.add((x,(v,z)))
    assert expected==keys
    symmetry=0
    for p in permutations(range(3)):
        for abc in product(UNITS,repeat=3):
            assert dot(T[abc[0]][abc[1]],abc[2])==dot(T[abc[p[0]]][abc[p[1]]],abc[p[2]])
            symmetry+=1
    assert symmetry==3072
    out=dict(schema_version=1,scope='Binary same-original I5/H10/G3 regular-regular J3 plane source-activity contradiction',
        mathematical_specification_sha256=SPEC,immutable_dependencies={},negative_mathematical_predecessors=[],
        actual_literal_trace_zero_matrix_basis=BM,actual_trace_Gram_rows=gram,
        all127_canonical_actual_S6_domains=allplanes,exact_plane_census=dict(census),
        all9_canonical_regular_regular_J3_contexts=selected,
        all28_full_input_inverse_covector_normalizations=normal,
        full_trace_transport_coefficients=nt,full_covector_pairings=nd,
        all252_original_physical_regular_pair_bindings=physical,
        all256_original_I5_G3_binary_activity_patterns=all_role_patterns(),
        original_slot_roles=dict(I=list(range(5)),H=list(range(5,15)),G=list(range(15,18))),
        all6_whole_family_role_permutations=[list(p) for p in permutations(range(3))],
        full_mode_symmetry_coefficients=symmetry,
        no_restriction_that_G_is_active_at_v=True,zero_G_restrictions_retained=True,
        same_original_full_factor_and_source_selected_other_roles_preserved=True,
        all9_regular_regular_J3_excluded=True,mixed_J3_excluded=False,
        whole_J3_excluded=False,J2_excluded=False,whole_H10_excluded=False,
        formal_pending=True,production_admitted=False,solver_calls=0,
        global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
    assert out==json.loads(json.dumps(out))
    return out


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--preflight',action='store_true');ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
    assert not(args.freeze and args.preflight)
    start=time.monotonic();data=compute()
    if args.freeze:
        assert not(HERE/'data.json').exists() and not(HERE/'verification.json').exists()
        (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    elif not args.preflight:assert data==json.loads((HERE/'data.json').read_text())
    result=dict(status='SAME_ORIGINAL_REGULAR_REGULAR_NINE_J3_SOURCE_ACTIVITY_PASS',
        source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=SPEC,
        data_sha256=sha(HERE/'data.json') if (HERE/'data.json').exists() else None,
        actual_S6_domains=127,canonical_regular_pairs=9,full_source_normalizations=28,
        original_physical_regular_pairs=252,canonical_positive_rank6_minors=18,
        physical_positive_rank6_minors=504,original_I5_G3_activity_patterns=256,
        whole_J3_or_J2_or_H10_excluded=False,formal_pending=True,production_admitted=False,
        global_rank_claim=None,seconds=time.monotonic()-start)
    if args.freeze:(HERE/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
