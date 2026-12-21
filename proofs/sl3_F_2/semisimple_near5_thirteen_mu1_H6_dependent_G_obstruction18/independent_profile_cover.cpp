// Separate low-pivot rank-six multiset/readout/affine-hull implementation.
// Zero products keep all 15 middle restrictions and one shared FULL lambda.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <stdexcept>
void require(bool v){if(!v)throw std::runtime_error("independent dependent-G cover");}
int parity(int a,int b){return __builtin_parity(unsigned(a&b));}
uint64_t column(int a,int b,int c){uint64_t x=0;for(int i=0;i<4;i++)if(a>>i&1)for(int j=0;j<2;j++)if(b>>j&1)x^=uint64_t(c)<<(16*i+8*j);return x;}
struct Space{
 std::array<uint64_t,64>rows{};
 void insert(uint64_t x){while(x){int k=__builtin_ctzll(x);if(rows[k])x^=rows[k];else{rows[k]=x;return;}}}
 uint64_t reduce(uint64_t x)const{while(x){int k=__builtin_ctzll(x);if(!rows[k])return x;x^=rows[k];}return 0;}
 uint64_t certificate(uint64_t target)const{
  uint64_t reduced=target;for(int j=0;j<64;j++)if((reduced>>j&1)&&rows[j])reduced^=rows[j];require(reduced);
  uint64_t f=uint64_t(1)<<__builtin_ctzll(reduced);
  for(int j=63;j>=0;j--)if(rows[j]&&__builtin_parityll(f&rows[j]))f^=uint64_t(1)<<j;
  require(__builtin_parityll(f&target));for(auto r:rows)require(!__builtin_parityll(f&r));return f;
 }
};
int main(){
 int cases;std::cin>>cases;require(cases==360);
 int evaluation[3][3],image[3][3][256];
 for(int e=0;e<3;e++){for(int j=0;j<3;j++)std::cin>>evaluation[e][j];for(int j=0;j<3;j++)for(int c=0;c<256;c++)std::cin>>image[e][j][c];}
 std::array<int,128>lambdas{};for(int l=0;l<128;l++)lambdas[l]=(l&63)|((l>>6)<<7);
 uint64_t all=0,ranks=0,variants=0,floors=0,firsts=0,thirds=0,trials=0,passed=0,positive=0,pairings=0;
 for(int z=0;z<cases;z++){
  int id,n;std::cin>>id>>n;require(n>=8&&n<=13);int S[4];for(auto&v:S)std::cin>>v;uint64_t target[3];for(auto&v:target)std::cin>>v;
  std::vector<int>code(n+1),A(n+1),B(n+1),eval(n+1);for(int i=1;i<=n;i++)std::cin>>code[i]>>A[i]>>B[i]>>eval[i];int C[64];for(auto&v:C)std::cin>>v;
  bool good[3][8][16][256]={};uint16_t allowed[3][8][29]={};
  for(int e=0;e<3;e++)for(int tight=0;tight<8;tight++)for(int b=1;b<16;b++)for(int c=0;c<256;c++){
   bool ok=true;for(int j=0;j<3;j++)if((tight>>j&1)&&parity(b,evaluation[e][j])&&(!c||!image[e][j][c]))ok=false;good[e][tight][b][c]=ok;
  }
  for(int e=0;e<3;e++)for(int tight=0;tight<8;tight++)for(int v=1;v<=n+15;v++)for(int d=0;d<16;d++){
   int a=v<=n?A[v]:0,b=v<=n?B[v]:v-n;for(int k=0;k<4;k++)if(d>>k&1)a^=S[k];if(good[e][tight][b][a])allowed[e][tight][v]|=uint16_t(1)<<d;
  }
  std::array<int,7>choice{};uint64_t count=0,rr=0,tt=0,pass=0,neg=0;
  std::cout<<"{\"context\":"<<id<<",\"controls\":[";bool comma=false;
  while(true){
   all++;count++;int pivot[6]={},tags[6]={},rank=0,relation=0;
   // Reverse slot insertion gives a different particular full-C solution.
   for(int i=6;i>=0;i--){int v=code[choice[i]],t=1<<i;while(v){int k=__builtin_ctz(unsigned(v));if(pivot[k]){v^=pivot[k];t^=tags[k];}else{pivot[k]=v;tags[k]=t;rank++;break;}}if(!v)relation=t;}
   if(rank==6){
    ranks++;rr++;require(relation);int dual[7]={};
    for(int j=0;j<6;j++){int v=1<<j,t=0;while(v){int k=__builtin_ctz(unsigned(v));require(pivot[k]);v^=pivot[k];t^=tags[k];}for(int i=0;i<7;i++)if(t>>i&1)dual[i]|=1<<j;}
    int c0[7];for(int i=0;i<7;i++)c0[i]=C[dual[i]];
    for(int k=0;k<8;k++){int reconstructed=0,wanted=0;for(int i=0;i<7;i++)if(c0[i]>>k&1)reconstructed^=code[choice[i]];for(int j=0;j<6;j++)if(C[1<<j]>>k&1)wanted^=1<<j;require(reconstructed==wanted);}
    bool zero=choice[0]==0;require(!zero||choice[1]);
    for(int zb=1;zb<=(zero?15:1);zb++){
     variants++;int middle[7],variant[7];uint32_t relationlift=0;
     for(int i=0;i<7;i++){variant[i]=choice[i]?choice[i]:n+zb;middle[i]=choice[i]?B[choice[i]]:zb;if(relation>>i&1)for(int k=0;k<8;k++)if(A[choice[i]]>>k&1)relationlift^=uint32_t(middle[i])<<(4*k);}require(!relationlift);
     for(int e=0;e<3;e++){
      int weight[3]={};for(int i=0;i<7;i++)for(int j=0;j<3;j++)weight[j]+=parity(middle[i],evaluation[e][j]);if(weight[0]<4||weight[1]<4||weight[2]<4)continue;floors++;
      int tight=0;for(int j=0;j<3;j++)if(weight[j]==4)tight|=1<<j;require(tight);int domain[7];bool exists=true;
      for(int i=0;i<7;i++){domain[i]=allowed[e][tight][variant[i]];if(!domain[i])exists=false;}if(!exists)continue;firsts++;
      std::vector<int>valid;
      for(int l:lambdas){bool ok=true;for(int i=0;i<7;i++)if(!good[e][tight][middle[i]][c0[i]^((relation>>i&1)?l:0)])ok=false;if(ok)valid.push_back(l);}if(valid.empty())continue;thirds++;
      for(int l:valid){
       trials++;tt++;int cc[7],be[7],offset[7];Space homogeneous;uint64_t residual=target[e];std::vector<uint64_t>generators;
       for(int i=0;i<7;i++){
        cc[i]=c0[i]^((relation>>i&1)?l:0);be[i]=parity(middle[i],evaluation[e][0])|(parity(middle[i],evaluation[e][1])<<1);offset[i]=31-__builtin_clz(unsigned(domain[i]));
        residual^=column(eval[choice[i]]^offset[i],be[i],cc[i]);
        for(int d=15;d>=0;d--)if(domain[i]>>d&1){auto v=column(d^offset[i],be[i],cc[i]);homogeneous.insert(v);generators.push_back(v);}
       }
       if(homogeneous.reduce(residual)){
        uint64_t f=homogeneous.certificate(residual);require(__builtin_parityll(f&residual));for(auto g:generators){require(!__builtin_parityll(f&g));pairings++;}positive++;neg++;
       }else{
        passed++;pass++;if(comma)std::cout<<",";comma=true;std::cout<<"{\"points\":[";for(int i=0;i<7;i++){if(i)std::cout<<",";std::cout<<choice[i];}std::cout<<"],\"middle\":[";for(int i=0;i<7;i++){if(i)std::cout<<",";std::cout<<middle[i];}std::cout<<"],\"full_C\":[";for(int i=0;i<7;i++){if(i)std::cout<<",";std::cout<<cc[i];}std::cout<<"],\"Cartan\":"<<e<<",\"relation\":"<<relation<<",\"lambda\":"<<l<<"}";
       }
      }
     }
    }
   }
   int j=6;while(j>=0&&choice[j]==n)j--;if(j<0)break;int value=choice[j]+1;for(int i=j;i<7;i++)choice[i]=value;
  }
  std::cout<<"],\"all_seven_multisets\":"<<count<<",\"rank6_profiles\":"<<rr<<",\"tight_compatible_lambdas\":"<<tt<<",\"survivors\":"<<pass<<",\"positive_equations\":"<<neg<<"}\n";
 }
 std::cout<<"{\"complete_E6_domains\":"<<cases<<",\"all_seven_multisets\":"<<all<<",\"rank6_profiles\":"<<ranks<<",\"zero_middle_variants\":"<<variants<<",\"Cartan_point_floor_profiles\":"<<floors<<",\"full_first_tight_domain_profiles\":"<<firsts<<",\"full_C_tight_domain_profiles\":"<<thirds<<",\"tight_compatible_lambdas\":"<<trials<<",\"exact_middle_E_linear_survivors\":"<<passed<<",\"independently_derived_positive_middle_E_equations\":"<<positive<<",\"direct_positive_homogeneous_pairings\":"<<pairings<<"}\n";
}
