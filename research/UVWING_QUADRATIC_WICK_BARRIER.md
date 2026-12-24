# UV-wing fine/fibre barriers: a sharp quadratic-Wick bounded-spectrum Gaussian theorem and a β=0 plaquette correction

**Scope:** UV-wing resampling/Poincaré problem `(GC*_1)` and the related covariance target `(CD−_poly-W)`. This note is a model-class theorem plus exact arithmetic/red-team audits. **No actual 4D SU(2) Wilson target is proved or refuted; all actual-Wilson targets remain `OPEN`.**

## 1. Quadratic-Wick bounded-spectrum Gaussian barrier (`PROVED`)

Let `X∼N(0,C)` on a finite torus `Λ_L=(Z/LZ)^d` with `0<mI≼C≼MI` (`m>0`). For anchored cubes `V_z` of side `n` (periodic, `n≤L`), let `K_z` be the conditional covariance of `X_{V_z}` given `X_{V_z^c}`, embedded as an `N×N` matrix, and define
\[
E_n(g):=\frac1{n^d}\sum_{z\in\Lambda_L}\mathbb E\big[\operatorname{Var}(g(X)\mid X_{V_z^c})\big].
\]

**Theorem.** For every real symmetric matrix `A`, with the Wick quadratic observable `f_A(X)=X^T A X−Tr(AC)`,
\[
\boxed{\ \frac{E_n(f_A)}{\operatorname{Var}(f_A)}\ \ge\ \frac{m}{M}>0\ }
\]
for every cube side `n`.

**Proof.** Put `B=E[X|X_{V^c}]`, `R=X−B`, conditional covariance `K_z`. Then `f_A−E[f_A|X_{V^c}]=2B^TAR+{:}R^TAR{:}`, so
`E[Var(f_A|X_{V^c})]=4Tr(AK_zAC)−2Tr((AK_z)^2)=4Tr(AK_zAC)−2Tr(AK_zAK_z)`.
The Schur complement identity gives `K_z≼C` and `C≽mI⇒K_z≽mP_{V_z}` (`P_{V_z}` coordinate projection). Since `AK_zA≽0`,
`Tr(AK_zAK_z)=Tr((AK_zA)K_z)≤Tr((AK_zA)C)`, hence
`E[Var(f_A|X_{V^c})]≥2Tr(AK_zAC)=2Tr(K_z ACA)`.
Averaging over `z` uses `K_z≽mP_{V_z}` and `n^{-d}∑_zP_{V_z}=I` to give `E_n(f_A)≥2mTr(ACA)`. Finally `Var(f_A)=2Tr(ACAC)=2Tr((ACA)C)≤2MTr(ACA)`. Divide. ∎

**Consequences.** No quadratic Wick observable (arbitrary real symmetric `A`, all degree-2 Hermite chaos, nonstationary `C`, arbitrary linear combinations of local quadratic proxies treated as Gaussian quadratic forms) can witness `(GC*_1)` in any bounded-covariance Gaussian field. This closes the degree-2 Gaussian barrier left open in the UV-wing notes. The constant `m/M` is the same as for linear modes and is not sharp for quadratics (two-site check below). The hypothesis `m>0` is essential: critical/massless Gaussian fields (`m=0`) can have `E_n/Var→0` (soft linear modes). Higher multivariate chaos and arbitrary bounded functions of multivariate Gaussian fields remain `OPEN`; univariate nonlinear functions are already covered by the rank-one Hermite barrier.

## 2. Gauge-invariant sharpness construction (`COUNTEREXAMPLE` in an abstract gauge-matter class)

Tensor product-Haar SU(2) fine links with a scalar field constant on `b`-blocks whose coarse values form a massless critical Gaussian field (zero mode removed). The measure is gauge-invariant (the scalar is a singlet); the straight-path coarse law is product Haar and satisfies `BP(n_0,1)` exactly; yet `f_k=tanh(F_k/σ_k)` built from a long-wavelength mode `F_k` of the scalar is bounded and gauge-invariant and satisfies `E_{n_k}(f_k)/Var(f_k)=O(n_0/L_0)→0`. Thus **coarse BP plus gauge invariance alone cannot forbid a bounded fine/fibre witness**; a no-go for Wilson must use Wilson-specific coupling/straight-path structure. This is an abstract spectator-scalar construction, not a Wilson or pure-gauge counterexample.

## 3. Erratum: β=0 product-Haar single-plaquette ratio

For `O_p=1−½ReTr U_p` under product Haar, `E O_p=1`, `E O_p^2=5/4`, `Var(O_p)=1/4`. On any cube meeting the plaquette support, `P_xO_p=1`, so `O_p−P_xO_p=−½ReTr U_p` and `E[(O_p−P_xO_p)^2]=1/4` (not `5/4`). Hence, with `n^4+2n^3` cubes meeting the support,
\[
\frac{E_n(O_p)}{\operatorname{Var}(O_p)}=\frac{n^4+2n^3}{n^4}=1+\frac2n\qquad(2\text{ at }n=2,\ 5/3\text{ at }n=3),
\]
not the previously printed factor-5 value `5(1+2/n)`. The qualitative β=0 no-witness conclusion and the general product-measure inequality `E_n(f)≥Var(f)` survive; the fixed-support bound `∏(n−s_μ+1)/n^4` is valid for `n≥S` but weaker than `E_n≥Var` at finite `n`.

## 4. Exact checks and scope labels

Pure-stdlib exact rational checks (36 PASS / 0 FAIL) verify: exact quadratic barrier on 1D `L=4,n=2` and 2D `L=2×2,n=1` non-diagonal rational covariances for three symmetric `A` each; product-measure control `C=I`; two-site exact values (`m/M=1/3`, `X_1X_2` ratio `6/5`, diagonal ratio `3/4`, linear ratio `1/2`); β=0 plaquette ratio `1+2/n` at `n=2,3,4,8`; UV-wing sequence arithmetic and critical-toy scaling.

**Labels:** Theorem 1 and exact arithmetic are `PROVED`; the spectator scalar sharpness construction is `COUNTEREXAMPLE` in its abstract class; the β=0 formula correction is `ERRATUM`. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(SVG-W)`, unconditional full-range `(H2)_diag` no-go, and the Clay mass gap remain `OPEN` (conditional no-go targets `PROVED-CONDITIONAL`); higher multivariate/all-chaos bounded-spectrum Gaussian barrier and sharp quadratic constant are `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
