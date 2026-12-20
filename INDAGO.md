# Indago verification for Mirror Grid

## Revision 3

The second review ended with 21 claims unchecked. One reviewer could not start and two rulings failed. The report also identified a missing input during the independent gallery rerun. The [coordinate stream](points.txt) is now included, so gallery generation works in a fresh directory. The paper identifies the table columns and corresponding file rows, and includes an explicit Lean build command. The original formal result is unchanged.

## Revision 2

[Review on Indago](https://indago.ae.studio/submissions/cf384b17-116b-41ad-8f07-b9bd202e738e) (AE Studio sign-in).

The revised paper proves a positive angle bound for each fixed grid by taking the absolute determinant of two integer vectors. It defines admissibility, clarifies the use of both reflections and identifies the specific witness checked by Mirror.sharp. The Lean source is unchanged.

The [slope test](test.py) checks ten examples and 172 layouts. It now checks both published count files, all 13 odd side lengths, and the absence of empty-axis optima at sides 23 and 27. The Python and C++ enumerations independently reproduced the full table. Regenerating the gallery gave a byte-for-byte match. These are computations, separate from the formal upper bound.

The hosted verdict below applies to the original submission.

## Original revision

Checked [revision c74e6403](https://github.com/ae-hackathons/mirror-grid/tree/c74e640319e12dbb957df2c444039848475c1c0e) with Lean and Mathlib 4.19.0.

## Hosted review of the original submission

Indago formally verified Theorem 1, the upper bound of 2n − 2 points for odd n ≥ 3 with both reflections. It rated the paper “needs work”.

Both reviewers matched Theorem 1 to `Mirror.upper`. The audit flagged a nonblocking error about triangle angles on a fixed grid and left four claims unchecked, including the census total. The formal verdict applies to the upper bound.

[Read the Indago report](https://indago.ae.studio/submissions/d68f41fe-9d9f-4bc2-ae74-f0def5c5c7f3) (AE Studio sign-in).

## Original local kernel replay

Indago’s local Lean checker passed 5 theorem declarations in one module. No checked module had a kernel rejection. The theorem dependencies used only standard Lean axioms.

The local run used [Indago’s Check.lean](https://github.com/ae-hackathons/indago/blob/5411ece1c63b38e4ed3aba070a323145e93eec06/backend/proofaudit/checks/lean/Check.lean) on macOS. Each source was compiled in dependency order. The checker read the compiled modules as data and replayed the declarations in Lean’s kernel. This checks the formal statements as written. Establishing whether they capture the claims in the paper requires a separate review.

| Module | Theorem declarations |
|---|---:|
| [Mirror.lean](https://github.com/ae-hackathons/mirror-grid/blob/c74e640319e12dbb957df2c444039848475c1c0e/Mirror.lean) | 5 |
| **Total** | **5** |
