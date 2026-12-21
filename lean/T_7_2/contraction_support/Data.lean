import T_7_2.contraction_support.Contraction

namespace TanukiT72.ContractionData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure RawMinorWitness where
  mask : Nat
  threshold : Nat
  rows : Array Nat
  columns : Array Nat
  inverseRows : Array Nat
  deriving Inhabited, Repr

def input001 : RawMinorWitness := ⟨1,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,16,32,64]⟩
def input002 : RawMinorWitness := ⟨2,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,8,16,32]⟩
def input003 : RawMinorWitness := ⟨3,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,31,63,127]⟩
def input004 : RawMinorWitness := ⟨4,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,4,8,16]⟩
def input005 : RawMinorWitness := ⟨5,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,21,42,85]⟩
def input006 : RawMinorWitness := ⟨6,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,15,31,63]⟩
def input007 : RawMinorWitness := ⟨7,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,27,54,109]⟩
def input008 : RawMinorWitness := ⟨8,4,#[3,4,5,6],#[0,1,2,3],#[1,2,4,8]⟩
def input009 : RawMinorWitness := ⟨9,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,18,36,73]⟩
def input010 : RawMinorWitness := ⟨10,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,10,21,42]⟩
def input011 : RawMinorWitness := ⟨11,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,29,58,116]⟩
def input012 : RawMinorWitness := ⟨12,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,7,15,31]⟩
def input013 : RawMinorWitness := ⟨13,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,23,46,92]⟩
def input014 : RawMinorWitness := ⟨14,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,13,27,54]⟩
def input015 : RawMinorWitness := ⟨15,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,25,51,102]⟩
def input016 : RawMinorWitness := ⟨16,3,#[4,5,6],#[0,1,2],#[1,2,4]⟩
def input017 : RawMinorWitness := ⟨17,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,17,34,68]⟩
def input018 : RawMinorWitness := ⟨18,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,9,18,36]⟩
def input019 : RawMinorWitness := ⟨19,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,30,61,122]⟩
def input020 : RawMinorWitness := ⟨20,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,5,10,21]⟩
def input021 : RawMinorWitness := ⟨21,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,20,40,81]⟩
def input022 : RawMinorWitness := ⟨22,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,14,29,58]⟩
def input023 : RawMinorWitness := ⟨23,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,26,52,104]⟩
def input024 : RawMinorWitness := ⟨24,4,#[3,4,5,6],#[0,1,2,3],#[1,3,7,15]⟩
def input025 : RawMinorWitness := ⟨25,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,19,38,77]⟩
def input026 : RawMinorWitness := ⟨26,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,11,23,46]⟩
def input027 : RawMinorWitness := ⟨27,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,28,56,113]⟩
def input028 : RawMinorWitness := ⟨28,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,6,13,27]⟩
def input029 : RawMinorWitness := ⟨29,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,22,44,88]⟩
def input030 : RawMinorWitness := ⟨30,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,12,25,51]⟩
def input031 : RawMinorWitness := ⟨31,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,24,49,99]⟩
def input032 : RawMinorWitness := ⟨32,2,#[5,6],#[0,1],#[1,2]⟩
def input033 : RawMinorWitness := ⟨33,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,16,33,66]⟩
def input034 : RawMinorWitness := ⟨34,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,8,17,34]⟩
def input035 : RawMinorWitness := ⟨35,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,31,62,125]⟩
def input036 : RawMinorWitness := ⟨36,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,4,9,18]⟩
def input037 : RawMinorWitness := ⟨37,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,21,43,87]⟩
def input038 : RawMinorWitness := ⟨38,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,15,30,61]⟩
def input039 : RawMinorWitness := ⟨39,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,27,55,111]⟩
def input040 : RawMinorWitness := ⟨40,4,#[3,4,5,6],#[0,1,2,3],#[1,2,5,10]⟩
def input041 : RawMinorWitness := ⟨41,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,18,37,75]⟩
def input042 : RawMinorWitness := ⟨42,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,10,20,40]⟩
def input043 : RawMinorWitness := ⟨43,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,29,59,118]⟩
def input044 : RawMinorWitness := ⟨44,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,7,14,29]⟩
def input045 : RawMinorWitness := ⟨45,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,23,47,94]⟩
def input046 : RawMinorWitness := ⟨46,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,13,26,52]⟩
def input047 : RawMinorWitness := ⟨47,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,25,50,100]⟩
def input048 : RawMinorWitness := ⟨48,3,#[4,5,6],#[0,1,2],#[1,3,7]⟩
def input049 : RawMinorWitness := ⟨49,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,17,35,70]⟩
def input050 : RawMinorWitness := ⟨50,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,9,19,38]⟩
def input051 : RawMinorWitness := ⟨51,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,30,60,120]⟩
def input052 : RawMinorWitness := ⟨52,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,5,11,23]⟩
def input053 : RawMinorWitness := ⟨53,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,20,41,83]⟩
def input054 : RawMinorWitness := ⟨54,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,14,28,56]⟩
def input055 : RawMinorWitness := ⟨55,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,26,53,106]⟩
def input056 : RawMinorWitness := ⟨56,4,#[3,4,5,6],#[0,1,2,3],#[1,3,6,13]⟩
def input057 : RawMinorWitness := ⟨57,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,19,39,79]⟩
def input058 : RawMinorWitness := ⟨58,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,11,22,44]⟩
def input059 : RawMinorWitness := ⟨59,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,28,57,115]⟩
def input060 : RawMinorWitness := ⟨60,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,6,12,25]⟩
def input061 : RawMinorWitness := ⟨61,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,22,45,90]⟩
def input062 : RawMinorWitness := ⟨62,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,12,24,49]⟩
def input063 : RawMinorWitness := ⟨63,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,24,48,97]⟩
def input064 : RawMinorWitness := ⟨64,1,#[6],#[0],#[1]⟩
def input065 : RawMinorWitness := ⟨65,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,16,32,65]⟩
def input066 : RawMinorWitness := ⟨66,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,8,16,33]⟩
def input067 : RawMinorWitness := ⟨67,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,31,63,126]⟩
def input068 : RawMinorWitness := ⟨68,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,4,8,17]⟩
def input069 : RawMinorWitness := ⟨69,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,21,42,84]⟩
def input070 : RawMinorWitness := ⟨70,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,15,31,62]⟩
def input071 : RawMinorWitness := ⟨71,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,27,54,108]⟩
def input072 : RawMinorWitness := ⟨72,4,#[3,4,5,6],#[0,1,2,3],#[1,2,4,9]⟩
def input073 : RawMinorWitness := ⟨73,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,18,36,72]⟩
def input074 : RawMinorWitness := ⟨74,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,10,21,43]⟩
def input075 : RawMinorWitness := ⟨75,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,29,58,117]⟩
def input076 : RawMinorWitness := ⟨76,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,7,15,30]⟩
def input077 : RawMinorWitness := ⟨77,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,23,46,93]⟩
def input078 : RawMinorWitness := ⟨78,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,13,27,55]⟩
def input079 : RawMinorWitness := ⟨79,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,25,51,103]⟩
def input080 : RawMinorWitness := ⟨80,3,#[4,5,6],#[0,1,2],#[1,2,5]⟩
def input081 : RawMinorWitness := ⟨81,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,17,34,69]⟩
def input082 : RawMinorWitness := ⟨82,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,9,18,37]⟩
def input083 : RawMinorWitness := ⟨83,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,30,61,123]⟩
def input084 : RawMinorWitness := ⟨84,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,5,10,20]⟩
def input085 : RawMinorWitness := ⟨85,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,20,40,80]⟩
def input086 : RawMinorWitness := ⟨86,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,14,29,59]⟩
def input087 : RawMinorWitness := ⟨87,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,26,52,105]⟩
def input088 : RawMinorWitness := ⟨88,4,#[3,4,5,6],#[0,1,2,3],#[1,3,7,14]⟩
def input089 : RawMinorWitness := ⟨89,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,19,38,76]⟩
def input090 : RawMinorWitness := ⟨90,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,11,23,47]⟩
def input091 : RawMinorWitness := ⟨91,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,28,56,112]⟩
def input092 : RawMinorWitness := ⟨92,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,6,13,26]⟩
def input093 : RawMinorWitness := ⟨93,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,22,44,89]⟩
def input094 : RawMinorWitness := ⟨94,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,12,25,50]⟩
def input095 : RawMinorWitness := ⟨95,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,24,49,98]⟩
def input096 : RawMinorWitness := ⟨96,2,#[5,6],#[0,1],#[1,3]⟩
def input097 : RawMinorWitness := ⟨97,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,16,33,67]⟩
def input098 : RawMinorWitness := ⟨98,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,8,17,35]⟩
def input099 : RawMinorWitness := ⟨99,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,31,62,124]⟩
def input100 : RawMinorWitness := ⟨100,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,4,9,19]⟩
def input101 : RawMinorWitness := ⟨101,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,21,43,86]⟩
def input102 : RawMinorWitness := ⟨102,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,15,30,60]⟩
def input103 : RawMinorWitness := ⟨103,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,27,55,110]⟩
def input104 : RawMinorWitness := ⟨104,4,#[3,4,5,6],#[0,1,2,3],#[1,2,5,11]⟩
def input105 : RawMinorWitness := ⟨105,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,18,37,74]⟩
def input106 : RawMinorWitness := ⟨106,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,10,20,41]⟩
def input107 : RawMinorWitness := ⟨107,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,29,59,119]⟩
def input108 : RawMinorWitness := ⟨108,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,7,14,28]⟩
def input109 : RawMinorWitness := ⟨109,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,23,47,95]⟩
def input110 : RawMinorWitness := ⟨110,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,13,26,53]⟩
def input111 : RawMinorWitness := ⟨111,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,25,50,101]⟩
def input112 : RawMinorWitness := ⟨112,3,#[4,5,6],#[0,1,2],#[1,3,6]⟩
def input113 : RawMinorWitness := ⟨113,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,8,17,35,71]⟩
def input114 : RawMinorWitness := ⟨114,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,4,9,19,39]⟩
def input115 : RawMinorWitness := ⟨115,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,15,30,60,121]⟩
def input116 : RawMinorWitness := ⟨116,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,2,5,11,22]⟩
def input117 : RawMinorWitness := ⟨117,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,10,20,41,82]⟩
def input118 : RawMinorWitness := ⟨118,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,7,14,28,57]⟩
def input119 : RawMinorWitness := ⟨119,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,13,26,53,107]⟩
def input120 : RawMinorWitness := ⟨120,4,#[3,4,5,6],#[0,1,2,3],#[1,3,6,12]⟩
def input121 : RawMinorWitness := ⟨121,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,4,9,19,39,78]⟩
def input122 : RawMinorWitness := ⟨122,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,2,5,11,22,45]⟩
def input123 : RawMinorWitness := ⟨123,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,7,14,28,57,114]⟩
def input124 : RawMinorWitness := ⟨124,5,#[2,3,4,5,6],#[0,1,2,3,4],#[1,3,6,12,24]⟩
def input125 : RawMinorWitness := ⟨125,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,2,5,11,22,45,91]⟩
def input126 : RawMinorWitness := ⟨126,6,#[1,2,3,4,5,6],#[0,1,2,3,4,5],#[1,3,6,12,24,48]⟩
def input127 : RawMinorWitness := ⟨127,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[1,3,6,12,24,48,96]⟩

