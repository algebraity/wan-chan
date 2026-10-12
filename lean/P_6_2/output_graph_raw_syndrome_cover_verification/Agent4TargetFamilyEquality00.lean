import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0006
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0007
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0008
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0009
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0010
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0011
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0012
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0013
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0014
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0015
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0016
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0017
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0018
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0019
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0020
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0021
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0022
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0023
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0024
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0025
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0026
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0027
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0028
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0029
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0030
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0031
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0032
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0033
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0034
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0035
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0036
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0037
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0038
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0039
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0040
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0041
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0042
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0043
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0044
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0045
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0046
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0047
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0048
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0049
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0050
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0051
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0052
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0053
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0054
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0055
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0056
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0057
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind00_0058
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks00 (b : Nat) (hb : b<(15031+255)/256) : blockEqualityCheck fastFamily00 (256*b) (targetBlock 0 b)=true := by
  change b<59 at hb
  by_cases h29 : b<29
  ·
    by_cases h14 : b<14
    ·
      by_cases h7 : b<7
      ·
        by_cases h3 : b<3
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockEqualityCheck fastFamily00 0 targetFrame00Block0000=true
            exact target_bind00_0000
          ·
            by_cases h2 : b<2
            ·
              have he : b=1 := by omega
              subst b
              change blockEqualityCheck fastFamily00 256 targetFrame00Block0001=true
              exact target_bind00_0001
            ·
              have he : b=2 := by omega
              subst b
              change blockEqualityCheck fastFamily00 512 targetFrame00Block0002=true
              exact target_bind00_0002
        ·
          by_cases h5 : b<5
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockEqualityCheck fastFamily00 768 targetFrame00Block0003=true
              exact target_bind00_0003
            ·
              have he : b=4 := by omega
              subst b
              change blockEqualityCheck fastFamily00 1024 targetFrame00Block0004=true
              exact target_bind00_0004
          ·
            by_cases h6 : b<6
            ·
              have he : b=5 := by omega
              subst b
              change blockEqualityCheck fastFamily00 1280 targetFrame00Block0005=true
              exact target_bind00_0005
            ·
              have he : b=6 := by omega
              subst b
              change blockEqualityCheck fastFamily00 1536 targetFrame00Block0006=true
              exact target_bind00_0006
      ·
        by_cases h10 : b<10
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockEqualityCheck fastFamily00 1792 targetFrame00Block0007=true
            exact target_bind00_0007
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockEqualityCheck fastFamily00 2048 targetFrame00Block0008=true
              exact target_bind00_0008
            ·
              have he : b=9 := by omega
              subst b
              change blockEqualityCheck fastFamily00 2304 targetFrame00Block0009=true
              exact target_bind00_0009
        ·
          by_cases h12 : b<12
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockEqualityCheck fastFamily00 2560 targetFrame00Block0010=true
              exact target_bind00_0010
            ·
              have he : b=11 := by omega
              subst b
              change blockEqualityCheck fastFamily00 2816 targetFrame00Block0011=true
              exact target_bind00_0011
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockEqualityCheck fastFamily00 3072 targetFrame00Block0012=true
              exact target_bind00_0012
            ·
              have he : b=13 := by omega
              subst b
              change blockEqualityCheck fastFamily00 3328 targetFrame00Block0013=true
              exact target_bind00_0013
    ·
      by_cases h21 : b<21
      ·
        by_cases h17 : b<17
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockEqualityCheck fastFamily00 3584 targetFrame00Block0014=true
            exact target_bind00_0014
          ·
            by_cases h16 : b<16
            ·
              have he : b=15 := by omega
              subst b
              change blockEqualityCheck fastFamily00 3840 targetFrame00Block0015=true
              exact target_bind00_0015
            ·
              have he : b=16 := by omega
              subst b
              change blockEqualityCheck fastFamily00 4096 targetFrame00Block0016=true
              exact target_bind00_0016
        ·
          by_cases h19 : b<19
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockEqualityCheck fastFamily00 4352 targetFrame00Block0017=true
              exact target_bind00_0017
            ·
              have he : b=18 := by omega
              subst b
              change blockEqualityCheck fastFamily00 4608 targetFrame00Block0018=true
              exact target_bind00_0018
          ·
            by_cases h20 : b<20
            ·
              have he : b=19 := by omega
              subst b
              change blockEqualityCheck fastFamily00 4864 targetFrame00Block0019=true
              exact target_bind00_0019
            ·
              have he : b=20 := by omega
              subst b
              change blockEqualityCheck fastFamily00 5120 targetFrame00Block0020=true
              exact target_bind00_0020
      ·
        by_cases h25 : b<25
        ·
          by_cases h23 : b<23
          ·
            by_cases h22 : b<22
            ·
              have he : b=21 := by omega
              subst b
              change blockEqualityCheck fastFamily00 5376 targetFrame00Block0021=true
              exact target_bind00_0021
            ·
              have he : b=22 := by omega
              subst b
              change blockEqualityCheck fastFamily00 5632 targetFrame00Block0022=true
              exact target_bind00_0022
          ·
            by_cases h24 : b<24
            ·
              have he : b=23 := by omega
              subst b
              change blockEqualityCheck fastFamily00 5888 targetFrame00Block0023=true
              exact target_bind00_0023
            ·
              have he : b=24 := by omega
              subst b
              change blockEqualityCheck fastFamily00 6144 targetFrame00Block0024=true
              exact target_bind00_0024
        ·
          by_cases h27 : b<27
          ·
            by_cases h26 : b<26
            ·
              have he : b=25 := by omega
              subst b
              change blockEqualityCheck fastFamily00 6400 targetFrame00Block0025=true
              exact target_bind00_0025
            ·
              have he : b=26 := by omega
              subst b
              change blockEqualityCheck fastFamily00 6656 targetFrame00Block0026=true
              exact target_bind00_0026
          ·
            by_cases h28 : b<28
            ·
              have he : b=27 := by omega
              subst b
              change blockEqualityCheck fastFamily00 6912 targetFrame00Block0027=true
              exact target_bind00_0027
            ·
              have he : b=28 := by omega
              subst b
              change blockEqualityCheck fastFamily00 7168 targetFrame00Block0028=true
              exact target_bind00_0028
  ·
    by_cases h44 : b<44
    ·
      by_cases h36 : b<36
      ·
        by_cases h32 : b<32
        ·
          by_cases h30 : b<30
          ·
            have he : b=29 := by omega
            subst b
            change blockEqualityCheck fastFamily00 7424 targetFrame00Block0029=true
            exact target_bind00_0029
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockEqualityCheck fastFamily00 7680 targetFrame00Block0030=true
              exact target_bind00_0030
            ·
              have he : b=31 := by omega
              subst b
              change blockEqualityCheck fastFamily00 7936 targetFrame00Block0031=true
              exact target_bind00_0031
        ·
          by_cases h34 : b<34
          ·
            by_cases h33 : b<33
            ·
              have he : b=32 := by omega
              subst b
              change blockEqualityCheck fastFamily00 8192 targetFrame00Block0032=true
              exact target_bind00_0032
            ·
              have he : b=33 := by omega
              subst b
              change blockEqualityCheck fastFamily00 8448 targetFrame00Block0033=true
              exact target_bind00_0033
          ·
            by_cases h35 : b<35
            ·
              have he : b=34 := by omega
              subst b
              change blockEqualityCheck fastFamily00 8704 targetFrame00Block0034=true
              exact target_bind00_0034
            ·
              have he : b=35 := by omega
              subst b
              change blockEqualityCheck fastFamily00 8960 targetFrame00Block0035=true
              exact target_bind00_0035
      ·
        by_cases h40 : b<40
        ·
          by_cases h38 : b<38
          ·
            by_cases h37 : b<37
            ·
              have he : b=36 := by omega
              subst b
              change blockEqualityCheck fastFamily00 9216 targetFrame00Block0036=true
              exact target_bind00_0036
            ·
              have he : b=37 := by omega
              subst b
              change blockEqualityCheck fastFamily00 9472 targetFrame00Block0037=true
              exact target_bind00_0037
          ·
            by_cases h39 : b<39
            ·
              have he : b=38 := by omega
              subst b
              change blockEqualityCheck fastFamily00 9728 targetFrame00Block0038=true
              exact target_bind00_0038
            ·
              have he : b=39 := by omega
              subst b
              change blockEqualityCheck fastFamily00 9984 targetFrame00Block0039=true
              exact target_bind00_0039
        ·
          by_cases h42 : b<42
          ·
            by_cases h41 : b<41
            ·
              have he : b=40 := by omega
              subst b
              change blockEqualityCheck fastFamily00 10240 targetFrame00Block0040=true
              exact target_bind00_0040
            ·
              have he : b=41 := by omega
              subst b
              change blockEqualityCheck fastFamily00 10496 targetFrame00Block0041=true
              exact target_bind00_0041
          ·
            by_cases h43 : b<43
            ·
              have he : b=42 := by omega
              subst b
              change blockEqualityCheck fastFamily00 10752 targetFrame00Block0042=true
              exact target_bind00_0042
            ·
              have he : b=43 := by omega
              subst b
              change blockEqualityCheck fastFamily00 11008 targetFrame00Block0043=true
              exact target_bind00_0043
    ·
      by_cases h51 : b<51
      ·
        by_cases h47 : b<47
        ·
          by_cases h45 : b<45
          ·
            have he : b=44 := by omega
            subst b
            change blockEqualityCheck fastFamily00 11264 targetFrame00Block0044=true
            exact target_bind00_0044
          ·
            by_cases h46 : b<46
            ·
              have he : b=45 := by omega
              subst b
              change blockEqualityCheck fastFamily00 11520 targetFrame00Block0045=true
              exact target_bind00_0045
            ·
              have he : b=46 := by omega
              subst b
              change blockEqualityCheck fastFamily00 11776 targetFrame00Block0046=true
              exact target_bind00_0046
        ·
          by_cases h49 : b<49
          ·
            by_cases h48 : b<48
            ·
              have he : b=47 := by omega
              subst b
              change blockEqualityCheck fastFamily00 12032 targetFrame00Block0047=true
              exact target_bind00_0047
            ·
              have he : b=48 := by omega
              subst b
              change blockEqualityCheck fastFamily00 12288 targetFrame00Block0048=true
              exact target_bind00_0048
          ·
            by_cases h50 : b<50
            ·
              have he : b=49 := by omega
              subst b
              change blockEqualityCheck fastFamily00 12544 targetFrame00Block0049=true
              exact target_bind00_0049
            ·
              have he : b=50 := by omega
              subst b
              change blockEqualityCheck fastFamily00 12800 targetFrame00Block0050=true
              exact target_bind00_0050
      ·
        by_cases h55 : b<55
        ·
          by_cases h53 : b<53
          ·
            by_cases h52 : b<52
            ·
              have he : b=51 := by omega
              subst b
              change blockEqualityCheck fastFamily00 13056 targetFrame00Block0051=true
              exact target_bind00_0051
            ·
              have he : b=52 := by omega
              subst b
              change blockEqualityCheck fastFamily00 13312 targetFrame00Block0052=true
              exact target_bind00_0052
          ·
            by_cases h54 : b<54
            ·
              have he : b=53 := by omega
              subst b
              change blockEqualityCheck fastFamily00 13568 targetFrame00Block0053=true
              exact target_bind00_0053
            ·
              have he : b=54 := by omega
              subst b
              change blockEqualityCheck fastFamily00 13824 targetFrame00Block0054=true
              exact target_bind00_0054
        ·
          by_cases h57 : b<57
          ·
            by_cases h56 : b<56
            ·
              have he : b=55 := by omega
              subst b
              change blockEqualityCheck fastFamily00 14080 targetFrame00Block0055=true
              exact target_bind00_0055
            ·
              have he : b=56 := by omega
              subst b
              change blockEqualityCheck fastFamily00 14336 targetFrame00Block0056=true
              exact target_bind00_0056
          ·
            by_cases h58 : b<58
            ·
              have he : b=57 := by omega
              subst b
              change blockEqualityCheck fastFamily00 14592 targetFrame00Block0057=true
              exact target_bind00_0057
            ·
              have he : b=58 := by omega
              subst b
              change blockEqualityCheck fastFamily00 14848 targetFrame00Block0058=true
              exact target_bind00_0058

theorem target_family_sizes00 : originalSizesCheck 15031 (targetBlock 0)=true := by decide +kernel
#print axioms target_family_sizes00

theorem fast_family_bound00 (i : Nat) (hi : i<targetLengths[0]!) : fastFamily00 i=getNormalizedTarget 0 i := by
  change i<15031 at hi
  exact bounded_getter_equality fastFamily00 (targetBlock 0) 15031 target_family_blocks00 (checked_original_sizes _ _ target_family_sizes00) i hi
#print axioms fast_family_bound00

end TanukiP62.RawSyndromeCover.TargetLookup
