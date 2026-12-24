# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Shannon’s hexagonal spiral contain every integer greater than one?

## Original statement

    Use coordinates $(x,y)$ for hexagons, with the positive axes pointing east and northeast. The six neighbor steps in counterclockwise order are
    $$(0,1),\ (-1,1),\ (-1,0),\ (0,-1),\ (1,-1),\ (1,0).$$
    Start at $(0,0)$ with $a(1)=2$. For each $r=1,2,\ldots$, first visit $(r,1-r)$. From there take $r-1$ steps in the first direction above and $r$ steps in each of the remaining five directions in order. This lists the $6r$ cells of ring $r$.
    
    At each new cell write the least unused positive integer having greatest common divisor greater than $1$ with **each** already filled neighbor. The common factors may differ. Let $a(n)$ be the label at the $n$th visit, counting the center.
    
    Is it true that for every integer $v>1$ there is an index $n\ge 1$ with $a(n)=v$?

## Source or original work

    Scott R. Shannon stated the conjecture. Alienchisel recorded it in axial coordinates. In Open Math Agents, qixingyiguan proved existence and the occurrence of arbitrarily large multiples, crediting wzwzwz9394 for the first appearance idea. derek1403 linked the existence proof to the first step. The simultaneous neighborhood condition remains open.

## Definitions and assumptions

    Every earlier edge neighbor counts, including neighbors on an inner ring. The label $1$ is outside the requested range.
