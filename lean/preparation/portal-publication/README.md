# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Algebraicity of generating functions for permutations sortable by two-parameter stacks

## Original statement

    Let $a_{r,s}(n)$ be the number of permutations of length $n$ sortable by an $(r,s)$-stack. Is the ordinary generating function
    $$F_{r,s}(x)=\sum_{n\ge 0} a_{r,s}(n)x^n$$
    algebraic for every pair of positive integers $r,s$? Equivalently, does each such pair admit a nonzero polynomial $P_{r,s}(x,y)\in\mathbb{Q}[x,y]$ satisfying $P_{r,s}(x,F_{r,s}(x))=0$ in $\mathbb{Q}[[x]]$?

## Source or original work

    Vincent Vatter, An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting. Second arXiv version, 2026. Section Five, Question Five dot Twelve, printed page twenty-seven.

## Definitions and assumptions

    The stack and output start empty. An $(r,s)$-stack can move the next unread entry to any of its first $r$ insertion positions, counted from the top. It can also remove any of its first $s$ entries and append it to the output. A permutation of $\{1,\ldots,n\}$ is sortable if some finite sequence of these moves consumes the entire input, empties the stack and produces $1,2,\ldots,n$. Each sortable permutation is counted once. The empty permutation gives $a_{r,s}(0)=1$.
