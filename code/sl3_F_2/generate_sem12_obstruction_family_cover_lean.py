"""Complete finite dispatch of the exact8964 representative predicate into seven certificate families.

This only proves the catalogue/index cover. Each family must separately be linked
to its actual original-factor obstruction collection before a whole-case claim.
"""
from pathlib import Path
import hashlib,json
ROOT=Path(__file__).resolve().parents[2]
BASE='semisimple_minimal12_point6_minor_obstruction18'
NAME='semisimple_minimal12_point6_family_cover18'
COVER=ROOT/'proofs/sl3_F_2'/BASE/'cover.json'
COVER_SHA='a1dc2d8b10a987d22da617663236d5a9de47048891e53be6996034fd9c9c9c94'
SIZES=[896,1018,924,3426,2240,384,76]
FAMILIES=['common_point','linear','single_minor','multiple_minor','multi_round_minor','augmented_minor','forced_zero']
def load():
 assert hashlib.sha256(COVER.read_bytes()).hexdigest()==COVER_SHA
 data_path=COVER.parent/'data.json';data_sha='4a48a319b381d657cd8c77ddf3ab4157c3feb7c5b838c8998731a9b805932f71'
 assert hashlib.sha256(data_path.read_bytes()).hexdigest()==data_sha
 data=json.loads(data_path.read_text());pins={str(data_path.relative_to(ROOT)):data_sha}
 for name,h in data['frozen_files'].items():
  p=COVER.parent/name;assert hashlib.sha256(p.read_bytes()).hexdigest()==h; pins[str(p.relative_to(ROOT))]=h
 certificates=[]
 for p in sorted(COVER.parent.glob('certificates_shard*.json')):
  pins[str(p.relative_to(ROOT))]=hashlib.sha256(p.read_bytes()).hexdigest();certificates+=json.loads(p.read_text())['cases']
 groups=[[]for _ in SIZES]
 for c in certificates:
  if c['leaf']=='COMMON_POINT_XOR':family=0
  elif c['leaf']=='LINEAR_TARGET':family=1
  elif c['leaf']=='ACTIVE_LINE_ZERO':family=6
  else:
   assert c['leaf']=='MINOR_CONSTANT_ONE'
   if c['diagonal_all_six']:family=5
   elif len(c['rounds'])>=2:family=4
   else:
    h=c['rounds'][0]['constant_one_hint'];n=len(h)if isinstance(h,list)else int(h,16).bit_count();family=2 if n==1 else 3
  groups[family].append(tuple(c['case']))
 groups=[sorted(g)for g in groups];assert list(map(len,groups))==SIZES and all(len(g)==len(set(g))for g in groups)
 allkeys=[k for g in groups for k in g];assert len(allkeys)==len(set(allkeys))==8964
 assert set(allkeys)==set(map(tuple,json.loads(COVER.read_text())['all8964_representatives']))
 return groups,pins

def export():
 groups,pins=load();code=lambda k:(k[0]*27+k[1])*27+k[2];lookup={k:10000*f+m for f,g in enumerate(groups)for m,k in enumerate(g)}
 vec=lambda xs:'!['+','.join(map(str,xs))+']';lst=lambda xs:'['+','.join(map(str,xs))+']'
 head='''\nnamespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000
\n''';tail='\nend Sl3Rank.Sl3.Sem12FamilyCover\n'
 source='import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitData\n'+head
 source+='def familySize : Fin 7 → ℕ := '+vec(SIZES)+'\n'
 source+='def familyKeyCodes : Fin 7 → List ℕ := '+vec(lst(map(code,g))for g in groups)+'\n'
 source+='def familyDispatchRows : Fin 40 → List ℕ := '+vec(lst(lookup.get((i,a,c),0)for a in range(27)for c in range(27))for i in range(40))+'\n'
 source+='''
def keyCode (i : Fin 40) (a c : Fin 27) : ℕ := (i.val*27+a.val)*27+c.val

def dispatchCode (i : Fin 40) (a c : Fin 27) : ℕ :=
  (familyDispatchRows i).getD (a.val*27+c.val) 0

def dispatchFamily (i : Fin 40) (a c : Fin 27) : Fin 7 :=
  ⟨(dispatchCode i a c/10000)%7,Nat.mod_lt _ (by decide)⟩

def dispatchIndex (i : Fin 40) (a c : Fin 27) : ℕ := dispatchCode i a c%10000

def CheckedFamilyDispatch (i : Fin 40) (a c : Fin 27) : Prop :=
  isRepresentativePair i a c=true →
    dispatchIndex i a c<familySize (dispatchFamily i a c) ∧
    (familyKeyCodes (dispatchFamily i a c)).getD (dispatchIndex i a c) 0=keyCode i a c

instance checkedFamilyDispatchDecidable (i : Fin 40) (a c : Fin 27) :
    Decidable (CheckedFamilyDispatch i a c) := by unfold CheckedFamilyDispatch;infer_instance

theorem keyCode_injective {i j : Fin 40} {a b c d : Fin 27}
    (h : keyCode i a c=keyCode j b d) : i=j ∧ a=b ∧ c=d := by
  have hi:=i.isLt;have hj:=j.isLt;have ha:=a.isLt;have hb:=b.isLt;have hc:=c.isLt;have hd:=d.isLt
  unfold keyCode at h
  have he : i.val=j.val ∧ a.val=b.val ∧ c.val=d.val := by omega
  exact ⟨Fin.ext he.1,Fin.ext he.2.1,Fin.ext he.2.2⟩
'''+tail+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.keyCode_injective\n'
 result={'Data.lean':source}
 for i in range(40):
  result[f'Chunk{i:02d}.lean']='import sl3_F_2.'+NAME+'.Data\n'+head+f'''theorem family_dispatch_{i:02d} : ∀ a c : Fin 27,CheckedFamilyDispatch {i} a c := by decide +kernel
'''+tail+f'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.family_dispatch_{i:02d}\n'
 main='\n'.join(f'import sl3_F_2.{NAME}.Chunk{i:02d}'for i in range(40))+head+'''theorem all_family_dispatches : ∀ i : Fin 40,∀ a c : Fin 27,CheckedFamilyDispatch i a c := by
  intro i
  fin_cases i
'''+''.join(f'  · exact family_dispatch_{i:02d}\n'for i in range(40))+'''
/-- Exact finite family dispatch only; actual obstruction theorems remain separate. -/
theorem every_representative_in_named_family (i : Fin 40) (a c : Fin 27)
    (hrep : isRepresentativePair i a c=true) :
    ∃ (family : Fin 7) (m : Fin (familySize family)),
      (familyKeyCodes family).getD m.val 0=keyCode i a c := by
  have h:=all_family_dispatches i a c hrep
  exact ⟨dispatchFamily i a c,⟨dispatchIndex i a c,h.1⟩,h.2⟩
'''+tail+'#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_dispatches\n#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_representative_in_named_family\n'
 result['Main.lean']=main
 return result
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)
