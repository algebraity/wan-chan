from pathlib import Path
import argparse,hashlib,json
ROOT=Path(__file__).resolve().parents[2]
root=ROOT
QUERY=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json'
QUERY_SHA='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
COVER=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/cover.json'
COVER_SHA='a1dc2d8b10a987d22da617663236d5a9de47048891e53be6996034fd9c9c9c94'
assert hashlib.sha256(QUERY.read_bytes()).hexdigest()==QUERY_SHA
assert hashlib.sha256(COVER.read_bytes()).hexdigest()==COVER_SHA
q=json.loads(QUERY.read_text());cover=json.loads(COVER.read_text())
vec=lambda xs:'!['+','.join(map(str,xs))+']'
arr=lambda xs:vec(arr(x)if isinstance(x,list)else x for x in xs)
perms=[];invs=[];masks=[]
for i,rec in enumerate(cover['all40_selected_profile_stabilizers']):
 by={r['actual_stabilizer_index']:r['whole18_term_permutation'][:12]for r in rec};masks.append(sum(1<<j for j in by));pp=[];ii=[]
 for s in range(12):
  p=by.get(s,list(range(12)));assert sorted(p)==list(range(12));iv=[p.index(t)for t in range(12)];pp.append(p);ii.append(iv)
 perms.append(pp);invs.append(ii)
trans={tuple(r['case']):r for r in cover['all29160_case_transports']}
stab=[[[trans[i,a,c]['actual_stabilizer_index']for c in range(27)]for a in range(27)]for i in range(40)]
swap=[[[str(trans[i,a,c]['swap_A_C']).lower()for c in range(27)]for a in range(27)]for i in range(40)]
reps=set(map(tuple,cover['all8964_representatives']));repMasks=[[sum(1<<c for c in range(27)if(i,a,c)in reps)for a in range(27)]for i in range(40)]
s='''import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairTransport

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 160000000
set_option maxRecDepth 200000

'''
for name,ty,xs in [('profileStabilizerMasks','Fin 40 → ℕ',masks),('pairProfilePermFn','Fin 40 → Fin 12 → Fin 12 → Fin 12',perms),('pairProfilePermInv','Fin 40 → Fin 12 → Fin 12 → Fin 12',invs),('pairTransportStabilizer','Fin 40 → Fin 27 → Fin 27 → Fin 12',stab),('pairTransportSwap','Fin 40 → Fin 27 → Fin 27 → Bool',swap),('representativePairMasks','Fin 40 → Fin 27 → ℕ',repMasks)]:s+='def '+name+' : '+ty+' := '+arr(xs)+'\n\n'
s+='''def isRepresentativePair (i : Fin 40) (a c : Fin 27) : Bool :=
  (representativePairMasks i a).testBit c.val

def pairTransportLeft (i : Fin 40) (a c : Fin 27) : Fin 27 :=
  if pairTransportSwap i a c then pairAction (pairTransportStabilizer i a c) c
  else pairAction (pairTransportStabilizer i a c) a

def pairTransportRight (i : Fin 40) (a c : Fin 27) : Fin 27 :=
  if pairTransportSwap i a c then pairAction (pairTransportStabilizer i a c) a
  else pairAction (pairTransportStabilizer i a c) c

theorem pair_profile_permutation_inverses : ∀ i : Fin 40,∀ s : Fin 12,∀ t : Fin 12,
    pairProfilePermInv i s (pairProfilePermFn i s t)=t ∧
    pairProfilePermFn i s (pairProfilePermInv i s t)=t := by decide +kernel

def pairProfilePerm (i : Fin 40) (s : Fin 12) : Equiv.Perm (Fin 12) where
  toFun:=pairProfilePermFn i s
  invFun:=pairProfilePermInv i s
  left_inv:=fun t => (pair_profile_permutation_inverses i s t).1
  right_inv:=fun t => (pair_profile_permutation_inverses i s t).2

theorem pair_profile_stabilizers : ∀ i : Fin 40,∀ s : Fin 12,
    (profileStabilizerMasks i).testBit s.val=true → ∀ t : Fin 12,
      profileAction s (representativeProfiles i (pairProfilePermFn i s t))=representativeProfiles i t := by
  decide +kernel

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pair_profile_permutation_inverses
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pair_profile_stabilizers
'''
COUNT='\ndef representativePairCount : ℕ :=\n  ∑ i : Fin 40,∑ a : Fin 27,(Finset.univ.filter fun c : Fin 27 => isRepresentativePair i a c=true).card\n\ntheorem representative_pair_count : representativePairCount=8964 := by decide +kernel\n'
s=s.replace('\nend Sl3Rank',COUNT+'\nend Sl3Rank')+'#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.representative_pair_count\n'
def export():return {'PairOrbitData.lean':s}
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);args=ap.parse_args()
 args.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():(args.output/name).write_text(body)
