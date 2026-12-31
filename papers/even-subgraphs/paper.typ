#set document(title: "Power-of-two weights in graph cycle spaces", author: "Atreides-coder")
#let ink = rgb("#182839")
#let accent = rgb("#006d68")
#let pale = rgb("#ecf5f3")
#let quiet = rgb("#465967")
#let small(x) = text(font: "Libertinus Serif", size: 9pt, fill: quiet, x)
#let tag(x) = text(size: 8.5pt, fill: accent, weight: "bold", tracking: 0.6pt, x)
#set math.equation(numbering: "(1)")
#set page(paper: "a4", margin: (x: 25mm, top: 24mm, bottom: 23mm),
  header: context if counter(page).get().first() > 1 [
    #small[Power-of-two weights in graph cycle spaces] #h(1fr) #tag[REVIEW DRAFT]
    #v(-3pt)#line(length: 100%, stroke: 0.45pt + rgb("#c3d3d3"))
  ],
  footer: context [
    #line(length: 100%, stroke: 0.45pt + rgb("#c3d3d3"))#v(-3pt)
    #small[Atreides-coder  /  Erdős–Gyárfás research notes] #h(1fr) #small[#counter(page).display("1")  /  #counter(page).final().first()]
  ])
#set text(font: "Libertinus Serif", size: 11.8pt, fill: ink, lang: "en")
#set par(justify: true, leading: 0.57em, spacing: 0.78em)
#show link: set text(fill: accent)
#show heading.where(level: 1): set text(size: 17pt)
#show heading.where(level: 2): set text(size: 12pt, fill: accent)
#let title(x) = text(size: 11pt, weight: "bold", fill: accent, x)
#let result(x) = block(width: 100%, inset: (x: 11pt, y: 8pt), fill: pale, stroke: (left: 1.6pt + accent), x)
#let endpf = h(1fr) + box($square.stroked$)
#let F = math.bb("F")
#let C = math.cal("C")

#tag[GRAPH THEORY   /   RESEARCH NOTE 01]
#v(5pt)
#text(size: 26pt, weight: "bold")[Power-of-two weights in graph #linebreak() cycle spaces]
#v(4pt)
#small[Atreides-coder #h(1em) · #h(1em) Draft for mathematical review #h(1em) · #h(1em) 31 December 2026]
#v(8pt)

#result[
  #title[Abstract.] Every nonempty finite simple graph of minimum degree at least three has a nonempty even subgraph whose number of edges is a power of two. For a connected graph of cycle rank $r$ we construct a binary subspace on which the only possible positive multiples of a suitable power $P$ are $P$ and $2P$. For every $0 < beta < 1-4/(1+sqrt(10))$ and all sufficiently large $r$, its dimension is at least $P+beta r$. This yields exponentially many such edge sets, even with prescribed edges forbidden. We also construct cubic bipartite graphs of arbitrarily large girth with many simple cycles of both lengths, yet summing any polynomial of sufficiently low degree over either family gives zero modulo two.
]

= 1. The role of connectivity

The Erdős–Gyárfás problem [1] asks for a *simple cycle* of power-of-two length. An even subgraph is an edge set of even degree at every vertex. It may be disconnected, and a vertex may have degree four or more. Its edges can be partitioned into cycles. The result here concerns their total length. The original question remains unresolved by this argument.

Let $G$ be connected, finite and simple, with $n$ vertices, $m$ edges and minimum degree at least three. Write $r=m-n+1$ and let $C(G) subset.eq F_2^E$ be its cycle space. The weight $w(x)$ is the number of selected edges. A spanning tree gives $r$ independent fundamental cycles, a basis. We use $P=2^p$, $p>=2$. The condition we seek is
$ L subset.eq C(G), quad dim L >= P, quad max_(x in L) w(x) < 3P. $ <window>

A classical binary weight-residue test counts multiples of $P$ in a linear code [2, 3]. The strict upper bound in @window removes the unwanted multiple $3P$ and all larger ones. The graph-theoretic issue is how to impose that bound without sacrificing too many independent coordinates. Section 2 uses edge deletion. Sections 3–4 split vertices temporarily to retain a uniform linear dimension surplus.

Section 5 gives a degree-two obstruction to drawing conclusions about single cycles from the counts alone. Sections 6–7 return to genuine minimum degree three and exhibit cancellation even when the desired cycles abound. Throughout, a cycle is counted once as an undirected edge set.

