import Mathlib.Data.Nat.ModEq
import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

-- Verbatim statement predicate for standalone checking.
namespace OMA.S_arxiv_2304_14167

/-- `𝓕` is sum-intersecting: for all `A, B ∈ 𝓕` there are `x, y, z ∈ A ∩ B` with
`x + y = z`. -/
def SumIntersecting (𝓕 : Finset (Finset ℕ)) : Prop :=
  ∀ A ∈ 𝓕, ∀ B ∈ 𝓕, ∃ x ∈ A ∩ B, ∃ y ∈ A ∩ B, ∃ z ∈ A ∩ B, x + y = z
end OMA.S_arxiv_2304_14167

namespace BergerMani
open Finset OMA.S_arxiv_2304_14167
set_option autoImplicit false

abbrev Word := Finset ℕ

def wal (A T : Word) : ℤ :=
  ∏ i ∈ T, if i ∈ A then (-1 : ℤ) else 1

def mass (F : Finset Word) (T : Word) : ℤ := (∑ A ∈ F, wal A T) ^ 2

theorem flip_sum {U : Word} {i : ℕ} (hi : i ∈ U) (w : Word → ℤ)
    (hw : ∀ T : Word, i ∉ T → w (insert i T) = -w T) :
    ∑ T ∈ U.powerset, w T = 0 := by
  have he : i ∉ U.erase i := notMem_erase _ _
  have h : ∑ T ∈ (insert i (U.erase i)).powerset, w T = 0 := by
    rw [sum_powerset_insert he, ← sum_add_distrib]
    apply sum_eq_zero
    intro T hT
    rw [hw T (fun hx => he (mem_powerset.mp hT hx)), add_neg_cancel]
  rwa [insert_erase hi] at h

lemma wal_insert (A T : Word) (i : ℕ) (h : i ∉ T) :
    wal A (insert i T) = (if i ∈ A then -1 else 1) * wal A T := by
  exact prod_insert h

lemma wal_sq (A T : Word) : wal A T ^ 2 = 1 := by
  induction T using Finset.induction_on with
  | empty => simp [wal]
  | @insert i T hi ih =>
    rw [wal_insert A T i hi, mul_pow, ih]
    split <;> norm_num

