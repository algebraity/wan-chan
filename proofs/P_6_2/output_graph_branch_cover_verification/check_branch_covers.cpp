// Actual saved-color bitset branch-cover checker; no rank routine or solver interface.
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
#include <algorithm>
using Wide=unsigned __int128;
void require(bool b,const std::string&why){if(!b)throw std::runtime_error(why);}
Wide parse(const std::string&s) {
  Wide value=0;require(!s.empty()&&s.size()<=24,"Invalid prefix length");
  for(char c:s){require(c>='0'&&c<='9',"Bad decimal prefix");value=value*10+(c-'0');}
  return value;
}
struct Metadata{int depth;Wide prefix;};
int main(int argc,char**argv) {
  require(argc==5,"Input, bound/group table, trees and selected witnesses required");
  std::ifstream witnesses(argv[4],std::ios::binary);require(bool(witnesses),"Unreadable witness certificate");
  std::string witnessHeader;std::getline(witnesses,witnessHeader);require(witnessHeader=="TanukiBranchColorWitnesses1","Bad witness header");
  auto readLE=[&](unsigned bytes){uint64_t value=0;for(unsigned b=0;b<bytes;b++){int x=witnesses.get();require(x!=EOF,"Truncated witnesses");value|=uint64_t(unsigned(x))<<(8*b);}return value;};
  std::ifstream input(argv[1]),table(argv[2]),trees(argv[3]);
  require(bool(input)&&bool(table)&&bool(trees),"Unreadable file");
  std::array<int,2048> lower{};for(int&n:lower)table>>n;
  for(int i=0;i<2048;i++)require(i<8?lower[i]==0:lower[i]>=2&&lower[i]<=6,"Bad lower domain");
  std::array<std::array<int,11>,6> columns{};
  for(auto&matrix:columns)for(int&c:matrix)table>>c;
  std::array<std::array<int,2048>,6> group{};
  for(int g=0;g<6;g++)for(int word=0;word<2048;word++) {
    int image=0;for(int i=0;i<11;i++)if((word>>i)&1)image^=columns[g][i];
    require(image>=0&&image<2048,"Bad group output");group[g][word]=image;
  }
  using Mask=std::array<uint64_t,32>;
  std::array<Mask,14> initial{};std::array<Mask,6> normalization{};
  static std::array<std::array<Mask,2048>,6> bad{};
  for(int v=0;v<2048;v++) {
    for(int b=0;b<14;b++)if(v>=8&&lower[v]<=b)initial[b][v>>6]|=uint64_t(1)<<(v&63);
    for(int g=0;g<6;g++)if(group[g][v]>=v)normalization[g][v>>6]|=uint64_t(1)<<(v&63);
  }
  for(int b=0;b<6;b++)for(int u=0;u<2048;u++)for(int v=0;v<2048;v++)
    if(lower[u^v]>b)bad[b][u][v>>6]|=uint64_t(1)<<(v&63);
  std::string tag;trees>>tag;require(tag=="TanukiPrefixRefinedGraphTrees1","Bad header");
  int cases,inputCases;trees>>cases;input>>inputCases;require(cases==inputCases,"Case count mismatch");require(readLE(4)==uint64_t(cases),"Witness count mismatch");
  int unused;for(int q=1;q<256;q++)input>>unused;
  uint64_t totalNodes=0,totalEdges=0,totalChecks=0;
  std::array<uint64_t,8> depthCounts{};
  for(int c=0;c<cases;c++) {
    int index;uint64_t key,nodes,root,keyExpected;
    trees>>tag>>index>>key>>nodes>>root;input>>keyExpected;
    require(tag=="CASE"&&index==c&&key==keyExpected&&nodes>0&&root==nodes-1,"Bad case header");
    require(readLE(4)==uint64_t(index)&&readLE(8)==nodes,"Witness case mismatch");
    std::array<int,13>rows{},expectedRows{};
    std::array<int,256>original{},weights{},expectedOriginal{},expectedWeights{};
    for(int&row:expectedRows)input>>row;
    for(int&point:expectedOriginal)input>>point;
    for(int&weight:expectedWeights)input>>weight;
    trees>>tag;require(tag=="ROWS","Missing rows");for(int&row:rows)trees>>row;
    trees>>tag;require(tag=="ORIGINAL_POINTS","Missing original points");for(int&point:original)trees>>point;
    trees>>tag;require(tag=="WEIGHTS","Missing weights");for(int&weight:weights)trees>>weight;
    require(rows==expectedRows&&original==expectedOriginal&&weights==expectedWeights,"Saved domain differs from bound input");
    std::array<bool,256> seen{};
    for(int q=0;q<256;q++) {
      require(original[q]>=0&&original[q]<256&&!seen[original[q]],"Domain not bijective");seen[original[q]]=true;
      int word=0;for(int bit=0;bit<8;bit++)if((q>>bit)&1)word^=original[1<<bit];
      require(word==original[q],"Domain not linear");
      int weight=0;for(int row:rows) {require(row>=0&&row<256,"Bad row mask");weight+=__builtin_popcount(unsigned(row&word))&1;}
      require(weight==weights[q],"Incorrect actual saved weight");
    }
    std::array<std::vector<int>,8>allowed;
    for(int d=0;d<8;d++)for(int word=8;word<2048;word++)if(lower[word]<=weights[1<<d])allowed[d].push_back(word);
    std::vector<Metadata>metadata;metadata.reserve(nodes);
    for(uint64_t n=0;n<nodes;n++) {
      int depth;std::string encoded;uint64_t edgesCount;
      trees>>tag>>depth>>encoded>>edgesCount;
      require(tag=="N"&&depth>=0&&depth<8,"Invalid or successful terminal node");
      Wide prefix=parse(encoded);require((prefix>>(11*depth))==0,"Prefix has excess images");
      std::vector<uint64_t>edges(edgesCount);for(auto&e:edges)trees>>e;
      require(bool(trees),"Truncated node");
      std::array<int,256>mapped{};std::array<bool,256>projected{};
      for(int i=0;i<depth;i++)mapped[1<<i]=int((prefix>>(11*i))&2047);
      int size=1<<depth;
      for(int q=0;q<size;q++) {
        int value=0;for(int bit=0;bit<depth;bit++)if((q>>bit)&1)value^=mapped[1<<bit];mapped[q]=value;
        require(!projected[value>>3],"Dependent current projected basis");projected[value>>3]=true;
        require(lower[value]<=weights[q],"Current prefix violates lower colors");
      }
      std::array<bool,6>stabilizes{};
      for(int g=0;g<6;g++) {
        stabilizes[g]=true;
        for(int bit=0;bit<depth;bit++)if(group[g][mapped[1<<bit]]!=mapped[1<<bit])stabilizes[g]=false;
      }
      require(weights[size]>=0&&weights[size]<14,"Bad basis weight");
      Mask surviving=initial[weights[size]];
      for(int g=0;g<6;g++)if(stabilizes[g])for(int b=0;b<32;b++)surviving[b]&=normalization[g][b];
      for(int q=0;q<256;q++)if(projected[q])
        surviving[q>>3]&=~(uint64_t(255)<<((q&7)*8));
      unsigned selectedCount=readLE(1);unsigned last=0;
      for(unsigned j=0;j<selectedCount;j++) {
        unsigned q=readLE(1);require(q<unsigned(size)&&(j==0||q>last),"Bad selected-domain witness");last=q;
        unsigned bound=weights[size+q];require(bound<14,"Bad selected weight");
        if(bound<6)for(int b=0;b<32;b++)surviving[b]&=~bad[bound][mapped[q]][b];
        totalChecks++;
      }
      Mask childMask{};
      for(uint64_t edge:edges) {
        uint64_t child=edge>>11;int candidate=edge&2047;
        require(candidate>=8&&child<n,"Bad child or image");
        require(metadata[child].depth==depth+1&&metadata[child].prefix==(prefix|(Wide(candidate)<<(11*depth))),"Wrong child prefix");
        childMask[candidate>>6]|=uint64_t(1)<<(candidate&63);
      }
      for(int b=0;b<32;b++)require((surviving[b]&~childMask[b])==0,"Incomplete selected-color branch cover");
      metadata.push_back({depth,prefix});totalEdges+=edges.size();depthCounts[depth]++;
    }
    require(metadata[root].depth==0&&metadata[root].prefix==0,"Root is not empty");
    totalNodes+=nodes;
  }
  trees>>tag;require(trees.eof(),"Unexpected trailing tree data");require(witnesses.peek()==EOF,"Trailing witness data");
  std::cout<<"PASSED_SELECTED_COLOR_BITSET_BRANCH_COVERS cases "<<cases<<" nodes "<<totalNodes<<" edges "<<totalEdges<<" selected_color_tests "<<totalChecks<<" depths";
  for(auto n:depthCounts)std::cout<<" "<<n;std::cout<<"\n";
}