== A second interpretation

The numerical lower bound in Lemma 1 also follows from known results on subsequence sums [4, §4.1]. For a code $L$ of dimension $d$, append $s$ constraint rows to a full-rank parity-check matrix of $L$ and give each column a final coordinate one modulo $P$. Subsets with a prescribed syndrome and weight divisible by $P$ have a fixed sum in $F_2^(m-d+s) ⊕ (ZZ \/ P ZZ)$. The Davenport constant of this group is $m-d+s+P$. The target-sum bound gives at least $2^(d-s-P+1)$ subsets whenever any exist. We include the polynomial proof to make the subsequent parity comparison explicit.

#pagebreak()
= 2. The weight test and the finite bound

#title[Lemma 1 (weight residues).] Let $L subset.eq F_2^m$ have dimension $d$, with $d>=P+s$. Impose $s$ affine linear equations. The number of solutions in $L$ of weight divisible by $P$ is even, and if positive it is at least $2^(d-s-P+1)$. For homogeneous equations, removing the zero vector leaves an odd number of solutions.

_Proof._ This is a standard Reed–Muller argument [2, 3]. An inconsistent system is immediate. Otherwise parametrize the slice by $b>=d-s$ independent bits. If $e_j$ denotes the elementary symmetric polynomial in the edge coordinates, then over $F_2$,
$ product_i (1+x_i z) = (1+z)^(w(x)) = product_(j: w_j=1) (1+z^(2^j)), $
where $w_j$ is bit $j$ of the weight. Thus $e_(2^j)(x)=w_j$. The indicator of $P divides w(x)$ is
$ f(x)=product_(j=0)^(p-1)(1+e_(2^j)(x)), quad deg f <= P-1. $
Affine substitution and multilinear reduction preserve this degree bound. Every monomial misses a bit, so its sum over the cube is zero modulo two. If the reduced polynomial is nonzero, choose a monomial of largest degree $a$. Under every fixing of the other $b-a$ bits its coefficient stays one. Summing over its own bits gives one modulo two. Thus at least $2^(b-a)$ inputs work. #endpf

#result[
  #title[Theorem 2.] If $r>=4$ and $P$ is the largest power of two at most $r$, then @window holds with $dim L >= P+min(r-P,2P-r)$. In particular there is a nonempty even subgraph of weight $P$ or $2P$.
]

_Proof._ For any graph $J$ put $D(J)=sum_v floor(d_J(v)/2)=|E(J)|-o(J)/2$, where $o(J)$ counts odd-degree vertices. Even subgraphs have at most $D(J)$ edges. Since $floor(k/2)<=k-2$ for $k>=3$, we have $D(G)<=2r-2$.

Delete $s=max(0,2r-3P)$ edges. Repeatedly remove an entire simple cycle if affordable, otherwise remove a consecutive arc of the required size and stop. A cycle is always available while needed, since $s<r$ and each deletion lowers cycle rank by at most one, even if the graph disconnects. Only the last arc can change degree parity, at most at its ends. Hence the remaining graph $J$ satisfies
$ D(J) <= D(G)-s+1 <= 2r-1-s <= 3P-1. $
Extend its cycle space by zeros on deleted edges. This gives dimension at least $r-s=P+min(r-P,2P-r)$. Apply Lemma 1 with $s=0$ equations. #endpf

Since $r>=n/2+1$, the only smaller rank possible is three, giving $K_4$ and a four-cycle. For disconnected input apply the result in any component.

#pagebreak()
= 3. Retaining more dimensions

When $r$ is itself a power of two, Theorem 2 guarantees no surplus. We now choose $P$ more flexibly. Let $M$ be a positive even integer with $2M<3P$.

#result[
  #title[Proposition 3.] There is a subspace of $C(G)$ of maximum weight less than $3P$ and dimension at least
  $ min(r, ((3P-M)(3P-2M))/(4r)) - (8r/M+1). $ <dim>
  If $D(G)<3P$, the whole cycle space works.
]

== Splitting a marked tree