theorem ortho {U A B : Word} (ha : A ⊆ U) (hb : B ⊆ U) :
    ∑ T ∈ U.powerset, wal A T * wal B T =
      if A = B then (2 : ℤ) ^ U.card else 0 := by
  by_cases e : A = B
  · subst B
    simp [← sq, wal_sq, card_powerset]
  rw [if_neg e]
  have j : ∃ i, ¬ (i ∈ A ↔ i ∈ B) := by
    by_contra! hj
    exact e (Finset.ext hj)
  obtain ⟨i, hi⟩ := j
  have hu : i ∈ U := by
    by_cases h : i ∈ A
    · exact ha h
    · exact hb (by by_contra h'; exact hi (iff_of_false h h'))
  apply flip_sum hu
  intro T hT
  rw [wal_insert A T i hT, wal_insert B T i hT]
  by_cases h : i ∈ A
  · have hb' : i ∉ B := fun b => hi (iff_of_true h b)
    simp [h, hb']
  · have hb' : i ∈ B := by by_contra b; exact hi (iff_of_false h b)
    simp [h, hb']

lemma expand_mass (U : Word) (F : Finset Word) (w : Word → ℤ) :
    ∑ T ∈ U.powerset, w T * mass F T =
    ∑ A ∈ F, ∑ B ∈ F, ∑ T ∈ U.powerset, w T * (wal A T * wal B T) := by
  simp only [mass, sq, sum_mul_sum]
  simp only [mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_comm

theorem parseval (U : Word) (F : Finset Word) (hF : ∀ A ∈ F, A ⊆ U) :
    ∑ T ∈ U.powerset, mass F T = 2 ^ U.card * (F.card : ℤ) := by
  have h := expand_mass U F (fun _ => 1)
  simp only [one_mul] at h
  rw [h]
  calc
    _ = ∑ _A ∈ F, (2 : ℤ) ^ U.card := by
      apply sum_congr rfl
      intro A hA
      rw [sum_eq_single A]
      · simp [ortho (hF A hA) (hF A hA)]
      · intro B hB e
        rw [ortho (hF A hA) (hF B hB), if_neg (Ne.symm e)]
      · exact fun he => (he hA).elim
    _ = _ := by simp [mul_comm]

def Free (S : Word) : Prop := ∀ x ∈ S, ∀ y ∈ S, x + y ∉ S

theorem cancellation (U : Word) (F : Finset Word) (hF : ∀ A ∈ F, A ⊆ U)
    (h : SumIntersecting F) (S : Word) (hs : Free S) (H : Word → ℤ) :
    ∑ T ∈ U.powerset, ((-1 : ℤ) ^ T.card * H (T ∩ S)) * mass F T = 0 := by
  rw [expand_mass U F (fun T => (-1 : ℤ) ^ T.card * H (T ∩ S))]
  apply sum_eq_zero
  intro A hA
  apply sum_eq_zero
  intro B hB
  obtain ⟨x,hx,y,hy,z,hz,e⟩ := h A hA B hB
  have ex : ∃ i ∈ A ∩ B, i ∉ S := by
    by_contra! hall
    exact hs x (hall x hx) y (hall y hy) (e.symm ▸ hall z hz)
  obtain ⟨i,hi,his⟩ := ex
  obtain ⟨ia,ib⟩ := mem_inter.mp hi
  apply flip_sum (hF A hA ia)
  intro T ht
  have ht' : insert i T ∩ S = T ∩ S := by
    ext j
    by_cases e' : j = i
    · subst j; simp [his]
    · simp [e']
  rw [card_insert_of_notMem ht, pow_succ, ht', wal_insert A T i ht, wal_insert B T i ht,
    if_pos ia, if_pos ib]
  ring

/-- The signed calculation, with all denominators cleared. -/
def eig (m : ℕ) (S : ℕ → Word) (H : Word → ℤ) (T : Word) : ℤ :=
  1000 * m + ∑ i ∈ range m, (-1 : ℤ) ^ T.card * H (T ∩ S i)

theorem identity (U : Word) (F : Finset Word) (hF : ∀ A ∈ F, A ⊆ U)
    (h : SumIntersecting F) (m : ℕ) (S : ℕ → Word)
    (hs : ∀ i ∈ range m, Free (S i)) (H : Word → ℤ) :
    ∑ T ∈ U.powerset, eig m S H T * mass F T =
      (1000 * (m : ℤ)) * (2 ^ U.card * (F.card : ℤ)) := by
  unfold eig
  simp only [add_mul, sum_add_distrib, sum_mul]
  rw [← mul_sum, parseval U F hF, sum_comm]
  have hz : (∑ i ∈ range m, ∑ T ∈ U.powerset,
      ((-1 : ℤ) ^ T.card * H (T ∩ S i)) * mass F T) = 0 :=
    sum_eq_zero fun i hi => cancellation U F hF h (S i) (hs i hi) H
  rw [hz, add_zero]

theorem signed_bound (U : Word) (F : Finset Word) (hF : ∀ A ∈ F, A ⊆ U)
    (h : SumIntersecting F) (m : ℕ) (hm : 0 < m) (S : ℕ → Word)
    (hs : ∀ i ∈ range m, Free (S i)) (H : Word → ℤ) (h0 : H ∅ = 3000)
    (cert : ∀ T ⊆ U, T ≠ ∅ → 0 ≤ eig m S H T) :
    4 * F.card ≤ 2 ^ U.card := by
  have empty : eig m S H ∅ = 4000 * (m : ℤ) := by
    simp [eig, h0]
    ring
  have he : mass F ∅ = (F.card : ℤ)^2 := by simp [mass, wal]
  have nn : ∀ T ∈ U.powerset, 0 ≤ eig m S H T * mass F T := by
    intro T hT
    apply mul_nonneg _ (sq_nonneg _)
    by_cases ht : T = ∅
    · rw [ht, empty]; positivity
    · exact cert T (mem_powerset.mp hT) ht
  have b := single_le_sum nn (show (∅ : Word) ∈ U.powerset by simp)
  rw [he, empty, identity U F hF h m S hs H] at b
  by_cases f : F.card = 0
  · simp [f]
  have fp : 0 < F.card := Nat.pos_of_ne_zero f
  have c : 0 < 1000 * (m : ℤ) * (F.card : ℤ) := by positivity
  have z : 4 * (F.card : ℤ) ≤ (2 : ℤ) ^ U.card := by
    apply le_of_mul_le_mul_left _ c
    calc
      _ = 4000 * (m : ℤ) * (F.card : ℤ)^2 := by ring
      _ ≤ _ := b
      _ = _ := by ring
  exact_mod_cast z

def pairVal : ℕ → ℤ
  | 103 => 687
  | 104 => 1073
  | 105 => 1500
  | 106 => 1359
  | 107 => 1566
  | 108 => 1500
  | 109 => 2013
  | 110 => 2150
  | 203 => 1500
  | 205 => 918
  | 207 => 1582
  | 209 => 1500
  | 304 => 2150
  | 305 => 2110
  | 307 => 1500
  | 308 => 1898
  | 310 => 2150
  | 405 => 1500
  | 407 => 1500
  | 409 => 1500
  | 506 => 285
  | 507 => 1500
  | 508 => 1162
  | 509 => 1500
  | 607 => 1500
  | 708 => 1500
  | 709 => 1500
  | 710 => 376
  | 809 => 1500
  | 910 => 1383
  | _ => 1582

def tripleVal : ℕ → ℤ
  | 10305 => 1000
  | 10310 => 1000
  | 10407 => 1000
  | 20308 => 1000
  | 20508 => 384
  | 30410 => 785
  | 40506 => 1000
  | _ => 0

/-- The table in thousandths. Inputs have positive elements, so the nonempty
gcd denominators below are positive. -/
def score (T : Word) : ℤ :=
  match T.sort (· ≤ ·) with
  | [] => 3000
  | [_] => -3000
  | [a,b] =>
    let g := Nat.gcd a b
    if b / g ≤ 10 then pairVal (100 * (a / g) + b / g) else 1582
  | [a,b,c] =>
    let g := Nat.gcd (Nat.gcd a b) c
    if c / g ≤ 10 then tripleVal (10000 * (a / g) + 100 * (b / g) + c / g) else 0
  | _ => 0

@[simp] lemma score_empty : score ∅ = 3000 := by simp [score]

abbrev arc (d i x : ℕ) : Prop := d ≤ x * i % (3*d) ∧ x * i % (3*d) < 2*d


def grid (U : Word) (d i : ℕ) : Word := U.filter (arc d i)

theorem arc_add {d i x y : ℕ} (hx : arc d i x) (hy : arc d i y) :
    ¬ arc d i (x + y) := by
  unfold arc at *
  rw [Nat.add_mul, Nat.add_mod]
  set a := x * i % (3*d)
  set b := y * i % (3*d)
  by_cases small : a+b < 3*d
  · rw [Nat.mod_eq_of_lt small]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : 3*d ≤ a+b),
      Nat.mod_eq_of_lt (by omega : a+b-3*d < 3*d)]
    omega

theorem grid_free (U : Word) (d i : ℕ) : Free (grid U d i) := by
  intro x hx y hy hxy
  exact arc_add (mem_filter.mp hx).2 (mem_filter.mp hy).2 (mem_filter.mp hxy).2

/-- Exact finite form of the remaining integral inequalities. -/
def GridCertificate : Prop :=
  ∀ n : ℕ, ∀ T ⊆ Icc 1 n, T ≠ ∅ →
    0 ≤ eig (3 * n.factorial) (grid (Icc 1 n) n.factorial) score T

theorem of_grid (C : GridCertificate) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n := by
  intro n F hF h
  have mp : 0 < 3 * n.factorial := Nat.mul_pos (by decide) (Nat.factorial_pos _)
  have b := signed_bound (Icc 1 n) F hF h (3*n.factorial) mp
    (grid (Icc 1 n) n.factorial) (fun i _ => grid_free _ _ i) score score_empty (C n)
  simpa using b

lemma period_sum (P : ℕ) (f : ℕ → ℤ)
    (hp : ∀ j r, f (j * P + r) = f r) (k : ℕ) :
    ∑ i ∈ range (k*P), f i = k * ∑ i ∈ range P, f i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, sum_range_add, ih]
    simp only [hp, Nat.cast_succ]
    ring

def hit (d i x : ℕ) : ℤ := if arc d i x then 1 else 0

lemma one_period (r : ℕ) : ∑ i ∈ range (3*r), hit r i 1 = r := by
  have hr : 3*r = r+r+r := by omega
  rw [hr, sum_range_add, sum_range_add]
  have a : ∑ i ∈ range r, hit r i 1 = 0 := by
    apply sum_eq_zero
    intro i hi
    rw [mem_range] at hi
    simp [hit, arc, Nat.mod_eq_of_lt (by omega : i < 3*r), Nat.not_le.mpr hi]
  have b : ∑ i ∈ range r, hit r (r+i) 1 = ∑ _i ∈ range r, (1 : ℤ) := by
    apply sum_congr rfl
    intro i hi
    rw [mem_range] at hi
    unfold hit arc
    rw [one_mul, Nat.mod_eq_of_lt (by omega : r+i < 3*r), if_pos (by omega)]
  have c : ∑ i ∈ range r, hit r (r+r+i) 1 = 0 := by
    apply sum_eq_zero
    intro i hi
    rw [mem_range] at hi
    unfold hit arc
    rw [one_mul, Nat.mod_eq_of_lt (by omega : r+r+i < 3*r), if_neg (by omega)]
  rw [a,b,c]
  simp

lemma hit_sum {d x : ℕ} (hx : 0 < x) (hd : x ∣ d) :
    ∑ i ∈ range (3*d), hit d i x = d := by
  obtain ⟨r,rfl⟩ := hd
  have red : ∀ i, hit (x*r) i x = hit r i 1 := by
    intro i
    unfold hit arc
    rw [show 3*(x*r) = x*(3*r) by ring, Nat.mul_mod_mul_left,
      show 2*(x*r) = x*(2*r) by ring]
    simp only [Nat.mul_le_mul_left_iff hx, Nat.mul_lt_mul_left hx, one_mul]
  have per : ∀ j i, hit r (j*(3*r)+i) 1 = hit r i 1 := by
    intro j i
    unfold hit arc
    rw [one_mul, one_mul, Nat.add_comm (j*(3*r)), Nat.add_mul_mod_self_right]
  simp only [red]
  rw [show 3*(x*r) = x*(3*r) by ring, period_sum _ _ per, one_period, Nat.cast_mul]

lemma grid_count (U T : Word) (d : ℕ) (hT : T ⊆ U)
    (hd : ∀ x ∈ T, 0 < x ∧ x ∣ d) :
    ∑ i ∈ range (3*d), ((T ∩ grid U d i).card : ℤ) = T.card * (d : ℤ) := by
  have each (i : ℕ) : ((T ∩ grid U d i).card : ℤ) = ∑ x ∈ T, hit d i x := by
    have he : T ∩ grid U d i = T.filter (arc d i) := by
      ext x
      simp only [grid,mem_inter,mem_filter]
      exact ⟨fun a => ⟨a.1,a.2.2⟩,fun a => ⟨a.1,hT a.1,a.2⟩⟩
    rw [he]
    exact (sum_boole (arc d i) T).symm
  simp_rw [each]
  rw [sum_comm]
  calc
    _ = ∑ _x ∈ T, (d : ℤ) :=
      sum_congr rfl fun x hx => hit_sum (hd x hx).1 (hd x hx).2
    _ = _ := by simp

lemma pair_nn (i : ℕ) : 0 ≤ pairVal i := by
  unfold pairVal
  split <;> norm_num

lemma triple_nn (i : ℕ) : 0 ≤ tripleVal i := by
  unfold tripleVal
  split <;> norm_num

lemma score_ge (T : Word) : -3000 ≤ score T := by
  unfold score
  split
  · norm_num
  · norm_num
  · dsimp only
    split
    · exact le_trans (by norm_num : (-3000 : ℤ) ≤ 0) (pair_nn _)
    · norm_num
  · dsimp only
    split
    · exact le_trans (by norm_num : (-3000 : ℤ) ≤ 0) (triple_nn _)
    · norm_num
  · norm_num

lemma score_tangent (T : Word) : 3000 - 6000 * (T.card : ℤ) ≤ score T := by
  by_cases ht : T = ∅
  · simp [ht]
  have hpos := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr ht)
  have := score_ge T
  omega

lemma score_small (T : Word) (ht : T.card ≤ 1) :
    score T = 3000 - 6000 * (T.card : ℤ) := by
  rcases (show T.card = 0 ∨ T.card = 1 by omega) with h|h
  · rw [card_eq_zero.mp h]; simp
  · obtain ⟨a,rfl⟩ := card_eq_one.mp h
    norm_num [score]

