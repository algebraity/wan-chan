"""Bound origin checks to eight orientations per fresh source file."""
from pathlib import Path
import hashlib,json
import generate_sem12_base_domain_origin_candidates_lean as old

ROOT=old.ROOT
NAME=old.NAME
OLD_SHA='5ccfe390b4b7b7d7bb13ee9476142bf8b78477d107f3141012002914c973c327'
PRE='Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'

def export():
 assert hashlib.sha256(Path(old.__file__).read_bytes()).hexdigest()==OLD_SHA
 files,metadata=old.export();s=files['BaseDomainOrigins.lean']
 core=s[:s.index('theorem context_zero_origins_profile00')]
 core+='end Sl3Rank.Sl3.Sem12SevenEightBaseDomains\n'
 coreNames=['radical_candidates_valid','all_constraint_codes_bounded','zero_origin_check_sound']
 for n in coreNames:core+='#print axioms '+PRE+n+'\n'
 files['BaseOriginCore.lean']=core
 d=json.loads((ROOT/'proofs/sl3_F_2'/NAME/'data.json').read_text());contexts=[]
 for i,c in enumerate(d['cases']):
  for ch in range(len(c['orientations'])):contexts.append((i,ch))
 assert len(contexts)==276
 chunks=[];expected={'BaseOriginCore':{PRE+n for n in coreNames}}
 for block in range(35):
  name=f'BaseOriginChunk{block:02d}';chunks.append(name)
  body=f'''import sl3_F_2.{NAME}.BaseOriginCore

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 120000000
set_option maxRecDepth 200000

'''
  names=[]
  for index in range(8*block,min(8*(block+1),276)):
   i,ch=contexts[index];n=f'context_zero_origins_choice{index:03d}';names.append(n)
   body+=f'''theorem {n} : ∀ (side : Bool) (t : Fin 12) (j : Fin 8),
    zeroOriginCheck {i} ⟨{ch},by decide⟩ side t
      (constraintsRows (contextId {i} ⟨{ch},by decide⟩ side t) j)=true := by
  decide +kernel

'''
  body+='end Sl3Rank.Sl3.Sem12SevenEightBaseDomains\n'
  for n in names:body+='#print axioms '+PRE+n+'\n'
  files[name+'.lean']=body;expected[name]={PRE+n for n in names}
 main=''.join(f'import sl3_F_2.{NAME}.{n}\n'for n in chunks)
 main+='''
namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

theorem all6624_context_zero_origins (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length)) (side : Bool) (t : Fin 12) (j : Fin 8) :
    OriginalZeroOrigin i ch side t (constraintsRows (contextId i ch side t) j) := by
  apply zero_origin_check_sound i ch side t _ (all_constraint_codes_bounded _ j)
  fin_cases i
'''
 index=0
 for i,c in enumerate(d['cases']):
  main+='  · fin_cases ch\n'
  for ch in range(len(c['orientations'])):
   main+=f'    · exact context_zero_origins_choice{index:03d} side t j\n';index+=1
 main+='\nend Sl3Rank.Sl3.Sem12SevenEightBaseDomains\n'
 main+='#print axioms '+PRE+'all6624_context_zero_origins\n'
 files['BaseDomainOrigins.lean']=main
 expected['BaseDomainOrigins']={PRE+'all6624_context_zero_origins'}
 metadata['origin_contexts']=contexts
 metadata['origin_chunk_expected_gates']={n:sorted(v)for n,v in expected.items()}
 metadata['origin_module_order']=['BaseOriginCore']+chunks+['BaseDomainOrigins']
 return files,metadata