def getInput (m : Nat) : RawMinorWitness :=
  if m < 64 then
    if m < 32 then
      if m < 16 then
        if m < 8 then
          if m < 4 then
            if m < 2 then
              if m = 1 then input001 else default
            else
              if m < 3 then
                if m = 2 then input002 else default
              else
                if m = 3 then input003 else default
          else
            if m < 6 then
              if m < 5 then
                if m = 4 then input004 else default
              else
                if m = 5 then input005 else default
            else
              if m < 7 then
                if m = 6 then input006 else default
              else
                if m = 7 then input007 else default
        else
          if m < 12 then
            if m < 10 then
              if m < 9 then
                if m = 8 then input008 else default
              else
                if m = 9 then input009 else default
            else
              if m < 11 then
                if m = 10 then input010 else default
              else
                if m = 11 then input011 else default
          else
            if m < 14 then
              if m < 13 then
                if m = 12 then input012 else default
              else
                if m = 13 then input013 else default
            else
              if m < 15 then
                if m = 14 then input014 else default
              else
                if m = 15 then input015 else default
      else
        if m < 24 then
          if m < 20 then
            if m < 18 then
              if m < 17 then
                if m = 16 then input016 else default
              else
                if m = 17 then input017 else default
            else
              if m < 19 then
                if m = 18 then input018 else default
              else
                if m = 19 then input019 else default
          else
            if m < 22 then
              if m < 21 then
                if m = 20 then input020 else default
              else
                if m = 21 then input021 else default
            else
              if m < 23 then
                if m = 22 then input022 else default
              else
                if m = 23 then input023 else default
        else
          if m < 28 then
            if m < 26 then
              if m < 25 then
                if m = 24 then input024 else default
              else
                if m = 25 then input025 else default
            else
              if m < 27 then
                if m = 26 then input026 else default
              else
                if m = 27 then input027 else default
          else
            if m < 30 then
              if m < 29 then
                if m = 28 then input028 else default
              else
                if m = 29 then input029 else default
            else
              if m < 31 then
                if m = 30 then input030 else default
              else
                if m = 31 then input031 else default
    else
      if m < 48 then
        if m < 40 then
          if m < 36 then
            if m < 34 then
              if m < 33 then
                if m = 32 then input032 else default
              else
                if m = 33 then input033 else default
            else
              if m < 35 then
                if m = 34 then input034 else default
              else
                if m = 35 then input035 else default
          else
            if m < 38 then
              if m < 37 then
                if m = 36 then input036 else default
              else
                if m = 37 then input037 else default
            else
              if m < 39 then
                if m = 38 then input038 else default
              else
                if m = 39 then input039 else default
        else
          if m < 44 then
            if m < 42 then
              if m < 41 then
                if m = 40 then input040 else default
              else
                if m = 41 then input041 else default
            else
              if m < 43 then
                if m = 42 then input042 else default
              else
                if m = 43 then input043 else default
          else
            if m < 46 then
              if m < 45 then
                if m = 44 then input044 else default
              else
                if m = 45 then input045 else default
            else
              if m < 47 then
                if m = 46 then input046 else default
              else
                if m = 47 then input047 else default
      else
        if m < 56 then
          if m < 52 then
            if m < 50 then
              if m < 49 then
                if m = 48 then input048 else default
              else
                if m = 49 then input049 else default
            else
              if m < 51 then
                if m = 50 then input050 else default
              else
                if m = 51 then input051 else default
          else
            if m < 54 then
              if m < 53 then
                if m = 52 then input052 else default
              else
                if m = 53 then input053 else default
            else
              if m < 55 then
                if m = 54 then input054 else default
              else
                if m = 55 then input055 else default
        else
          if m < 60 then
            if m < 58 then
              if m < 57 then
                if m = 56 then input056 else default
              else
                if m = 57 then input057 else default
            else
              if m < 59 then
                if m = 58 then input058 else default
              else
                if m = 59 then input059 else default
          else
            if m < 62 then
              if m < 61 then
                if m = 60 then input060 else default
              else
                if m = 61 then input061 else default
            else
              if m < 63 then
                if m = 62 then input062 else default
              else
                if m = 63 then input063 else default
  else
    if m < 96 then
      if m < 80 then
        if m < 72 then
          if m < 68 then
            if m < 66 then
              if m < 65 then
                if m = 64 then input064 else default
              else
                if m = 65 then input065 else default
            else
              if m < 67 then
                if m = 66 then input066 else default
              else
                if m = 67 then input067 else default
          else
            if m < 70 then
              if m < 69 then
                if m = 68 then input068 else default
              else
                if m = 69 then input069 else default
            else
              if m < 71 then
                if m = 70 then input070 else default
              else
                if m = 71 then input071 else default
        else
          if m < 76 then
            if m < 74 then
              if m < 73 then
                if m = 72 then input072 else default
              else
                if m = 73 then input073 else default
            else
              if m < 75 then
                if m = 74 then input074 else default
              else
                if m = 75 then input075 else default
          else
            if m < 78 then
              if m < 77 then
                if m = 76 then input076 else default
              else
                if m = 77 then input077 else default
            else
              if m < 79 then
                if m = 78 then input078 else default
              else
                if m = 79 then input079 else default
      else
        if m < 88 then
          if m < 84 then
            if m < 82 then
              if m < 81 then
                if m = 80 then input080 else default
              else
                if m = 81 then input081 else default
            else
              if m < 83 then
                if m = 82 then input082 else default
              else
                if m = 83 then input083 else default
          else
            if m < 86 then
              if m < 85 then
                if m = 84 then input084 else default
              else
                if m = 85 then input085 else default
            else
              if m < 87 then
                if m = 86 then input086 else default
              else
                if m = 87 then input087 else default
        else
          if m < 92 then
            if m < 90 then
              if m < 89 then
                if m = 88 then input088 else default
              else
                if m = 89 then input089 else default
            else
              if m < 91 then
                if m = 90 then input090 else default
              else
                if m = 91 then input091 else default
          else
            if m < 94 then
              if m < 93 then
                if m = 92 then input092 else default
              else
                if m = 93 then input093 else default
            else
              if m < 95 then
                if m = 94 then input094 else default
              else
                if m = 95 then input095 else default
    else
      if m < 112 then
        if m < 104 then
          if m < 100 then
            if m < 98 then
              if m < 97 then
                if m = 96 then input096 else default
              else
                if m = 97 then input097 else default
            else
              if m < 99 then
                if m = 98 then input098 else default
              else
                if m = 99 then input099 else default
          else
            if m < 102 then
              if m < 101 then
                if m = 100 then input100 else default
              else
                if m = 101 then input101 else default
            else
              if m < 103 then
                if m = 102 then input102 else default
              else
                if m = 103 then input103 else default
        else
          if m < 108 then
            if m < 106 then
              if m < 105 then
                if m = 104 then input104 else default
              else
                if m = 105 then input105 else default
            else
              if m < 107 then
                if m = 106 then input106 else default
              else
                if m = 107 then input107 else default
          else
            if m < 110 then
              if m < 109 then
                if m = 108 then input108 else default
              else
                if m = 109 then input109 else default
            else
              if m < 111 then
                if m = 110 then input110 else default
              else
                if m = 111 then input111 else default
      else
        if m < 120 then
          if m < 116 then
            if m < 114 then
              if m < 113 then
                if m = 112 then input112 else default
              else
                if m = 113 then input113 else default
            else
              if m < 115 then
                if m = 114 then input114 else default
              else
                if m = 115 then input115 else default
          else
            if m < 118 then
              if m < 117 then
                if m = 116 then input116 else default
              else
                if m = 117 then input117 else default
            else
              if m < 119 then
                if m = 118 then input118 else default
              else
                if m = 119 then input119 else default
        else
          if m < 124 then
            if m < 122 then
              if m < 121 then
                if m = 120 then input120 else default
              else
                if m = 121 then input121 else default
            else
              if m < 123 then
                if m = 122 then input122 else default
              else
                if m = 123 then input123 else default
          else
            if m < 126 then
              if m < 125 then
                if m = 124 then input124 else default
              else
                if m = 125 then input125 else default
            else
              if m < 127 then
                if m = 126 then input126 else default
              else
                if m = 127 then input127 else default

