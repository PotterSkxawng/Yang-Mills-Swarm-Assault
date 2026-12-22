"""Radial (ball-like) bounded potentials on the torus with the localised basis.

U(r) is a function of r=|alpha| (Euclidean), supported inside a ball of radius
< pi/2 so periodic images do not overlap.  Potential matrix elements are
computed by 1D radial Gauss-Legendre quadrature times exact angular averages.
"""
import math
from localb import (padd, pmul, pderiv, plap, pvar, R2, mono,
                    moment_plain, even_monomials, cholesky_gen)


def double_fact(n):
    r = 1.0
    while n > 1:
        r *= n
        n -= 2
    return r


def legendre_nodes(N):
    """Gauss-Legendre nodes/weights on [-1,1] (Newton iteration)."""
    xs = []
    ws = []
    for i in range(1, N + 1):
        x = math.cos(math.pi * (i - 0.25) / (N + 0.5))
        for _ in range(30):
            p0, p1 = 1.0, x
            for k in range(2, N + 1):
                p0, p1 = p1, ((2 * k - 1) * x * p1 - (k - 1) * p0) / k
            dp = N * (x * p1 - p0) / (x * x - 1.0)
            dx = -p1 / dp
            x += dx
            if abs(dx) < 1e-15:
                break
        xs.append(x)
        ws.append(2.0 / ((1.0 - x * x) * dp * dp))
    return xs, ws


def angular_avg(mu):
    """int_{S^2} n^mu dOmega / (subsumed r^deg); returns int over S^2."""
    a, b, c = mu
    if (a % 2) or (b % 2) or (c % 2):
        return 0.0
    deg = a + b + c
    return 4.0 * math.pi * double_fact(a - 1) * double_fact(b - 1) * double_fact(c - 1) / double_fact(deg + 1)


class RadialModel:
    def __init__(self, D, c, x, Ufunc, rmax, nquad=80):
        self.D = D
        self.c = c
        self.x = x
        self.U = Ufunc
        self.rmax = rmax
        self.mons = even_monomials(D)
        self.dim = len(self.mons)
        self.polys = [mono(*m) for m in self.mons]
        self._quad(nquad)
        self._assemble()

    def _quad(self, N):
        xs, ws = legendre_nodes(N)
        L = self.rmax
        self.nodes = [0.5 * L * (x + 1.0) for x in xs]
        self.weights = [0.5 * L * w for w in ws]

    def _radial_ints(self):
        # I[n] = int_0^L r^{n+2} U(r) exp(-2 c r^2) dr  for n = 0..2D
        nmax = 2 * self.D
        I = [0.0] * (nmax + 1)
        c2 = 2.0 * self.c
        for r, w in zip(self.nodes, self.weights):
            f = w * self.U(r) * math.exp(-c2 * r * r)
            p = r * r
            for n in range(nmax + 1):
                I[n] += f * p
                p *= r
        self.I = I

    def _assemble(self):
        self._radial_ints()
        n = self.dim
        c = self.c
        S = [[0.0] * n for _ in range(n)]
        T = [[0.0] * n for _ in range(n)]
        V = [[0.0] * n for _ in range(n)]
        for i in range(n):
            Pi = self.polys[i]
            for j in range(i, n):
                Pj = self.polys[j]
                prod = pmul(Pi, Pj)
                sij = moment_plain(prod, 2.0 * c)
                S[i][j] = S[j][i] = sij
                # potential
                vij = 0.0
                for mu, co in prod.items():
                    A = angular_avg(mu)
                    if A != 0.0:
                        vij += co * A * self.I[mu[0] + mu[1] + mu[2]]
                V[i][j] = V[j][i] = vij
                # kinetic
                ag = {}
                for ax in range(3):
                    dp = pderiv(Pj, ax)
                    if dp:
                        ag = padd(ag, pmul(pvar(ax), dp))
                term = padd(plap(Pj), ag, -4.0 * c)
                term = padd(term, pmul(R2, Pj), 4.0 * c * c)
                term = padd(term, Pj, -6.0 * c)
                kin = -self.x * moment_plain(pmul(Pi, term), 2.0 * c)
                T[i][j] = T[j][i] = kin
        self.S = S
        self.T = T
        self.V = V
        self.H = [[T[i][j] + V[i][j] for j in range(n)] for i in range(n)]
        # H stored transposed? no: symmetric
        self.H = [[self.T[i][j] + self.V[i][j] for j in range(n)] for i in range(n)]

    def eigs(self):
        return cholesky_gen(self.S, self.H)
