"""Construct and check examples from Theorem 6. Python 3.10+, no packages."""
from collections import deque


def add(G, u, v):
    assert u != v and v not in G[u]
    G[u].add(v)
    G[v].add(u)


def ball(G, source, radius):
    seen = {source}
    layer = seen
    for _ in range(radius):
        layer = {v for u in layer for v in G[u]} - seen
        seen = seen | layer
    return seen


def check_graph(G, g):
    # Check girth independently by searching for a short alternate
    # path for each edge. Also check the bipartition and connectivity.
    color = {0: 0}
    queue = deque([0])
    while queue:
        u = queue.popleft()
        assert len(G[u]) == 3 and u not in G[u]
        for v in G[u]:
            assert u in G[v]
            if v not in color:
                color[v] = 1 - color[u]
                queue.append(v)
            assert color[v] != color[u]
    assert len(color) == len(G)
    for u in range(len(G)):
        for v in tuple(G[u]):
            if v > u:
                G[u].remove(v)
                G[v].remove(u)
                assert v not in ball(G, u, g-2)
                add(G, u, v)


def half(g):
    t = 1 << g
    m = 5*t
    # w=m, v=m+1. Delete v after completing the matching.
    G = [set() for _ in range(m+2)]
    terminals = (0, t, 2*t+2)
    for i in range(m):
        add(G, i, (i+1) % m)
    for i in terminals:
        add(G, i, m+1)
        add(G, i+t//2+1, m)
    X, Y = [{i for i in range(p, m, 2) if len(G[i]) == 2} for p in (0, 1)]
    matching = set()
    while X:
        x = min(X)
        near = ball(G, x, g-2)
        if Y - near:
            y = min(Y - near)
            add(G, x, y)
            matching.add((x, y))
        else:
            # It suffices that x has no free far partner.
            y = min(Y)
            near |= ball(G, y, g-2)
            u, z = min((a, b) for a, b in matching if a not in near and b not in near)
            matching.remove((u, z))
            G[u].remove(z)
            G[z].remove(u)
            add(G, x, z)
            add(G, u, y)
            matching.update(((x, z), (u, y)))
        X.remove(x)
        Y.remove(y)
    check_graph(G, g)
    for i in G.pop():
        G[i].remove(m+1)
    return G, terminals


def build(g, h):
    W, terminals = half(g)
    w = len(W)
    B = 2*w+3
    G = [set() for _ in range(B*h)]
    for i in range(h):
        base = B*i
        for j in (0, 1):
            for x, adj in enumerate(W):
                for y in adj:
                    if x < y:
                        add(G, base+j*w+x, base+j*w+y)
            for k, v in enumerate(terminals):
                add(G, base+j*w+v, base+2*w+k)
        # Blocks in Hamilton order on the two rails of the prism.
        add(G, base+2*w+2, ((i+1) % h)*B+2*w)
    add(G, 2*w+1, (h//2-1)*B+2*w+1)
    add(G, (h//2)*B+2*w+1, (h-1)*B+2*w+1)
    for i in range(1, h//2-1):
        add(G, i*B+2*w+1, (h-1-i)*B+2*w+1)
    check_graph(G, g)
    return G, w, terminals


def check(g, h):
    G, w, (a, c, b) = build(g, h)
    t = 1 << g
    B = 10*t+5
    P = 4*t*h
    assert len(G) == B*h < 3*P
    assert P < len(G)//2+1 < 2*P

    def arc(i, j, step, copy):
        path = [copy*w+i]
        while i != j:
            i = (i + step) % (5*t)
            path.append(copy*w+i)
        return path

    paths = [arc(a, b, s, 0) for s in (1, -1)]
    paths += [arc(a, c, s, 0)+[2*w+1]+arc(c, b, d, 1)
              for s in (1, -1) for d in (1, -1)]
    routes = {len(p)+2: [2*w]+p+[2*w+2] for p in paths}
    first = [2*t+5, 5*t+3]*(4*h//t)+[3*t+1, 5*t+7]*(h//2-4*h//t)
    second = [5*t+3]*(h//t)+[8*t+3]*(h-h//t)

    def flip(x):
        return x+w if x < w else x-w if x < 2*w else x

    for length, costs in ((P, first), (2*P, second)):
        assert len(costs) == h
        # Each choice changes the first edge and keeps the same endpoints.
        for cost in costs:
            path = routes[cost]
            mirror = list(map(flip, path))
            assert mirror[1] != path[1]
            assert mirror[0] == path[0] and mirror[-1] == path[-1]
        # Check all flips at h=8, and a few representatives for larger h.
        masks = range(1 << h) if h == 8 else (0, 1, (1 << h)-1)
        for mask in masks:
            cycle = [i*B+(flip(x) if (mask >> i) & 1 else x)
                     for i, cost in enumerate(costs) for x in routes[cost]]
            assert len(set(cycle)) == len(cycle) == length
            assert all(y in G[x] for x, y in zip(cycle, cycle[1:]+cycle[:1]))
    print(f"PASS: girth >= {g}, h={h}, n={len(G)}, cycles of lengths {P} and {2*P}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Assertions are required. Run without -O.")
    for girth in (3, 4, 5, 6):
        check(girth, 1 << girth)
