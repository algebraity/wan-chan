"""Complete bounded lookup cover, retaining the accepted first-key objects."""
from pathlib import Path
from generate_sem12_line_mode_lookup_chunks_lean import ROOT,NAME,PREP,PREP_SHA,export as first

def export():
    files=first();template=files['LineModeLookupCase00.lean']
    for k in range(1,15):
        s=template.replace('_00',f'_{k:02d}')
        s=s.replace('SingleCodeAdmissible 0 codes','SingleCodeAdmissible '+str(k)+' codes')
        s=s.replace('ModeAddressing 0 side codes','ModeAddressing '+str(k)+' side codes')
        s=s.replace('⟨0+j.val','⟨'+str(378*k)+'+j.val')
        files[f'LineModeLookupCase{k:02d}.lean']=s
    s=''.join(f'import sl3_F_2.{NAME}.LineModeLookupCase{k:02d}\n'for k in range(15))
    s+='''
namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem all15_side_mode_addressing (k : Fin 15) (side : Bool) (codes : Fin 3 → Fin 8)
    (hc : SingleCodeAdmissible k codes) : ModeAddressing k side codes := by
  fin_cases k
'''
    for k in range(15):s+=f'  · exact side_mode_addressing_{k:02d} side codes hc\n'
    s+='''
theorem all5670_mode_kind_bounded (n : Fin 5670) : modeKind n≤2 := by
  have hn : n.val/378≤14 := by omega
  interval_cases h : n.val/378
'''
    for k in range(15):
        s+=f'''  · have hh:=mode_kind_bounded_{k:02d} ⟨n.val%378,by omega⟩
    have he : (⟨{378*k}+n.val%378,by omega⟩ : Fin 5670)=n := by
      apply Fin.ext
      change {378*k}+n.val%378=n.val
      omega
    simpa only [he] using hh
'''
    s+='''
end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all15_side_mode_addressing
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all5670_mode_kind_bounded
'''
    files['LineModeLookupMain.lean']=s
    return files
