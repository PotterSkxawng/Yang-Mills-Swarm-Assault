"""Localised Gaussian-polynomial basis for the holonomy torus Hamiltonian

    H = -x Delta + U(alpha),   U(alpha)=a0 + sum_modes a_k cos(k.alpha)

near a well located at alpha=0.  Wavefunctions are P(alpha) exp(-c |alpha|^2)
with P an even polynomial (Weyl-even subspace).  All matrix elements are exact
3D Gaussian integrals (boundary of the torus is exponentially small for c >= 1).

Pure stdlib.
"""
import math
from eig import sym_eig

# ---------------------------------------------------------------------------
# polynomial algebra in 3 variables: dict (a,b,c)->coeff
# ---------------------------------------------------------------------------
def padd(P, Q, s=1.0):
    out = dict(P)
    for m, c in Q.items():
        out[m] = out.get(m, 0.0) + s * c
        if abs(out[m]) < 1e-16:
            del out[m]
    return out


def pscale(P, s):
    if s == 0.0:
        return {}
    return {m: c * s for m, c in P.items()}


def pmul(P, Q):
    out = {}
    for ma, ca in P.items():
        for mb, cb in Q.items():
            m = (ma[0] + mb[0], ma[1] + mb[1], ma[2] + mb[2])
            out[m] = out.get(m, 0.0) + ca * cb
    return {m: c for m, c in out.items() if abs(c) > 1e-18 * max(1.0, abs(c))}


def pderiv(P, i):
    out = {}
    for m, c in P.items():
        if m[i]:
            mm = list(m)
            mm[i] -= 1
            out[tuple(mm)] = out.get(tuple(mm), 0.0) + c * m[i]
    return out


def plap(P):
    return padd(padd(pderiv(pderiv(P, 0), 0), pderiv(pderiv(P, 1), 1)),
                pderiv(pderiv(P, 2), 2))


def pvar(i):
    m = [0, 0, 0]
    m[i] = 1
    return {tuple(m): 1.0}


X, Y, Z = pvar(0), pvar(1), pvar(2)
R2 = {(2, 0, 0): 1.0, (0, 2, 0): 1.0, (0, 0, 2): 1.0}


# ---------------------------------------------------------------------------
# 1D Gaussian moments
# ---------------------------------------------------------------------------
def gauss1d(n, c):
    """int x^n exp(-c x^2) dx over R."""
    if n % 2:
        return 0.0
    g0 = math.sqrt(math.pi / c)
    res = g0
    for k in range(1, n // 2 + 1):
        res *= (2 * k - 1) / (2.0 * c)
    return res


def Jn(n, k, c):
    """Real J_n such that int x^n exp(-c x^2) exp(i k x) dx = i^n J_n."""
    J0 = math.sqrt(math.pi / c) * math.exp(-k * k / (4.0 * c))
    if n == 0:
        return J0
    Jprev = J0
    Jcur = (k / (2.0 * c)) * J0
    if n == 1:
        return Jcur
    for m in range(1, n):
        Jnext = (k * Jcur - m * Jprev) / (2.0 * c)
        Jprev, Jcur = Jcur, Jnext
    return Jcur


def moment(P, k, c):
    """int P(alpha) exp(-c|alpha|^2) cos(k.alpha) d^3 alpha."""
    s = 0.0
    for (a, b, d), coeff in P.items():
        deg = a + b + d
        if deg % 2:
            continue  # odd total degree integrates to 0 against cos
        sign = 1.0 if (deg // 2) % 2 == 0 else -1.0
        val = Jn(a, k[0], c) * Jn(b, k[1], c) * Jn(d, k[2], c)
        s += coeff * sign * val
    return s


def moment_plain(P, c):
    """int P(alpha) exp(-c|alpha|^2) d^3 alpha."""
    s = 0.0
    for (a, b, d), coeff in P.items():
        s += coeff * gauss1d(a, c) * gauss1d(b, c) * gauss1d(d, c)
    return s


# ---------------------------------------------------------------------------
# local basis
# ---------------------------------------------------------------------------
def mono(a, b, c):
    return {(a, b, c): 1.0}


def even_monomials(D):
    out = []
    for tot in range(0, D + 1, 2):
        for a in range(tot, -1, -1):
            for b in range(tot - a, -1, -1):
                cc = tot - a - b
                out.append((a, b, cc))
    return out


class LocalBasis:
    def __init__(self, D, c, modes, a0=0.0, x=0.25, center=(0.0, 0.0, 0.0)):
        self.D = D
        self.c = c
        self.modes = [(k, a) for k, a in modes if a != 0.0]
        self.a0 = a0
        self.x = x
        self.mons = even_monomials(D)
        self.dim = len(self.mons)
        self.polys = [mono(*m) for m in self.mons]
        self._assemble()

    def _assemble(self):
        mons = self.mons
        n = self.dim
        c = self.c
        S = [[0.0] * n for _ in range(n)]
        H = [[0.0] * n for _ in range(n)]
        for i in range(n):
            Pi = self.polys[i]
            for j in range(i, n):
                Pj = self.polys[j]
                prod = pmul(Pi, Pj)
                sij = moment_plain(prod, 2.0 * c)
                S[i][j] = S[j][i] = sij
                # kinetic: -x int Pi exp(-c r2) Lap(Pj exp(-c r2))
                # grad Pj . alpha
                ag = {}
                for ax in range(3):
                    dp = pderiv(Pj, ax)
                    if dp:
                        ag = padd(ag, pmul({tuple(1 if t == ax else 0 for t in range(3)): 1.0}, dp))
                lap_times = plap(Pj)
                term = padd(lap_times, ag, -4.0 * c)
                term = padd(term, pmul(R2, Pj), 4.0 * c * c)
                term = padd(term, Pj, -6.0 * c)
                kin = -self.x * moment_plain(pmul(Pi, term), 2.0 * c)
                # potential
                pot = self.a0 * sij
                if self.modes:
                    for k, a in self.modes:
                        pot += a * moment(prod, k, 2.0 * c)
                H[i][j] = H[j][i] = kin + pot
        self.S = S
        self.H = H

    def eigs(self, k=None):
        return cholesky_gen(self.S, self.H)


def cholesky_gen(S, H):
    """Generalised symmetric eigenproblem H v = E S v with S positive definite."""
    n = len(S)
    L = [[0.0] * n for _ in range(n)]
    for i in range(n):
        for j in range(i + 1):
            s = S[i][j] - sum(L[i][k] * L[j][k] for k in range(j))
            if i == j:
                if s <= 0:
                    raise ValueError("S not positive definite at %d: %r" % (i, s))
                L[i][i] = math.sqrt(s)
            else:
                L[i][j] = s / L[j][j]
    Linv = [[0.0] * n for _ in range(n)]
    for i in range(n):
        Linv[i][i] = 1.0 / L[i][i]
        for j in range(i):
            Linv[i][j] = -sum(L[i][k] * Linv[k][j] for k in range(j, i)) / L[i][i]
    B = [[0.0] * n for _ in range(n)]
    for i in range(n):
        for j in range(i, n):
            s = 0.0
            for k in range(n):
                Lik = Linv[i][k]
                if Lik == 0.0:
                    continue
                for l in range(n):
                    s += Lik * H[k][l] * Linv[j][l]
            B[i][j] = B[j][i] = s
    return sym_eig(B)
