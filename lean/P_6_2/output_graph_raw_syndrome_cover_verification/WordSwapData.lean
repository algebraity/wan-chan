import P_6_2.output_graph_raw_syndrome_cover_verification.WordSwapPrograms
namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def step00 : SwapStep := ⟨1,2576980377,572662306,1145324612,#[2,1,4,8,16]⟩
def step01 : SwapStep := ⟨3,2779096485,168430090,1347440720,#[4,2,1,8,16]⟩
def step02 : SwapStep := ⟨7,2857740885,11141290,1426085120,#[8,2,4,1,16]⟩
def step03 : SwapStep := ⟨15,2863289685,43690,1431633920,#[16,2,4,8,1]⟩
def step04 : SwapStep := ⟨2,3284386755,202116108,808464432,#[1,4,2,8,16]⟩
def step05 : SwapStep := ⟨6,3425946675,13369548,855651072,#[1,8,4,2,16]⟩
def step06 : SwapStep := ⟨14,3435934515,52428,858980352,#[1,16,4,8,2]⟩
def step07 : SwapStep := ⟨4,4027576335,15728880,251662080,#[1,2,8,4,16]⟩
def step08 : SwapStep := ⟨12,4042264335,61680,252641280,#[1,2,16,8,4]⟩
def step09 : SwapStep := ⟨8,4278190335,65280,16711680,#[1,2,4,16,8]⟩
def program000 : SwapProgram := ⟨#[1,2,4,8,16],[]⟩
def program001 : SwapProgram := ⟨#[1,2,4,16,8],[step09]⟩
def program002 : SwapProgram := ⟨#[1,2,8,4,16],[step07]⟩
def program003 : SwapProgram := ⟨#[1,2,8,16,4],[step07,step08]⟩
def program004 : SwapProgram := ⟨#[1,2,16,4,8],[step08,step07]⟩
def program005 : SwapProgram := ⟨#[1,2,16,8,4],[step08]⟩
def program006 : SwapProgram := ⟨#[1,4,2,8,16],[step04]⟩
def program007 : SwapProgram := ⟨#[1,4,2,16,8],[step04,step09]⟩
def program008 : SwapProgram := ⟨#[1,4,8,2,16],[step04,step05]⟩
def program009 : SwapProgram := ⟨#[1,4,8,16,2],[step04,step05,step06]⟩
def program010 : SwapProgram := ⟨#[1,4,16,2,8],[step04,step06,step05]⟩
def program011 : SwapProgram := ⟨#[1,4,16,8,2],[step04,step06]⟩
def program012 : SwapProgram := ⟨#[1,8,2,4,16],[step05,step04]⟩
def program013 : SwapProgram := ⟨#[1,8,2,16,4],[step05,step04,step08]⟩
def program014 : SwapProgram := ⟨#[1,8,4,2,16],[step05]⟩
def program015 : SwapProgram := ⟨#[1,8,4,16,2],[step05,step06]⟩
def program016 : SwapProgram := ⟨#[1,8,16,2,4],[step05,step08]⟩
def program017 : SwapProgram := ⟨#[1,8,16,4,2],[step05,step08,step04]⟩
def program018 : SwapProgram := ⟨#[1,16,2,4,8],[step06,step04,step07]⟩
def program019 : SwapProgram := ⟨#[1,16,2,8,4],[step06,step04]⟩
def program020 : SwapProgram := ⟨#[1,16,4,2,8],[step06,step05]⟩
def program021 : SwapProgram := ⟨#[1,16,4,8,2],[step06]⟩
def program022 : SwapProgram := ⟨#[1,16,8,2,4],[step06,step07,step04]⟩
def program023 : SwapProgram := ⟨#[1,16,8,4,2],[step06,step07]⟩
def program024 : SwapProgram := ⟨#[2,1,4,8,16],[step00]⟩
def program025 : SwapProgram := ⟨#[2,1,4,16,8],[step00,step09]⟩
def program026 : SwapProgram := ⟨#[2,1,8,4,16],[step00,step07]⟩
def program027 : SwapProgram := ⟨#[2,1,8,16,4],[step00,step07,step08]⟩
def program028 : SwapProgram := ⟨#[2,1,16,4,8],[step00,step08,step07]⟩
def program029 : SwapProgram := ⟨#[2,1,16,8,4],[step00,step08]⟩
def program030 : SwapProgram := ⟨#[2,4,1,8,16],[step00,step01]⟩
def program031 : SwapProgram := ⟨#[2,4,1,16,8],[step00,step01,step09]⟩
def program032 : SwapProgram := ⟨#[2,4,8,1,16],[step00,step01,step02]⟩
def program033 : SwapProgram := ⟨#[2,4,8,16,1],[step00,step01,step02,step03]⟩
def program034 : SwapProgram := ⟨#[2,4,16,1,8],[step00,step01,step03,step02]⟩
def program035 : SwapProgram := ⟨#[2,4,16,8,1],[step00,step01,step03]⟩
def program036 : SwapProgram := ⟨#[2,8,1,4,16],[step00,step02,step01]⟩
def program037 : SwapProgram := ⟨#[2,8,1,16,4],[step00,step02,step01,step08]⟩
def program038 : SwapProgram := ⟨#[2,8,4,1,16],[step00,step02]⟩
def program039 : SwapProgram := ⟨#[2,8,4,16,1],[step00,step02,step03]⟩
def program040 : SwapProgram := ⟨#[2,8,16,1,4],[step00,step02,step08]⟩
def program041 : SwapProgram := ⟨#[2,8,16,4,1],[step00,step02,step08,step01]⟩
def program042 : SwapProgram := ⟨#[2,16,1,4,8],[step00,step03,step01,step07]⟩
def program043 : SwapProgram := ⟨#[2,16,1,8,4],[step00,step03,step01]⟩
def program044 : SwapProgram := ⟨#[2,16,4,1,8],[step00,step03,step02]⟩
def program045 : SwapProgram := ⟨#[2,16,4,8,1],[step00,step03]⟩
def program046 : SwapProgram := ⟨#[2,16,8,1,4],[step00,step03,step07,step01]⟩
def program047 : SwapProgram := ⟨#[2,16,8,4,1],[step00,step03,step07]⟩
def program048 : SwapProgram := ⟨#[4,1,2,8,16],[step01,step00]⟩
def program049 : SwapProgram := ⟨#[4,1,2,16,8],[step01,step00,step09]⟩
def program050 : SwapProgram := ⟨#[4,1,8,2,16],[step01,step00,step05]⟩
def program051 : SwapProgram := ⟨#[4,1,8,16,2],[step01,step00,step05,step06]⟩
def program052 : SwapProgram := ⟨#[4,1,16,2,8],[step01,step00,step06,step05]⟩
def program053 : SwapProgram := ⟨#[4,1,16,8,2],[step01,step00,step06]⟩
def program054 : SwapProgram := ⟨#[4,2,1,8,16],[step01]⟩
def program055 : SwapProgram := ⟨#[4,2,1,16,8],[step01,step09]⟩
def program056 : SwapProgram := ⟨#[4,2,8,1,16],[step01,step02]⟩
def program057 : SwapProgram := ⟨#[4,2,8,16,1],[step01,step02,step03]⟩
def program058 : SwapProgram := ⟨#[4,2,16,1,8],[step01,step03,step02]⟩
def program059 : SwapProgram := ⟨#[4,2,16,8,1],[step01,step03]⟩
def program060 : SwapProgram := ⟨#[4,8,1,2,16],[step01,step05]⟩
def program061 : SwapProgram := ⟨#[4,8,1,16,2],[step01,step05,step06]⟩
def program062 : SwapProgram := ⟨#[4,8,2,1,16],[step01,step05,step00]⟩
def program063 : SwapProgram := ⟨#[4,8,2,16,1],[step01,step05,step00,step03]⟩
def program064 : SwapProgram := ⟨#[4,8,16,1,2],[step01,step05,step03,step00]⟩
def program065 : SwapProgram := ⟨#[4,8,16,2,1],[step01,step05,step03]⟩
def program066 : SwapProgram := ⟨#[4,16,1,2,8],[step01,step06,step05]⟩
def program067 : SwapProgram := ⟨#[4,16,1,8,2],[step01,step06]⟩
def program068 : SwapProgram := ⟨#[4,16,2,1,8],[step01,step06,step00,step02]⟩
def program069 : SwapProgram := ⟨#[4,16,2,8,1],[step01,step06,step00]⟩
def program070 : SwapProgram := ⟨#[4,16,8,1,2],[step01,step06,step02]⟩
def program071 : SwapProgram := ⟨#[4,16,8,2,1],[step01,step06,step02,step00]⟩
def program072 : SwapProgram := ⟨#[8,1,2,4,16],[step02,step00,step04]⟩
def program073 : SwapProgram := ⟨#[8,1,2,16,4],[step02,step00,step04,step08]⟩
def program074 : SwapProgram := ⟨#[8,1,4,2,16],[step02,step00]⟩
def program075 : SwapProgram := ⟨#[8,1,4,16,2],[step02,step00,step06]⟩
def program076 : SwapProgram := ⟨#[8,1,16,2,4],[step02,step00,step08]⟩
def program077 : SwapProgram := ⟨#[8,1,16,4,2],[step02,step00,step08,step04]⟩
def program078 : SwapProgram := ⟨#[8,2,1,4,16],[step02,step01]⟩
def program079 : SwapProgram := ⟨#[8,2,1,16,4],[step02,step01,step08]⟩
def program080 : SwapProgram := ⟨#[8,2,4,1,16],[step02]⟩
def program081 : SwapProgram := ⟨#[8,2,4,16,1],[step02,step03]⟩
def program082 : SwapProgram := ⟨#[8,2,16,1,4],[step02,step08]⟩
def program083 : SwapProgram := ⟨#[8,2,16,4,1],[step02,step08,step01]⟩
def program084 : SwapProgram := ⟨#[8,4,1,2,16],[step02,step04,step00]⟩
def program085 : SwapProgram := ⟨#[8,4,1,16,2],[step02,step04,step00,step06]⟩
def program086 : SwapProgram := ⟨#[8,4,2,1,16],[step02,step04]⟩
def program087 : SwapProgram := ⟨#[8,4,2,16,1],[step02,step04,step03]⟩
def program088 : SwapProgram := ⟨#[8,4,16,1,2],[step02,step04,step06]⟩
def program089 : SwapProgram := ⟨#[8,4,16,2,1],[step02,step04,step06,step00]⟩
def program090 : SwapProgram := ⟨#[8,16,1,2,4],[step02,step06,step01,step04]⟩
def program091 : SwapProgram := ⟨#[8,16,1,4,2],[step02,step06,step01]⟩
def program092 : SwapProgram := ⟨#[8,16,2,1,4],[step02,step06,step04]⟩
def program093 : SwapProgram := ⟨#[8,16,2,4,1],[step02,step06,step04,step01]⟩
def program094 : SwapProgram := ⟨#[8,16,4,1,2],[step02,step06]⟩
def program095 : SwapProgram := ⟨#[8,16,4,2,1],[step02,step06,step00]⟩
def program096 : SwapProgram := ⟨#[16,1,2,4,8],[step03,step00,step04,step07]⟩
def program097 : SwapProgram := ⟨#[16,1,2,8,4],[step03,step00,step04]⟩
def program098 : SwapProgram := ⟨#[16,1,4,2,8],[step03,step00,step05]⟩
def program099 : SwapProgram := ⟨#[16,1,4,8,2],[step03,step00]⟩
def program100 : SwapProgram := ⟨#[16,1,8,2,4],[step03,step00,step07,step04]⟩
def program101 : SwapProgram := ⟨#[16,1,8,4,2],[step03,step00,step07]⟩
def program102 : SwapProgram := ⟨#[16,2,1,4,8],[step03,step01,step07]⟩
def program103 : SwapProgram := ⟨#[16,2,1,8,4],[step03,step01]⟩
def program104 : SwapProgram := ⟨#[16,2,4,1,8],[step03,step02]⟩
def program105 : SwapProgram := ⟨#[16,2,4,8,1],[step03]⟩
def program106 : SwapProgram := ⟨#[16,2,8,1,4],[step03,step07,step01]⟩
def program107 : SwapProgram := ⟨#[16,2,8,4,1],[step03,step07]⟩
def program108 : SwapProgram := ⟨#[16,4,1,2,8],[step03,step04,step00,step05]⟩
def program109 : SwapProgram := ⟨#[16,4,1,8,2],[step03,step04,step00]⟩
def program110 : SwapProgram := ⟨#[16,4,2,1,8],[step03,step04,step02]⟩
def program111 : SwapProgram := ⟨#[16,4,2,8,1],[step03,step04]⟩
def program112 : SwapProgram := ⟨#[16,4,8,1,2],[step03,step04,step05,step00]⟩
def program113 : SwapProgram := ⟨#[16,4,8,2,1],[step03,step04,step05]⟩
def program114 : SwapProgram := ⟨#[16,8,1,2,4],[step03,step05,step01]⟩
def program115 : SwapProgram := ⟨#[16,8,1,4,2],[step03,step05,step01,step04]⟩
def program116 : SwapProgram := ⟨#[16,8,2,1,4],[step03,step05,step04,step01]⟩
def program117 : SwapProgram := ⟨#[16,8,2,4,1],[step03,step05,step04]⟩
def program118 : SwapProgram := ⟨#[16,8,4,1,2],[step03,step05,step00]⟩
def program119 : SwapProgram := ⟨#[16,8,4,2,1],[step03,step05]⟩
def getProgram (i : Nat) : SwapProgram :=
  if i < 120 then (if i < 60 then (if i < 30 then (if i < 15 then (if i < 7 then (if i < 3 then (if i < 1 then program000 else (if i < 2 then program001 else program002)) else (if i < 5 then (if i < 4 then program003 else program004) else (if i < 6 then program005 else program006))) else (if i < 11 then (if i < 9 then (if i < 8 then program007 else program008) else (if i < 10 then program009 else program010)) else (if i < 13 then (if i < 12 then program011 else program012) else (if i < 14 then program013 else program014)))) else (if i < 22 then (if i < 18 then (if i < 16 then program015 else (if i < 17 then program016 else program017)) else (if i < 20 then (if i < 19 then program018 else program019) else (if i < 21 then program020 else program021))) else (if i < 26 then (if i < 24 then (if i < 23 then program022 else program023) else (if i < 25 then program024 else program025)) else (if i < 28 then (if i < 27 then program026 else program027) else (if i < 29 then program028 else program029))))) else (if i < 45 then (if i < 37 then (if i < 33 then (if i < 31 then program030 else (if i < 32 then program031 else program032)) else (if i < 35 then (if i < 34 then program033 else program034) else (if i < 36 then program035 else program036))) else (if i < 41 then (if i < 39 then (if i < 38 then program037 else program038) else (if i < 40 then program039 else program040)) else (if i < 43 then (if i < 42 then program041 else program042) else (if i < 44 then program043 else program044)))) else (if i < 52 then (if i < 48 then (if i < 46 then program045 else (if i < 47 then program046 else program047)) else (if i < 50 then (if i < 49 then program048 else program049) else (if i < 51 then program050 else program051))) else (if i < 56 then (if i < 54 then (if i < 53 then program052 else program053) else (if i < 55 then program054 else program055)) else (if i < 58 then (if i < 57 then program056 else program057) else (if i < 59 then program058 else program059)))))) else (if i < 90 then (if i < 75 then (if i < 67 then (if i < 63 then (if i < 61 then program060 else (if i < 62 then program061 else program062)) else (if i < 65 then (if i < 64 then program063 else program064) else (if i < 66 then program065 else program066))) else (if i < 71 then (if i < 69 then (if i < 68 then program067 else program068) else (if i < 70 then program069 else program070)) else (if i < 73 then (if i < 72 then program071 else program072) else (if i < 74 then program073 else program074)))) else (if i < 82 then (if i < 78 then (if i < 76 then program075 else (if i < 77 then program076 else program077)) else (if i < 80 then (if i < 79 then program078 else program079) else (if i < 81 then program080 else program081))) else (if i < 86 then (if i < 84 then (if i < 83 then program082 else program083) else (if i < 85 then program084 else program085)) else (if i < 88 then (if i < 87 then program086 else program087) else (if i < 89 then program088 else program089))))) else (if i < 105 then (if i < 97 then (if i < 93 then (if i < 91 then program090 else (if i < 92 then program091 else program092)) else (if i < 95 then (if i < 94 then program093 else program094) else (if i < 96 then program095 else program096))) else (if i < 101 then (if i < 99 then (if i < 98 then program097 else program098) else (if i < 100 then program099 else program100)) else (if i < 103 then (if i < 102 then program101 else program102) else (if i < 104 then program103 else program104)))) else (if i < 112 then (if i < 108 then (if i < 106 then program105 else (if i < 107 then program106 else program107)) else (if i < 110 then (if i < 109 then program108 else program109) else (if i < 111 then program110 else program111))) else (if i < 116 then (if i < 114 then (if i < 113 then program112 else program113) else (if i < 115 then program114 else program115)) else (if i < 118 then (if i < 117 then program116 else program117) else (if i < 119 then program118 else program119))))))) else default
