import P_6_2.output_graph_branch_cover_verification.Case2310Part000
import P_6_2.output_graph_branch_cover_verification.Case2310Part001
import P_6_2.output_graph_branch_cover_verification.Case2310Part002
import P_6_2.output_graph_branch_cover_verification.Case2310Part003

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case2310

def nodeCount : Nat := 7019
def rootIndex : Nat := 7018
def caseKey : Nat := 48360423680

def weights : Array Nat := #[0,2,2,2,2,4,4,4,2,4,4,4,4,6,6,6,4,6,6,6,6,8,8,8,6,8,8,8,8,10,10,10,4,4,4,6,6,6,6,8,6,6,6,8,8,8,8,10,4,4,4,6,6,6,6,8,6,6,6,8,8,8,8,10,4,4,4,6,6,6,6,8,6,6,6,8,8,8,8,10,4,4,4,6,6,6,6,8,6,6,6,8,8,8,8,10,4,6,6,6,6,8,8,8,6,8,8,8,8,10,10,10,4,6,6,6,6,8,8,8,6,8,8,8,8,10,10,10,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,7,7,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,9,9,9,11,9,9,9,11,9,9,9,11,9,9,9,11]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255]
def profileRows : Array Nat := #[115,1,2,180,4,184,8,208,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 110 then (if b < 55 then (if b < 27 then (if b < 13 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)))) else (if b < 20 then (if b < 16 then (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015)) else (if b < 18 then (if b < 17 then rowBlock00016 else rowBlock00017) else (if b < 19 then rowBlock00018 else rowBlock00019))) else (if b < 23 then (if b < 21 then rowBlock00020 else (if b < 22 then rowBlock00021 else rowBlock00022)) else (if b < 25 then (if b < 24 then rowBlock00023 else rowBlock00024) else (if b < 26 then rowBlock00025 else rowBlock00026))))) else (if b < 41 then (if b < 34 then (if b < 30 then (if b < 28 then rowBlock00027 else (if b < 29 then rowBlock00028 else rowBlock00029)) else (if b < 32 then (if b < 31 then rowBlock00030 else rowBlock00031) else (if b < 33 then rowBlock00032 else rowBlock00033))) else (if b < 37 then (if b < 35 then rowBlock00034 else (if b < 36 then rowBlock00035 else rowBlock00036)) else (if b < 39 then (if b < 38 then rowBlock00037 else rowBlock00038) else (if b < 40 then rowBlock00039 else rowBlock00040)))) else (if b < 48 then (if b < 44 then (if b < 42 then rowBlock00041 else (if b < 43 then rowBlock00042 else rowBlock00043)) else (if b < 46 then (if b < 45 then rowBlock00044 else rowBlock00045) else (if b < 47 then rowBlock00046 else rowBlock00047))) else (if b < 51 then (if b < 49 then rowBlock00048 else (if b < 50 then rowBlock00049 else rowBlock00050)) else (if b < 53 then (if b < 52 then rowBlock00051 else rowBlock00052) else (if b < 54 then rowBlock00053 else rowBlock00054)))))) else (if b < 82 then (if b < 68 then (if b < 61 then (if b < 58 then (if b < 56 then rowBlock00055 else (if b < 57 then rowBlock00056 else rowBlock00057)) else (if b < 59 then rowBlock00058 else (if b < 60 then rowBlock00059 else rowBlock00060))) else (if b < 64 then (if b < 62 then rowBlock00061 else (if b < 63 then rowBlock00062 else rowBlock00063)) else (if b < 66 then (if b < 65 then rowBlock00064 else rowBlock00065) else (if b < 67 then rowBlock00066 else rowBlock00067)))) else (if b < 75 then (if b < 71 then (if b < 69 then rowBlock00068 else (if b < 70 then rowBlock00069 else rowBlock00070)) else (if b < 73 then (if b < 72 then rowBlock00071 else rowBlock00072) else (if b < 74 then rowBlock00073 else rowBlock00074))) else (if b < 78 then (if b < 76 then rowBlock00075 else (if b < 77 then rowBlock00076 else rowBlock00077)) else (if b < 80 then (if b < 79 then rowBlock00078 else rowBlock00079) else (if b < 81 then rowBlock00080 else rowBlock00081))))) else (if b < 96 then (if b < 89 then (if b < 85 then (if b < 83 then rowBlock00082 else (if b < 84 then rowBlock00083 else rowBlock00084)) else (if b < 87 then (if b < 86 then rowBlock00085 else rowBlock00086) else (if b < 88 then rowBlock00087 else rowBlock00088))) else (if b < 92 then (if b < 90 then rowBlock00089 else (if b < 91 then rowBlock00090 else rowBlock00091)) else (if b < 94 then (if b < 93 then rowBlock00092 else rowBlock00093) else (if b < 95 then rowBlock00094 else rowBlock00095)))) else (if b < 103 then (if b < 99 then (if b < 97 then rowBlock00096 else (if b < 98 then rowBlock00097 else rowBlock00098)) else (if b < 101 then (if b < 100 then rowBlock00099 else rowBlock00100) else (if b < 102 then rowBlock00101 else rowBlock00102))) else (if b < 106 then (if b < 104 then rowBlock00103 else (if b < 105 then rowBlock00104 else rowBlock00105)) else (if b < 108 then (if b < 107 then rowBlock00106 else rowBlock00107) else (if b < 109 then rowBlock00108 else rowBlock00109))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case2310