lemma grid_linear (U T : Word) (d : ℕ) (hT : T ⊆ U)
    (hd : ∀ x ∈ T, 0 < x ∧ x ∣ d) :
    (∑ i ∈ range (3*d), ((3000 : ℤ) - 6000 * ((T ∩ grid U d i).card : ℤ))) =
      9000 * d - 6000 * (T.card : ℤ) * d := by
  rw [sum_sub_distrib, ← mul_sum, grid_count U T d hT hd]
  simp
  ring

theorem eig_one (U T : Word) (d : ℕ) (hT : T ⊆ U)
    (hd : ∀ x ∈ T, 0 < x ∧ x ∣ d) (k : T.card = 1) :
    eig (3*d) (grid U d) score T = 0 := by
  have eq (i : ℕ) := score_small (T ∩ grid U d i)
    ((card_le_card inter_subset_left).trans k.le)
  unfold eig
  simp_rw [k, pow_one, neg_one_mul, eq]
  rw [sum_neg_distrib, grid_linear U T d hT hd, k]
  push_cast
  ring

theorem eig_two (U T : Word) (d : ℕ) (hT : T ⊆ U)
    (hd : ∀ x ∈ T, 0 < x ∧ x ∣ d) (k : T.card = 2) :
    0 ≤ eig (3*d) (grid U d) score T := by
  have b := sum_le_sum (s := range (3*d)) (fun i _ => score_tangent (T ∩ grid U d i))
  rw [grid_linear U T d hT hd, k] at b
  unfold eig
  simp only [k, neg_sq, one_pow, one_mul]
  push_cast at *
  linarith

def AtDegree (k : ℕ) : Prop :=
  ∀ n : ℕ, ∀ T ⊆ Icc 1 n, T.card = k →
    0 ≤ eig (3 * n.factorial) (grid (Icc 1 n) n.factorial) score T

theorem low_degrees (k : ℕ) (hk : 1 ≤ k) (hu : k ≤ 2) : AtDegree k := by
  intro n T hT hcard
  have hd : ∀ x ∈ T, 0 < x ∧ x ∣ n.factorial := by
    intro x hx
    obtain ⟨h1,h2⟩ := mem_Icc.mp (hT hx)
    exact ⟨h1,Nat.dvd_factorial h1 h2⟩
  rcases (show T.card = 1 ∨ T.card = 2 by omega) with h1|h2
  · exact (eig_one _ _ _ hT hd h1).ge
  · exact eig_two _ _ _ hT hd h2

theorem of_higher_degrees (C : ∀ k, 3 ≤ k → AtDegree k) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n := by
  apply of_grid
  intro n T hT hn
  have hp := card_pos.mpr (nonempty_iff_ne_empty.mpr hn)
  by_cases hk : 3 ≤ T.card
  · exact C _ hk n T hT rfl
  · exact low_degrees _ hp (by omega) n T hT rfl


/-- Three times the centered hit count. -/
def dev (T A : Word) : ℤ := ∑ x ∈ T, (3 * (if x ∈ A then (1 : ℤ) else 0) - 1)

lemma dev_card (T A : Word) :
    dev T A = 3 * ((T ∩ A).card : ℤ) - T.card := by
  unfold dev
  rw [sum_sub_distrib, ← mul_sum, sum_boole]
  have h : {x ∈ T | x ∈ A} = T ∩ A := by ext; simp
  simp [h]

lemma erase_sum (T A : Word) :
    ∑ x ∈ T, dev (T.erase x) A = ((T.card : ℤ) - 1) * dev T A := by
  let f : ℕ → ℤ := fun x => 3 * (if x ∈ A then (1 : ℤ) else 0) - 1
  have b : ∀ x ∈ T, dev (T.erase x) A = dev T A - f x := by
    intro x hx
    exact eq_sub_of_add_eq (sum_erase_add _ f hx)
  rw [sum_congr rfl b, sum_sub_distrib]
  have z : ∑ x ∈ T, f x = dev T A := rfl
  rw [z, sum_const, nsmul_eq_mul]
  ring

lemma erase_cauchy (T A : Word) :
    ((T.card : ℤ)-1)^2 * dev T A ^ 2 ≤
      T.card * ∑ x ∈ T, dev (T.erase x) A ^ 2 := by
  have h := sum_mul_sq_le_sq_mul_sq T (fun _ => (1 : ℤ)) (fun x => dev (T.erase x) A)
  simpa only [one_mul, one_pow, sum_const, nsmul_eq_mul, mul_one, erase_sum, mul_pow] using h

def budget (m : ℕ) (S : ℕ → Word) (T : Word) : Prop :=
  10 * (∑ i ∈ range m, dev T (S i) ^ 2) ≤ 3 * (m : ℤ) * (T.card : ℤ)^2

lemma budget_step (m : ℕ) (S : ℕ → Word) (T : Word) (h : 2 ≤ T.card)
    (prev : ∀ x ∈ T, budget m S (T.erase x)) : budget m S T := by
  have p : 0 < (T.card : ℤ) - 1 := by omega
  have h1 := sum_le_sum (s := range m) (fun i _ => erase_cauchy T (S i))
  rw [← mul_sum, ← mul_sum, sum_comm (s := range m) (t := T)] at h1
  have h2 : ∑ x ∈ T, 10 * (∑ i ∈ range m, dev (T.erase x) (S i) ^ 2) ≤
      ∑ _x ∈ T, 3 * (m : ℤ) * ((T.card : ℤ) - 1)^2 := by
    apply sum_le_sum
    intro x hx
    have q := prev x hx
    unfold budget at q
    rw [card_erase_of_mem hx, Nat.cast_sub (by omega), Nat.cast_one] at q
    exact q
  rw [← mul_sum, sum_const, nsmul_eq_mul] at h2
  unfold budget
  apply le_of_mul_le_mul_left _ (show 0 < ((T.card : ℤ)-1)^2 by positivity)
  have h3 := mul_le_mul_of_nonneg_left h2 (show 0 ≤ (T.card : ℤ) by positivity)
  linarith only [h3,h1]

lemma budget_lift (m : ℕ) (S : ℕ → Word) (U : Word)
    (base : ∀ R ⊆ U, R.card = 14 → budget m S R)
    (k : ℕ) (hk : 14 ≤ k) : ∀ T ⊆ U, T.card = k → budget m S T := by
  induction k, hk using Nat.le_induction with
  | base => exact base
  | succ k hk ih =>
    intro T hT ht
    apply budget_step m S T (by omega)
    intro x hx
    apply ih _ (Subset.trans (erase_subset x T) hT)
    rw [card_erase_of_mem hx, ht, Nat.succ_sub_one]

lemma pair_max (i : ℕ) : pairVal i ≤ 2150 := by
  unfold pairVal
  split <;> norm_num

lemma triple_max (i : ℕ) : tripleVal i ≤ 1000 := by
  unfold tripleVal
  split <;> norm_num

lemma score_cases (A : Word) :
    (A.card = 0 ∧ score A = 3000) ∨
    (A.card = 1 ∧ score A = -3000) ∨
    (A.card = 2 ∧ 0 ≤ score A ∧ score A ≤ 2150) ∨
    (A.card = 3 ∧ 0 ≤ score A ∧ score A ≤ 1000) ∨ score A = 0 := by
  rw [← length_sort (s := A) (· ≤ ·)]
  unfold score
  split <;> rename_i heq <;> try rw [heq]
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr (Or.inl ⟨rfl,rfl⟩)
  · right; right; left
    refine ⟨rfl, ?_⟩
    dsimp only
    split
    · exact ⟨pair_nn _, pair_max _⟩
    · norm_num
  · right; right; right; left
    refine ⟨rfl, ?_⟩
    dsimp only
    split
    · exact ⟨triple_nn _, triple_max _⟩
    · norm_num
  · exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))

lemma parity (k : ℕ) : (-1 : ℤ)^k = 1 ∨ (-1 : ℤ)^k = -1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ]; rcases ih with h|h <;> simp [h]

