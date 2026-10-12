#!/usr/bin/env python3
"""Independently reconstruct all public flat masks/descriptors and the pilot."""
import hashlib
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
LEAN = ROOT / 'lean/P_6_2/output_graph_branch_cover_verification'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def definitions(path):
    text = path.read_text()
    matches = list(re.finditer(r'^def (\w+)\b',text,re.M))
    result = {}
    for i,m in enumerate(matches):
        end = matches[i+1].start() if i+1<len(matches) else text.index('\nend ',m.end())
        declaration = text[m.start():end].split('\ntheorem ',1)[0]
        result[m.group(1)] = declaration.split(':=',1)[1].strip()
    return result


def array(text):
    text = text.replace('#[','[')
    assert re.fullmatch(r'[\[\],\d\s]+',text)
    return json.loads(text)


def tuples(text,width):
    pat = r'\(' + ','.join([r'(\d+)']*width) + r'\)'
    result = [tuple(map(int,x)) for x in re.findall(pat,text)]
    assert not re.sub(pat,'',text).replace('#[','').replace(']','').replace(',','').strip()
    return result


def descriptors(text):
    pat = r'⟨(\d+),(\d+),(\d+),#\[([\d,()]*)\],#\[([\d,]*)\]⟩'
    result = [(int(a),int(b),int(c),tuples(q,2),[int(v) for v in k.split(',') if v])
              for a,b,c,q,k in re.findall(pat,text)]
    assert not re.sub(pat,'',text).replace('#[','').replace(']','').replace(',','').strip()
    return result


def nodes(text):
    pat = r'⟨(\d+),(\d+),#\[([\d,]*)\],#\[([\d,()]*)\]⟩'
    result = [(int(d),int(p),[int(v) for v in q.split(',') if v],tuples(k,2))
              for d,p,q,k in re.findall(pat,text)]
    assert not re.sub(pat,'',text).replace('#[','').replace(']','').replace(',','').strip()
    return result


