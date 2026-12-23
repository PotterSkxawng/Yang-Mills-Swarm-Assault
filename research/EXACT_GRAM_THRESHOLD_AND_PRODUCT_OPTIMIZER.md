# Exact General-Block Gram Threshold, Exact-Product Optimizer for the Sharp SDPI Closure, and Certified Cor. 102 Constants

**Wave:** report · **Campaign:** C12 (SDPI Gram, cross-leakage, optimized margins, Cor. 102) · **Role:** E3 Computation/Certification 3 · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `ERRATUM`, `OPEN`. Every actual 4D SU(2) Wilson input (`(M1)-(M4)`, `(H1)` on all tori, Def. 44 regularity, existence, mass gap) remains `OPEN`; no top-tier/a candidate result or Clay claim is made.

## 0. Summary

1. **Exact general-block Gram threshold (`PROVED`).** For every positive Hilbert block `T=[[A,C],[C*,D]]>0` with `S=A-CD^{-1}C*>0`, `B_c>=0`, `T_A=diag(0,I_v)`, `T_B=diag(B_c,0)`, put `D_A=D-C^*A^{-1}C`, `D_A>0`,
   `\alpha=\|D_A^{-1}\|=\|T^{-1/2}T_AT^{-1/2}\|`, `\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|`, `\delta^2=\|B_c^{1/2}S^{-1}CD^{-1}\|^2`.
   For `C_A>\alpha`, `S_A=A-C(D-C_A^{-1}I)^{-1}C^*>0`, `\beta(C_A)=\|B_c^{1/2}S_A^{-1}B_c^{1/2}\|`:
   \[
   T-T_A/C_A>0\iff C_A>\alpha,\qquad
   T-T_A/C_A-T_B/C_B\ge0\iff C_B\ge\beta(C_A),
   \]
   \[
   \beta\le\beta(C_A)\le\beta+\frac{\delta^2}{C_A-\alpha}.
   \]
   Hence the SDPI Gram margin criterion `\alpha\le C_A,\ \beta\le C_B,\ \delta^2\le(C_A-\alpha)(C_B-\beta)` is **necessary and sufficient** for the general-block Loewner inequality; it is not merely a sufficient scalar reduction. The upper bound is attained by scalar 2×2 blocks for every admissible parameter triple and is strict for some non-scalar blocks (exact rational 4×4 example: `\beta(2)=6/5<60/49`, gap `6/245`). This closes the implicit Gram criterion step behind the sharp report closure.

