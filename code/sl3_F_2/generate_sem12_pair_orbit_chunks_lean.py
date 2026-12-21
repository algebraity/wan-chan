import argparse
from pathlib import Path
TEMPLATE='import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitData\n\nnamespace Sl3Rank.Sl3.Sem12ProfileCounts\nset_option maxHeartbeats 100000000\nset_option maxRecDepth 200000\n\ntheorem pairOrbitChunk{label} : ∀ a c : Fin 27,\n    (profileStabilizerMasks {i}).testBit (pairTransportStabilizer {i} a c).val=true ∧\n    isRepresentativePair {i} (pairTransportLeft {i} a c) (pairTransportRight {i} a c)=true := by\n  decide +kernel\n\nend Sl3Rank.Sl3.Sem12ProfileCounts\n#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pairOrbitChunk{label}\n'
def export():return {'PairOrbitChunk'+str(i).zfill(2)+'.lean':TEMPLATE.format(i=i,label=str(i).zfill(2))for i in range(40)}
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for n,s in export().items():(a.output/n).write_text(s)
