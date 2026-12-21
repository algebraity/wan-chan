#!/usr/bin/env python3
"""Read-only verification of actual residual6x6x7 inverse-minor witnesses."""
from pathlib import Path
import importlib.util
import json
import sys

sys.dont_write_bytecode=True

source=Path(__file__).parents[1]/'contraction_support/verify.py'
spec=importlib.util.spec_from_file_location('actual_t7_minor_verifier',source)
module=importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
if __name__=='__main__':
    print(json.dumps(module.verify(Path(__file__).with_name('certificate.json'),True),indent=2))
