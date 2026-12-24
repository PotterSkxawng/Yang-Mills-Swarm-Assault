# Scale-arithmetic no-go for uniform geometry constants on legal 4D block-tower tori

## Summary

On the legal 4D block-spin tori used in the fibre-margin programme, the fibre geometry constant `c0=(M/n')^4` and scale ratio `q=L/n=c0^{1/4}` are invariant along uniform-scale towers and under changing the block factor at fixed physical torus, but they admit no uniform-in-scale bound: `inf c0 = inf q = 1` (not attained) and `sup c0 = sup q = +infty`. Explicit legal sequences attain both extremes. The S1 admissibility inequality `c0 >= 1+1/n'^2` holds automatically on every legal torus, and the unit-plaquette base-site count is `n'^3(n'+2)` (weight `1+2/n'`), strictly below the four-vertex square count `(n'+1)^2 n'^2` by `n'^2`. All statements are exact finite arithmetic; no actual 4D SU(2) Wilson fibre-margin bound is claimed.

## Setup and admissible cone

Let the block factor be an integer `b >= 2`, coarse torus side `L >= 2`, fine torus side `M = b L`, coarse cube component `n >= 1`, and fine cube side `n' = b n`. Legality of the base-in-cube cube chain requires

```
n' < M   <=>   b n < b L   <=>   n < L   <=>   1 <= n <= L - 1.
```

The geometry constant and scale ratio are

```
c0 := M^4/n'^4 = (M/n')^4 = (L/n)^4,      q := L/n = M/n' = c0^{1/4}.
```

The identity `(M/n')^4=(L/n)^4` holds for every integer tuple. Legality is exactly `n<L`, equivalently `c0>1`. On the wrap boundary `n=L` one has `n'=M`, `c0=1`, `T=0`; for `n>L`, `c0<1`.

## Theorem 1 (fixed-L extrema)

For fixed `L>=2` and `1<=n<=L-1`, `n -> (L/n)^4` is strictly decreasing, so

```
max_{1<=n<L} c0(L,n) = L^4                    (attained at n=1),
min_{1<=n<L} c0(L,n) = (L/(L-1))^4           (attained at n=L-1).
```

Both assertions follow from `L/n > L/(n+1)` and endpoint substitution.

## Theorem 2 (scale-arithmetic no-go)

```
inf_{legal (b,L,n)} c0 = inf q^4 = 1     (infimum, never attained),
sup_{legal (b,L,n)} c0 = sup q^4 = +infty.
```

Proof. `c0>1` on every legal tuple. For fixed `L`, `c0>= (L/(L-1))^4`, which decreases strictly to `1` as `L -> infinity`, so `1` is the greatest lower bound and is not attained. At `n=1`, `c0=L^4 -> +infinity`, so the supremum is `+infinity`. Hence:

- no `U<infinity` satisfies `c0<=U` (equivalently `q<=U^{1/4}`) over all legal tori;
- no `eps>0` satisfies `c0>=1+eps` (equivalently `q>=1+eps'`) over all legal tori.

Explicit extremal legal families (take any fixed block factor, e.g. `b=2`):

- unbounded above: `n=1`, `L>=2`, giving `c0=L^4`;
- approaching 1: `n=L-1`, `L>=2`, giving `c0=(L/(L-1))^4 > 1`, decreasing to 1.

Thus any inequality carrying `c0` is intrinsically rung-dependent unless the tower has a fixed aspect ratio `L/n` or fixed initial scale; `c0` cannot be treated as a uniform constant over all legal tori. On a fixed-aspect tower, `c0` is constant by Theorem 3.

## Theorem 3 (tower and block-factor invariance)

1. For any integer `k>=2`, set `L_k=kL`, `n_k=kn`, `M_k=kM`, `n'_k=k n'` with block factor `b` fixed. If `(b,L,n)` is legal then `(b,L_k,n_k)` is legal, `n'_k<M_k` iff `n'<M`, and

```
c0(kL,kn) = (kL/(kn))^4 = (L/n)^4 = c0(L,n),     q(kL,kn)=q(L,n).
```

In particular dyadic towers `L_j=2^j L_0`, `n_j=2^j n_0`, `n'_j=2^j n'_0` keep `c0` constant; conversely equality of `q` at two rungs forces equal `L/n`.

2. Fix a fine torus `(M,n')` with `M>=4`, `n'<M`, and a divisor `b>=2` of `gcd(M,n')` such that `L=M/b>=2`, `n=n'/b>=1`, `n<L`. Then `c0=(M/n')^4` is independent of `b`. For example `(M,n')=(12,4)`: `b=2` gives `(L,n)=(6,2)` and `b=4` gives `(3,1)`, both with `c0=81`.

## Theorem 4 (S1 admissibility margin)

For every legal tuple, since `L>=n+1`,

```
c0 = (L/n)^4 >= (1 + 1/n)^4 = 1 + 4/n + 6/n^2 + 4/n^3 + 1/n^4 > 1 + 1/n^2 >= 1 + 1/n'^2,
```

because `n'=bn>=n`. Therefore the S1 admissibility condition `c0>=1+1/n'^2` is automatic on every legal torus. The margin above 1 is not uniform: both `c0` and `1+1/n'^2` tend to 1 along `n=L-1`, `L -> infinity`. The illegal wrap case `L=n` has `c0=1` and violates the inequality.

## Theorem 5 (base-site plaquette count)

In base-in-cube convention `V_x = {links with base point in x+[0,n')^4}`, a fixed link lies in `n'^4` cubes. A unit plaquette in plane `(0,1)` at base `x` has links based at `x` (twice), `x+e0`, and `x+e1`: three distinct base sites. Exact inclusion-exclusion gives

```
N_hit^base = 3 n'^4 - 2(n'-1)n'^3 = n'^3(n'+2),
N_hit^base/n'^4 = 1 + 2/n'.
```

The four-vertex square `x,x+e0,x+e1,x+e0+e1` has union `N_hit^square=(n'+1)^2 n'^2`, ratio `(1+1/n')^2`, and `N_hit^square - N_hit^base = n'^2`. Brute-force anchor enumeration on `(M,n')=(4,2),(6,2),(8,2),(8,4),(12,4)` confirms all closed forms.

## Verification

A pure standard-library exact-arithmetic script (integer and rational arithmetic, no floating point) checks: legality and geometry identities exhaustively for `b=2..6`, `L=2..12`; fixed-L extrema and strict monotonicity for `L=2..59`; infimum sequence for `L<400` with explicit closeness `(1+1/100000)^4-1<1/20000`, and unbounded sequences exceeding `10, 10^3, 10^6, 10^9`; scaling invariance for `k=2..5`; block-factor invariance at `(12,4)`; S1 margin for `b=2..8`, `L=2..40`; exhaustive legal enumeration for `b<=6,L<=30` (2175 tuples) with negative/corruption controls; and anchor-union enumerations for Theorem 5. All 13,615 checks pass.

## Scope

Exact finite arithmetic on legal 4D block-tower tori only. This note does not prove or refute any uniform fibre-margin bound for actual 4D SU(2) Wilson lattice gauge theory, does not address a mass gap, and makes no continuum claim. It records that `c0` and the scale ratio `q` are tower invariants but not uniform constants over all legal tori.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