def getProgramIndex00 (i : Nat) : Nat :=
  if i < 120 then i else 0
def getProgramIndex01 (i : Nat) : Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 1 else 2)) else (if i < 4 then 3 else (if i < 5 then 4 else 5))) else (if i < 9 then (if i < 7 then 6 else (if i < 8 then 7 else 8)) else (if i < 10 then 9 else (if i < 11 then 10 else 11)))) else (if i < 18 then (if i < 15 then (if i < 13 then 12 else (if i < 14 then 13 else 14)) else (if i < 16 then 15 else (if i < 17 then 16 else 17))) else (if i < 21 then (if i < 19 then 18 else (if i < 20 then 19 else 20)) else (if i < 22 then 21 else (if i < 23 then 22 else 23))))) else 0
def getProgramIndex02 (i : Nat) : Nat :=
  if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 1 else 2)) else (if i < 4 then 3 else (if i < 5 then 4 else 5))) else (if i < 9 then (if i < 7 then 24 else (if i < 8 then 25 else 26)) else (if i < 10 then 27 else (if i < 11 then 28 else 29)))) else 0
def getProgramIndex03 (i : Nat) : Nat :=
  if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 1 else 6)) else (if i < 4 then 7 else (if i < 5 then 24 else 25))) else (if i < 9 then (if i < 7 then 30 else (if i < 8 then 31 else 48)) else (if i < 10 then 49 else (if i < 11 then 54 else 55)))) else 0
