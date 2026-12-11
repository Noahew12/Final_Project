#!/usr/bin/env python3
"""Generate the certified one-variable numerical checks for Lemmas 13.7 and 13.8
(Appendices B and C of Campos-Griffiths-Morris-Sahasrabudhe).

Every check has the form  S(y) <= T  for y in an interval, where S is one of the "shapes"
of `NearDiag/AppendixBC0.lean`.  We split the interval into pieces; on each piece the shape
lemma replaces every logarithm by a tangent or a chord, which leaves a convex quadratic in y,
and the two endpoint inequalities are checked by `norm_num` in exact rational arithmetic.
All logarithms are bounded via certified bounds for log 2, 3, 5, 7, 11, 13, 17, 19.

Usage:  python3 tools/gen_appendixBC.py   (writes lean/ExponentialRamsey/NearDiag/AppendixB1.lean
        and AppendixC1.lean)
"""
from fractions import Fraction as Fr
from math import log, floor, ceil
import bisect, os, sys

PR = [2, 3, 5, 7, 11, 13, 17, 19]
LO = {2: Fr('0.6931471803'), 3: Fr('1.09861228'), 5: Fr('1.6094379'), 7: Fr('1.94591013'),
      11: Fr('2.39789525'), 13: Fr('2.56494933'), 17: Fr('2.83321334'), 19: Fr('2.9444389')}
HI = {2: Fr('0.6931471808'), 3: Fr('1.0986123'), 5: Fr('1.60943792'), 7: Fr('1.94591017'),
      11: Fr('2.3978953'), 13: Fr('2.56494938'), 17: Fr('2.83321335'), 19: Fr('2.944439')}
LEANB = {2: ['log2_lb', 'log2_ub'], 3: ['log3_bounds.1', 'log3_bounds.2'],
         5: ['log5_bounds.1', 'log5_bounds.2'], 7: ['log7_bounds.1', 'log7_bounds.2'],
         11: ['log11_bounds.1', 'log11_bounds.2'], 13: ['log13_bounds.1', 'log13_bounds.2'],
         17: ['log17_bounds.1', 'log17_bounds.2'], 19: ['log19_bounds.1', 'log19_bounds.2']}


def factor(n):
    e = {}
    for p in PR:
        while n % p == 0:
            n //= p
            e[p] = e.get(p, 0) + 1
    return e if n == 1 else None


def factor_q(q):
    a = factor(q.numerator)
    b = factor(q.denominator)
    if a is None or b is None:
        return None
    return {p: a.get(p, 0) - b.get(p, 0) for p in PR}


SMOOTH = sorted(set(Fr(p, q) for p in range(1, 600) for q in range(1, 600)
                    if factor(p) is not None and factor(q) is not None))
SMOOTHF = [float(s) for s in SMOOTH]


def nearest_smooth(t):
    i = bisect.bisect_left(SMOOTHF, t)
    best = None
    for j in (i - 1, i, i + 1):
        if 0 <= j < len(SMOOTH):
            if best is None or abs(SMOOTHF[j] - t) < abs(float(best) - t):
                best = SMOOTH[j]
    return best


def round_down(x, d=10):
    s = Fr(10) ** d
    return Fr(floor(x * s), s)


def round_up(x, d=10):
    s = Fr(10) ** d
    return Fr(ceil(x * s), s)


def lit(q):
    """A Lean real literal for the rational q."""
    q = Fr(q)
    if q.denominator == 1:
        return f"({q.numerator} : ℝ)"
    return f"({q.numerator} / {q.denominator} : ℝ)"


def dec(q):
    """A (parenthesised) decimal/fraction literal for a rounded bound."""
    return lit(q)


