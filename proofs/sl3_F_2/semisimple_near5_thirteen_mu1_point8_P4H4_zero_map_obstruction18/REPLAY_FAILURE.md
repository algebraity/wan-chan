# Preserved ordinary-replay failure

The initial freeze completed, but ordinary replay failed because two abstract-space fields used Python tuples while frozen JSON contains lists. The complete JSON-normalized computation exactly equals the frozen data; the mathematical cover did not change. The original source, data and freeze receipt are preserved byte for byte, and this package must not be used as an accepted premise.

The separate [corrected package](../semisimple_near5_thirteen_mu1_point8_P4H4_kernel_zero_obstruction18/README.md) explicitly constructs lists before serialization and must pass ordinary replay and independent review before use. See [the failure record](../../../results/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_zero_map_obstruction18/replay_failure.json).