def output001 : RawMinorWitness := ⟨1,1,#[0],#[0],#[1]⟩
def output002 : RawMinorWitness := ⟨2,2,#[0,1],#[0,1],#[2,1]⟩
def output003 : RawMinorWitness := ⟨3,2,#[0,1],#[0,1],#[2,3]⟩
def output004 : RawMinorWitness := ⟨4,3,#[0,1,2],#[0,1,2],#[4,2,1]⟩
def output005 : RawMinorWitness := ⟨5,3,#[0,1,2],#[0,1,2],#[4,2,5]⟩
def output006 : RawMinorWitness := ⟨6,3,#[0,1,2],#[0,1,2],#[4,6,7]⟩
def output007 : RawMinorWitness := ⟨7,3,#[0,1,2],#[0,1,2],#[4,6,3]⟩
def output008 : RawMinorWitness := ⟨8,4,#[0,1,2,3],#[0,1,2,3],#[8,4,2,1]⟩
def output009 : RawMinorWitness := ⟨9,4,#[0,1,2,3],#[0,1,2,3],#[8,4,2,9]⟩
def output010 : RawMinorWitness := ⟨10,4,#[0,1,2,3],#[0,1,2,3],#[8,4,10,5]⟩
def output011 : RawMinorWitness := ⟨11,4,#[0,1,2,3],#[0,1,2,3],#[8,4,10,13]⟩
def output012 : RawMinorWitness := ⟨12,4,#[0,1,2,3],#[0,1,2,3],#[8,12,14,15]⟩
def output013 : RawMinorWitness := ⟨13,4,#[0,1,2,3],#[0,1,2,3],#[8,12,14,7]⟩
def output014 : RawMinorWitness := ⟨14,4,#[0,1,2,3],#[0,1,2,3],#[8,12,6,11]⟩
def output015 : RawMinorWitness := ⟨15,4,#[0,1,2,3],#[0,1,2,3],#[8,12,6,3]⟩
def output016 : RawMinorWitness := ⟨16,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,4,2,1]⟩
def output017 : RawMinorWitness := ⟨17,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,4,2,17]⟩
def output018 : RawMinorWitness := ⟨18,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,4,18,9]⟩
def output019 : RawMinorWitness := ⟨19,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,4,18,25]⟩
def output020 : RawMinorWitness := ⟨20,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,20,10,21]⟩
def output021 : RawMinorWitness := ⟨21,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,20,10,5]⟩
def output022 : RawMinorWitness := ⟨22,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,20,26,29]⟩
def output023 : RawMinorWitness := ⟨23,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,8,20,26,13]⟩
def output024 : RawMinorWitness := ⟨24,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,28,30,31]⟩
def output025 : RawMinorWitness := ⟨25,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,28,30,15]⟩
def output026 : RawMinorWitness := ⟨26,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,28,14,23]⟩
def output027 : RawMinorWitness := ⟨27,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,28,14,7]⟩
def output028 : RawMinorWitness := ⟨28,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,12,22,27]⟩
def output029 : RawMinorWitness := ⟨29,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,12,22,11]⟩
def output030 : RawMinorWitness := ⟨30,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,12,6,19]⟩
def output031 : RawMinorWitness := ⟨31,5,#[0,1,2,3,4],#[0,1,2,3,4],#[16,24,12,6,3]⟩
def output032 : RawMinorWitness := ⟨32,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,4,2,1]⟩
def output033 : RawMinorWitness := ⟨33,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,4,2,33]⟩
def output034 : RawMinorWitness := ⟨34,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,4,34,17]⟩
def output035 : RawMinorWitness := ⟨35,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,4,34,49]⟩
def output036 : RawMinorWitness := ⟨36,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,36,18,9]⟩
def output037 : RawMinorWitness := ⟨37,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,36,18,41]⟩
def output038 : RawMinorWitness := ⟨38,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,36,50,25]⟩
def output039 : RawMinorWitness := ⟨39,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,8,36,50,57]⟩
def output040 : RawMinorWitness := ⟨40,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,20,42,21]⟩
def output041 : RawMinorWitness := ⟨41,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,20,42,53]⟩
def output042 : RawMinorWitness := ⟨42,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,20,10,5]⟩
def output043 : RawMinorWitness := ⟨43,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,20,10,37]⟩
def output044 : RawMinorWitness := ⟨44,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,52,58,29]⟩
def output045 : RawMinorWitness := ⟨45,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,52,58,61]⟩
def output046 : RawMinorWitness := ⟨46,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,52,26,13]⟩
def output047 : RawMinorWitness := ⟨47,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,16,40,52,26,45]⟩
def output048 : RawMinorWitness := ⟨48,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,60,62,63]⟩
def output049 : RawMinorWitness := ⟨49,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,60,62,31]⟩
def output050 : RawMinorWitness := ⟨50,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,60,30,47]⟩
def output051 : RawMinorWitness := ⟨51,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,60,30,15]⟩
def output052 : RawMinorWitness := ⟨52,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,28,46,23]⟩
def output053 : RawMinorWitness := ⟨53,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,28,46,55]⟩
def output054 : RawMinorWitness := ⟨54,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,28,14,7]⟩
def output055 : RawMinorWitness := ⟨55,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,56,28,14,39]⟩
def output056 : RawMinorWitness := ⟨56,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,44,54,27]⟩
def output057 : RawMinorWitness := ⟨57,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,44,54,59]⟩
def output058 : RawMinorWitness := ⟨58,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,44,22,11]⟩
def output059 : RawMinorWitness := ⟨59,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,44,22,43]⟩
def output060 : RawMinorWitness := ⟨60,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,12,38,51]⟩
def output061 : RawMinorWitness := ⟨61,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,12,38,19]⟩
def output062 : RawMinorWitness := ⟨62,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,12,6,35]⟩
def output063 : RawMinorWitness := ⟨63,6,#[0,1,2,3,4,5],#[0,1,2,3,4,5],#[32,48,24,12,6,3]⟩
def output064 : RawMinorWitness := ⟨64,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,4,2,1]⟩
def output065 : RawMinorWitness := ⟨65,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,4,2,65]⟩
def output066 : RawMinorWitness := ⟨66,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,4,66,33]⟩
def output067 : RawMinorWitness := ⟨67,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,4,66,97]⟩
def output068 : RawMinorWitness := ⟨68,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,68,34,17]⟩
def output069 : RawMinorWitness := ⟨69,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,68,34,81]⟩
def output070 : RawMinorWitness := ⟨70,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,68,98,49]⟩
def output071 : RawMinorWitness := ⟨71,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,8,68,98,113]⟩
def output072 : RawMinorWitness := ⟨72,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,36,18,73]⟩
def output073 : RawMinorWitness := ⟨73,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,36,18,9]⟩
def output074 : RawMinorWitness := ⟨74,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,36,82,105]⟩
def output075 : RawMinorWitness := ⟨75,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,36,82,41]⟩
def output076 : RawMinorWitness := ⟨76,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,100,50,89]⟩
def output077 : RawMinorWitness := ⟨77,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,100,50,25]⟩
def output078 : RawMinorWitness := ⟨78,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,100,114,121]⟩
def output079 : RawMinorWitness := ⟨79,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,16,72,100,114,57]⟩
def output080 : RawMinorWitness := ⟨80,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,84,42,85]⟩
def output081 : RawMinorWitness := ⟨81,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,84,42,21]⟩
def output082 : RawMinorWitness := ⟨82,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,84,106,117]⟩
def output083 : RawMinorWitness := ⟨83,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,84,106,53]⟩
def output084 : RawMinorWitness := ⟨84,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,20,10,69]⟩
def output085 : RawMinorWitness := ⟨85,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,20,10,5]⟩
def output086 : RawMinorWitness := ⟨86,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,20,74,101]⟩
def output087 : RawMinorWitness := ⟨87,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,40,20,74,37]⟩
def output088 : RawMinorWitness := ⟨88,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,116,58,29]⟩
def output089 : RawMinorWitness := ⟨89,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,116,58,93]⟩
def output090 : RawMinorWitness := ⟨90,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,116,122,61]⟩
def output091 : RawMinorWitness := ⟨91,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,116,122,125]⟩
def output092 : RawMinorWitness := ⟨92,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,52,26,13]⟩
def output093 : RawMinorWitness := ⟨93,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,52,26,77]⟩
def output094 : RawMinorWitness := ⟨94,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,52,90,45]⟩
def output095 : RawMinorWitness := ⟨95,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,32,80,104,52,90,109]⟩
def output096 : RawMinorWitness := ⟨96,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,124,126,127]⟩
def output097 : RawMinorWitness := ⟨97,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,124,126,63]⟩
def output098 : RawMinorWitness := ⟨98,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,124,62,95]⟩
def output099 : RawMinorWitness := ⟨99,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,124,62,31]⟩
def output100 : RawMinorWitness := ⟨100,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,60,94,47]⟩
def output101 : RawMinorWitness := ⟨101,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,60,94,111]⟩
def output102 : RawMinorWitness := ⟨102,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,60,30,15]⟩
def output103 : RawMinorWitness := ⟨103,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,120,60,30,79]⟩
def output104 : RawMinorWitness := ⟨104,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,92,46,23]⟩
def output105 : RawMinorWitness := ⟨105,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,92,46,87]⟩
def output106 : RawMinorWitness := ⟨106,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,92,110,55]⟩
def output107 : RawMinorWitness := ⟨107,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,92,110,119]⟩
def output108 : RawMinorWitness := ⟨108,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,28,14,71]⟩
def output109 : RawMinorWitness := ⟨109,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,28,14,7]⟩
def output110 : RawMinorWitness := ⟨110,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,28,78,103]⟩
def output111 : RawMinorWitness := ⟨111,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,112,56,28,78,39]⟩
def output112 : RawMinorWitness := ⟨112,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,108,54,91]⟩
def output113 : RawMinorWitness := ⟨113,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,108,54,27]⟩
def output114 : RawMinorWitness := ⟨114,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,108,118,123]⟩
def output115 : RawMinorWitness := ⟨115,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,108,118,59]⟩
def output116 : RawMinorWitness := ⟨116,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,44,22,11]⟩
def output117 : RawMinorWitness := ⟨117,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,44,22,75]⟩
def output118 : RawMinorWitness := ⟨118,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,44,86,43]⟩
def output119 : RawMinorWitness := ⟨119,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,88,44,86,107]⟩
def output120 : RawMinorWitness := ⟨120,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,76,102,51]⟩
def output121 : RawMinorWitness := ⟨121,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,76,102,115]⟩
def output122 : RawMinorWitness := ⟨122,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,76,38,19]⟩
def output123 : RawMinorWitness := ⟨123,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,76,38,83]⟩
def output124 : RawMinorWitness := ⟨124,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,12,70,99]⟩
def output125 : RawMinorWitness := ⟨125,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,12,70,35]⟩
def output126 : RawMinorWitness := ⟨126,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,12,6,67]⟩
def output127 : RawMinorWitness := ⟨127,7,#[0,1,2,3,4,5,6],#[0,1,2,3,4,5,6],#[64,96,48,24,12,6,3]⟩

