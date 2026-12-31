# Erdős–Gyárfás research notes

Research drafts on [Erdős problem 64](https://www.erdosproblems.com/64).
Does every nonempty finite simple graph of minimum degree at least three
contain a simple cycle of length a power of two?

This repository makes **no claim of a solution**. Each paper is proposed
in a separate pull request. Drafts may change in response to review.

## How to review

See the [open pull requests](https://github.com/Atreides-coder/Erdos-Gyarfas-64/pulls).
Comments on precise statements, proof gaps, counterexamples, and earlier
literature are welcome. Please cite a section or equation where possible.
A merged change records a revision and carries no certification of correctness.

## Preparation

The notes are prepared with substantial OpenAI Codex assistance in
mathematical exploration, drafting, literature searches and verification.
AI-assisted checks do not constitute independent expert review.

## Draft 01

**Power-of-two weights in graph cycle spaces** • [Read the paper (PDF)](papers/even-subgraphs/paper.pdf) · [Typst source](papers/even-subgraphs/paper.typ) · [Review guide and prior art](papers/even-subgraphs/REVIEW.md)

The manuscript proves a statement about the **total** number of edges in an
even subgraph. A second construction shows that exponentially many genuine
simple cycles can coexist with vanishing mod-two counts under linear constraints.
Neither statement settles the conjecture.

To reproduce the selected checks with standard Python 3.10 or later, run

```sh
python3 verification/check_weights.py
python3 verification/check_cycles.py
```

To typeset the manuscript with Typst 0.15, run

```sh
typst compile papers/even-subgraphs/paper.typ papers/even-subgraphs/paper.pdf
```
