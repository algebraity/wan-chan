// Complete dependent provided-product cover, including full hidden C freedom.
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
#include <unordered_set>
void need(bool x){if(!x)throw std::runtime_error("dependent G6 exploratory condition");}
int dot(int a,int b){return __builtin_parity(unsigned(a&b));}
struct Mask{uint64_t a=~uint64_t(0),b=~uint64_t(0);void both(const Mask&m){a&=m.a;b&=m.b;}bool empty()const{return !(a|b);}};
int lc(int code){return (code&63)|((code>>6)<<7);}
uint64_t tensor(int s,int b,int c){uint64_t v=0;for(int i=0;i<4;i++)if(s>>i&1)for(int j=0;j<2;j++)if(b>>j&1)v^=uint64_t(c)<<(16*i+8*j);return v;}
bool contains(std::array<uint64_t,64>&p,uint64_t v){while(v){int k=63-__builtin_clzll(v);if(!p[k])return false;v^=p[k];}return true;}
void add(std::array<uint64_t,64>&p,uint64_t v){while(v){int k=63-__builtin_clzll(v);if(p[k])v^=p[k];else{p[k]=v;return;}}}
int main(){
 int controls;std::cin>>controls;need(controls==360);
 int epoint[3][3],image[3][3][256];
 for(int e=0;e<3;e++){for(int j=0;j<3;j++)std::cin>>epoint[e][j];for(int j=0;j<3;j++)for(int c=0;c<256;c++)std::cin>>image[e][j][c];}
 static bool cgood[3][8][16][256];static Mask lm[3][8][16][128];
 for(int e=0;e<3;e++)for(int tight=0;tight<8;tight++)for(int b=1;b<16;b++){
  for(int c=0;c<256;c++){
   bool ok=true;
   for(int j=0;j<3;j++)if((tight>>j&1)&&dot(b,epoint[e][j])&&(!image[e][j][c]||!c))ok=false;
   cgood[e][tight][b][c]=ok;
  }
  for(int c0=0;c0<128;c0++){
   Mask mask;mask.a=mask.b=0;
   for(int l=0;l<128;l++)if(cgood[e][tight][b][lc(c0)^lc(l)]){if(l<64)mask.a|=uint64_t(1)<<l;else mask.b|=uint64_t(1)<<(l-64);}
   lm[e][tight][b][c0]=mask;
  }
 }
 uint64_t allProfiles=0,rank6Profiles=0,variants=0,weightPass=0,aPass=0,cPass=0,lambdaCount=0,survivors=0;
 for(int context=0;context<controls;context++){
  int id,n,ni;std::cin>>id>>n>>ni;need(n>=8&&n<=13);int S[4];for(auto&x:S)std::cin>>x;
  uint64_t target[3];for(auto&v:target)std::cin>>v;
  std::vector<int>code(n+1),A(n+1),B(n+1),ev(n+1);for(int j=1;j<=n;j++)std::cin>>code[j]>>A[j]>>B[j]>>ev[j];
  int C[64];for(auto&v:C)std::cin>>v;
  for(int z=0;z<64;z++){int c=0;for(int j=0;j<6;j++)if(z>>j&1)c^=C[1<<j];need(c==C[z]&&!(c&64));}
  // Variant indices1..n are actual nonzero rank-one points. n+b is a
  // zero provided product with arbitrary NONZERO middle-W restriction b.
  uint16_t allowed[3][8][29]={};int Vb[29]={};
  for(int v=1;v<=n+15;v++){
   int a=(v<=n?A[v]:0),b=(v<=n?B[v]:v-n);Vb[v]=b;
   for(int e=0;e<3;e++)for(int tight=0;tight<8;tight++)for(int d=0;d<16;d++){
    int full=a;for(int k=0;k<4;k++)if(d>>k&1)full^=S[k];bool ok=true;
    for(int j=0;j<3;j++)if((tight>>j&1)&&dot(b,epoint[e][j])&&(!image[e][j][full]||!full))ok=false;
    if(ok)allowed[e][tight][v]|=uint16_t(1)<<d;
   }
  }
  std::array<int,7>choice{};uint64_t own=0,ownrank=0,ownlambda=0,ownsurvive=0;int examples=0;std::vector<uint64_t> masks;std::unordered_set<uint64_t> maskset;
  std::cout<<"{\"context\":"<<id<<",\"NI\":"<<ni<<",\"examples\":[";
  while(true){
   allProfiles++;own++;int piv[6]={},tags[6]={},rank=0,relation=0;
   for(int i=0;i<7;i++){
    int v=code[choice[i]],t=1<<i;
    while(v){int k=31-__builtin_clz(v);if(piv[k]){v^=piv[k];t^=tags[k];}else{piv[k]=v;tags[k]=t;rank++;break;}}
    if(!v)relation=t;
   }
   if(rank==6){
    need(relation);rank6Profiles++;ownrank++;
    int ell[7]={};for(int j=0;j<6;j++){int v=1<<j,t=0;while(v){int k=31-__builtin_clz(v);need(piv[k]);v^=piv[k];t^=tags[k];}for(int i=0;i<7;i++)if(t>>i&1)ell[i]|=1<<j;}
    int c0[7];for(int i=0;i<7;i++)c0[i]=C[ell[i]];
    int relvalue=0;for(int i=0;i<7;i++)if(relation>>i&1)relvalue^=code[choice[i]];need(!relvalue);
    for(int k=0;k<8;k++){int got=0,want=0;for(int i=0;i<7;i++)if(c0[i]>>k&1)got^=code[choice[i]];for(int j=0;j<6;j++)if(C[1<<j]>>k&1)want|=1<<j;need(got==want);}
    bool zero=choice[0]==0;need(!zero||choice[1]!=0);
    for(int zb=1;zb<=(zero?15:1);zb++){
     int var[7];for(int i=0;i<7;i++)var[i]=choice[i]?choice[i]:n+zb;variants++;
     uint32_t relation_lift=0;for(int i=0;i<7;i++)if(relation>>i&1)for(int k=0;k<8;k++)if(A[choice[i]]>>k&1)relation_lift^=uint32_t(Vb[var[i]])<<(4*k);need(!relation_lift);
     for(int e=0;e<3;e++){
      int w[3]={};for(int i=0;i<7;i++)for(int j=0;j<3;j++)w[j]+=dot(Vb[var[i]],epoint[e][j]);
      if(w[0]<4||w[1]<4||w[2]<4)continue;
      weightPass++;
      int tight=0;for(int j=0;j<3;j++)if(w[j]==4)tight|=1<<j;need(tight);
      uint16_t domains[7];bool ok=true;
      for(int i=0;i<7;i++){domains[i]=allowed[e][tight][var[i]];if(!domains[i]){ok=false;break;}}
      if(!ok)continue;
      aPass++;
      Mask possible;
      for(int i=0;i<7;i++){
       int b=Vb[var[i]];
       if(relation>>i&1){int code0=(c0[i]&63)|((c0[i]>>7)<<6);need(lc(code0)==c0[i]);possible.both(lm[e][tight][b][code0]);}
       else if(!cgood[e][tight][b][c0[i]]){ok=false;break;}
      }
      if(!ok||possible.empty())continue;
      cPass++;
      uint64_t baseline=target[e];int be[7];
      for(int i=0;i<7;i++){
       be[i]=dot(Vb[var[i]],epoint[e][0])|(dot(Vb[var[i]],epoint[e][1])<<1);
       baseline^=tensor(choice[i]?ev[choice[i]]:0,be[i],c0[i]);
      }
      for(int half=0;half<2;half++){
       uint64_t bits=half?possible.b:possible.a;
       while(bits){int k=__builtin_ctzll(bits);bits&=bits-1;int lambda=lc(k+64*half);lambdaCount++;ownlambda++;
        std::array<uint64_t,64>p{};uint64_t residual=baseline;
        for(int i=0;i<7;i++){
         int c=c0[i]^((relation>>i&1)?lambda:0),d=__builtin_ctz(unsigned(domains[i]));residual^=tensor(d,be[i],c);
         int ds=domains[i];while(ds){int q=__builtin_ctz(unsigned(ds));ds&=ds-1;add(p,tensor(q^d,be[i],c));}
        }
        if(!contains(p,residual)){
         uint64_t r=residual;for(int j=63;j>=0;j--)if((r>>j&1)&&p[j])r^=p[j];need(r);
         uint64_t f=uint64_t(1)<<(63-__builtin_clzll(r));for(int j=0;j<64;j++)if(p[j]&&__builtin_parityll(f&p[j]))f^=uint64_t(1)<<j;
         need(__builtin_parityll(f&residual));for(auto row:p)need(!__builtin_parityll(f&row));
         for(int i=0;i<7;i++){int c=c0[i]^((relation>>i&1)?lambda:0),d=__builtin_ctz(unsigned(domains[i]));int ds=domains[i];while(ds){int q=__builtin_ctz(unsigned(ds));ds&=ds-1;need(!__builtin_parityll(f&tensor(q^d,be[i],c)));}}
         if(maskset.insert(f).second)masks.push_back(f);
        }else{
         survivors++;ownsurvive++;
         if(examples<10000){if(examples++)std::cout<<",";std::cout<<"{\"provided_point_indices\":[";for(int i=0;i<7;i++){if(i)std::cout<<",";std::cout<<choice[i];}std::cout<<"],\"zero_middle_W\":"<<(zero?zb:0)<<",\"Cartan\":"<<e<<",\"lambda\":"<<lambda<<",\"relation_word\":"<<relation<<"}";}
        }
       }
      }
     }
    }
   }
   int j=6;while(j>=0&&choice[j]==n)j--;if(j<0)break;int next=choice[j]+1;for(int k=j;k<7;k++)choice[k]=next;
  }
  std::cout<<"],\"positive_middle_E_functionals\":[";for(size_t mi=0;mi<masks.size();mi++){if(mi)std::cout<<",";std::cout<<masks[mi];}std::cout<<"],\"all_seven_multisets\":"<<own<<",\"rank6_profiles\":"<<ownrank<<",\"tight_compatible_lambdas\":"<<ownlambda<<",\"exact_middle_E_linear_survivors\":"<<ownsurvive<<"}\n"<<std::flush;
 }
 std::cout<<"{\"complete_E6_domains\":"<<controls<<",\"all_seven_multisets\":"<<allProfiles<<",\"rank6_profiles\":"<<rank6Profiles<<",\"zero_middle_variants\":"<<variants<<",\"Cartan_point_floor_profiles\":"<<weightPass<<",\"full_first_tight_domain_profiles\":"<<aPass<<",\"full_C_tight_domain_profiles\":"<<cPass<<",\"tight_compatible_lambdas\":"<<lambdaCount<<",\"exact_middle_E_linear_survivors\":"<<survivors<<"}\n";
}
