# Pre-publication review and responses (26 November 2026)

The required reviewers were Astra 6.2 and Gemini 4 Neon. Fable was also run, before the owner's correction; its
findings were treated as extra input. Raw reviews: `~/dev/lefttosolve/work/reviews/mo47888-prepub/{gemini,fable}.md`
and `~/dev/lefttosolve/work/reviews/mo47888-prepub-astra/astra.md`.

**Verdicts (on the first draft):**
- Astra: fix first. The counterexample is valid, f is monotone on ℤ³, and the Lean theorem is exactly ¬Conjecture.
- Gemini: fix first. Same mathematical verdict.
- Fable: fix first. Same mathematical verdict.

All three independently re-derived −1/4 and the n = 2..5 values. All three point out that the same witness works for
every n ≥ 1, with value −ℙ(Bin(n, 1/4) > n/2).

| # | Finding (who) | Response |
|---|---|---|
| 1 | Second example underspecified for n ≥ 2: the value depends on tie-breaking (Astra, Gemini, Fable) | **Fixed.** The full tie rule is stated (vᵢ at eᵢ, otherwise the first maximizing term), matching `verify.py`. That example is now claimed for n = 1 only, and the n ≥ 2 values are dropped. |
| 2 | "We have not checked larger n" leaves a hole: the same f, p, p̃ work for all n (Astra, Gemini, Fable) | **Fixed.** README proves the value is −ℙ(B > n/2) ≤ −4⁻ⁿ < 0 for every n ≥ 1, and states the k ≥ 3 extension by zero padding. `verify.py` asserts that the enumeration equals this closed form for n = 1..12. Fable's claim that the conjecture is true for k ≤ 2 is **not** included (unchecked); README says "no claim about k ≤ 2". |
| 3 | "Monotonicity of f only constrains the vertex pairs" misstates the hypothesis; "PSD" is loose for a non-symmetric F (Astra, Gemini, Fable) | **Fixed** in README and NOVELTY: only the vertex values enter g; g monotone ⇔ vᵀFv ≥ 0 on Σvᵢ = 0, i.e. (F+Fᵀ)/2 PSD there. |
| 4 | "Accepted by CI, run locally" overstates; PR #1010 is mutable, so pin it; "verbatim" hides the namespace change (Astra, Gemini, Fable) | **Fixed.** README cites PR #1010 head commit 365d4317c7c9c7924e1d06c1e5ee036bba2371f9 and says the definitions match character for character by a mechanical comparison (re-run after the edits: `defs verbatim: True`). It says `main` became `def Conjecture : Prop` with the body identical up to whitespace, in namespace `MO47888`. The checker result is described as a local run of `tools/check.sh` on the pinned environment, not yet submitted. It notes that the `type_of%` file refutes the PR's declaration itself. |
| 5 | Build reproducibility: no lakefile/toolchain in the bundle (Gemini); toolchains actually tested (Fable) | **Fixed in wording.** README says the file must be compiled inside a Lake project with Mathlib 0df444a / Lean v4.33.1. It now compiles on that pin (axioms `[propext, Classical.choice, Quot.sound]`) and on local Lean v4.36. Bundling a lakefile is left to the publisher (main agent). |
| 6 | `verify.py` asserts less than README claims (Astra, Gemini, Fable) | **Fixed.** It asserts box monotonicity, every quoted value (n = 1..5 for the step field, n = 1 for the second), agreement of the computations, and the closed form for n = 1..12. It ends with "all assertions passed". |
| 7 | Novelty: verdict too generous; separate "no answer found" from "may be folklore"; missing triangle Bernstein / monotone-operator searches; bare arXiv IDs; scope of "no linked questions"; date 27 Nov (Astra, Gemini, Fable) | **Fixed.** The verdict reads "no prior answer or resolution found in the sources searched", with a separate folklore caveat. Full citations (authors, titles, years) from the arXiv API were added. Chang & Davis (J. Approx. Theory 40, 1984) was added as the nearest classical topic, with the caveat that only secondary sources were read. A monotone-operator / barycentric-interpolation search is recorded (nothing found). The linked-questions query is described exactly, the Left to Solve search scope is stated, and the date is corrected to 26 Nov 2026. Fable's recollection of Sauer and Dahmen–Micchelli was not added (unverified). |
| 8 | "From a convex potential" wrongly implies the first example is not one (Gemini, Fable) | **Fixed.** README notes that f is a subgradient selection of ψ(x) = \|x₂ − x₃\| and renames the second heading. |
| 9 | Fragile `simp; norm_num` across toolchains (Fable) | **Fixed.** The tactics are `simp [...] <;> norm_num`, so they stay correct whether or not `simp` closes the goal. Both toolchains were tested. (A pure `norm_num [...]` variant failed on the pin and was not used.) |
| 10 | Docstring indexing `h (x₁ - x₂)` vs README `h(x₂ − x₃)` (Fable) | **Fixed.** The docstring writes `x 1 - x 2` with 0-indexing. |
| 11 | Faithfulness to MO domain and simplex variants (Gemini, Fable) | **Checked.** The MO text (read in full via the API) uses f : ℤᵏ → ℝᵏ and the closed simplex. README adds that the counterexample also works on ℝ³ and on the open simplex. |
| 12 | Undated mutable statements ("no answers", "PR open") (Gemini) | **Fixed.** Both are dated 26 November 2026. |
| 13 | Licence for copying @LDJAI's statement into a public archive (Gemini) | **Open, for the owner/publisher.** The open-math-agents repository has no LICENSE file in our clone. Before publishing, either ask @LDJAI or quote only a link and a short excerpt. The file credits @LDJAI and PR #1010 explicitly. |
| 14 | `lefttosolve-proofs-mo-47888.lean` not in the reviewed bundle (Gemini) | It is in the package directory; it was not attached to the review prompt. |

