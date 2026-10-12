import P_6_2.output_graph_branch_cover_verification.Case1173Part000
import P_6_2.output_graph_branch_cover_verification.Case1173Part001
import P_6_2.output_graph_branch_cover_verification.Case1173Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1173

def nodeCount : Nat := 5673
def rootIndex : Nat := 5672
def caseKey : Nat := 8877474192

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,3,5,5,6,6,8,8,3,5,5,7,6,8,8,10,4,4,6,6,7,7,9,9,3,5,5,7,4,6,6,8,4,4,6,6,5,5,7,7,6,8,8,10,7,9,9,11,5,5,7,7,6,6,8,8,3,5,5,7,6,8,8,10,6,6,8,8,9,9,11,11,4,6,6,8,7,9,9,11,5,5,7,7,8,8,10,10,4,6,6,8,5,7,7,9,5,5,7,7,6,6,8,8,5,7,7,9,6,8,8,10,4,4,6,6,5,5,7,7,4,4,4,4,5,5,5,5,5,7,5,7,6,8,6,8,5,5,5,5,6,6,6,6,4,6,4,6,5,7,5,7,7,7,7,7,6,6,6,6,6,8,6,8,5,7,5,7,8,8,8,8,7,7,7,7,5,7,5,7,4,6,4,6,5,5,5,5,6,6,6,6,6,8,6,8,7,9,7,9,8,8,8,8,9,9,9,9,7,9,7,9,8,10,8,10,6,6,6,6,5,5,5,5,5,7,5,7,4,6,4,6,9,9,9,9,8,8,8,8,6,8,6,8,5,7,5,7]
def originalPoints : Array Nat := #[0,1,2,3,12,13,14,15,16,17,18,19,28,29,30,31,48,49,50,51,60,61,62,63,32,33,34,35,44,45,46,47,64,65,66,67,76,77,78,79,80,81,82,83,92,93,94,95,112,113,114,115,124,125,126,127,96,97,98,99,108,109,110,111,192,193,194,195,204,205,206,207,208,209,210,211,220,221,222,223,240,241,242,243,252,253,254,255,224,225,226,227,236,237,238,239,128,129,130,131,140,141,142,143,144,145,146,147,156,157,158,159,176,177,178,179,188,189,190,191,160,161,162,163,172,173,174,175,4,5,6,7,8,9,10,11,20,21,22,23,24,25,26,27,52,53,54,55,56,57,58,59,36,37,38,39,40,41,42,43,68,69,70,71,72,73,74,75,84,85,86,87,88,89,90,91,116,117,118,119,120,121,122,123,100,101,102,103,104,105,106,107,196,197,198,199,200,201,202,203,212,213,214,215,216,217,218,219,244,245,246,247,248,249,250,251,228,229,230,231,232,233,234,235,132,133,134,135,136,137,138,139,148,149,150,151,152,153,154,155,180,181,182,183,184,185,186,187,164,165,166,167,168,169,170,171]
def profileRows : Array Nat := #[61,1,14,2,172,4,200,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 89 then (if b < 44 then (if b < 22 then (if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else (if b < 16 then (if b < 13 then (if b < 12 then rowBlock00011 else rowBlock00012) else (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015))) else (if b < 19 then (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018)) else (if b < 20 then rowBlock00019 else (if b < 21 then rowBlock00020 else rowBlock00021))))) else (if b < 33 then (if b < 27 then (if b < 24 then (if b < 23 then rowBlock00022 else rowBlock00023) else (if b < 25 then rowBlock00024 else (if b < 26 then rowBlock00025 else rowBlock00026))) else (if b < 30 then (if b < 28 then rowBlock00027 else (if b < 29 then rowBlock00028 else rowBlock00029)) else (if b < 31 then rowBlock00030 else (if b < 32 then rowBlock00031 else rowBlock00032)))) else (if b < 38 then (if b < 35 then (if b < 34 then rowBlock00033 else rowBlock00034) else (if b < 36 then rowBlock00035 else (if b < 37 then rowBlock00036 else rowBlock00037))) else (if b < 41 then (if b < 39 then rowBlock00038 else (if b < 40 then rowBlock00039 else rowBlock00040)) else (if b < 42 then rowBlock00041 else (if b < 43 then rowBlock00042 else rowBlock00043)))))) else (if b < 66 then (if b < 55 then (if b < 49 then (if b < 46 then (if b < 45 then rowBlock00044 else rowBlock00045) else (if b < 47 then rowBlock00046 else (if b < 48 then rowBlock00047 else rowBlock00048))) else (if b < 52 then (if b < 50 then rowBlock00049 else (if b < 51 then rowBlock00050 else rowBlock00051)) else (if b < 53 then rowBlock00052 else (if b < 54 then rowBlock00053 else rowBlock00054)))) else (if b < 60 then (if b < 57 then (if b < 56 then rowBlock00055 else rowBlock00056) else (if b < 58 then rowBlock00057 else (if b < 59 then rowBlock00058 else rowBlock00059))) else (if b < 63 then (if b < 61 then rowBlock00060 else (if b < 62 then rowBlock00061 else rowBlock00062)) else (if b < 64 then rowBlock00063 else (if b < 65 then rowBlock00064 else rowBlock00065))))) else (if b < 77 then (if b < 71 then (if b < 68 then (if b < 67 then rowBlock00066 else rowBlock00067) else (if b < 69 then rowBlock00068 else (if b < 70 then rowBlock00069 else rowBlock00070))) else (if b < 74 then (if b < 72 then rowBlock00071 else (if b < 73 then rowBlock00072 else rowBlock00073)) else (if b < 75 then rowBlock00074 else (if b < 76 then rowBlock00075 else rowBlock00076)))) else (if b < 83 then (if b < 80 then (if b < 78 then rowBlock00077 else (if b < 79 then rowBlock00078 else rowBlock00079)) else (if b < 81 then rowBlock00080 else (if b < 82 then rowBlock00081 else rowBlock00082))) else (if b < 86 then (if b < 84 then rowBlock00083 else (if b < 85 then rowBlock00084 else rowBlock00085)) else (if b < 87 then rowBlock00086 else (if b < 88 then rowBlock00087 else rowBlock00088))))))) else #[]

def getRow (i : Nat) : RawCachedBranchRow :=
  (rowBlock (i / 64)).getD (i % 64) default

def getNode (i : Nat) : RawBranchNode := (getRow i).node
def getSpanIndex (i : Nat) : Nat := (getRow i).spanIndex
def getStabilizerMask (i : Nat) : Nat := (getRow i).stabilizerMask
def getTransitionRefs (i : Nat) : Array Nat := (getRow i).transitionRefs
def getDescriptorRef (i : Nat) : Nat := (getRow i).descriptorRef
def getWeight (i : Nat) : Nat := weights.getD i 0
def getOriginalPoint (i : Nat) : Nat := originalPoints.getD i 0
def getProfileRow (i : Nat) : Nat := profileRows.getD i 0

end TanukiP62.OutputGraphBranchCover.Case1173
