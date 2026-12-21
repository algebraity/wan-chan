#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>

int main(int argc,char **argv) {
  if(argc!=3) return 2;
  std::ifstream input(argv[1]);std::ofstream output(argv[2]);
  if(!input||!output) return 3;
  unsigned type;
  while(input>>type) {
    std::array<unsigned,6> G{};
    for(auto &g:G) if(!(input>>g)) return 4;
    std::array<unsigned,64> weight{};
    for(unsigned r=0;r<64;++r) {
      unsigned w=0;
      for(unsigned j=0;j<6;++j) if((r>>j)&1) w^=G[j];
      weight[r]=__builtin_popcount(w);
    }
    std::uint64_t prefixes=0,parity_candidates=0,valid=0;
    unsigned minimum_words=128,minimum_triangles=1000;
    for(unsigned a=1;a<=59;++a) for(unsigned b=a+1;b<=60;++b)
      for(unsigned c=b+1;c<=61;++c) for(unsigned d=c+1;d<=62;++d) {
        ++prefixes;
        // Each residual basis word has weight3. Its two full lifts must
        // both have weight6, hence the XOR of the five forms is63.
        unsigned e=63^a^b^c^d;
        if(e<=d || e>63) continue;
        ++parity_candidates;
        std::array<bool,128> low{};
        std::vector<unsigned> lows;
        bool allowed=true;
        for(unsigned r=0;r<64;++r) {
          unsigned h=__builtin_parity(a&r)+__builtin_parity(b&r)+
                     __builtin_parity(c&r)+__builtin_parity(d&r)+__builtin_parity(e&r);
          unsigned first=weight[r]+h,second=weight[r]+6-h;
          if(r && (first<6 || second<6)) {allowed=false;break;}
          if(first==6) {low[r]=true;lows.push_back(r);}
          if(second==6) {low[r|64]=true;lows.push_back(r|64);}
        }
        if(!allowed) continue;
        ++valid;
        unsigned pairs=0;
        for(unsigned i=0;i<lows.size();++i) for(unsigned j=i+1;j<lows.size();++j)
          pairs+=low[lows[i]^lows[j]];
        if(pairs%3) return 5;
        unsigned triangles=pairs/3;
        if(lows.size()<minimum_words) minimum_words=lows.size();
        if(triangles<minimum_triangles) minimum_triangles=triangles;
        output<<type<<' '<<a<<' '<<b<<' '<<c<<' '<<d<<' '<<e<<' '
              <<lows.size()<<' '<<triangles<<'\n';
      }
    std::cout<<type<<' '<<prefixes<<' '<<parity_candidates<<' '<<valid<<' '
             <<minimum_words<<' '<<minimum_triangles<<'\n';
  }
}
