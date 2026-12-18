# Mirror Grid

## Description

Can you place 41 dots on a 21 × 21 grid without lining up three? Every move has to respect two mirrors. Try adding a dot at the center and see why it breaks 20 lines at once.

With Codex and Lean 4 we proved the exact answer is 40. Our upper bound covers every odd grid with these two mirrors. Two independent programs counted 172 optimal layouts across 13 grid sizes. Play with every layout and see the proof for yourself.

## Submission details

- Team — Tiago de Gaspari
- Category — Computational geometry or Other
- Cover — cover.png, 1600 × 900
- Demo — index.html, with style.css and gallery.js alongside it
- Presentation — talk.pptx or talk.pdf
- Evidence — Mirror.lean, lean.txt, paper.pdf and counts.txt

## Five-minute run

Spend one minute explaining the puzzle. On slide 3 open the demo, add the center, then undo. Show another optimum. Return to slides 4–6 for the counting proof. Finish with the 20 layouts and explain what Lean checked. Keep the offline PDF open in a second tab. This project concerns both mirror symmetries. The unrestricted puzzle is a different question.