def getProgramIndex04 (i : Nat) : Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 2 else 6)) else (if i < 4 then 8 else (if i < 5 then 12 else 14))) else (if i < 9 then (if i < 7 then 24 else (if i < 8 then 26 else 30)) else (if i < 10 then 32 else (if i < 11 then 36 else 38)))) else (if i < 18 then (if i < 15 then (if i < 13 then 48 else (if i < 14 then 50 else 54)) else (if i < 16 then 56 else (if i < 17 then 60 else 62))) else (if i < 21 then (if i < 19 then 72 else (if i < 20 then 74 else 78)) else (if i < 22 then 80 else (if i < 23 then 84 else 86))))) else 0
def getProgramIndex05 (i : Nat) : Nat :=
  if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 1 else 6)) else (if i < 4 then 7 else (if i < 5 then 24 else 25))) else (if i < 9 then (if i < 7 then 30 else (if i < 8 then 31 else 48)) else (if i < 10 then 49 else (if i < 11 then 54 else 55)))) else 0
def getProgramIndex06 (i : Nat) : Nat :=
  if i < 120 then i else 0
def getProgramIndex07 (i : Nat) : Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 2 else 6)) else (if i < 4 then 8 else (if i < 5 then 12 else 14))) else (if i < 9 then (if i < 7 then 24 else (if i < 8 then 26 else 30)) else (if i < 10 then 32 else (if i < 11 then 36 else 38)))) else (if i < 18 then (if i < 15 then (if i < 13 then 48 else (if i < 14 then 50 else 54)) else (if i < 16 then 56 else (if i < 17 then 60 else 62))) else (if i < 21 then (if i < 19 then 72 else (if i < 20 then 74 else 78)) else (if i < 22 then 80 else (if i < 23 then 84 else 86))))) else 0
def getProgramIndex08 (i : Nat) : Nat :=
  if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 6 else 24)) else (if i < 4 then 30 else (if i < 5 then 48 else 54))) else 0
