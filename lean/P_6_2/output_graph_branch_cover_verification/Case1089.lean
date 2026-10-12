import P_6_2.output_graph_branch_cover_verification.Case1089Part000
import P_6_2.output_graph_branch_cover_verification.Case1089Part001
import P_6_2.output_graph_branch_cover_verification.Case1089Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1089

def nodeCount : Nat := 4213
def rootIndex : Nat := 4212
def caseKey : Nat := 8614152464

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,5,5,7,4,6,6,8,3,3,5,5,6,6,8,8,4,4,6,6,5,5,7,7,3,5,3,5,6,8,6,8,4,6,4,6,5,7,5,7,4,4,4,4,7,7,7,7,7,7,7,7,8,8,8,8,3,5,5,7,6,8,8,10,4,6,6,8,5,7,7,9,6,6,8,8,9,9,11,11,5,5,7,7,6,6,8,8,6,8,6,8,9,11,9,11,5,7,5,7,6,8,6,8,7,7,7,7,10,10,10,10,8,8,8,8,9,9,9,9,4,4,4,4,5,5,5,5,7,7,7,7,6,6,6,6,5,7,5,7,6,8,6,8,6,8,6,8,5,7,5,7,5,5,7,7,6,6,8,8,6,6,8,8,5,5,7,7,4,6,6,8,5,7,7,9,7,9,9,11,6,8,8,10,5,5,5,5,6,6,6,6,6,6,6,6,5,5,5,5,6,8,6,8,7,9,7,9,5,7,5,7,4,6,4,6,6,6,8,8,7,7,9,9,5,5,7,7,4,4,6,6,5,7,7,9,6,8,8,10,6,8,8,10,5,7,7,9]
def originalPoints : Array Nat := #[0,1,2,3,12,13,14,15,16,17,18,19,28,29,30,31,48,49,50,51,60,61,62,63,32,33,34,35,44,45,46,47,80,81,82,83,92,93,94,95,64,65,66,67,76,77,78,79,96,97,98,99,108,109,110,111,112,113,114,115,124,125,126,127,128,129,130,131,140,141,142,143,144,145,146,147,156,157,158,159,176,177,178,179,188,189,190,191,160,161,162,163,172,173,174,175,208,209,210,211,220,221,222,223,192,193,194,195,204,205,206,207,224,225,226,227,236,237,238,239,240,241,242,243,252,253,254,255,4,5,6,7,8,9,10,11,20,21,22,23,24,25,26,27,52,53,54,55,56,57,58,59,36,37,38,39,40,41,42,43,84,85,86,87,88,89,90,91,68,69,70,71,72,73,74,75,100,101,102,103,104,105,106,107,116,117,118,119,120,121,122,123,132,133,134,135,136,137,138,139,148,149,150,151,152,153,154,155,180,181,182,183,184,185,186,187,164,165,166,167,168,169,170,171,212,213,214,215,216,217,218,219,196,197,198,199,200,201,202,203,228,229,230,231,232,233,234,235,244,245,246,247,248,249,250,251]
def profileRows : Array Nat := #[45,1,78,2,120,140,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 66 then (if b < 33 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else (if b < 12 then (if b < 10 then (if b < 9 then rowBlock00008 else rowBlock00009) else (if b < 11 then rowBlock00010 else rowBlock00011)) else (if b < 14 then (if b < 13 then rowBlock00012 else rowBlock00013) else (if b < 15 then rowBlock00014 else rowBlock00015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rowBlock00016 else rowBlock00017) else (if b < 19 then rowBlock00018 else rowBlock00019)) else (if b < 22 then (if b < 21 then rowBlock00020 else rowBlock00021) else (if b < 23 then rowBlock00022 else rowBlock00023))) else (if b < 28 then (if b < 26 then (if b < 25 then rowBlock00024 else rowBlock00025) else (if b < 27 then rowBlock00026 else rowBlock00027)) else (if b < 30 then (if b < 29 then rowBlock00028 else rowBlock00029) else (if b < 31 then rowBlock00030 else (if b < 32 then rowBlock00031 else rowBlock00032)))))) else (if b < 49 then (if b < 41 then (if b < 37 then (if b < 35 then (if b < 34 then rowBlock00033 else rowBlock00034) else (if b < 36 then rowBlock00035 else rowBlock00036)) else (if b < 39 then (if b < 38 then rowBlock00037 else rowBlock00038) else (if b < 40 then rowBlock00039 else rowBlock00040))) else (if b < 45 then (if b < 43 then (if b < 42 then rowBlock00041 else rowBlock00042) else (if b < 44 then rowBlock00043 else rowBlock00044)) else (if b < 47 then (if b < 46 then rowBlock00045 else rowBlock00046) else (if b < 48 then rowBlock00047 else rowBlock00048)))) else (if b < 57 then (if b < 53 then (if b < 51 then (if b < 50 then rowBlock00049 else rowBlock00050) else (if b < 52 then rowBlock00051 else rowBlock00052)) else (if b < 55 then (if b < 54 then rowBlock00053 else rowBlock00054) else (if b < 56 then rowBlock00055 else rowBlock00056))) else (if b < 61 then (if b < 59 then (if b < 58 then rowBlock00057 else rowBlock00058) else (if b < 60 then rowBlock00059 else rowBlock00060)) else (if b < 63 then (if b < 62 then rowBlock00061 else rowBlock00062) else (if b < 64 then rowBlock00063 else (if b < 65 then rowBlock00064 else rowBlock00065))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1089
