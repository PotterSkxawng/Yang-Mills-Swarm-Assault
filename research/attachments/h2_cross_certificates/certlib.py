"""Exact rational linear algebra and rational-interval certificates.

Pure Python stdlib (fractions only).  All predicates are exact Fraction
arithmetic; no floating point enters any certificate.

Conventions:
  * matrices are lists of lists of Fraction
  * is_pd(M) is an exact Sylvester/LDL test for positive definiteness
  * eig_max_interval / generalized_eig_max_interval return rational brackets
    [lo, hi] proved to contain the exact eigenvalue.
"""
from fractions import Fraction as F


def mat(rows):
    return [[F(x) for x in row] for row in rows]


def zeros(n, m):
    return [[F(0) for _ in range(m)] for _ in range(n)]


def eye(n):
    return [[F(1) if i == j else F(0) for j in range(n)] for i in range(n)]


def transpose(A):
    return [list(r) for r in zip(*A)]


def add(A, B):
    return [[a + b for a, b in zip(ra, rb)] for ra, rb in zip(A, B)]


def sub(A, B):
    return [[a - b for a, b in zip(ra, rb)] for ra, rb in zip(A, B)]


def scale(A, s):
    s = F(s)
    return [[s * a for a in r] for r in A]


def mul(A, B):
    n, k, m = len(A), len(B), len(B[0])
    return [[sum((A[i][t] * B[t][j] for t in range(k)), F(0))
             for j in range(m)] for i in range(n)]


def sym(A):
    return all(A[i][j] == A[j][i] for i in range(len(A)) for j in range(len(A)))


def is_pd(A):
    """Exact Sylvester test: symmetric A is positive definite iff all
    leading pivots of Gaussian elimination without pivoting are > 0."""
    n = len(A)
    if n == 0:
        return True
    if not sym(A):
        raise ValueError("is_pd requires a symmetric matrix")
    B = [row[:] for row in A]
    for k in range(n):
        piv = B[k][k]
        if piv <= 0:
            return False
        for i in range(k + 1, n):
            f = B[i][k] / piv
            for j in range(k + 1, n):
                B[i][j] -= f * B[k][j]
    return True


def inverse(A):
    n = len(A)
    M = [row[:] + [F(1) if i == j else F(0) for j in range(n)]
         for i, row in enumerate(A)]
    for col in range(n):
        piv = None
        for r in range(col, n):
            if M[r][col] != 0:
                piv = r
                break
        if piv is None:
            raise ValueError("singular matrix")
        M[col], M[piv] = M[piv], M[col]
        pv = M[col][col]
        M[col] = [x / pv for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != 0:
                f = M[r][col]
                M[r] = [x - f * y for x, y in zip(M[r], M[col])]
    return [row[n:] for row in M]


def block(A, rows, cols):
    return [[A[i][j] for j in cols] for i in rows]


def eig_max_interval(A, tol=F(1, 10**12)):
    """Rational bracket [lo,hi] containing lambda_max(A), using
    lambda_max(A) < t  <=>  t*I - A positive definite (symmetric A)."""
    assert sym(A)
    n = len(A)
    I = eye(n)
    rowmax = max(sum(abs(x) for x in row) for row in A) if n else F(0)
    hi = rowmax + 1
    while not is_pd(sub(scale(I, hi), A)):
        hi *= 2
    lo = -hi
    assert not is_pd(sub(scale(I, lo), A))
    while hi - lo > tol:
        mid = (lo + hi) / 2
        if is_pd(sub(scale(I, mid), A)):
            hi = mid
        else:
            lo = mid
    return lo, hi


def eig_min_interval(A, tol=F(1, 10**12)):
    lo, hi = eig_max_interval(scale(A, -1), tol)
    return -hi, -lo


def generalized_eig_max_interval(S, B, tol=F(1, 10**12)):
    """For symmetric S>0 and symmetric B (here B>=0), bracket the largest
    eigenvalue of S^{-1}B via  lambda > lambda_max  <=>  lambda*S - B > 0."""
    assert sym(S) and sym(B) and is_pd(S)
    n = len(S)
    hi = F(1)
    while not is_pd(sub(scale(S, hi), B)):
        hi *= 2
    lo = F(0)
    if is_pd(scale(S, F(0)) - B if False else sub(scale(S, lo), B)):
        # B negative definite (not expected in applications); bracket negative
        lo = -hi
        while is_pd(sub(scale(S, lo), B)):
            lo *= 2
    while hi - lo > tol:
        mid = (lo + hi) / 2
        if is_pd(sub(scale(S, mid), B)):
            hi = mid
        else:
            lo = mid
    return lo, hi


def root_interval(a, q, tol=F(1, 10**18)):
    """Rational bracket [lo,hi] for the nonnegative q-th root of a>=0."""
    a = F(a)
    if a == 0:
        return F(0), F(0)
    assert a > 0 and q >= 1
    lo, hi = F(0), F(1)
    while hi ** q < a:
        hi *= 2
    while hi - lo > tol:
        mid = (lo + hi) / 2
        if mid ** q <= a:
            lo = mid
        else:
            hi = mid
    return lo, hi


def pow_interval(a, p, q, tol=F(1, 10**18)):
    """Rational bracket for a^(p/q), a>=0, integers p>=0, q>=1."""
    a = F(a)
    if p == 0:
        return F(1), F(1)
    return root_interval(a ** p, q, tol)


def decimal_interval(iv, digits=15):
    lo, hi = iv
    # both nonnegative/negative handled with Decimal via string? Use float for display only.
    return float(lo), float(hi)
