// Private independent saved-tree checker; no rank routine or solver interface.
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
  require(argc==4,"Input, bound/group table and trees required");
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
  std::string tag;trees>>tag;require(tag=="TanukiPrefixRefinedGraphTrees1","Bad header");
  int cases,inputCases;trees>>cases;input>>inputCases;require(cases==inputCases,"Case count mismatch");
  int unused;for(int q=1;q<256;q++)input>>unused;
  uint64_t totalNodes=0,totalEdges=0,totalChecks=0;
  std::array<uint64_t,8> depthCounts{};
  for(int c=0;c<cases;c++) {
    int index;uint64_t key,nodes,root,keyExpected;
    trees>>tag>>index>>key>>nodes>>root;input>>keyExpected;
    require(tag=="CASE"&&index==c&&key==keyExpected&&nodes>0&&root==nodes-1,"Bad case header");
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
      uint64_t next=0;
      for(int candidate:allowed[depth]) {
        totalChecks++;
        bool invalid=false;
        for(int g=0;g<6;g++)if(stabilizes[g]&&group[g][candidate]<candidate){invalid=true;break;}
        if(!invalid&&projected[candidate>>3])invalid=true;
        if(!invalid)for(int q=0;q<size;q++)if(lower[mapped[q]^candidate]>weights[size+q]){invalid=true;break;}
        if(invalid)continue;
        require(next<edges.size(),"Missing admissible child");
        uint64_t edge=edges[next++],child=edge>>11;int savedCandidate=edge&2047;
        require(savedCandidate==candidate&&child<n,"Wrong candidate or non-postorder child");
        require(metadata[child].depth==depth+1&&metadata[child].prefix==(prefix|(Wide(candidate)<<(11*depth))),"Wrong child prefix");
      }
      require(next==edges.size(),"Extra or inadmissible child");
      metadata.push_back({depth,prefix});totalEdges+=edges.size();depthCounts[depth]++;
    }
    require(metadata[root].depth==0&&metadata[root].prefix==0,"Root is not empty");
    totalNodes+=nodes;
  }
  trees>>tag;require(trees.eof(),"Unexpected trailing tree data");
  std::cout<<"PASSED_SAVED_COMPLETE_COUPLED_GRAPH_TREES cases "<<cases<<" nodes "<<totalNodes<<" edges "<<totalEdges<<" allowed_candidate_checks "<<totalChecks<<" depths";
  for(auto n:depthCounts)std::cout<<" "<<n;std::cout<<"\n";
}