Take a spanning tree. Replace each of the $r$ remaining edges by two marked leaf edges at its endpoints, recording the pairing. This tree has $n-1+2r<=4r$ edges. Partition its edges into connected pieces of at most $M$ edges, each with at least $M/2$ except possibly one. Process a rooted tree from the bottom up. Each child passes up fewer than $M/2$ edges, plus its parent edge. At a vertex, combine these branches until the first time the total reaches $M/2$, then output that piece and restart. At the root output any remaining edges. There are $h<=8r/M+1$ pieces.

Give a shared vertex a separate copy in each piece. Charge piece $i$ the sum $w_i$ of the floors of half the degrees of its vertex copies, counting marked edges in those degrees. The new leaves cost zero. Thus $0<=w_i<=M$ and
$ W_0=sum_i w_i <= D(G) <= 2r-2. $
Splitting an even degree into two odd degrees can make the first inequality strict.

== Recovering a subspace

Use the pieces as vertices of an auxiliary multigraph, with one edge for each pair of marked leaves. Loops are allowed. Retain any subset of the pieces, of cost $W$, with $e$ auxiliary edges having both ends retained. In the retained pieces remove all marked leaves and restore precisely these $e$ original edges between the corresponding copies. Each retained piece before restoration is a tree, possibly a single vertex. If there are $h'$ retained pieces and the restored graph has $b$ components, its cycle rank is $e-h'+b>=e-h$.

Every even subgraph has weight at most $W$, since the degree of each copy has only decreased from its degree with markers. Identifying copies adds even degrees. The edges still have distinct original identities, so the map to $C(G)$ is linear, injective and weight preserving. It need not preserve simple cycles.

#pagebreak()
= 4. Trimming the cost and counting

_Proof of Proposition 3, continued._ If $W_0<3P$, retain every piece. This gives dimension at least $r-h$ in the projected space. The full space is justified by the original degree bound only when $D(G)<3P$.

Otherwise, while $W>=3P$, delete a positive-cost piece of cost $a$ incident with at most $2e a/W$ surviving auxiliary edges. Such a piece exists by summing incidences, counting a loop once. The new auxiliary edge count satisfies
$ e' >= e(1-2a/W) >= e ((W-a)(W-a-M))/(W(W-M)). $
Indeed the two factors differ by $a(M-a)/(W(W-M))>=0$. The rightmost factors telescope. At the first $W<3P$ we have $W>=3P-M$, so
$ e >= r ((3P-M)(3P-2M))/(W_0(W_0-M)) >= ((3P-M)(3P-2M))/(4r). $
The bound $e-h$ now proves @dim. #endpf

#title[Corollary 4 (explicit version).] For $r>=16896$, take the largest dyadic $P$ with $33P/32<=r$. There is a subspace satisfying @window of dimension at least $65P/64$.

_Proof._ We have $P>=16384$ and $r<33P/16$. If $D(G)<3P$, use $r>=33P/32$. Otherwise $r>=(3P+2)/2$. With $M=512$, retaining every piece when $W_0<3P$ gives dimension at least $63r/64-1>65P/64$. When trimming is required the dimension divided by $P$ is at least
$ ((3-1/32)(3-1/16))/(33/4) - 33/1024 - 1/16384 = 554063/540672 > 65/64. $
 #endpf

#title[Corollary 5 (asymptotic version).] Put $alpha=(1+sqrt(10))/4$. For every fixed $0<beta<1-1/alpha$ and all sufficiently large $r$, one can take $dim L>=P+beta r$ in @window for the largest dyadic $P<=r/alpha$.

_Proof._ Choose $M=2 ceil(sqrt(r))$. For $x=r/P in [alpha,2 alpha)$, @dim gives
$ (dim L-P)/r >= min(1-1/x,9/(4x^2)-1/x)-O(r^(-1/2)). $
The first function increases and the second decreases on this interval. Their values at the left and right endpoints respectively are both $1-1/alpha$. #endpf

With surplus $s=dim L-P$, Lemma 1 gives at least $2^(s+1)-1$ edge sets of weight $P$ or $2P$. After imposing $j<=s$ homogeneous conditions, the count in $L$ is odd and at least $2^(s-j+1)-1$. This includes avoiding any $j$ prescribed edges. The parity assertion concerns the chosen space $L$.

#pagebreak()
= 5. What the weight test cannot see

