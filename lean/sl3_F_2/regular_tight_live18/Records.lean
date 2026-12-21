import sl3_F_2.regular_tight_live18.Geometry

namespace Sl3Rank.Sl3.RegularTightLive
open Matrix Bits Sat PC Finset
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def recordsChunk00 : List Rec := [
  ⟨5,[5,64],true,5466⟩,
  ⟨6,[6,8],true,696⟩,
  ⟨7,[7,72],true,5469⟩,
  ⟨9,[2,9],true,672⟩,
  ⟨11,[2,9],true,672⟩,
  ⟨13,[13,66],true,5468⟩,
  ⟨14,[6,8],true,696⟩,
  ⟨15,[15,69],true,5464⟩,
  ⟨17,[17,32],true,680⟩,
  ⟨18,[18,192],true,5482⟩]

theorem recordsChunk00_ready : recordsChunk00.all Rec.ready=true := by decide +kernel

def recordsChunk01 : List Rec := [
  ⟨19,[19,224],true,5548⟩,
  ⟨21,[21,96],true,5565⟩,
  ⟨22,[22,200],true,5485⟩,
  ⟨23,[23,168],true,712⟩,
  ⟨24,[4,24],true,740⟩,
  ⟨25,[25,38],true,19488⟩,
  ⟨26,[26,196],true,5484⟩,
  ⟨28,[4,24],true,740⟩,
  ⟨30,[30,204],true,5480⟩,
  ⟨31,[31,174],true,19508⟩]

theorem recordsChunk01_ready : recordsChunk01.all Rec.ready=true := by decide +kernel

def recordsChunk02 : List Rec := [
  ⟨34,[1,34],true,688⟩,
  ⟨35,[1,34],true,688⟩,
  ⟨36,[16,36],true,728⟩,
  ⟨37,[37,80],true,5564⟩,
  ⟨38,[25,38],true,19488⟩,
  ⟨40,[40,128],true,5418⟩,
  ⟨41,[41,130],true,5421⟩,
  ⟨42,[42,129],true,5420⟩,
  ⟨43,[43,131],true,5416⟩,
  ⟨44,[44,144],true,5516⟩]

theorem recordsChunk02_ready : recordsChunk02.all Rec.ready=true := by decide +kernel

def recordsChunk03 : List Rec := [
  ⟨45,[45,210],true,776⟩,
  ⟨47,[47,219],true,19489⟩,
  ⟨49,[17,32],true,680⟩,
  ⟨50,[50,193],true,5549⟩,
  ⟨51,[51,210],true,5544⟩,
  ⟨52,[16,36],true,728⟩,
  ⟨53,[53,69],true,5560⟩,
  ⟨55,[55,142],true,19492⟩,
  ⟨56,[56,132],true,5517⟩,
  ⟨58,[58,69],true,760⟩]

theorem recordsChunk03_ready : recordsChunk03.all Rec.ready=true := by decide +kernel

def recordsChunk04 : List Rec := [
  ⟨59,[59,92],true,19490⟩,
  ⟨60,[60,148],true,5512⟩,
  ⟨61,[61,203],true,19540⟩,
  ⟨62,[62,93],true,19538⟩,
  ⟨63,[25,38,69,142],false,0⟩,
  ⟨64,[1,4,64,128],false,0⟩,
  ⟨65,[1,64],true,5394⟩,
  ⟨66,[1,12,66,130],false,0⟩,
  ⟨67,[1,66],true,5392⟩,
  ⟨68,[4,64],true,5446⟩]

theorem recordsChunk04_ready : recordsChunk04.all Rec.ready=true := by decide +kernel

def recordsChunk05 : List Rec := [
  ⟨70,[12,70],true,5452⟩,
  ⟨71,[10,71],true,700⟩,
  ⟨72,[3,4,72,128],false,0⟩,
  ⟨73,[3,73],true,5396⟩,
  ⟨74,[3,12,69,129],false,0⟩,
  ⟨75,[3,72],true,5397⟩,
  ⟨76,[4,72],true,5444⟩,
  ⟨77,[10,71],true,700⟩,
  ⟨78,[12,66],true,5453⟩,
  ⟨80,[4,33,80,144],false,0⟩]

