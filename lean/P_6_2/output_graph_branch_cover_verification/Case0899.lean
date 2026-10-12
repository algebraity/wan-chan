import P_6_2.output_graph_branch_cover_verification.Case0899Part000
import P_6_2.output_graph_branch_cover_verification.Case0899Part001
import P_6_2.output_graph_branch_cover_verification.Case0899Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0899

def nodeCount : Nat := 4541
def rootIndex : Nat := 4540
def caseKey : Nat := 8607852944

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,5,5,7,4,6,6,8,4,4,4,4,5,5,5,5,7,7,7,7,6,6,6,6,4,4,4,4,7,7,7,7,5,5,5,5,6,6,6,6,4,6,6,8,5,7,7,9,5,7,7,9,4,6,6,8,4,4,6,6,5,5,7,7,5,5,7,7,4,4,6,6,4,6,4,6,7,9,7,9,5,7,5,7,6,8,6,8,4,6,4,6,5,7,5,7,7,9,7,9,6,8,6,8,4,4,6,6,7,7,9,9,7,7,9,9,8,8,10,10,4,6,4,6,5,7,5,7,5,7,5,7,4,6,4,6,4,4,6,6,7,7,9,9,5,5,7,7,6,6,8,8,4,4,6,6,5,5,7,7,7,7,9,9,6,6,8,8,4,6,4,6,7,9,7,9,7,9,7,9,8,10,8,10,4,4,4,4,7,7,7,7,7,7,7,7,8,8,8,8,4,6,6,8,5,7,7,9,7,9,9,11,6,8,8,10,4,6,6,8,7,9,9,11,5,7,7,9,6,8,8,10,8,8,8,8,9,9,9,9,9,9,9,9,8,8,8,8]
def originalPoints : Array Nat := #[0,1,2,3,64,65,66,67,128,129,130,131,192,193,194,195,4,5,6,7,68,69,70,71,132,133,134,135,196,197,198,199,8,9,10,11,72,73,74,75,136,137,138,139,200,201,202,203,12,13,14,15,76,77,78,79,140,141,142,143,204,205,206,207,16,17,18,19,80,81,82,83,144,145,146,147,208,209,210,211,20,21,22,23,84,85,86,87,148,149,150,151,212,213,214,215,24,25,26,27,88,89,90,91,152,153,154,155,216,217,218,219,28,29,30,31,92,93,94,95,156,157,158,159,220,221,222,223,32,33,34,35,96,97,98,99,160,161,162,163,224,225,226,227,36,37,38,39,100,101,102,103,164,165,166,167,228,229,230,231,40,41,42,43,104,105,106,107,168,169,170,171,232,233,234,235,44,45,46,47,108,109,110,111,172,173,174,175,236,237,238,239,48,49,50,51,112,113,114,115,176,177,178,179,240,241,242,243,52,53,54,55,116,117,118,119,180,181,182,183,244,245,246,247,56,57,58,59,120,121,122,123,184,185,186,187,248,249,250,251,60,61,62,63,124,125,126,127,188,189,190,191,252,253,254,255]
def profileRows : Array Nat := #[29,1,46,2,116,4,184,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0899
