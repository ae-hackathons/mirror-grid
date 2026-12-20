"""Independent line census and agreement with demo and Lean data."""
import itertools,math,json,re
from pathlib import Path
from search import board,solve
data=json.loads(Path('index.html').read_text().split('const seeds=')[1].split(';')[0])
for k,p in enumerate(data,1):
    P=board(p)
    assert len(set(P))==4*k and set(p)==set(range(1,k+1))
    for x,y in P:
        seen=set()
        for u,v in P:
            if (x,y)==(u,v):continue
            a,b=x-u,y-v
            d=math.gcd(a,b)*(1 if (a,b)>(0,0) else -1)
            key=a//d,b//d
            assert key not in seen
            seen.add(key)
    print(f'{2*k+1} x {2*k+1}: {4*k} dots, {math.comb(4*k,3)} triples clear')
s=Path('Mirror.lean').read_text().split('def dots')[1].split('set_option')[0]
assert set((x+10,y+10) for x,y in P)==set((int(a),int(b)) for a,b in re.findall(r'\((\d+), (\d+)\)',s))
assert list(solve(3))==[q for q in itertools.permutations(range(1,4)) if all((b[0]-a[0])*(c[1]-a[1])!=(b[1]-a[1])*(c[0]-a[0]) for a,b,c in itertools.combinations(board(q),3))]
print('Lean witness and independent slope check agree.')
g=json.loads(Path('gallery.js').read_text().strip().split('=')[1][:-1])
rows=Path('independent.txt').read_text().splitlines()
assert rows==Path('counts.txt').read_text().splitlines()
assert [int(row.split()[0]) for row in rows]==list(range(3,28,2))
assert set(g)=={str(i) for i in range(1,14)}
assert len(data)==10 and sum(map(len,g.values()))==172
for line in rows:
    n,a,b=map(int,line.split())
    k=n//2
    layouts=g[str(k)]
    assert len(layouts)==a+b and sum(all(x*y for x,y in q) for q in layouts)==a
    if n in (23,27):
        assert a==0 and b>0
    unique=set()
    for layout in layouts:
        pts=frozenset((i*x,j*y) for x,y in layout for i in (-1,1) for j in (-1,1))
        assert len(pts)==4*k and all(max(abs(x),abs(y))<=k for x,y in pts)
        for x,y in pts:
            slopes=set()
            for u,v in pts-{(x,y)}:
                dx,dy=x-u,y-v
                scale=math.gcd(dx,dy)*(1 if (dx,dy)>(0,0) else -1)
                slopes.add((dx//scale,dy//scale))
            assert len(slopes)==4*k-1
        unique.add(pts)
    assert len(unique)==len(layouts)
    if n==21:assert frozenset(P) in unique
print('All',sum(map(len,g.values())),'gallery layouts checked independently.')
