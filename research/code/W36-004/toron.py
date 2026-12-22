"""Spectral testbed for the principal-box holonomy/oscillation problem on T^3/Z_2.

Pure stdlib.  Weyl-even basis cos(m.alpha), one per orbit {+m,-m} of Z^3\\{0}, plus 1.
Hamiltonian  H = -x Delta + U(alpha),   alpha in [-pi,pi]^3,
with U even (cosine series).  Matrix in the orthonormal basis
    e_0 = 1,   e_m = sqrt(2) cos(m.alpha)  (m != 0 orbit),
so the generalized eigenproblem becomes a standard symmetric one.
"""
import math
from eig import sym_eig


def orbits(M):
    """Orbit representatives {+m,-m}, m in Z^3\\0, |m|^2 <= M, sorted by |m|^2."""
    B = int(math.isqrt(M))
    seen = set()
    out = []
    rng = range(-B, B + 1)
    for a in rng:
        for b in rng:
            for c in rng:
                n2 = a * a + b * b + c * c
                if n2 == 0 or n2 > M:
                    continue
                t = (a, b, c)
                nt = (-a, -b, -c)
                c_rep = t if t >= nt else nt
                if c_rep in seen:
                    continue
                seen.add(c_rep)
                out.append(c_rep)
    out.sort(key=lambda t: (t[0] * t[0] + t[1] * t[1] + t[2] * t[2], t))
    return out


def theta3(x, nmax=200):
    # theta_3(x) = sum_{n in Z} e^{-x n^2}
    s = 1.0
    for n in range(1, nmax + 1):
        t = math.exp(-x * n * n)
        s += 2.0 * t
        if t < 1e-18 * s:
            break
    return s


def theta_free(x):
    return 0.5 * (theta3(x) ** 3 - 1.0)


def theta_free0(x):
    return 0.5 * (theta3(4.0 * x) ** 3 - 1.0)


class Basis:
    def __init__(self, M):
        self.M = M
        self.orb = orbits(M)
        self.n = 1 + len(self.orb)
        self.lam = [0.0] + [float(m[0] ** 2 + m[1] ** 2 + m[2] ** 2) for m in self.orb]
        self.gram = [1.0] + [0.5] * len(self.orb)
        self.sqrtg = [math.sqrt(g) for g in self.gram]

    def free_eigs(self, x):
        return sorted(x * l for l in self.lam)


def potential_matrix(basis, a0, acoef):
    """Symmetric matrix of U in the orthonormal Weyl-even basis.

    a0: constant cosine coefficient of U.
    acoef: callable k=(k1,k2,k3) -> cosine coefficient a_k (k != 0), even: acoef(-k)=acoef(k).
    """
    n = basis.n
    vecs = [None] + basis.orb

    def b(k):
        if k == (0, 0, 0):
            return a0
        return 0.5 * acoef(k)

    H = [[0.0] * n for _ in range(n)]
    H[0][0] = a0
    for j in range(1, n):
        mj = vecs[j]
        val = 0.5 * acoef(mj)
        H[0][j] = H[j][0] = val / math.sqrt(basis.gram[j])
    for i in range(1, n):
        mi = vecs[i]
        gi = basis.sqrtg[i]
        for j in range(i, n):
            mj = vecs[j]
            dm = (mi[0] - mj[0], mi[1] - mj[1], mi[2] - mj[2])
            dp = (mi[0] + mj[0], mi[1] + mj[1], mi[2] + mj[2])
            val = 0.5 * (b(dm) + b(dp)) / (gi * basis.sqrtg[j])
            H[i][j] = H[j][i] = val
    return H


def spectrum(basis, x, a0, acoef):
    n = basis.n
    H = potential_matrix(basis, a0, acoef)
    H[0][0] += 0.0
    for i in range(n):
        H[i][i] += x * basis.lam[i]
    return sym_eig(H)


def trace_from_eigs(ev, tail=0.0):
    e0 = ev[0]
    return sum(math.exp(-(e - e0)) for e in ev[1:]) + tail


# ---------------------------------------------------------------------------
# Sparse Fourier-space operator for band-limited potentials + Lanczos
# ---------------------------------------------------------------------------
def canon(v):
    """Canonical representative of the orbit {v, -v}."""
    neg = (-v[0], -v[1], -v[2])
    return v if v >= neg else neg


