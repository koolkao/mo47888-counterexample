import Mathlib

/-!
# A counterexample to the MathOverflow 47888 conjecture

Conjecture (daizhuo, https://mathoverflow.net/questions/47888, 2010). Let `n, k` be positive
integers and `S = {p ∈ ℝᵏ : p ≥ 0, ∑ pᵢ = 1}`. For `f : ℤᵏ → ℝᵏ` let `g(p) = 𝔼[f(X)]` with
`X ~ Multinomial(n, p)`. If `f` is monotone, `(x - x̃)ᵀ (f(x) - f(x̃)) ≥ 0` for all `x, x̃ ∈ ℤᵏ`,
then `g` is monotone, `(p - p̃)ᵀ (g(p) - g(p̃)) ≥ 0` for all `p, p̃ ∈ S`.
(Restated from the MathOverflow post by daizhuo, CC BY-SA 2.5; the code in this file is Apache-2.0.)

Encoding. `Fin k` indexes the categories. The multinomial expectation is written as a sum over the
`kⁿ` ordered outcomes `s : Fin n → Fin k` of `n` independent draws: outcome `s` has probability
`∏ₜ p (s t)`, and its count vector is `X i = #{t | s t = i}`. Grouping the outcomes by their count
vector gives the multinomial weights `n! / ∏ xᵢ! · ∏ pᵢ^xᵢ`, so this is `𝔼[f(X)]`.

Counterexample (`n = 1`, `k = 3`, coordinates indexed `0, 1, 2`): `f x = h (x 1 - x 2) • (0, 1, -1)`
with `h d = -1` for `d < 0` and `h d = 1` otherwise, `p = (1, 0, 0)`, `p̃ = (0, 3/4, 1/4)`.
Then `(p - p̃)ᵀ (g(p) - g(p̃)) = -1/4`. (The same data fail for every `n ≥ 1`; see README.md.)
-/

namespace MO47888

open Finset

/-- The closed probability simplex in `ℝᵏ`. -/
def Simplex (k : ℕ) : Set (Fin k → ℝ) :=
  {p | (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1}

/-- `f : ℤᵏ → ℝᵏ` is monotone: `(x - y)ᵀ (f x - f y) ≥ 0` for all `x, y ∈ ℤᵏ`. -/
def IsMonotoneField {k : ℕ} (f : (Fin k → ℤ) → Fin k → ℝ) : Prop :=
  ∀ x y : Fin k → ℤ, 0 ≤ ∑ i, ((x i : ℝ) - y i) * (f x i - f y i)

/-- The count vector of an ordered outcome `s` of `n` draws: `X i = #{t | s t = i}`. -/
def counts {n k : ℕ} (s : Fin n → Fin k) : Fin k → ℤ :=
  fun i => ((univ.filter (fun t => s t = i)).card : ℤ)

/-- `g(p) = 𝔼[f(X)]`, `X ~ Multinomial(n, p)`, as a sum over ordered outcomes. -/
noncomputable def multinomialExpectation {k : ℕ} (n : ℕ) (p : Fin k → ℝ)
    (f : (Fin k → ℤ) → Fin k → ℝ) : Fin k → ℝ :=
  fun j => ∑ s : Fin n → Fin k, (∏ t, p (s t)) * f (counts s) j

/-- The conjecture of MathOverflow 47888. -/
def Conjecture : Prop :=
  ∀ n k : ℕ, 0 < n → 0 < k →
    ∀ f : (Fin k → ℤ) → Fin k → ℝ, IsMonotoneField f →
      ∀ p ∈ Simplex k, ∀ q ∈ Simplex k,
        0 ≤ ∑ j, (p j - q j) * (multinomialExpectation n p f j - multinomialExpectation n q f j)

/-! ## The counterexample -/

/-- A nondecreasing step function on `ℤ`. -/
def step (d : ℤ) : ℝ := if d < 0 then -1 else 1

lemma step_monotone (a b : ℤ) : 0 ≤ ((a : ℝ) - b) * (step a - step b) := by
  unfold step
  by_cases ha : a < 0 <;> by_cases hb : b < 0
  · simp [ha, hb]
  · have h1 : (a : ℝ) < 0 := by exact_mod_cast ha
    have h2 : (0 : ℝ) ≤ b := by exact_mod_cast not_lt.mp hb
    simp only [ha, hb, if_true, if_false]
    nlinarith
  · have h1 : (b : ℝ) < 0 := by exact_mod_cast hb
    have h2 : (0 : ℝ) ≤ a := by exact_mod_cast not_lt.mp ha
    simp only [ha, hb, if_true, if_false]
    nlinarith
  · simp [ha, hb]

/-- The direction `(0, 1, -1)`. -/
def dir : Fin 3 → ℝ := ![0, 1, -1]

/-- The field `f x = step (x 1 - x 2) • (0, 1, -1)`. -/
noncomputable def field (x : Fin 3 → ℤ) : Fin 3 → ℝ :=
  fun i => step (x 1 - x 2) * dir i

/-- `field` is monotone on all of `ℤ³`: the sum equals `(dₓ - d_y) (step dₓ - step d_y)`
with `d = x 1 - x 2`. -/
lemma field_monotone : IsMonotoneField field := by
  intro x y
  have key := step_monotone (x 1 - x 2) (y 1 - y 2)
  simp only [Fin.sum_univ_three, field, dir, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  push_cast at key
  nlinarith [key]

/-- With one draw, the expectation is `∑ᵢ pᵢ f(eᵢ)`. -/
lemma multinomialExpectation_one (p : Fin 3 → ℝ) (j : Fin 3) :
    multinomialExpectation 1 p field j =
      ∑ i : Fin 3, p i * field (counts (fun _ : Fin 1 => i)) j := by
  unfold multinomialExpectation
  rw [← (Equiv.funUnique (Fin 1) (Fin 3)).symm.sum_comp]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  have hs : (Equiv.funUnique (Fin 1) (Fin 3)).symm i = fun _ => i := by
    funext t; simp [Equiv.funUnique]
  rw [hs]
  simp

lemma field_e0 : field (counts (fun _ : Fin 1 => (0 : Fin 3))) = dir := by
  funext i; simp [field, counts, step, Fin.ext_iff]

lemma field_e1 : field (counts (fun _ : Fin 1 => (1 : Fin 3))) = dir := by
  funext i; simp [field, counts, step, Fin.ext_iff]

lemma field_e2 : field (counts (fun _ : Fin 1 => (2 : Fin 3))) = fun i => -dir i := by
  funext i; simp [field, counts, step, Fin.ext_iff]

theorem not_conjecture : ¬ Conjecture := by
  intro h
  have hp : (![1, 0, 0] : Fin 3 → ℝ) ∈ Simplex 3 := by
    refine ⟨fun j => ?_, ?_⟩
    · fin_cases j <;> norm_num
    · simp [Fin.sum_univ_three]
  have hq : (![0, 3/4, 1/4] : Fin 3 → ℝ) ∈ Simplex 3 := by
    refine ⟨fun j => ?_, ?_⟩
    · fin_cases j <;> norm_num
    · simp [Fin.sum_univ_three] <;> norm_num
  have H := h 1 3 one_pos (by norm_num) field field_monotone _ hp _ hq
  simp only [multinomialExpectation_one, Fin.sum_univ_three, field_e0, field_e1, field_e2] at H
  simp [dir] at H
  norm_num at H

end MO47888

#print axioms MO47888.not_conjecture