class Anchors:
    """Certified bounds for logarithms of smooth rationals."""

    def __init__(self, prefix):
        self.prefix = prefix
        self.items = {}  # q -> (name, lo, hi)
        self.used = set()

    def get(self, q):
        q = Fr(q)
        if q not in self.items:
            e = factor_q(q)
            assert e is not None, q
            lo = sum((c * LO[p] if c > 0 else c * HI[p]) for p, c in e.items())
            hi = sum((c * HI[p] if c > 0 else c * LO[p]) for p, c in e.items())
            name = f"{self.prefix}{len(self.items)}"
            self.items[q] = (name, round_down(lo), round_up(hi), e)
        return self.items[q]

    def lo(self, q):
        return self.get(q)[1]

    def hi(self, q):
        return self.get(q)[2]

    def name(self, q):
        self.used.add(Fr(q))
        return self.get(q)[0]

    def emit(self):
        out = []
        for q, (name, lo, hi, e) in self.items.items():
            if q not in self.used:
                continue
            exps = [e[p] for p in PR]
            powers = " * ".join(f"({p} : ℝ) ^ ({c} : ℤ)" for p, c in zip(PR, exps))
            rhs = " + ".join(f"({c} : ℝ) * Real.log {p}" for p, c in zip(PR, exps))
            used = [b for p, c in zip(PR, exps) if c != 0 for b in LEANB[p]]
            if not used:
                used = ['log2_lb']
            out.append(f"""theorem {name} : {dec(lo)} ≤ Real.log {lit(q)} ∧ Real.log {lit(q)} ≤ {dec(hi)} := by
  have e : Real.log {lit(q)} = {rhs} := by
    rw [show {lit(q)} = {powers} by norm_num, log_smooth8]
    push_cast; ring
  rw [e]
  constructor <;> linarith [{', '.join(used)}]
""")
        return "\n".join(out)


def ub_log(A, z, proof=False):
    """An upper bound U >= log z (z > 0 rational) and a proof term string."""
    z = Fr(z)
    if factor_q(z) is not None:
        return A.hi(z), (f"({A.name(z)}).2" if proof else None)
    s = nearest_smooth(float(z))
    U = A.hi(s) + z / s - 1
    if not proof:
        return U, None
    proof = (f"(by have h := log_le_tangent (z := {lit(z)}) (z₀ := {lit(s)}) (by norm_num) (by norm_num); "
             f"have h2 := ({A.name(s)}).2; norm_num at h h2 ⊢; linarith)")
    return U, proof


# ---------------------------------------------------------------------------------------
# Shape A:  P0 + P1*y + y*log(W0 + W1*y) - xlog y <= T  on [y1, y2]  (y1 >= 0)


def shapeA_Q(p0, p1, W0, W1, w0, Lw, v0, Lv, y):
    return (p0 + v0) + (p1 + Lw - 1 + W0 / w0 - Lv - 1) * y + (W1 / w0) * y * y


def shapeA_try(A, p0, p1, W0, W1, T, y1, y2):
    ym = (y1 + y2) / 2
    best = None
    wcands = set()
    for t in (W0 + W1 * ym, W0 + W1 * y1, W0 + W1 * y2, W0 + W1 * (y1 + 3 * y2) / 4,
              W0 + W1 * (3 * y1 + y2) / 4):
        wcands.add(nearest_smooth(float(t)))
    vcands = set()
    for t in (ym, (y1 + 3 * y2) / 4, (3 * y1 + y2) / 4, y2, max(y1, Fr(1, 10 ** 6))):
        if t > 0:
            vcands.add(nearest_smooth(float(t)))
    for w0 in wcands:
        for v0 in vcands:
            if w0 <= 0 or v0 <= 0:
                continue
            Lw = A.hi(w0)
            Lv = A.lo(v0)
            q1 = shapeA_Q(p0, p1, W0, W1, w0, Lw, v0, Lv, y1)
            q2 = shapeA_Q(p0, p1, W0, W1, w0, Lw, v0, Lv, y2)
            m = max(q1, q2)
            if m <= T and (best is None or m < best[0]):
                best = (m, w0, v0)
    return best


def grid_pieces(try_fn, ya, yb, step):
    """Greedy partition of [ya, yb] into pieces [y_i, y_{i+1}] with endpoints on a grid."""
    pieces = []
    y1 = Fr(ya)
    while y1 < yb:
        # largest y2 on the grid that works
        lo_k = 1
        hi_k = int((Fr(yb) - y1) / step) + 1
        best = None
        # try decreasing lengths
        k = hi_k
        while k >= 1:
            y2 = min(y1 + k * step, Fr(yb))
            r = try_fn(y1, y2)
            if r is not None:
                best = (y2, r)
                break
            k = k // 2 if k > 8 else k - 1
        if best is None:
            # refine step
            if step > Fr(1, 10 ** 6):
                sub = grid_pieces(try_fn, y1, min(y1 + step, Fr(yb)), step / 10)
                if sub is None:
                    return None
                pieces.extend(sub)
                y1 = min(y1 + step, Fr(yb))
                continue
            print("FAILED at", float(y1), file=sys.stderr)
            return None
        # try to extend greedily by single steps
        y2, r = best
        while y2 < yb:
            y3 = min(y2 + step, Fr(yb))
            r3 = try_fn(y1, y3)
            if r3 is None:
                break
            y2, r = y3, r3
        pieces.append((y1, y2, r))
        y1 = y2
    return pieces


