import P_6_2.output_graph_branch_cover_verification.Case1147Part000
import P_6_2.output_graph_branch_cover_verification.Case1147Part001
import P_6_2.output_graph_branch_cover_verification.Case1147Part002
import P_6_2.output_graph_branch_cover_verification.Case1147Part003

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1147

def nodeCount : Nat := 6409
def rootIndex : Nat := 6408
def caseKey : Nat := 8876425616

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,3,5,5,6,6,8,8,3,5,5,7,6,8,8,10,4,4,6,6,7,7,9,9,3,5,5,7,4,6,6,8,4,4,6,6,5,5,7,7,4,6,6,8,5,7,7,9,7,7,9,9,8,8,10,10,3,5,5,7,4,6,6,8,6,6,8,8,7,7,9,9,4,6,6,8,5,7,7,9,5,5,7,7,6,6,8,8,4,6,6,8,7,9,9,11,5,5,7,7,8,8,10,10,3,5,5,7,6,8,8,10,6,6,8,8,9,9,11,11,4,4,4,4,5,5,5,5,5,7,5,7,6,8,6,8,5,5,5,5,6,6,6,6,4,6,4,6,5,7,5,7,7,7,7,7,6,6,6,6,6,8,6,8,5,7,5,7,6,6,6,6,5,5,5,5,7,9,7,9,6,8,6,8,7,7,7,7,6,6,6,6,8,10,8,10,7,9,7,9,6,6,6,6,5,5,5,5,5,7,5,7,4,6,4,6,8,8,8,8,9,9,9,9,7,9,7,9,8,10,8,10,5,5,5,5,6,6,6,6,6,8,6,8,7,9,7,9]
def originalPoints : Array Nat := #[0,1,2,3,12,13,14,15,16,17,18,19,28,29,30,31,32,33,34,35,44,45,46,47,48,49,50,51,60,61,62,63,64,65,66,67,76,77,78,79,80,81,82,83,92,93,94,95,96,97,98,99,108,109,110,111,112,113,114,115,124,125,126,127,160,161,162,163,172,173,174,175,176,177,178,179,188,189,190,191,128,129,130,131,140,141,142,143,144,145,146,147,156,157,158,159,224,225,226,227,236,237,238,239,240,241,242,243,252,253,254,255,192,193,194,195,204,205,206,207,208,209,210,211,220,221,222,223,4,5,6,7,8,9,10,11,20,21,22,23,24,25,26,27,36,37,38,39,40,41,42,43,52,53,54,55,56,57,58,59,68,69,70,71,72,73,74,75,84,85,86,87,88,89,90,91,100,101,102,103,104,105,106,107,116,117,118,119,120,121,122,123,164,165,166,167,168,169,170,171,180,181,182,183,184,185,186,187,132,133,134,135,136,137,138,139,148,149,150,151,152,153,154,155,228,229,230,231,232,233,234,235,244,245,246,247,248,249,250,251,196,197,198,199,200,201,202,203,212,213,214,215,216,217,218,219]
def profileRows : Array Nat := #[29,1,14,2,172,4,200,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 101 then (if b < 50 then (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 10 then rowBlock00009 else (if b < 11 then rowBlock00010 else rowBlock00011)))) else (if b < 18 then (if b < 15 then (if b < 13 then rowBlock00012 else (if b < 14 then rowBlock00013 else rowBlock00014)) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))) else (if b < 21 then (if b < 19 then rowBlock00018 else (if b < 20 then rowBlock00019 else rowBlock00020)) else (if b < 23 then (if b < 22 then rowBlock00021 else rowBlock00022) else (if b < 24 then rowBlock00023 else rowBlock00024))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then rowBlock00025 else (if b < 27 then rowBlock00026 else rowBlock00027)) else (if b < 29 then rowBlock00028 else (if b < 30 then rowBlock00029 else rowBlock00030))) else (if b < 34 then (if b < 32 then rowBlock00031 else (if b < 33 then rowBlock00032 else rowBlock00033)) else (if b < 35 then rowBlock00034 else (if b < 36 then rowBlock00035 else rowBlock00036)))) else (if b < 43 then (if b < 40 then (if b < 38 then rowBlock00037 else (if b < 39 then rowBlock00038 else rowBlock00039)) else (if b < 41 then rowBlock00040 else (if b < 42 then rowBlock00041 else rowBlock00042))) else (if b < 46 then (if b < 44 then rowBlock00043 else (if b < 45 then rowBlock00044 else rowBlock00045)) else (if b < 48 then (if b < 47 then rowBlock00046 else rowBlock00047) else (if b < 49 then rowBlock00048 else rowBlock00049)))))) else (if b < 75 then (if b < 62 then (if b < 56 then (if b < 53 then (if b < 51 then rowBlock00050 else (if b < 52 then rowBlock00051 else rowBlock00052)) else (if b < 54 then rowBlock00053 else (if b < 55 then rowBlock00054 else rowBlock00055))) else (if b < 59 then (if b < 57 then rowBlock00056 else (if b < 58 then rowBlock00057 else rowBlock00058)) else (if b < 60 then rowBlock00059 else (if b < 61 then rowBlock00060 else rowBlock00061)))) else (if b < 68 then (if b < 65 then (if b < 63 then rowBlock00062 else (if b < 64 then rowBlock00063 else rowBlock00064)) else (if b < 66 then rowBlock00065 else (if b < 67 then rowBlock00066 else rowBlock00067))) else (if b < 71 then (if b < 69 then rowBlock00068 else (if b < 70 then rowBlock00069 else rowBlock00070)) else (if b < 73 then (if b < 72 then rowBlock00071 else rowBlock00072) else (if b < 74 then rowBlock00073 else rowBlock00074))))) else (if b < 88 then (if b < 81 then (if b < 78 then (if b < 76 then rowBlock00075 else (if b < 77 then rowBlock00076 else rowBlock00077)) else (if b < 79 then rowBlock00078 else (if b < 80 then rowBlock00079 else rowBlock00080))) else (if b < 84 then (if b < 82 then rowBlock00081 else (if b < 83 then rowBlock00082 else rowBlock00083)) else (if b < 86 then (if b < 85 then rowBlock00084 else rowBlock00085) else (if b < 87 then rowBlock00086 else rowBlock00087)))) else (if b < 94 then (if b < 91 then (if b < 89 then rowBlock00088 else (if b < 90 then rowBlock00089 else rowBlock00090)) else (if b < 92 then rowBlock00091 else (if b < 93 then rowBlock00092 else rowBlock00093))) else (if b < 97 then (if b < 95 then rowBlock00094 else (if b < 96 then rowBlock00095 else rowBlock00096)) else (if b < 99 then (if b < 98 then rowBlock00097 else rowBlock00098) else (if b < 100 then rowBlock00099 else rowBlock00100))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1147
