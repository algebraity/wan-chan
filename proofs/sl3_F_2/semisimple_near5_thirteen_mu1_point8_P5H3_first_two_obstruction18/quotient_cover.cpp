// Complete occupied-quotient-three-space cover. Every non-cardinality
// rejection has a directly checked positive proper-span functional.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t;using V=std::vector<U>;
static bool insert(U v,std::array<U,20>&p,int&rk){while(v){int i=31-__builtin_clz(v);if(p[i])v^=p[i];else{p[i]=v;++rk;return true;}}return false;}
static U rem(U v,const std::array<U,20>&p){for(int i=19;i>=0;--i)if((v>>i)&1)v^=p[i];return v;}
static bool dot(U a,U b){return __builtin_parity(a&b);}
static void mix(uint64_t&h,U v){for(int i=0;i<4;++i){h^=(v>>(8*i))&255;h*=1099511628211ull;}}
int main(int argc,char**argv){
 int cases;std::cin>>cases;int limit=argc>1?std::atoi(argv[1]):cases;auto start=std::chrono::steady_clock::now();
 for(int z=0;z<cases&&z<limit;++z){
  U a,b;int nj,ni,ng;std::cin>>a>>b>>nj;assert(nj==7);V J(nj);for(auto&v:J)std::cin>>v;
  std::cin>>ni;V inside(ni);for(auto&v:inside)std::cin>>v;std::cin>>ng;V qs(ng);std::vector<V>groups(ng);std::vector<int>idx(1<<20,-1);
  for(int i=0;i<ng;++i){int n;std::cin>>qs[i]>>n;groups[i].resize(n);for(auto&v:groups[i])std::cin>>v;idx[qs[i]]=i;}
  assert(std::is_sorted(qs.begin(),qs.end()));uint64_t candidates=0,cardfails=0,rankfails=0,retained=0,positive_pairings=0;uint64_t wh=1469598103934665603ull;std::vector<V>all_extensions;
  for(int i=0;i<ng;++i)for(int j=i+1;j<ng;++j){
   U q=qs[i],r=qs[j],qr=q^r;int ij=idx[qr];if(ij>=0&&qr<r)continue;
   for(int k=j+1;k<ng;++k){
    U s=qs[k];if(s==qr)continue;U vals[7]={q,r,qr,s,q^s,r^s,qr^s};int ids[7]={i,j,ij,k,idx[q^s],idx[r^s],idx[qr^s]};
    bool canonical=true;for(int t=4;t<7;++t)if(ids[t]>=0&&vals[t]<s){canonical=false;break;}if(!canonical)continue;
    ++candidates;int count=ni;for(int t=0;t<7;++t)if(ids[t]>=0)count+=groups[ids[t]].size();if(count<10){++cardfails;continue;}
    std::array<U,20>p{};int rank=0;for(auto v:inside)insert(v,p,rank);for(int t=0;t<7;++t)if(ids[t]>=0)for(auto v:groups[ids[t]])insert(v,p,rank);assert(rank<=10);
    if(rank==10){
     ++retained;V points=inside;for(int t=0;t<7;++t)if(ids[t]>=0)points.insert(points.end(),groups[ids[t]].begin(),groups[ids[t]].end());all_extensions.push_back(points);continue;
    }
    ++rankfails;U target=0,residue=0;
    for(U v:J)if((residue=rem(v,p))){target=v;break;}
    if(!target)for(U v:V{groups[i][0],groups[j][0],groups[k][0]})if((residue=rem(v,p))){target=v;break;}
    assert(target&&residue);U f=residue&-residue;
    for(int t=0;t<20;++t)if(p[t]&&dot(p[t],f))f^=1u<<t;
    assert(f&&dot(f,target));for(auto v:inside){assert(!dot(f,v));++positive_pairings;}
    for(int t=0;t<7;++t)if(ids[t]>=0)for(auto v:groups[ids[t]]){assert(!dot(f,v));++positive_pairings;}
    for(U v:V{q,r,s,U(rank),f,target})mix(wh,v);
   }
  }
  assert(candidates==cardfails+rankfails+retained);std::cout<<"{\"S_basis\":["<<a<<","<<b<<"],\"quotient3_candidates\":"<<candidates<<",\"cardinality_failures\":"<<cardfails<<",\"positive_rank_functional_failures\":"<<rankfails<<",\"positive_functional_pairings\":"<<positive_pairings<<",\"positive_functional_stream_fnv64\":"<<wh<<",\"rank10_generated_extensions\":"<<retained<<",\"all_extension_R1_points\":[";
  for(size_t ei=0;ei<all_extensions.size();++ei){if(ei)std::cout<<",";std::cout<<"[";for(size_t pi=0;pi<all_extensions[ei].size();++pi){if(pi)std::cout<<",";std::cout<<all_extensions[ei][pi];}std::cout<<"]";}
  std::cout<<"],\"elapsed_seconds\":"<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"}\n"<<std::flush;
 }
}
