#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>

using Bits=std::uint64_t;

int main(int argc,char **argv) {
  if(argc!=3) return 2;
  std::ifstream input(argv[1]);
  std::ofstream output(argv[2]);
  if(!input || !output) return 3;
  unsigned type;
  while(input>>type) {
    std::array<unsigned,7> generator{};
    for(auto &g:generator) if(!(input>>g)) return 4;
    std::array<unsigned,128> weight{};
    std::vector<unsigned> four_words;
    for(unsigned r=0;r<128;++r) {
      unsigned word=0;
      for(unsigned j=0;j<7;++j) if((r>>j)&1) word^=generator[j];
      weight[r]=__builtin_popcount(word);
      if(weight[r]==4) four_words.push_back(r);
    }
    if(four_words.size()>=64) return 5;
    const Bits mask=(Bits(1)<<four_words.size())-1;
    std::array<Bits,128> evaluation{};
    std::array<std::array<unsigned char,128>,128> parity{};
    for(unsigned f=0;f<128;++f) {
      for(unsigned r=0;r<128;++r) parity[f][r]=__builtin_parity(f&r);
      for(unsigned j=0;j<four_words.size();++j)
        if(parity[f][four_words[j]]) evaluation[f]|=Bits(1)<<j;
    }
    std::array<std::uint64_t,5> counts{};
    for(unsigned a=1;a<=123;++a) for(unsigned b=a+1;b<=124;++b)
      for(unsigned c=b+1;c<=125;++c) for(unsigned d=c+1;d<=126;++d) {
        ++counts[0];
        // Independent count-state recurrence: state[k] records all
        // residual words with exactly k current one evaluations.
        std::array<Bits,6> state{};
        state[0]=mask;
        for(unsigned f:std::array<unsigned,4>{a,b,c,d}) {
          std::array<Bits,6> next{};
          next[0]=state[0]&~evaluation[f];
          for(unsigned k=1;k<6;++k)
            next[k]=(state[k]&~evaluation[f])|(state[k-1]&evaluation[f]);
          state=next;
        }
        if(state[0]) continue;
        ++counts[1];
        for(unsigned e=d+1;e<=127;++e) {
          if((state[1]&~evaluation[e]) || (state[4]&evaluation[e])) continue;
          ++counts[2];
          if((a^b^c^d^e)==0) continue;
          std::array<bool,256> low{};
          std::vector<unsigned> lows;
          // Use the full pair of lift weights for every residual input,
          // rather than the authored special-case low-word formula.
          for(unsigned r=0;r<128;++r) {
            unsigned h=parity[a][r]+parity[b][r]+parity[c][r]+parity[d][r]+parity[e][r];
            if(weight[r]+h==6) {low[r]=true;lows.push_back(r);}
            if(weight[r]+6-h==6) {low[r|128]=true;lows.push_back(r|128);}
          }
          if(lows.size()>24) continue;
          ++counts[3];
          bool triangle=false;
          for(unsigned i=0;i<lows.size()&&!triangle;++i)
            for(unsigned j=i+1;j<lows.size();++j)
              if(low[lows[i]^lows[j]]) {triangle=true;break;}
          if(triangle) continue;
          ++counts[4];
          output<<type<<' '<<a<<' '<<b<<' '<<c<<' '<<d<<' '<<e<<' '<<lows.size()<<'\n';
        }
      }
    std::cout<<type;
    for(auto n:counts) std::cout<<' '<<n;
    std::cout<<'\n';
  }
}