def getProgramIndex09 (i : Nat) : Nat :=
  if i < 24 then (if i < 12 then (if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 1 else 2)) else (if i < 4 then 3 else (if i < 5 then 4 else 5))) else (if i < 9 then (if i < 7 then 6 else (if i < 8 then 7 else 8)) else (if i < 10 then 9 else (if i < 11 then 10 else 11)))) else (if i < 18 then (if i < 15 then (if i < 13 then 12 else (if i < 14 then 13 else 14)) else (if i < 16 then 15 else (if i < 17 then 16 else 17))) else (if i < 21 then (if i < 19 then 18 else (if i < 20 then 19 else 20)) else (if i < 22 then 21 else (if i < 23 then 22 else 23))))) else 0
def getProgramIndex10 (i : Nat) : Nat :=
  if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 1 else 2)) else (if i < 4 then 3 else (if i < 5 then 4 else 5))) else 0
def getProgramIndex11 (i : Nat) : Nat :=
  if i < 4 then (if i < 2 then (if i < 1 then 0 else 1) else (if i < 3 then 6 else 7)) else 0
def getProgramIndex12 (i : Nat) : Nat :=
  if i < 6 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 2 else 6)) else (if i < 4 then 8 else (if i < 5 then 12 else 14))) else 0
def getProgramIndex13 (i : Nat) : Nat :=
  if i < 4 then (if i < 2 then (if i < 1 then 0 else 1) else (if i < 3 then 6 else 7)) else 0
def getProgramIndex (f i : Nat) : Nat :=
  (if f < 7 then (if f < 3 then (if f < 1 then getProgramIndex00 i else (if f < 2 then getProgramIndex01 i else getProgramIndex02 i)) else (if f < 5 then (if f < 4 then getProgramIndex03 i else getProgramIndex04 i) else (if f < 6 then getProgramIndex05 i else getProgramIndex06 i))) else (if f < 10 then (if f < 8 then getProgramIndex07 i else (if f < 9 then getProgramIndex08 i else getProgramIndex09 i)) else (if f < 12 then (if f < 11 then getProgramIndex10 i else getProgramIndex11 i) else (if f < 13 then getProgramIndex12 i else getProgramIndex13 i))))
def familyProgram (f i : Nat) : SwapProgram := getProgram (getProgramIndex f i)
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
