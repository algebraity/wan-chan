"""Independent generic K4-line obstruction; replays the separate complete cover."""
from pathlib import Path
import argparse,hashlib,importlib.util,json
H=Path(__file__).resolve().parent;P=H.parent
D=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_distinct_R_full_domain18'
AUDIT='6c4c641d77ae6e67b69f8e54523aa8a64d16e37d96c714f2704666513b209753'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
 source=D/'independent_audit.py';assert sha(source)==AUDIT
 spec=importlib.util.spec_from_file_location('separate_G4_cover_and_equations',source)
 m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 combined=m.run(D,H);out=combined['negative_audit']
 assert combined['all_original_R_frames']==41436 and combined['all71208_positive_A_lift_masks_checked']==71208
 out.update(audit_source_sha256=sha(H/'independent_audit.py'),independent_complete_cover_source_sha256=AUDIT,independent_complete_cover_total_seconds=combined['total_seconds'],independent_full_R_cover_replayed=True,primary_frozen_bytes_preserved=True,formal_pending=True,production_admitted=False)
 if a.freeze:
  dest=H/'independent_audit.json';assert not dest.exists();dest.write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
