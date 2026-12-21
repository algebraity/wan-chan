"""Derive the immutable augmented linear core with an explicit unique instance."""
from pathlib import Path
import hashlib
ROOT=Path(__file__).resolve().parents[2]
SOURCE=Path('lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/AugmentedLinearTargets.lean')
SOURCE_SHA='461ee92218b72a185e9e18aeb4c1153e1cff252c00d8c1347a1d2418bbc77f9a'
def export():
 p=ROOT/SOURCE;assert hashlib.sha256(p.read_bytes()).hexdigest()==SOURCE_SHA
 s=p.read_text();old='instance (s : AugmentedLinearTargetLeaf) : Decidable s.good := by';assert s.count(old)==1
 s=s.replace(old,'instance augmentedLinearCompatibleDecidableGood (s : AugmentedLinearTargetLeaf) : Decidable s.good := by')
 old='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.DiagonalRows';assert s.count(old)==1
 s=s.replace(old,old+'\nimport sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains')
 return {'AugmentedLinearTargetsCompatible.lean':s}
