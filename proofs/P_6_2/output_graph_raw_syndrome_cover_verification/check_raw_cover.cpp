#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using Word=uint32_t;
void require(bool value,const char*why){if(!value)throw std::runtime_error(why);}
uint64_t readLE(std::istream&in,unsigned bytes){uint64_t value=0;for(unsigned b=0;b<bytes;b++){int c=in.get();require(c!=EOF,"Truncated cover");value|=uint64_t(unsigned(c))<<(8*b);}return value;}
uint64_t binomial(unsigned n,unsigned k){require(k<=n,"Invalid binomial");uint64_t result=1;for(unsigned i=1;i<=k;i++)result=result*(n-k+i)/i;return result;}
Word image(Word word,const std::array<unsigned,32>&map){Word out=0;while(word){unsigned p=__builtin_ctz(word);word&=word-1;out|=Word(1)<<map[p];}return out;}
int main(int argc,char**argv){
  require(argc==3,"Family input and raw cover required");
  std::ifstream input(argv[1]),cover(argv[2],std::ios::binary);require(bool(input)&&bool(cover),"Unreadable input");
  std::string header;std::getline(cover,header);require(header=="TanukiRawSyndromeCover1","Wrong header");
  unsigned families;input>>families;require(families==14&&readLE(cover,1)==families,"Wrong family count");
  uint64_t total=0,mapped=0,tripleFailures=0,triangleFailures=0;
  for(unsigned fi=0;fi<families;fi++){
    std::string name;unsigned rank,triple,doubles,expectedCount;
    input>>name>>rank>>triple>>doubles;require(rank<=5&&triple<32&&doubles<=5,"Bad family shape");
    std::array<unsigned,32>mass{};Word heavy=0;
    for(unsigned i=0;i<doubles;i++){unsigned p;input>>p;require(p>0&&p<32&&!mass[p],"Bad doubled point");mass[p]=2;heavy|=Word(1)<<p;}
    if(triple){require(!mass[triple],"Triple overlap");mass[triple]=3;heavy|=Word(1)<<triple;}
    input>>expectedCount;std::vector<Word>expected(expectedCount);for(auto&w:expected)input>>w;
    require(std::is_sorted(expected.begin(),expected.end())&&std::adjacent_find(expected.begin(),expected.end())==expected.end(),"Unordered target list");
    Word excluded=heavy,required=0;
    for(unsigned a=1;a<32;a++)if(mass[a])for(unsigned b=a+1;b<32;b++)if(mass[b])excluded|=Word(1)<<(a^b);
    for(unsigned bit=rank;bit<5;bit++)required|=Word(1)<<(1<<bit);
    require(!(required&excluded),"Bad required/excluded overlap");
    Word universe=~(excluded|Word(1));unsigned singletonCount=13-2*doubles-(triple?3:0);
    require(singletonCount>=__builtin_popcount(required),"Too many required points");
    Word choices=universe&~required;unsigned n=__builtin_popcount(choices),k=singletonCount-__builtin_popcount(required);
    uint64_t count=binomial(n,k);require(readLE(cover,1)==fi&&readLE(cover,4)==count,"Wrong exact raw count");
    unsigned mapsCount=readLE(cover,1);require(mapsCount>0&&mapsCount<=120,"Wrong map count");
    std::vector<std::array<unsigned,32>>maps(mapsCount);
    for(auto&map:maps){
      std::array<unsigned,5>columns{};unsigned seen=0;
      for(unsigned i=0;i<5;i++){columns[i]=readLE(cover,1);require(columns[i]>0&&columns[i]<32&&__builtin_popcount(columns[i])==1,"Non-permutation column");seen|=columns[i];}
      require(seen==31,"Non-invertible coordinate map");
      for(unsigned p=0;p<32;p++)for(unsigned i=0;i<5;i++)if(p>>i&1)map[p]^=columns[i];
      for(unsigned p=0;p<32;p++)require(mass[p]==mass[map[p]],"Heavy multiplicities not preserved");
    }
    Word previous=0;uint64_t localMapped=0,localTriple=0,localTriangles=0;
    for(uint64_t i=0;i<count;i++){
      Word word=readLE(cover,4);unsigned kind=readLE(cover,1);
      require((i==0||previous<word)&&!(word&~universe)&&(word&required)==required&&unsigned(__builtin_popcount(word))==singletonCount,"Wrong raw domain or strict order");previous=word;
      if(kind==0){
        unsigned permutation=readLE(cover,1),index=readLE(cover,2);
        require(permutation<mapsCount&&index<expected.size(),"Out-of-range transport");
        require(image(word,maps[permutation])==expected[index],"Incorrect raw transport");localMapped++;
      }else if(kind==1){
        unsigned p=readLE(cover,1);Word occupied=word|heavy;
        require(triple&&p>0&&p<32&&p!=triple&&(occupied>>p&1)&&(occupied>>(p^triple)&1),"Incorrect triple exclusion");localTriple++;
      }else{
        require(kind==2,"Unknown record kind");std::vector<unsigned>columns;
        for(unsigned p=1;p<32;p++){for(unsigned j=0;j<mass[p];j++)columns.push_back(p);if(word>>p&1)columns.push_back(p);}
        require(columns.size()==13,"Wrong literal code length");
        std::array<uint16_t,17>triples{};
        for(auto&t:triples){t=readLE(cover,2);require(t<8192&&__builtin_popcount(t)==3,"Invalid actual triple support");unsigned sum=0;for(unsigned p=0;p<13;p++)if(t>>p&1)sum^=columns[p];require(sum==0,"Triple has nonzero syndrome");}
        std::sort(triples.begin(),triples.end());require(std::adjacent_find(triples.begin(),triples.end())==triples.end(),"Repeated triangle witness");localTriangles++;
      }
    }
    total+=count;mapped+=localMapped;tripleFailures+=localTriple;triangleFailures+=localTriangles;
    std::cout<<"RAW_COVER_CHECKED "<<name<<" choices "<<count<<" transports "<<localMapped<<" triple_failures "<<localTriple<<" triangle_failures "<<localTriangles<<" n "<<n<<" k "<<k<<std::endl;
  }
  input>>std::ws;require(input.eof()&&cover.peek()==EOF,"Unexpected trailing data");
  require(total==2731613&&mapped==2486508&&tripleFailures==243901&&triangleFailures==1204,"Unexpected totals");
  std::cout<<"PASSED_EXACT_RAW_SYNDROME_TRANSPORT_COVER choices "<<total<<" transports "<<mapped<<" triple_failures "<<tripleFailures<<" triangle_failures "<<triangleFailures<<std::endl;
}
