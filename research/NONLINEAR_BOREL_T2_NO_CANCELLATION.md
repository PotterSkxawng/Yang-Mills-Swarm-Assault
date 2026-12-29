# Nonlinear Borel composition no-cancellation at t=2 and corrected cost-18 scalar jets

## Summary card

- **Claims and labels.**
  1. `PROVED` (exact formal Borel algebra): Let `G(z)=G_0+G_1 z+G_2 z^2+...` (`z=1/beta`) have `G_1 != 0` and leading `t=2` logarithmic Borel coefficient `C=Q_0(G) != 0`, where `B G(t)=sum_N (Q_N/pi) u^N log u + analytic` and `u=1-t/2`. For every analytic `Phi` at `G_0` with first nonzero Taylor coefficient `a_m=Phi^{(m)}(G_0)/m!` (`m=m_0>=1`), the Borel transform of `Phi(G)` has leading `t=2` singularity at order `u^{m-1} log u` with
     `Q_{m-1}(Phi(G)) = a_m (-2)^{m-1} m/(m-1)! C G_1^{m-1} != 0`.
     No nonconstant analytic scalar composition cancels or moves the `t=2` singularity; cancelling `Q_0..Q_N` forces `Phi` to have a zero of order greater than `N` at `G_0`, and the next order revives the log. All-order cancellation forces `Phi` to be locally constant.
  2. `PROVED` (exact rational): the leading lateral Stokes prefactor at order `N=m-1` is `sigma_{m-1}=(-1)^{m-1}(m-1)! Q_{m-1}/2^{m-1}=a_m m C G_1^{m-1} != 0`; the lateral jump is `2i e^{-2 beta} sigma_{m-1} beta^{-(m-1)} + O(e^{-2 beta} beta^{-m})`.
  3. `PROVED` (exact rational): for two-factor convolution `B(fg)=Bf*Bg`, `Q_0(fg)=f_0 C_g+g_0 C_f`; if `Bf,Bg` are analytic on `[0,2)`, the convolution is analytic for `t<2`, inherits the one-factor `t=2` singularity by that formula, and the first singularity-singularity collision is at `t=2+2=4`. `Q_0(G^2)=2 G_0 C != 0`.
  4. `PROVED` (exact rational evaluation of the corrected 23-monomial cost-18 connected-odd ledger): `G_0=1,124,746`, `G_1=-29,498,956`, `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `Q_3=-629,276,828,575/6`, `Q_4=-53,376,077,905,147/192`, `Q_5=-859,725,939,503,989/1920`, `Q_6=-7,265,311,502,233,307/15,360`, and `beta^18=-7,963,164,917/547,930,452,787,200`. Exact `Q_0..Q_18` are all nonzero; `Q_0..Q_14<0`, with higher-order sign flips `Q_15>0`, `Q_17>0`, `Q_16<0`, `Q_18<0`.
  5. `PROVED` (exact rational): nonlinear scalar H2 functionals at corrected cost-18:
     `log(1+G)`: `Q_0=-38,000,400/1,124,747<0`; `G/(1+G)`: `Q_0=-38,000,400/1,265,055,814,009<0`; variance model `2G/(1+G)^2`: `Q_0=85,481,519,796,000/1,422,867,731,639,180,723>0` (opposite sign to `C<0`, still nonzero, leading magnitude about `1.2e-4`).
  6. `PROVED` finite cancellation hierarchy: `(G-G_0)^d` cancels `Q_0..Q_{d-2}` exactly and has `Q_{d-1}=(-2)^{d-1} d/(d-1)! C G_1^{d-1} != 0`; verified for `d=1..8`. Explicitly `(G-G_0)^5` has `Q_0=Q_1=Q_2=Q_3=0` and `Q_4=-95,916,538,615,189,567,435,756,530,983,472,128,000 != 0`.
  7. `ERRATUM`: in a prior missing-monomial Borel jet table, the row for `rho_{1/2}^3 rho_1^5 rho_{3/2}` printed `Q_1=-3,526,272`, `Q_2=-45,886,080`, `Q_3=-309,276,000`; exact algebra gives `Q_1=-102,144`, `Q_2=-1,629,792`, `Q_3=-10,992,080`. The aggregate totals of that table are correct.
  8. `ERRATUM`: a connected-only cost-18 inventory gave `beta^18=-7,963,769,717/547,930,452,787,200`; the disconnected cube-bubble amplitude `1/216` on `rho_{1/2}^{10} rho_1^4` contributes `36/32,614,907,904=1/905,969,664`, giving the full `-7,963,164,917/547,930,452,787,200`.
- **Scope:** exact finite scalar formal Borel algebra at `t=2` for the corrected connected-odd one-step activity through cost 18. This is not an actual 4D SU(2) Wilson theorem. Actual-Wilson H2, O4c, existence, mass-gap and legal-torus targets remain `OPEN`. Multi-variable nonlinear convolution coincidences where singularities below `2` sum to `2`, zero-mode/log sectors, and general legal-torus critical-value membership remain `OPEN`.
- **One-line summary:** A general exact theorem shows that no nonconstant analytic composition or two-factor convolution of the scalar one-step Wilson activity cancels the `t=2` Borel logarithm; the corrected cost-18 scalar activity still has a nonzero `t=2` Stokes jump, including a positive-sign variance model, with exact nonlinear jet coefficients and two errata.
- **Opening -> result -> status change:** Prior work proved only the first two composition terms (`u^0 log u` and `u log u`) and left nonlinear convolution/accumulation and all-order cancellation open. This report proves the all-orders scalar composition theorem, the two-factor convolution formula and collision location, computes the corrected cost-18 nonlinear jets, and records the two errata. The scalar nonlinear Borel-convolution leaf moves from `OPEN` to a proved no-go with exact constants; the multi-variable and geometric leaves stay `OPEN`.
- **Files:** this report; reproducibility is exact rational arithmetic from the stated Borel product rule and the 23-monomial ledger listed below.

## 1. Formal setup and product rule

Use `z=1/beta`, `u=1-t/2`, and write the `t=2` Borel log jet of a formal series `f(z)` as
`B f(t) = sum_{N>=0} (Q_N(f)/pi) u^N log u + analytic`, with `Q_N(f)` rational. The exact product rule is
`Q_N(fg) = (1/N!) sum_{n+m=N} (-1)^m 2^m n! [Q_n(f) a_m(g) + Q_n(g) a_m(f)]`,
where `a_m(f)=[z^m]f`. For raw Bessel coefficients
`S_nu(z)=sum_k b_k^{(nu)} z^k`, `b_k^{(nu)}=(nu+1/2)_k (1/2-nu)_k/(k! 2^k)`,
the hypergeometric log coefficients are
`Q_N(S_nu)=(-1)^{nu+1} (nu+1/2)_N (1/2-nu)_N/(N!)^2`.
Ratios `R_{n/2}=S_{n+1}/S_1` and `rho_{n/2}=(n+1)R_{n/2}` follow by exact series division. In particular `Q_0(rho_{1/2})=-4`, `Q_0(rho_1)=0` with `Q_1(rho_1)=-48`, `Q_0(rho_{3/2})=-8`, and `[z]rho_{1/2}=-3`, `[z]rho_1=-12`, `[z]rho_{3/2}=-30`.

## 2. Nonlinear composition theorem and proof

Let `W(z)=G(z)-G_0=sum_{j>=1}W_j z^j` with `W_1=G_1 != 0` and `Q_0(W)=C != 0` (subtracting a constant changes only `a_0` and not the log jet).

**Lemma.** For every `m>=1`, `Q_j(W^m)=0` for `0<=j<m-1`, and
`Q_{m-1}(W^m)=(-2)^{m-1} m/(m-1)! C G_1^{m-1} != 0`.

*Proof.* Since `a_0(W)=0`, `a_1(W)=G_1`, and `W^{m-1}` is divisible by `z^{m-1}`, `a_k(W^{m-1})=0` for `k<m-1`. Induct on `m`. For `m>=2`, apply the product rule to `W^m=W^{m-1} W` at order `N<m-1`. The bracket `Q_n(W^{m-1})a_{N-n}(W)` needs `n>=m-2` and `N-n>=1`, so `N>=m-1`; the bracket `Q_n(W)a_{N-n}(W^{m-1})` needs `N-n>=m-1`, so `N>=m-1`. Both vanish. At `N=m-1`, only `n=m-2,k=1` in the first bracket and `n=0,k=m-1` in the second survive. With the induction hypothesis the first contributes `(-2)^{m-1}(m-1)/(m-1)! C G_1^{m-1}` and the second `(-2)^{m-1}/(m-1)! C G_1^{m-1}`; their sum is the claimed value. The base `m=1` is the hypothesis.

**Theorem.** Let `Phi` be analytic at `G_0` and nonconstant, with least `m_0>=1` such that `a_{m_0}=Phi^{(m_0)}(G_0)/m_0! != 0`. Then `B(Phi(G))(t)` has leading `t=2` log term `u^{m_0-1} log u` with
`Q_{m_0-1}(Phi(G)) = a_{m_0} (-2)^{m_0-1} m_0/(m_0-1)! C G_1^{m_0-1} != 0`.

*Proof.* Expand `Phi(G)=Phi(G_0)+sum_{m>=m_0}a_m W^m`. The product rule is linear in the `Q`-jets and uses only nonnegative powers of `z`, so `Q_N(Phi(G))=sum_{m=m_0}^{N+1} a_m Q_N(W^m)` (terms with `m>N+1` have `Q_N(W^m)=0` by the lemma). At `N=m_0-1` only `m=m_0` contributes, giving the displayed nonzero value. For `N<m_0-1` every term vanishes. The cancellation and constancy corollaries follow immediately.

**Stokes prefactor.** With `Disc B(t)=2 pi i sum_N (Q_N/pi) u^N`, the lateral Laplace jump is
`Delta G(beta)=2i e^{-2 beta} sum_{N>=0} sigma_N beta^{-N}`, `sigma_N=(-1)^N N! Q_N/2^N`.
For `Phi=(G-G_0)^m`, `sigma_{m-1}=m C G_1^{m-1} != 0`; in general `sigma_{m_0-1}=a_{m_0} m_0 C G_1^{m_0-1} != 0`.

**Two-factor convolution.** For `B(fg)=Bf*Bg`, `N=0` in the product rule gives `Q_0(fg)=f_0 C_g+g_0 C_f`. If `Bf,Bg` are analytic on `[0,2)`, then for `t<2` both integration arguments lie in `[0,2)`, so no singularity below `2` is created. At `t=2` the one-factor singularity is inherited by the formula; the first collision of two `t=2` singularities is at `t=4`. For two copies of the activity, `Q_0(G^2)=2 G_0 C=-2*1,124,746*38,000,400<0`.

## 3. Corrected cost-18 ledger and nonlinear jets

The 23-monomial connected-odd ledger consists of 9 old-support terms (areas 4, 8, 10, 12, 14, 16; mixed `(1^4,2^6)` and `(1^13,3^1)`; area 18 `(1^18)` with coefficients `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 10/81, 3/256, 41081/16384`), 9 missing even-spin cost-at-most-16 terms (`(1^8,2^1):1/8`, `(1^10,2^2):1/32`, `(1^12,2^1):9/32`, `(1^4,2^5):2/81`, `(1^10,2^3):1/144`, `(1^12,2^2):7/48`, `(1^14,2^1):349/256`, `(1^8,2^4):1/108`, `(1^3,2^5,3^1):2/81`), and 5 cost-18 terms (`(1^8,2^5):10/243`, `(1^10,2^4):29/1296`, `(1^12,2^3):7/1152`, `(1^14,2^2):3/32`, `(1^16,2^1):275/512`). Here `1` is `rho_{1/2}`, `2` is `rho_1`, `3` is `rho_{3/2}`.

Exact aggregate values:

| quantity | exact value |
|---|---:|
| `G_0=G(0)` | `1,124,746` |
| `G_1=[z]G` | `-29,498,956` |
| `Q_0` | `-38,000,400` |
| `Q_1` | `-1,831,151,992` |
| `Q_2` | `-21,234,143,413` |
| `Q_3` | `-629,276,828,575/6` |
| `Q_4` | `-53,376,077,905,147/192` |
| `Q_5` | `-859,725,939,503,989/1920` |
| `Q_6` | `-7,265,311,502,233,307/15,360` |
| `beta^18` | `-7,963,164,917/547,930,452,787,200` |

`Q_0..Q_14` are strictly negative. Exact higher coefficients are `Q_15=9,970,039,537,496,693,347,219/9,673,340,092,416,000>0`, `Q_16=-7,630,429,120,673,035,470,261,253/4,952,750,127,316,992,000<0`, `Q_17=152,587,042,073,026,033,759,988,111/90,673,425,407,803,392,000>0`, `Q_18=-3,452,878,396,747,380,191,224,148,003/1,886,007,248,482,310,553,600<0`.

Nonlinear scalar H2 functionals:

| `Phi(G)` | `a_1=Phi'(G_0)` | `Q_0` | `Q_1` |
|---|---:|---:|---:|
| `log(1+G)` | `1/1,124,747` | `-38,000,400/1,124,747` | `182,361,545,618,776/1,265,055,814,009` |
| `G/(1+G)` | `1/1,265,055,814,009` | `-38,000,400/1,265,055,814,009` | `2,424,305,800,783,576/1,422,867,731,639,180,723` |
| `2G/(1+G)^2` | `-2,249,490/1,422,867,731,639,180,723` | `85,481,519,796,000/1,422,867,731,639,180,723` | `-5,453,442,688,027,625,717,040/1,600,366,212,557,973,600,652,081` |

The variance model has `Q_0>0` while `C<0`: a sign flip, but the `t=2` logarithm and the leading Stokes coefficient are still nonzero.

## 4. Scope and reproducibility

All statements are exact finite scalar formal Borel algebra for the corrected connected-odd one-step activity and exact rational computations. No actual 4D SU(2) Wilson statement is proved or refuted; actual-Wilson targets remain `OPEN`. Multi-variable nonlinear convolution coincidences below `2`, zero-mode/log sectors, and general legal-torus critical-value membership remain `OPEN`.

The certificate checks raw hypergeometric jets, the old-support and missing monomial tables, all 23 ledger monomials and `beta^4..beta^18`, `G_0/G_1/Q_0..Q_18`, the composition lemma for `m=1..8`, the theorem on three nonlinear functionals and shifted powers, Stokes prefactors, convolution/associativity, and mutation/negative controls; it finishes with 0 failures. Deterministic pure-stdlib rational arithmetic is used throughout. The two errata in the summary card are exact: the corrected row `rho_{1/2}^3 rho_1^5 rho_{3/2}` has `Q_1=-102,144`, `Q_2=-1,629,792`, `Q_3=-10,992,080`; the disconnected `1/216` cube-bubble term contributes `1/905,969,664` to `beta^18`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
