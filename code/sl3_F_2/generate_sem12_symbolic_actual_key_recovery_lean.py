"""Keep all54 completed projections; use direct definitional key-code equality."""
from pathlib import Path
import importlib.util,hashlib
ROOT=Path(__file__).resolve().parents[2]
OLD=ROOT/'code/sl3_F_2/generate_sem12_symbolic_actual_key_adapter_lean.py'
OLD_SHA='c0a353617f46afcaf055628aeb2d77bc0941988f73ef90af1cb8a562f78da604'
def export():
 assert hashlib.sha256(OLD.read_bytes()).hexdigest()==OLD_SHA
 spec=importlib.util.spec_from_file_location('preserved_symbolic_key_export',OLD)
 m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);result=m.export()
 old=result['SymbolicKeyData.lean'];assert old.count('  decide +kernel')==1
 result['SymbolicKeyData.lean']=old.replace('  decide +kernel','  rfl')
 assert hashlib.sha256(OLD.read_bytes()).hexdigest()==OLD_SHA
 return result