/-- One quadratic majorant for both parities. At degree 14 the pair contribution
is nonpositive. The singleton estimate uses 2150·83² ≥ 25·3000·14². -/
lemma major (A : Word) (k : ℕ) (hk : 14 ≤ k) :
    25 * (k : ℤ)^2 * (-((-1 : ℤ)^k * score A)) ≤
      2150 * (15 * (A.card : ℤ) - 7 * (k : ℤ)) ^ 2 := by
  have h : (14 : ℤ) ≤ k := by omega
  have h2 : 14 * (k : ℤ) ≤ (k : ℤ)^2 := by nlinarith
  have h3 := sq_nonneg ((k : ℤ) - 14)
  have hn : 0 ≤ 25 * (k : ℤ)^2 := by positivity
  rcases score_cases A with ⟨a,b⟩|⟨a,b⟩|⟨a,b,c⟩|⟨a,b,c⟩|e
  · rw [a,b]; rcases parity k with p|p <;> rw [p] <;> push_cast <;> nlinarith
  · rw [a,b]; rcases parity k with p|p <;> rw [p] <;> push_cast <;> nlinarith
  · rw [a]; push_cast
    rcases parity k with p|p
    · rw [p,one_mul]
      exact le_trans (mul_nonpos_of_nonneg_of_nonpos hn (neg_nonpos.mpr b)) (by positivity)
    · have h15 : (15 : ℤ) ≤ k := by
        by_contra h'
        have he : k = 14 := by omega
        rw [he] at p
        norm_num at p
      rw [p,neg_one_mul,neg_neg]
      apply le_trans (mul_le_mul_of_nonneg_left c hn)
      nlinarith [sq_nonneg ((k : ℤ) - 15)]
  · rw [a]; push_cast
    have aux : -((-1 : ℤ)^k * score A) ≤ 1000 := by
      rcases parity k with p|p <;> rw [p] <;> linarith
    apply le_trans (mul_le_mul_of_nonneg_left aux hn)
    nlinarith
  · rw [e,mul_zero,neg_zero,mul_zero]; positivity

lemma major_sum (T : Word) (S : ℕ → Word) (m : ℕ) (k : ℕ) (hk : T.card = k)
    (hm : ∑ i ∈ range m, dev T (S i) = 0) :
    ∑ i ∈ range m, (15 * ((T ∩ S i).card : ℤ) - 7 * (k : ℤ)) ^ 2 =
      25 * (∑ i ∈ range m, dev T (S i)^2) + 4 * (m : ℤ) * (k : ℤ)^2 := by
  have eq (i : ℕ) :
      (15 * ((T ∩ S i).card : ℤ) - 7 * (k : ℤ)) ^ 2 =
        25 * dev T (S i)^2 - 20 * (k : ℤ) * dev T (S i) + 4 * (k : ℤ)^2 := by
    rw [dev_card,hk]
    ring
  simp_rw [eq]
  rw [sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, hm]
  simp
  ring

theorem tail_bound (T : Word) (S : ℕ → Word) (m : ℕ) (hk : 14 ≤ T.card)
    (hm : ∑ i ∈ range m, dev T (S i) = 0) (hv : budget m S T) :
    0 ≤ eig m S score T := by
  have b := sum_le_sum (s := range m) (fun i _ => major (T ∩ S i) T.card hk)
  rw [← mul_sum, ← mul_sum, sum_neg_distrib, major_sum T S m T.card rfl hm] at b
  have f : 0 < (T.card : ℤ) := by omega
  have hp : 0 < 25 * (T.card : ℤ)^2 := by positivity
  apply nonneg_of_mul_nonneg_right _ hp
  unfold eig
  unfold budget at hv
  have z : 0 ≤ (m : ℤ) * (T.card : ℤ)^2 := by positivity
  linarith only [b,hv,z]

lemma factorial_dvd (n : ℕ) (T : Word) (ht : T ⊆ Icc 1 n) :
    ∀ x ∈ T, 0 < x ∧ x ∣ n.factorial := by
  intro x hx
  obtain ⟨a,b⟩ := mem_Icc.mp (ht hx)
  exact ⟨a,Nat.dvd_factorial a b⟩

lemma dev_sum (n : ℕ) (T : Word) (ht : T ⊆ Icc 1 n) :
    ∑ i ∈ range (3*n.factorial), dev T (grid (Icc 1 n) n.factorial i) = 0 := by
  simp_rw [dev_card]
  rw [sum_sub_distrib, ← mul_sum, grid_count _ _ _ ht (factorial_dvd n T ht)]
  simp
  ring

def Variance14 : Prop :=
  ∀ n : ℕ, ∀ T ⊆ Icc 1 n, T.card = 14 →
    budget (3*n.factorial) (grid (Icc 1 n) n.factorial) T

theorem all_tail (C : Variance14) (k : ℕ) (hk : 14 ≤ k) : AtDegree k := by
  intro n T ht he
  exact tail_bound T _ _ (he.symm ▸ hk) (dev_sum n T ht)
    (budget_lift _ _ _ (C n) k hk T ht he)

/-- All hypotheses refer to sets of at most fourteen frequencies. -/
theorem bounded_reduction
    (main_range : ∀ k, 3 ≤ k → k ≤ 13 → AtDegree k)
    (energy : Variance14) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n := by
  apply of_higher_degrees
  intro k hk
  by_cases h : k ≤ 13
  · exact main_range k hk h
  · exact all_tail energy k (by omega)



lemma arc_cancel (x r i : ℕ) (hx : 0 < x) :
    arc (x*r) i x ↔ r ≤ i % (3*r) ∧ i % (3*r) < 2*r := by
  unfold arc
  rw [show 3*(x*r) = x*(3*r) by ring, Nat.mul_mod_mul_left,
    show 2*(x*r) = x*(2*r) by ring, Nat.mul_le_mul_left_iff hx, Nat.mul_lt_mul_left hx]

lemma block_lt {c j : ℕ} (hj : j < c) (a b : ℕ) :
    c*a+j < c*b ↔ a < b := by
  constructor
  · intro lt
    by_contra! h
    have := Nat.mul_le_mul_left c h
    omega
  · intro lt
    have := Nat.mul_le_mul_left c (show a+1 ≤ b by omega)
    rw [Nat.mul_succ] at this
    omega

lemma block_mod {c j : ℕ} (hj : j < c) (i m : ℕ) (hm : 0 < m) :
    (c*i+j) % (c*m) = c*(i%m)+j := by
  have hr := Nat.mod_add_div i m
  calc
    _ = ((c*(i%m)+j) + c*m*(i/m)) % (c*m) := by
      congr 1
      calc
        c*i+j = c*(i%m+m*(i/m))+j := by rw [hr]
        _ = _ := by ring
    _ = _ := by
      rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ((block_lt hj _ _).mpr (Nat.mod_lt i hm))]

lemma refine_arc {d x c i j : ℕ} (hd : 0 < d) (hx : 0 < x)
    (hz : x ∣ d) (hj : j < c) : arc (c*d) (c*i+j) x ↔ arc d i x := by
  obtain ⟨r,rfl⟩ := hz
  have hr : 0 < r := Nat.pos_of_ne_zero fun h => by simp [h] at hd
  rw [show c*(x*r) = x*(c*r) by ring, arc_cancel _ _ _ hx, arc_cancel _ _ _ hx,
    show 3*(c*r) = c*(3*r) by ring, show 2*(c*r) = c*(2*r) by ring,
    block_mod hj _ _ (by omega), block_lt hj]
  rw [← not_lt, block_lt hj, not_lt]

lemma sum_blocks {f g : ℕ → ℤ} {c : ℕ}
    (h : ∀ i j, j < c → f (c*i+j) = g i) (m : ℕ) :
    ∑ u ∈ range (c*m), f u = (c : ℤ) * ∑ i ∈ range m, g i := by
  induction m with
  | zero => simp
  | succ m hprev =>
    rw [Nat.mul_succ, sum_range_add, hprev, sum_range_succ, mul_add]
    have he : (∑ j ∈ range c, f (c*m+j)) = ∑ _j ∈ range c, g m :=
      sum_congr rfl fun j hj => h m j (mem_range.mp hj)
    rw [he]; simp

lemma grid_transport (T U : Word) (d c : ℕ) (hd : 0 < d)
    (hT : T ⊆ U) (hz : ∀ x ∈ T, 0 < x ∧ x ∣ d) (p : Word → ℤ) :
    ∑ i ∈ range (3*(c*d)), p (T ∩ grid U (c*d) i) =
      (c : ℤ) * ∑ i ∈ range (3*d), p (grid T d i) := by
  rw [show 3*(c*d) = c*(3*d) by ring]
  apply sum_blocks
  intro i j hj
  congr 1
  ext x
  by_cases hx : x ∈ T
  · simp only [grid, mem_inter, mem_filter, hx, hT hx, true_and]
    exact refine_arc hd (hz x hx).1 (hz x hx).2 hj
  · simp [grid,hx]

def den (T : Word) := T.lcm id

