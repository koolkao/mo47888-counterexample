#!/usr/bin/env python3
"""Exact verification of counterexamples to MathOverflow 47888 (multinomial expectation of a monotone field).
Three independent computations of g(p) = E[f(X)], X ~ Multinomial(n, p), in exact rational arithmetic:
  (A) closed form for n = 1: g(p) = sum_i p_i f(e_i);
  (B) enumeration of all count vectors x with the multinomial pmf n!/prod x_i! * prod p_i^x_i;
  (C) the encoding used in MO47888Counterexample.lean: a sum over the k^n ordered outcomes s of n draws,
      with weight prod_t p[s_t] and count vector X_i = #{t : s_t = i}.
Also checks monotonicity of each f on a box of Z^3 (a sanity check; the proof is in README.md)."""
from fractions import Fraction as F
from itertools import product
from math import factorial

E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]

def step_f(x):            # f(x) = h(x2 - x3) * (0, 1, -1), h(d) = -1 if d < 0 else 1   (coordinates 1-indexed)
    h = -1 if x[1] - x[2] < 0 else 1
    return (0, h, -h)

A_ROWS = [(1, 1, 1), (1, 1, -1), (1, -1, 1)]
def maxaff_f(x):          # gradient selection of phi(x) = max(x1+x2+x3, x1+x2-x3, x1-x2+x3)
    vals = [sum(a * b for a, b in zip(v, x)) for v in A_ROWS]
    best = max(vals)
    # tie-breaking: prefer the row matching the unit vector (needed only for which subgradient is chosen;
    # any argmax selection is monotone), else the first argmax
    for i in (0, 1, 2):
        if vals[i] == best and tuple(x) == E[i]:
            return A_ROWS[i]
    return A_ROWS[vals.index(best)]

def dot(a, b): return sum(F(x) * F(y) for x, y in zip(a, b))
def sub(a, b): return tuple(F(x) - F(y) for x, y in zip(a, b))

def g_closed_n1(f, p): return tuple(sum(F(p[i]) * f(E[i])[j] for i in range(3)) for j in range(3))

def g_enum(f, p, n):
    tot = [F(0)] * 3
    for x in product(range(n + 1), repeat=3):
        if sum(x) != n: continue
        w = F(factorial(n), factorial(x[0]) * factorial(x[1]) * factorial(x[2]))
        for i in range(3): w *= F(p[i]) ** x[i]
        fx = f(x)
        for j in range(3): tot[j] += w * fx[j]
    return tuple(tot)

def g_outcomes(f, p, n):
    tot = [F(0)] * 3
    for s in product(range(3), repeat=n):
        w = F(1)
        for t in s: w *= F(p[t])
        x = tuple(sum(1 for t in s if t == i) for i in range(3))
        fx = f(x)
        for c in range(3): tot[c] += w * fx[c]
    return tuple(tot)

def monotone_on_box(f, R):
    pts = list(product(range(-R, R + 1), repeat=3))
    return all(dot(sub(x, y), sub(f(x), f(y))) >= 0 for x in pts for y in pts)

EXPECTED = {"step field": {1: F(-1, 4), 2: F(-1, 16), 3: F(-5, 32), 4: F(-13, 256), 5: F(-53, 512)},
            "max-affine gradient": {1: F(-1)}}
cases = [("step field", step_f, (1, 0, 0), (0, F(3, 4), F(1, 4))),
         ("max-affine gradient", maxaff_f, (0, F(1, 2), F(1, 2)), (1, 0, 0))]
for name, f, p, q in cases:
    print("==", name, "p =", p, "q =", q)
    mono = monotone_on_box(f, 4)
    print("  monotone on [-4,4]^3:", mono); assert mono
    vA = dot(sub(p, q), sub(g_closed_n1(f, p), g_closed_n1(f, q)))
    for n, want in EXPECTED[name].items():
        vB = dot(sub(p, q), sub(g_enum(f, p, n), g_enum(f, q, n)))
        vC = dot(sub(p, q), sub(g_outcomes(f, p, n), g_outcomes(f, q, n)))
        if n == 1:
            print("  n = 1: closed form", vA, "| enumeration", vB, "| ordered outcomes (Lean encoding)", vC)
            assert vA == vB
        else:
            print("  n =", n, ": enumeration", vB, "| ordered outcomes", vC)
        assert vB == vC == want < 0
    if name == "step field":   # closed form for every n: -P(Binomial(n, 1/4) > n/2)
        from math import comb
        for n in range(1, 13):
            closed = -sum(F(comb(n, b)) * F(1, 4) ** b * F(3, 4) ** (n - b) for b in range(n + 1) if 2 * b > n)
            vB = dot(sub(p, q), sub(g_enum(f, p, n), g_enum(f, q, n)))
            assert vB == closed < 0
        print("  n = 1..12: enumeration equals -P(Bin(n,1/4) > n/2) < 0")
print("all assertions passed")
