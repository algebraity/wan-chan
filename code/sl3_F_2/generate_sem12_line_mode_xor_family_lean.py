"""All5670 positive mode controls, bounded blocks and literal universal glue."""
import hashlib,json
from pathlib import Path
from generate_sem12_line_mode_xor_blocks_lean import ROOT,NAME,PREP,PREP_SHA,export_block

def export():
    assert hashlib.sha256((ROOT/PREP).read_bytes()).hexdigest()==PREP_SHA
    controls=json.loads((ROOT/PREP).read_text())['controls'];assert len(controls)==5670
    template=export_block(0)
    oldpacked=hex(sum(v<<(17*i)for i,v in enumerate([v for m in controls[:8]for t in m for v in t])))
    files={}
    for block in range(709):
        rows=controls[8*block:8*(block+1)];size=len(rows)
        packed=hex(sum(v<<(17*i)for i,v in enumerate([v for m in rows for t in m for v in t])))
        assert template.count(oldpacked)==1
        s=template.replace(oldpacked,packed).replace('Block000',f'Block{block:03d}').replace('_000',f'_{block:03d}')
        s=s.replace('⟨0+i.val','⟨'+str(8*block)+'+i.val')
        if size<8:s=s.replace('(i : Fin 8)','(i : Fin '+str(size)+')').replace('∀ i : Fin 8,','∀ i : Fin '+str(size)+',')
        files[f'LineModeXorBlock{block:03d}.lean']=s
    for group in range(12):
        begin=64*group;end=min(begin+64,709);lower=512*group;upper=min(lower+512,5670)
        s=''.join(f'import sl3_F_2.{NAME}.LineModeXorBlock{b:03d}\n'for b in range(begin,end))
        s+=f'''
namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem mode_row_consequences_group{group:02d} (n : Fin 5670)
    (hlo : {lower}≤n.val) (hhi : n.val<{upper}) : ModeRowConsequences n := by
  have hqlo : {begin}≤n.val/8 := by omega
  have hqhi : n.val/8≤{end-1} := by omega
  interval_cases h : n.val/8
'''
        for block in range(begin,end):
            s+=f'''  · have hh:=mode_row_consequences_{block:03d} ⟨n.val%8,by omega⟩
    have he : (⟨{8*block}+n.val%8,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change {8*block}+n.val%8=n.val
      omega
    simpa only [he] using hh
'''
        s+=f'''
end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.mode_row_consequences_group{group:02d}
'''
        files[f'LineModeXorGroup{group:02d}.lean']=s
    s=''.join(f'import sl3_F_2.{NAME}.LineModeXorGroup{g:02d}\n'for g in range(12))
    s+='''
namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem all5670_mode_row_consequences (n : Fin 5670) : ModeRowConsequences n := by
  have hq : n.val/512≤11 := by omega
  interval_cases h : n.val/512
'''
    for g in range(12):s+=f'  · exact mode_row_consequences_group{g:02d} n (by omega) (by omega)\n'
    s+='''
end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all5670_mode_row_consequences
'''
    files['LineModeXorMain.lean']=s
    return files