theorem recordsChunk05_ready : recordsChunk05.all Rec.ready=true := by decide +kernel

def recordsChunk06 : List Rec := [
  ⟨81,[33,81],true,5528⟩,
  ⟨82,[82,146],true,19690⟩,
  ⟨83,[83,178],true,19539⟩,
  ⟨84,[4,80],true,5474⟩,
  ⟨85,[48,85],true,796⟩,
  ⟨86,[86,154],true,19493⟩,
  ⟨88,[4,88],true,5472⟩,
  ⟨90,[90,158],true,19494⟩,
  ⟨91,[91,188],true,812⟩,
  ⟨92,[4,59,88,144],false,0⟩]

theorem recordsChunk06_ready : recordsChunk06.all Rec.ready=true := by decide +kernel

def recordsChunk07 : List Rec := [
  ⟨93,[62,93],true,19538⟩,
  ⟨94,[94,150],true,19641⟩,
  ⟨95,[95,171],true,5608⟩,
  ⟨96,[1,20,96,128],false,0⟩,
  ⟨97,[1,96],true,5410⟩,
  ⟨98,[1,98],true,5408⟩,
  ⟨99,[1,62,92,130],false,0⟩,
  ⟨100,[20,100],true,5492⟩,
  ⟨101,[48,85],true,796⟩,
  ⟨103,[59,92],true,19490⟩]

theorem recordsChunk07_ready : recordsChunk07.all Rec.ready=true := by decide +kernel

def recordsChunk08 : List Rec := [
  ⟨104,[104,128],true,19691⟩,
  ⟨105,[105,131],true,19541⟩,
  ⟨106,[106,129],true,19543⟩,
  ⟨107,[107,130],true,19605⟩,
  ⟨108,[108,148],true,19491⟩,
  ⟨110,[110,157],true,844⟩,
  ⟨111,[111,177],true,5612⟩,
  ⟨112,[20,33,69,132],false,0⟩,
  ⟨113,[33,80],true,5529⟩,
  ⟨114,[114,179],true,19542⟩]

theorem recordsChunk08_ready : recordsChunk08.all Rec.ready=true := by decide +kernel

def recordsChunk09 : List Rec := [
  ⟨115,[115,147],true,19561⟩,
  ⟨116,[20,96],true,5493⟩,
  ⟨118,[118,171],true,716⟩,
  ⟨119,[119,188],true,5593⟩,
  ⟨120,[120,132],true,19495⟩,
  ⟨121,[121,167],true,780⟩,
  ⟨122,[63,69],true,5588⟩,
  ⟨124,[124,144],true,19509⟩,
  ⟨125,[125,142],true,5596⟩,
  ⟨127,[58,69],true,760⟩]

theorem recordsChunk09_ready : recordsChunk09.all Rec.ready=true := by decide +kernel

def recordsChunk10 : List Rec := [
  ⟨128,[8,32,64,128],false,0⟩,
  ⟨129,[10,32,64,129],false,0⟩,
  ⟨130,[8,33,66,130],false,0⟩,
  ⟨131,[10,33,66,131],false,0⟩,
  ⟨132,[8,48,64,132],false,0⟩,
  ⟨133,[64,133],true,19739⟩,
  ⟨134,[8,134],true,5460⟩,
  ⟨135,[72,135],true,19643⟩,
  ⟨136,[8,128],true,5402⟩,
  ⟨137,[10,131],true,5404⟩]

theorem recordsChunk10_ready : recordsChunk10.all Rec.ready=true := by decide +kernel

def recordsChunk11 : List Rec := [
  ⟨138,[8,130],true,5400⟩,
  ⟨139,[10,129],true,5406⟩,
  ⟨140,[8,132],true,5424⟩,
  ⟨141,[74,141],true,19607⟩,
  ⟨142,[8,55,66,134],false,0⟩,
  ⟨143,[66,143],true,19606⟩,
  ⟨144,[12,32,80,144],false,0⟩,
  ⟨145,[32,145],true,5540⟩,
  ⟨146,[82,146],true,19690⟩,
  ⟨147,[115,147],true,19561⟩]

