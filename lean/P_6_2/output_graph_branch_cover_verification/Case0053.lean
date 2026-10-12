import P_6_2.output_graph_branch_cover_verification.Case0053Part000
import P_6_2.output_graph_branch_cover_verification.Case0053Part001
import P_6_2.output_graph_branch_cover_verification.Case0053Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0053

def nodeCount : Nat := 4491
def rootIndex : Nat := 4490
def caseKey : Nat := 1534366

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,3,4,6,5,6,5,7,8,6,5,7,8,7,8,10,9,3,4,6,5,6,5,7,8,6,5,7,8,7,8,10,9,4,3,7,4,7,4,8,7,7,4,8,7,8,7,11,8,3,6,4,5,6,7,5,8,6,7,5,8,7,10,8,9,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,7,6,8,5,10,7,9,8,10,7,9,8,11,10,12,9,4,5,5,4,5,4,4,5,5,4,4,5,4,5,5,4,5,8,6,7,6,7,5,8,6,7,5,8,5,8,6,7,7,6,8,5,8,5,7,6,8,5,7,6,7,6,8,5,6,7,7,6,7,6,6,7,7,6,6,7,6,7,7,6,5,6,8,7,6,5,7,8,6,5,7,8,5,6,8,7,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,6,5,9,6,7,4,8,7,7,4,8,7,6,5,9,6,7,8,10,9,8,7,9,10,8,7,9,10,7,8,10,9]
def originalPoints : Array Nat := #[0,1,3,2,5,4,6,7,25,24,26,27,28,29,31,30,32,33,35,34,37,36,38,39,57,56,58,59,60,61,63,62,64,65,67,66,69,68,70,71,89,88,90,91,92,93,95,94,96,97,99,98,101,100,102,103,121,120,122,123,124,125,127,126,128,129,131,130,133,132,134,135,153,152,154,155,156,157,159,158,160,161,163,162,165,164,166,167,185,184,186,187,188,189,191,190,192,193,195,194,197,196,198,199,217,216,218,219,220,221,223,222,224,225,227,226,229,228,230,231,249,248,250,251,252,253,255,254,8,9,11,10,13,12,14,15,17,16,18,19,20,21,23,22,40,41,43,42,45,44,46,47,49,48,50,51,52,53,55,54,72,73,75,74,77,76,78,79,81,80,82,83,84,85,87,86,104,105,107,106,109,108,110,111,113,112,114,115,116,117,119,118,136,137,139,138,141,140,142,143,145,144,146,147,148,149,151,150,168,169,171,170,173,172,174,175,177,176,178,179,180,181,183,182,200,201,203,202,205,204,206,207,209,208,210,211,212,213,215,214,232,233,235,234,237,236,238,239,241,240,242,243,244,245,247,246]
def profileRows : Array Nat := #[47,87,1,154,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 71 then (if b < 35 then (if b < 17 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else (if b < 12 then (if b < 10 then (if b < 9 then rowBlock00008 else rowBlock00009) else (if b < 11 then rowBlock00010 else rowBlock00011)) else (if b < 14 then (if b < 13 then rowBlock00012 else rowBlock00013) else (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016))))) else (if b < 26 then (if b < 21 then (if b < 19 then (if b < 18 then rowBlock00017 else rowBlock00018) else (if b < 20 then rowBlock00019 else rowBlock00020)) else (if b < 23 then (if b < 22 then rowBlock00021 else rowBlock00022) else (if b < 24 then rowBlock00023 else (if b < 25 then rowBlock00024 else rowBlock00025)))) else (if b < 30 then (if b < 28 then (if b < 27 then rowBlock00026 else rowBlock00027) else (if b < 29 then rowBlock00028 else rowBlock00029)) else (if b < 32 then (if b < 31 then rowBlock00030 else rowBlock00031) else (if b < 33 then rowBlock00032 else (if b < 34 then rowBlock00033 else rowBlock00034)))))) else (if b < 53 then (if b < 44 then (if b < 39 then (if b < 37 then (if b < 36 then rowBlock00035 else rowBlock00036) else (if b < 38 then rowBlock00037 else rowBlock00038)) else (if b < 41 then (if b < 40 then rowBlock00039 else rowBlock00040) else (if b < 42 then rowBlock00041 else (if b < 43 then rowBlock00042 else rowBlock00043)))) else (if b < 48 then (if b < 46 then (if b < 45 then rowBlock00044 else rowBlock00045) else (if b < 47 then rowBlock00046 else rowBlock00047)) else (if b < 50 then (if b < 49 then rowBlock00048 else rowBlock00049) else (if b < 51 then rowBlock00050 else (if b < 52 then rowBlock00051 else rowBlock00052))))) else (if b < 62 then (if b < 57 then (if b < 55 then (if b < 54 then rowBlock00053 else rowBlock00054) else (if b < 56 then rowBlock00055 else rowBlock00056)) else (if b < 59 then (if b < 58 then rowBlock00057 else rowBlock00058) else (if b < 60 then rowBlock00059 else (if b < 61 then rowBlock00060 else rowBlock00061)))) else (if b < 66 then (if b < 64 then (if b < 63 then rowBlock00062 else rowBlock00063) else (if b < 65 then rowBlock00064 else rowBlock00065)) else (if b < 68 then (if b < 67 then rowBlock00066 else rowBlock00067) else (if b < 69 then rowBlock00068 else (if b < 70 then rowBlock00069 else rowBlock00070))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0053
