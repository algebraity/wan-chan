#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
void require(bool ok,const char*message){if(!ok)throw std::runtime_error(message);}
struct Node{unsigned depth;uint64_t prefix;unsigned incoming=0;};
int main(int argc,char**argv){
 std::ifstream cert(argv[1]),bounds(argv[2]);std::array<unsigned,256>L{};
 for(unsigned q=1;q<256;q++){bounds>>L[q];require(L[q]>=2&&L[q]<=6,"Invalid lower table entry.");}
 std::string tag;unsigned cases;cert>>tag>>cases;require(tag=="TanukiOutputCodeEmbeddingTrees1","Wrong certificate version.");
 uint64_t totalnodes=0,totaledges=0,branches=0;
 for(unsigned ci=0;ci<cases;ci++){
  unsigned caseindex,nodecount,root;uint64_t key;cert>>tag>>caseindex>>key>>nodecount>>root;
  require(tag=="CASE"&&caseindex==ci&&root+1==nodecount&&nodecount>0,"Invalid case/root metadata.");
  std::array<unsigned,13>rows;std::array<unsigned,256>points,weight;
  cert>>tag;require(tag=="ROWS","Missing rows.");for(auto&x:rows){cert>>x;require(x<256,"Row out of range.");}
  cert>>tag;require(tag=="ORIGINAL_POINTS","Missing original points.");for(auto&x:points){cert>>x;require(x<256,"Point out of range.");}
  cert>>tag;require(tag=="WEIGHTS","Missing weights.");for(auto&x:weight)cert>>x;
  std::array<bool,256>pointseen{};
  for(unsigned q=0;q<256;q++){
   unsigned x=0,w=0;for(unsigned j=0;j<8;j++)if((q>>j)&1)x^=points[1<<j];
   require(x==points[q]&&!pointseen[x],"Original basis expansion is not an invertible actual map.");pointseen[x]=true;
   for(unsigned row:rows)w+=__builtin_parity(x&row);
   require(weight[q]==w,"Saved weight differs from actual row evaluations.");
  }
  std::vector<Node>nodes;nodes.reserve(nodecount);
  for(unsigned ni=0;ni<nodecount;ni++){
   Node node;unsigned edgecount;cert>>tag>>node.depth>>node.prefix>>edgecount;
   require(tag=="N"&&node.depth<=7&&node.prefix<(uint64_t(1)<<(8*node.depth)),"Invalid node prefix/depth.");
   std::array<int,256>edge;edge.fill(-1);
   for(unsigned e=0;e<edgecount;e++){
    uint32_t code;cert>>code;unsigned q=code&255,child=code>>8;
    require(q>0&&child<ni&&edge[q]<0,"Invalid child edge.");edge[q]=child;nodes[child].incoming++;
    require(nodes[child].depth==node.depth+1&&nodes[child].prefix==(node.prefix|(uint64_t(q)<<(8*node.depth))),"Child is not the exact prefix extension.");
   }
   unsigned n=1<<node.depth;std::array<unsigned,256>span{};std::array<bool,256>inspan{};
   unsigned size=1;
   for(unsigned j=0;j<node.depth;j++){
    unsigned q=(node.prefix>>(8*j))&255;require(q>0&&!inspan[q],"Invalid basis image.");
    for(unsigned i=0;i<size;i++)span[size+i]=span[i]^q;size*=2;
   }
   for(unsigned i=0;i<n;i++){require(!inspan[span[i]],"Dependent prefix.");inspan[span[i]]=true;require(weight[i]>=L[span[i]],"Invalid prefix color.");}
   for(unsigned q=1;q<256;q++){
    branches++;bool valid=!inspan[q]&&L[q]<=weight[n];
    if(valid)for(unsigned i=1;i<n;i++)if(weight[n+i]<L[span[i]^q]){valid=false;break;}
    require(valid==(edge[q]>=0),"Missing accepted child or unneeded invalid child.");
   }
   nodes.push_back(node);totaledges+=edgecount;
  }
  require(nodes[root].depth==0&&nodes[root].prefix==0&&nodes[root].incoming==0,"Invalid root.");
  for(unsigned i=0;i<root;i++)require(nodes[i].incoming==1,"Tree is not connected with one parent per nonroot.");
  totalnodes+=nodecount;
 }
 cert>>tag;require(cert.eof(),"Extra certificate data.");
 std::cout<<"{\"status\":\"PASSED_NATIVE_SAVED_TREE_CHECK\",\"cases\":"<<cases<<",\"nodes\":"<<totalnodes<<",\"edges\":"<<totaledges<<",\"candidate_checks\":"<<branches<<",\"scope\":\"Saved-tree verification only; generic profile bridge, finite cover and kernel verification are separate.\"}\n";
}
