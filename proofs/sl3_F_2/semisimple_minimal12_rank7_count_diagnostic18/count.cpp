#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using Counts=std::array<int,16>;
struct Plane { int floor; std::array<int,3> zero; };
std::vector<std::vector<int>> compositions(int n,int k) {
  if(k==1) return {{n}};
  std::vector<std::vector<int>> out;
  for(int a=0;a<=n;++a) for(auto tail:compositions(n-a,k-1)) {
    tail.insert(tail.begin(),a); out.push_back(tail);
  }
  return out;
}
void print_codes(const std::vector<Counts>& cs) {
  std::cout << '[';
  for(size_t i=0;i<cs.size();++i) {
    if(i) std::cout << ','; std::cout << '[';
    for(int q=1;q<16;++q) { if(q>1)std::cout<<',';std::cout<<cs[i][q]; }
    std::cout << ']';
  }
  std::cout << ']';
}
int main() {
  std::array<int,16> floors{};
  for(int v=1;v<16;++v) std::cin>>floors[v];
  std::array<Plane,35> ps;
  for(auto& p:ps) std::cin>>p.floor>>p.zero[0]>>p.zero[1]>>p.zero[2];
  assert(std::cin.good());
  std::vector<int> odd,even;
  for(int q=1;q<16;++q) ((q&4)?odd:even).push_back(q);
  assert(odd.size()==8 && even.size()==7);
  auto os=compositions(6,8),es=compositions(6,7);
  assert(os.size()==1716 && es.size()==924);
  uint64_t total=0,point_fail=0,pencil_fail=0,flag5_fail=0;
  std::vector<Counts> point_pencil,all_cuts;
  for(const auto& o:os)for(const auto& e:es) {
    Counts ns{},ws{};
    for(int i=0;i<8;++i)ns[odd[i]]=o[i];
    for(int i=0;i<7;++i)ns[even[i]]=e[i];
    ++total; bool bad=false;
    for(int v=1;v<16;++v) {
      for(int q=1;q<16;++q) ws[v]+=ns[q]*(__builtin_popcount(q&v)&1);
      if(ws[v]<floors[v]) {bad=true;break;}
    }
    if(bad) {++point_fail;continue;}
    for(const auto& p:ps) if(12-ns[p.zero[0]]-ns[p.zero[1]]-ns[p.zero[2]]<p.floor) {
      bad=true;break;
    }
    if(bad) {++pencil_fail;continue;}
    point_pencil.push_back(ns);
    if(ws[1]==5 || ws[2]==5 || ws[7]==5) {++flag5_fail;continue;}
    all_cuts.push_back(ns);
  }
  assert(total==1585584);
  std::cout << "{\"all_own6_compositions\":"<<total
    <<",\"point_failures\":"<<point_fail<<",\"pencil_failures\":"<<pencil_fail
    <<",\"FLAG5_failures\":"<<flag5_fail<<",\"point_pencil_survivors\":"<<point_pencil.size()
    <<",\"conditional_noFLAG5_survivors\":"<<all_cuts.size()<<",\"all_point_pencil_codes\":";
  print_codes(point_pencil);std::cout<<",\"all_conditional_codes\":";print_codes(all_cuts);std::cout<<"}\n";
}