lemma den_spec (T : Word) (n : ℕ) (ht : T ⊆ Icc 1 n) :
    0 < den T ∧ (∀ x ∈ T, 0 < x ∧ x ∣ den T) ∧ den T ∣ n.factorial := by
  have h := factorial_dvd n T ht
  refine ⟨Nat.pos_of_ne_zero (lcm_ne_zero_iff.mpr ?_), ?_, lcm_dvd ?_⟩
  · exact fun x hx => (h x hx).1.ne'
  · exact fun x hx => ⟨(h x hx).1, dvd_lcm hx⟩
  · exact fun x hx => (h x hx).2

def stat (k : ℕ) (A : Word) : ℤ :=
  if k = 14 then 3 * (k : ℤ)^2 - 10 * (3*(A.card : ℤ)-k)^2
  else 1000 + (-1 : ℤ)^k * score A

def passes (T : Word) (d : ℕ) : Prop :=
  0 ≤ ∑ i ∈ range (3*d), stat T.card (grid T d i)

def all_small : Prop := ∀ T : Word, (∀ x ∈ T, 0 < x) → 3 ≤ T.card → T.card ≤ 14 →
  passes T (den T)

lemma transport (C : all_small) (n : ℕ) (T : Word) (ht : T ⊆ Icc 1 n)
    (lo : 3 ≤ T.card) (hi : T.card ≤ 14) :
    0 ≤ ∑ i ∈ range (3*n.factorial),
      stat T.card (T ∩ grid (Icc 1 n) n.factorial i) := by
  obtain ⟨hd, hz, c, hc⟩ := den_spec T n ht
  rw [hc, Nat.mul_comm (den T) c, grid_transport T _ _ _ hd ht hz]
  exact mul_nonneg (by positivity) (C T (fun x hx => (hz x hx).1) lo hi)

lemma small_bound (C : all_small) (k : ℕ) (lo : 3 ≤ k) (hi : k ≤ 13) : AtDegree k := by
  intro n T ht he
  have h := transport C n T ht (by omega) (by omega)
  have ne : T.card ≠ 14 := by omega
  simp only [stat, if_neg ne, sum_add_distrib, sum_const, card_range, nsmul_eq_mul] at h
  unfold eig
  rw [mul_comm (1000 : ℤ)]
  exact h

lemma small_variance (C : all_small) : Variance14 := by
  intro n T ht he
  have h := transport C n T ht (by omega) he.le
  simp only [stat, if_pos he, sum_sub_distrib, sum_const, card_range, nsmul_eq_mul,
    ← mul_sum] at h
  unfold budget
  simp_rw [dev_card]
  linarith only [h]

theorem local_reduction (C : all_small) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n :=
  bounded_reduction (small_bound C) (small_variance C)



def stretch (g : ℕ) (hg : 0 < g) : ℕ ↪ ℕ where
  toFun := (g * ·)
  inj' := fun _ _ h => Nat.eq_of_mul_eq_mul_left hg h

@[simp] lemma stretch_apply (g : ℕ) (hg : 0 < g) (x : ℕ) :
    stretch g hg x = g*x := rfl

lemma score_stretch (g : ℕ) (hg : 0 < g) (A : Word) :
    score (A.map (stretch g hg)) = score A := by
  have hs : ∀ a ∈ A, ∀ b ∈ A, a ≤ b ↔ stretch g hg a ≤ stretch g hg b :=
    fun _ _ _ _ => (Nat.mul_le_mul_left_iff hg).symm
  unfold score
  rw [← map_sort (stretch g hg) A (· ≤ ·) (· ≤ ·) hs]
  generalize A.sort (· ≤ ·) = l
  match l with
  | [] | [_] => rfl
  | [a,b] => simp [Nat.gcd_mul_left, Nat.mul_div_mul_left _ _ hg]
  | [a,b,c] => simp [Nat.gcd_mul_left, Nat.mul_div_mul_left _ _ hg]
  | _ :: _ :: _ :: _ :: _ => rfl

lemma stat_stretch (g : ℕ) (hg : 0 < g) (k : ℕ) (A : Word) :
    stat k (A.map (stretch g hg)) = stat k A := by
  simp [stat,score_stretch]

lemma arc_stretch (g : ℕ) (hg : 0 < g) (d i x : ℕ) :
    arc (g*d) i (g*x) ↔ arc d i x := by
  unfold arc
  rw [Nat.mul_assoc g x i, show 3*(g*d)=g*(3*d) by ring, Nat.mul_mod_mul_left,
    show 2*(g*d)=g*(2*d) by ring, Nat.mul_le_mul_left_iff hg, Nat.mul_lt_mul_left hg]

lemma grid_stretch (g : ℕ) (hg : 0 < g) (T : Word) (d i : ℕ) :
    grid (T.map (stretch g hg)) (g*d) i = (grid T d i).map (stretch g hg) := by
  ext z
  simp only [grid,mem_filter,mem_map,stretch_apply]
  constructor
  · rintro ⟨⟨x,hx,rfl⟩,h⟩
    exact ⟨x,⟨hx,(arc_stretch g hg d i x).mp h⟩,rfl⟩
  · rintro ⟨x,⟨hx,h⟩,rfl⟩
    exact ⟨⟨x,hx,rfl⟩,(arc_stretch g hg d i x).mpr h⟩

lemma grid_period (T : Word) (d j i : ℕ) : grid T d (j*(3*d)+i) = grid T d i := by
  ext x
  simp only [grid,mem_filter,arc, Nat.mul_add,
    show x*(j*(3*d)) = (x*j)*(3*d) by ring,
    Nat.add_comm ((x*j)*(3*d)), Nat.add_mul_mod_self_right]

lemma passes_stretch (g : ℕ) (hg : 0 < g) (T : Word) (d : ℕ) (hp : passes T d) :
    passes (T.map (stretch g hg)) (g*d) := by
  unfold passes at *
  simp only [card_map,grid_stretch,stat_stretch]
  rw [show 3*(g*d) = g*(3*d) by ring,
    period_sum (3*d) (fun i => stat T.card (grid T d i)) (by
      intro j i
      rw [grid_period])]
  exact mul_nonneg (by positivity) hp

