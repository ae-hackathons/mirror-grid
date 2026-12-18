"""Exhaustive search for equality with both coordinate reflections.
Coordinate labels are distances from the axes. Zero is an axis."""
import itertools,sys
from functools import lru_cache
from search import triple

def orbit(x,y):
    return {(a,b) for a in (x,-x) for b in (y,-y)}

def enumerate_all(k,axes):
    start=0 if axes else 1
    @lru_cache(None)
    def bad(u,v):
        p=orbit(*u)|orbit(*v)
        return any(triple(a,b,c) for a,b,c in itertools.combinations(p,3))
    @lru_cache(None)
    def bad3(u,v,w):
        return any(triple(a,b,w) for a in orbit(*u) for b in orbit(*v))
    def go(prefix,unused):
        if not unused:
            yield tuple(y for x,y in prefix)
            return
        x=len(prefix)+start
        for y in sorted(unused):
            w=x,y
            if not x and not y:continue
            if any(bad(u,w) for u in prefix):continue
            if any(bad3(u,v,w) for u,v in itertools.combinations(prefix,2)):continue
            yield from go(prefix+(w,),unused-{y})
    yield from go((),set(range(start,k+1)))
if __name__=='__main__':
    for k in range(1,int(sys.argv[1])+1):
        print(2*k+1,*(len(list(enumerate_all(k,a))) for a in [False,True]),flush=True)
