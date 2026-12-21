// Complete original G7 cover; every cached functional is checked on actual columns.
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using V=std::array<uint64_t,4>;
constexpr int D=7, READOUTS=128;
void need(bool x){if(!x)throw std::runtime_error("H6 original seven-basis exploration");}
bool nz(const V&a){return a[0]||a[1]||a[2]||a[3];}
void xr(V&a,const V&b){for(int i=0;i<4;i++)a[i]^=b[i];}
int top(const V&a){for(int i=3;i>=0;i--)if(a[i])return 64*i+63-__builtin_clzll(a[i]);return -1;}
bool bit(const V&a,int k){return a[k/64]>>(k%64)&1;}
int dot(const V&a,const V&b){int z=0;for(int i=0;i<4;i++)z^=__builtin_parityll(a[i]&b[i]);return z;}
struct Basis{
 std::array<V,256>p{};int rank=0;
 void add(V a){while(nz(a)){int k=top(a);if(nz(p[k]))xr(a,p[k]);else{p[k]=a;rank++;return;}}}
 V reduce(V a)const{for(int k=255;k>=0;k--)if(bit(a,k)&&nz(p[k]))xr(a,p[k]);return a;}
 V witness(const V&t)const{
  V r=reduce(t);need(nz(r));V f{};int k=top(r);f[k/64]|=uint64_t(1)<<(k%64);
  for(int j=0;j<256;j++)if(nz(p[j])&&dot(f,p[j]))f[j/64]^=uint64_t(1)<<(j%64);
  need(dot(f,t));for(const auto&a:p)need(!dot(f,a));return f;
 }
};
V ac(int a,int c,int j){V v{};need(a>=0&&a<256&&c>=0&&c<256);for(int i=0;i<8;i++)if(a>>i&1){int k=32*i+8*j;v[k/64]|=uint64_t(c)<<(k%64);}return v;}
int main(){
 int controls;std::cin>>controls;need(controls==282);
 uint64_t total=0,dependent=0,negative=0,survived=0;int negcontexts=0;
 for(int context=0;context<controls;context++){
  int id,n,bn;std::cin>>id>>n>>bn;need(n>=7&&n<=23&&bn>=240&&bn<=272);
  V target{};for(auto&v:target)std::cin>>v;Basis base;std::vector<V>raw(bn);
  for(auto&v:raw){for(auto&x:v)std::cin>>x;base.add(v);}
  std::vector<int>codes(n),As(n);for(int i=0;i<n;i++){std::cin>>codes[i]>>As[i];need(codes[i]>0&&codes[i]<READOUTS);}
  std::array<int,READOUTS>C{};for(auto&v:C)std::cin>>v;
  std::vector<std::array<V,4>>pairs(n*READOUTS);
  for(int i=0;i<n;i++)for(int e=0;e<READOUTS;e++)for(int j=0;j<4;j++)pairs[i*READOUTS+e][j]=ac(As[i],C[e],j);
  std::vector<V>fs;std::vector<std::vector<uint8_t>>good;
  std::array<int,D>choice={0,1,2,3,4,5,6};
  uint64_t all=0,dep=0,neg=0,survive=0,hits=0;std::vector<std::array<int,D>>examples;
  while(true){
   all++;int piv[D]={},tag[D]={};bool independent=true;
   for(int i=0;i<D;i++){
    int v=codes[choice[i]],t=1<<i;
    while(v){int k=31-__builtin_clz(v);if(piv[k]){v^=piv[k];t^=tag[k];}else{piv[k]=v;tag[k]=t;break;}}
    if(!v){independent=false;break;}
   }
   if(!independent)dep++;
   else{
    std::array<int,D>ells{};
    for(int j=0;j<D;j++){int v=1<<j,t=0;while(v){int k=31-__builtin_clz(v);need(piv[k]);v^=piv[k];t^=tag[k];}for(int i=0;i<D;i++)if(t>>i&1)ells[i]|=1<<j;}
    for(int i=0;i<D;i++)for(int j=0;j<D;j++)need(__builtin_parity(codes[choice[j]]&ells[i])==(i==j));
    bool hit=false;
    for(size_t k=0;k<fs.size()&&!hit;k++){bool ok=true;for(int i=0;i<D;i++)if(!good[k][choice[i]*READOUTS+ells[i]]){ok=false;break;}if(ok)hit=true;}
    if(hit){neg++;hits++;}
    else{
     Basis full=base;for(int i=0;i<D;i++)for(const auto&v:pairs[choice[i]*READOUTS+ells[i]])full.add(v);
     if(nz(full.reduce(target))){
      V f=full.witness(target);for(const auto&v:raw)need(!dot(f,v));
      std::vector<uint8_t>ok(n*READOUTS,1);
      for(int i=0;i<n*READOUTS;i++)for(const auto&v:pairs[i])if(dot(f,v)){ok[i]=0;break;}
      for(int i=0;i<D;i++)need(ok[choice[i]*READOUTS+ells[i]]);
      fs.push_back(f);good.push_back(std::move(ok));neg++;
     }else{survive++;if(examples.size()<10000)examples.push_back(choice);}
    }
   }
   int j=D-1;while(j>=0&&choice[j]==n-D+j)j--;if(j<0)break;
   choice[j]++;for(int k=j+1;k<D;k++)choice[k]=choice[k-1]+1;
  }
  need(all==dep+neg+survive);total+=all;dependent+=dep;negative+=neg;survived+=survive;if(!survive)negcontexts++;
  std::cout<<"{\"context\":"<<id<<",\"points\":"<<n<<",\"fixed_rank\":"<<base.rank<<",\"all_seven_subsets\":"<<all<<",\"dependent\":"<<dep<<",\"positive_fullN_bases\":"<<neg<<",\"relaxation_survivors\":"<<survive<<",\"cached_functionals\":"<<fs.size()<<",\"cache_hits\":"<<hits<<",\"all_surviving_original_bases\":[";
  for(size_t k=0;k<examples.size();k++){if(k)std::cout<<",";std::cout<<"[";for(int i=0;i<D;i++){if(i)std::cout<<",";std::cout<<examples[k][i];}std::cout<<"]";}
  std::cout<<"],\"positive_full_N_cached_functionals_words64\":[";
  for(size_t k=0;k<fs.size();k++){if(k)std::cout<<",";std::cout<<"["<<fs[k][0]<<","<<fs[k][1]<<","<<fs[k][2]<<","<<fs[k][3]<<"]";}
  std::cout<<"]}\n"<<std::flush;
 }
 need(total==4840974);
 std::cout<<"{\"complete_contexts\":"<<controls<<",\"all_seven_subsets\":"<<total<<",\"dependent\":"<<dependent<<",\"positive_fullN_bases\":"<<negative<<",\"relaxation_survivors\":"<<survived<<",\"fully_negative_contexts\":"<<negcontexts<<"}\n";
}
