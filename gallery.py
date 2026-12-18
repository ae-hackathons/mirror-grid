"""Convert the C++ coordinate stream to offline demo data."""
import json,sys
from collections import defaultdict
out=defaultdict(list)
for line in sys.stdin:
    k,*xy=map(int,line.split())
    q=sorted(zip(xy[::2],xy[1::2]))
    out[k].append([[a,b] for a,b in q if a>=0 and b>=0])
print('const gallery='+json.dumps(out,separators=(',',':'))+';')