# Round 2 (26 November 2026): own statement, licence, link instead of copy

Changes since round 1:
- `MO47888Counterexample.lean` was rewritten with our own statement `MO47888.Conjecture`, taken directly from the
  MathOverflow text. Its parts are `Simplex`, `IsMonotoneField`, and `multinomialExpectation` as a sum over ordered
  outcomes `Fin n → Fin k`. It no longer contains @LDJAI's PR #1010 text.
- It proves `not_conjecture : ¬ Conjecture` at n = 1. It compiles on Lean v4.33.1 / Mathlib 0df444a and on Lean v4.36,
  with axioms `[propext, Classical.choice, Quot.sound]` on both.
- `verify.py` now uses the same ordered-outcome encoding as the Lean file, in place of PR #1010's recursion.
- The Left to Solve disproof file was moved out of the package, to `~/dev/lefttosolve/prepared/mo-47888.disproof.lean`.
- PR #1010 is linked, not copied. An Apache-2.0 `LICENSE` was added, with a CC BY-SA note for the question text.
- Round-1 items 4 and 14 (verbatim copy, Left to Solve file in the bundle) no longer apply.

Required reviewers: Astra 6.2 and Gemini 4 Neon (`~/dev/lefttosolve/work/reviews/mo47888-prepub2/`).

**Verdicts:**
- Astra: fix the README first. The Lean statement is faithful and `not_conjecture` is its exact negation; no Lean change
  is needed.
- Gemini: fix first, in the README only. The Lean file is clean: the statement is faithful, the encoding has no junk
  values, and the negation is exact with no weakening.

| # | Finding (who) | Response |
|---|---|---|
| 1 | Second example: at e₃ the maximizing terms are the first and third, not "the first two" (Astra, Gemini) | **Fixed.** |
| 2 | Licence version, attribution and scope: verify the version rather than infer it; add the deed URL and author profile; use the same version everywhere; say what Apache covers versus CC BY-SA (Astra, Gemini) | **Fixed.** The Stack Exchange API reports CC BY-SA 2.5 for all five revisions (all on 2010-12-01). The README cites the 2.5 deed URL and daizhuo's profile, and says "CC BY-SA 2.5" in every mention. It says only the title is quoted verbatim. Apache covers our code, Lean files and documentation; CC BY-SA 2.5 covers the adapted question material, including the restatement in the Lean header comment. |
| 3 | Local-checker sentence about an open PR is unqualified (Gemini) | **Fixed.** It is dated 26 Nov 2026, pins head commit 365d4317, and says the file is not part of the repository and will be submitted only if that statement is merged. |
| 4 | General-n verification wording sounds universal; "asserts every number" too broad (Astra, Gemini) | **Fixed.** It now says the argument proves all n, `verify.py` checks 1 ≤ n ≤ 12, and the Lean proof is n = 1. It also says the general-n claim, the k ≥ 3 extension and the second example are not formalized, and narrows the `verify.py` claim to the listed values. |
| 5 | Compilation and axiom output not visible to a text-only reviewer (Astra) | Noted. These were run locally (pinned `fc-pinned` and local v4.36); the publisher can attach the build log. |
