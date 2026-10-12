import P_6_2.output_graph_branch_cover_verification.Case0893Part000
import P_6_2.output_graph_branch_cover_verification.Case0893Part001
import P_6_2.output_graph_branch_cover_verification.Case0893Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0893

def nodeCount : Nat := 4781
def rootIndex : Nat := 4780
def caseKey : Nat := 8607840656

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,5,5,7,4,6,6,8,3,3,5,5,4,4,6,6,4,4,6,6,7,7,9,9,3,5,5,7,4,6,6,8,6,8,8,10,5,7,7,9,6,6,8,8,5,5,7,7,7,7,9,9,8,8,10,10,3,5,5,7,4,6,6,8,6,8,8,10,5,7,7,9,6,6,8,8,5,5,7,7,7,7,9,9,8,8,10,10,4,6,6,8,3,5,5,7,7,9,9,11,4,6,6,8,7,7,9,9,4,4,6,6,8,8,10,10,7,7,9,9,4,4,4,4,5,5,5,5,5,5,5,5,4,4,4,4,5,7,5,7,4,6,4,6,4,6,4,6,5,7,5,7,5,5,5,5,8,8,8,8,6,6,6,6,7,7,7,7,6,8,6,8,7,9,7,9,5,7,5,7,8,10,8,10,7,7,7,7,6,6,6,6,8,8,8,8,5,5,5,5,8,10,8,10,5,7,5,7,7,9,7,9,6,8,6,8,6,6,6,6,7,7,7,7,7,7,7,7,6,6,6,6,7,9,7,9,6,8,6,8,6,8,6,8,7,9,7,9]
def originalPoints : Array Nat := #[0,1,2,3,16,17,18,19,28,29,30,31,12,13,14,15,48,49,50,51,32,33,34,35,44,45,46,47,60,61,62,63,64,65,66,67,80,81,82,83,92,93,94,95,76,77,78,79,112,113,114,115,96,97,98,99,108,109,110,111,124,125,126,127,128,129,130,131,144,145,146,147,156,157,158,159,140,141,142,143,176,177,178,179,160,161,162,163,172,173,174,175,188,189,190,191,192,193,194,195,208,209,210,211,220,221,222,223,204,205,206,207,240,241,242,243,224,225,226,227,236,237,238,239,252,253,254,255,4,5,6,7,20,21,22,23,24,25,26,27,8,9,10,11,52,53,54,55,36,37,38,39,40,41,42,43,56,57,58,59,68,69,70,71,84,85,86,87,88,89,90,91,72,73,74,75,116,117,118,119,100,101,102,103,104,105,106,107,120,121,122,123,132,133,134,135,148,149,150,151,152,153,154,155,136,137,138,139,180,181,182,183,164,165,166,167,168,169,170,171,184,185,186,187,196,197,198,199,212,213,214,215,216,217,218,219,200,201,202,203,244,245,246,247,228,229,230,231,232,233,234,235,248,249,250,251]
def profileRows : Array Nat := #[45,1,14,2,116,4,184,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 75 then (if b < 37 then (if b < 18 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else (if b < 13 then (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)) else (if b < 15 then (if b < 14 then rowBlock00013 else rowBlock00014) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))))) else (if b < 27 then (if b < 22 then (if b < 20 then (if b < 19 then rowBlock00018 else rowBlock00019) else (if b < 21 then rowBlock00020 else rowBlock00021)) else (if b < 24 then (if b < 23 then rowBlock00022 else rowBlock00023) else (if b < 25 then rowBlock00024 else (if b < 26 then rowBlock00025 else rowBlock00026)))) else (if b < 32 then (if b < 29 then (if b < 28 then rowBlock00027 else rowBlock00028) else (if b < 30 then rowBlock00029 else (if b < 31 then rowBlock00030 else rowBlock00031))) else (if b < 34 then (if b < 33 then rowBlock00032 else rowBlock00033) else (if b < 35 then rowBlock00034 else (if b < 36 then rowBlock00035 else rowBlock00036)))))) else (if b < 56 then (if b < 46 then (if b < 41 then (if b < 39 then (if b < 38 then rowBlock00037 else rowBlock00038) else (if b < 40 then rowBlock00039 else rowBlock00040)) else (if b < 43 then (if b < 42 then rowBlock00041 else rowBlock00042) else (if b < 44 then rowBlock00043 else (if b < 45 then rowBlock00044 else rowBlock00045)))) else (if b < 51 then (if b < 48 then (if b < 47 then rowBlock00046 else rowBlock00047) else (if b < 49 then rowBlock00048 else (if b < 50 then rowBlock00049 else rowBlock00050))) else (if b < 53 then (if b < 52 then rowBlock00051 else rowBlock00052) else (if b < 54 then rowBlock00053 else (if b < 55 then rowBlock00054 else rowBlock00055))))) else (if b < 65 then (if b < 60 then (if b < 58 then (if b < 57 then rowBlock00056 else rowBlock00057) else (if b < 59 then rowBlock00058 else rowBlock00059)) else (if b < 62 then (if b < 61 then rowBlock00060 else rowBlock00061) else (if b < 63 then rowBlock00062 else (if b < 64 then rowBlock00063 else rowBlock00064)))) else (if b < 70 then (if b < 67 then (if b < 66 then rowBlock00065 else rowBlock00066) else (if b < 68 then rowBlock00067 else (if b < 69 then rowBlock00068 else rowBlock00069))) else (if b < 72 then (if b < 71 then rowBlock00070 else rowBlock00071) else (if b < 73 then rowBlock00072 else (if b < 74 then rowBlock00073 else rowBlock00074))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0893
