#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using U=uint64_t;
int rank8(U w){
 std::array<unsigned,8> basis{};int r=0;
 for(int i=0;i<8;i++){
  unsigned x=(w>>(8*i))&255;
  while(x){int h=31-__builtin_clz(x);if(basis[h])x^=basis[h];else{basis[h]=x;r++;break;}}
 }
 return r;
}
template<class T>T read(std::ifstream&f){T x{};f.read(reinterpret_cast<char*>(&x),sizeof(x));return x;}
int main(int argc,char**argv){
 if(argc!=2)return 2;std::ifstream f(argv[1],std::ios::binary);if(!f)return 3;
 uint32_t cases=read<uint32_t>(f);std::cout<<"[";
 for(uint32_t ci=0;ci<cases;ci++){
  uint32_t id=read<uint32_t>(f),n=read<uint32_t>(f);U target=read<U>(f);
  std::array<U,9> hist{};int minimum=9;U firstL=0,firstR=0,firstS=0;
  for(uint32_t k=0;k<n;k++){
   U shared=read<U>(f);uint32_t nl=read<uint32_t>(f),nr=read<uint32_t>(f);
   std::vector<U> left(nl),right(nr);
   for(U &x:left)x=read<U>(f);for(U &x:right)x=read<U>(f);
   for(U l:left)for(U r:right){int d=rank8(target^l^r);hist[d]++;
    if(d<minimum){minimum=d;firstL=l;firstR=r;firstS=shared;}}
  }
  if(ci)std::cout<<",";
  std::cout<<"{\"case\":"<<id<<",\"minimum_residual_rank\":"<<minimum<<",\"shared_matrices\":"<<n<<",\"rank_histogram\":[";
  for(int i=0;i<9;i++){if(i)std::cout<<",";std::cout<<hist[i];}
  std::cout<<"],\"minimum_example\":{\"shared\":"<<firstS<<",\"left\":"<<firstL<<",\"right\":"<<firstR<<"}}";
 }
 std::cout<<"]\n";return f?0:4;
}
