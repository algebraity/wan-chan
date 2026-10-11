// Independent forward RUP checker. This executable links no CaDiCaL code.
// Original clauses must match a read-only, sealed RAM file supplied by Python.
// Proof events arrive only through stdin, connected to an anonymous pipe.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <unordered_map>
#include <vector>

struct Reader {
  FILE *file;
  explicit Reader(FILE *f) : file(f) {
    if (!f) throw std::runtime_error("cannot open input");
  }
  int token() {
    int c;
    do { c = getc_unlocked(file); } while (c != EOF && c <= 32);
    return c;
  }
  int64_t integer() {
    int c = token(), sign = 1;
    if (c == '-') { sign = -1; c = getc_unlocked(file); }
    if (c < '0' || c > '9') throw std::runtime_error("expected integer");
    uint64_t value = 0;
    while (c >= '0' && c <= '9') {
      unsigned digit = c - '0';
      if (value > (uint64_t(INT64_MAX) - digit) / 10)
        throw std::runtime_error("integer overflow");
      value = value * 10 + digit;
      c = getc_unlocked(file);
    }
    if (c != EOF && c > 32) throw std::runtime_error("invalid integer delimiter");
    return sign * int64_t(value);
  }
  std::vector<int> clause() {
    std::vector<int> result;
    for (int64_t value; (value = integer()) != 0;) {
      if (value <= INT32_MIN || value > INT32_MAX)
        throw std::runtime_error("literal outside range");
      result.push_back(int(value));
    }
    std::sort(result.begin(), result.end());
    result.erase(std::unique(result.begin(), result.end()), result.end());
    return result;
  }
};

struct Checker {
  std::unordered_map<int64_t, std::vector<int>> clauses, saved;
  std::vector<uint64_t> stamps{0};
  std::vector<int8_t> assignments{0};
  uint64_t stamp = 0, originals = 0, derived = 0, deletions = 0;
  bool proved_empty = false;

  int value(int literal) const {
    size_t variable = std::abs(literal);
    return variable < stamps.size() && stamps[variable] == stamp
      ? assignments[variable] * (literal > 0 ? 1 : -1) : 0;
  }
  void assign(int literal) {
    size_t variable = std::abs(literal);
    if (variable >= stamps.size()) {
      stamps.resize(variable + 1); assignments.resize(variable + 1);
    }
    stamps[variable] = stamp;
    assignments[variable] = literal > 0 ? 1 : -1;
  }
  bool rup(const std::vector<int>& proposed, const std::vector<int64_t>& hints) {
    if (++stamp == 0) throw std::runtime_error("assignment stamp overflow");
    bool tautology = false;
    for (int literal : proposed) {
      if (value(literal) == 1) tautology = true;
      assign(-literal);
    }
    for (auto id : hints)
      if (id <= 0 || !clauses.count(id))
        throw std::runtime_error("unknown or nonpositive antecedent");
    if (tautology) return true;
    for (auto id : hints) {
      int unit = 0;
      bool satisfied = false, several_unassigned = false;
      for (int literal : clauses.at(id)) {
        int truth = value(literal);
        if (truth == 1) { satisfied = true; break; }
        if (truth == 0) {
          if (unit && unit != literal) several_unassigned = true;
          unit = literal;
        }
      }
      if (satisfied) continue;
      if (!unit) return true;
      if (several_unassigned) throw std::runtime_error("antecedent is not unit");
      assign(unit);
    }
    return false;
  }
  void insert(int64_t id, std::vector<int> clause) {
    if (id <= 0 || clauses.count(id)) throw std::runtime_error("invalid clause ID");
    proved_empty |= clause.empty();
    clauses.emplace(id, std::move(clause));
  }
};

int main(int argc, char **argv) {
  if (argc != 2) return 1;
  try {
    Reader proof(stdin), axioms(fopen(argv[1], "r"));
    Checker checker;
    for (int tag; (tag = proof.token()) != EOF;) {
      if (tag == 'o' || tag == 'r' || tag == 'a') {
        int64_t id = proof.integer();
        auto clause = proof.clause();
        if (tag == 'o') {
          if (clause != axioms.clause()) throw std::runtime_error("unauthorized original");
          ++checker.originals;
        } else if (tag == 'r') {
          auto it = checker.saved.find(id);
          if (it == checker.saved.end() || it->second != clause)
            throw std::runtime_error("invalid restoration");
          checker.saved.erase(it);
        } else {
          std::vector<int64_t> hints;
          for (int64_t id; (id = proof.integer()) != 0;) hints.push_back(id);
          if (!checker.rup(clause, hints)) throw std::runtime_error("RUP check failed");
          ++checker.derived;
        }
        checker.insert(id, std::move(clause));
      } else if (tag == 'd') {
        if (!checker.clauses.erase(proof.integer()))
          throw std::runtime_error("deletion of unknown clause");
        ++checker.deletions;
      } else if (tag == 'w') {
        auto id = proof.integer();
        if (!checker.clauses.count(id)) throw std::runtime_error("unknown saved clause");
        checker.saved[id] = checker.clauses.at(id);
      } else if (tag == 's') {
        checker.saved.erase(proof.integer());
      } else if (tag == 'z') {
        auto result = proof.integer();
        if (result != 0 && result != 10 && result != 20)
          throw std::runtime_error("invalid result");
        if (result == 20 && !checker.proved_empty)
          throw std::runtime_error("no checked empty clause");
        if (axioms.token() != EOF) throw std::runtime_error("omitted original clauses");
        if (proof.token() != EOF) throw std::runtime_error("events after conclusion");
        printf("%s originals=%llu derived=%llu deletions=%llu live=%zu\n",
               result == 20 ? "UNSAT_RUP_RAM_CHECKED" : "NO_UNSAT_CONCLUSION",
               (unsigned long long)checker.originals,
               (unsigned long long)checker.derived,
               (unsigned long long)checker.deletions, checker.clauses.size());
        return result == 20 ? 0 : 2;
      } else throw std::runtime_error("unsupported proof event");
    }
    throw std::runtime_error("proof stream has no conclusion");
  } catch (const std::exception& error) {
    fprintf(stderr, "REJECTED: %s\n", error.what());
    return 1;
  }
}
