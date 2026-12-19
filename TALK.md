# Mirror Grid

Five-minute talk. Open index.html and talk.pdf before presenting.

## 1. Mirror Grid

How many dots fit if every move has two mirrors?

Tiago de Gaspari   /   AIAF Hackathons



Imagine placing landmarks for a camera. Three dots on a line make a flat triangle. Can we avoid every flat triangle while keeping the whole pattern symmetric?

Mirror.lean, Mirror.upper and Mirror.optimum

paper.pdf, Sections 1–4

## 2. One straight line spoils the board

Every three dots must make a triangle

Horizontal, vertical and diagonal lines all count. So does a line that rises just one square as it crosses ten.

We added a design constraint. Every dot must have a twin across each of the two middle lines.

Explain that symmetry creates a group of four unless a dot sits on a mirror. A camera example motivates the question. Avoiding exact alignment alone does not guarantee accurate measurements.

https://wwwhomes.uni-bielefeld.de/achim/no3in/symmetry_remarks.html

Mirror.lean, Mirror.upper and Mirror.optimum

paper.pdf, Sections 1–4

## 3. Try to add one more dot

40 dots on 21 × 21

Each dot has three partners. The pale strips mark the two mirrors.

Open the demo. Can you add one dot at the center?

Leave the board on the opening layout. Ask for a show of hands. Click Try the center. The same experiment works if the demo is offline.

index.html, default layout

Mirror.lean, dots

## 4. The center creates 20 bad triples

Every opposite pair lines up

Choose any dot and reflect it twice. Its opposite lies exactly across the center.

If the center is occupied, it has to be the only dot.

Undo to restore the solution. The screenshot captures the failed move. The count of 20 follows because each of the 40 dots has one opposite and the original layout had no bad triple.

index.html, center move

Mirror.lean, Mirror.upper and Mirror.optimum

paper.pdf, Sections 1–4

## 5. Why can’t we fit 41 somewhere else?

21 rows × 2 dots = 42 at most

Three in a row would break the rule. That gives 42 slots before we use the mirrors.

If the middle column stays empty, only 20 columns can hold dots. Two per column gives 40.

Point out that 42 is only an upper bound from counting. We still have to consider putting dots on the middle column away from the center.

Mirror.lean, Mirror.upper and Mirror.optimum

paper.pdf, Sections 1–4

## 6. A full middle column costs two slots

42 − 2 = 40

A dot in the middle column brings a partner in a different row. Each of those two rows can hold only that one dot.

A second dot in either row would bring its mirror and make three. So 40 is the limit in both cases.

The same proof works for every odd grid of side n at least three. We get at most twice the side length minus two. The picture already reaches that bound for 21.

Mirror.lean, Mirror.upper and Mirror.optimum

paper.pdf, Sections 1–4

## 7. How did we find the patterns?

Search one corner of the grid

At the limit, each distance from the vertical mirror pairs with one distance from the horizontal mirror. Try these pairings in order.

As soon as three dots line up, abandon that choice. Adding more dots can never fix it.

There are two searches. If the axes are empty we pair distances one to ten. If both are occupied, include zero on each axis, keeping the origin empty. Two independent programs count the results.

classify.py

independent.cpp

paper.pdf, Section 2

## 8. What did the checks establish?

20 optimal layouts on the 21 × 21 board

Two programs agree on the count. Lean, a mathematical proof checker, verifies the ceiling and all 9,880 triples in one 40-dot layout.

The gallery contains 172 optimal layouts across 13 odd sizes. The counts are separate from the Lean proof.

We count transposed layouts separately when they differ. Codex helped find the argument, write the searches and formalize the proof. Open Next optimum and point out that some boards use both axes.

counts.txt

independent.txt

experiment.txt

lean.txt

## 9. A design rule changes what fits

Two mirrors force a tighter limit

Counting rows alone allowed 42. The symmetry rule brings the ceiling down to 40 and a real layout reaches it.

Try a different grid size. Can you predict when you will have to use the middle lines?

At 23 and 27 every optimal layout in the census uses both middle lines. The general no-three-in-line question without mirror constraints remains separate.

counts.txt

Mirror.lean, Mirror.upper and Mirror.optimum

paper.pdf, Sections 1–4

## Formal proof in Lean 4

[Slides 10–11](talk.pdf#page=10) explain the proof and show the Lean code for the main steps. The appendix speaker notes contain the full source. The [Lean project](lean-proof.zip) includes the source files, build instructions and verification log. The same ZIP is attached to the PDF.

### 10. The mirrors cost two positions

An empty middle column leaves 2k columns with at most two dots each. Otherwise, a dot off center in that column forces two rows with only one dot each. Any extra dot in either row would bring its reflection and form a triple.

A dot at the center rules out every other dot because both reflections together create its opposite. The opening lines below set up the count and split on the middle column.

### 11. The 21 by 21 optimum

Lean checks the explicit set of dots against the grid limits, both reflections and the determinant test for every triple. The general upper bound with k = 10 then rules out any larger set.

The construction and upper bound certify the optimum. The independent census of layouts is a separate computation.