def emit_cases(name, header, pieces, piece_term):
    """`theorem name ... := by <case split over pieces>`."""
    lines = [header]
    n = len(pieces)
    for i, (y1, y2, r) in enumerate(pieces):
        lo_h = "h0" if i == 0 else f"(le_of_lt (not_le.1 c{i - 1}))"
        if i < n - 1:
            lines.append(f"  by_cases c{i} : y ≤ {lit(y2)}")
            lines.append(f"  · exact {piece_term(y1, y2, r, lo_h, f'c{i}')}")
        else:
            lines.append(f"  exact {piece_term(y1, y2, r, lo_h, 'h1')}")
    return "\n".join(lines) + "\n"


def gen_shapeA(A, name, P0expr, P1expr, P0proof, P1proof, p0, p1, W0, W1, T, ya, yb, step):
    pieces = grid_pieces(lambda a, b: shapeA_try(A, p0, p1, W0, W1, T, a, b), ya, yb, step)
    assert pieces is not None, name

    def term(y1, y2, r, lo_h, hi_h):
        m, w0, v0 = r
        return (f"shapeA (y₁ := {lit(y1)}) (y₂ := {lit(y2)}) (w₀ := {lit(w0)}) (v₀ := {lit(v0)}) "
                f"hP0 hP1 (by norm_num) (by norm_num) (by norm_num) ({A.name(w0)}).2 (by norm_num) "
                f"({A.name(v0)}).1 (by norm_num) (by norm_num) (by norm_num) {lo_h} {hi_h}")

    header = (f"theorem {name} {{y : ℝ}} (h0 : {lit(ya)} ≤ y) (h1 : y ≤ {lit(yb)}) :\n"
              f"    {P0expr} + ({P1expr}) * y + y * Real.log ({lit(W0)} + {lit(W1)} * y) - xlog y ≤ {lit(T)} := by\n"
              f"  have hP0 : {P0expr} ≤ {lit(p0)} := {P0proof}\n"
              f"  have hP1 : {P1expr} ≤ {lit(p1)} := {P1proof}")
    return emit_cases(name, header, pieces, term), len(pieces)


# ---------------------------------------------------------------------------------------
# Shape B (Gibbs): xlog(a0 + a1 y) - xlog(s0 + s1 y) + y log(W0 + W1 y) <= T


def shapeB_try(A, a0, a1, s0_, s1, W0, W1, T, y1, y2):
    a_1 = a0 + a1 * y1
    a_2 = a0 + a1 * y2
    U1, _ = ub_log(A, a_1)
    U2, _ = ub_log(A, a_2)
    A1 = a_1 * U1
    A2 = a_2 * U2
    c1 = (A1 - A2) / (a1 * (y1 - y2))
    c0 = (A2 * a_1 - A1 * a_2) / (a1 * (y1 - y2))
    best = None
    ym = (y1 + y2) / 2
    scands = {nearest_smooth(float(s0_ + s1 * t)) for t in (ym, y1, y2)}
    wcands = {nearest_smooth(float(W0 + W1 * t)) for t in (ym, y1, y2)}
    for s0 in scands:
        for w0 in wcands:
            Ls = A.lo(s0)
            Lw = A.hi(w0)

            def Q(y):
                return (c0 + c1 * (a0 + a1 * y) - (s0_ + s1 * y) * Ls - (s0_ + s1 * y) + s0 +
                        y * (Lw + (W0 + W1 * y) / w0 - 1))
            m = max(Q(y1), Q(y2))
            if m <= T and (best is None or m < best[0]):
                best = (m, s0, w0, A1, A2)
    return best


