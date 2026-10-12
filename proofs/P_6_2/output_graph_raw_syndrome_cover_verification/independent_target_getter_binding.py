from pathlib import Path
import json, re, hashlib

root=Path(__file__).resolve().parents[3]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
audit_path=root/'results/P_6_2/output_graph_raw_syndrome_cover_verification/target_getter_scoped_verification.json'
audit=json.loads(audit_path.read_text())
assert audit['status']=='CHECKED'
original=root/'lean/P_6_2/output_graph_raw_syndrome_cover_verification/NormalizedTargets.lean'
assert sha(original)=='e084b44586c767afbb631ea22d78b7d4727c4a4b0c4014620f10fae71cf2876a'
text=original.read_text()
arrays={}
for match in re.finditer(r'^def (targetFrame\d\dBlock\d{4}) : Array Nat := #\[([0-9,]*)\]\s*$',text,re.M):
    arrays[match[1]]=[int(x) for x in match[2].split(',') if x]
assert len(arrays)==287
length_match=re.search(r'^def targetLengths : Array Nat := #\[([0-9,]+)\]$',text,re.M)
lengths=list(map(int,length_match[1].split(',')))
assert len(lengths)==14 and sum(lengths)==71524
source_commitments={}
for row in audit['checks']:
    name=Path(row['source']).stem
    if re.fullmatch(r'Agent4TargetScalarPart\d\d_\d{3}|Agent4TargetScalarFamily\d\d|Agent4FastTargets',name):
        assert row['exitcode']==0 and row['source_unchanged_during_check']
        assert row['source'] not in source_commitments
        source_commitments[row['source']]=row['source_sha256']
