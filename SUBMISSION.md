# Mirror Grid — Can You Place the 41st Dot?

## Description

Try to add one dot to a 21 × 21 grid. Keep the pattern symmetric across both middle lines and never let three dots line up. The center looks promising. Click it and you’ll break 20 lines at once.

Could a completely different layout fit 41? We used Codex and Lean 4 to prove that 40 is the limit. Explore 172 optimal layouts across 13 grid sizes and see how two mirrors change the answer.

Try it at https://ae-hackathons.github.io/mirror-grid/

## Submission details

- Team — Tiago de Gaspari
- Suggested category — Computational geometry, or Other if unavailable
- Tags — No-three-in-line, combinatorics, Lean 4, AI-assisted mathematics
- Repository — https://github.com/ae-hackathons/mirror-grid
- Live demo — https://ae-hackathons.github.io/mirror-grid/
- Public presentation — https://ae-hackathons.github.io/mirror-grid/talk.pdf
- Cover image — https://ae-hackathons.github.io/mirror-grid/cover.png (1600 × 900 PNG)
- Research paper — https://ae-hackathons.github.io/mirror-grid/paper.pdf
- Lean source — https://github.com/ae-hackathons/mirror-grid/blob/main/Mirror.lean
- Verification log — https://ae-hackathons.github.io/mirror-grid/lean.txt
- AI assistance — Codex helped develop the proof, write the code, run experiments and prepare the presentation. Lean 4 checked the formal theorem.

## Five-minute run

Spend one minute explaining the puzzle. On slide 3 open the demo, add the center, then undo. Show another optimum. Return to slides 4–6 for the counting proof. Finish with the 20 layouts and explain what Lean checked. Keep the offline PDF open in a second tab. This project concerns both mirror symmetries. The unrestricted puzzle is a different question.