def gen_shapeB(A, name, a0, a1, s0_, s1, W0, W1, T, ya, yb, step):
    pieces = grid_pieces(lambda a, b: shapeB_try(A, a0, a1, s0_, s1, W0, W1, T, a, b), ya, yb, step)
    assert pieces is not None, name

    def term(y1, y2, r, lo_h, hi_h):
        m, s0, w0, A1, A2 = r
        a_1 = a0 + a1 * y1
        a_2 = a0 + a1 * y2
        U1, p1 = ub_log(A, a_1, True)
        U2, p2 = ub_log(A, a_2, True)
        hA1 = (f"(by rw [show {lit(a0)} + {lit(a1)} * {lit(y1)} = {lit(a_1)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U1)}) (by norm_num) {p1}) (by norm_num))")
        hA2 = (f"(by rw [show {lit(a0)} + {lit(a1)} * {lit(y2)} = {lit(a_2)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U2)}) (by norm_num) {p2}) (by norm_num))")
        return (f"shapeB (a₀ := {lit(a0)}) (a₁ := {lit(a1)}) (y₁ := {lit(y1)}) (y₂ := {lit(y2)}) "
                f"(A₁ := {lit(A1)}) (A₂ := {lit(A2)}) (s₀ := {lit(s0)}) (w₀ := {lit(w0)}) "
                f"(by norm_num) (by norm_num) (by norm_num) {hA1} {hA2} (by norm_num) (by norm_num) "
                f"(by norm_num) ({A.name(s0)}).1 (by norm_num) (by norm_num) (by norm_num) "
                f"({A.name(w0)}).2 (by norm_num) (by norm_num) (by norm_num) {lo_h} {hi_h}")

    header = (f"theorem {name} {{y : ℝ}} (h0 : {lit(ya)} ≤ y) (h1 : y ≤ {lit(yb)}) :\n"
              f"    xlog ({lit(a0)} + {lit(a1)} * y) - xlog ({lit(s0_)} + {lit(s1)} * y) + "
              f"y * Real.log ({lit(W0)} + {lit(W1)} * y) ≤ {lit(T)} := by")
    return emit_cases(name, header, pieces, term), len(pieces)


# ---------------------------------------------------------------------------------------
# Shape C:  K*(p0 + p1 y) + xlog(u0 + u1 y + e) - xlog(u0 + u1 y) + c <= T


def shapeC_try(A, Kb, cb, p0, p1, u0, u1, e, T, y1, y2):
    s1_ = u0 + u1 * y1 + e
    s2_ = u0 + u1 * y2 + e
    U1, _ = ub_log(A, s1_)
    U2, _ = ub_log(A, s2_)
    E1 = s1_ * U1
    E2 = s2_ * U2
    best = None
    ym = (y1 + y2) / 2
    vcands = set()
    for t in (ym, y1, y2, (y1 + 3 * y2) / 4, (3 * y1 + y2) / 4):
        ut = u0 + u1 * t
        if ut > 0:
            vcands.add(nearest_smooth(float(ut)))
    if not vcands:
        vcands.add(Fr(1, 10 ** 4))
    for v0 in vcands:
        if v0 <= 0:
            continue
        Lv = A.lo(v0)

        def Q(y):
            return Kb * (p0 + p1 * y) + (s1_ * U1 if y == y1 else s2_ * U2) - (u0 + u1 * y) * Lv - \
                (u0 + u1 * y) + v0 + cb
        m = max(Q(y1), Q(y2))
        if m <= T and (best is None or m < best[0]):
            best = (m, v0, E1, E2)
    return best


