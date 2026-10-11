// Persistent incremental CaDiCaL worker with an inline RAM LRAT checker.
// No proof file or proof byte stream is ever written to disk.
// stdin: add EPOCH MAXVAR COUNT FREEZECOUNT, freeze vars, COUNT clauses;
//        run SECONDS; stats; quit.
// An arriving command interrupts solve cooperatively and retains learning.
#include "cadical.hpp"
#include <chrono>
#include <csignal>
#include <cstdlib>
#include <iostream>
#include <poll.h>
#include <string>
#include <sys/resource.h>
#include <unistd.h>

static volatile sig_atomic_t stopping = 0;
static void stop_signal(int) { stopping = 1; }

struct Pending : CaDiCaL::Terminator {
  std::chrono::steady_clock::time_point deadline;
  bool terminate() override {
    if (stopping || std::chrono::steady_clock::now() >= deadline) return true;
    auto *buffer = std::cin.rdbuf();
    while (buffer->in_avail() > 0) {
      int c = buffer->sgetc();
      if (c > 32) return true;
      buffer->sbumpc();
    }
    pollfd descriptor{STDIN_FILENO, POLLIN, 0};
    return poll(&descriptor, 1, 0) > 0 &&
           (descriptor.revents & (POLLIN | POLLHUP));
  }
};

int main(int argc, char **argv) {
  if (argc != 2) return 1;
  // A rejected proof must not put its RAM clause database in a core file.
  rlimit no_core{0, 0};
  if (setrlimit(RLIMIT_CORE, &no_core)) return 1;
  std::ios::sync_with_stdio(false);
  std::cin.tie(nullptr);
  signal(SIGTERM, stop_signal);
  signal(SIGINT, stop_signal);
  CaDiCaL::Solver solver;
  int seed = std::atoi(argv[1]);
  if (seed % 4 == 1) solver.configure("unsat");
  if (seed % 4 == 2) solver.configure("sat");
  if (seed % 4 == 3) solver.set("elim", 0);
  solver.set("quiet", 1);
  solver.set("seed", seed);
  solver.set("shuffle", 1);
  solver.set("shufflerandom", 1);
  solver.set("phase", seed % 2);
  // Both options precede the first input clause: every original and every
  // derived clause enters CaDiCaL's LratChecker in the same solver thread.
  // conclude() explicitly checks an empty clause for a global UNSAT result.
  if (!solver.set("check", 1) || !solver.set("checkproof", 2)) return 2;
  Pending pending;
  solver.connect_terminator(&pending);
  int maximum = 0, epoch = -1;
  std::string command;
  while (!stopping && (std::cin >> command)) {
    if (command == "add") {
      int count, freeze_count;
      if (!(std::cin >> epoch >> maximum >> count >> freeze_count)) return 1;
      solver.resize(maximum);
      for (int i = 0, var; i < freeze_count; ++i) {
        if (!(std::cin >> var)) return 1;
        solver.freeze(var);
      }
      for (int i = 0, lit; i < count; ++i) {
        do {
          if (!(std::cin >> lit)) return 1;
          solver.add(lit);
        } while (lit);
      }
      std::cout << "added " << epoch << " " << maximum << " " << count
                << std::endl;
    } else if (command == "run") {
      int seconds;
      if (!(std::cin >> seconds) || seconds < 1) return 1;
      pending.deadline = std::chrono::steady_clock::now() +
                         std::chrono::seconds(seconds);
      int result = solver.solve();
      std::cout << "result " << result << " " << epoch << " "
                << solver.get_statistic_value("conflicts") << " "
                << solver.get_statistic_value("decisions") << " "
                << solver.get_statistic_value("redundant") << std::endl;
      if (result == 10) {
        std::cout << "v ";
        for (int v = 1; v <= maximum; ++v) std::cout << solver.val(v) << " ";
        std::cout << "0" << std::endl;
        solver.conclude();
        std::cout << "verification SAT_MODEL_INTERNAL_CHECKED" << std::endl;
        return 10;
      }
      if (result == 20) {
        solver.conclude();
        std::cout << "verification UNSAT_LRAT_RAM_CHECKED" << std::endl;
        return 20;
      }
    } else if (command == "stats") {
      std::cout << "stats " << epoch << " "
                << solver.get_statistic_value("conflicts") << " "
                << solver.get_statistic_value("decisions") << " "
                << solver.get_statistic_value("redundant") << std::endl;
    } else if (command == "quit") return 0;
    else return 1;
  }
  return 0;
}
