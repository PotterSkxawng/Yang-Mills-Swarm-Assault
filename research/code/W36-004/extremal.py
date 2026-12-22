"""Fast localised-basis model and cubic Fourier orbit types (pure stdlib).

LocalModel precomputes the overlap S, kinetic matrix T and the potential
matrices V_k for a pool of cosine modes.  Any cubic-invariant potential
U = sum_O c_O S_O (S_O = sum of cos(k.alpha) over the O_h orbit of k)
is then assembled as a linear combination and diagonalised as a generalised
symmetric eigenproblem H v = E S v.
"""
import math
from itertools import permutations, product
from eig import sym_eig
import localb as lb
from localb import (padd, pscale, pmul, pderiv, plap, pvar, R2, mono,
                    moment, moment_plain, even_monomials, cholesky_gen)


def canon_orbit_vec(v):
    """Canonical representative of the orbit under signed coordinate permutations."""
    best = None
    for perm in permutations(v):
        for signs in product((1, -1), repeat=3):
            w = (perm[0] * signs[0], perm[1] * signs[1], perm[2] * signs[2])
            cw = lb_canon(w)
            if best is None or cw < best:
                best = cw
    return best


def lb_canon(v):
    neg = (-v[0], -v[1], -v[2])
    return v if v >= neg else neg


def orbit_modes(k):
    """All distinct canonical cosine vectors in the O_h orbit of k (k nonzero)."""
    out = set()
    for perm in permutations(k):
        for signs in product((1, -1), repeat=3):
            w = (perm[0] * signs[0], perm[1] * signs[1], perm[2] * signs[2])
            out.add(lb_canon(w))
    return sorted(out)


def cubic_orbit_types(Kmax):
    """All O_h orbits of nonzero integer vectors with |k|^2 <= Kmax."""
    B = int(math.isqrt(Kmax))
    seen = {}
    for a in range(0, B + 1):
        for b in range(a, B + 1):
            for c in range(b, B + 1):
                n2 = a * a + b * b + c * c
                if n2 == 0 or n2 > Kmax:
                    continue
                key = (a, b, c)
                rep = canon_orbit_vec(key)
                if rep not in seen:
                    seen[rep] = n2
    types = []
    for rep in sorted(seen, key=lambda t: (seen[t], t)):
        modes = orbit_modes(rep)
        types.append({"rep": rep, "n2": seen[rep], "modes": modes})
    return types


class LocalModel:
    def __init__(self, D, c, x, types, center=(0.0, 0.0, 0.0)):
        self.D = D
        self.c = c
        self.x = x
        self.types = types
        self.mons = even_monomials(D)
        self.dim = len(self.mons)
        self.polys = [mono(*m) for m in self.mons]
        self._precompute()

    def _precompute(self):
        n = self.dim
        c = self.c
        S = [[0.0] * n for _ in range(n)]
        T = [[0.0] * n for _ in range(n)]
        # potential matrices per orbit type
        Vtypes = []
        for typ in self.types:
            Vtypes.append([[0.0] * n for _ in range(n)])
        for i in range(n):
            Pi = self.polys[i]
            for j in range(i, n):
                Pj = self.polys[j]
                prod = pmul(Pi, Pj)
                sij = moment_plain(prod, 2.0 * c)
                S[i][j] = S[j][i] = sij
                # kinetic: -x int Pi exp(-c r2) Lap(Pj exp(-c r2))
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
                for it, typ in enumerate(self.types):
                    s = 0.0
                    for k in typ["modes"]:
                        s += moment(prod, k, 2.0 * c)
                    Vtypes[it][i][j] = Vtypes[it][j][i] = s
        self.S = S
        self.T = T
        self.Vtypes = Vtypes

    def matrices(self, coeffs, const=0.0):
        n = self.dim
        H = [[self.T[i][j] + const * self.S[i][j] for j in range(n)] for i in range(n)]
        for it, cO in enumerate(coeffs):
            if cO == 0.0:
                continue
            Vt = self.Vtypes[it]
            for i in range(n):
                Hi = H[i]
                Vi = Vt[i]
                for j in range(n):
                    Hi[j] += cO * Vi[j]
        return H

    def eigs(self, coeffs, const=0.0):
        H = self.matrices(coeffs, const)
        return cholesky_gen(self.S, H)


def eval_orbit_potential(types, coeffs, alphas):
    """U(alpha)=sum coeffs[it]*sum_{k in modes} cos(k.alpha)."""
    tot = 0.0
    for it, cO in enumerate(coeffs):
        if cO == 0.0:
            continue
        s = 0.0
        for k in types[it]["modes"]:
            s += math.cos(k[0] * alphas[0] + k[1] * alphas[1] + k[2] * alphas[2])
        tot += cO * s
    return tot


def osc_grid(types, coeffs, ngrid=25):
    """Approximate oscillation of U on the fundamental domain [0,pi]^3 (even/cubic)."""
    lo = 1e300
    hi = -1e300
    step = math.pi / ngrid
    for i in range(ngrid + 1):
        a = i * step
        for j in range(ngrid + 1):
            b = j * step
            for k in range(ngrid + 1):
                c = k * step
                v = eval_orbit_potential(types, coeffs, (a, b, c))
                if v < lo:
                    lo = v
                if v > hi:
                    hi = v
    return hi - lo, lo, hi
