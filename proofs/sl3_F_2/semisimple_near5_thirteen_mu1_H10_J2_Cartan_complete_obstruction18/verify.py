"""Completed exact-child Cartan composition; only literal positive arithmetic.
No child negative producer, compiler, solver or exploratory output is executed.
"""
from pathlib import Path
from itertools import combinations, product, permutations
from collections import Counter
import argparse, hashlib, json, time
import dependency_graph
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
X=64
WB=[1,4,64,128]
UNITS=[1<<i for i in range(8)]
ANNX=[1,2,4,8,16,32,128]
CHILDREN=['semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18', 'semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18', 'semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18']
PARENT_SHA256=['1699ff3e64874debac40fb9cd72a11b1fd5b8c50c9ef865c2cc273dff4acc150', '696de2a62dac6eb358df2403e9b05c1314d4982ac2bb5f1e6c232e2b9993aa32', '0faf20942eeb238db5666b3993da78782a1d8b67010ebadc9ee4a59b959a7bcf']
PINS={
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_complete_obstruction18/README.md": "93213c21148c808cdcbd24c2df4d6c51a5610ce5e03b1ab547d578d32f7bc2a5",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_complete_obstruction18/SECOND_MATHEMATICAL_REVIEW.md": "6166117d5cb950fe26a50413cae8dce758c7907a895fc0eb0e07cf13aa016af9",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_complete_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md": "2f4b5786043d1152ee74b760bf46d7d47aae8b1e60e35abaa5e46662cfaa46d2",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/README.md": "4eb121b98e9b2afe00dc8257625db829d1b944e0df4ac1f0db6759fdb0cf369f",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/verify.py": "799a367631ebd804f4edda87a254839ec8eb2df33f6549f960877bfa6969369b",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/data.json": "0bbd56accf5ce485472ad2933478fc7d1442c04387a1db6fa26371e6db2a5bcb",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/verification.json": "7cd321e8fab4267d4e663e0aa89d683caffbd373a82a9dfcaf95a82ad16fbae5",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/dependency_graph.py": "24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md": "7ff471c1edd026a27a3e82d62b5c4d6c15dcfac9b02d6deb707ba447dcaf2e4b",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/PRE_FREEZE_SOURCE_REVIEW.json": "21a54b7a143eee3dc3c0b170e4fd17bdc887468c93afd2e0cdfd13986959ccd2",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/independent_audit.py": "48f9a503cf452c244d00afe2d0900b05bd690b9ace21d82628003f504687c17e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/independent_geometry.py": "58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/independent_provenance.py": "c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/independent_verification.json": "16e56108dead0ef7aa6562c272600357558ab0f4b3ed7801f41a56198a3afa91",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/INDEPENDENT_REVIEW.md": "177876ef3b9ebe4cfa2b9297591d5e2074726ffd128a6cb116c3bf287bd30589",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/parent_audit.json": "1699ff3e64874debac40fb9cd72a11b1fd5b8c50c9ef865c2cc273dff4acc150",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/ROOT_REPLAY.md": "96394f8e08f6977ea88e38045d63dade5db8005d47f369833f0c401b513834c6",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/ordinary_replay.json": "2591846947fb7ab903fdac16fce95b8f8253462ccd0e95aa260c99a6d23b71d1",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_two_G_obstruction18/ORDINARY_REPLAY.md": "e89eb58c4c13e0880c08c01d0ded7a23092d320c777c4c34711e130500469146",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/README.md": "be09c9e964880d92ec27b65a023fe96c8d2f3a200a5dacfbec28463bd009a3f8",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/verify.py": "51427539e77ea80f9e6e98f9700c22f1db0f9c2a355ea1b661e29b2dbcc1c891",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/data.json": "ff4f2d651331b7466ceebe5d8c60fb0828cd6e6d4cab70f225bc49e6f6a3440e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/verification.json": "539dd9eba6957c2c67d6dd334ac7b38d1867de08808f66e3b0040e94370e8df4",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/dependency_graph.py": "24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md": "cb06a95541128b4d602f74b93baddbd99869b8a30cab0f9320ecfe2e5d9bc737",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/SECOND_MATHEMATICAL_REVIEW.md": "313568ec372c53d06808fa0df73644d509c976b8b283b2aea7b4af3fd0940d5b",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/SECOND_SOURCE_MATHEMATICAL_REVIEW.md": "74a3f355b8608d36582581c5b080639b440de4acecff476e4e981603654d1795",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/PRE_FREEZE_SOURCE_REVIEW.json": "58c334be2ed42a50a1858bcc01ec6912735164f4077cbc558ff04883a60a59c4",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/independent_audit.py": "6a3ba16d2d1e81d134deb14c077eb0db1c70c81642eecaedd6fea5c9bf21639e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/independent_geometry.py": "58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/independent_provenance.py": "c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/independent_source_frames.py": "e12063ad0d38484f16a80bb30d8bc0f5181850cf68cc24275c18c142de05517e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/independent_verification.json": "6aceb155fedde8f650db964e55de35839b4cf608ef766eacbd73a21116f9cd60",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/INDEPENDENT_REVIEW.md": "832d6562ce62baa7b53dc68188ae5d70e79b15533f63eb01d096c26262e9cc5b",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/parent_audit.json": "696de2a62dac6eb358df2403e9b05c1314d4982ac2bb5f1e6c232e2b9993aa32",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/ROOT_REPLAY.md": "55ed55e3c081645ef5d572466b1131572317be1845e4ef6275f8c0e716967e9a",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/ordinary_replay.json": "d7e2d0d71b1959e3489836aa7cf03ba713eff7e51dc2b40a25e77ce85f1fca0c",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_source5_obstruction18/ORDINARY_REPLAY.md": "ca09b30b32752b2cf51e266bb029151cfd50feca14cf8bf8b93e186ae763e9a1",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/README.md": "a732def4051bca600ce75c87e49d546566add91b1a8fa4ff2d185da98566b30e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/verify.py": "bfe00af03448a4112c4ed6042ae66dc5a2a751d9e63245ca6927f94c744ca1a2",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/data.json": "fde2979f660f00cab6d624fa8c0070a71c28a89d9e817dd1474edafc968c7249",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/verification.json": "6956d3baabff0895bdd10d16892faba4588335e5b4ab747e72b61c8da8c64030",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/INDEPENDENT_MATHEMATICAL_REVIEW.md": "74631a96f6560e44799fedda83d56945260dfcba7b4a7752b282850132e2963d",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/dependency_graph.py": "24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/independent_geometry.py": "58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/independent_provenance.py": "c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/PRE_FREEZE_SOURCE_REVIEW.json": "8311a4d5b479f03cca96fae904a93e0a5e7ea51be5842b1f6f6985491375232f",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/ORDINARY_REPLAY.md": "b8f2df9d80ccba5212990120f9a17919946710d1bf0a1c8ab69c38004a1c27c0",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/independent_audit.py": "1f796c7617803481bd102e1e3b393c88401419a212a011c615dcf3f351356ec5",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/independent_verification.json": "6f0508c6687361139b8f4a3f1b88325b5a6a90c5d69c2d3a207104b12856fe83",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/INDEPENDENT_REVIEW.md": "60a8663d0be14b42c5766318f8c9aab3ac64a9d06fbafb7f2534f8d2c7ffe01f",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/parent_audit.json": "0faf20942eeb238db5666b3993da78782a1d8b67010ebadc9ee4a59b959a7bcf",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/ROOT_REPLAY.md": "1eaaab66ac195da9b1a9e84fc5f722ee57e68846a472d7579d5577359aa4a7bc",
    "results/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_tight4_cross_obstruction18/ordinary_replay.json": "78e34b0a8e3c8b0a437296459812318c5b145846a6ec875562a8dc7cee56f861",
    "proofs/sl3_F_2/semisimple_near5_thirteen_mu1_H10_J2_Cartan_complete_obstruction18/dependency_graph.py": "24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79"
}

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


