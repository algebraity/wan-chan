import P_6_2.output_graph_branch_cover_verification.Case0475Part000
import P_6_2.output_graph_branch_cover_verification.Case0475Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0475

def nodeCount : Nat := 3913
def rootIndex : Nat := 3912
def caseKey : Nat := 4313172372

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,3,4,4,4,4,7,7,3,5,6,8,6,8,7,9,6,6,7,7,7,7,10,10,3,5,6,8,4,6,5,7,6,6,7,7,5,5,8,8,4,6,7,9,5,7,6,8,7,7,8,8,6,6,9,9,3,5,4,6,6,8,5,7,6,6,5,5,7,7,8,8,4,6,5,7,7,9,6,8,7,7,6,6,8,8,9,9,4,6,5,7,5,7,4,6,7,7,6,6,6,6,7,7,7,9,8,10,8,10,7,9,10,10,9,9,9,9,10,10,4,4,5,5,5,5,4,4,5,7,4,6,4,6,5,7,5,5,6,6,6,6,5,5,6,8,5,7,5,7,6,8,5,5,6,6,8,8,7,7,6,8,5,7,7,9,8,10,4,4,5,5,7,7,6,6,5,7,4,6,6,8,7,9,7,7,6,6,8,8,5,5,8,10,5,7,7,9,6,8,6,6,5,5,7,7,4,4,7,9,4,6,6,8,5,7,6,6,5,5,9,9,6,6,7,9,4,6,8,10,7,9,7,7,6,6,10,10,7,7,8,10,5,7,9,11,8,10]
def originalPoints : Array Nat := #[0,1,18,19,20,21,6,7,24,25,10,11,12,13,30,31,32,33,50,51,52,53,38,39,56,57,42,43,44,45,62,63,64,65,82,83,84,85,70,71,88,89,74,75,76,77,94,95,96,97,114,115,116,117,102,103,120,121,106,107,108,109,126,127,128,129,146,147,148,149,134,135,152,153,138,139,140,141,158,159,160,161,178,179,180,181,166,167,184,185,170,171,172,173,190,191,192,193,210,211,212,213,198,199,216,217,202,203,204,205,222,223,224,225,242,243,244,245,230,231,248,249,234,235,236,237,254,255,2,3,16,17,22,23,4,5,26,27,8,9,14,15,28,29,34,35,48,49,54,55,36,37,58,59,40,41,46,47,60,61,66,67,80,81,86,87,68,69,90,91,72,73,78,79,92,93,98,99,112,113,118,119,100,101,122,123,104,105,110,111,124,125,130,131,144,145,150,151,132,133,154,155,136,137,142,143,156,157,162,163,176,177,182,183,164,165,186,187,168,169,174,175,188,189,194,195,208,209,214,215,196,197,218,219,200,201,206,207,220,221,226,227,240,241,246,247,228,229,250,251,232,233,238,239,252,253]
def profileRows : Array Nat := #[23,1,62,90,2,156,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 62 then (if b < 31 then (if b < 15 then (if b < 7 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 5 then (if b < 4 then rowBlock00003 else rowBlock00004) else (if b < 6 then rowBlock00005 else rowBlock00006))) else (if b < 11 then (if b < 9 then (if b < 8 then rowBlock00007 else rowBlock00008) else (if b < 10 then rowBlock00009 else rowBlock00010)) else (if b < 13 then (if b < 12 then rowBlock00011 else rowBlock00012) else (if b < 14 then rowBlock00013 else rowBlock00014)))) else (if b < 23 then (if b < 19 then (if b < 17 then (if b < 16 then rowBlock00015 else rowBlock00016) else (if b < 18 then rowBlock00017 else rowBlock00018)) else (if b < 21 then (if b < 20 then rowBlock00019 else rowBlock00020) else (if b < 22 then rowBlock00021 else rowBlock00022))) else (if b < 27 then (if b < 25 then (if b < 24 then rowBlock00023 else rowBlock00024) else (if b < 26 then rowBlock00025 else rowBlock00026)) else (if b < 29 then (if b < 28 then rowBlock00027 else rowBlock00028) else (if b < 30 then rowBlock00029 else rowBlock00030))))) else (if b < 46 then (if b < 38 then (if b < 34 then (if b < 32 then rowBlock00031 else (if b < 33 then rowBlock00032 else rowBlock00033)) else (if b < 36 then (if b < 35 then rowBlock00034 else rowBlock00035) else (if b < 37 then rowBlock00036 else rowBlock00037))) else (if b < 42 then (if b < 40 then (if b < 39 then rowBlock00038 else rowBlock00039) else (if b < 41 then rowBlock00040 else rowBlock00041)) else (if b < 44 then (if b < 43 then rowBlock00042 else rowBlock00043) else (if b < 45 then rowBlock00044 else rowBlock00045)))) else (if b < 54 then (if b < 50 then (if b < 48 then (if b < 47 then rowBlock00046 else rowBlock00047) else (if b < 49 then rowBlock00048 else rowBlock00049)) else (if b < 52 then (if b < 51 then rowBlock00050 else rowBlock00051) else (if b < 53 then rowBlock00052 else rowBlock00053))) else (if b < 58 then (if b < 56 then (if b < 55 then rowBlock00054 else rowBlock00055) else (if b < 57 then rowBlock00056 else rowBlock00057)) else (if b < 60 then (if b < 59 then rowBlock00058 else rowBlock00059) else (if b < 61 then rowBlock00060 else rowBlock00061)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0475
