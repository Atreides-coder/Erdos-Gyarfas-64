# Review guide · Power-of-two weights in graph cycle spaces

[PDF](paper.pdf) · [Editable manuscript](paper.typ)

The draft concerns **even edge sets**. Their components can be disjoint, and a connected even graph can have vertices of degree four. A proof of Erdős problem 64 would need a single simple cycle.

## Specific questions for reviewers

1. **Theorem 2.** Does removing cycles and then at most one arc give the strict weight cutoff even when the residual graph is disconnected?
2. **Proposition 3 and Corollaries 4–5.** Check the projection of the split vertices, the cost charged to a loop in the auxiliary graph, and the two endpoints of the optimization in Corollary 5.
3. **Theorem 6.** Check the matching switch at the end of Section 6, the five path costs used in Section 7, and whether every affine condition on edge indicators restricts to an affine condition on every orbit.
4. **Section 8.** Check the parity and lower bound for disconnected supports on the same homogeneous slice. Are there earlier cycle-code or graph-theoretic results implying the dimension bounds or the two-scale cancellation example?

### A proof correction made before review

The initial total cost of the pieces can be strictly below the original cost. A draft inference replacing the entire projected subspace by the full cycle space in this case was invalid. For example, take the square of a cycle of order 3P/2 for the explicit large-rank scale. It is 4-regular and the full edge set has weight 3P. Splitting a degree-four vertex into degrees one and three lowers its cost by one. This happens on a path spanning tree rooted at the last vertex if the first group combines 85 tree edges with the 171 marked leaves at vertices 0 through 84, before adding the leaves at 85.

Section 4 retains the projected space if the split cost is below 3P but the original cost is not. Its dimension is at least the original cycle rank minus the number of pieces. The numerical check of this case is in [check_weights.py](../../verification/check_weights.py).

## Prior-art screen · 31 December 2026

This was a targeted mathematical literature search, not a similarity score or an exhaustive priority determination. Searches covered binary codeword weights modulo powers of two, Reed–Muller weight bounds, subsequence sums, even subgraphs, unions of cycles, and counts of cycles through specified edges. Exact scope matters.

| Topic | Source and boundary |
| --- | --- |
| Weight residues and support size | [Simonis (1994)](https://doi.org/10.1109/18.272480) and [Wilson (2006)](https://doi.org/10.1016/j.disc.2004.10.030) give precedents for Lemma 1. The manuscript uses elementary binary arguments here. No novelty is claimed for that lemma. |
| Lower bound on a nonempty affine slice | [Clark, Forrow and Schmitt, Section 4.1](https://community.middlebury.edu/~jschmitt/papers/Clark-Forrow-Schmitt_March_3_2015.pdf) records Olson's and other authors' group-sum theorems. Section 1 spells out the reduction. |
| Vertex replacement | [Exoo](https://arxiv.org/abs/1403.5636) and [Garcia, Section 3](https://arxiv.org/abs/2609.04686) precede the seven-vertex piece and its path spectra. Garcia's labels (u,v,w,a,b,c,d) correspond to (p,a,b,d,f,c,e) here. |
| Hamilton cycle parity | [Thomason (1978)](https://doi.org/10.1016/S0304-0208(08)73033-0) concerns Hamilton cycles. The two prescribed lengths in Theorem 6 are strictly below the graph order. |
| Nearby graph results | [Ducoffe and Dumitru](https://arxiv.org/abs/2609.28594) discuss structured counterexample searches. [Ma](https://arxiv.org/abs/2612.42014) announces a large-girth theorem. We do not rely on either preprint. |

The search did not identify an exact match for the graph-specific subspace dimension bound or the affine-slice construction. References to any such result are expressly welcome.

## Limits of the checks

- [check_weights.py](../../verification/check_weights.py) checks four small cycle spaces, constants, and the spectra of the example piece.
- [check_cycles.py](../../verification/check_cycles.py) constructs graphs for girth bounds 3 through 6, checks simplicity, connectivity, degree, bipartition and the girth lower bound, and walks actual cycles of both target lengths. It checks all 256 switches for the smallest example and selected switches for the others.
- The checks do not count all cycles in the large graphs, certify the general proofs, or establish priority. No formal proof or external referee report accompanies this draft.