def main():
    minor_path = HERE.parent/'complete_prefix_conditional_output_support/certificate.json'
    group_path = HERE.parent/'output_graph_six_symmetry_normalization/certificate.json'
    class_path = HERE.parent/'prefix_refined_output_code_obstruction/classification.json'
    tree_path = class_path.parent/'embedding_trees.txt'
    color_path = HERE/'color_witnesses.bin'
    assert sha(minor_path)=='531710b1614b88fd49826fc062cf9f1f70186950d1c12bd37499eb78ae9b6f67'
    assert sha(group_path)=='19172696b1c71e60f0dea9b54bbe6c9b2e38c03a114961ca9f54b67d555bb329'
    assert sha(class_path)=='47cb3defc92c56dc5d4b37b2dc8a3f49b0119d028d865b370776c8aa0d26250a'
    assert sha(tree_path)=='f608c1ade15355f23c00a077101e2b02deab31070a1bd258dd67c914a16a0456'
    assert sha(color_path)=='810d886ad9ef5f20e789e522b081b79bec61f7a625464acc8316944eb8fadff0'
    lower = [0]*2048
    seen = set()
    for row in json.loads(minor_path.read_text())['adjusted_covectors']:
        v = row['coordinate_word']*8+row['prefix_evaluation_word']
        assert 8<=v<2048 and v not in seen
        seen.add(v);lower[v]=row['lower']
    assert seen==set(range(8,2048))
    group = json.loads(group_path.read_text())['packed_basis_columns']
    assert len(group)==6 and all(len(g)==11 for g in group)
    common_path=LEAN/'CommonMaskData.lean'
    common=definitions(common_path)
    colors=array(common['colorMasks']);translated=array(common['colorTranslations'])
    normal=array(common['singleNormalizationMasks']);norms=array(common['normalizationMasks'])
    fixes=array(common['fixedMasks'])
    assert list(map(len,[colors,translated,normal,norms,fixes]))==[7,12288,6,64,2048]
    for b in range(7):
        assert colors[b]==sum(1<<v for v in range(2048) if lower[v]<=b)
    for b in range(6):
        allowed=[v for v in range(2048) if lower[v]<=b]
        for u in range(2048):
            assert translated[b*2048+u]==sum(1<<(v^u) for v in allowed)
    actual_fix=[0]*2048;actual_normal=[]
    for g,columns in enumerate(group):
        images=[0]
        for column in columns:images+=[v^column for v in images]
        assert len(images)==2048 and sorted(images)==list(range(2048))
        mask=0
        for v,image in enumerate(images):
            if v==image:actual_fix[v]|=1<<g
            if v<=image:mask|=1<<v
        actual_normal.append(mask)
    assert fixes==actual_fix and normal==actual_normal
    full=(1<<2048)-1
    for s in range(64):
        mask=full
        for g in range(6):
            if s>>g&1:mask&=normal[g]
        assert norms[s]==mask

    pool_path=LEAN/'SpanPoolData.lean';pool=definitions(pool_path)
    spans=array(pool['projectedSpanPool']);fibers=array(pool['dependencyMaskPool'])
    transitions=tuples(pool['spanTransitions'],3)
    assert len(spans)==len(fibers)==3406 and len(transitions)==19956
    point_sets=[]
    for span,fiber in zip(spans,fibers,strict=True):
        assert 0<span<1<<256 and span&1
        points=[q for q in range(256) if span>>q&1]
        point_sets.append(points)
        assert fiber==sum(255<<(8*q) for q in points)
        actual={0}
        for q in points:
            if q not in actual:actual|={p^q for p in actual}
        assert actual==set(points)
    assert spans[0]==1 and fibers[0]==255
    for p,u,c in transitions:
        assert p<3406 and u<256 and c<3406
        assert spans[c]==spans[p]|sum(1<<(q^u) for q in point_sets[p])

    desc_path=LEAN/'BranchDescriptorData.lean'
    desc=descriptors(definitions(desc_path)['branchDescriptorArray'])
    assert len(desc)==122816
    assert sum(len(d[3]) for d in desc)==366226
    assert sum(len(d[4]) for d in desc)==87481
    for span,stab,bd,queries,kids in desc:
        assert span<3406 and stab<64 and bd<14
        assert queries==sorted(queries) and kids==sorted(set(kids))
        assert all(8<=v<2048 for v in kids)
        mask=colors[min(bd,6)] & ~fibers[span] & norms[stab]
        for u,b in queries:
            assert u<2048 and b<14
            if b<6:mask&=translated[b*2048+u]
        child=sum(1<<v for v in kids)
        assert mask&child==mask

    raw_path=LEAN/'Case0000Data.lean';raw=definitions(raw_path)
    cached_path=LEAN/'Case0000CachedData.lean';cached=definitions(cached_path)
    pilot_path=LEAN/'Case0000DescriptorData.lean';pilot=definitions(pilot_path)
    old=nodes(raw['case0000Nodes']);new=nodes(pilot['case0000DescriptorNodes'])
    ps=array(cached['case0000SpanIndices']);st=array(cached['case0000StabMasks'])
    tr=array(cached['case0000TransitionRefs']);refs=array(pilot['case0000DescriptorRefs'])
    qs=array(pilot['case0000OrderedTests'])
    weights=array(raw['case0000Weights']);points=array(raw['case0000OriginalPoints'])
    rows=array(raw['case0000ProfileRows'])
    assert all(len(a)==175 for a in [old,new,ps,st,tr,refs,qs])
    assert len(weights)==len(points)==256 and len(rows)==13
    assert int(raw['case0000Root'])==174
    code=json.loads(class_path.read_text())['representative_codes'][0]
    assert (rows,points,weights)==(code['profile_rows'],code['original_points'],code['ordered_weights'])
    assert sorted(points)==list(range(256))
    basis=[points[1<<i] for i in range(8)]
    actual_points=[0]
    for p in basis:actual_points+=[q^p for q in actual_points]
    assert actual_points==points
    assert weights==[sum((row&q).bit_count()%2 for row in rows) for q in points]
    selected=[]
    with tree_path.open() as tree:
        assert tree.readline().strip()=='TanukiPrefixRefinedGraphTrees1'
        assert int(tree.readline())==2431
        assert tree.readline().split()==['CASE','0',str(code['case_key']),'175','174']
        for tag,values in [('ROWS',rows),('ORIGINAL_POINTS',points),('WEIGHTS',weights)]:
            parts=tree.readline().split();assert parts[0]==tag and list(map(int,parts[1:]))==values
        literal=[]
        for i in range(175):
            parts=tree.readline().split();assert parts[0]=='N'
            d,p,n=map(int,parts[1:4]);edges=list(map(int,parts[4:]));assert len(edges)==n
            literal.append((d,p,[(e&2047,e>>11) for e in edges]))
    data=color_path.read_bytes();head=b'TanukiBranchColorWitnesses1\n';assert data.startswith(head)
    off=len(head)
    def read(n):
        nonlocal off
        assert off+n<=len(data);v=int.from_bytes(data[off:off+n],'little');off+=n;return v
    assert(read(4),read(4),read(8))==(2431,0,175)
    for i in range(175):selected.append([read(1) for _ in range(read(1))])
    for i,(o,n) in enumerate(zip(old,new,strict=True)):
        d,p,tests,kids=o;nd,np,nt,nk=n
        assert (d,p,kids)==literal[i] and tests==selected[i]
        assert (nd,np,nk)==(d,p,kids) and nt==qs[i] and sorted(nt)==tests
        assert 0<=d<8 and p<1<<(11*d)
        images=[(p>>(11*j))&2047 for j in range(d)]
        h={0};stab=63
        for v in images:h|={q^(v>>3) for q in h};stab&=fixes[v]
        assert spans[ps[i]]==sum(1<<q for q in h) and st[i]==stab
        descriptor=desc[refs[i]]
        actual=[]
        for q in tests:
            u=0
            for j,v in enumerate(images):
                if q>>j&1:u^=v
            actual.append((u,weights[(1<<d)+q],q))
        actual.sort()
        assert descriptor==(ps[i],st[i],weights[1<<d],[(u,b) for u,b,q in actual],[v for v,c in kids])
        assert nt==[q for u,b,q in actual]
        assert len(tr[i])==len(kids)
        for (v,c),ref in zip(kids,tr[i],strict=True):
            assert c<i and old[c][0]==d+1 and old[c][1]==p|(v<<(11*d))
            assert transitions[ref]==(ps[i],v>>3,ps[c]) and st[c]==st[i]&fixes[v]
    assert (old[174][0],old[174][1],ps[174],st[174])==(0,0,0,63)
    type_paths=[LEAN/'RawDataTypes.lean',LEAN/'DescriptorDataTypes.lean']
    assert re.findall(r'^  (\w+) : ([^\n]+)',type_paths[0].read_text(),re.M)==[
        ('depth','Nat'),('packedPrefix','Nat'),('selectedTests','Array Nat'),('children','Array (Nat × Nat)')]
    assert re.findall(r'^  (\w+) : ([^\n]+)',type_paths[1].read_text(),re.M)==[
        ('spanIndex','Nat'),('stabilizerMask','Nat'),('basisBound','Nat'),('queries','Array (Nat × Nat)'),('childCandidates','Array Nat')]
    paths=[Path(__file__),common_path,pool_path,desc_path,raw_path,cached_path,pilot_path,
           *type_paths,minor_path,group_path,class_path,tree_path,color_path,
           HERE/'cached_masks.md',HERE/'descriptor_authentication.md']
    result=dict(status='INDEPENDENT_ALL_PUBLIC_FLAT_MASKS_DESCRIPTORS_AND_PILOT_BINDINGS_PASSED',
        artifact_sha256={str(p.relative_to(ROOT)):sha(p) for p in paths},
        base_color_masks=7,actual_xor_translated_color_masks=12288,
        individual_normalization_masks=6,stabilizer_normalization_masks=64,full_packed_fix_masks=2048,
        projected_span_pool_entries=3406,exact_eight_fiber_masks=3406,exact_span_transitions=19956,
        global_descriptors=122816,descriptor_color_queries=366226,descriptor_child_candidates=87481,
        every_descriptor_survivor_subset_checked=True,pilot_actual_nodes=175,pilot_actual_weights_and_points=256,
        pilot_rows=13,pilot_original_test_sets_and_reordered_actual_queries_checked=True,
        pilot_exact_prefix_spans_stabilizers_and_child_recursions_checked=True,
        literal_content_kernel_acceptance_claimed=False,new_compilations_performed_by_binding=False,
        released_ordinary_rank_conclusion=False,
        scope='Independent native reconstruction of every final public flat mathematical mask, pool, transition and descriptor, with exact bindings for the 175-node pilot. Generic soundness, concrete kernel acceptance for all cases and full rank assembly remain separate.')
    out=HERE/'agent4_flat_mask_data_binding.json';encoded=json.dumps(result,indent=2)+'\n'
    if out.exists():assert out.read_text()==encoded,'Refusing to change an existing binding.'
    else:out.write_text(encoded)
    print(json.dumps({k:v for k,v in result.items() if k!='artifact_sha256'},indent=2))


if __name__=='__main__':
    main()
