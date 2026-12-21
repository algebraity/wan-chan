// Complete basis-free two-original-first-lift cover, with direct positive
// proper-span certificates for all non-cardinality rejected point masks.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <unordered_map>
#include <vector>
using U=uint32_t;using V=std::vector<U>;
struct Elim{std::array<U,20>p{},m{};int rk=0;bool add(U v,U c=0){while(v){int i=31-__builtin_clz(v);if(p[i]){v^=p[i];c^=m[i];}else{p[i]=v;m[i]=c;++rk;return true;}}return false;}U solve(U v)const{U c=0;while(v){int i=31-__builtin_clz(v);assert(p[i]);v^=p[i];c^=m[i];}return c;}U rem(U v)const{for(int i=19;i>=0;--i)if(v>>i&1)v^=p[i];return v;}};
static bool dot(U a,U b){return __builtin_parity(a&b);}
static void mix(uint64_t&h,U v){for(int i=0;i<4;++i){h^=(v>>(8*i))&255;h*=1099511628211ull;}}
int main(int argc,char**argv){
 int cases;std::cin>>cases;std::array<int,7>betas{};for(auto&b:betas)std::cin>>b;std::array<std::array<int,16>,7>be{};for(auto&r:be)for(auto&v:r)std::cin>>v;
 int limit=argc>1?std::atoi(argv[1]):cases;auto start=std::chrono::steady_clock::now();
 for(int ci=0;ci<cases&&ci<limit;++ci){
  int s0,s1;std::cin>>s0>>s1;V J(7);for(auto&v:J)std::cin>>v;std::array<std::array<std::array<int,7>,2>,7>known{};for(auto&b:known)for(auto&h:b)for(auto&v:h)std::cin>>v;
  int ne;std::cin>>ne;uint64_t live_fail=0,individual_fail=0,joint_fail=0,retained=0,pair_checks=0,Ftests=0,positive=0,pairings=0,hash=1469598103934665603ull;std::vector<std::array<U,6>>survivors;
  for(int ei=0;ei<ne;++ei){
   int n;std::cin>>n;assert(n<=32);V pts(n);for(auto&v:pts)std::cin>>v;
   Elim e;V eb=J;for(int i=0;i<7;++i)e.add(J[i],1u<<i);for(auto v:pts)if(e.add(v,1u<<e.rk))eb.push_back(v);assert(e.rk==10&&eb.size()==10);
   V codes;std::vector<int>b4;for(auto v:pts){codes.push_back(e.solve(v));int b=0;for(int i=0;i<5;++i)if((v>>(4*i))&15){b=(v>>(4*i))&15;break;}assert(b);for(int i=0;i<5;++i)assert(((v>>(4*i))&15)==0||((v>>(4*i))&15)==b);b4.push_back(b);}
   std::unordered_map<U,bool>cache;
   auto fullrank=[&](U mask){
    if(__builtin_popcount(mask)<10)return false;auto it=cache.find(mask);if(it!=cache.end())return it->second;
    Elim q;for(int i=0;i<n;++i)if(mask>>i&1)q.add(pts[i]);bool yes=q.rk==10;cache.emplace(mask,yes);if(yes)return true;
    U target=0,residue=0;for(U v:eb)if((residue=q.rem(v))){target=v;break;}assert(target&&residue);U f=residue&-residue;for(int i=0;i<20;++i)if(q.p[i]&&dot(q.p[i],f))f^=1u<<i;
    assert(f&&dot(f,target));for(int i=0;i<n;++i)if(mask>>i&1){assert(!dot(f,pts[i]));++pairings;}++positive;for(U v:V{U(ei),mask,U(q.rk),f,target})mix(hash,v);return false;
   };
   for(int bi=0;bi<7;++bi){
    U live=0;for(int i=0;i<n;++i)if(be[bi][b4[i]])live|=1u<<i;if(!fullrank(live)){++live_fail;continue;}
    std::array<std::map<U,std::vector<int>>,2>masks;
    for(int h=0;h<2;++h){
     std::vector<int>kp(n);for(int i=0;i<n;++i){int v=0;for(int j=0;j<7;++j)if(codes[i]>>j&1)v^=known[bi][h][j];kp[i]=v;}
     for(int par=0;par<512;++par){
      ++Ftests;int images[3]={par&7,(par>>3)&7,(par>>6)&7},fv[8]={};for(int q=1;q<8;++q){int lo=q&-q;fv[q]=fv[q^lo]^images[__builtin_ctz((unsigned)lo)];}
      U mask=0;for(int i=0;i<n;++i)if(live>>i&1){int v=kp[i]^fv[codes[i]>>7];if(v==0||v==be[bi][b4[i]])mask|=1u<<i;}
      if(fullrank(mask))masks[h][mask].push_back(par);
     }
    }
    if(masks[0].empty()||masks[1].empty()){++individual_fail;continue;}bool yes=false;
    for(const auto&a:masks[0])for(const auto&b:masks[1]){++pair_checks;if(!fullrank(a.first&b.first))continue;yes=true;for(auto pa:a.second)for(auto pb:b.second)survivors.push_back({U(ei),U(bi),a.first,b.first,U(pa),U(pb)});}
    if(yes)++retained;else++joint_fail;
   }
  }
  assert(live_fail+individual_fail+joint_fail+retained==uint64_t(ne)*7);
  std::cout<<"{\"S_basis\":["<<s0<<","<<s1<<"],\"P10_spaces\":"<<ne<<",\"P10_beta_cases\":"<<uint64_t(ne)*7<<",\"original_middle_E_live_rank_failures\":"<<live_fail<<",\"individual_first_shift_failures\":"<<individual_fail<<",\"joint_first_shift_failures\":"<<joint_fail<<",\"retained_P10_beta_cases\":"<<retained<<",\"all_F_parameter_tests\":"<<Ftests<<",\"mask_pair_checks\":"<<pair_checks<<",\"positive_mask_rank_functionals\":"<<positive<<",\"positive_mask_functional_pairings\":"<<pairings<<",\"positive_mask_functional_stream_fnv64\":"<<hash<<",\"all_retained_original_F_map_pairs\":[";
  for(size_t i=0;i<survivors.size();++i){if(i)std::cout<<",";auto r=survivors[i];std::cout<<"["<<r[0]<<","<<r[1]<<","<<r[2]<<","<<r[3]<<","<<r[4]<<","<<r[5]<<"]";}
  std::cout<<"],\"elapsed_seconds\":"<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"}\n"<<std::flush;
 }
}
