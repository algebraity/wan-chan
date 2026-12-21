#!/usr/bin/env python3
"""Copy the separately pinned ordinary Lean cache-gluing proof template."""
from pathlib import Path
import argparse
R=Path(__file__).resolve().parents[2]
ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=R/'lean/sl3_F_2/flag_middle_ten_rep26_mode_reduction18');out=ap.parse_args().output;out.mkdir(parents=True,exist_ok=True)
(out/'CacheChecks.lean').write_bytes((R/'code/sl3_F_2/rep26_cache_checks_template.txt').read_bytes())
