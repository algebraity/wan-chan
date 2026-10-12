import P_6_2.output_graph_branch_cover_verification.Case0073Part000
import P_6_2.output_graph_branch_cover_verification.Case0073Part001
import P_6_2.output_graph_branch_cover_verification.Case0073Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0073

def nodeCount : Nat := 4491
def rootIndex : Nat := 4490
def caseKey : Nat := 1797014

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,3,4,6,5,6,5,7,8,6,5,7,8,7,8,10,9,3,6,4,5,6,7,5,8,6,7,5,8,7,10,8,9,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,3,6,6,7,4,5,5,8,6,7,7,10,5,8,8,9,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,6,9,7,8,7,8,6,9,9,10,8,11,8,11,9,10,5,6,6,5,6,5,5,6,8,7,7,8,7,8,8,7,3,6,6,7,6,7,7,10,4,5,5,8,5,8,8,9,6,7,9,8,9,8,10,11,7,6,8,9,8,9,11,10,4,7,5,6,7,8,6,9,5,6,4,7,6,9,7,8,5,6,6,5,8,7,7,8,6,5,5,6,7,8,8,7,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,5,6,8,7,6,5,7,8,6,5,7,8,5,6,8,7,5,8,6,7,6,7,5,8,6,7,5,8,5,8,6,7,4,5,5,4,5,4,4,5,5,4,4,5,4,5,5,4]
def originalPoints : Array Nat := #[0,2,6,4,10,8,12,14,19,17,21,23,25,27,31,29,32,34,38,36,42,40,44,46,51,49,53,55,57,59,63,61,96,98,102,100,106,104,108,110,115,113,117,119,121,123,127,125,64,66,70,68,74,72,76,78,83,81,85,87,89,91,95,93,128,130,134,132,138,136,140,142,147,145,149,151,153,155,159,157,160,162,166,164,170,168,172,174,179,177,181,183,185,187,191,189,224,226,230,228,234,232,236,238,243,241,245,247,249,251,255,253,192,194,198,196,202,200,204,206,211,209,213,215,217,219,223,221,193,195,199,197,203,201,205,207,210,208,212,214,216,218,222,220,225,227,231,229,235,233,237,239,242,240,244,246,248,250,254,252,161,163,167,165,171,169,173,175,178,176,180,182,184,186,190,188,129,131,135,133,139,137,141,143,146,144,148,150,152,154,158,156,65,67,71,69,75,73,77,79,82,80,84,86,88,90,94,92,97,99,103,101,107,105,109,111,114,112,116,118,120,122,126,124,33,35,39,37,43,41,45,47,50,48,52,54,56,58,62,60,1,3,7,5,11,9,13,15,18,16,20,22,24,26,30,28]
def profileRows : Array Nat := #[111,85,153,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0073
