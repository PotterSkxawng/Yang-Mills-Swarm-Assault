"""Hybrid Fourier + localised Hermite-Gaussian basis for H = -x Delta + U on T^3/Z_2.

Fourier part: 1 and cos(m.alpha), orbits {+m,-m}, |m|^2 <= M.
Localised part: H_{n1}(sqrt(2c) x1) H_{n2}(sqrt(2c) x2) H_{n3}(sqrt(2c) x3) exp(-c r^2),
with n1+n2+n3 even <= D (Weyl-even).  These are orthogonal for the Gaussian weight.

Pure stdlib.
"""
import math
from eig import sym_eig
from toron import Basis
from localb import (padd, pmul, pderiv, plap, pvar, R2, mono, moment,
                    moment_plain, cholesky_gen)
from radial import legendre_nodes, angular_avg, double_fact

PI = math.pi


def hermite1d_poly(n, alpha):
    """Physicist Hermite H_n(alpha x) as monomial dict in x."""
    out = {}
    for k in range(n // 2 + 1):
        deg = n - 2 * k
        coef = math.factorial(n) * ((-1) ** k) * ((2.0 * alpha) ** deg) / (math.factorial(k) * math.factorial(deg))
        out[(deg,)] = out.get((deg,), 0.0) + coef
    return out


def hermite3d_polys(D, c):
    alpha = math.sqrt(2.0 * c)
    h1 = [hermite1d_poly(n, alpha) for n in range(D + 1)]

    def lift1(p, axis):
        out = {}
        for (d,), co in p.items():
            m = [0, 0, 0]
            m[axis] = d
            out[tuple(m)] = co
        return out

    hx = [lift1(p, 0) for p in h1]
    hy = [lift1(p, 1) for p in h1]
    hz = [lift1(p, 2) for p in h1]
    out = []
    triples = []
    for tot in range(0, D + 1, 2):
        for a in range(tot, -1, -1):
            for b in range(tot - a, -1, -1):
                cc = tot - a - b
                p = pmul(pmul(hx[a], hy[b]), hz[cc])
                out.append(p)
                triples.append((a, b, cc))
    return out, triples


def lagrange_radial_integrals(Ufunc, L, N, c_list, nmax=32):
    xs, ws = legendre_nodes(N)
    nodes = [0.5 * L * (x + 1.0) for x in xs]
    wts = [0.5 * L * w for w in ws]
    out = {}
    for c in c_list:
        I = [0.0] * (nmax + 1)
        for r, w in zip(nodes, wts):
            f = w * Ufunc(r) * math.exp(-c * r * r)
            p = r * r
            for n in range(nmax + 1):
                I[n] += f * p
                p *= r
        out[c] = I
    return out


def _poly_mul3(A, B, Dmax):
    out = {}
    for ma, ca in A.items():
        for mb, cb in B.items():
            mm = (ma[0] + mb[0], ma[1] + mb[1], ma[2] + mb[2])
            if mm[0] + mm[1] + mm[2] > Dmax:
                continue
            out[mm] = out.get(mm, 0.0) + ca * cb
    return {m: c for m, c in out.items() if c != 0.0}


def cos_angular_table(kvec, Dmax):
    """Return dict mu -> int_{S^2} n^mu cos(kvec.n) dOmega for |mu|<=Dmax."""
    k1, k2, k3 = kvec
    r2 = k1 * k1 + k2 * k2 + k3 * k3
    # R2(t) = r2 + 2(k.t) + |t|^2 truncated to total degree Dmax
    R2p = {(0, 0, 0): r2}
    if Dmax >= 1:
        R2p[(1, 0, 0)] = 2 * k1
        R2p[(0, 1, 0)] = 2 * k2
        R2p[(0, 0, 1)] = 2 * k3
    if Dmax >= 2:
        R2p[(2, 0, 0)] = 1.0
        R2p[(0, 2, 0)] = 1.0
        R2p[(0, 0, 2)] = 1.0
    g = {}
    Pj = {(0, 0, 0): 1.0}
    Jmax = 16
    fact = [math.factorial(i) for i in range(2 * Jmax + 3)]
    for j in range(Jmax + 1):
        coef = 4.0 * PI * ((-1.0) ** j) / fact[2 * j + 1]
        for m, c in Pj.items():
            g[m] = g.get(m, 0.0) + coef * c
        if j < Jmax:
            Pj = _poly_mul3(Pj, R2p, Dmax)
    out = {}
    for m, c in g.items():
        deg = m[0] + m[1] + m[2]
        if deg % 2:
            continue
        # only need even total degree (all entries used have even total degree)
        val = c * fact[m[0]] * fact[m[1]] * fact[m[2]]
        if (deg // 2) % 2:
            val = -val
        out[m] = val
    return out


class HybridModel:
    def __init__(self, M, D, c, x, U_spec, nquad=100):
        self.M = M
        self.D = D
        self.c = c
        self.x = x
        self.U_spec = U_spec
        self.fb = Basis(M)
        self.nF = self.fb.n
        self.polys, self.triples = hermite3d_polys(D, c)
        self.nG = len(self.polys)
        self.n = self.nF + self.nG
        self.costab_cache = {}
        self.fg_radial_cache = {}
        self._prep_radial(nquad)
        self._assemble()

    def _prep_radial(self, nquad):
        if self.U_spec["kind"] != "radial":
            return
        U = self.U_spec["U"]
        L = self.U_spec["L"]
        self.Ic = lagrange_radial_integrals(U, L, nquad, [self.c, 2.0 * self.c])
        xs, ws = legendre_nodes(nquad)
        nodes = [0.5 * L * (xx + 1.0) for xx in xs]
        wts = [0.5 * L * ww for ww in ws]
        self.rnodes = nodes
        self.rwts = wts
        kmax = int(math.isqrt(4 * self.M)) + 1
        self.kval = {}

        def a_of_n2(n2):
            if n2 in self.kval:
                return self.kval[n2]
            kv = math.sqrt(n2)
            s = 0.0
            for r, w in zip(nodes, wts):
                s += w * r * U(r) * math.sin(kv * r) / kv
            val = s / (PI * PI)
            self.kval[n2] = val
            return val

        for a in range(-kmax, kmax + 1):
            for b in range(-kmax, kmax + 1):
                for cc in range(-kmax, kmax + 1):
                    n2 = a * a + b * b + cc * cc
                    if n2 == 0 or n2 > 4 * self.M:
                        continue
                    a_of_n2(n2)

    def acoef_val(self, k):
        if self.U_spec["kind"] == "modes":
            return self.U_spec["acoef"](k)
        n2 = k[0] * k[0] + k[1] * k[1] + k[2] * k[2]
        return self.kval.get(n2, 0.0)

    def a0_val(self):
        if self.U_spec["kind"] == "modes":
            return self.U_spec.get("a0", 0.0)
        U = self.U_spec["U"]
        L = self.U_spec["L"]
        xs, ws = legendre_nodes(100)
        s = 0.0
        for xx, ww in zip(xs, ws):
            r = 0.5 * L * (xx + 1.0)
            s += 0.5 * L * ww * r * r * U(r)
        return s / (2.0 * PI * PI)

    def _assemble(self):
        nF, nG, n = self.nF, self.nG, self.n
        x, c = self.x, self.c
        fb = self.fb
        vecs = [None] + fb.orb
        gramF = [1.0] + [0.5] * (nF - 1)
        a0 = self.a0_val()
        S = [[0.0] * n for _ in range(n)]
        H = [[0.0] * n for _ in range(n)]

        def b_of(k):
            if k == (0, 0, 0):
                return a0
            return 0.5 * self.acoef_val(k)

        # ---- F-F block
        S[0][0] = 1.0
        H[0][0] = a0
        for i in range(1, nF):
            mi = vecs[i]
            S[i][i] = 0.5
            diag = a0 * 0.5 + 0.25 * self.acoef_val((2 * mi[0], 2 * mi[1], 2 * mi[2]))
            H[i][i] = x * fb.lam[i] * 0.5 + diag
        for i in range(nF):
            mi = vecs[i] if i > 0 else (0, 0, 0)
            for j in range(i + 1, nF):
                mj = vecs[j]
                dm = (mi[0] - mj[0], mi[1] - mj[1], mi[2] - mj[2])
                dp = (mi[0] + mj[0], mi[1] + mj[1], mi[2] + mj[2])
                val = 0.5 * (b_of(dm) + b_of(dp))
                H[i][j] = H[j][i] = val
        # ---- G-G block
        V3 = (2.0 * PI) ** 3
        for i in range(nG):
            Pi = self.polys[i]
            for j in range(i, nG):
                Pj = self.polys[j]
                prod = pmul(Pi, Pj)
                sij = moment_plain(prod, 2.0 * c) / V3
                gi, gj = nF + i, nF + j
                S[gi][gj] = S[gj][gi] = sij
                if self.U_spec["kind"] == "radial":
                    I = self.Ic[2.0 * c]
                    vij = 0.0
                    for mu, co in prod.items():
                        A = angular_avg(mu)
                        if A != 0.0:
                            vij += co * A * I[mu[0] + mu[1] + mu[2]]
                    vij /= V3
                else:
                    vij = a0 * sij
                    for k in self.U_spec["modes_list"]:
                        a = self.U_spec["coeff_map"][k]
                        vij += a * moment(prod, k, 2.0 * c) / V3
                ag = {}
                for ax in range(3):
                    dp = pderiv(Pj, ax)
                    if dp:
                        ag = padd(ag, pmul(pvar(ax), dp))
                term = padd(plap(Pj), ag, -4.0 * c)
                term = padd(term, pmul(R2, Pj), 4.0 * c * c)
                term = padd(term, Pj, -6.0 * c)
                kin = -x * moment_plain(pmul(Pi, term), 2.0 * c) / V3
                H[gi][gj] = H[gj][gi] = kin + vij
        # ---- F-G cross block
        for i in range(nF):
            mi = vecs[i] if i > 0 else (0, 0, 0)
            kv = math.sqrt(fb.lam[i])
            for j in range(nG):
                Pj = self.polys[j]
                if i == 0:
                    sij = moment_plain(Pj, c) / V3
                else:
                    sij = moment(Pj, mi, c) / V3
                S[i][nF + j] = S[nF + j][i] = sij
                kin = x * fb.lam[i] * sij
                if self.U_spec["kind"] == "radial":
                    vij = 0.0
                    Gvec = self.fg_radial_cache.get(i)
                    if Gvec is None:
                        U = self.U_spec["U"]
                        Gvec = {}
                        for r, wr in zip(self.rnodes, self.rwts):
                            ww = wr * r * r * U(r) * math.exp(-c * r * r)
                            if abs(ww) < 1e-18:
                                continue
                            tab = cos_angular_table((r * mi[0], r * mi[1], r * mi[2]), self.D)
                            rp = [1.0] * (self.D + 1)
                            for dd in range(1, self.D + 1):
                                rp[dd] = rp[dd - 1] * r
                            for mu, A in tab.items():
                                deg = mu[0] + mu[1] + mu[2]
                                Gvec[mu] = Gvec.get(mu, 0.0) + ww * rp[deg] * A
                        self.fg_radial_cache[i] = Gvec
                    for mu, co in Pj.items():
                        A = Gvec.get(mu, 0.0)
                        if A != 0.0:
                            vij += co * A
                    vij /= V3
                else:
                    vij = a0 * sij
                    for k in self.U_spec["modes_list"]:
                        a = self.U_spec["coeff_map"][k]
                        if i == 0:
                            m1 = moment(Pj, k, c)
                        else:
                            kp = (mi[0] - k[0], mi[1] - k[1], mi[2] - k[2])
                            km = (mi[0] + k[0], mi[1] + k[1], mi[2] + k[2])
                            m1 = 0.5 * (moment(Pj, kp, c) + moment(Pj, km, c))
                        vij += a * m1 / V3
                H[i][nF + j] = H[nF + j][i] = kin + vij
        self.S = S
        self.H = H

    def eigs(self):
        return cholesky_gen(self.S, self.H)