For a nonempty even set $x$, let $J_x$ have just its edges and their endpoints. The support is a simple cycle exactly when $dim C(J_x)=1$. Indeed, a decomposition into two or more cycles supplies independent vectors. For a chosen $f in x$,
$ |{y in C(G): y subset.eq x, f in y}| = 2^(dim C(J_x)-1). $
Here containment refers to supports. The count is odd precisely for a simple cycle. It must be taken in the full cycle space. In a cubic graph, $dim C(J_x)$ is exactly the number of cycles in the support.

== An example with degree-two vertices

Use a relabelling of Exoo's seven-vertex graph [5, 6]. Its edges are
$ a c, c d, d a, b e, e f, f b, d f, c p, p e. $

#let piece() = box(width: 192pt, height: 79pt, {
  let pts = ((12,39), (55,13), (55,65), (96,13), (137,13), (137,65), (180,39))
  let names = ("a","c","d","p","e","f","b")
  for (i,j) in ((0,1),(1,2),(2,0),(4,5),(5,6),(6,4),(2,5),(1,3),(3,4)) {
    let (x,y)=pts.at(i)
    let (u,v)=pts.at(j)
    place(top+left, dx:x*1pt, dy:y*1pt, line(end: ((u - x)*1pt,(v - y)*1pt), stroke: 0.95pt+ink))
  }
  for (i,pt) in pts.enumerate() {
    let (x,y)=pt
    place(top+left, dx:x*1pt - 2.6pt, dy:y*1pt - 2.6pt, circle(radius: 2.6pt, fill: if i in (0,3,6) {accent} else {ink}))
    place(top+left, dx:(x + (if i==0 {-11} else if i==6 {6} else {-2}))*1pt, dy:(y + (if y==13 {-12} else if y==65 {5} else {-4}))*1pt, text(size:10pt,style:"italic", names.at(i)))
  }
})
#align(center)[#piece() #v(3pt) #small[Figure 1. The two triangles are joined by paths of lengths one and two.]]

The internal cycles have lengths $3,5,6,7$. A cycle meeting both triangles uses both connections and one or two steps in each triangle. An $a$–$b$ path uses just one connection, giving all lengths from 3 to 6.

Join two vertices $u,v$ by $k>=3$ internally disjoint branches. Each branch consists of two fresh copies, with extra edges $u a_L,b_L a_R,b_R v$. The graph is simple and two-connected. Each piece contains a spanning seven-cycle, and the remaining branches reconnect the two sides of any link lost on deleting a vertex. Deleting a common endpoint leaves every branch attached to the other one. The vertices $p$ have degree two. Each branch gives lengths 9 through 15. A cycle outside the pieces uses exactly two branches, so has length 18 through 30. No simple cycle has power-of-two length.

Here $n=14k+2$, $m=21k$, $r=7k-1$, and $D(G)=14k+2 floor(k/2)$. For a power $P>=16384$, take $k=floor(P/6)$. Then $r>=33P/32$ and $D(G)<=15k<3P$. Lemma 1 applies to the full space with linear surplus, yet every even set of weight $P$ or $2P$ requires at least $ceil(P/30)$ cycles. The example fails the minimum-degree hypothesis of Theorem 2.

#pagebreak()
= 6. Cancellation at minimum degree three

The next result addresses a different limitation. It shows that even the presence of many simple cycles can escape all low-degree parity tests. This applies at two non-Hamiltonian lengths. For comparison, Smith's parity theorem and Thomason's extension [7] concern Hamilton cycles through a given edge.

#result[
  #title[Theorem 6.] Let $g>=3$ be an integer, $t=2^g$, and let $h>=t$ be a power of two. Put $B=10t+5$ and $P=4t h$. There is a connected cubic bipartite simple graph of order $n=B h$ and girth at least $g$ with both of the following properties.

  + Each of the lengths $P$ and $2P$ occurs on at least $2^h$ simple cycles.
  + For any $ℓ>B$, after imposing any $j$ affine binary equations on the edge indicators, the number of simple $ℓ$-cycles satisfying them is divisible by $2^(max(0,ceil(ℓ/B)-j))$.
]

== A three-terminal graph

Begin with a cycle of length $5t$ labelled modulo $5t$. Join a new vertex $v$ to the three even positions $a=0$, $c=t$, $b=2t+2$. Join a new vertex $w$ to their translates by $t/2+1$, all odd. The six positions are cyclically separated by at least $t/2-1>=g$. Thus the graph is bipartite of girth at least $g$. Each shore has $5t/2-3$ degree-two vertices.

