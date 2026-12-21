// Separate low-pivot enumeration, changed physical coordinates and point order.
// Checks published positive functionals directly; independently solves every
// unseparated basis to certify the exact remaining full-N control set.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using Word=std::array<uint64_t,4>;
void check(bool x){if(!x)throw std::runtime_error("separate original H6 seven-basis audit");}
int pairing(const Word&a,const Word&b){int z=0;for(int j=0;j<4;j++)z^=__builtin_parityll(a[j]&b[j]);return z;}
bool nonzero(const Word&a){return a[0]||a[1]||a[2]||a[3];}
void addto(Word&a,const Word&b){for(int j=0;j<4;j++)a[j]^=b[j];}
int first(const Word&a){for(int j=0;j<4;j++)if(a[j])return 64*j+__builtin_ctzll(a[j]);return -1;}
struct Rows{
 std::array<Word,256>p{};int dimension=0;
 void add(Word v){while(nonzero(v)){int j=first(v);if(nonzero(p[j]))addto(v,p[j]);else{p[j]=v;dimension++;return;}}}
 bool contains(Word v)const{while(nonzero(v)){int j=first(v);if(!nonzero(p[j]))return false;addto(v,p[j]);}return true;}
};
Word pairColumn(int a,int c,int j){
 Word v{};for(int i=0;i<8;i++)if(a>>i&1)for(int k=0;k<8;k++)if(c>>k&1){int b=32*(7-i)+8*j+7-k;v[b/64]|=uint64_t(1)<<(b%64);}return v;
}
int main(){
 int cases;std::cin>>cases;check(cases==282);
 uint64_t all=0,dependent=0,positive=0,survivors=0,pairings=0;int maskCount=0;
 for(int ci=0;ci<cases;ci++){
  int id,n,bn,fn;std::cin>>id>>n>>bn>>fn;check(n>=7&&n<=23&&bn>=240&&bn<=272);
  Word target{};for(auto&x:target)std::cin>>x;
  std::vector<Word>fixed(bn),masks(fn);Rows base;
  for(auto&v:fixed){for(auto&x:v)std::cin>>x;base.add(v);}
  for(auto&v:masks)for(auto&x:v)std::cin>>x;
  for(const auto&f:masks){check(pairing(f,target));pairings++;for(const auto&v:fixed){check(!pairing(f,v));pairings++;}}
  std::vector<int>code(n),a(n),label(n);for(int j=0;j<n;j++)std::cin>>code[j]>>a[j]>>label[j];
  std::array<int,128>c{};for(auto&x:c)std::cin>>x;
  std::vector<std::array<Word,4>>columns(n*128);
  for(int j=0;j<n;j++)for(int e=0;e<128;e++)for(int b=0;b<4;b++)columns[128*j+e][b]=pairColumn(a[j],c[e],b);
  std::vector<std::vector<uint8_t>>allows(fn,std::vector<uint8_t>(n*128,1));
  for(int f=0;f<fn;f++)for(int j=0;j<n*128;j++)for(const auto&v:columns[j]){pairings++;if(pairing(masks[f],v))allows[f][j]=0;}
  std::array<int,7>chosen{0,1,2,3,4,5,6};std::vector<std::array<int,7>>controls;
  uint64_t own=0,dep=0,neg=0,remain=0;
  while(true){
   own++;int pivot[7]={},tag[7]={};bool independent=true;
   for(int i=0;i<7;i++){
    int v=code[chosen[i]],w=1<<i;check(v>0&&v<128);
    while(v){int k=__builtin_ctz(v);if(pivot[k]){v^=pivot[k];w^=tag[k];}else{pivot[k]=v;tag[k]=w;break;}}
    if(!v){independent=false;break;}
   }
   if(!independent)dep++;
   else{
    std::array<int,7>dual{};
    for(int j=0;j<7;j++){int v=1<<j,w=0;while(v){int k=__builtin_ctz(v);check(pivot[k]);v^=pivot[k];w^=tag[k];}for(int i=0;i<7;i++)if(w>>i&1)dual[i]|=1<<j;}
    for(int i=0;i<7;i++)for(int j=0;j<7;j++)check(__builtin_parity(code[chosen[j]]&dual[i])==(i==j));
    bool hit=false;
    for(int f=0;f<fn&&!hit;f++){bool good=true;for(int i=0;i<7;i++)if(!allows[f][128*chosen[i]+dual[i]]){good=false;break;}if(good)hit=true;}
    if(hit)neg++;
    else{
     Rows whole=base;for(int i=0;i<7;i++)for(const auto&v:columns[128*chosen[i]+dual[i]])whole.add(v);
     check(whole.contains(target)); // A cache miss must really be a control.
     std::array<int,7>key{};for(int i=0;i<7;i++)key[i]=label[chosen[i]];std::sort(key.begin(),key.end());controls.push_back(key);remain++;
    }
   }
   int j=6;while(j>=0&&chosen[j]==n-7+j)j--;if(j<0)break;chosen[j]++;for(int k=j+1;k<7;k++)chosen[k]=chosen[k-1]+1;
  }
  check(own==dep+neg+remain);all+=own;dependent+=dep;positive+=neg;survivors+=remain;maskCount+=fn;
  std::sort(controls.begin(),controls.end());
  std::cout<<"{\"context\":"<<id<<",\"all_seven_subsets\":"<<own<<",\"dependent\":"<<dep<<",\"positive_fullN_bases\":"<<neg<<",\"relaxation_survivors\":"<<remain<<",\"surviving_primary_point_index_sets\":[";
  for(size_t j=0;j<controls.size();j++){if(j)std::cout<<",";std::cout<<"[";for(int k=0;k<7;k++){if(k)std::cout<<",";std::cout<<controls[j][k];}std::cout<<"]";}std::cout<<"]}\n";
 }
 check(all==4840974&&dependent==3743694&&positive==1085490&&survivors==11790);
 std::cout<<"{\"complete_contexts\":"<<cases<<",\"all_seven_subsets\":"<<all<<",\"dependent\":"<<dependent<<",\"positive_fullN_bases\":"<<positive<<",\"relaxation_survivors\":"<<survivors<<",\"direct_positive_mask_pairings\":"<<pairings<<",\"published_positive_masks_checked\":"<<maskCount<<"}\n";
}