assert len(source_commitments)==163
meta=dict(baseline_source=str(original.relative_to(root)),proof='proofs/P_6_2/output_graph_raw_syndrome_cover_verification/normalized_target_getter_verification.md',
          old_blocks=287,original_entries=71524,scalar_chunks=2242,source_sha256=source_commitments,
          frames=[dict(family=f,length=n,original_block_count=(n+255)//256,scalar_chunk_count=(n+31)//32,part_count=((n+31)//32+15)//16) for f,n in enumerate(lengths)])

class Parser:
    def __init__(self,s,kind='scalar'):
        self.tokens=[];self.kind=kind
        for m in re.finditer(r'\s+|:=|#\[\]|[A-Za-z_][A-Za-z_0-9]*|[0-9]+|[()<%/]',s):
            self.tokens.append((m.start(),m.end(),m[0]))
        end=0;values=[]
        for start,stop,value in self.tokens:
            assert start==end,('Unexpected syntax',s[end:start]);end=stop
            if not value.isspace():values.append(value)
        assert end==len(s)
        self.t=values;self.i=0
    def take(self,x=None):
        a=self.t[self.i];self.i+=1
        if x is not None:assert a==x,(a,x)
        return a
    def arithmetic(self):
        if self.t[self.i]=='(':
            self.take('(');a=self.arithmetic();self.take(')')
        else:
            a=self.take();a=('num',int(a)) if a.isdecimal() else ('var',a)
        if self.i<len(self.t) and self.t[self.i] in ['/', '%']:
            op=self.take();n=self.take();assert n.isdecimal() and int(n)>0
            a=(op,a,int(n))
        return a
    def expression(self):
        t=self.t[self.i]
        if t=='(':
            self.take('(');a=self.expression();self.take(')');return a
        if t=='let':
            self.take();v=self.take();self.take(':=');a=self.arithmetic();b=self.expression()
            return ('let',v,a,b)
        if t=='if':
            self.take();a=self.arithmetic();self.take('<');n=self.take();assert n.isdecimal()
            self.take('then');yes=self.expression();self.take('else');no=self.expression()
            return ('if',a,int(n),yes,no)
        a=self.take()
        if a=='#[]':assert self.kind=='array';return ('empty',)
        if a.isdecimal():return ('num',int(a))
        if self.kind=='array':return ('array',a)
        arg=self.arithmetic();return ('call',a,arg)
    def parse(self):
        a=self.expression();assert self.i==len(self.t),(self.i,len(self.t));return a

def arithmetic(a,env):
    if a[0]=='num':return a[1]
    if a[0]=='var':return env[a[1]]
    if a[0]=='/':return arithmetic(a[1],env)//a[2]
    if a[0]=='%':return arithmetic(a[1],env)%a[2]
    raise AssertionError(a)
functions={}
def evaluate(a,env):
    tag=a[0]
    if tag=='num':return a[1]
    if tag=='empty':return []
    if tag=='array':return arrays[a[1]]
    if tag=='if':return evaluate(a[3] if arithmetic(a[1],env)<a[2] else a[4],env)
    if tag=='let':return evaluate(a[3],dict(env,**{a[1]:arithmetic(a[2],env)}))
    if tag=='call':
        params,body=functions[a[1]];assert len(params)==1
        return evaluate(body,{params[0]:arithmetic(a[2],env)})
    raise AssertionError(a)

sources={}
prefix='P_6_2.output_graph_raw_syndrome_cover_verification.'
definition_count=0
for source,commitment in meta['source_sha256'].items():
    p=root/source;assert sha(p)==commitment
    s=p.read_text();sources[source]=commitment
    matches=list(re.finditer(r'^def (\w+) \(([\w ]+) : Nat\) : Nat :=\n',s,re.M))
    assert matches,p
    for i,m in enumerate(matches):
        end=matches[i+1].start() if i+1<len(matches) else s.index('\nend ',m.end())
        body=Parser(s[m.end():end]).parse()
        assert m[1] not in functions
        functions[m[1]]=(m[2].split(),body);definition_count+=1
    stripped=s
    for i,m in reversed(list(enumerate(matches))):
        end=matches[i+1].start() if i+1<len(matches) else s.index('\nend ',m.end())
        stripped=stripped[:m.start()]+stripped[end:]
    for line in stripped.splitlines():
        assert not line.strip() or line.startswith(('import '+prefix,'set_option maxHeartbeats 0','set_option maxRecDepth 100000','namespace TanukiP62.RawSyndromeCover.TargetLookup','end TanukiP62.RawSyndromeCover.TargetLookup')),line
    for imp in re.findall(r'^import (\S+)$',s,re.M):
        assert imp.startswith(prefix)
        relative=Path(*imp.split('.')).with_suffix('.lean')
        assert (root/'lean'/relative).exists() or imp==prefix+'DataTypes'

checked_entries=checked_padding=checked_chunks=checked_parts=0
for frame in meta['frames']:
    f,n=frame['family'],frame['length'];ff=f'{f:02d}'
    assert lengths[f]==n
    old_count=(n+255)//256
    assert old_count==frame['original_block_count']
    baseline=[]
    for b in range(old_count):
        a=arrays[f'targetFrame{ff}Block{b:04d}']
        assert len(a)==min(256,n-256*b);baseline+=a
    assert len(baseline)==n
    # Verify the original all-natural block dispatch against each literal.
    pattern=rf'^def targetFrame{ff}Block \(b : Nat\) : Array Nat :=\n(.*?)(?=\ndef |\nend )'
    m=re.search(pattern,text,re.M|re.S);assert m
    ast=Parser(m[1],kind='array').parse()
    assert ast[0]=='if' and ast[1]==('var','b') and ast[2]==old_count and ast[4]==('empty',)
    for b in range(old_count):assert evaluate(ast,{'b':b})==arrays[f'targetFrame{ff}Block{b:04d}']
    chunks=(n+31)//32;parts=(chunks+15)//16
    assert chunks==frame['scalar_chunk_count'] and parts==frame['part_count']
    for c in range(chunks):
        name=f'targetChunk{ff}_{c:04d}';params,a=functions[name]
        size=min(32,n-32*c)
        assert params==['i'] and a[0]=='if' and a[1]==('var','i') and a[2]==size and a[4]==('num',0)
        for i in range(32):
            expected=baseline[32*c+i] if 32*c+i<n else 0
            assert evaluate(a,{'i':i})==expected
        checked_chunks+=1
    for part in range(parts):
        name=f'targetPart{ff}_{part:03d}';params,a=functions[name]
        count=min(16,chunks-16*part)
        assert params==['i'] and a[:3]==('let','c',('/',('var','i'),32))
        gate=a[3];assert gate[0]=='if' and gate[1]==('var','c') and gate[2]==count and gate[4]==('num',0)
        for i in range(512):
            address=512*part+i;expected=baseline[address] if address<n else 0
            assert evaluate(a,{'i':i})==expected
        checked_parts+=1
    name=f'fastFamily{ff}';params,a=functions[name]
    assert params==['i'] and a[:3]==('let','p',('/',('var','i'),512))
    gate=a[3];assert gate[0]=='if' and gate[1]==('var','p') and gate[2]==parts and gate[4]==('num',0)
    for i in range(512*parts):
        expected=baseline[i] if i<n else 0
        assert evaluate(a,{'i':i})==expected
        checked_entries+=i<n;checked_padding+=i>=n
    assert evaluate(a,{'i':512*parts})==0
params,a=functions['fastTarget']
assert params==['f','i'] and a[0]=='if' and a[1]==('var','f') and a[2]==14 and a[4]==('num',0)
for f in range(14):
    env={'f':f,'i':0};node=a
    while node[0]=='if':node=node[3] if arithmetic(node[1],env)<node[2] else node[4]
    assert node==('call',f'fastFamily{f:02d}',('var','i'))
# The frozen original global interface must preserve family and natural index.
global_match=re.search(r'def targetBlock \(family b : Nat\) : Array Nat :=\n(.*?)\ndef getNormalizedTarget',text,re.S)
expected='  match family with\n'+''.join(f'  | {f} => targetFrame{f:02d}Block b\n' for f in range(14))+'  | _ => #[]\n'
assert global_match[1].strip()==expected.strip()
assert re.search(r'def getNormalizedTarget \(family i : Nat\) : Nat :=\n  \(targetBlock family \(i / 256\)\)\.getD \(i % 256\) 0',text)
assert checked_entries==meta['original_entries']==71524 and checked_chunks==meta['scalar_chunks']==2242
assert checked_parts==148 and len(sources)==163 and definition_count==2405
review=dict(status='INDEPENDENT_ALL_NAT_LITERAL_LOOKUP_BINDING_PASSED',scope='Restricted syntax parsing and native exact getter correspondence; no new kernel compilation or rank conclusion.',baseline_source=meta['baseline_source'],baseline_source_sha256=sha(original),scoped_kernel_audit=str(audit_path.relative_to(root)),scoped_kernel_audit_sha256=sha(audit_path),proof=meta['proof'],proof_sha256=sha(root/meta['proof']),reviewer=str(Path(__file__).relative_to(root)),reviewer_sha256=sha(Path(__file__)),source_sha256=sources,scalar_entries_checked=checked_entries,padding_indices_checked=checked_padding,original_blocks=287,scalar_chunks=checked_chunks,parts=checked_parts,source_count=len(sources),function_count=definition_count,all_natural_defaults_verified=True,project_imports_complete=True,new_kernel_compilations=0,released_rank_conclusion=False)
import argparse
parser=argparse.ArgumentParser(description='Independently check every public normalized-target scalar literal and its all-natural dispatch.')
parser.add_argument('--output',type=Path)
args=parser.parse_args()
if args.output:
    assert not args.output.exists(), 'Refusing to overwrite an existing verification record'
    args.output.write_text(json.dumps(review,indent=2)+'\n')
print(json.dumps({k:review[k] for k in ['status','scalar_entries_checked','padding_indices_checked','source_count','function_count','all_natural_defaults_verified']}))
