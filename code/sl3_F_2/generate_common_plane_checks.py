"""Export141 common-radical records and kernel-only finite Lean check blocks."""
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
SOURCE=ROOT/'proofs/sl3_F_2/centralizer_tight_clusters18/lean_witnesses.json'
d=json.loads(SOURCE.read_text());rows=d['rows'];assert len(rows)==141
pencil=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json'
assert hashlib.sha256(pencil.read_bytes()).hexdigest()==d['all_pencil_source_sha256']
out=ROOT/'lean/sl3_F_2/centralizer_tight_clusters18'
s='import sl3_F_2.centralizer_tight_clusters18.Records\nnamespace Sl3Rank.Sl3.CommonPlanes\nset_option maxRecDepth 100000\nset_option maxHeartbeats 8000000\n'
for i in range(9):
    s+=f'def commonChunk{i:02} : List Rec := [\n'
    for a in rows[i*16:(i+1)*16]:
        x,y,z=a['plane'];points=str(a['rank6_points']).replace(' ','');flag=str(a['plane65']).lower()
        s+=f'⟨⟨{x},{y},{z},{a["bound"]},{a["witness"]}⟩,{points},{flag}⟩,\n'
    s+=']\n'
s+='def commonPlanes : List Rec := ['+','.join(f'commonChunk{i:02}' for i in range(9))+'].flatten\n'
s+='end Sl3Rank.Sl3.CommonPlanes\n';(out/'Data.lean').write_text(s)
for i in range(9):
    s=f'''import sl3_F_2.centralizer_tight_clusters18.Data
namespace Sl3Rank.Sl3.CommonPlanes
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000
theorem common_chunk_{i}_checked : commonChunk{i:02}.all Rec.ready = true := by decide +kernel
end Sl3Rank.Sl3.CommonPlanes
#print axioms Sl3Rank.Sl3.CommonPlanes.common_chunk_{i}_checked
'''
    (out/f'Check{i:02}.lean').write_text(s)
s=''.join(f'import sl3_F_2.centralizer_tight_clusters18.Check{i:02}\n' for i in range(9))
s+='namespace Sl3Rank.Sl3.CommonPlanes\n'
s+='theorem commonPlanes_ready : commonPlanes.all Rec.ready = true := by\n'
s+='  simp only [commonPlanes,List.all_flatten,List.all_cons,List.all_nil,'
s+=','.join(f'common_chunk_{i}_checked' for i in range(9))+',Bool.true_and]\n'
s+='end Sl3Rank.Sl3.CommonPlanes\n#print axioms Sl3Rank.Sl3.CommonPlanes.commonPlanes_ready\n'
(out/'Checks.lean').write_text(s)
print(json.dumps(dict(records=141,modules=9,source_sha256=hashlib.sha256(SOURCE.read_bytes()).hexdigest())))
