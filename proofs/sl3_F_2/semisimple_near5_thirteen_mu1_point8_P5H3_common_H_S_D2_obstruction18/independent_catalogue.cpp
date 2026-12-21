#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using V=std::vector<uint32_t>;
int rank(V vs) {uint32_t b[20]={};int n=0;for(auto v:vs)for(int j=0;j<20&&v;j++)if(v&(1u<<j)){if(b[j])v^=b[j];else{b[j]=v;n++;break;}}return n;}
uint32_t remainder(uint32_t v,const V& bs){uint32_t b[20]={};for(auto z:bs)for(int j=0;j<20&&z;j++)if(z&(1u<<j)){if(b[j])z^=b[j];else{b[j]=z;break;}}for(int j=0;j<20;j++)if((v&(1u<<j))&&b[j])v^=b[j];return v;}
int main(){
 int cases;std::cin>>cases;std::cout<<"[";
 for(int c=0;c<cases;c++){
  int id,n;std::cin>>id>>n;V js(n);for(auto &z:js)std::cin>>z;
  std::map<uint32_t,V> groups;
  for(uint32_t a=1;a<32;a++)for(uint32_t b=1;b<16;b++){uint32_t p=0;for(int i=0;i<5;i++)if(a&(1u<<i))p^=b<<(4*i);groups[remainder(p,js)].push_back(p);}
  V dirs;for(auto &e:groups)if(e.first)dirs.push_back(e.first);
  V zero=groups[0];int max0=rank(zero),max1=0,max2=0;uint64_t lines=0,planes=0,triples=0;std::vector<V> out;
  for(auto q:dirs){V pts=zero;pts.insert(pts.end(),groups[q].begin(),groups[q].end());max1=std::max(max1,rank(pts));lines++;}
  for(size_t i=0;i<dirs.size();i++)for(size_t j=i+1;j<dirs.size();j++){
   auto q=dirs[i],r=dirs[j],z=q^r;auto f=groups.find(z);if(f!=groups.end()&&z<r)continue;
   V pts=zero;for(auto v:{q,r,z}){auto g=groups.find(v);if(g!=groups.end())pts.insert(pts.end(),g->second.begin(),g->second.end());}max2=std::max(max2,rank(pts));planes++;
  }
  for(size_t i=0;i<dirs.size();i++)for(size_t j=i+1;j<dirs.size();j++)for(size_t k=j+1;k<dirs.size();k++){
   uint32_t q=dirs[i],r=dirs[j],s=dirs[k];if(s==(q^r))continue;
   V cosets={q,r,s,q^r,q^s,r^s,q^r^s};std::sort(cosets.begin(),cosets.end());
   V greedy;
   for(auto v:cosets)if(groups.find(v)!=groups.end()){
    bool dep=false;for(size_t mask=0;mask<(1u<<greedy.size());mask++){uint32_t w=0;for(size_t t=0;t<greedy.size();t++)if(mask&(1u<<t))w^=greedy[t];if(w==v){dep=true;break;}}
    if(!dep)greedy.push_back(v);
   }
   if(greedy!=V{q,r,s})continue;
   triples++;
   V pts=zero;for(auto v:cosets){auto f=groups.find(v);if(f!=groups.end())pts.insert(pts.end(),f->second.begin(),f->second.end());}
   if(pts.size()<9)continue;
   if(rank(pts)==9){std::sort(pts.begin(),pts.end());out.push_back(pts);}
  }
  if(max0>=6||max1>=7||max2>=8)return 2;
  if(c)std::cout<<",";
  std::cout<<"{\"id\":"<<id<<",\"occupied_directions\":"<<dirs.size()<<",\"lines\":"<<lines<<",\"planes\":"<<planes<<",\"three_spaces\":"<<triples<<",\"max_generated_ranks_6_7_8\":["<<max0<<","<<max1<<","<<max2<<"],\"P9_points\":[";
  for(size_t j=0;j<out.size();j++){if(j)std::cout<<",";std::cout<<"[";for(size_t k=0;k<out[j].size();k++){if(k)std::cout<<",";std::cout<<out[j][k];}std::cout<<"]";}std::cout<<"]}";
 }
 std::cout<<"]\n";
}

