// T6 replay with zero meaning unlimited; generic RAM-only RUP transport.
// Arguments: pipe-write-fd maximum-variable clause-count seconds seed.
#include "cadical.hpp"
#include "tracer.hpp"
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <sys/resource.h>
#include <vector>

struct Deadline : CaDiCaL::Terminator {
  std::chrono::steady_clock::time_point stop;
  bool terminate() override { return std::chrono::steady_clock::now() >= stop; }
};

struct Stream : CaDiCaL::Tracer {
  FILE *file;
  explicit Stream(int descriptor) : file(fdopen(descriptor, "w")) {
    if (!file) std::abort();
    setvbuf(file, nullptr, _IOFBF, 262144);
  }
  ~Stream() override { fclose(file); }
  void clause(char tag, int64_t id, const std::vector<int>& literals) {
    fprintf(file, "%c %lld ", tag, (long long)id);
    for (int literal : literals) fprintf(file, "%d ", literal);
    fputs("0 ", file);
  }
  void add_original_clause(int64_t id, bool, const std::vector<int>& literals,
                           bool restored) override {
    clause(restored ? 'r' : 'o', id, literals); fputc('\n', file);
  }
  void add_derived_clause(int64_t id, bool, int witness,
                         const std::vector<int>& literals,
                         const std::vector<int64_t>& hints) override {
    // Extended-resolution/RAT events are deliberately unsupported by the
    // independent checker. Factoring is disabled below, before any clauses.
    if (witness) std::abort();
    clause('a', id, literals);
    for (auto hint : hints) fprintf(file, "%lld ", (long long)hint);
    fputs("0\n", file);
  }
  void delete_clause(int64_t id, bool, const std::vector<int>&) override {
    fprintf(file, "d %lld\n", (long long)id);
  }
  void weaken_minus(int64_t id, const std::vector<int>&) override {
    fprintf(file, "w %lld\n", (long long)id);
  }
  void strengthen(int64_t id) override { fprintf(file, "s %lld\n", (long long)id); }
  void finish(int result) { fprintf(file, "z %d\n", result); fflush(file); }
};

int main(int argc, char **argv) {
  if (argc != 6) return 1;
  rlimit no_core{0, 0};
  if (setrlimit(RLIMIT_CORE, &no_core)) return 1;
  std::ios::sync_with_stdio(false);
  std::cin.tie(nullptr);
  int maximum = std::atoi(argv[2]), count = std::atoi(argv[3]);
  int seconds = std::atoi(argv[4]), seed = std::atoi(argv[5]);
  if (maximum < 1 || count < 0 || seconds < 0 || seed < 0) return 1;
  CaDiCaL::Solver solver;
  solver.set("quiet", 1);
  solver.set("seed", seed);
  solver.set("factor", 0);
  if (!solver.set("check", 1) || !solver.set("checkproof", 2)) return 1;
  auto *stream = new Stream(std::atoi(argv[1]));
  solver.connect_proof_tracer(stream, true);
  solver.resize(maximum);
  for (int index = 0, literal; index < count; ++index) {
    do {
      if (!(std::cin >> literal) || literal < -maximum || literal > maximum)
        return 1;
      solver.add(literal);
    } while (literal);
  }
  Deadline deadline;
  if (seconds > 0) {
    deadline.stop = std::chrono::steady_clock::now() + std::chrono::seconds(seconds);
    solver.connect_terminator(&deadline);
  }
  int result = solver.solve();
  if (result) solver.conclude();
  solver.disconnect_proof_tracer(stream);
  stream->finish(result);
  delete stream;
  std::cout << "result " << result << " conflicts "
            << solver.get_statistic_value("conflicts") << std::endl;
  return result;
}
