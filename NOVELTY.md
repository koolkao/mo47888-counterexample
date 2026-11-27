# Novelty check: MathOverflow 47888 (checked 26 November 2026)

**Verdict: no prior answer to or resolution of MathOverflow 47888 found in the sources searched.** We found no published
counterexample or proof. Absence of evidence is not proof of novelty. Separately, the n = 1 mechanism (pairwise
monotonicity at the simplex vertices does not make the linear interpolation monotone) is elementary and may be folklore
in monotone-operator theory, even if it was never applied to this question.

## What we read
- **The MathOverflow thread in full** (Stack Exchange API, question, answers, comments, linked questions):
  https://mathoverflow.net/questions/47888, "Expectation, multinomial distribution, and monotonicity (A conjecture)".
  - It was asked by daizhuo on 2010-12-01.
  - It has 0 answers and 1 comment (ronaf, 2011-01-22): "can you give an example of a monotone function, possibly of
    interest, that is not affine or separable?" There was no reply.
  - The Stack Exchange `linked` query (questions on MathOverflow that link to it) returns none.
  - The poser states two special cases that hold (affine f, and separable f with nondecreasing components) and asks about
    the general case.
  - The question cites no paper. We found no original source beyond the post.
- **Web and arXiv searches** for the key phrases: monotone vector field / monotone operator, multinomial expectation,
  Bernstein operator on the simplex, preservation of monotonicity. Relevant hits, none of which addresses this question:
  - F. Ouimet, *Complete monotonicity of multinomial probabilities and its application to Bernstein estimators on the
    simplex*, J. Math. Anal. Appl. (2018), arXiv:1804.02108. It studies complete monotonicity in a parameter, not monotone
    vector fields.
  - B. R. Draganov, *Shape preserving properties of the Bernstein polynomials with integer coefficients*,
    arXiv:2005.08692 (2020); F. Tripsa and N. R. Pascu, *A monotonicity property of a new Bernstein type operator*,
    arXiv:1803.11176 (2018). Both concern scalar, one-variable shape preservation.
  - F. Ouimet, *The Gaussian product inequality conjecture for multinomial covariances*, arXiv:2209.01505 (2022).
    Unrelated.
  - Shape preservation of Bernstein polynomials over triangles, the nearest classical topic, since g is a vector
    Bernstein-type operator on the simplex: G. Chang and P. J. Davis, *The convexity of Bernstein polynomials over
    triangles*, J. Approx. Theory 40 (1984) 11-28, and the literature citing it on convexity of Bernstein-Bezier
    surfaces. That literature concerns convexity of scalar functions, not monotonicity of vector fields, and we found
    no treatment of the question there (secondary sources only; we did not read the 1984 paper in full).
  - Searches on monotone-operator and barycentric-interpolation phrases found nothing on this question.
- **Left to Solve** (lefttosolve.com catalogue and the GuillaumeBAUD-coder/open-math-agents pull requests, searched by
  problem id): as of 26 November 2026 the only formalization there is an independent statement by @LDJAI, PR #1010 (open, awaiting review),
  which states the conjecture as open. No disproof has been submitted there. We did not search other formalization
  projects beyond a general web search.

## Observation relevant to novelty
For n = 1, g(p) = sum_i p_i f(e_i) = F p is the linear interpolation of the values of f at the simplex vertices, F being
the matrix whose columns are f(e_i). Only these vertex values enter g. On them, monotonicity of f gives
(e_i - e_j)ᵀ F (e_i - e_j) >= 0, but it does not make the quadratic form v ↦ vᵀ F v nonnegative on the whole tangent
plane {v : sum v_i = 0}, which monotonicity of g requires. This
is a standard kind of observation in monotone-operator theory, but we did not find it applied to this question.
