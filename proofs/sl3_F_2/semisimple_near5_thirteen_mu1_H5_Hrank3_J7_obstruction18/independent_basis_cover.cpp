// Independent low-pivot basis enumeration and literal positive-mask checking.
// Input coordinates and point order differ from the primary implementation.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using V=std::array<uint64_t,4>;
void require(bool x){if(!x)throw std::runtime_error("independent original H5 eight-basis audit");}
int dot(const V&a,const V&b){int z=0;for(int i=0;i<4;i++)z^=__builtin_parityll(a[i]&b[i]);return z;}
V pair_column(int a,int c,int j){
 V out{};
 for(int i=0;i<8;i++)if(a>>i&1)for(int k=0;k<8;k++)if(c>>k&1){int p=32*(7-i)+8*j+7-k;out[p/64]|=uint64_t(1)<<(p%64);}
 return out;
}
void mix(uint64_t&h,uint64_t value){for(int i=0;i<8;i++){h^=(value>>(8*i))&255;h*=1099511628211ULL;}}
int main(){
 int cases;std::cin>>cases;require(cases==438);
 uint64_t total=0,dependent=0,positive=0,pairings=0;int masks=0;
 for(int ci=0;ci<cases;ci++){
  int id,n,bn,fn;std::cin>>id>>n>>bn>>fn;require(n>=8&&n<=23&&fn>0);
  V target;for(auto&x:target)std::cin>>x;
  std::vector<V>base(bn),fs(fn);for(auto&v:base)for(auto&x:v)std::cin>>x;for(auto&v:fs)for(auto&x:v)std::cin>>x;
  for(const V&f:fs){require(dot(f,target));for(const V&v:base){require(!dot(f,v));pairings++;}}
  std::vector<int>codes(n),first(n),canonical(n),middle(n);
  for(int i=0;i<n;i++)std::cin>>codes[i]>>first[i]>>canonical[i]>>middle[i];
  std::array<int,256>third{};for(int&c:third)std::cin>>c;
  std::vector<std::array<V,4>>columns(n*256);
  for(int i=0;i<n;i++)for(int e=0;e<256;e++)for(int j=0;j<4;j++)columns[i*256+e][j]=pair_column(first[i],third[e],j);
  std::vector<std::vector<uint8_t>>allows(fn,std::vector<uint8_t>(n*256,1));
  for(int f=0;f<fn;f++)for(int p=0;p<n*256;p++)for(const V&v:columns[p]){pairings++;if(dot(fs[f],v))allows[f][p]=0;}
  uint64_t own=0,dep=0,ok=0,stream=1469598103934665603ULL;
  std::array<int,8>choice{0,1,2,3,4,5,6,7};
  do{
   own++;int piv[8]={},tags[8]={};bool independent=true;
   for(int i=0;i<8;i++){
    int v=codes[choice[i]],tag=1<<i;
    while(v){int k=__builtin_ctz(v);if(piv[k]){v^=piv[k];tag^=tags[k];}else{piv[k]=v;tags[k]=tag;break;}}
    if(!v){independent=false;break;}
   }
   if(!independent)dep++;
   else{
    std::array<int,8>dual{};
    for(int j=0;j<8;j++){
     int v=1<<j,tag=0;while(v){int k=__builtin_ctz(v);require(piv[k]);v^=piv[k];tag^=tags[k];}
     for(int i=0;i<8;i++)if(tag>>i&1)dual[i]|=1<<j;
    }
    bool found=false;
    for(int f=0;f<fn;f++){
     bool all=true;for(int i=0;i<8;i++)if(!allows[f][256*choice[i]+dual[i]]){all=false;break;}
     if(all){found=true;break;}
    }
    require(found);
    std::array<uint32_t,8>physical{};
    for(int i=0;i<8;i++)physical[i]=uint32_t(canonical[choice[i]])|(uint32_t(middle[choice[i]])<<8)|(uint32_t(third[dual[i]])<<16);
    std::sort(physical.begin(),physical.end());for(uint32_t p:physical)mix(stream,p);ok++;
   }
   int i=7;while(i>=0&&choice[i]==n-8+i)i--;if(i<0)break;choice[i]++;for(int j=i+1;j<8;j++)choice[j]=choice[j-1]+1;
  }while(true);
  require(own==dep+ok);total+=own;dependent+=dep;positive+=ok;masks+=fn;
  std::cout<<"{\"provided_space_index\":"<<id<<",\"all_original_eight_subsets\":"<<own<<",\"dependent_subsets\":"<<dep<<",\"positive_original_bases\":"<<ok<<",\"independent_sorted_physical_full_factor_stream_u64\":"<<stream<<"}\n";
 }
 require(total==8161329&&dependent==7486143&&positive==675186&&masks==1542);
 std::cout<<"{\"complete_controls\":"<<cases<<",\"all_original_eight_subsets\":"<<total<<",\"dependent_subsets\":"<<dependent<<",\"positive_original_bases\":"<<positive<<",\"published_cached_masks_checked\":"<<masks<<",\"direct_mask_generator_pairings\":"<<pairings<<"}\n";
}
