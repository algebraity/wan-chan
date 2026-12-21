// Complete ordinary eight-basis cover with actual checked positive functionals.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using Vec=std::array<uint64_t,4>;
void need(bool x){if(!x)throw std::runtime_error("original H5 basis cover");}
bool nz(const Vec&a){return a[0]||a[1]||a[2]||a[3];}
void xorr(Vec&a,const Vec&b){for(int i=0;i<4;i++)a[i]^=b[i];}
int top(const Vec&a){for(int i=3;i>=0;i--)if(a[i])return 64*i+63-__builtin_clzll(a[i]);return -1;}
bool bit(const Vec&a,int k){return a[k/64]>>(k%64)&1;}
int dot(const Vec&a,const Vec&b){int v=0;for(int i=0;i<4;i++)v^=__builtin_parityll(a[i]&b[i]);return v;}
struct Basis{
 std::array<Vec,256>p{};int n=0;
 void add(Vec v){while(nz(v)){int k=top(v);if(nz(p[k]))xorr(v,p[k]);else{p[k]=v;n++;return;}}}
 Vec reduce(Vec v)const{for(int k=255;k>=0;k--)if(bit(v,k)&&nz(p[k]))xorr(v,p[k]);return v;}
 Vec witness(const Vec&target)const{Vec z=reduce(target);need(nz(z));Vec f{};int k=top(z);f[k/64]|=uint64_t(1)<<(k%64);for(int j=0;j<256;j++)if(nz(p[j])&&dot(f,p[j]))f[j/64]^=uint64_t(1)<<(j%64);need(dot(f,target));for(const auto&v:p)need(!dot(f,v));return f;}
};
Vec ac(int a,int c,int j){Vec v{};for(int i=0;i<8;i++)if(a>>i&1){int k=32*i+8*j;v[k/64]|=uint64_t(c)<<(k%64);}return v;}
void mix(uint64_t&x,uint64_t v){x^=v;x*=1099511628211ULL;}
int main(){
 int controls;std::cin>>controls;need(controls==438);uint64_t total=0,dep=0,pos=0;int allfs=0;
 for(int z=0;z<controls;z++){
  int id,n,bn;std::cin>>id>>n>>bn;need(n>=8&&n<=23&&bn>=176&&bn<=240);Vec target;for(auto&v:target)std::cin>>v;Basis base;std::vector<Vec>rawbase(bn);
  for(auto&v:rawbase){for(auto&x:v)std::cin>>x;base.add(v);}std::vector<int>codes(n),As(n);for(int i=0;i<n;i++)std::cin>>codes[i]>>As[i];std::array<int,256>C;for(auto&c:C)std::cin>>c;
  std::vector<std::array<Vec,4>>pairs(n*256);for(int i=0;i<n;i++)for(int ell=0;ell<256;ell++)for(int j=0;j<4;j++)pairs[i*256+ell][j]=ac(As[i],C[ell],j);
  std::vector<Vec>fs;std::vector<std::vector<uint8_t>>good;uint64_t ownall=0,owndep=0,ownpos=0,stream=1469598103934665603ULL;
  std::array<int,8>choice={0,1,2,3,4,5,6,7};
  while(true){
   ownall++;int piv[8]={},tags[8]={};bool independent=true;
   for(int i=0;i<8;i++){int v=codes[choice[i]],t=1<<i;while(v){int k=31-__builtin_clz(v);if(piv[k]){v^=piv[k];t^=tags[k];}else{piv[k]=v;tags[k]=t;break;}}if(!v){independent=false;break;}}
   if(!independent){owndep++;}
   else{
    std::array<int,8>ells{};for(int j=0;j<8;j++){int v=1<<j,t=0;while(v){int k=31-__builtin_clz(v);need(piv[k]);v^=piv[k];t^=tags[k];}for(int i=0;i<8;i++)if(t>>i&1)ells[i]|=1<<j;}
    size_t hit=fs.size();for(size_t k=0;k<fs.size();k++){bool all=true;for(int i=0;i<8;i++)if(!good[k][choice[i]*256+ells[i]]){all=false;break;}if(all){hit=k;break;}}
    if(hit==fs.size()){
     Basis all=base;for(int i=0;i<8;i++)for(const auto&v:pairs[choice[i]*256+ells[i]])all.add(v);
     need(nz(all.reduce(target)));Vec f=all.witness(target);for(const auto&v:rawbase)need(!dot(f,v));need(dot(f,target));std::vector<uint8_t>ok(n*256,1);
     for(int i=0;i<n*256;i++)for(const auto&v:pairs[i])if(dot(f,v)){ok[i]=0;break;}
     for(int i=0;i<8;i++)need(ok[choice[i]*256+ells[i]]);fs.push_back(f);good.push_back(std::move(ok));
    }
    need(hit<fs.size()&&dot(fs[hit],target));for(int i=0;i<8;i++){need(good[hit][choice[i]*256+ells[i]]);mix(stream,choice[i]);mix(stream,ells[i]);}mix(stream,hit);ownpos++;
   }
   int j=7;while(j>=0&&choice[j]==n-8+j)j--;if(j<0)break;choice[j]++;for(int k=j+1;k<8;k++)choice[k]=choice[k-1]+1;
  }
  need(ownall==owndep+ownpos);total+=ownall;dep+=owndep;pos+=ownpos;allfs+=fs.size();
  std::cout<<"{\"provided_space_index\":"<<id<<",\"all_original_eight_subsets\":"<<ownall<<",\"dependent_subsets\":"<<owndep<<",\"positive_original_bases\":"<<ownpos<<",\"complete_basis_assignment_rolling_u64\":"<<stream<<",\"positive_full_N_cached_functionals_words64\":[";
  for(size_t i=0;i<fs.size();i++){if(i)std::cout<<",";std::cout<<"["<<fs[i][0]<<","<<fs[i][1]<<","<<fs[i][2]<<","<<fs[i][3]<<"]";}std::cout<<"]}\n"<<std::flush;
 }
 std::cout<<"{\"complete_controls\":"<<controls<<",\"all_original_eight_subsets\":"<<total<<",\"dependent_subsets\":"<<dep<<",\"positive_original_bases\":"<<pos<<",\"checked_cached_positive_functionals\":"<<allfs<<"}\n";
}