class SparseModel:
    """H = -x Delta + U with U(alpha)=a0+sum_{orbits k!=0} a_k cos(k.alpha).

    modes: list of (k_tuple, coeff) with k a nonzero canonical representative.
    """

    def __init__(self, M, x, a0, modes):
        self.basis = Basis(M)
        b = self.basis
        self.n = b.n
        self.x = x
        self.a0 = a0
        self.idx = {m: i + 1 for i, m in enumerate(b.orb)}
        diag = [a0 + x * l for l in b.lam]
        self.diag = diag
        # accumulate off-diagonal entries
        acc = {}
        for k, a in modes:
            if a == 0.0:
                continue
            kc = canon(k)
            if kc in self.idx and kc != (0, 0, 0):
                j = self.idx[kc]
                acc[(0, j)] = acc.get((0, j), 0.0) + a / math.sqrt(2.0)
            for i in range(1, self.n):
                m = b.orb[i - 1]
                for s in (1, -1):
                    t = canon((m[0] + s * kc[0], m[1] + s * kc[1], m[2] + s * kc[2]))
                    if t == (0, 0, 0) or t not in self.idx:
                        continue
                    j = self.idx[t]
                    if i == j:
                        continue
                    key = (i, j) if i < j else (j, i)
                    acc[key] = acc.get(key, 0.0) + a * 0.25
            # self-loops k = 2m (cos(2m.alpha) diagonal in cos(m))
            for i in range(1, self.n):
                m = b.orb[i - 1]
                if canon((2 * m[0], 2 * m[1], 2 * m[2])) == kc:
                    acc[(i, i)] = acc.get((i, i), 0.0) + a * 0.5
        adj = [[] for _ in range(self.n)]
        for (i, j), val in acc.items():
            if abs(val) < 1e-15:
                continue
            if i == j:
                diag[i] += val
            else:
                adj[i].append((j, val))
                adj[j].append((i, val))
        self.adj = adj

    def matvec(self, v):
        out = [self.diag[i] * v[i] for i in range(self.n)]
        for i in range(self.n):
            s = 0.0
            for j, w in self.adj[i]:
                s += w * v[j]
            out[i] += s
        return out

    def dense(self):
        A = [[0.0] * self.n for _ in range(self.n)]
        for i in range(self.n):
            A[i][i] = self.diag[i]
            for j, w in self.adj[i]:
                A[i][j] = w
        return A

    def densify_deg(self):
        return max((len(a) for a in self.adj), default=0)


def lanczos_lowest(model, ksteps, reorth=True, seed=12345):
    """Return approximations of the lowest eigenvalues via Lanczos (full reorth)."""
    n = model.n
    k = min(ksteps, n)
    # deterministic pseudo-random start
    state = seed
    q = [0.0] * n
    for i in range(n):
        state = (1103515245 * state + 12345) & 0x7FFFFFFF
        q[i] = (state / float(0x7FFFFFFF)) - 0.5
    nrm = math.sqrt(sum(v * v for v in q))
    q = [v / nrm for v in q]
    Q = [q]
    alphas = []
    betas = []
    q_prev = [0.0] * n
    beta = 0.0
    for j in range(k):
        w = model.matvec(Q[j])
        if j > 0:
            for i in range(n):
                w[i] -= beta * Q[j - 1][i]
        alpha = sum(Q[j][i] * w[i] for i in range(n))
        alphas.append(alpha)
        for i in range(n):
            w[i] -= alpha * Q[j][i]
        if reorth:
            for _ in range(2):
                for qi in Q:
                    c = sum(qi[i] * w[i] for i in range(n))
                    if c != 0.0:
                        for i in range(n):
                            w[i] -= c * qi[i]
        beta = math.sqrt(sum(v * v for v in w))
        if beta < 1e-12:
            break
        betas.append(beta)
        if j + 1 < k:
            Q.append([v / beta for v in w])
    # tridiagonal eigen: build matrix
    m = len(alphas)
    T = [[0.0] * m for _ in range(m)]
    for i in range(m):
        T[i][i] = alphas[i]
        if i + 1 < m:
            T[i][i + 1] = T[i + 1][i] = betas[i]
    return sym_eig(T)