Complete the degrees by a matching between these two sets, maintaining girth at least $g$. Match any free opposite pair at distance at least $g-1$. If no such pair remains but free vertices $x,y$ on opposite shores still exist, each shore has at most $R=3 dot 2^(g-2)-2$ free vertices, by the subcubic ball bound of radius $g-2$. There are at least $5t/2-3-R>2R$ matching edges. Pick one $u z$ with both endpoints outside both balls about $x,y$, naming $u$ on the shore of $x$. Replace $u z$ by $x z,u y$.

A cycle using just one new edge has length at least $g$ by distance. If it uses both, its old segments either pair $x$ with $u$ and $y$ with $z$ (both far), or pair $x$ with $y$ and $u$ with $z$. In the latter case the old $u$–$z$ segment has length at least $g-1$ after deletion. Each step increases the matching size and creates no parallel edge.

Delete $v$ from the resulting graph to obtain $W$. Its three terminals $a,c,b$ have pairwise distance at least $g-2$, by adding back the two edges through $v$. The original cycle ensures connectivity.

#pagebreak()
= 7. Simple cycles on the two scales

Take two copies of $W$. For each $i in {a,c,b}$, join the two copies of $i$ through a new two-valent vertex $p_i$. This block has $B=2(5t+1)+3$ vertices. Its three ports $p_i$ lie on the same shore. A cycle using both copies crosses twice by cut parity. It includes two terminal paths and four port edges, so has length at least $2g$. Any path between distinct ports has length at least $g$.

Replace each vertex of the bipartite prism $C_(h/2) □ K_2$ by a fresh block. Here the square denotes the Cartesian product. Fix a Hamilton cycle of the prism (run down one rail and back up the other). Its two incident edges at each vertex use ports $p_a,p_b$. Its remaining edge uses $p_c$. Choose opposite colorings on neighboring blocks. The resulting graph is simple, connected, cubic and bipartite. A cycle meeting multiple blocks uses exactly two external edges at each visited block, by cut parity. Thus it visits each block once and has length at least $g$.

== Exact lengths

Follow the fixed Hamilton cycle. Inside each block use a $p_a$–$p_b$ path. Count one external edge per block. Following one old cycle arc gives costs $2t+5$ and $3t+1$. Going through $p_c$ changes copies. The two arcs have choices $t,4t$ and $t+2,4t-2$, respectively. Add five for the port edges and the external edge. In particular costs $5t+3$, $5t+7$ and $8t+3$ occur.

For total $P$, pair the $h$ blocks arbitrarily. Assign $4h/t$ pairs the costs $(2t+5,5t+3)$ and the remaining pairs $(3t+1,5t+7)$. This is possible since $t>=8$. The sum is $(h/2)(8t+8)-(4h/t)t=4t h$. For $2P$, use $5t+3$ on $h/t$ blocks and $8t+3$ elsewhere. The sum is $h(8t+3)-(h/t)3t=8t h$. All chosen paths have disjoint interiors.

== The parity calculation

A cycle of length $ℓ>B$ visits $q>=ceil(ℓ/B)$ blocks. In each visited block, exchanging the copies of $W$ fixes all ports and changes the chosen internal edge at each active port. These independent involutions give an orbit of $2^q$ distinct undirected cycles. In particular each cycle just constructed has $2^h$ images.

On an orbit each edge indicator is constant, a switch bit, or its complement. The $j$ affine constraints pull back to an affine system on $q$ bits. Its solution count is zero or $2^(q-rho)$ for rank $rho<=j$. Summing over the orbits proves Theorem 6. #endpf

#pagebreak()
= 8. What remains after imposing constraints

In Theorem 6 the cycle rank is $r=n/2+1$, and $P<r<2P$. Since $t>=8$, we have $n<3P$. Every even subgraph in a cubic graph has weight at most $n$, so the full cycle space satisfies @window. In particular, let
$ k=ceil(P/B), quad s=r-P. $
Here $s>=k$. Impose any $j<k$ homogeneous binary linear equations. Lemma 1 gives an odd number of nonempty even subgraphs of weight $P$ or $2P$. Theorem 6 gives an even number of simple cycles at each weight. Thus an odd number of the qualifying edge sets have disconnected support.

