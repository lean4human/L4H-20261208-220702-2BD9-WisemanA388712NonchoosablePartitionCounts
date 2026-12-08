# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gus Wiseman’s conjecture on nonchoosable and nonsuperdiagonal partitions (OEIS A388712)

## Original statement

    For every pair of nonnegative integers $n$ and $k$, consider the partitions of $n$ into exactly $k$ parts. Is the number whose initial intervals have no system of distinct representatives equal to the number whose increasing list of parts is nonsuperdiagonal?

## Source or original work

    Gus Wiseman, OEIS A388712, Name and Comments. Wiseman added the conjecture in revision 2 on September 24, 2025. It appears unchanged in revision 5, approved on September 25, 2025.

## Definitions and assumptions

    An integer partition has positive parts with sum $n$, counted with multiplicity. For each occurrence of a part $x$, its initial interval is $\{1,\ldots,x\}$. A system of distinct representatives chooses one element from each interval, with different choices for distinct occurrences. Write the parts in weakly increasing order $y_1\le\cdots\le y_k$. This list is superdiagonal if $y_i\ge i$ for every $1\le i\le k$. The empty partition of zero has a system of distinct representatives and satisfies the superdiagonal condition vacuously.
