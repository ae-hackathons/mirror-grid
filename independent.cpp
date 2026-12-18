// Direct insertion test. No orbit-pruning tables or Python dependencies.
#include <iostream>
#include <vector>
#include <utility>
#include <cstdlib>
using namespace std;
using P=pair<int,int>;
vector<P> pts;
vector<bool> used;
int k,lo;
long long visit(int x){
 if(x>k){cerr<<k;for(auto [a,b]:pts)cerr<<" "<<a<<" "<<b;cerr<<endl;return 1;}
 long long count=0;
 for(int y=lo;y<=k;y++){
   if(used[y] || (x==0 && y==0))continue;
   auto old=pts.size();
   bool ok=true;
   for(int a=-x;a<=x && ok;a+=max(1,2*x))
    for(int b=-y;b<=y && ok;b+=max(1,2*y)){
     for(size_t i=0;i<pts.size()&&ok;i++)
      for(size_t j=0;j<i;j++){
       auto [c,d]=pts[i];auto [e,f]=pts[j];
       if((a-c)*(f-d)==(b-d)*(e-c)){ok=false;break;}
      }
     pts.emplace_back(a,b);
    }
   if(ok){used[y]=true;count+=visit(x+1);used[y]=false;}
   pts.resize(old);
 }
 return count;
}
int main(int argc,char**argv){
 int until=argc>1?atoi(argv[1]):10;
 for(k=1;k<=until;k++){
  used.assign(k+1,false);
  cout<<2*k+1;
  for(lo=1;lo>=0;--lo)cout<<" "<<visit(lo);
  cout<<endl;
 }
}