2. **Exact finite-product optimizer for the sharp closure (`PROVED`).** For `C_B^*(n;m)=(1+K_0/n)(1+r(m)K_1/(n-K_1))`, `r(m)=1+u_0/m`, `u_0=1+a`, `n_k=n_02^k`, the exact dyadic product `\Gamma(m)=\prod_{k\ge0}C_B^*(n_k;m)` and objective `\Phi(m)=\min(1/2,1/(u_0+m))/\Gamma(m)` have derivative in the interior `u>2`:
   \[
   \frac{d}{dm}\log\Phi(m)=\frac{-1+q(m)}{u_0+m},\qquad
   q(m)=\frac{u_0K_1(u_0+m)}{m}\sum_{k\ge0}\frac1{mn_02^k+u_0K_1}.
   \]
   `q` is strictly decreasing, `q(0+)=\infty`,`q(\infty)=0`; its unique root `m_*` is the global maximizer in the interior branch, while for `0\le a<1` the boundary `m=1-a` (`u=2`) wins iff `q(1-a)\le1`. The exact boundary threshold solves
   \[
   u_0(1+u_0)K_1\sum_{k\ge0}\frac1{n_02^k+u_0K_1}=1,\qquad u_0=1+a.
   \]
   For `a=0,n_0=2` this gives `K_1^{*,ex}=0.59417379456375...` (`0.59417<K_1^{*,ex}<0.59418` exact rational certificate), versus the leading-exponent `0.5` (factor `1.18835`). Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`: `m_*=1.400063625031...` (`1.4000636<m_*<1.4000637`), `u_*=2.400063625031...`, `\log\Gamma=1.885232386507...`, `\Gamma=6.587885199773...`, `\varpi_{\max}^{ex}=0.063245731872...` bracketed exactly by `0.063245729235<\varpi_{\max}^{ex}<0.063245734509`. At the leading `m=\varphi` the exact product objective is `0.062779085747<\varpi_{\max}^{ex}`; report's leading value `0.075739334827` is not a finite-n lower bound, and its certified `0.02575` is superseded by our certified `0.063245729`.

3. **Certified Cor. 102 propagation (`PROVED-CONDITIONAL`).** Under `(H1)` and the all-f bounds `(M1)-(M4)` (plus Def. 44 diagonal-limit/nontriviality/regularity) uniformly on every intermediate tower law, taking `u=u_0+m_*^{ex}` gives `S(n_j,n_{j-1};u,C_B^*(n_{j-1}))` at every level and Cor. 102 yields `BP(n_k,\varpi)` with `\varpi=\Phi(m_*)=\varpi_{\max}^{ex}` (if `n_0\le K_1`, restart at `2^{j_0}n_0>K_1` or absorb finite factors), hence
   \[
   m_*^{Cor102}=\frac{16\varpi}{625e^2\ell},\qquad
   m_*^{imp}=\frac{\varpi}{16e^2\ell}=\frac{625}{256}m_*^{Cor102},\qquad \ell=n_0a_0.
   \]
   Benchmark `\ell=n_0=2`: `m_*^{Cor102}=1.09560052e-4`, `m_*^{imp}=2.67480595e-4`. Table:

   | `K_0` | `K_1` | `n_0` | `a` | regime | `m_{opt}` | `\log\Gamma` | `\varpi_{exact}` | `m_*^{Cor102}` | `m_*^{imp}` |
   |---:|---:|---:|---:|---|---:|---:|---:|---:|---:|
   | 0 | 0.25 | 2 | 0 | boundary | 1 | `0.501500835` | `0.302810520` | `5.2456e-4` | `1.2807e-3` |
   | 0 | 0.5 | 2 | 0 | boundary | 1 | `1.012326459` | `0.181686312` | `3.1473e-4` | `7.6839e-4` |
   | 0 | `K_1^{*,ex}` | 2 | 0 | boundary/interior | 1 | `1.209344275` | `0.149196439` | `2.5845e-4` | `6.3099e-4` |
   | 0 | 1 | 2 | 0 | interior | `1.400063625` | `1.885232387` | `0.063245732` | `1.0956e-4` | `2.6748e-4` |
   | 1 | 1 | 2 | 0 | interior | `1.400063625` | `2.754109039` | `0.026526679` | `4.5952e-5` | `1.1219e-4` |
   | 0 | 1 | 4 | 0 | boundary | 1 | `1.012326459` | `0.181686312` | `1.5737e-4` | `3.8420e-4` |
   | 0 | 2 | 4 | 0 | interior | `1.400063625` | `1.885232387` | `0.063245732` | `5.4780e-5` | `1.3374e-4` |
   | 0 | 0.5 | 2 | 0.5 | interior | `1.346858808` | `1.060987069` | `0.121577509` | `2.1061e-4` | `5.1418e-4` |

   Ideal target comparison: literal Cor. 102 max `8/(625e^2)=0.0017322916/\ell` is below Smith's `\log(3425/3416)=0.0026311958/\ell` for every `\Gamma\ge1`; improved max `1/(32e^2)=0.0042292276/\ell` exceeds it, requiring `\varpi\ge0.31107`.

## 1. Proof of the exact Gram threshold

Write `T^{-1}=[[S^{-1},-Y],[-Y^*,W]]` with `Y=S^{-1}CD^{-1}:H_v\to H_c` and `W=D^{-1}+D^{-1}C^*S^{-1}CD^{-1}=D_A^{-1}`; then `\alpha=\|T^{-1/2}T_AT^{-1/2}\|=\|T_A T^{-1}T_A\|=\|W\|`, `\beta=\|B_c^{1/2}S^{-1}B_c^{1/2}\|`, `\delta^2=\|T_AT^{-1}T_B^{1/2}\|^2=\|Y^*B_c^{1/2}\|^2=\lambda_{\max}(B_c^{1/2}YY^*B_c^{1/2})`.

(a) `T-T_A/C_A=[[A,C],[C^*,D-C_A^{-1}I]]` is positive iff its Schur complement `D_A-C_A^{-1}I>0`, iff `C_A>\|D_A^{-1}\|=\alpha`.

(b) For `C_A>\alpha`, the Schur complement of `T-T_A/C_A-T_B/C_B=[[A-B_c/C_B,C],[C^*,D-C_A^{-1}I]]` wrt its positive bottom-right block is `S_A-B_c/C_B`; this is PSD iff `B_c^{1/2}S_A^{-1}B_c^{1/2}\le C_BI`, i.e. `C_B\ge\beta(C_A)`.

(c) `D-C_A^{-1}I\le D` gives `S_A\le S`, hence `\beta(C_A)\ge\beta`. For the upper bound, `K:=T^{-1/2}T_AT^{-1/2}\ge0`, `\|K\|=\alpha`; for `C_A>\alpha`, `(I-K/C_A)^{-1}=\sum_{n\ge0}C_A^{-n}K^n` (operator norm) and
\[
(T-T_A/C_A)^{-1}=T^{-1/2}(I-K/C_A)^{-1}T^{-1/2}=\sum_{n\ge0}C_A^{-n}T^{-1/2}K^nT^{-1/2}.
\]
One verifies `T^{-1/2}K^nT^{-1/2}=(T^{-1}T_A)^nT^{-1}`. With `T_A=diag(0,I_v)`, `T^{-1}T_A=[[0,-Y],[0,W]]`, hence `(T^{-1}T_A)^n=[[0,-YW^{n-1}],[0,W^n]]` and `[(T^{-1}T_A)^nT^{-1}]_{cc}=YW^{n-1}Y^*` (`n\ge1`), `[T^{-1}]_{cc}=S^{-1}`. Sandwiching the `c-c` block by `B_c^{1/2}`:
\[
B_c^{1/2}S_A^{-1}B_c^{1/2}=B_c^{1/2}S^{-1}B_c^{1/2}+\sum_{n\ge1}C_A^{-n}Z_n,\qquad
Z_n=B_c^{1/2}YW^{n-1}Y^*B_c^{1/2}.
\]
Since `0\le W\le\alpha I`, `W^{n-1}\le\alpha^{n-1}I`, so `Z_n\le\alpha^{n-1}Z_1`, `Z_1=B_c^{1/2}YY^*B_c^{1/2}`, `\lambda_{\max}(Z_1)=\delta^2`. Summing gives `B_c^{1/2}S_A^{-1}B_c^{1/2}\le B_c^{1/2}S^{-1}B_c^{1/2}+(C_A-\alpha)^{-1}Z_1`; taking norms proves `\beta(C_A)\le\beta+\delta^2/(C_A-\alpha)`. ∎

**Sharpness and strictness.** In scalar 2×2 blocks `W=\alpha I` and `Y` are scalar, so equality holds for every `C_A>\alpha` (four exact rational families checked). For the rational 4×4 diagonal block `A=\mathrm{diag}(1,1)`, `D=\mathrm{diag}(1,2)`, `C=\mathrm{diag}(0,1/2)`, `B_c=I` one has `\alpha=1,\beta=8/7,\delta^2=4/49`; at `C_A=2`, `\beta(2)=6/5<60/49=\beta+\delta^2/(C_A-\alpha)` (gap `6/245`). Changing `B_c=\mathrm{diag}(2,1)` gives `\beta=2<16/7=\beta_0/(1-\kappa)`, so report's phrase “exact Schur identity `\beta=\beta_0/(1-\kappa)`” is only an inequality in general blocks; report uses only `\le`, so its closure is unchanged.

## 2. Exact-product optimizer proof and certificates

`\Gamma(m)=\prod_{k\ge0}(1+K_0/n_k)(1+r(m)K_1/(n_k-K_1))` converges for `n_0>K_1` since `\sum_k1/n_k^2<\infty`; with `n_k\ge2K_1`, `\log\Gamma(m)\le2K_\infty/n_0+rK_1^2\sum_k1/[n_k(n_k-K_1)]`, `K_\infty=K_0+rK_1`. In the interior `u_0+m>2`, differentiating gives `\frac{d}{dm}\log\Phi(m)=(-1+q(m))/(u_0+m)` with
`q(m)=u_0K_1(u_0+m)\sum_k1/[m(mn_02^k+u_0K_1)]`.
Each summand `u_0K_1(u_0+m)/[m(mn_02^k+u_0K_1)]` is strictly decreasing in `m>0`, so `q` strictly decreases from `\infty` to `0`; hence unique `m_*` with `q(m_*)=1`, global interior maximum. On `m\le1-a` (`u\le2`), `\Phi=1/(2\Gamma)` is strictly increasing in `m` because `\Gamma` decreases; so boundary `m=1-a` is optimal iff `q(1-a)\le1`. Since each `K_1/(mn_02^k+u_0K_1)` is increasing in `K_1`, `q(1-a;K_1)` strictly increases from `0` to `\infty`, giving the unique boundary threshold equation. ∎

Exact rational certificates (`Fraction` arithmetic, finite product `K=36` plus geometric tail): `q(1,0.59417)<1<q(1,0.59418)`; `q(1.4000636)>1>q(1.4000637)`; `\Gamma` and `\varpi` intervals for benchmark and boundary row as stated in §0. Full checks: 56 PASS / 0 FAIL, pure Python 3 stdlib (`src/checks.py`, `checks.log`), including exact 4×4 matrix/resolvent identities `(T^{-1}T_A)^nT^{-1}` for `n=1..4`, Loewner `Z_n\le\alpha^{n-1}Z_1`, scalar equalities, rational `q`/`\Gamma`/`\varpi` brackets, and Cor. 102/errata arithmetic.

## 3. Conditional Cor. 102 statement and open inputs

Assume `(H1)` `BP(n_0,\varpi_0)` on the coarsest law and, at every level `j\ge1` with `n_{j-1}>K_1`, uniform all-f bounds `(\alpha)\ \alpha_j\le u_0+m-m`, `(M1)\ \beta_{0,j}\le1+K_0/n_{j-1}`, `(M2)\ \kappa_j\le K_1/n_{j-1}`, plus `(M4)` uniformity along intermediate tower laws and tuning (if `n_0\le K_1`, restart at `n_{j_0}=2^{j_0}n_0>K_1` with `\ell'=n_{j_0}a_0`, or absorb finite factors into `\Gamma_{pre}\ge1`). Then Theorem 1 and the sharp closure give the per-step Gram inequalities with `C_A=u_0+m`, `C_B\le C_B^*(n_{j-1};m)`; the product is bounded by `\Gamma(m)`, so Cor. 102 yields `BP(n_k,\varpi)` with `\varpi=\min(\varpi_0,1/u)/\Gamma(m)\ge\Phi(m)`, and (with Def. 44 limit/nontriviality/regularity) the continuum gap with `m_*^{Cor102}=16\varpi/(625e^2\ell)` or `m_*^{imp}=\varpi/(16e^2\ell)`. Taking `m_*^{ex}` (or `1-a` in the boundary branch) maximizes the rate. This is `PROVED-CONDITIONAL`; every actual 4D SU(2) Wilson input `(M1)-(M4)`, `(H1)` on all tori, and Def. 44 remains `OPEN`.

## 4. Audit/errata and files

- `ERRATUM` report §2 wording `\beta=\beta_0/(1-\kappa)`: general blocks only `\beta\le\beta_0/(1-\kappa)`; scalar equality. No change to report closure (only `\le` used).
- `ERRATUM` report route-map claim that Lean report `/16` supersedes report `/4`: report formalizes only the old report lossy closure `K_0+2K_1+4uK_1/m`, `K_1^*=n_0(1-a)^2/[16(1+a)]`; report `/4` is the sharp general-block closure (consistent with report/432 H3).
- `COUNTEREXAMPLE` (to overly strong wording, not to report closure): rational 4×4 blocks with strict `\beta(2)<\beta+\delta^2/(C_A-\alpha)` (`6/245`) and `\beta<\beta_0/(1-\kappa)` (`2<16/7`).
- Files: report; `src/checks.py` + `checks.log` (56 PASS/0 FAIL); `tables/exact_product_optimizer.csv` (10 rows); `tables/rational_certificates.txt`. Reproduce with pure Python 3 stdlib: `python3 src/checks.py`.
- Credit: builds on internal SDPI Gram closure reports, report/183/369/377/432; no external unlicensed material copied; no external data used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
