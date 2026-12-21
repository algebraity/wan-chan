"""Exact seven-coordinate analogue of the preserved original-factor source core."""
from pathlib import Path
import hashlib,re
ROOT=Path(__file__).resolve().parents[2]
SOURCE_PINS={'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/OrdinarySlots.lean': 'a0e508ed069a64bf733ae8ba012bd9469c05c7449f2535a4a14dd6ccba436039', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CoefficientRows.lean': '1b63592a1867855a1f2d1d70bd9fd7cfb29494851684dfe15a29f6ec58e59827', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/ActualRestriction.lean': '0ac40414059994a3235104cf3004f4f337aeb18b9905c973a5526ca6de34bc5d', 'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/EncodedRows.lean': '123f271cb25dd40bcc9cb23b9c6d1e80a7078c212f7ec64b9bdb1a14f257f328'}
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
def export():
 result={}
 for path,digest in SOURCE_PINS.items():
  p=ROOT/path;assert hashlib.sha256(p.read_bytes()).hexdigest()==digest
  s=p.read_text().replace('semisimple_minimal12_point6_minor_obstruction18','semisimple_minimal12_point_seven_eight_obstruction18').replace('.OrdinarySlots','.OriginalSlots').replace('Sl3Rank.Sl3.Sem12SlotMinors','Sl3Rank.Sl3.Sem12SevenEightSlots').replace('five-by-five','seven-by-seven').replace('five-coordinate','seven-coordinate')
  for a,b in [('300','588'),('25','49'),('5','7')]:s=re.sub(r'\b'+a+r'\b',b,s)
  result['OriginalSlots.lean'if p.name=='OrdinarySlots.lean'else p.name]=s
 return result
