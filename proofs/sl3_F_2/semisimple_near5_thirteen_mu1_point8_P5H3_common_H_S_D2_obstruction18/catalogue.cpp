#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using V=std::vector<uint32_t>;
using Basis=std::array<uint32_t,20>;
static void need(bool b){if(!b)throw std::runtime_error("finite certificate check failed");}
static bool insert(uint32_t v,Basis&p,int&rk){
 while(v){int i=31-__builtin_clz(v);if(p[i])v^=p[i];else{p[i]=v;++rk;return true;}}return false;
}
static uint32_t rem(uint32_t v,const Basis&p){for(int i=19;i>=0;--i)if((v>>i)&1)v^=p[i];return v;}
static bool dot(uint32_t a,uint32_t b){return __builtin_parity(a&b);}
struct Census{uint64_t candidates=0,cardinality=0,positive=0,generated=0;};
struct Witnesses{
 uint64_t fnv=14695981039346656037ULL,count=0;
 void word(uint32_t v){for(int j=0;j<4;++j){fnv^=(v>>(8*j))&255;fnv*=1099511628211ULL;}}
 void check(const V&points,const V&E,const Basis&p,int rank,int dim,uint32_t q,uint32_t r,uint32_t s){
  need(rank<dim);uint32_t target=0,missing=0;
  for(auto v:E)if((missing=rem(v,p))){target=v;break;}
  need(missing!=0);uint32_t f=missing&-missing;
  for(int i=0;i<20;++i)if(p[i]&&dot(p[i],f))f^=1U<<i;
  need(f&&dot(f,target));for(auto v:points)need(!dot(f,v));
  for(auto v:{uint32_t(dim),q,r,s,uint32_t(rank),f,target})word(v);++count;
 }
};
static void print_census(const Census&c){std::cout<<"{\"candidates\":"<<c.candidates<<",\"cardinality_failures\":"<<c.cardinality<<",\"positive_proper_span_failures\":"<<c.positive<<",\"generated_spaces\":"<<c.generated<<"}";}
int main(){
 int cases;need(bool(std::cin>>cases));need(cases==7);
 for(int z=0;z<cases;++z){
  uint32_t a,b;int nj,ni,ng;need(bool(std::cin>>a>>b>>nj));need(nj==6);
  V J(nj);for(auto&v:J)std::cin>>v;std::cin>>ni;V inside(ni);for(auto&v:inside)std::cin>>v;
  std::cin>>ng;V qs(ng);std::vector<V>groups(ng);std::vector<int>idx(1<<20,-1);
  for(int i=0;i<ng;++i){int n;std::cin>>qs[i]>>n;need(qs[i]&&qs[i]<(1U<<20));need(i==0||qs[i]>qs[i-1]);need(idx[qs[i]]<0);groups[i].resize(n);for(auto&v:groups[i])std::cin>>v;idx[qs[i]]=i;}
  need(bool(std::cin));Census c6,c7,c8,c9;Witnesses witnesses;std::vector<V>extensions;
  auto check=[&](const V&points,const V&E,int dim,Census&c,uint32_t q=0,uint32_t r=0,uint32_t s=0){
   ++c.candidates;if(points.size()<size_t(dim)){++c.cardinality;return;}
   Basis p{};int rank=0;for(auto v:points)insert(v,p,rank);need(rank<=dim);
   if(rank==dim){++c.generated;need(dim==9);extensions.push_back(points);}
   else{++c.positive;witnesses.check(points,E,p,rank,dim,q,r,s);}
  };
  check(inside,J,6,c6);
  for(int i=0;i<ng;++i){V points=inside,E=J;points.insert(points.end(),groups[i].begin(),groups[i].end());E.push_back(qs[i]);check(points,E,7,c7,qs[i]);}
  for(int i=0;i<ng;++i)for(int j=i+1;j<ng;++j){
   uint32_t q=qs[i],r=qs[j],qr=q^r;int ij=idx[qr];if(ij>=0&&qr<r)continue;
   V points=inside,E=J;points.insert(points.end(),groups[i].begin(),groups[i].end());points.insert(points.end(),groups[j].begin(),groups[j].end());if(ij>=0)points.insert(points.end(),groups[ij].begin(),groups[ij].end());E.push_back(q);E.push_back(r);check(points,E,8,c8,q,r);
   for(int k=j+1;k<ng;++k){
    uint32_t s=qs[k];if(s==qr)continue;
    uint32_t vals[7]={q,r,qr,s,q^s,r^s,qr^s};int ids[7]={i,j,ij,k,idx[q^s],idx[r^s],idx[qr^s]};
    bool canonical=true;for(int t=4;t<7;++t)if(ids[t]>=0&&vals[t]<s){canonical=false;break;}if(!canonical)continue;
    size_t count=inside.size();for(int t=0;t<7;++t)if(ids[t]>=0)count+=groups[ids[t]].size();
    if(count<9){++c9.candidates;++c9.cardinality;continue;}
    V pp=inside,ee=J;for(int t=0;t<7;++t)if(ids[t]>=0)pp.insert(pp.end(),groups[ids[t]].begin(),groups[ids[t]].end());ee.insert(ee.end(),{q,r,s});check(pp,ee,9,c9,q,r,s);
   }
  }
  need(c6.generated+c7.generated+c8.generated==0);for(auto c:{c6,c7,c8,c9})need(c.candidates==c.cardinality+c.positive+c.generated);
  need(extensions.size()==c9.generated);
  std::cout<<"{\"S_basis\":["<<a<<","<<b<<"],\"dimension6\":";print_census(c6);std::cout<<",\"dimension7\":";print_census(c7);std::cout<<",\"dimension8\":";print_census(c8);std::cout<<",\"dimension9\":";print_census(c9);
  std::cout<<",\"positive_functionals_directly_checked\":"<<witnesses.count<<",\"positive_stream_fnv1a64\":\""<<std::hex<<witnesses.fnv<<std::dec<<"\",\"all_extension_R1_points\":[";
  for(size_t i=0;i<extensions.size();++i){if(i)std::cout<<",";std::cout<<"[";for(size_t j=0;j<extensions[i].size();++j){if(j)std::cout<<",";std::cout<<extensions[i][j];}std::cout<<"]";}std::cout<<"]}\n"<<std::flush;
 }
}
