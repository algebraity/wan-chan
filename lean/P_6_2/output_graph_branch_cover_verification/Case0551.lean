import P_6_2.output_graph_branch_cover_verification.Case0551Part000
import P_6_2.output_graph_branch_cover_verification.Case0551Part001
import P_6_2.output_graph_branch_cover_verification.Case0551Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0551

def nodeCount : Nat := 4273
def rootIndex : Nat := 4272
def caseKey : Nat := 4321810708

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,7,9,3,5,4,6,4,6,7,9,4,6,7,9,7,9,8,10,3,5,4,6,6,8,5,7,4,6,3,5,5,7,6,8,6,8,5,7,7,9,8,10,5,7,6,8,8,10,7,9,3,5,6,8,4,6,5,7,6,8,7,9,5,7,8,10,4,6,5,7,3,5,6,8,5,7,8,10,6,8,7,9,4,6,5,7,5,7,4,6,5,7,4,6,4,6,5,7,5,7,4,6,4,6,5,7,4,6,5,7,5,7,4,6,4,4,5,5,5,5,4,4,7,7,6,6,6,6,7,7,7,7,6,6,6,6,7,7,8,8,9,9,9,9,8,8,5,5,8,8,6,6,7,7,6,6,7,7,5,5,8,8,8,8,9,9,7,7,10,10,7,7,10,10,8,8,9,9,5,5,6,6,8,8,7,7,8,8,7,7,9,9,10,10,6,6,5,5,7,7,8,8,7,7,8,8,10,10,9,9,4,4,7,7,7,7,8,8,5,5,6,6,6,6,9,9,5,5,6,6,6,6,9,9,4,4,7,7,7,7,8,8]
def originalPoints : Array Nat := #[0,1,4,5,10,11,14,15,32,33,36,37,42,43,46,47,80,81,84,85,90,91,94,95,112,113,116,117,122,123,126,127,128,129,132,133,138,139,142,143,160,161,164,165,170,171,174,175,208,209,212,213,218,219,222,223,240,241,244,245,250,251,254,255,146,147,150,151,152,153,156,157,178,179,182,183,184,185,188,189,194,195,198,199,200,201,204,205,226,227,230,231,232,233,236,237,18,19,22,23,24,25,28,29,50,51,54,55,56,57,60,61,66,67,70,71,72,73,76,77,98,99,102,103,104,105,108,109,2,3,6,7,8,9,12,13,34,35,38,39,40,41,44,45,82,83,86,87,88,89,92,93,114,115,118,119,120,121,124,125,130,131,134,135,136,137,140,141,162,163,166,167,168,169,172,173,210,211,214,215,216,217,220,221,242,243,246,247,248,249,252,253,144,145,148,149,154,155,158,159,176,177,180,181,186,187,190,191,192,193,196,197,202,203,206,207,224,225,228,229,234,235,238,239,16,17,20,21,26,27,30,31,48,49,52,53,58,59,62,63,64,65,68,69,74,75,78,79,96,97,100,101,106,107,110,111]
def profileRows : Array Nat := #[91,1,90,108,142,2,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 67 then (if b < 33 then (if b < 16 then (if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else (if b < 12 then (if b < 10 then (if b < 9 then rowBlock00008 else rowBlock00009) else (if b < 11 then rowBlock00010 else rowBlock00011)) else (if b < 14 then (if b < 13 then rowBlock00012 else rowBlock00013) else (if b < 15 then rowBlock00014 else rowBlock00015)))) else (if b < 24 then (if b < 20 then (if b < 18 then (if b < 17 then rowBlock00016 else rowBlock00017) else (if b < 19 then rowBlock00018 else rowBlock00019)) else (if b < 22 then (if b < 21 then rowBlock00020 else rowBlock00021) else (if b < 23 then rowBlock00022 else rowBlock00023))) else (if b < 28 then (if b < 26 then (if b < 25 then rowBlock00024 else rowBlock00025) else (if b < 27 then rowBlock00026 else rowBlock00027)) else (if b < 30 then (if b < 29 then rowBlock00028 else rowBlock00029) else (if b < 31 then rowBlock00030 else (if b < 32 then rowBlock00031 else rowBlock00032)))))) else (if b < 50 then (if b < 41 then (if b < 37 then (if b < 35 then (if b < 34 then rowBlock00033 else rowBlock00034) else (if b < 36 then rowBlock00035 else rowBlock00036)) else (if b < 39 then (if b < 38 then rowBlock00037 else rowBlock00038) else (if b < 40 then rowBlock00039 else rowBlock00040))) else (if b < 45 then (if b < 43 then (if b < 42 then rowBlock00041 else rowBlock00042) else (if b < 44 then rowBlock00043 else rowBlock00044)) else (if b < 47 then (if b < 46 then rowBlock00045 else rowBlock00046) else (if b < 48 then rowBlock00047 else (if b < 49 then rowBlock00048 else rowBlock00049))))) else (if b < 58 then (if b < 54 then (if b < 52 then (if b < 51 then rowBlock00050 else rowBlock00051) else (if b < 53 then rowBlock00052 else rowBlock00053)) else (if b < 56 then (if b < 55 then rowBlock00054 else rowBlock00055) else (if b < 57 then rowBlock00056 else rowBlock00057))) else (if b < 62 then (if b < 60 then (if b < 59 then rowBlock00058 else rowBlock00059) else (if b < 61 then rowBlock00060 else rowBlock00061)) else (if b < 64 then (if b < 63 then rowBlock00062 else rowBlock00063) else (if b < 65 then rowBlock00064 else (if b < 66 then rowBlock00065 else rowBlock00066))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0551
