// exhaustive30.cpp: direct check of L(T) >= 0 for every nonempty T in [N] (default use: N = 30).
// Written from the definition of the multiplier (Definition 3.1 and the table of 37 values) alone; independent of the certificate archives.
// Build: c++ -O2 -std=c++17 -o exhaustive30 exhaustive30.cpp     Run: ./exhaustive30 30 [threads]
// Output: number of sets with L < 0, number of sets of size > 1 with L = 0, and the minimum of L per size.
// All arithmetic is exact: atom probabilities are integers over Q = 3 lcm(1..N); 1000*Q*L(T) is a 64-bit integer.
#include <cstdio>
#include <cstdlib>
#include <climits>
#include <vector>
#include <map>
#include <array>
#include <unordered_map>
#include <algorithm>
#include <numeric>
#include <thread>
using namespace std;
typedef long long ll; typedef __int128 LL;
int N;
int PT[64][64]; int TT[64][64][64];
int g3(int a,int b,int c){return std::gcd(a,std::gcd(b,c));}
map<pair<int,int>,int> ptab={{{1,3},687},{{1,4},1073},{{1,5},1500},{{1,6},1359},{{1,7},1566},{{1,8},1500},{{1,9},2013},{{1,10},2150},
{{2,3},1500},{{2,5},918},{{2,7},1582},{{2,9},1500},{{3,4},2150},{{3,5},2110},{{3,7},1500},{{3,8},1898},{{3,10},2150},
{{4,5},1500},{{4,7},1500},{{4,9},1500},{{5,6},285},{{5,7},1500},{{5,8},1162},{{5,9},1500},{{6,7},1500},{{7,8},1500},
{{7,9},1500},{{7,10},376},{{8,9},1500},{{9,10},1383}};
map<array<int,3>,int> ttab={{{1,3,5},1000},{{1,3,10},1000},{{1,4,7},1000},{{2,3,8},1000},{{2,5,8},384},{{3,4,10},785},{{4,5,6},1000}};
int main(int argc,char**argv){
  N=atoi(argv[1]); int nth=argc>2?atoi(argv[2]):12;
  for(int a=1;a<=N;a++)for(int b=a+1;b<=N;b++){int g=std::gcd(a,b);auto it=ptab.find({a/g,b/g});PT[a][b]=PT[b][a]=(it!=ptab.end())?it->second:1582;
    // note: reduced pair (1,2) is not in table -> default 1582 (never hit jointly anyway)
  }
  for(int a=1;a<=N;a++)for(int b=a+1;b<=N;b++)for(int c=b+1;c<=N;c++){int g=g3(a,b,c);auto it=ttab.find({a/g,b/g,c/g});TT[a][b][c]=(it!=ttab.end())?it->second:0;}
  LL lcm=1; for(int i=1;i<=N;i++) lcm=lcm/std::gcd((ll)lcm,(ll)i)*i;
  ll Q=3*(ll)lcm; fprintf(stderr,"Q=%lld\n",Q);
  vector<ll> bp; bp.push_back(0);
  for(int x=1;x<=N;x++){ll st=Q/(3*x); for(ll j=0;j<x;j++){bp.push_back((3*j+1)*st);bp.push_back((3*j+2)*st);} }
  sort(bp.begin(),bp.end()); bp.erase(unique(bp.begin(),bp.end()),bp.end()); bp.push_back(Q);
  unordered_map<unsigned,ll> at;
  for(size_t i=0;i+1<bp.size();i++){ll p=bp[i]; unsigned m=0; for(int x=1;x<=N;x++){ LL v=(LL)3*x*p/Q; if((int)(v%3)==1) m|=1u<<(x-1);} at[m]+=bp[i+1]-bp[i];}
  vector<pair<unsigned,ll>> A(at.begin(),at.end()); fprintf(stderr,"atoms=%zu\n",A.size());
  // sanity: atoms sum-free
  for(auto&a:A){for(int x=1;x<=N;x++)for(int y=x;x+y<=N;y++) if((a.first>>(x-1)&1)&&(a.first>>(y-1)&1)&&(a.first>>(x+y-1)&1)){puts("NOT SUMFREE");return 1;}}
  int na=A.size();
  vector<vector<ll>> mn(nth,vector<ll>(N+1,LLONG_MAX)); vector<vector<unsigned>> arg(nth,vector<unsigned>(N+1,0)); vector<ll> zeros(nth,0),neg(nth,0);
  unsigned long long tot=1ull<<N;
  auto work=[&](int id){
    for(unsigned long long T=1+id;T<tot;T+=nth){
      // skip non-primitive? keep all.
      ll s=0;
      for(int i=0;i<na;i++){unsigned u=(unsigned)T&A[i].first; int pc=__builtin_popcount(u); int h;
        if(pc==0)h=3000; else if(pc==1)h=-3000; else if(pc==2){int a=__builtin_ctz(u)+1;u&=u-1;int b=__builtin_ctz(u)+1;h=PT[a][b];}
        else if(pc==3){int a=__builtin_ctz(u)+1;u&=u-1;int b=__builtin_ctz(u)+1;u&=u-1;int c=__builtin_ctz(u)+1;h=TT[a][b][c];} else continue;
        s+=(ll)h*A[i].second;}
      int k=__builtin_popcountll(T);
      ll L=1000*Q+((k&1)?-s:s);
      if(L<0)neg[id]++; if(L==0&&k>1)zeros[id]++;
      if(k>1&&L<mn[id][k]){mn[id][k]=L;arg[id][k]=(unsigned)T;}
    }};
  vector<thread> th; for(int i=0;i<nth;i++)th.emplace_back(work,i); for(auto&t:th)t.join();
  ll ng=0,z=0; for(int i=0;i<nth;i++){ng+=neg[i];z+=zeros[i];}
  printf("N=%d negatives=%lld zeros(k>1)=%lld\n",N,ng,z);
  for(int k=2;k<=N;k++){ll b=LLONG_MAX;unsigned a=0;for(int i=0;i<nth;i++)if(mn[i][k]<b){b=mn[i][k];a=arg[i][k];}
    printf("k=%d minL=%.9f at {",k,(double)b/(1000.0*Q)); for(int x=1;x<=N;x++)if(a>>(x-1)&1)printf("%d,",x); printf("}\n");}
}