def gen_shapeC(A, name, e, th0, c, p0, p1, u0, u1, T, ya, yb, step):
    q1 = 1 + th0
    Kb = A.hi(q1) + (e - th0) / (1 + th0) + (c * e) / (1 - c * e)
    cb = -(1 + e) * A.lo(q1) - (1 + e) + (1 + th0)
    pieces = grid_pieces(lambda a, b: shapeC_try(A, Kb, cb, p0, p1, u0, u1, e, T, a, b), ya, yb, step)
    assert pieces is not None, name
    Kexpr = (f"(Real.log (1 + {lit(th0)}) + ({lit(e)} - {lit(th0)}) / (1 + {lit(th0)}) - "
             f"Real.log (1 - {lit(c)} * {lit(e)}))")
    cexpr = f"(-(1 + {lit(e)}) * Real.log (1 + {lit(th0)}) - (1 + {lit(e)}) + (1 + {lit(th0)}))"

    def term(y1, y2, r, lo_h, hi_h):
        m, v0, E1, E2 = r
        s1_ = u0 + u1 * y1 + e
        s2_ = u0 + u1 * y2 + e
        U1, pr1 = ub_log(A, s1_, True)
        U2, pr2 = ub_log(A, s2_, True)
        hE1 = (f"(by rw [show {lit(u0)} + {lit(u1)} * {lit(y1)} + {lit(e)} = {lit(s1_)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U1)}) (by norm_num) {pr1}) (by norm_num))")
        hE2 = (f"(by rw [show {lit(u0)} + {lit(u1)} * {lit(y2)} + {lit(e)} = {lit(s2_)} by norm_num]; "
               f"exact le_of_le_of_eq (xlog_le_of (U := {lit(U2)}) (by norm_num) {pr2}) (by norm_num))")
        return (f"shapeC (y₁ := {lit(y1)}) (y₂ := {lit(y2)}) (E₁ := {lit(E1)}) (E₂ := {lit(E2)}) "
                f"(v₀ := {lit(v0)}) hK hc (by norm_num) (by norm_num) (by norm_num) (by norm_num) "
                f"(by norm_num) (by norm_num) {hE1} {hE2} (by norm_num) ({A.name(v0)}).1 "
                f"(by norm_num) (by norm_num) {lo_h} {hi_h}")

    header = (f"theorem {name} {{y : ℝ}} (h0 : {lit(ya)} ≤ y) (h1 : y ≤ {lit(yb)}) :\n"
              f"    {Kexpr} * ({lit(p0)} + {lit(p1)} * y) + xlog ({lit(u0)} + {lit(u1)} * y + {lit(e)}) - "
              f"xlog ({lit(u0)} + {lit(u1)} * y) + {cexpr} ≤ {lit(T)} := by\n"
              f"  have hK : {Kexpr} ≤ {lit(Kb)} := by\n"
              f"    have h1 := ({A.name(q1)}).2\n"
              f"    have h2 := neg_log_one_sub_le (z := {lit(c)} * {lit(e)}) (by norm_num) (by norm_num)\n"
              f"    rw [show (1 : ℝ) + {lit(th0)} = {lit(q1)} by norm_num]\n"
              f"    norm_num at h1 h2 ⊢; linarith\n"
              f"  have hc : {cexpr} ≤ {lit(cb)} := by\n"
              f"    have h1 := ({A.name(q1)}).1\n"
              f"    rw [show (1 : ℝ) + {lit(th0)} = {lit(q1)} by norm_num]\n"
              f"    norm_num at h1 ⊢; nlinarith")
    return emit_cases(name, header, pieces, term), len(pieces)


# ---------------------------------------------------------------------------------------

def logs_proof(A, qs):
    hs = []
    for q in qs:
        hs.append(f"({A.name(q)}).1")
        hs.append(f"({A.name(q)}).2")
    return hs