def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())

def completed_children():
    result=[]
    for ci,(n,expected_parent) in enumerate(zip(CHILDREN,PARENT_SHA256)):
        h=ROOT/'proofs/sl3_F_2'/n; o=ROOT/'results/sl3_F_2'/n
        assert sha(o/'parent_audit.json')==expected_parent
        a=read(o/'parent_audit.json');d=read(h/'data.json')
        v=read(h/'verification.json');p=read(h/'independent_verification.json')
        ordinary=read(o/'ordinary_replay.json')
        assert a['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        assert a['historical_frozen_bytes_and_receipts_preserved']
        assert a['full_primary_specification_source_helpers_and_peer_read'] and a['full_mathematical_original_factor_scope_review_pass']
        assert len(a['runs'])==2 and all(r['complete_semantic_receipt_match'] for r in a['runs'])
        assert a['formal_pending'] and not a['production_admitted'] and a['global_rank_claim'] is None
        assert a['extension_field_rank_claim'] is None and a['certified_interval']==[18,19]
        assert all(PINS[str((h/f).relative_to(ROOT))]==hh for f,hh in a['frozen_pins'].items())
        assert v['source_sha256']==d['source_sha256']==sha(h/'verify.py')
        assert v['proof_sha256']==d['proof_sha256']==sha(h/'README.md') and v['data_sha256']==sha(h/'data.json')
        assert ordinary['all_frozen_bytes_preserved']
        assert all(sha(h/f)==hh for f,hh in ordinary['frozen_sha256'].items())
        assert p['audit_source_sha256']==sha(h/'independent_audit.py')
        assert p[['all_frozen_subject_bytes_preserved','all_frozen_subject_bytes_preserved','all_subject_frozen_bytes_preserved'][ci]]
        assert v['exact_counts']==d['exact_counts']==ordinary['exact_counts']
        assert d['field']=='F2'
        result.append((d,a))
    assert result[0][0]['complete_Cartan_J2_two_active_G_original_factor_exclusion']
    assert result[0][1]['complete_Cartan_J2_two_active_G_excluded']
    assert result[1][0]['complete_Cartan_J2_three_G_source5_six_original_factor_exclusion']
    assert result[1][1]['complete_Cartan_J2_three_G_source5_six_excluded']
    assert result[2][0]['complete_Cartan_J2_three_G_tight4_seven_original_factor_exclusion']
    assert result[2][1]['complete_Cartan_J2_three_G_tight4_seven_excluded']
    return result


def compute():
    for path,h in PINS.items(): assert sha(ROOT/path)==h,path
    children=completed_children()
    graph=dependency_graph.compute(PINS)
    assert not graph['errors'] and graph['all_transitive_shortcuts_redundant']
    T=actual(); bm=[2,4,8,32,64,128,17,272];mats=[lin(bm,a) for a in range(256)]
    sem={a for a in range(1,256) if mul(mats[a],mats[a])==mats[a]}
    assert len(sem)==28 and ann(T[X][a] for a in UNITS)==span(WB)
    planes=[];roles={};census=Counter()
    for S in subspaces(ANNX,6):
        E=ann(S);assert len(E)==4 and X in E
        y=min(E-{0,X});z=X^y;outputs=[T[y][w] for w in WB];j=rank(outputs)
        cartan=all(a in sem for a in E-{0}) and not T[X][y]
        census[j]+=1
        planes.append(dict(full_original_AH_span_basis=S,full_actual_E2_points=sorted(E),actual_small_output_rows=outputs,actual_small_rank=j,Cartan=cartan))
        if cartan:
            assert j==2 and rank(T[y][a] for a in UNITS)==rank(T[z][a] for a in UNITS)==4
            for yy in E-{0,X}:
                roles[yy]=X^yy
    assert len(planes)==127 and census=={2:13,3:36,4:78} and len(roles)==6
    roles=sorted(roles.items());bindings=[]
    keys=['all6_actual_Cartan_tight_y_new_source_z_roles','all6_actual_ordered_Cartan_source5_roles','all6_actual_ordered_tight_Cartan_roles']
    ykeys=['actual_tight_y','source_weight5_y','actual_tight_y']
    zkeys=['actual_new_source_z','source_weight6_z','actual_source_seven_z']
    for child,(d,a),key,yk,zk in zip(CHILDREN,children,keys,ykeys,zkeys):
        rows=d[key];lookup={r[yk]:r for r in rows}
        assert sorted((r[yk],r[zk]) for r in rows)==roles
        for y,z in roles:
            r=lookup[y];Ny=span(T[y][v] for v in UNITS);Nz=span(T[z][v] for v in UNITS)
            Q=span(T[y][w] for w in WB)
            assert Q==Ny&Nz==span(r['full_Q_basis']) and len(Q)==4
            assert span(r['full_Ny_basis'])==Ny and span(r['full_Nz_basis'])==Nz
            assert all(not dot(c,v) for c in Q for v in [X,y,z])
            bindings.append(dict(child=child,source=X,child_y=y,child_z=z,full_original_Q=sorted(Q),full_AH_rank=6,restricted_BH_rank=4,source_selected_other=['A','B','C'],original_I=list(range(5)),original_H=list(range(5,15)),original_G=[15,16,17]))
    words=[];routes=Counter();rejects=Counter()
    for y,z in roles:
        for iw,gw in product(range(32),range(8)):
            g=gw.bit_count();iy=iw.bit_count();ay=iy+g;az=5-iy+g
            assert ay+az==5+2*g
            choice=None;child_y=None;ci=None
            if g<2: reason='ACTUAL_Q_RANK2_EXCEEDS_ACTIVE_G_COUNT'
            elif min(ay,az)<4: reason='ACTUAL_SOURCE_MATRIX_RANK4_FLOOR'
            else:
                reason='COMPLETED_EXACT_CHILD'
                if g==2:
                    assert sorted([ay,az])==[4,5];choice=0;child_y=y if ay==4 else z
                else:
                    assert g==3 and sorted([ay,az]) in [[4,7],[5,6]]
                    choice=1 if sorted([ay,az])==[5,6] else 2
                    target=5 if choice==1 else 4;child_y=y if ay==target else z
                ci=iw if child_y==y else iw^31
                assert ci.bit_count()==[2,2,1][choice]
                assert gw.bit_count()==[2,3,3][choice]
                routes[CHILDREN[choice]]+=1
            if choice is None:rejects[reason]+=1
            words.append(dict(actual_y=y,actual_z=z,original_I_y_word=iw,original_I_z_word=iw^31,same_original_G_y_and_z_word=gw,source_activity_y=ay,source_activity_z=az,classification=reason,completed_child=None if choice is None else CHILDREN[choice],child_y=child_y,child_z=None if child_y is None else X^child_y,original_I_child_y_word=ci,original_G_slot_word=gw))
    assert len(words)==1536 and sorted(routes.values())==[60,120,360]
    assert sum(rejects.values())==996 and sum(routes.values())==540
    transforms,tc,dc=full_transports(T)
    incidences=set();pairs=set();transport=[]
    for r in transforms:
        x=r['actual_semisimple_center'];inv=r['full_inverse_input_images'];forward=r['full_input_images'];dual=r['full_original_covector_images']
        target=[]
        for y,z in roles:
            yy,zz=lin(inv,y),lin(inv,z)
            assert lin(inv,X)==x and yy^zz==x and {x,yy,zz}<=sem and not T[x][yy]
            E=span([x,yy]);S=ann(E)
            assert len(S)==64 and {lin(dual,c) for c in S}==ann([X,y])
            q=span(T[y][w] for w in WB)
            actual_q=span(T[yy][w] for w in ann(T[x][a] for a in UNITS))
            assert {lin(dual,c) for c in actual_q}==q
            assert lin(forward,yy)==y and lin(forward,zz)==z
            pairs.add((x,yy));incidences.add((x,tuple(sorted(E))))
            target.append(dict(canonical_y=y,canonical_z=z,actual_y=yy,actual_z=zz,full_actual_AH_span_basis=list(reduced(S)),full_actual_Q_basis=list(reduced(actual_q)),full_original_I_H_G_roles_unchanged=True))
        transport.append(dict(**r,all6_actual_Cartan_role_bindings=target))
    expected={(x,y) for x,y in product(sem,repeat=2) if x!=y and not T[x][y] and x^y in sem}
    assert pairs==expected and len(pairs)==168 and len(incidences)==84
    return dict(scope='Complete precise binary mu1 I5/H10/G3 Cartan J2 at full AH6/restricted BH4; other J2 and whole H10 separate',field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(HERE/'README.md'),immutable_dependencies=PINS,declared_dependency_graph=graph,literal_matrix_basis=bm,all512_actual_trace_coefficients=[[T[a][b] for b in UNITS] for a in UNITS],all127_actual_first_kernel_domains=planes,all6_ordered_Cartan_roles=[list(t) for t in roles],all18_exact_completed_child_role_bindings=bindings,all1536_full_original_I_G_word_controls=words,route_counts=dict(routes),rejection_counts=dict(rejects),all28_physical_source_transports=transport,exact_counts=dict(actual_planes=127,J2=13,J3=36,J4=78,Cartan_planes=3,ordered_Cartan_roles=6,labeled_I_G_words_per_role=256,all_labeled_controls=1536,exact_child_routes=540,rank_floor_or_Q_rank_rejections=996,physical_semisimple_sources=28,physical_source_Cartan_incidences=84,physical_ordered_roles=168,actual_tensor_transport_coefficients=tc,full_covector_pairings=dc,declared_JSON_nodes=graph['data_nodes'],declared_edges=graph['all_edges'],declared_pins=graph['unique_file_pins']),complete_precise_Cartan_J2_original_factor_exclusion=True,full_original_AH_rank=6,restricted_original_BH_rank=4,all_original_full_lifts_zero_and_repeated_columns_retained=True,completed_negative_children=CHILDREN,completed_parent_sha256=PARENT_SHA256,no_child_negative_producer_imported_or_executed=True,actual_GL4_tensor_symmetry_claim=False,whole_J2_excluded=False,whole_H10_excluded=False,actual_Lean_assembly_complete=False,production_admitted=False,global_rank_claim=None,extension_field_claim=None)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--write',action='store_true');ap.add_argument('--preflight',action='store_true');args=ap.parse_args();tick=time.monotonic()
    payload=compute()
    if args.preflight:
        print(json.dumps(dict(status='CARTAN_COMPLETE_COMPOSITION_PREFLIGHT_PASS',exact_counts=payload['exact_counts'],seconds=time.monotonic()-tick),indent=2));return
    if args.write:(HERE/'data.json').write_text(json.dumps(payload,indent=2)+'\n')
    assert payload==read(HERE/'data.json')
    result=dict(status='COMPLETE_PRECISE_CARTAN_J2_ORIGINAL_FACTOR_COMPOSITION_PASS',source_sha256=sha(Path(__file__)),data_sha256=sha(HERE/'data.json'),proof_sha256=sha(HERE/'README.md'),exact_counts=payload['exact_counts'],complete_precise_Cartan_J2_exclusion=True,whole_J2_or_H10_claim=False,global_rank_claim=None,seconds=time.monotonic()-tick)
    (HERE/'verification.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))

if __name__=='__main__':main()