theorem recordsChunk11_ready : recordsChunk11.all Rec.ready=true := by decide +kernel

def recordsChunk12 : List Rec := [
  ⟨148,[12,48,80,148],false,0⟩,
  ⟨149,[96,149],true,19563⟩,
  ⟨150,[94,150],true,19641⟩,
  ⟨151,[63,151],true,5640⟩,
  ⟨152,[12,148],true,5428⟩,
  ⟨154,[86,154],true,19493⟩,
  ⟨155,[117,155],true,860⟩,
  ⟨156,[12,144],true,5429⟩,
  ⟨157,[110,157],true,844⟩,
  ⟨158,[90,158],true,19494⟩]

theorem recordsChunk12_ready : recordsChunk12.all Rec.ready=true := by decide +kernel

def recordsChunk13 : List Rec := [
  ⟨160,[32,128],true,5386⟩,
  ⟨161,[32,129],true,5384⟩,
  ⟨162,[33,131],true,5388⟩,
  ⟨163,[33,130],true,5389⟩,
  ⟨164,[48,148],true,5500⟩,
  ⟨165,[112,165],true,19511⟩,
  ⟨167,[121,167],true,780⟩,
  ⟨169,[3,169],true,676⟩,
  ⟨170,[3,169],true,676⟩,
  ⟨172,[20,172],true,732⟩]

theorem recordsChunk13_ready : recordsChunk13.all Rec.ready=true := by decide +kernel

def recordsChunk14 : List Rec := [
  ⟨174,[31,174],true,19508⟩,
  ⟨175,[92,175],true,5660⟩,
  ⟨176,[32,144],true,5496⟩,
  ⟨177,[31,32,79,142],false,0⟩,
  ⟨178,[83,178],true,19539⟩,
  ⟨179,[114,179],true,19542⟩,
  ⟨180,[48,132],true,5502⟩,
  ⟨181,[80,181],true,19510⟩,
  ⟨182,[79,182],true,764⟩,
  ⟨184,[20,172],true,732⟩]

theorem recordsChunk14_ready : recordsChunk14.all Rec.ready=true := by decide +kernel

def recordsChunk15 : List Rec := [
  ⟨185,[55,142],true,19492⟩,
  ⟨187,[79,187],true,5577⟩,
  ⟨189,[99,189],true,5644⟩,
  ⟨190,[117,190],true,5581⟩,
  ⟨191,[23,168],true,712⟩,
  ⟨192,[2,16,64,128],false,0⟩,
  ⟨193,[2,48,64,129],false,0⟩,
  ⟨194,[2,192],true,5378⟩,
  ⟨195,[2,193],true,5376⟩,
  ⟨196,[10,16,64,132],false,0⟩]

theorem recordsChunk15_ready : recordsChunk15.all Rec.ready=true := by decide +kernel

def recordsChunk16 : List Rec := [
  ⟨197,[64,133],true,19739⟩,
  ⟨198,[10,198],true,5448⟩,
  ⟨199,[74,141],true,19607⟩,
  ⟨200,[2,20,72,128],false,0⟩,
  ⟨201,[2,201],true,5412⟩,
  ⟨202,[2,200],true,5414⟩,
  ⟨203,[2,61,72,129],false,0⟩,
  ⟨204,[10,20,66,132],false,0⟩,
  ⟨205,[66,143],true,19606⟩,
  ⟨206,[10,196],true,5450⟩]

theorem recordsChunk16_ready : recordsChunk16.all Rec.ready=true := by decide +kernel

