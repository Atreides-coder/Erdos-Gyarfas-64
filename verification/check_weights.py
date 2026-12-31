"""Finite checks for Sections 2–5. Python 3.10+, standard library."""
from collections import defaultdict
from fractions import Fraction as Q
from itertools import combinations

def add(graph,u,v):
    assert u != v and v not in graph[u]
    graph[u].add(v)
    graph[v].add(u)

def piece(graph, prefix):
    for pair in ('ac','cd','da','be','ef','fb','df','cp','pe'):
        add(graph,prefix+pair[0],prefix+pair[1])

def paths(graph, start):
    spectra={v:set() for v in graph}
    def extend(x,used):
        spectra[x].add(len(used)-1)
        for y in graph[x]-used:
            extend(y,used|{y})
    extend(start,{start})
    return spectra

def cycles(graph):
    result=set()
    for first in graph:
        def extend(x,used):
            if first in graph[x] and len(used)>=3:
                result.add(len(used))
            for y in graph[x]-used:
                if y>first:
                    extend(y,used|{y})
        extend(first,{first})
    return result

def interval(a,b):
    return set(range(a,b+1))


def small_examples():
    # Count edge sets independently of a cycle basis.
    for n, edges in (
        (4, list(combinations(range(4), 2))),
        (5, list(combinations(range(5), 2))),
        (6, [(a, b) for a in range(3) for b in range(3, 6)]),
        (8, [(a, b) for a, b in combinations(range(8), 2)
             if (a ^ b).bit_count() == 1]),
    ):
        rank = len(edges) - n + 1
        code = []
        for mask in range(1 << len(edges)):
            odd = 0
            for i, (a, b) in enumerate(edges):
                if (mask >> i) & 1:
                    odd ^= (1 << a) | (1 << b)
            if odd == 0:
                code.append(mask)
        assert len(code) == 2**rank
        assert max(map(int.bit_count, code)) < 12
        hits = [x for x in code if x.bit_count() in (4, 8)]
        if rank >= 4:
            assert len(hits) % 2 == 1
            assert len(hits) >= 2**(rank - 3) - 1
        else:
            assert hits  # K4
        if rank >= 5:
            for i in range(len(edges)):
                assert sum((x >> i) & 1 for x in hits) % 2 == 0
                assert sum(1 - ((x >> i) & 1) for x in hits) % 2 == 1


def piece_cost_check():
    # The square of the n-cycle is 4-regular. A shared vertex can have
    # one and three half-edges in separate pieces.
    power = 16384
    n = 3 * power // 2
    rank = n + 1
    assert 33 * power <= 32 * rank < 66 * power
    assert 2*n == 3 * power  # all edges form an even set
    # Path tree 0--1--...--(n-1). First group has 85 tree edges
    # and 171 markers incident with vertices 0 through 84.
    assert 85 + 3 + 84*2 == 256
    assert 1//2 + 3//2 < 4//2
    assert Q(63, 64) * rank - 1 > Q(65, 64) * power
    bound = (3-Q(1, 32))*(3-Q(1, 16))*Q(4, 33)-Q(33, 1024)-Q(1, 16384)
    assert bound == Q(554063, 540672) and bound > Q(65, 64)
    for a in range(1, 513):
        w, m = 3 * power, 512
        gap = 1-Q(2*a, w)-Q((w-a)*(w-a-m), w*(w-m))
        assert gap == Q(a*(m-a), w*(w-m)) >= 0


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions are required. Run without -O.")
    small_examples()
    piece_cost_check()
    small = defaultdict(set)
    piece(small, "")
    assert cycles(small) == {3, 5, 6, 7}
    ab = paths(small, "a")["b"]
    assert ab == interval(3, 6)
    branch = {3 + x + y for x in ab for y in ab}
    assert {x+y for x in branch for y in branch} == interval(18, 30)
    print("PASS: small cycle spaces, split-cost boundary, arithmetic, seven-vertex spectra")
