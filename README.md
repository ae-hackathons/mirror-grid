# Mirror Grid

> **Indago · Hosted review**
>
> Indago formally verified Theorem 1 in the original paper and rated it “needs work”. The second review ended with 21 claims unchecked. The updated files include the gallery input and clarify the table and build steps.
>
> [Revision 2 on Indago](https://indago.ae.studio/submissions/cf384b17-116b-41ad-8f07-b9bd202e738e) · [Original report](https://indago.ae.studio/submissions/d68f41fe-9d9f-4bc2-ae74-f0def5c5c7f3) (AE Studio sign-in) · [Revision and verification record](INDAGO.md)

**Formal proof in Lean 4**

[Slides 10–11](talk.pdf#page=10) explain the proof and show the Lean code for the main steps. The appendix speaker notes contain the full source. The [Lean project](lean-proof.zip) includes the source files, build instructions and verification log. The same ZIP is attached to the PDF.

[Open the puzzle](https://ae-hackathons.github.io/mirror-grid/) · [Paper](paper.pdf) · [Lean proof](Mirror.lean) · [Talk](talk.pdf)

![40-dot mirror puzzle](cover.png)

Can you place a set of landmarks so that any three form a triangle, even when each new point brings its mirror images? On a 21 × 21 board the exact answer is **40** with both axial mirrors required.

## Try it

Open index.html in a browser after extracting the folder. No server or package installation is needed. Click **Try the center** on the opening board. Its 20 opposite pairs now form 20 bad triples. Undo and choose **Next optimum** to see other arrangements. All 172 layouts are stored locally. On a small screen, start with 7 × 7.

## What we established

[Mirror.upper](Mirror.lean) proves a ceiling of 2n − 2 for every odd side n ≥ 3. If the middle column is empty, count the remaining columns. If it contains a noncentral point, two rows have just one dot each. A marked center forces a singleton. [Mirror.optimum](Mirror.lean) verifies a 40-point example and the ceiling together. Lean checks the box, both reflections and every distinct triple by integer determinants.

[Flammenkamp](https://wwwhomes.uni-bielefeld.de/achim/no3in/symmetry_remarks.html) already rules out 2n in this symmetry class. Our project gives the sharper counting argument, a formal optimum and a reproducible census. The general [no-three-in-line problem](https://mathworld.wolfram.com/No-Three-in-a-LineProblem.html) has no mirror requirement. We make no claim of publication priority or an unrestricted record.

## Reproduce

Use Python 3.10+ from this directory for the independent slope check. For Lean, install Lean 4.19.0 with Lake. Initial setup requires network access for Mathlib. Kernel evaluation of the witness can take several minutes.

```sh
python3 -B test.py
lake update
lake exe cache get
lake env lean Mirror.lean
```

Compare [experiment.txt](experiment.txt) and [lean.txt](lean.txt). The recorded runs used the same pinned toolchain with prebuilt Mathlib on LEAN_PATH. The proof requires neither the gallery nor the enumeration. The optional script make.py regenerates the example section of Mirror.lean from its quadrant permutation. Run it only on a working copy.

### Rebuild the census

[points.txt](points.txt) contains the coordinate stream from the C++ enumeration. The gallery converter can run on this file on its own, even in a fresh working directory.

The [paper](paper.pdf) proves the two permutation cases. The columns in [counts.txt](counts.txt) are side, layouts with empty axes, layouts with both axes occupied. Axis labels are fixed. Each placement is already invariant under both reflections. Transposes count separately when distinct. The two implementations agree on every row. They check the census computationally. Lean checks the general bound and one extremal witness.

```sh
python3 -B classify.py 13 > python-counts.txt
diff counts.txt python-counts.txt
c++ -O3 -std=c++17 independent.cpp -o enumerate
./enumerate 13 > cpp-counts.txt 2> regenerated-points.txt
diff counts.txt cpp-counts.txt
diff points.txt regenerated-points.txt
python3 -B gallery.py < points.txt > rebuilt.js
diff gallery.js rebuilt.js
```

The Python search can take several minutes. The small exploratory search in search.py considers only the empty-axis case. Its first ten examples are in census.txt. The full gallery includes both cases.

## Present

Use [the editable PowerPoint](talk.pptx), [speaker notes](TALK.md) and [submission copy](SUBMISSION.md). The PDF manuscript is built from [paper.tex](paper.tex) with two runs of pdflatex. For hosting, serve this directory as a static site. No backend is needed.

Tiago de Gaspari · AIAF Hackathons. Codex assisted with proofs, implementation, testing and presentation.
