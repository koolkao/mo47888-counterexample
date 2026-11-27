# A counterexample to a 2010 MathOverflow conjecture on multinomial expectations of monotone maps

## The conjecture (MathOverflow 47888, daizhuo, 2010)
Source: daizhuo (https://mathoverflow.net/users/7595/daizhuo), "Expectation, multinomial distribution, and monotonicity
(A conjecture)", MathOverflow, 1 December 2010, https://mathoverflow.net/questions/47888. All five revisions of the
question date from 1 December 2010, and the Stack Exchange API reports their licence as CC BY-SA 2.5
(https://creativecommons.org/licenses/by-sa/2.5/). Only the title is quoted verbatim. Below it is restated in our notation, with the conditions
in the original form.

Let n, k be positive integers and S = {p ∈ ℝᵏ : p ≥ 0, Σ pᵢ = 1}. For f : ℤᵏ → ℝᵏ define g : S → ℝᵏ by
g(p) = 𝔼[f(X)], with X ~ Multinomial(n, p). The conjecture is that if f is monotone,

  (x − x̃)ᵀ (f(x) − f(x̃)) ≥ 0 for all x, x̃ ∈ ℤᵏ,

then g is monotone:

  (p − p̃)ᵀ (g(p) − g(p̃)) ≥ 0 for all p, p̃ ∈ S.

The poser notes that it holds when f is affine, and when f is separable with nondecreasing components. As of
26 November 2026 the thread has no answers.

(The domain ℤᵏ and the closed simplex are the poser's. The counterexample below also works if f is allowed on all of ℝ³,
since the same formula is monotone there. It also works on the open simplex, because g is polynomial in p and the
violation is strict, so moving p and p̃ slightly inward keeps it.)

## The conjecture is false: a counterexample with k = 3, valid for every n ≥ 1
Coordinates are written x = (x₁, x₂, x₃). Let

  h(d) = −1 if d < 0, and h(d) = 1 if d ≥ 0, a nondecreasing function on ℤ;
  f(x) = h(x₂ − x₃) · (0, 1, −1).

**f is monotone on all of ℤ³.** Write d = x₂ − x₃ and d̃ = x̃₂ − x̃₃. The first component of f is 0, so

  (x − x̃)ᵀ (f(x) − f(x̃)) = (x₂ − x̃₂)(h(d) − h(d̃)) − (x₃ − x̃₃)(h(d) − h(d̃)) = (d − d̃)(h(d) − h(d̃)) ≥ 0.

The last step holds because h is nondecreasing: d − d̃ and h(d) − h(d̃) never have opposite signs.

**g is not monotone.** With one draw, X is one of the unit vectors eᵢ, with probability pᵢ. Since
h(0) = h(1) = 1 and h(−1) = −1,

  f(e₁) = (0, 1, −1),  f(e₂) = (0, 1, −1),  f(e₃) = (0, −1, 1),

so g(p) = (p₁ + p₂ − p₃) · (0, 1, −1). Take p = (1, 0, 0) and p̃ = (0, 3/4, 1/4). Then

  g(p) − g(p̃) = (1 − 1/2) · (0, 1, −1) = (0, 1/2, −1/2),  p − p̃ = (1, −3/4, −1/4),

and so

  (p − p̃)ᵀ (g(p) − g(p̃)) = −3/8 + 1/8 = −1/4 < 0.

**Every n ≥ 1.** The same f, p and p̃ work for every number of draws n:
- Under p = (1, 0, 0), X = (n, 0, 0), so g(p) = (0, 1, −1).
- Under p̃, let B ~ Binomial(n, 1/4) count the draws of category 3. Then X₂ − X₃ = n − 2B, so f(X) = −(0, 1, −1)
  exactly when B > n/2, and g(p̃) = (1 − 2 ℙ(B > n/2)) · (0, 1, −1).
- Hence (p − p̃)ᵀ (g(p) − g(p̃)) = (−1/2) · 2 ℙ(B > n/2) = −ℙ(B > n/2) ≤ −ℙ(B = n) = −4⁻ⁿ < 0.

For n = 1, …, 5 this gives −1/4, −1/16, −5/32, −13/256, −53/512, which `verify.py` confirms by exact computation.
Padding f with zero components, f(x) = h(x₂ − x₃) · (0, 1, −1, 0, …, 0), gives a counterexample for every k ≥ 3. We make
no claim about k ≤ 2.

f is also a subgradient selection of the convex function ψ(x) = |x₂ − x₃|, since h(0) = 1 ∈ [−1, 1]. So the conjecture
fails even for (sub)gradients of convex potentials.

**A second example (n = 1 only), from a piecewise-linear convex potential.** Let
φ(x) = max(x₁ + x₂ + x₃, x₁ + x₂ − x₃, x₁ − x₂ + x₃), with gradients v₁ = (1, 1, 1), v₂ = (1, 1, −1) and v₃ = (1, −1, 1).
Let f(x) be the gradient of a maximizing term, with ties broken as follows: at eᵢ choose vᵢ (all three terms attain
the maximum at e₁, the first two at e₂, and the first and third at e₃); at every other point choose the first maximizing term in the
order v₁, v₂, v₃. This is the rule implemented in `verify.py`.

Any such selection is monotone. If term i attains the maximum at x and term j attains it at x̃, then
(x − x̃)·(vᵢ − vⱼ) = (vᵢ·x − vⱼ·x) + (vⱼ·x̃ − vᵢ·x̃) ≥ 0, since both brackets are nonnegative.

For n = 1, p = (0, 1/2, 1/2) and p̃ = (1, 0, 0), the value is −1. We claim this example only for n = 1; its behaviour
for larger n depends on the tie-breaking rule (with the rule above, g is constant for n ≥ 2).

## Why this happens
For n = 1, g(p) = F p, where F is the matrix whose columns are f(e₁), …, f(eₖ). So only the vertex values of f
enter g. Monotonicity of f gives (eᵢ − eⱼ)ᵀ F (eᵢ − eⱼ) ≥ 0 for the vertex directions. Monotonicity of g needs
vᵀ F v ≥ 0 for every v with Σ vᵢ = 0, that is, (F + Fᵀ)/2 positive semidefinite on that plane. The vertex directions do
not imply this when k ≥ 3.

## Verification
- `verify.py` uses exact rational arithmetic and asserts the numerical values quoted above (n = 1, …, 5 for the step
  field, n = 1 for the second example). It computes g in three ways:
  - the closed form (n = 1 only);
  - enumeration of the multinomial probability mass function n!/∏xᵢ! · ∏pᵢ^xᵢ over count vectors;
  - the sum over the kⁿ ordered outcomes of n draws used in the Lean file.

  For n ≥ 2 the last two are compared. It also asserts that the closed form −ℙ(Bin(n, 1/4) > n/2) matches for
  n = 1, …, 12, and checks monotonicity of both fields on the box [−4, 4]³ (a sanity check only; the proofs are above).
- `MO47888Counterexample.lean` is a standalone Lean 4 / Mathlib file. It contains our own formal statement of the
  conjecture, `MO47888.Conjecture`, written directly from the MathOverflow text:
  - `Simplex k` is the closed simplex in ℝᵏ;
  - `IsMonotoneField f` is the inner-product condition for f : ℤᵏ → ℝᵏ (as `Fin k → ℤ` to `Fin k → ℝ`);
  - `multinomialExpectation n p f` is 𝔼[f(X)] for X ~ Multinomial(n, p), written as a sum over the ordered outcomes
    s : Fin n → Fin k of n independent draws, with weight ∏ₜ p(sₜ) and count vector Xᵢ = #{t : sₜ = i};
  - `Conjecture` quantifies over all positive n and k, all monotone f, and all p, p̃ in the simplex.

  It proves `MO47888.not_conjecture : ¬ Conjecture` with the step-function counterexample at n = 1. The argument above
  proves the claim for every n ≥ 1, and `verify.py` checks that formula exactly for 1 ≤ n ≤ 12. Neither the general-n
  claim, the extension to k ≥ 3, nor the second example is formalized.
  - It compiles with `lake env lean MO47888Counterexample.lean` inside a Lake project that depends on Mathlib at commit
    0df444a with Lean v4.33.1. It is not a Lake project itself. It also compiles against a newer Mathlib (Lean v4.36).
  - `#print axioms MO47888.not_conjecture` reports `[propext, Classical.choice, Quot.sound]` on both.
- An independent formal statement of the conjecture, by @LDJAI, is Left to Solve PR #1010:
  https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/1010 (open as of 26 November 2026). Our statement was
  written separately and does not reuse it. Separately, on 26 November 2026 we checked a refutation of the PR's statement
  (head commit 365d4317c7c9c7924e1d06c1e5ee036bba2371f9) locally with Left to Solve's checking script; it is not part of
  this repository and will be submitted there only if that statement is merged.

## Credit
- Conjecture: daizhuo (MathOverflow 47888, 2010, CC BY-SA 2.5).
- Independent formal statement on Left to Solve: @LDJAI (PR #1010).
- Counterexample, our Lean statement and its Lean proof: Ming-Chih Kao (@koolkao), with AI assistance (Claude Code;
  reviewed by other models).
- Literature check: see `NOVELTY.md`. We found no prior resolution of the question in the sources searched; the n = 1
  mechanism is elementary and may be folklore in monotone-operator theory.

## Licence
Our code, Lean files and documentation in this repository are under the Apache License 2.0 (`LICENSE`). The exception is
the MathOverflow question: its quoted title and our restatement of its conjecture are adapted from daizhuo's post and
are licensed under CC BY-SA 2.5 (https://creativecommons.org/licenses/by-sa/2.5/). This applies both here and in the
opening comment of `MO47888Counterexample.lean`. The mathematics of the counterexample is our own.
