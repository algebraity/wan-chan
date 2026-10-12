#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <vector>
using U = uint32_t;

U image(U points, const std::array<unsigned,32>& map) {
  U result = 0;
  while (points) {
    unsigned bit = __builtin_ctz(points);
    points &= points - 1;
    result |= U(1) << map[bit];
  }
  return result;
}

int main(int argc, char** argv) {
  std::ifstream input(argv[1]);
  unsigned families;
  input >> families;
  for (unsigned fi = 0; fi < families; ++fi) {
    unsigned rank, triple, doubles, expected_count;
    std::string name;
    input >> name >> rank >> triple >> doubles;
    std::array<unsigned,32> heavy{};
    U occupied_heavy = 0;
    for (unsigned i = 0; i < doubles; ++i) {
      unsigned p; input >> p; heavy[p] = 2; occupied_heavy |= U(1) << p;
    }
    if (triple) { heavy[triple] = 3; occupied_heavy |= U(1) << triple; }
    input >> expected_count;
    std::vector<U> expected(expected_count);
    for (U& word : expected) input >> word;
    U required = 0, unavailable = occupied_heavy;
    for (unsigned j = rank; j < 5; ++j) required |= U(1) << (1 << j);
    for (unsigned a = 1; a < 32; ++a) if (heavy[a])
      for (unsigned b = a + 1; b < 32; ++b) if (heavy[b]) unavailable |= U(1) << (a ^ b);
    if (required & unavailable) throw std::runtime_error("Invalid normalization.");
    unsigned singleton_count = 13 - 2 * doubles - (triple ? 3 : 0);
    std::vector<unsigned> choices;
    for (unsigned p = 1; p < 32; ++p)
      if (!((unavailable | required) >> p & 1)) choices.push_back(p);
    unsigned choose = singleton_count - __builtin_popcount(required);
    std::vector<std::array<unsigned,32>> maps;
    std::array<unsigned,5> perm{0,1,2,3,4};
    do {
      std::array<unsigned,32> map{};
      for (unsigned p = 0; p < 32; ++p)
        for (unsigned j = 0; j < 5; ++j) if (p >> j & 1) map[p] |= 1 << perm[j];
      bool preserves = true;
      for (unsigned p = 0; p < 32; ++p) if (heavy[p] != heavy[map[p]]) preserves = false;
      if (preserves) maps.push_back(map);
    } while (std::next_permutation(perm.begin(), perm.end()));
    std::vector<unsigned> index(choose);
    for (unsigned j = 0; j < choose; ++j) index[j] = j;
    uint64_t tested = 0, survived = 0;
    std::vector<U> actual;
    while (true) {
      ++tested;
      U S = required;
      for (unsigned j : index) S |= U(1) << choices[j];
      bool valid = true;
      U all = S | occupied_heavy;
      if (triple) for (unsigned p = 1; p < 32; ++p)
        if (p != triple && (all >> p & 1) && (all >> (p ^ triple) & 1)) valid = false;
      std::vector<unsigned> columns;
      for (unsigned p = 1; p < 32; ++p) {
        for (unsigned k = 0; k < heavy[p]; ++k) columns.push_back(p);
        if (S >> p & 1) columns.push_back(p);
      }
      if (columns.size() != 13) throw std::runtime_error("Incorrect mass.");
      unsigned weight_three = 0;
      if (valid) for (unsigned a = 0; a < 13; ++a)
        for (unsigned b = a + 1; b < 13; ++b)
          for (unsigned c = b + 1; c < 13; ++c)
            weight_three += ((columns[a] ^ columns[b] ^ columns[c]) == 0);
      if (valid && weight_three <= 16) {
        ++survived;
        bool canonical = true;
        for (const auto& map : maps) if (image(S, map) < S) { canonical = false; break; }
        if (canonical) actual.push_back(S);
      }
      int pos = int(choose) - 1;
      while (pos >= 0 && index[pos] == choices.size() - choose + pos) --pos;
      if (pos < 0) break;
      ++index[pos];
      for (unsigned j = pos + 1; j < choose; ++j) index[j] = index[j - 1] + 1;
    }
    std::sort(actual.begin(), actual.end());
    if (actual != expected) throw std::runtime_error("Normalized family mismatch: " + name);
    std::cout << "FAMILY_CHECKED " << name << " tested " << tested << " survived " << survived
      << " normalized " << actual.size() << " permutations " << maps.size() << std::endl;
  }
  input >> std::ws;
  if (!input.eof()) throw std::runtime_error("Extra input.");
  std::cout << "ALL_FAMILIES_EXACTLY_REGENERATED " << families << std::endl;
}
