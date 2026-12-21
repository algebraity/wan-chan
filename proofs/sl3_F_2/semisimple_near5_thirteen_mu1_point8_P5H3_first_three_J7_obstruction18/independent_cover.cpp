// Separate descending-coset, low-pivot cover and full original first-map join.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>
using U=uint32_t;using V=std::vector<U>;
void need(bool v){if(!v)throw std::runtime_error("independent finite check");}
struct Basis{
 U p[20]={},tag[20]={};int n=0;
 bool add(U v,U t=0){while(v){int i=__builtin_ctz(v);if(p[i]){v^=p[i];t^=tag[i];}else{p[i]=v;tag[i]=t;n++;return true;}}return false;}
 U reduce(U v)const{for(int i=0;i<20;i++)if(v&(1u<<i))v^=p[i];return v;}
 U encode(U v)const{U t=0;while(v){int i=__builtin_ctz(v);need(p[i]);v^=p[i];t^=tag[i];}return t;}
};
int rank(const V&v){Basis b;for(auto x:v)b.add(x);return b.n;}
int main(){
 int count;std::cin>>count;need(count==1785);
 for(int ci=0;ci<count;ci++){
  U s0,s1;std::cin>>s0>>s1;V J(7);for(auto&v:J)std::cin>>v;
  int betas[7],be[7][16],known[7][2][7];for(int i=0;i<7;i++){std::cin>>betas[i];for(auto &v:be[i])std::cin>>v;for(auto &h:known[i])for(auto &v:h)std::cin>>v;}
  Basis jb;for(U v:J)jb.add(v);need(jb.n==7);std::map<U,V,std::greater<U>>gs;
  for(U a=31;a;a--)for(U b=15;b;b--){U p=0;for(int k=0;k<5;k++)if(a>>k&1)p^=b<<(4*k);gs[jb.reduce(p)].push_back(p);}
  V inside=gs[0];gs.erase(0);V qs;std::vector<V>groups;std::vector<int>idx(1<<20,-1);
  for(auto&e:gs){idx[e.first]=qs.size();qs.push_back(e.first);groups.push_back(e.second);}
  uint64_t candidates=0,cardfails=0,rankfails=0,livefails=0,onefails=0,jointfails=0,retained=0,ftests=0;std::vector<V>spaces;
  for(int i=0;i<int(qs.size());i++)for(int j=i+1;j<int(qs.size());j++){
   U q=qs[i],r=qs[j],qr=q^r;int ij=idx[qr];if(ij>=0&&qr>r)continue;
   for(int k=j+1;k<int(qs.size());k++){
    U s=qs[k];if(s==qr)continue;U other[3]={q^s,r^s,qr^s};bool maximal=true;for(auto v:other)if(idx[v]>=0&&v>s){maximal=false;break;}if(!maximal)continue;
    candidates++;int ids[7]={i,j,ij,k,idx[other[0]],idx[other[1]],idx[other[2]]};int n=inside.size();for(int z:ids)if(z>=0)n+=groups[z].size();if(n<10){cardfails++;continue;}
    Basis p;for(U v:inside)p.add(v);for(int z:ids)if(z>=0)for(U v:groups[z])p.add(v);need(p.n<=10);
    if(p.n<10){rankfails++;continue;}
    V pts=inside;for(int z:ids)if(z>=0)pts.insert(pts.end(),groups[z].begin(),groups[z].end());std::sort(pts.begin(),pts.end(),std::greater<U>());spaces.push_back(pts);
   }
  }
  struct Hit{int space,beta;U pa,pb;V points,awords;};std::vector<Hit>hits;
  for(int si=0;si<int(spaces.size());si++){
   const V&points=spaces[si];int n=points.size();need(n<=32);Basis p;for(int i=0;i<7;i++)need(p.add(J[i],1u<<i));for(U v:points){int index=p.n;p.add(v,1u<<index);}need(p.n==10);
   V codes;int b4[32],a5[32];for(int i=0;i<n;i++){U v=points[i];codes.push_back(p.encode(v));b4[i]=0;a5[i]=0;for(int j=0;j<5;j++)if(v>>(4*j)&15){if(!b4[i])b4[i]=v>>(4*j)&15;need(b4[i]==int(v>>(4*j)&15));a5[i]|=1<<j;}}
   std::map<U,bool>cache;
   auto full=[&](U mask){if(__builtin_popcount(mask)<10)return false;auto it=cache.find(mask);if(it!=cache.end())return it->second;Basis q;for(int i=0;i<n;i++)if(mask>>i&1)q.add(points[i]);bool yes=q.n==10;cache[mask]=yes;return yes;};
   for(int bi=0;bi<7;bi++){
    U live=0;for(int i=0;i<n;i++)if(be[bi][b4[i]])live|=1u<<i;if(!full(live)){livefails++;continue;}
    std::array<std::map<U,V>,2>maps;
    for(int h=0;h<2;h++){
     int base[32]={};for(int i=0;i<n;i++)for(int j=0;j<7;j++)if(codes[i]>>j&1)base[i]^=known[bi][h][j];
     for(int par=511;par>=0;par--){ftests++;int images[8]={};for(int j=1;j<8;j++){int k=__builtin_ctz((unsigned)j);images[j]=images[j^(1<<k)]^((par>>(3*k))&7);}U mask=0;
      for(int i=0;i<n;i++)if(live>>i&1){int f=base[i]^images[codes[i]>>7];if(!f||f==be[bi][b4[i]])mask|=1u<<i;}
      if(full(mask))maps[h][mask].push_back(par);
     }
    }
    if(maps[0].empty()||maps[1].empty()){onefails++;continue;}bool any=false;
    for(auto &a:maps[0])for(auto &b:maps[1]){U common=a.first&b.first;if(!full(common))continue;any=true;
     for(U pa:a.second)for(U pb:b.second){Hit hit{si,betas[bi],pa,pb,{},{}};
      for(int i=0;i<n;i++)if(common>>i&1){U word=U(a5[i])<<1;for(int h=0;h<2;h++){U par=h?pb:pa;int f=0;for(int j=0;j<7;j++)if(codes[i]>>j&1)f^=known[bi][h][j];for(int j=0;j<3;j++)if(codes[i]>>(7+j)&1)f^=par>>(3*j)&7;need(!f||f==be[bi][b4[i]]);if(f)word|=1u<<(6+h);}hit.points.push_back(points[i]);hit.awords.push_back(word);}
      hits.push_back(hit);
     }
    }
    if(any)retained++;else jointfails++;
   }
  }
  need(candidates==cardfails+rankfails+spaces.size());need(livefails+onefails+jointfails+retained==7*spaces.size());
  std::cout<<"{\"S\":["<<s0<<","<<s1<<"],\"candidates\":"<<candidates<<",\"cardinality_failures\":"<<cardfails<<",\"rank_failures\":"<<rankfails<<",\"spaces\":[";
  for(int i=0;i<int(spaces.size());i++){if(i)std::cout<<",";std::cout<<"[";for(int j=0;j<int(spaces[i].size());j++){if(j)std::cout<<",";std::cout<<spaces[i][j];}std::cout<<"]";}
  std::cout<<"],\"middle_live_failures\":"<<livefails<<",\"individual_F_failures\":"<<onefails<<",\"joint_F_failures\":"<<jointfails<<",\"retained_cases\":"<<retained<<",\"F_tests\":"<<ftests<<",\"retained\":[";
  for(int i=0;i<int(hits.size());i++){if(i)std::cout<<",";auto &h=hits[i];std::cout<<"{\"space\":"<<h.space<<",\"beta\":"<<h.beta<<",\"parameters\":["<<h.pa<<","<<h.pb<<"],\"points\":[";for(int j=0;j<int(h.points.size());j++){if(j)std::cout<<",";std::cout<<h.points[j];}std::cout<<"],\"full_A_evaluation_words\":[";for(int j=0;j<int(h.awords.size());j++){if(j)std::cout<<",";std::cout<<h.awords[j];}std::cout<<"]}";}
  std::cout<<"]}\n"<<std::flush;
 }
}

