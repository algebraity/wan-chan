// Strict positive-LRAT replay using the independent live RUP kernel.
// Keep the historical live checker source unchanged. This entry point loads
// the exact final DIMACS CNF, then accepts ordinary add/delete LRAT records.
// An empty clause requires an actual checked propagation conflict.
#define main authenticated_live_main
#include "../search/live_rup_check.cpp"
#undef main

int main(int argc, char **argv) {
  if (argc != 3) return 1;
  try {
    FILE *cnf = fopen(argv[1], "r"), *certificate = fopen(argv[2], "r");
    if (!cnf || !certificate) throw std::runtime_error("open failed");
    long long n, count;
    if (fscanf(cnf, " p cnf %lld %lld", &n, &count) != 2 || n < 0 ||
        n > INT32_MAX || count < 0)
      throw std::runtime_error("invalid DIMACS header");
    Input originals(cnf), proof(certificate);
    Kernel kernel;
    for (int64_t id = 1; id <= count; ++id) {
      auto clause = originals.clause();
      for (int lit : clause)
        if (std::abs(lit) > n) throw std::runtime_error("CNF variable out of range");
      kernel.put(id, std::move(clause));
      ++kernel.originals;
    }
    if (originals.nonspace() != EOF)
      throw std::runtime_error("data after final CNF clause");
    int64_t last = count;
    for (int first; (first = proof.nonspace()) != EOF;) {
      ungetc(first, certificate);
      int64_t id = proof.integer();
      if (id <= 0) throw std::runtime_error("invalid LRAT record ID");
      int tag = proof.nonspace();
      if (tag == 'd') {
        if (id > last) throw std::runtime_error("future deletion record");
        for (int64_t deleted; (deleted = proof.integer());) {
          if (deleted <= 0 || !kernel.live.erase(deleted))
            throw std::runtime_error("delete unknown LRAT ID");
          ++kernel.deleted;
        }
      } else {
        ungetc(tag, certificate);
        if (id <= last) throw std::runtime_error("nonfresh derived LRAT ID");
        auto clause = proof.clause();
        for (int lit : clause)
          if (std::abs(lit) > n) throw std::runtime_error("proof variable out of range");
        std::vector<int64_t> hints;
        for (int64_t hint; (hint = proof.integer());) hints.push_back(hint);
        if (!kernel.rup(clause, hints)) throw std::runtime_error("RUP failed");
        kernel.put(id, std::move(clause));
        last = id;
        ++kernel.derived;
      }
    }
    if (!kernel.empty) throw std::runtime_error("no checked empty clause");
    printf("c VERIFIED_POSITIVE_LRAT original=%llu derived=%llu deleted=%llu\n",
           (unsigned long long)kernel.originals,
           (unsigned long long)kernel.derived,
           (unsigned long long)kernel.deleted);
    fclose(cnf);
    fclose(certificate);
    return 0;
  } catch (const std::exception &error) {
    fprintf(stderr, "c REJECTED_POSITIVE_LRAT: %s\n", error.what());
    return 1;
  }
}
