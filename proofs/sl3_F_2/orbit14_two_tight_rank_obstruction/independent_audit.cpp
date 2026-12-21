#include <array>
#include <cstdint>
#include <iostream>
#include <vector>

// Independent rank implementation: explicit row swaps and elimination,
// scanning columns from low to high (the authored checker uses a pivot basis).
static unsigned rank(std::uint64_t packed) {
  std::array<unsigned,8> rows{};
  for (unsigned i=0;i<8;++i) rows[i]=(packed>>(8*i))&255;
  unsigned pivot=0;
  for (unsigned col=0;col<8 && pivot<8;++col) {
    unsigned found=pivot;
    while (found<8 && !(rows[found]&(1u<<col))) ++found;
    if (found==8) continue;
    std::swap(rows[pivot],rows[found]);
    for (unsigned other=0;other<8;++other)
      if (other!=pivot && (rows[other]&(1u<<col))) rows[other]^=rows[pivot];
    ++pivot;
  }
  return pivot;
}

int main() {
  unsigned cases;
  if (!(std::cin>>cases) || cases!=2) return 2;
  std::cout<<"[";
  for (unsigned ci=0;ci<cases;++ci) {
    unsigned id,count;
    std::uint64_t target;
    if (!(std::cin>>id>>count>>target) || count!=32) return 3;
    std::array<std::uint64_t,9> histogram{};
    std::array<std::uint64_t,3> example{};
    unsigned minimum=9;
    for (unsigned n=0;n<count;++n) {
      std::uint64_t shared;
      unsigned nl,nr;
      if (!(std::cin>>shared>>nl>>nr) || nl!=560 || nr!=560) return 4;
      std::vector<std::uint64_t> left(nl),right(nr);
      for (auto &x:left) if (!(std::cin>>x)) return 5;
      for (auto &x:right) if (!(std::cin>>x)) return 6;
      for (auto l:left) for (auto r:right) {
        unsigned d=rank(target^l^r);
        ++histogram[d];
        if (d<minimum) {minimum=d;example={shared,l,r};}
      }
    }
    if (ci) std::cout<<",";
    std::cout<<"{\"case\":"<<id<<",\"minimum_residual_rank\":"<<minimum
             <<",\"rank_histogram\":[";
    for (unsigned d=0;d<9;++d) {
      if(d) std::cout<<",";
      std::cout<<histogram[d];
    }
    std::cout<<"],\"minimum_example_packed\":["<<example[0]<<","<<example[1]
             <<","<<example[2]<<"]}";
  }
  std::string trailing;
  if (std::cin>>trailing) return 7;
  std::cout<<"]\n";
}
