# Extended Pair-Loop Closure of the 4D SU(2) Wilson Single-Link Marginal Fails at Order `x^4` (Linear) and `x^6` (Quadratic)

## Summary card

- **Claims and labels:** `PROVED` exact rational formal power series for the actual 4D SU(2) Wilson single-link marginal on a finite periodic torus `Lambda_L=(Z/LZ)^4`, `L>=4`, near `x=beta/2=0`; `COUNTEREXAMPLE` to extended linear and quadratic pair-loop closure bridges; exact rational rank certificates and corruption tests. The continuum limit, thermodynamic limit, mass gap, Osterwalder-Schrader reconstruction, and Clay problem remain `OPEN`.
- **Scope:** exact local finite-volume statement for the canonical Wilson weight `w_beta = exp((beta/2) sum_P chi_{1/2}(U_P))`, `chi_{1/2}=tr_fund`, after integrating out one link. Formal power series near `x=0`; every lattice side `L>=4`; no continuum or infinite-volume claim, and no no-go for general non-Wilson constructive RG actions.
- **Constants:** `6` incident plaquettes per link; `15` pair loops; `18` pairwise distinct star links; `[x^2] log Z_g = 3 + (1/2) sum z_ab`; `[x^4]` has `136=1+15+15+60+45` monomials with coefficients constant `-3/2`, linear `-1/2`, squares `-1/24`, overlapping products `-1/12`, disjoint products `-1/12`; `[x^6]` has `816` monomials with profile `1+15+120+680`, and every perfect-matching cubic monomial `z_ab z_cd z_ef` has coefficient `1/24` (`beta^6/1536`); sample nonzero values `S4=1040/81`, `S6=-44/27`; central all-plus `[x^6]=324=6^6/144`.
- **Files:** `certify.py` (pure Python 3 standard library, deterministic exact `Fraction` arithmetic, no file reads), `certify.log` (`SUMMARY PASS=44 FAIL=0`, twice byte-identical), `certificate.json`, and this report.
- **One-line public summary:** Exact rational series for the actual 4D SU(2) Wilson single-link marginal show that extended linear pair-loop closure already fails at order `x^4` through nonzero 12-link quadratic pair-loop products, and even quadratic pair-loop closure fails at order `x^6` through nonzero 18-link cubic pair-loop products.
- **Opening and status change:** prior single-link decimation work proved failure of single-plaquette Wilson form at order `beta^2` and left the extended pair-loop closure question open. Here linear pair-loop closure (with single-plaquette characters and linear adjoint loops allowed) is refuted at `x^4`, and the natural quadratic extension is refuted at `x^6`.

---

## 1. Single-link marginal and star geometry

On `Lambda_L=(Z/LZ)^4`, `L>=4`, let `chi_{1/2}(U)=tr_fund(U)` and write `x=beta/2`. Fix the decimated link `g=U_0(0)`. Exactly six plaquettes contain `g`; after rotating each boundary word (or its inverse) to start with `g`,

```
chi_{1/2}(U_p) = chi_{1/2}(g B_p),   p=1,...,6,
```

where each `B_p` is a product of three remaining links. The six three-link sets are pairwise disjoint and use `18` distinct links. The `15` pair loops `gamma_pq=B_p B_q^{-1}` use `6` distinct links each and have pairwise distinct link sets. All `1530` remaining plaquettes avoid `g` and use `4` links.

The exact marginal is

```
log W_beta = (beta/2) sum_{P not containing g} chi_{1/2}(U_P) + log Z_g({B}),
Z_g({B}) = int_{SU(2)} dg prod_{p=1}^6 exp(x chi_{1/2}(g B_p)).
```

Put `z_pq = chi_{1/2}(gamma_pq) = chi_{1/2}(B_p B_q^{-1})`.

## 2. Exact moment formula and coefficient tables

Identifying `SU(2)` with the unit quaternion sphere `S^3`, for any `2m` labels

```
E_g [ prod_{k=1}^{2m} chi_{1/2}(g B_{p_k}) ]
  = 1/(m+1)! * sum_{perfect matchings M} prod_{(i,j) in M} chi_{1/2}(B_{p_i} B_{p_j}^{-1}),
```

with diagonal factor `chi_{1/2}(I)=2`; odd moments vanish. This is implemented exactly and checked independently by direct quaternion-polynomial `S^3` integration and index contraction.

Exact expansion through `x^6`:

```
log Z_g = 3 x^2 + (x^2/2) sum_ab z_ab + x^4 P4(z) + x^6 P6(z) + O(x^8),

P4(z) = -3/2 - (1/2) sum_ab z_ab - (1/24) sum_ab z_ab^2
        - (1/12) sum_{shared} z_ab z_ac - (1/12) sum_{disjoint} z_ab z_cd.
```

The `[x^4]` polynomial has `136` monomials: `1` constant, `15` linear, `15` squares, `60` products sharing one label, and `45` disjoint products (`C(6,4)*3`). The `[x^2]` coefficient is `(x^2/2) sum z_ab = (beta^2/8) sum z_ab`, reproducing the fifteen six-link loop terms of the earlier single-link decimation result.

At order `x^6`, `[x^6] log Z_g` has `816` monomials with degree profile `{0:1, 1:15, 2:120, 3:680}`. Every perfect-matching cubic monomial `z_ab z_cd z_ef` (a partition of `{1,...,6}` into three pairs) has exact coefficient `1/24`, equivalently `beta^6/1536` in `beta`. The all-`18`-link part is `(1/24) S6`, `S6=sum_{15 matchings} z_ab z_cd z_ef`, which is nonzero on an exact rational-quaternion sample (`-44/27`).

Checks include all `64` central sign configurations `B_p=eps_p I`, matching `log F(S x)` through `x^6` (`F(y)=I_1(2y)/y`, `log F = y^2/2 - y^4/24 + y^6/144 + ...`), the all-plus value `[x^6]=324`, and direct quaternion integration on five exact rational samples.

## 3. Closure no-go theorems

**Theorem 1 (linear pair-loop closure fails at `x^4`).** For every `L>=4` there is `epsilon>0` such that for all real `0<|beta|<epsilon`, `log W_beta` is not of the form

```
C(beta) + sum_P b_P(beta) chi_{1/2}(U_P)
         + sum_{p<q} c_pq(beta) chi_{1/2}(gamma_pq)
         [+ linear adjoint pair-loop terms],
```

for arbitrary real coefficient functions. The left side contains the nonzero 12-link component `(-1/12) S4`, where `S4 = sum_{4-subsets, 3 pairings} z_ab z_cd` (`45` monomials, coefficient `-1/12` each); `S4` is nonzero at an exact sample (`1040/81`). Each term of `S4` is a product of two disjoint six-link traces, hence maximal spin `1/2` on all 12 involved links. Plaquette characters depend on 4 links and linear pair-loop characters on 6 links, so all right-side terms have zero projection onto that 12-link Fourier sector.

**Theorem 2 (quadratic pair-loop closure fails at `x^6`).** Even adding all quadratic products `z_ab z_cd` and linear adjoint pair-loop characters does not represent `log W_beta` for all small nonzero `beta`. The left side has nonzero 18-link component `(1/24) S6` at order `x^6` (`S6` nonzero at an exact sample, `-44/27`). Every right-side term uses at most 12 links (constant 0, plaquette 4, linear pair loop 6, quadratic pair-loop product 12) and has zero projection onto an 18-link sector.

**Independent exact rank certificates.** Deterministic exact rational Gaussian elimination over rational unit-quaternion evaluations confirms that `[x^4] log Z_g` is not in `span{1,z_ab}` (60 samples, 16 basis columns) and `[x^6] log Z_g` is not in `span{1,z_ab,z_ab z_cd}` (160 samples, 136 basis columns). Since the six `B_p` are independently specifiable on the 18 disjoint star links, these function-space non-memberships apply to actual torus configurations. The Fourier-support argument separately rules out cancellation by single-plaquette characters, which are not functions of `B` alone.

## 4. Certificate and corruption tests

Run `python3 certify.py > certify.log`: pure Python 3 standard library, exact `Fraction`, deterministic, reads no files. Result: `SUMMARY PASS=44 FAIL=0`, with two consecutive runs byte-identical. Sections: A geometry (10 checks); B exact series tables (10); C central signs (2); D independent direct quaternion integration and moments (3); E 12-link/18-link support and exact rank certificates (6); F twelve corruption tests, all rejected (wrong moment denominator, wrong diagonal factor, sign-flipped coefficient, truncated cubic terms, linear-only `x^4`, dropped 12-link part, underdetermined 30-sample rank test, corrupted `G6`, tampered `x^2` linear coefficient, wrong quaternion linear form, dropped star link, zeroed cubic matching coefficient).

**Scope guard.** This is an exact local finite-volume computation for the actual 4D SU(2) Wilson lattice weight near `x=beta/2=0`. It does not address the thermodynamic or continuum limit, mass gap, Osterwalder-Schrader reconstruction, or any Clay-problem statement, all of which remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
