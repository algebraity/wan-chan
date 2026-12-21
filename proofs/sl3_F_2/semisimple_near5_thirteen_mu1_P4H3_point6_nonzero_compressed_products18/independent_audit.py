from pathlib import Path
import hashlib,importlib.util,json
H=Path(__file__).resolve().parent;HP=H.parent/'semisimple_near5_thirteen_mu1_P4H3_point6_pair_rank6_middle_domain18/independent_support.py'
s=importlib.util.spec_from_file_location('own6_nonzero_independent_support',HP);M=importlib.util.module_from_spec(s);s.loader.exec_module(M)
d=M.nonzero_audit(H,'76184d3495868b9e1c25ce6a06599f46f60c1043adca271f896cc177e5f4a0fc','0444c2a49a2b2c9a318a38c606004f36b1696feb2e2e4342841688ed53e0d169')
d.update(audit_source_sha256=M.sha(H/'independent_audit.py'),independent_support_sha256=M.sha(HP),packed_actual_helper_sha256=M.HELP)
(H/'independent_audit.json').write_text(json.dumps(d,indent=2)+'\n');print(json.dumps(d,indent=2))
