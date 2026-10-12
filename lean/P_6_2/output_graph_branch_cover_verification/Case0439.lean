import P_6_2.output_graph_branch_cover_verification.Case0439Part000
import P_6_2.output_graph_branch_cover_verification.Case0439Part001
import P_6_2.output_graph_branch_cover_verification.Case0439Part002

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0439

def nodeCount : Nat := 5721
def rootIndex : Nat := 5720
def caseKey : Nat := 4301887828

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,7,9,3,5,4,6,6,8,5,7,6,8,5,7,7,9,8,10,3,5,4,6,6,8,5,7,6,8,5,7,7,9,8,10,4,6,7,9,7,9,8,10,7,9,8,10,8,10,11,13,4,4,5,5,5,5,4,4,5,5,4,4,4,4,5,5,7,7,6,6,8,8,5,5,8,8,5,5,7,7,6,6,7,7,6,6,8,8,5,5,8,8,5,5,7,7,6,6,8,8,9,9,9,9,8,8,9,9,8,8,8,8,9,9,4,4,5,5,7,7,6,6,7,7,6,6,8,8,9,9,5,5,4,4,8,8,5,5,8,8,5,5,9,9,8,8,5,5,4,4,8,8,5,5,8,8,5,5,9,9,8,8,4,4,5,5,7,7,6,6,7,7,6,6,8,8,9,9,4,6,7,9,5,7,6,8,5,7,6,8,4,6,7,9,5,7,6,8,6,8,5,7,6,8,5,7,5,7,6,8,5,7,6,8,6,8,5,7,6,8,5,7,5,7,6,8,4,6,7,9,5,7,6,8,5,7,6,8,4,6,7,9]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,20,21,22,23,28,29,30,31,98,99,96,97,106,107,104,105,118,119,116,117,126,127,124,125,130,131,128,129,138,139,136,137,150,151,148,149,158,159,156,157,224,225,226,227,232,233,234,235,244,245,246,247,252,253,254,255,4,5,6,7,12,13,14,15,16,17,18,19,24,25,26,27,102,103,100,101,110,111,108,109,114,115,112,113,122,123,120,121,134,135,132,133,142,143,140,141,146,147,144,145,154,155,152,153,228,229,230,231,236,237,238,239,240,241,242,243,248,249,250,251,32,33,34,35,40,41,42,43,52,53,54,55,60,61,62,63,66,67,64,65,74,75,72,73,86,87,84,85,94,95,92,93,162,163,160,161,170,171,168,169,182,183,180,181,190,191,188,189,192,193,194,195,200,201,202,203,212,213,214,215,220,221,222,223,36,37,38,39,44,45,46,47,48,49,50,51,56,57,58,59,70,71,68,69,78,79,76,77,82,83,80,81,90,91,88,89,166,167,164,165,174,175,172,173,178,179,176,177,186,187,184,185,196,197,198,199,204,205,206,207,208,209,210,211,216,217,218,219]
def profileRows : Array Nat := #[117,1,182,218,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 90 then (if b < 45 then (if b < 22 then (if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else (if b < 16 then (if b < 13 then (if b < 12 then rowBlock00011 else rowBlock00012) else (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015))) else (if b < 19 then (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018)) else (if b < 20 then rowBlock00019 else (if b < 21 then rowBlock00020 else rowBlock00021))))) else (if b < 33 then (if b < 27 then (if b < 24 then (if b < 23 then rowBlock00022 else rowBlock00023) else (if b < 25 then rowBlock00024 else (if b < 26 then rowBlock00025 else rowBlock00026))) else (if b < 30 then (if b < 28 then rowBlock00027 else (if b < 29 then rowBlock00028 else rowBlock00029)) else (if b < 31 then rowBlock00030 else (if b < 32 then rowBlock00031 else rowBlock00032)))) else (if b < 39 then (if b < 36 then (if b < 34 then rowBlock00033 else (if b < 35 then rowBlock00034 else rowBlock00035)) else (if b < 37 then rowBlock00036 else (if b < 38 then rowBlock00037 else rowBlock00038))) else (if b < 42 then (if b < 40 then rowBlock00039 else (if b < 41 then rowBlock00040 else rowBlock00041)) else (if b < 43 then rowBlock00042 else (if b < 44 then rowBlock00043 else rowBlock00044)))))) else (if b < 67 then (if b < 56 then (if b < 50 then (if b < 47 then (if b < 46 then rowBlock00045 else rowBlock00046) else (if b < 48 then rowBlock00047 else (if b < 49 then rowBlock00048 else rowBlock00049))) else (if b < 53 then (if b < 51 then rowBlock00050 else (if b < 52 then rowBlock00051 else rowBlock00052)) else (if b < 54 then rowBlock00053 else (if b < 55 then rowBlock00054 else rowBlock00055)))) else (if b < 61 then (if b < 58 then (if b < 57 then rowBlock00056 else rowBlock00057) else (if b < 59 then rowBlock00058 else (if b < 60 then rowBlock00059 else rowBlock00060))) else (if b < 64 then (if b < 62 then rowBlock00061 else (if b < 63 then rowBlock00062 else rowBlock00063)) else (if b < 65 then rowBlock00064 else (if b < 66 then rowBlock00065 else rowBlock00066))))) else (if b < 78 then (if b < 72 then (if b < 69 then (if b < 68 then rowBlock00067 else rowBlock00068) else (if b < 70 then rowBlock00069 else (if b < 71 then rowBlock00070 else rowBlock00071))) else (if b < 75 then (if b < 73 then rowBlock00072 else (if b < 74 then rowBlock00073 else rowBlock00074)) else (if b < 76 then rowBlock00075 else (if b < 77 then rowBlock00076 else rowBlock00077)))) else (if b < 84 then (if b < 81 then (if b < 79 then rowBlock00078 else (if b < 80 then rowBlock00079 else rowBlock00080)) else (if b < 82 then rowBlock00081 else (if b < 83 then rowBlock00082 else rowBlock00083))) else (if b < 87 then (if b < 85 then rowBlock00084 else (if b < 86 then rowBlock00085 else rowBlock00086)) else (if b < 88 then rowBlock00087 else (if b < 89 then rowBlock00088 else rowBlock00089))))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0439