lemma passes_multiple (T : Word) (d : ℕ) (hp : ∀ x ∈ T, 0 < x)
    (hz : ∀ x ∈ T, x ∣ d) (h : passes T (den T)) : passes T d := by
  have hd : 0 < den T := Nat.pos_of_ne_zero (lcm_ne_zero_iff.mpr fun x hx => (hp x hx).ne')
  have hh : den T ∣ d := lcm_dvd hz
  obtain ⟨c,rfl⟩ := hh
  have hx : ∀ x ∈ T, 0 < x ∧ x ∣ den T := fun x h => ⟨hp x h,dvd_lcm h⟩
  have a := grid_transport T T (den T) c hd (Subset.refl T) hx (stat T.card)
  have he (i : ℕ) : T ∩ grid T (c*den T) i = grid T (c*den T) i :=
    inter_eq_right.mpr (filter_subset _ _)
  simp_rw [he] at a
  unfold passes
  rw [Nat.mul_comm (den T) c,a]
  exact mul_nonneg (by positivity) h

/-- Only normalized frequency sets are needed. -/
def PrimitiveChecks : Prop :=
  ∀ T : Word, (∀ x ∈ T, 0 < x) → T.gcd id = 1 → 3 ≤ T.card → T.card ≤ 14 →
    passes T (den T)

lemma from_primitive (C : PrimitiveChecks) : all_small := by
  intro T hT lo hi
  let g := T.gcd id
  obtain ⟨a,ha⟩ := card_pos.mp (show 0 < T.card by omega)
  have hg : 0 < g :=
    Nat.pos_of_ne_zero (gcd_ne_zero_iff.mpr ⟨a,ha,(hT a ha).ne'⟩)
  have hgx : ∀ x ∈ T, g ∣ x := fun x hx => gcd_dvd hx
  let R := T.image (fun x => x / g)
  have eq : R.map (stretch g hg) = T := by
    ext y
    simp only [R, mem_map, mem_image, stretch_apply]
    constructor
    · rintro ⟨x,⟨z,hz,rfl⟩,rfl⟩
      rwa [Nat.mul_div_cancel' (hgx z hz)]
    · intro hy
      exact ⟨y/g,⟨y,hy,rfl⟩,Nat.mul_div_cancel' (hgx y hy)⟩
  have card : R.card = T.card := by simpa using congrArg Finset.card eq
  have into (x : ℕ) (hx : x ∈ R) : g*x ∈ T := by
    rw [← eq]
    exact mem_map.mpr ⟨x,hx,rfl⟩
  have pos : ∀ x ∈ R, 0 < x := by
    intro x hx
    exact Nat.pos_of_ne_zero fun e => by simpa [e] using hT (g*x) (into x hx)
  have prim : R.gcd id = 1 := by
    have b : g * R.gcd id ∣ g := by
      apply Finset.dvd_gcd
      intro x hx
      rw [← eq] at hx
      obtain ⟨y,hy,rfl⟩ := mem_map.mp hx
      exact Nat.mul_dvd_mul_left g (show R.gcd id ∣ y from gcd_dvd hy)
    have u : g * R.gcd id ∣ g * 1 := by simpa using b
    exact Nat.eq_one_of_dvd_one (Nat.dvd_of_mul_dvd_mul_left hg u)
  have small := C R pos prim (by omega) (by omega)
  have hdiv : g ∣ den T := dvd_trans (hgx a ha) (show a ∣ den T from dvd_lcm ha)
  obtain ⟨d,hd⟩ := hdiv
  have hr : ∀ x ∈ R, x ∣ d := by
    intro x hx
    apply Nat.dvd_of_mul_dvd_mul_left hg
    rw [← hd]
    exact dvd_lcm (f := id) (into x hx)
  have sol := passes_stretch g hg R d (passes_multiple R d pos hr small)
  rwa [eq, ← hd] at sol

theorem primitive_reduction (C : PrimitiveChecks) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n :=
  local_reduction (from_primitive C)


/-- The off-diagonal part of the second moment can be checked pair by pair.
The cell counts are integers and the period is three times d. -/
def centered (d i x : ℕ) : ℤ := 3 * hit d i x - 1

def corr (d x y : ℕ) : ℤ :=
  ∑ i ∈ range (3*d), centered d i x * centered d i y

lemma diagonal {d x : ℕ} (hx : 0 < x) (hd : x ∣ d) : corr d x x = 6 * (d : ℤ) := by
  have term (i : ℕ) :
      centered d i x * centered d i x = 3 * hit d i x + 1 := by
    unfold centered hit
    split <;> norm_num
  unfold corr
  simp_rw [term]
  rw [sum_add_distrib, ← mul_sum, hit_sum hx hd]
  simp
  ring

lemma dev_grid (T : Word) (d i : ℕ) :
    dev T (grid T d i) = ∑ x ∈ T, centered d i x := by
  apply sum_congr rfl
  intro x hx
  simp [grid,hx,centered,hit]

lemma quadratic_grid (T : Word) (d : ℕ) :
    ∑ i ∈ range (3*d), dev T (grid T d i)^2 =
      ∑ x ∈ T, ∑ y ∈ T, corr d x y := by
  simp only [dev_grid, sq, sum_mul_sum, corr]
  rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_comm

lemma diag_split (T : Word) (d : ℕ) (hd : ∀ x ∈ T, 0 < x ∧ x ∣ d) :
    ∑ i ∈ range (3*d), dev T (grid T d i)^2 =
      (∑ x ∈ T, ∑ y ∈ T.erase x, corr d x y) + T.card * (6 * (d : ℤ)) := by
  rw [quadratic_grid]
  have he : ∑ _x ∈ T, (6 : ℤ) * d = T.card * (6 * (d : ℤ)) := by simp
  rw [← he, ← sum_add_distrib]
  apply sum_congr rfl
  intro x hx
  rw [← diagonal (hd x hx).1 (hd x hx).2]
  exact (sum_erase_add _ (corr d x) hx).symm

lemma stat_fourteen (T : Word) (d : ℕ) (h : T.card = 14)
    (hd : ∀ x ∈ T, 0 < x ∧ x ∣ d) :
    passes T d ↔ 5 * (∑ x ∈ T, ∑ y ∈ T.erase x, corr d x y) ≤ 462 * (d : ℤ) := by
  have he (i : ℕ) : stat T.card (grid T d i) =
      3 * (T.card : ℤ)^2 - 10 * dev T (grid T d i)^2 := by
    unfold stat
    rw [if_pos h,dev_card,inter_eq_right.mpr (show grid T d i ⊆ T from filter_subset _ _)]
  unfold passes
  simp_rw [he]
  rw [sum_sub_distrib, sum_const, card_range, nsmul_eq_mul, ← mul_sum, diag_split T d hd, h]
  push_cast
  constructor <;> intro h' <;> linarith only [h']

/-- Upper covariance charge for unlike frequencies. Only the positive
character class needs a nonzero entry. -/
def charge (d x y : ℕ) : ℤ :=
  let a := x / Nat.gcd x y
  let b := y / Nat.gcd x y
  if (a * b) % 3 = 1 then ((6*d / (a*b) : ℕ) : ℤ) else 0

def PairBound : Prop :=
  ∀ d x y : ℕ, 0 < d → 0 < x → 0 < y → x ∣ d → y ∣ d → x ≠ y →
    corr d x y ≤ charge d x y

def EnergyBound : Prop :=
  ∀ T : Word, (∀ x ∈ T, 0 < x) → T.gcd id = 1 → T.card = 14 →
    5 * (∑ x ∈ T, ∑ y ∈ T.erase x, charge (den T) x y) ≤ 462 * (den T : ℤ)

theorem energy_reduction (main_range : ∀ T : Word, (∀ x ∈ T, 0 < x) →
      T.gcd id = 1 → 3 ≤ T.card → T.card ≤ 13 → passes T (den T))
    (p : PairBound) (e : EnergyBound) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n := by
  apply primitive_reduction
  intro T hp prim lo hi
  by_cases h : T.card = 14
  · have hd : 0 < den T := Nat.pos_of_ne_zero (lcm_ne_zero_iff.mpr fun x hx => (hp x hx).ne')
    have hh : ∀ x ∈ T, 0 < x ∧ x ∣ den T := fun x hx => ⟨hp x hx, dvd_lcm hx⟩
    apply (stat_fourteen T _ h hh).mpr
    apply le_trans _ (e T hp prim h)
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    apply sum_le_sum
    intro x hx
    apply sum_le_sum
    intro y hy
    obtain ⟨ne,hy⟩ := mem_erase.mp hy
    exact p _ _ _ hd (hp x hx) (hp y hy) (hh x hx).2 (hh y hy).2 ne.symm
  · exact main_range T hp prim lo (by omega)


end BergerMani

namespace BergerMani
open Finset OMA.S_arxiv_2304_14167
set_option autoImplicit false

def chi (n : ℕ) : ℤ := if n % 3 = 1 then 1 else if n % 3 = 2 then -1 else 0

def cell (a r k : ℕ) : ℤ :=
  3 * (if a ≤ 3*k+r ∧ 3*k+r < 2*a then (1 : ℤ) else 0) - 1

lemma cell_sum (a r : ℕ) (hr : r < 3) :
    ∑ k ∈ range a, cell a r k = chi a * (if r = 1 then 2 else -1) := by
  have sets : {k ∈ range a | a ≤ 3*k+r ∧ 3*k+r < 2*a} =
      Ico ((a+2-r)/3) ((2*a+2-r)/3) := by
    ext k
    simp only [mem_filter, mem_range,mem_Ico]
    omega
  unfold cell
  rw [sum_sub_distrib, ← mul_sum, sum_boole, sets, Nat.card_Ico, sum_const,card_range,nsmul_eq_mul,mul_one]
  unfold chi
  split_ifs <;> omega

lemma sum_crt (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : a.Coprime b)
    (f g : ℕ → ℤ) :
    ∑ j ∈ range (a*b), f (j%a) * g (j%b) =
      (∑ s ∈ range a, f s) * ∑ t ∈ range b, g t := by
  let emb := fun j : ℕ => (j%a,j%b)
  have inj : Set.InjOn emb (↑(range (a*b))) := by
    intro i hi j hj h
    have e : i ≡ j [MOD a*b] :=
      (Nat.modEq_and_modEq_iff_modEq_mul hc).mp ⟨congrArg Prod.fst h,congrArg Prod.snd h⟩
    exact e.eq_of_lt_of_lt (mem_range.mp hi) (mem_range.mp hj)
  have eq : (range (a*b)).image emb = (range a) ×ˢ (range b) := by
    apply eq_of_subset_of_card_le
    · intro p hp
      obtain ⟨x,_,rfl⟩ := mem_image.mp hp
      exact mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt x ha),mem_range.mpr (Nat.mod_lt x hb)⟩
    · rw [card_image_iff.mpr inj, card_product]; simp
  let F := fun u : ℕ × ℕ => f u.1 * g u.2
  calc
    _ = ∑ p ∈ (range (a*b)).image emb, F p := (sum_image inj).symm
    _ = _ := by rw [eq,sum_product,sum_mul_sum]

lemma sum_thirds (m : ℕ) (f : ℕ → ℤ) :
    ∑ i ∈ range (3*m), f i =
      ∑ r ∈ range 3, ∑ j ∈ range m, f (3*j+r) := by
  rw [sum_comm]
  induction m with
  | zero => simp
  | succ m ih => rw [Nat.mul_succ,sum_range_add,ih,sum_range_succ _ m]

lemma centered_cell (a b j r : ℕ) (ha : 0 < a) (hb : 0 < b) (hr : r < 3) :
    centered (a*b) (3*j+r) a = cell b r (j%b) := by
  unfold centered hit cell
  simp only [arc_cancel a b _ ha,block_mod hr j b hb]

lemma primitive_corr (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : a.Coprime b) :
    corr (a*b) a b = 6 * chi a * chi b := by
  unfold corr
  rw [sum_thirds]
  have aux (r : ℕ) (hr : r ∈ range 3) :
      ∑ j ∈ range (a*b), centered (a*b) (3*j+r) a * centered (a*b) (3*j+r) b =
        (chi a * (if r = 1 then 2 else -1)) * (chi b * (if r = 1 then 2 else -1)) := by
    have h := mem_range.mp hr
    rw [← cell_sum a r h, ← cell_sum b r h, ← sum_crt a b ha hb hc]
    apply sum_congr rfl
    intro j _
    rw [centered_cell _ _ _ _ ha hb h, show centered (a*b) (3*j+r) b = cell a r (j%a) by
      rw [Nat.mul_comm a b, centered_cell _ _ _ _ hb ha h], mul_comm]
  rw [sum_congr rfl aux]
  norm_num [sum_range_succ]
  ring

lemma centered_refine (x d c i j : ℕ) (hx : 0 < x) (hd : 0 < d)
    (hz : x ∣ d) (hj : j < c) :
    centered (c*d) (c*i+j) x = centered d i x := by
  simp only [centered,hit,refine_arc hd hx hz hj]

lemma corr_refine (x y d c : ℕ) (hx : 0 < x) (hy : 0 < y) (hd : 0 < d)
    (hh : x ∣ d) (hh' : y ∣ d) :
    corr (c*d) x y = c * corr d x y := by
  unfold corr
  rw [show 3*(c*d) = c*(3*d) by ring]
  apply sum_blocks
  intro i j hj
  rw [centered_refine _ _ _ _ _ hx hd hh hj, centered_refine _ _ _ _ _ hy hd hh' hj]

lemma centered_stretch (g : ℕ) (hg : 0 < g) (d j i x : ℕ) :
    centered (g*d) (j*(3*d)+i) (g*x) = centered d i x := by
  have eq : arc d (j*(3*d)+i) x ↔ arc d i x := by
    unfold arc
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.add_comm ((x*j)*(3*d)), Nat.add_mul_mod_self_right]
  simp only [centered,hit,arc_stretch g hg,eq]

lemma corr_stretch (g : ℕ) (hg : 0 < g) (d a b : ℕ) :
    corr (g*d) (g*a) (g*b) = g * corr d a b := by
  have per (j i : ℕ) (x : ℕ) :
      centered (g*d) (j*(3*d)+i) (g*x) = centered (g*d) i (g*x) := by
    rw [centered_stretch g hg]
    simp only [centered,hit,arc_stretch g hg]
  unfold corr
  rw [show 3*(g*d) = g*(3*d) by ring]
  rw [period_sum (3*d) (fun i => centered (g*d) i (g*a) * centered (g*d) i (g*b)) (by
    intro j i; rw [per,per])]
  simp only [centered,hit,arc_stretch g hg]

lemma chi_bound (a b : ℕ) :
    chi a * chi b ≤ (if a*b%3 = 1 then (1 : ℤ) else 0) := by
  have s (x : ℕ) : x%3 = 0 ∨ x%3 = 1 ∨ x%3 = 2 := by omega
  rw [Nat.mul_mod]
  unfold chi
  rcases s a with h|h|h <;> rcases s b with j|j|j <;> rw [h,j] <;> decide

theorem scaled_pair (a b g c : ℕ) (ha : 0 < a) (hb : 0 < b)
    (hg : 0 < g) (hc : a.Coprime b) :
    corr (g*(c*(a*b))) (g*a) (g*b) ≤ charge (g*(c*(a*b))) (g*a) (g*b) := by
  rw [corr_stretch g hg, corr_refine a b (a*b) c ha hb (Nat.mul_pos ha hb)
      (dvd_mul_right a b) (dvd_mul_left b a), primitive_corr a b ha hb hc]
  have ag : (g*a)/Nat.gcd (g*a) (g*b) = a := by
    rw [Nat.gcd_mul_left, hc.gcd_eq_one, mul_one, Nat.mul_div_cancel_left _ hg]
  have bg : (g*b)/Nat.gcd (g*a) (g*b) = b := by
    rw [Nat.gcd_mul_left, hc.gcd_eq_one, mul_one, Nat.mul_div_cancel_left _ hg]
  have dg : 6*(g*(c*(a*b))) / (a*b) = 6*g*c := by
    rw [show 6*(g*(c*(a*b))) = (a*b)*(6*g*c) by ring,
      Nat.mul_div_cancel_left _ (Nat.mul_pos ha hb)]
  simp only [charge,ag,bg,dg]
  have hh := mul_le_mul_of_nonneg_left (chi_bound a b)
    (show 0 ≤ 6 * (g : ℤ) * (c : ℤ) by positivity)
  split_ifs at * <;> push_cast at * <;> linarith only [hh]

theorem pair_bound : PairBound := by
  intro d x y hd hx hy dx dy _
  let g := Nat.gcd x y
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hx
  let a := x/g
  let b := y/g
  have ex : g*a = x := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have ey : g*b = y := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have ha : 0 < a := Nat.pos_of_ne_zero (fun h => by rw [h,mul_zero] at ex; omega)
  have hb : 0 < b := Nat.pos_of_ne_zero (fun h => by rw [h,mul_zero] at ey; omega)
  have hcop : a.Coprime b := Nat.coprime_div_gcd_div_gcd hg
  obtain ⟨u,hu⟩ := dvd_trans (show g ∣ x from Nat.gcd_dvd_left _ _) dx
  have ad : a ∣ u := Nat.dvd_of_mul_dvd_mul_left hg (by rw [ex,← hu]; exact dx)
  have bd : b ∣ u := Nat.dvd_of_mul_dvd_mul_left hg (by rw [ey,← hu]; exact dy)
  obtain ⟨c,he⟩ := hcop.mul_dvd_of_dvd_of_dvd ad bd
  have sol := scaled_pair a b g c ha hb hg hcop
  rw [Nat.mul_comm c (a*b), ← he, ← hu, ex, ey] at sol
  exact sol


/-- Signed contribution on an arbitrary common grid, retaining negative correlations. -/
def signedCharge (d x y : ℕ) : ℤ :=
  let a := x / Nat.gcd x y
  let b := y / Nat.gcd x y
  ((6*d / (a*b) : ℕ) : ℤ) * chi a * chi b

theorem scaled_exact (a b g c : ℕ) (ha : 0 < a) (hb : 0 < b)
    (hg : 0 < g) (hc : a.Coprime b) :
    corr (g*(c*(a*b))) (g*a) (g*b) = signedCharge (g*(c*(a*b))) (g*a) (g*b) := by
  rw [corr_stretch g hg, corr_refine a b (a*b) c ha hb (Nat.mul_pos ha hb)
      (dvd_mul_right a b) (dvd_mul_left b a), primitive_corr a b ha hb hc]
  have ag : (g*a)/Nat.gcd (g*a) (g*b) = a := by
    rw [Nat.gcd_mul_left, hc.gcd_eq_one, mul_one, Nat.mul_div_cancel_left _ hg]
  have bg : (g*b)/Nat.gcd (g*a) (g*b) = b := by
    rw [Nat.gcd_mul_left, hc.gcd_eq_one, mul_one, Nat.mul_div_cancel_left _ hg]
  have dg : 6*(g*(c*(a*b))) / (a*b) = 6*g*c := by
    rw [show 6*(g*(c*(a*b))) = (a*b)*(6*g*c) by ring,
      Nat.mul_div_cancel_left _ (Nat.mul_pos ha hb)]
  simp only [signedCharge,ag,bg,dg]
  push_cast
  ring

theorem corr_exact {d x y : ℕ} (hx : 0 < x) (hy : 0 < y)
    (dx : x ∣ d) (dy : y ∣ d) : corr d x y = signedCharge d x y := by
  let g := Nat.gcd x y
  have hg : 0 < g := Nat.gcd_pos_of_pos_left _ hx
  let a := x/g
  let b := y/g
  have ex : g*a = x := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have ey : g*b = y := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have ha : 0 < a := Nat.pos_of_ne_zero (fun h => by rw [h,mul_zero] at ex; omega)
  have hb : 0 < b := Nat.pos_of_ne_zero (fun h => by rw [h,mul_zero] at ey; omega)
  have hcop : a.Coprime b := Nat.coprime_div_gcd_div_gcd hg
  obtain ⟨u,hu⟩ := dvd_trans (show g ∣ x from Nat.gcd_dvd_left _ _) dx
  have ad : a ∣ u := Nat.dvd_of_mul_dvd_mul_left hg (by rw [ex,← hu]; exact dx)
  have bd : b ∣ u := Nat.dvd_of_mul_dvd_mul_left hg (by rw [ey,← hu]; exact dy)
  obtain ⟨c,he⟩ := hcop.mul_dvd_of_dvd_of_dvd ad bd
  have sol := scaled_exact a b g c ha hb hg hcop
  rw [Nat.mul_comm c (a*b), ← he, ← hu, ex, ey] at sol
  exact sol


theorem joint_hits {d x y : ℕ} (hx : 0 < x) (hy : 0 < y)
    (dx : x ∣ d) (dy : y ∣ d) :
    9 * (∑ i ∈ range (3*d), hit d i x * hit d i y) =
      3 * (d : ℤ) + signedCharge d x y := by
  rw [← corr_exact hx hy dx dy]
  have term (i : ℕ) :
      centered d i x * centered d i y =
      9 * (hit d i x * hit d i y) - 3 * hit d i x - 3 * hit d i y + 1 := by
    unfold centered
    ring
  unfold corr
  simp only [term, sum_add_distrib, sum_sub_distrib, ← Finset.mul_sum,
    hit_sum hx dx, hit_sum hy dy, sum_const, card_range, nsmul_eq_mul]
  push_cast
  ring

#print axioms joint_hits

def coeff (x y : ℕ) : ℤ := 9000 + score {x,y}
def gain (x y z : ℕ) : ℤ :=
  12000 + score {x,y} + score {x,z} + score {y,z} - score {x,y,z}

lemma triple_cell (d i x y z : ℕ) :
    1000 - score (grid {x,y,z} d i) =
    -2000 + 6000 * hit d i x + 6000 * hit d i y + 6000 * hit d i z
    - coeff x y * (hit d i x * hit d i y)
    - coeff x z * (hit d i x * hit d i z)
    - coeff y z * (hit d i y * hit d i z)
    + gain x y z * (hit d i x * hit d i y * hit d i z) := by
  have one (a : ℕ) : score {a} = -3000 := by
    rw [score_small _ (by simp)]
    norm_num
  by_cases a : arc d i x <;> by_cases b : arc d i y <;> by_cases c : arc d i z <;>
    (simp only [grid, filter_insert, filter_singleton, hit, coeff, gain];
     simp only [arc] at a b c ⊢; simp [a, b, c, one] <;> ring)

def both (d x y : ℕ) : ℤ := ∑ i ∈ range (3*d), hit d i x * hit d i y
def allHits (d x y z : ℕ) : ℤ :=
  ∑ i ∈ range (3*d), hit d i x * hit d i y * hit d i z

theorem triple_sum {d x y z : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (dx : x ∣ d) (dy : y ∣ d) (dz : z ∣ d) :
    (∑ i ∈ range (3*d), (1000 - score (grid {x,y,z} d i))) =
      12000 * (d : ℤ) - coeff x y * both d x y - coeff x z * both d x z
      - coeff y z * both d y z + gain x y z * allHits d x y z := by
  unfold both allHits
  simp only [triple_cell, sum_add_distrib, sum_sub_distrib, ← Finset.mul_sum,
    hit_sum hx dx, hit_sum hy dy, hit_sum hz dz, sum_const, card_range, nsmul_eq_mul]
  push_cast
  ring

#print axioms triple_sum

lemma gain_nonneg (x y z : ℕ) : 0 ≤ gain x y z := by
  unfold gain
  have h₁ := score_ge {x,y}
  have h₂ := score_ge {x,z}
  have h₃ := score_ge {y,z}
  rcases score_cases {x,y,z} with h|h|h|h|h <;> omega

def ordinary (d x y : ℕ) : Prop :=
  coeff x y * (3 * (d : ℤ) + signedCharge d x y) ≤ 36000 * (d : ℤ)

lemma ordinary_pair {d x y : ℕ} (hx : 0 < x) (hy : 0 < y)
    (dx : x ∣ d) (dy : y ∣ d) (h : ordinary d x y) :
    coeff x y * both d x y ≤ 4000 * (d : ℤ) := by
  unfold ordinary at h
  rw [← joint_hits hx hy dx dy] at h
  unfold both
  linarith only [h]

theorem ordinary_triple {d x y z : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (dx : x ∣ d) (dy : y ∣ d) (dz : z ∣ d)
    (hc : ({x,y,z} : Word).card = 3)
    (hxy : ordinary d x y) (hxz : ordinary d x z) (hyz : ordinary d y z) :
    passes {x,y,z} d := by
  have h : 0 ≤ allHits d x y z := by
    apply sum_nonneg
    intro i _
    unfold hit
    split_ifs <;> norm_num
  have hh := mul_nonneg (gain_nonneg x y z) h
  unfold passes
  simp only [hc, stat, show (3 : ℕ) ≠ 14 by decide, if_false,
    show (-1 : ℤ)^3 = -1 by decide, neg_one_mul, ← sub_eq_add_neg]
  rw [triple_sum hx hy hz dx dy dz]
  linarith only [ordinary_pair hx hy dx dy hxy, ordinary_pair hx hz dx dz hxz,
    ordinary_pair hy hz dy dz hyz, hh]

#print axioms ordinary_triple

lemma gain_distinct {x y z : ℕ} (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z) :
    11000 ≤ gain x y z := by
  have pair (a b : ℕ) (ab : a ≠ b) : 0 ≤ score {a,b} := by
    have h : ({a,b} : Word).card = 2 := by simp [ab]
    rcases score_cases {a,b} with s|s|s|s|s <;> omega
  have hp := pair x y xy
  have hq := pair x z xz
  have hr := pair y z yz
  have ht : ({x,y,z} : Word).card = 3 := by simp [xy,xz,yz]
  unfold gain
  rcases score_cases {x,y,z} with s|s|s|s|s <;> omega

theorem triple_sufficient {d x y z : ℕ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (dx : x ∣ d) (dy : y ∣ d) (dz : z ∣ d)
    (xy : x ≠ y) (xz : x ≠ z) (yz : y ≠ z)
    (h : coeff x y * both d x y + coeff x z * both d x z + coeff y z * both d y z
      ≤ 12000 * (d : ℤ) + 11000 * allHits d x y z) :
    passes {x,y,z} d := by
  have hn : 0 ≤ allHits d x y z := by
    apply sum_nonneg
    intro i _
    unfold hit
    split_ifs <;> norm_num
  have hc : ({x,y,z} : Word).card = 3 := by simp [xy,xz,yz]
  unfold passes
  simp only [hc, stat, show (3 : ℕ) ≠ 14 by decide, if_false,
    show (-1 : ℤ)^3 = -1 by decide, neg_one_mul, ← sub_eq_add_neg]
  rw [triple_sum hx hy hz dx dy dz]
  linarith only [h, mul_le_mul_of_nonneg_right (gain_distinct xy xz yz) hn]

#print axioms triple_sufficient

theorem remaining (main_range : ∀ T : Word, (∀ x ∈ T, 0 < x) →
      T.gcd id = 1 → 3 ≤ T.card → T.card ≤ 13 → passes T (den T))
    (e : EnergyBound) :
    ∀ (n : ℕ) (𝓕 : Finset (Finset ℕ)), (∀ A ∈ 𝓕, A ⊆ Finset.Icc 1 n) → SumIntersecting 𝓕 →
      4 * 𝓕.card ≤ 2 ^ n := energy_reduction main_range pair_bound e

#print axioms remaining
end BergerMani
