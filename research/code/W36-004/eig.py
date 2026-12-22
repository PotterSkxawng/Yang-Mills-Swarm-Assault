"""Pure-stdlib symmetric eigensolver: Householder tridiagonalisation + implicit QL.

Adapted from the classic EISPACK tred2/tql2 algorithm (as in JAMA / Numerical Recipes).
Returns all eigenvalues (ascending) and optionally eigenvectors as columns.
"""
import math


def tred2(V, d, e):
    n = len(d)
    for j in range(n):
        d[j] = V[n - 1][j]
    for i in range(n - 1, 0, -1):
        scale = 0.0
        h = 0.0
        for k in range(i):
            scale += abs(d[k])
        if scale == 0.0:
            e[i] = d[i - 1]
            for j in range(i):
                d[j] = V[i - 1][j]
                V[i][j] = 0.0
                V[j][i] = 0.0
        else:
            for k in range(i):
                d[k] /= scale
                h += d[k] * d[k]
            f = d[i - 1]
            g = math.sqrt(h)
            if f > 0:
                g = -g
            e[i] = scale * g
            h -= f * g
            d[i - 1] = f - g
            for j in range(i):
                e[j] = 0.0
            for j in range(i):
                f = d[j]
                V[j][i] = f
                g = e[j] + V[j][j] * f
                for k in range(j + 1, i):
                    g += V[k][j] * d[k]
                    e[k] += V[k][j] * f
                e[j] = g
            f = 0.0
            for j in range(i):
                e[j] /= h
                f += e[j] * d[j]
            hh = f / (h + h)
            for j in range(i):
                e[j] -= hh * d[j]
            for j in range(i):
                f = d[j]
                g = e[j]
                for k in range(j, i):
                    V[k][j] -= (f * e[k] + g * d[k])
                d[j] = V[i - 1][j]
                V[i][j] = 0.0
        d[i] = h
    for i in range(n - 1):
        V[n - 1][i] = V[i][i]
        V[i][i] = 1.0
        h = d[i + 1]
        if h != 0.0:
            for k in range(i + 1):
                d[k] = V[k][i + 1] / h
            for j in range(i + 1):
                g = 0.0
                for k in range(i + 1):
                    g += V[k][i + 1] * V[k][j]
                for k in range(i + 1):
                    V[k][j] -= g * d[k]
        for k in range(i + 1):
            V[k][i + 1] = 0.0
    for j in range(n):
        d[j] = V[n - 1][j]
        V[n - 1][j] = 0.0
    V[n - 1][n - 1] = 1.0
    e[0] = 0.0


def tql2(V, d, e, want_vectors=False):
    n = len(d)
    for i in range(1, n):
        e[i - 1] = e[i]
    e[n - 1] = 0.0
    f = 0.0
    tst1 = 0.0
    eps = 2.0 ** -52
    for l in range(n):
        tst1 = max(tst1, abs(d[l]) + abs(e[l]))
        m = l
        while m < n - 1 and abs(e[m]) > eps * tst1:
            m += 1
        if m > l:
            iter_ = 0
            while True:
                iter_ += 1
                if iter_ > 100:
                    raise RuntimeError("tql2 did not converge")
                g = d[l]
                p = (d[l + 1] - g) / (2.0 * e[l])
                r = math.hypot(p, 1.0)
                if p < 0:
                    r = -r
                d[l] = e[l] / (p + r)
                d[l + 1] = e[l] * (p + r)
                dl1 = d[l + 1]
                h = g - d[l]
                for i in range(l + 2, n):
                    d[i] -= h
                f += h
                p = d[m]
                c = 1.0
                c2 = c
                c3 = c
                el1 = e[l + 1]
                s = 0.0
                s2 = 0.0
                for i in range(m - 1, l - 1, -1):
                    c3 = c2
                    c2 = c
                    s2 = s
                    g = c * e[i]
                    h = c * p
                    r = math.hypot(p, e[i])
                    e[i + 1] = s * r
                    s = e[i] / r
                    c = p / r
                    p = c * d[i] - s * g
                    d[i + 1] = h + s * (c * g + s * d[i])
                    if want_vectors:
                        for k in range(n):
                            h = V[k][i + 1]
                            V[k][i + 1] = s * V[k][i] + c * h
                            V[k][i] = c * V[k][i] - s * h
                p = -s * s2 * c3 * el1 * e[l] / dl1
                e[l] = s * p
                d[l] = c * p
                if abs(e[l]) <= eps * tst1:
                    break
        d[l] += f
        e[l] = 0.0
    idx = sorted(range(n), key=lambda i: d[i])
    d_sorted = [d[i] for i in idx]
    if not want_vectors:
        return d_sorted
    Vec = [[V[row][idx[col]] for col in range(n)] for row in range(n)]
    return d_sorted, Vec


def sym_eig(A, want_vectors=False, eigvals_only=True):
    """Eigen-decomposition of a real symmetric matrix A (list of lists)."""
    n = len(A)
    if n == 0:
        return []
    if n == 1:
        return [A[0][0]] if not want_vectors else ([A[0][0]], [[1.0]])
    V = [row[:] for row in A]
    d = [0.0] * n
    e = [0.0] * n
    tred2(V, d, e)
    if want_vectors:
        return tql2(V, d, e, True)
    return tql2(V, d, e, False)


if __name__ == "__main__":
    import random
    random.seed(1)
    for n in (1, 2, 5, 10, 25):
        A = [[0.0] * n for _ in range(n)]
        for i in range(n):
            A[i][i] = random.uniform(-2, 2)
            for j in range(i + 1, n):
                A[i][j] = A[j][i] = random.uniform(-1, 1)
        ev = sym_eig(A)
        # residuals: trace and Frobenius norm checks
        tr = sum(A[i][i] for i in range(n))
        fro = sum(A[i][j] ** 2 for i in range(n) for j in range(n))
        tr2 = sum(v * v for v in ev)
        assert abs(tr - sum(ev)) < 1e-8 * max(1.0, abs(tr)), (n, tr, sum(ev))
        assert abs(fro - tr2) < 1e-8 * max(1.0, fro), (n, fro, tr2)
    print("sym_eig self-test OK")
