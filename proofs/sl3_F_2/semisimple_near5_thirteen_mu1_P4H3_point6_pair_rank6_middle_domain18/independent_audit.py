from pathlib import Path
import hashlib,importlib.util,json
H=Path(__file__).resolve().parent
s=importlib.util.spec_from_file_location('own6_pair_independent_support',H/'independent_support.py');M=importlib.util.module_from_spec(s);s.loader.exec_module(M)
d=M.pairs_audit(H,'6eaf2f3952b5804392dc5b7d86b280eb234e4c8788c50b6dbef4b4bb9dd67bad','8c08765bbd9b3bb682150f3889d39abccbec64751a23420962391cf0cba4f3d4')
d.update(audit_source_sha256=M.sha(H/'independent_audit.py'),independent_support_sha256=M.sha(H/'independent_support.py'),packed_actual_helper_sha256=M.HELP)
(H/'independent_audit.json').write_text(json.dumps(d,indent=2)+'\n');print(json.dumps(d,indent=2))
