# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bounds on the minimum number of distinct circumradii in general position

## Original statement

    Let $h(n)$ be the minimum number of distinct circumradii determined by an $n$-point set in the Euclidean plane in general position. There is an absolute constant $C>0$ such that for every integer $n\ge 5$,
    $$
    \left\lfloor \frac n2\right\rfloor \le h(n) \le n^2 \exp\!\bigl(C\sqrt{\log n}\bigr).
    $$
    Here $\log$ is the natural logarithm. The lower bound holds for every admissible set. For each size, some admissible set has at most the stated upper bound.

## Source or original work

    Craig Vander Galien, Small Values of the Minimum Number of Distinct Circumradii, PDF version 1.0.3 (2026), page 1, equation (1), and Section 6, page 10. The bounds address the quantity in Erdős Problem 831.

## Definitions and assumptions

    The set $P\subseteq\mathbb{R}^2$ consists of $n$ distinct points. General position means that no three points of $P$ are collinear and no four points of $P$ are concyclic. Each three-point subset $T$ has a unique circumcircle with radius $R(T)$. The count for $P$ is $\left|\{R(T): T\subseteq P,\ |T|=3\}\right|$, so equal radii from different triples contribute just once.
