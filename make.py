from search import board
p=(6,9,2,10,5,3,4,7,1,8)
pts=sorted((10+x,10+y) for x,y in board(p))
s=open('Mirror.lean').read().split('-- Example')[0]
open('Mirror.lean','w').write(s+'-- Example\ndef dots : Finset P := {'+','.join(map(str,pts))+'}\n'+"""
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000
theorem sharp : Valid 10 dots ∧ dots.card = 40 := by
  unfold Valid
  decide +kernel

theorem optimum : (∃ s, Valid 10 s ∧ s.card = 40) ∧
    ∀ s, Valid 10 s → s.card ≤ 40 :=
  ⟨⟨dots,sharp⟩,fun _ h => upper (by decide) h⟩

#print axioms upper
#print axioms optimum
end Mirror
""")
