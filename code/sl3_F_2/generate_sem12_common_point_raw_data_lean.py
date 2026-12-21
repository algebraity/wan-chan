from pathlib import Path
import argparse,hashlib,json
ROOT=Path(__file__).resolve().parents[2]
root=ROOT
DATA=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/data.json'
DATA_SHA='4a48a319b381d657cd8c77ddf3ab4157c3feb7c5b838c8998731a9b805932f71'
assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
d=json.loads(DATA.read_text())
keys=sorted(r['case']for r in d['all8964_representative_leaf_records']if r['leaf']=='COMMON_POINT_XOR')
assert len(keys)==896
HEAD='import sl3_F_2.semisimple_minimal12_point6_count_cover18.CompleteLayout\nimport sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.CommonPointLeaves\n\nnamespace Sl3Rank.Sl3.Sem12ProfileCounts\nopen Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors Sem12CommonPoint\nset_option maxHeartbeats 100000000\nset_option maxRecDepth 200000\n\n'
TAIL='theorem common_point_raw_key_semantics : ∀ m : Fin 896,\n    (commonPointCases896 m).key=((commonPointRawKey m).1.val,\n      (commonPointRawKey m).2.1.val,(commonPointRawKey m).2.2.val) ∧\n    (commonPointCaseLeaf m).profiles=canonicalProfile (commonPointRawKey m).1 ∧\n    canonicalPairPoint (commonPointRawKey m).2.1=canonicalPairPoint (commonPointRawKey m).2.2 ∧\n    canonicalPairPoint (commonPointRawKey m).2.1∈rank4 ∧\n    vec 8 (canonicalPairPoint (commonPointRawKey m).2.1)=\n      ∑ h : Fin 4,vec 4 (commonPointCaseLeaf m).pointCoordinates h • canonicalW h := by\n  decide +kernel\n\nend Sl3Rank.Sl3.Sem12ProfileCounts\n#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.common_point_raw_key_semantics\n'
def export():
 s=HEAD+'def commonPointRawKey : Fin 896 → Fin 40 × Fin 27 × Fin 27 := !['+','.join('('+','.join(map(str,k))+')'for k in keys)+']\n\n'
 return {'CommonPointRawData.lean':s+TAIL}
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