In fact, at least $2^(k-j)-1$ such disconnected sets remain. Include the empty set with them and work in coordinates on the constrained cycle space of dimension $b>=r-j$. The indicator of all multiples of $P$ has degree at most $P-1$. Its sum against any polynomial of degree less than $k-j$ is zero modulo two since $P-1+k-j<=b-1$. The same holds for the indicator of simple cycles of length $P$ or $2P$. To see this, extend coordinate functionals to the full edge space and expand in monomials. Each monomial prescribes fewer than $k-j$ extra edges, so Theorem 6 applies with fewer than $k$ constraints in total.

The sum of these two indicators over $F_2$ selects exactly the disconnected sets and zero. A function orthogonal to every monomial of degree less than $k-j$ has multilinear degree at most $b-(k-j)$. Indeed, for a highest-degree term of larger degree, multiplying by the product of its missing variables would give a unique full-degree term and hence an odd sum. The support bound from Lemma 1 now gives the assertion.

#result[
  #title[Scope.] For fixed $g$ the divisibility exponent before constraints grows linearly in $n$. Taking $h=t$ instead gives girth at least $(log_2 n-log_2 11)/2$, since $n<=11t^2$. These graphs contain many power-of-two cycles. They show why seeking an odd count through a specified edge can fail at both target lengths. A proof of the conjecture may use other lengths, global minimality or information beyond these parity tests.
]

== Verification and disclosure

The proofs are combinatorial. The accompanying scripts check selected examples, arithmetic and a graph construction. No exhaustive search or computer verification of the general theorems is assumed. OpenAI Codex assisted with the mathematics, literature search, drafting and checks. This manuscript is open for independent review. No priority claim is made.

#pagebreak()
= References and context

#let cite(n, body) = block(width: 100%, below: 11pt)[#grid(columns:(20pt, 1fr), [#title[\[#n\]]], body)]
#cite(1)[T. Bloom (ed.). _Erdős Problems, problem 64._ #link("https://www.erdosproblems.com/64")[Problem statement]. For a recent discussion see G. Ducoffe and B. Dumitru, _Towards a more structured search for Erdős–Gyárfás counter-examples_, #link("https://arxiv.org/abs/2609.28594")[arXiv:2609.28594] (2026).]
#cite(2)[J. Simonis. Restrictions on the weight distribution of binary linear codes imposed by the structure of Reed–Muller codes. _IEEE Transactions on Information Theory_ *40* (1994), 194–196. #link("https://doi.org/10.1109/18.272480")[doi:10.1109/18.272480].]
#cite(3)[R. M. Wilson. A lemma on polynomials modulo $p^m$ and applications to coding theory. _Discrete Mathematics_ *306* (2006), 3154–3165. #link("https://doi.org/10.1016/j.disc.2004.10.030")[doi:10.1016/j.disc.2004.10.030].]
#cite(4)[P. L. Clark, A. Forrow and J. R. Schmitt. Warning’s Second Theorem with restricted variables. _Combinatorica_ *37* (2017), 397–417. #link("https://doi.org/10.1007/s00493-015-3267-8")[doi:10.1007/s00493-015-3267-8]. See the #link("https://community.middlebury.edu/~jschmitt/papers/Clark-Forrow-Schmitt_March_3_2015.pdf")[authors’ manuscript], Theorems 4.2 and 4.4, for the results on group sums.]
#cite(5)[G. Exoo. Three graphs and the Erdős–Gyárfás conjecture. #link("https://arxiv.org/abs/1403.5636")[arXiv:1403.5636] (2014).]
#cite(6)[D. Garcia. Small graphs without power-of-two cycles. #link("https://arxiv.org/abs/2609.04686")[arXiv:2609.04686] (2026). See §3 for the spectra and the three-port substitution argument.]
#cite(7)[A. G. Thomason. Parity of cycles containing specified edges. _Annals of Discrete Mathematics_ *3* (1978), 259–268. #link("https://doi.org/10.1016/S0304-0208(08)73033-0")[doi:10.1016/S0304-0208(08)73033-0].]
#cite(8)[F. Ma. The Erdős–Gyárfás conjecture for graphs of large girth. #link("https://arxiv.org/abs/2612.42014")[arXiv:2612.42014] (2026).]

#small[The large-girth result announced in \[8\] gives existence in a restricted class. Our high-girth examples in Theorem 6 give explicit counts on affine slices of particular graphs. We use no assertion from \[8\] in the proofs.]
