#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
#include <chrono>
using U=uint64_t;
int main(int argc,char**argv){
 if(argc!=3)return 2;
 std::ifstream in(argv[1]);std::ofstream out(argv[2]);int type;std::array<unsigned,7> G;
 while(in>>type){
  for(auto &g:G)in>>g;
  std::array<unsigned,128> words{};std::vector<unsigned> weight4;
  for(unsigned r=0;r<128;r++){unsigned w=0;for(int j=0;j<7;j++)if(r>>j&1)w^=G[j];words[r]=w;if(std::popcount(w)==4)weight4.push_back(r);}
  if(weight4.size()>63)return 3;
  U mask=(U(1)<<weight4.size())-1;std::array<U,128> V{};
  for(unsigned f=0;f<128;f++)for(unsigned i=0;i<weight4.size();i++)if(std::popcount(f&weight4[i])%2)V[f]|=U(1)<<i;
  U prefixes=0,eligible=0,minimum6=0,projective_odd_short=0,trianglefree=0;
  auto start=std::chrono::steady_clock::now();
  for(unsigned a=1;a<124;a++)for(unsigned b=a+1;b<125;b++)for(unsigned c=b+1;c<126;c++)for(unsigned d=c+1;d<127;d++){
   prefixes++;
   U A=V[a],B=V[b],C=V[c],D=V[d];
   if((A|B|C|D)!=mask)continue;
   eligible++;
   U single=(A&~B&~C&~D)|(~A&B&~C&~D)|(~A&~B&C&~D)|(~A&~B&~C&D);
   U four=A&B&C&D;
   for(unsigned e=d+1;e<128;e++){
    if((V[e]&single)!=single || (V[e]&four))continue;
    minimum6++;
    if((a^b^c^d^e)==0)continue;
    std::array<bool,256> low{};std::vector<unsigned> lows{128};low[128]=true;
    std::array<unsigned,5> F{a,b,c,d,e};
    for(unsigned r=1;r<128;r++){
     unsigned h=0;for(unsigned j=0;j<5;j++)if(std::popcount(F[j]&r)%2)h|=1<<j;
     unsigned rw=std::popcount(words[r]),hw=std::popcount(h),u=0;
     if(rw==4 && hw==2)u=r;
     if(rw==4 && hw==4)u=r|128;
     if(rw==6 && hw==0)u=r;
     if(u){low[u]=true;lows.push_back(u);}
    }
    if(lows.size()>24)continue;
    projective_odd_short++;
    bool tri=false;
    for(unsigned i=0;i<lows.size()&&!tri;i++)for(unsigned j=i+1;j<lows.size();j++)if(low[lows[i]^lows[j]]){tri=true;break;}
    if(tri)continue;
    trianglefree++;
    out<<type<<' '<<a<<' '<<b<<' '<<c<<' '<<d<<' '<<e<<' '<<lows.size()<<'\n';
   }
  }
  double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
  std::cout<<"TYPE "<<type<<" PREFIXES "<<prefixes<<" COVERED "<<eligible<<" MIN6 "<<minimum6<<" ODD_SHORT "<<projective_odd_short<<" TRIANGLEFREE "<<trianglefree<<" SECONDS "<<seconds<<std::endl;
 }
}
