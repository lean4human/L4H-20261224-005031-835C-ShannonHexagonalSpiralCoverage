# Does Shannon’s hexagonal spiral contain every integer greater than one?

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Does the hexagonal spiral starting at two reach every integer above one?

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A396/A396357.seq

Paper 6b2bbb9748baa47a9b8b4840 / 3 / root

SHA-256: e2ed300bfcdc217d4fd6fd64812c895963170cca0b0f7feba345654c8df85089

Scott R. Shannon, OEIS A396357, revision thirty, lines five to seven, covering conjecture for the spiral starting at two. The spiral is drawn on lines eleven to thirty.

%N A396357 a(1) = 2; for n > 1, a(n) is the smallest unused number placed on a hexagon spiral that has a common factor with any earlier term that is adjacent to it on the spiral.
%C A396357 A variation of A396013 and A397219 on a hexagonal spiral.
%C A396357 It is conjectured that every number greater than 1 appears.