def getOutput (m : Nat) : RawMinorWitness :=
  if m < 64 then
    if m < 32 then
      if m < 16 then
        if m < 8 then
          if m < 4 then
            if m < 2 then
              if m = 1 then output001 else default
            else
              if m < 3 then
                if m = 2 then output002 else default
              else
                if m = 3 then output003 else default
          else
            if m < 6 then
              if m < 5 then
                if m = 4 then output004 else default
              else
                if m = 5 then output005 else default
            else
              if m < 7 then
                if m = 6 then output006 else default
              else
                if m = 7 then output007 else default
        else
          if m < 12 then
            if m < 10 then
              if m < 9 then
                if m = 8 then output008 else default
              else
                if m = 9 then output009 else default
            else
              if m < 11 then
                if m = 10 then output010 else default
              else
                if m = 11 then output011 else default
          else
            if m < 14 then
              if m < 13 then
                if m = 12 then output012 else default
              else
                if m = 13 then output013 else default
            else
              if m < 15 then
                if m = 14 then output014 else default
              else
                if m = 15 then output015 else default
      else
        if m < 24 then
          if m < 20 then
            if m < 18 then
              if m < 17 then
                if m = 16 then output016 else default
              else
                if m = 17 then output017 else default
            else
              if m < 19 then
                if m = 18 then output018 else default
              else
                if m = 19 then output019 else default
          else
            if m < 22 then
              if m < 21 then
                if m = 20 then output020 else default
              else
                if m = 21 then output021 else default
            else
              if m < 23 then
                if m = 22 then output022 else default
              else
                if m = 23 then output023 else default
        else
          if m < 28 then
            if m < 26 then
              if m < 25 then
                if m = 24 then output024 else default
              else
                if m = 25 then output025 else default
            else
              if m < 27 then
                if m = 26 then output026 else default
              else
                if m = 27 then output027 else default
          else
            if m < 30 then
              if m < 29 then
                if m = 28 then output028 else default
              else
                if m = 29 then output029 else default
            else
              if m < 31 then
                if m = 30 then output030 else default
              else
                if m = 31 then output031 else default
    else
      if m < 48 then
        if m < 40 then
          if m < 36 then
            if m < 34 then
              if m < 33 then
                if m = 32 then output032 else default
              else
                if m = 33 then output033 else default
            else
              if m < 35 then
                if m = 34 then output034 else default
              else
                if m = 35 then output035 else default
          else
            if m < 38 then
              if m < 37 then
                if m = 36 then output036 else default
              else
                if m = 37 then output037 else default
            else
              if m < 39 then
                if m = 38 then output038 else default
              else
                if m = 39 then output039 else default
        else
          if m < 44 then
            if m < 42 then
              if m < 41 then
                if m = 40 then output040 else default
              else
                if m = 41 then output041 else default
            else
              if m < 43 then
                if m = 42 then output042 else default
              else
                if m = 43 then output043 else default
          else
            if m < 46 then
              if m < 45 then
                if m = 44 then output044 else default
              else
                if m = 45 then output045 else default
            else
              if m < 47 then
                if m = 46 then output046 else default
              else
                if m = 47 then output047 else default
      else
        if m < 56 then
          if m < 52 then
            if m < 50 then
              if m < 49 then
                if m = 48 then output048 else default
              else
                if m = 49 then output049 else default
            else
              if m < 51 then
                if m = 50 then output050 else default
              else
                if m = 51 then output051 else default
          else
            if m < 54 then
              if m < 53 then
                if m = 52 then output052 else default
              else
                if m = 53 then output053 else default
            else
              if m < 55 then
                if m = 54 then output054 else default
              else
                if m = 55 then output055 else default
        else
          if m < 60 then
            if m < 58 then
              if m < 57 then
                if m = 56 then output056 else default
              else
                if m = 57 then output057 else default
            else
              if m < 59 then
                if m = 58 then output058 else default
              else
                if m = 59 then output059 else default
          else
            if m < 62 then
              if m < 61 then
                if m = 60 then output060 else default
              else
                if m = 61 then output061 else default
            else
              if m < 63 then
                if m = 62 then output062 else default
              else
                if m = 63 then output063 else default
  else
    if m < 96 then
      if m < 80 then
        if m < 72 then
          if m < 68 then
            if m < 66 then
              if m < 65 then
                if m = 64 then output064 else default
              else
                if m = 65 then output065 else default
            else
              if m < 67 then
                if m = 66 then output066 else default
              else
                if m = 67 then output067 else default
          else
            if m < 70 then
              if m < 69 then
                if m = 68 then output068 else default
              else
                if m = 69 then output069 else default
            else
              if m < 71 then
                if m = 70 then output070 else default
              else
                if m = 71 then output071 else default
        else
          if m < 76 then
            if m < 74 then
              if m < 73 then
                if m = 72 then output072 else default
              else
                if m = 73 then output073 else default
            else
              if m < 75 then
                if m = 74 then output074 else default
              else
                if m = 75 then output075 else default
          else
            if m < 78 then
              if m < 77 then
                if m = 76 then output076 else default
              else
                if m = 77 then output077 else default
            else
              if m < 79 then
                if m = 78 then output078 else default
              else
                if m = 79 then output079 else default
      else
        if m < 88 then
          if m < 84 then
            if m < 82 then
              if m < 81 then
                if m = 80 then output080 else default
              else
                if m = 81 then output081 else default
            else
              if m < 83 then
                if m = 82 then output082 else default
              else
                if m = 83 then output083 else default
          else
            if m < 86 then
              if m < 85 then
                if m = 84 then output084 else default
              else
                if m = 85 then output085 else default
            else
              if m < 87 then
                if m = 86 then output086 else default
              else
                if m = 87 then output087 else default
        else
          if m < 92 then
            if m < 90 then
              if m < 89 then
                if m = 88 then output088 else default
              else
                if m = 89 then output089 else default
            else
              if m < 91 then
                if m = 90 then output090 else default
              else
                if m = 91 then output091 else default
          else
            if m < 94 then
              if m < 93 then
                if m = 92 then output092 else default
              else
                if m = 93 then output093 else default
            else
              if m < 95 then
                if m = 94 then output094 else default
              else
                if m = 95 then output095 else default
    else
      if m < 112 then
        if m < 104 then
          if m < 100 then
            if m < 98 then
              if m < 97 then
                if m = 96 then output096 else default
              else
                if m = 97 then output097 else default
            else
              if m < 99 then
                if m = 98 then output098 else default
              else
                if m = 99 then output099 else default
          else
            if m < 102 then
              if m < 101 then
                if m = 100 then output100 else default
              else
                if m = 101 then output101 else default
            else
              if m < 103 then
                if m = 102 then output102 else default
              else
                if m = 103 then output103 else default
        else
          if m < 108 then
            if m < 106 then
              if m < 105 then
                if m = 104 then output104 else default
              else
                if m = 105 then output105 else default
            else
              if m < 107 then
                if m = 106 then output106 else default
              else
                if m = 107 then output107 else default
          else
            if m < 110 then
              if m < 109 then
                if m = 108 then output108 else default
              else
                if m = 109 then output109 else default
            else
              if m < 111 then
                if m = 110 then output110 else default
              else
                if m = 111 then output111 else default
      else
        if m < 120 then
          if m < 116 then
            if m < 114 then
              if m < 113 then
                if m = 112 then output112 else default
              else
                if m = 113 then output113 else default
            else
              if m < 115 then
                if m = 114 then output114 else default
              else
                if m = 115 then output115 else default
          else
            if m < 118 then
              if m < 117 then
                if m = 116 then output116 else default
              else
                if m = 117 then output117 else default
            else
              if m < 119 then
                if m = 118 then output118 else default
              else
                if m = 119 then output119 else default
        else
          if m < 124 then
            if m < 122 then
              if m < 121 then
                if m = 120 then output120 else default
              else
                if m = 121 then output121 else default
            else
              if m < 123 then
                if m = 122 then output122 else default
              else
                if m = 123 then output123 else default
          else
            if m < 126 then
              if m < 125 then
                if m = 124 then output124 else default
              else
                if m = 125 then output125 else default
            else
              if m < 127 then
                if m = 126 then output126 else default
              else
                if m = 127 then output127 else default

end TanukiT72.ContractionData
