#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
using Word=uint32_t;
void require(bool b,const char*why){if(!b)throw std::runtime_error(why);}
uint64_t readLE(std::istream&in,unsigned bytes){uint64_t value=0;for(unsigned b=0;b<bytes;b++){int c=in.get();require(c!=EOF,"Truncated heavy cover");value|=uint64_t(unsigned(c))<<(8*b);}return value;}
unsigned linear(const std::array<unsigned,5>&columns,unsigned p){unsigned result=0;for(unsigned i=0;i<5;i++)if(p>>i&1)result^=columns[i];return result;}
uint64_t binomial(unsigned n,unsigned k){uint64_t value=1;for(unsigned i=1;i<=k;i++)value=value*(n-k+i)/i;return value;}
int main(int argc,char**argv){
  require(argc==3,"Target-family input and heavy cover required");std::ifstream input(argv[1]),cover(argv[2],std::ios::binary);require(bool(input)&&bool(cover),"Unreadable files");
  unsigned familyCount;input>>familyCount;require(familyCount==14,"Bad target count");
  std::array<unsigned,14>triples{},doubles{};std::array<Word,14>targets{};
  for(unsigned i=0;i<14;i++){input>>triples[i]>>doubles[i];for(unsigned j=0;j<doubles[i];j++){unsigned p;input>>p;require(p>0&&p<32,"Bad literal target");targets[i]|=Word(1)<<p;}if(triples[i])targets[i]|=Word(1)<<triples[i];}
  input>>std::ws;require(input.eof(),"Trailing target input");
  std::string header;std::getline(cover,header);require(header=="TanukiHeavyShapeCover1"&&readLE(cover,1)==10,"Bad heavy header");
  uint64_t all=0,maps=0,violations=0;
  for(unsigned marked=0;marked<2;marked++)for(unsigned k=marked?1:0;k<=(marked?4:5);k++){
    uint64_t count=binomial(31,k)*(marked?k:1);require(readLE(cover,1)==marked&&readLE(cover,1)==k&&readLE(cover,4)==count,"Wrong frame cardinality");
    uint64_t previous=0,localMaps=0,localViolations=0;
    for(uint64_t i=0;i<count;i++){
      Word word=readLE(cover,4);unsigned mark=marked?readLE(cover,1):0,kind=readLE(cover,1);
      require(!(word&1)&&unsigned(__builtin_popcount(word))==k,"Wrong actual heavy set");
      require(!marked||(mark>0&&mark<32&&(word>>mark&1)),"Wrong marked member");
      uint64_t key=marked?(uint64_t(word)<<5)|mark:word;require(i==0||previous<key,"Heavy records not strictly ordered");previous=key;
      if(kind==0){unsigned x=readLE(cover,1),y=readLE(cover,1);require(x>0&&x<32&&y>0&&y<32&&x!=y&&(word>>x&1)&&(word>>y&1)&&(word>>(x^y)&1),"Incorrect occupied-sum violation");localViolations++;}
      else{
        require(kind==1,"Unknown heavy witness kind");unsigned f=readLE(cover,1);require(f<14,"Bad family reference");std::array<unsigned,5>M{},N{};
        for(auto&column:M){column=readLE(cover,1);require(column<32,"Bad actual forward vector");}
        for(auto&column:N){column=readLE(cover,1);require(column<32,"Bad actual inverse vector");}
        for(unsigned j=0;j<5;j++)require(linear(M,N[j])==(1<<j)&&linear(N,M[j])==(1<<j),"Failed two-sided actual inverse");
        Word image=0;for(unsigned p=1;p<32;p++)if(word>>p&1)image|=Word(1)<<linear(M,p);
        require(image==targets[f],"Wrong literal shape image");
        if(marked)require(triples[f]==1&&doubles[f]==k-1&&linear(M,mark)==1,"Triple multiplicity not preserved");
        else require(triples[f]==0&&doubles[f]==k,"Doubled multiplicity not preserved");
        localMaps++;
      }
    }
    all+=count;maps+=localMaps;violations+=localViolations;
    std::cout<<"HEAVY_FRAME_CHECKED marked "<<marked<<" size "<<k<<" records "<<count<<" maps "<<localMaps<<" violations "<<localViolations<<std::endl;
  }
  require(cover.peek()==EOF,"Trailing heavy data");require(all==346674&&maps==269019&&violations==77655,"Unexpected totals");
  std::cout<<"PASSED_EXACT_HEAVY_SHAPE_TRANSPORT_COVER records "<<all<<" maps "<<maps<<" violations "<<violations<<std::endl;
}
