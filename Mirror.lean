import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

namespace Mirror
abbrev P := ℕ × ℕ
def det (a b c : P) : ℤ :=
  ((b.1 : ℤ)-a.1)*((c.2 : ℤ)-a.2) - ((b.2 : ℤ)-a.2)*((c.1 : ℤ)-a.1)

def Valid (k : ℕ) (s : Finset P) : Prop :=
  (∀ a ∈ s, a.1 ≤ 2*k ∧ a.2 ≤ 2*k ∧ (2*k-a.1,a.2) ∈ s ∧ (a.1,2*k-a.2) ∈ s) ∧
  (∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s, a ≠ b → a ≠ c → b ≠ c → det a b c ≠ 0)

theorem cap {s : Finset P} {k : ℕ} (v : Valid k s) (f : P → ℕ)
    (line : ∀ a b c, f a = f b → f a = f c → det a b c = 0) (t : ℕ) :
    (s.filter (fun a => f a = t)).card ≤ 2 := by
  let F := s.filter (fun a => f a = t)
  by_cases h : F.card ≤ 1
  · exact h.trans (by decide)
  rw [Finset.card_le_one] at h
  push_neg at h
  obtain ⟨a,ha,b,hb,ne⟩ := h
  apply le_trans (b := ({a,b} : Finset P).card) _ Finset.card_le_two
  apply Finset.card_le_card
  intro c hc
  obtain ⟨i,j⟩ := Finset.mem_filter.mp ha
  obtain ⟨l,m⟩ := Finset.mem_filter.mp hb
  obtain ⟨r,q⟩ := Finset.mem_filter.mp hc
  by_contra h
  simp at h
  exact v.2 a i b l c r ne (Ne.symm h.1) (Ne.symm h.2)
    (line a b c (j.trans m.symm) (j.trans q.symm))

theorem count (s : Finset P) (f : P → ℕ) (t : Finset ℕ)
    (sub : ∀ a ∈ s, f a ∈ t) (b : ∀ i, (s.filter fun a => f a = i).card ≤ 2) :
    s.card ≤ t.card * 2 := by
  rw [Finset.card_eq_sum_card_fiberwise (f:=f) (t:=t) (fun _ h => sub _ h)]
  simpa using Finset.sum_le_sum (s:=t) (fun i _ => b i)

theorem upper {k : ℕ} (hk : 0 < k) {s : Finset P} (v : Valid k s) : s.card ≤ 4*k := by
  let t := Finset.range (2*k+1)
  have size : t.card = 2*k+1 := Finset.card_range _
  have mid : k ∈ t := Finset.mem_range.mpr (by omega)
  by_cases e : ∃ y, (k,y) ∈ s
  · obtain ⟨y,h⟩ := e
    have row (i) (hi : (k,i) ∈ s) (x) (hx : (x,i) ∈ s) : x = k := by
      have ⟨l,_,r,_⟩ := v.1 _ hx
      simp only at l r
      by_contra n
      apply v.2 _ hi _ hx _ r (by simp [Ne.symm n]) (by simp; omega) (by simp; omega)
      simp [det]
    by_cases hy : y = k
    · subst y
      have small : s.card ≤ 1 := by
        have only (a : P) (ha : a ∈ s) : a = (k,k) := by
          obtain ⟨x,z⟩ := a
          have ⟨l,u,r,_⟩ := v.1 _ ha
          have w := (v.1 _ r).2.2.2
          simp only at l u w
          by_contra n
          apply v.2 _ h _ ha _ w (Ne.symm n) (by simp at *; omega) (by simp at *; omega)
          unfold det
          simp only [Nat.cast_sub l,Nat.cast_sub u,Nat.cast_mul,Nat.cast_ofNat]
          ring
        exact Finset.card_le_one.mpr (fun a ha b hb => (only a ha).trans (only b hb).symm)
      omega
    have yy : y ≤ 2*k := (v.1 _ h).2.1
    let g := fun i => (s.filter (fun a => a.2 = i)).card
    have one (i) (hi : (k,i) ∈ s) : g i ≤ 1 := by
      apply Finset.card_le_one.mpr
      rintro ⟨a,b⟩ ha ⟨c,d⟩ hc
      simp at ha hc
      obtain ⟨ha,rfl⟩ := ha
      obtain ⟨hc,rfl⟩ := hc
      simp [row _ hi _ ha,row _ hi _ hc]
    have ey : y ∈ t := Finset.mem_range.mpr (by omega)
    have ez : 2*k-y ∈ t.erase y := Finset.mem_erase.mpr
      ⟨by omega,Finset.mem_range.mpr (by omega)⟩
    have eq : s.card = ∑ i ∈ t, g i :=
      Finset.card_eq_sum_card_fiberwise (f:=Prod.snd) (fun a ha =>
        Finset.mem_range.mpr (Nat.lt_succ_of_le (v.1 a ha).2.1))
    rw [← Finset.sum_erase_add _ g ey,← Finset.sum_erase_add _ g ez] at eq
    have capg : ∀ i, g i ≤ 2 := cap v Prod.snd (by
      rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩ h j; simp at h j; simp [det,← h,← j])
    have bound := Finset.sum_le_sum (s:=(t.erase y).erase (2*k-y)) (fun i _ => capg i)
    rw [Finset.sum_const,show ∀ n : ℕ, n • (2 : ℕ) = n*2 from fun n => rfl,Finset.card_erase_of_mem ez,
      Finset.card_erase_of_mem ey,size] at bound
    have l := one y h
    have r := one (2*k-y) (v.1 _ h).2.2.2
    omega
  · have sub : ∀ a ∈ s, a.1 ∈ t.erase k := fun a ha => Finset.mem_erase.mpr
      ⟨fun he => e ⟨a.2,by rw [← he]; exact ha⟩,
       Finset.mem_range.mpr (Nat.lt_succ_of_le (v.1 a ha).1)⟩
    have l := count s Prod.fst _ sub (cap v Prod.fst (by
      rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩ h j; simp at h j; simp [det,← h,← j]))
    rw [Finset.card_erase_of_mem mid,size] at l
    omega
-- Example
def dots : Finset P := {(0, 2),(0, 18),(1, 9),(1, 11),(2, 3),(2, 17),(3, 6),(3, 14),(4, 7),(4, 13),(5, 5),(5, 15),(6, 0),(6, 20),(7, 8),(7, 12),(8, 1),(8, 19),(9, 4),(9, 16),(11, 4),(11, 16),(12, 1),(12, 19),(13, 8),(13, 12),(14, 0),(14, 20),(15, 5),(15, 15),(16, 7),(16, 13),(17, 6),(17, 14),(18, 3),(18, 17),(19, 9),(19, 11),(20, 2),(20, 18)}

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