def main():
    root = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lean", "ExponentialRamsey",
                        "NearDiag")
    # ------------------------------- Lemma 13.7 ---------------------------------------
    A = Anchors("lgB")
    TB = Fr(-21, 1000)
    W0, W1 = Fr(117, 200), Fr(31, 20)  # x0 + y
    a0, a1 = Fr(83, 200), Fr(-11, 20)  # 1 - x0
    out = []
    stats = []
    # G side, gamma = 1/5 on [0, 9/100] and gamma = 2/5 on [21/100, 3/4]
    for (nm, e, ya, yb) in (("chkGB1", Fr(1, 5), Fr(0), Fr(9, 100)),
                            ("chkGB3", Fr(2, 5), Fr(21, 100), Fr(3, 4))):
        l1e = 1 - e
        P0expr = f"{lit(a0)} * Real.log {lit(l1e)}"
        P1expr = f"{lit(a1)} * Real.log {lit(l1e)} + Real.log {lit(e)}"
        p0 = a0 * A.hi(l1e)
        p1 = a1 * A.lo(l1e) + A.hi(e)
        hs = ", ".join(logs_proof(A, [l1e, e]))
        P0proof = f"by linarith [{hs}]"
        P1proof = f"by linarith [{hs}]"
        txt, n = gen_shapeA(A, nm, P0expr, P1expr, P0proof, P1proof, p0, p1, W0, W1, TB, ya, yb,
                            Fr(1, 100))
        out.append(txt)
        stats.append((nm, n))
    txt, n = gen_shapeB(A, "chkGB2", a0, a1, a0, a1 + 1, W0, W1, TB, Fr(9, 100), Fr(21, 100), Fr(1, 100))
    out.append(txt)
    stats.append(("chkGB2", n))
    # f side: theta cells
    cellsB = [(Fr(1, 4), Fr(2, 5)), (Fr(2, 5), Fr(11, 20)), (Fr(11, 20), Fr(2, 3))]
    for ci, (t1, t2) in enumerate(cellsB):
        th0 = nearest_smooth(float(1 + (t1 + t2) / 2)) - 1
        for ei, e in enumerate((t1, t2)):
            nm = f"chkFB{ci}{ei}"
            txt, n = gen_shapeC(A, nm, e, th0, Fr(1, 40), W0, W1, a0, a1, TB, Fr(0), Fr(3, 4), Fr(1, 20))
            out.append(txt)
            stats.append((nm, n, float(th0)))
    header = """/-
# Appendix B, part 1: the generated numerical checks for Lemma 13.7

Generated by `tools/gen_appendixBC.py`; do not edit by hand. The line is
`x₀(y) = 117/200 + 11y/20`, so `1 - x₀ = 83/200 - 11y/20` and `x₀ + y = 117/200 + 31y/20`.
-/
import ExponentialRamsey.NearDiag.LogBounds2

namespace ExponentialRamsey

open Real

"""
    with open(os.path.join(root, "AppendixB1.lean"), "w") as f:
        f.write(header + A.emit() + "\n" + "\n".join(out) + "\nend ExponentialRamsey\n")
    print("Lemma 13.7:", stats, "anchors:", len(A.used))
    # ------------------------------- Lemma 13.8 ---------------------------------------
    A = Anchors("lgC")
    TC = Fr(-1, 80) - Fr(1, 2000)
    W0, W1 = Fr(563, 1000), Fr(63, 40)
    a0, a1 = Fr(437, 1000), Fr(-23, 40)
    out = []
    stats = []
    # G side at gamma = 9/19 (theta = 9/10): P0 = m(9/10) + (563/1000) log(5/3),
    # P1 = (23/40) log(5/3) + log(2/5)
    m910 = "(9 / 10 * Real.log (5 / 2) + xlog (9 / 10) - xlog (19 / 10))"
    P0expr = f"({m910} + {lit(W0)} * Real.log (5 / 3))"
    P1expr = f"{lit(Fr(23, 40))} * Real.log (5 / 3) + Real.log (2 / 5)"
    qs = [Fr(5, 2), Fr(9, 10), Fr(19, 10), Fr(5, 3), Fr(2, 5)]
    p0 = (Fr(9, 10) * A.hi(Fr(5, 2)) + Fr(9, 10) * A.hi(Fr(9, 10)) - Fr(19, 10) * A.lo(Fr(19, 10)) +
          W0 * A.hi(Fr(5, 3)))
    p1 = Fr(23, 40) * A.hi(Fr(5, 3)) + A.hi(Fr(2, 5))
    hs = ", ".join(logs_proof(A, qs))
    P0proof = f"by unfold xlog; linarith [{hs}]"
    P1proof = f"by linarith [{hs}]"
    txt, n = gen_shapeA(A, "chkGC", P0expr, P1expr, P0proof, P1proof, p0, p1, W0, W1, TC, Fr(0),
                        Fr(5, 7), Fr(1, 100))
    out.append(txt)
    stats.append(("chkGC", n))
    cellsC = [(Fr(2, 3), Fr(3, 4)), (Fr(3, 4), Fr(83, 100)), (Fr(83, 100), Fr(9, 10))]
    for ci, (t1, t2) in enumerate(cellsC):
        th0 = nearest_smooth(float(1 + (t1 + t2) / 2)) - 1
        for ei, e in enumerate((t1, t2)):
            nm = f"chkFC{ci}{ei}"
            txt, n = gen_shapeC(A, nm, e, th0, Fr(0), W0, W1, a0, a1, TC, Fr(0), Fr(5, 7), Fr(1, 20))
            out.append(txt)
            stats.append((nm, n, float(th0)))
    header = """/-
# Appendix C, part 1: the generated numerical checks for Lemma 13.8

Generated by `tools/gen_appendixBC.py`; do not edit by hand. The line is
`x₀(y) = 563/1000 + 23y/40`, so `1 - x₀ = 437/1000 - 23y/40` and `x₀ + y = 563/1000 + 63y/40`.
-/
import ExponentialRamsey.NearDiag.LogBounds2

namespace ExponentialRamsey

open Real

"""
    with open(os.path.join(root, "AppendixC1.lean"), "w") as f:
        f.write(header + A.emit() + "\n" + "\n".join(out) + "\nend ExponentialRamsey\n")
    print("Lemma 13.8:", stats, "anchors:", len(A.used))


if __name__ == "__main__":
    main()