def recordsChunk17 : List Rec := [
  ⟨207,[72,135],true,19643⟩,
  ⟨208,[16,192],true,5434⟩,
  ⟨209,[48,209],true,5532⟩,
  ⟨211,[33,211],true,684⟩,
  ⟨212,[16,196],true,5432⟩,
  ⟨213,[112,165],true,19511⟩,
  ⟨214,[12,214],true,724⟩,
  ⟨216,[20,204],true,5436⟩,
  ⟨218,[12,214],true,724⟩,
  ⟨219,[47,219],true,19489⟩]

theorem recordsChunk17_ready : recordsChunk17.all Rec.ready=true := by decide +kernel

def recordsChunk18 : List Rec := [
  ⟨220,[20,200],true,5437⟩,
  ⟨221,[118,171],true,716⟩,
  ⟨223,[99,188],true,5628⟩,
  ⟨224,[3,16,96,128],false,0⟩,
  ⟨225,[3,48,80,129],false,0⟩,
  ⟨226,[3,225],true,5380⟩,
  ⟨227,[3,224],true,5381⟩,
  ⟨228,[16,228],true,5508⟩,
  ⟨229,[80,181],true,19510⟩,
  ⟨231,[91,188],true,812⟩]

theorem recordsChunk18_ready : recordsChunk18.all Rec.ready=true := by decide +kernel

def recordsChunk19 : List Rec := [
  ⟨232,[104,128],true,19691⟩,
  ⟨233,[107,130],true,19605⟩,
  ⟨234,[105,131],true,19541⟩,
  ⟨235,[106,129],true,19543⟩,
  ⟨236,[124,144],true,19509⟩,
  ⟨237,[63,210],true,5692⟩,
  ⟨238,[117,155],true,860⟩,
  ⟨240,[16,224],true,5510⟩,
  ⟨241,[48,193],true,5534⟩,
  ⟨242,[33,211],true,684⟩]

theorem recordsChunk19_ready : recordsChunk19.all Rec.ready=true := by decide +kernel

def recordsChunk20 : List Rec := [
  ⟨244,[16,47,79,132],false,0⟩,
  ⟨245,[96,149],true,19563⟩,
  ⟨246,[61,203],true,19540⟩,
  ⟨247,[92,171],true,5625⟩,
  ⟨248,[108,148],true,19491⟩,
  ⟨249,[79,182],true,764⟩,
  ⟨251,[117,142],true,5580⟩,
  ⟨252,[120,132],true,19495⟩,
  ⟨254,[79,177],true,5576⟩,
  ⟨255,[45,210],true,776⟩]

theorem recordsChunk20_ready : recordsChunk20.all Rec.ready=true := by decide +kernel

def records : List Rec := recordsChunk00 ++ recordsChunk01 ++ recordsChunk02 ++ recordsChunk03 ++ recordsChunk04 ++ recordsChunk05 ++ recordsChunk06 ++ recordsChunk07 ++ recordsChunk08 ++ recordsChunk09 ++ recordsChunk10 ++ recordsChunk11 ++ recordsChunk12 ++ recordsChunk13 ++ recordsChunk14 ++ recordsChunk15 ++ recordsChunk16 ++ recordsChunk17 ++ recordsChunk18 ++ recordsChunk19 ++ recordsChunk20

theorem records_ready : records.all Rec.ready=true := by
  simp only [records,List.all_append,recordsChunk00_ready,recordsChunk01_ready,recordsChunk02_ready,recordsChunk03_ready,recordsChunk04_ready,recordsChunk05_ready,recordsChunk06_ready,recordsChunk07_ready,recordsChunk08_ready,recordsChunk09_ready,recordsChunk10_ready,recordsChunk11_ready,recordsChunk12_ready,recordsChunk13_ready,recordsChunk14_ready,recordsChunk15_ready,recordsChunk16_ready,recordsChunk17_ready,recordsChunk18_ready,recordsChunk19_ready,recordsChunk20_ready]
  rfl

theorem records_counts : records.length=210 ∧ (records.filter Rec.regular).length=182 ∧ (records.filter fun p => !p.regular).length=28 := by decide +kernel

end Sl3Rank.Sl3.RegularTightLive
#print axioms Sl3Rank.Sl3.RegularTightLive.records_ready
