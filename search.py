"""Enumerate two-axis symmetric 2n-2 candidates by quadrant permutations."""
import sys,itertools
def board(p):
    return [(i*a,j*b) for i,j in enumerate(p,1) for a in (-1,1) for b in (-1,1)]
def triple(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])==(c[0]-a[0])*(b[1]-a[1])
def solve(k,p=()):
    if len(p)==k:
        yield p
        return
    old=board(p)
    for y in range(1,k+1):
        if y in p:continue
        q=p+(y,)
        x=len(q)
        if any(triple(a,b,(x,y)) for a,b in itertools.combinations(old,2)):continue
        if any(triple(a,(x,y),(-x,-y)) for a in old):continue
        yield from solve(k,q)
if __name__=='__main__':
    for k in range(1,int(sys.argv[1])+1):
        sols=list(solve(k))
        print(2*k+1,len(sols),sols[:1],flush=True)
