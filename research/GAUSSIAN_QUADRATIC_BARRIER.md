# report - P2 Proof/Breach: bounded-covariance Gaussian quadratic-chaos barrier and exact frame certificates

**Slot:** report (Campaign C21, P2 Proof/Breach 2) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (and `QUOTE` only for attributed prior statements).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)` and `(SVG-W)` remain `OPEN`.** This slot proves no actual-Wilson witness and no actual-Wilson counterexample. The full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on the quoted inputs. No a candidate result/Clay claim.

2. **New independent theorem (`PROVED`): bounded-covariance Gaussian quadratic-chaos barrier.** Let `X` be any centered Gaussian vector (not necessarily stationary) with covariance `mI ⪯ C ⪯ MI`, `0<m≤M<∞`, and let `E_n` be the translated-cube resampling energy, normalized by cube volume `n^d` (the BP normalization). For **every** symmetric matrix `A`, the Wick quadratic observable
   \[
   f_A(X):=X^TAX-\operatorname{Tr}(AC)
   \]
   satisfies
   \[
   \boxed{\ \frac{E_n(f_A)}{\operatorname{Var}(f_A)}\ \ge\ \frac{m}{M}\ >\ 0\ }
   \tag{0.1}
   \]
   uniformly in `A`, cube side `n`, torus size and dimension, and in every enumeration of translated coordinate cubes. The same constant holds for all affine/quadratic Wick polynomials (linear + quadratic chaos). This **closes the explicit open problem of report §3.2** (“prove the summed Wick identity is `≥c(m,M) Var` for arbitrary symmetric `A`”) with the explicit sharp product-limit constant `c(m,M)=m/M=1/κ(C)`.

3. **Proof mechanism independent of prior P1/E methods (`PROVED`).** The proof is a finite-dimensional **frame lemma** for orthogonal projections
   \[
   M_Q:=P^{1/2}E_Q(E_Q^TPE_Q)^{-1}E_Q^TP^{1/2},\qquad P:=C^{-1},
   \]
   onto the subspaces `P^{1/2} span{e_i : i∈Q}`. For the `N` translated cubes `Q` of volume `K=n^d`,
   \[
   \sum_Q M_Q\ \succeq\ \frac{m}{M}K\,I.
   \tag{0.2}
   \]
   The proof is two lines from `P_QQ⪰(1/M)I` and `P⪯(1/m)I` (§2.3). It yields `c=m/M` directly, without stationary Fourier diagonalization, without any smooth-plane-wave restriction, and without the two-site ad hoc estimate of report.

4. **Exact rational certificates (`PROVED` finite arithmetic; pure stdlib).** `checks.py` (`checks.log`, **63 PASS / 0 FAIL**) certifies on non-diagonal rational covariances in 1D (`N=4,6`, cube sides `n=2,3`) and a 2D `3×2` torus, for full symmetric rational `A` with all entries nonzero:
   - conditional-variance/Wick identity and exact arithmetic inequalities `E_n(f_A)·M_hi ≥ Var(f_A)·m_lo`;
   - the frame inequality (0.2) on adversarial rational vectors and a rank-one high-condition-number `P` test (`a/b=1/4` certified);
   - linear-chaos analogue and product-Gaussian equality `E_n=Var` for a one-site Wick square (`ratio=1`);
   - UV-wing sequence arithmetic at `k=12` (`β=14,L_0=64,L=262144,n_k=8192,d_k=46340,δ=9.364787`).
   Representative exact quadratic ratios: `21944/21375=1.026620` (C4), `44124298128/31785506695=1.388189` (C6, `n=2`), `6637034209/4984528950=1.331527` (C6, `n=3`), `6734944853821/5093346660050=1.322302` (2D `3×2`); every one exceeds its certified `m_lo/M_hi` and the true `m/M`.

5. **Agreement with P1/E threads and scope.**
   - Agrees with earlier working reports linear-Gaussian barrier (`E_n(f_a)/Var(f_a)≥m/M`) and extends it from linear chaos to all Wick quadratics with the same constant.
   - Agrees with earlier working reports numerical contact-dominated quadratic ratios (`≈0.714` in the free-Maxwell surrogate); the present theorem gives an exact positive lower bound for bounded-spectrum Gaussian covariances, not for Maxwell (`m=0`).
   - No report P1 final report was present in the slot tree at audit time; the new theorem is compared against the inherited P1/B/E results report/311/312/314/315/316/317 above.
   - **Failure point / no overclaim:** bounded-spectrum Gaussian ≠ non-Gaussian 4D Wilson. Degree `≥3` Gaussian chaos and general bounded nonlinear functions are not covered. Free Maxwell/interacting Wilson can have `m→0` (infrared soft modes/toron), so (0.1) does not contradict nonconstructive free-Maxwell `(GC*_1)` or the report bounded nonlinear toy witness (whose latent massless field has unbounded covariance). Actual Wilson `(GC*)` and `(CD−)` remain `OPEN`.

---

## 1. Definitions and inherited inputs

For a finite `d`-dimensional torus `Λ_L=(Z/LZ)^d` with `N=L^d` sites and cube side `n` (`K:=n^d`), let `Q_x=x+{0,…,n−1}^d` be the translated cube rooted at `x`; there are `N` cubes, and every site belongs to exactly `K` of them. For a probability measure `μ` on `R^N` and `f∈L²(μ)`, write
\[
P_xf:=\mathbb E_\mu[f\mid X_{Q_x^c}],\qquad
E_n(f):=\frac1{n^d}\sum_{x\in\Lambda_L}\mathbb E_\mu[(f-P_xf)^2]
=\frac1K\sum_Q E_Q(f),
\tag{1.1}
\]
where `E_Q(f):=E Var_μ(f|X_{Q^c})`. This is exactly the BP normalization (earlier working reports); `BP(n,ϖ)` is `E_n(f)≥ϖ Var(f)` for all real gauge-invariant `f`. Only coordinate cubes are used, but the proof actually applies to any finite family of coordinate subsets in which every coordinate appears in exactly `K` members.

**Inherited actual-Wilson objects (quoted, unchanged):** for even `k≥12`, `β_k=k+2`, `b_k=2^k`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^kn_0` (`n_0≥2`), `d_k=⌊√(n_kL_k)⌋`. `(GC*_1)` asks for bounded real gauge-invariant `f_k` with `E'_{n_k}(f_k)/Var_{μ_k}(f_k)→0`; `(CD−_poly-W)` asks for a fixed bounded local gauge-invariant `O` with polynomial covariance lower bound at distance `d_k`. Both remain `OPEN` for actual Wilson (report/317). Nothing below reproves or strengthens the quoted Cor. 166/102 or Theorem 64; no actual-Wilson `BP` bound is asserted.

---

## 2. New theorem: quadratic-chaos barrier for bounded-spectrum Gaussian fields

### 2.1 Setting and conditional-variance identity

Let `X∼N(0,C)` on `R^N`, with `C` symmetric positive definite and
\[
mI\ \preceq\ C\ \preceq\ MI,\qquad 0<m\le M<\infty,\qquad P:=C^{-1}.
\tag{2.1}
\]
Then `M^{-1}I⪯P⪯m^{-1}I`. For a coordinate subset `Q`, let `P_QQ` be its principal block and
\[
K_Q:=(P_QQ)^{-1},
\tag{2.2}
\]
embedded as an `N×N` matrix supported on `Q`. This is the conditional covariance of `X_Q` given `X_{Q^c}`; the conditional covariance of the full vector `X` given `X_{Q^c}` is `K_Q` (zero outside `Q`).

For symmetric `A∈Sym_N(R)`, the Wick quadratic observable is
\[
f_A(X)=X^TAX-\operatorname{Tr}(AC),\qquad \mathbb E f_A=0.
\tag{2.3}
\]
Wick's formula gives `Var(f_A)=2 Tr((AC)^2)`. Write `B=E[X|X_{Q^c}]`, `R=X-B` (so `R` is supported on `Q`, independent of `B`, `R∼N(0,K_Q)`). With `K_Q` embedded:

**Lemma 2.1 (`PROVED`; conditional Wick identity).**
\[
E_Q(f_A)=4\operatorname{Tr}\!\bigl(AK_QA(C-K_Q)\bigr)+2\operatorname{Tr}\!\bigl((AK_Q)^2\bigr).
\tag{2.4}
\]

*Proof.* `f_A-E[f_A|X_{Q^c}]=2B^TAK_Q?` More precisely `2B^TAR+(R^TAR-Tr(AK_Q))`. The linear and quadratic Wick terms in the centered Gaussian `R` are orthogonal. Conditional variance is `4E[B^TAK_QAB]+2Tr((AK_Q)^2)`; averaging over `B` uses `E[BB^T]=C-K_Q`. ∎

Equivalently, in the `Q`-block form, if `A_Q=A_{QQ}`, `S_Q=C_{QQ}-K_Q`, then `E_Q=4Tr(A_QK_QA_QS_Q)+2Tr((A_QK_Q)^2)`; this omits no cross terms when `A_Q` is the full conditional quadratic block (the `B` vector outside `Q` contributes only through the `Q`-block of `A` in `R^T A R`).

### 2.2 Projection form and the single-cube identity

Set `A':=C^{1/2}AC^{1/2}=P^{-1/2}AP^{-1/2}`, symmetric, and
\[
M_Q:=P^{1/2}E_Q(P_QQ)^{-1}E_Q^TP^{1/2}.
\tag{2.5}
\]
Here `E_Q` is the `N×K` coordinate inclusion; `M_Q` is the orthogonal projection in Euclidean `R^N` onto `P^{1/2}\operatorname{span}\{e_i:i∈Q\}`. Note `K_Q=P^{-1/2}M_QP^{-1/2}` and `C-K_Q=P^{-1/2}(I-M_Q)P^{-1/2}`. Substituting into (2.4) and cyclicity of trace gives
\[
E_Q(f_A)=4\operatorname{Tr}\!\bigl(A'M_QA'(I-M_Q)\bigr)+2\operatorname{Tr}\!\bigl((A'M_Q)^2\bigr)
=2\|A'M_Q\|_F^2+2\|(I-M_Q)A'M_Q\|_F^2,
\tag{2.6}
\]
where the second equality is checked blockwise in an eigenbasis of the projection `M_Q` (`M_Q=diag(I,0)`). In particular `E_Q(f_A)≥2\|A'M_Q\|_F^2`.

Also
\[
\operatorname{Var}(f_A)=2\operatorname{Tr}((AC)^2)=2\operatorname{Tr}((A')^2).
\tag{2.7}
\]

### 2.3 Frame lemma and proof of the theorem

**Lemma 2.2 (`PROVED`; translated-cube frame bound).** For `S:=Σ_QM_Q`,
\[
S\ \succeq\ \frac{m}{M}K\,I_N.
\tag{2.8}
\]

*Proof.* Let `a:=λ_min(P)=1/M`, `b:=λ_max(P)=1/m`; `a/b=m/M`. For arbitrary `y∈R^N`, put `c:=P^{-1/2}y`, so `y=P^{1/2}c` and `‖y‖²=c^TPc`. For each `Q`,
\[
y^TM_Qy=(E_Q^TP^{1/2}y)^T(P_QQ)^{-1}(E_Q^TP^{1/2}y)
=(P_QQc_Q)^T(P_QQ)^{-1}(P_QQc_Q)=c_Q^TP_QQc_Q.
\]
Since `P⪰aI`, `P_QQ⪰aI` and `c_Q^TP_QQc_Q≥a‖c_Q‖²`. Summing over the `N` translated cubes, each coordinate belongs to exactly `K` of them, so
\[
y^TSy=\sum_Qc_Q^TP_QQc_Q\ \ge\ a\sum_Q\|c_Q\|^2\ =\ aK\|c\|^2.
\]
Since `P⪯bI` gives `c^TPc≤b‖c‖²`, we have `‖c‖²≥‖y‖²/b`, hence `y^TSy≥(a/b)K‖y‖²=(m/M)K‖y‖²`. ∎

**Theorem 2.3 (`PROVED`; quadratic-chaos Gaussian barrier).** Under (2.1), for every symmetric `A`, every cube side `n≥1`, every torus size, and every dimension,
\[
\frac{E_n(f_A)}{\operatorname{Var}(f_A)}\ \ge\ \frac{m}{M}.
\tag{2.9}
\]

*Proof.* By (2.6),
\[
E_n(f_A)=\frac1K\sum_Q E_Q(f_A)\ \ge\ \frac2K\sum_Q\|A'M_Q\|_F^2
=\frac2K\operatorname{Tr}\!\bigl((A')^2S\bigr).
\]
Since `(A')^2⪰0` and `S⪰(m/M)K I`, `Tr((A')^2S)≥(m/M)K Tr((A')^2)`. Thus `E_n(f_A)≥2(m/M)Tr((A')^2)=(m/M)Var(f_A)` by (2.7). ∎

### 2.4 Linear chaos and all degree-`≤2` Wick polynomials

**Proposition 2.4 (`PROVED`; linear + quadratic chaos).** Under (2.1), every real polynomial `f(X)=f_0+f_1(X)+f_2(X)` of Wiener chaos degree `≤2` (constant + linear + Wick quadratic) satisfies
\[
\frac{E_n(f)}{\operatorname{Var}(f)}\ \ge\ \frac{m}{M}.
\tag{2.10}
\]

*Proof.* For linear `f_1=a^TX`, `E_Q(f_1)=a_Q^TK_Qa_Q`. Since `P_QQ⪯bI`, `K_Q⪰b^{-1}I=mI`, so `E_n(f_1)≥(m/K)Σ_Q\|a_Q\|²=m\|a\|²`, while `Var(f_1)=a^TCa≤M\|a\|²`; hence `E_n(f_1)/Var(f_1)≥m/M`. Constant functions have zero ratio and add out. For `f=f_1+f_2`, conditional residuals in `R` are centered linear and Wick-quadratic in the Gaussian `R`, hence orthogonal; therefore `E_Q(f)=E_Q(f_1)+E_Q(f_2)` and `Var(f)=Var(f_1)+Var(f_2)`. Both terms satisfy the same lower bound, so their sum does. ∎

### 2.5 Exact constants, sharpness, and limits

- The constant is `c=m/M=1/κ(C)`, where `κ(C)=M/m`.
- **Sharpness at product Gaussian:** if `C=c_0I` then `m/M=1`, and `E_n(f)/Var(f)≥1` for all `f` (ANOVA); a one-site linear or Wick-quadratic observable attains equality `1`. Verified exactly for `C=2I` and `A=E_{00}` (`E_n=Var`).
- **Non-stationarity and non-smoothness:** no translation invariance, Fourier basis, or smooth coefficient restriction is used; arbitrary symmetric dense `A` is covered.
- **What fails if `m=0`:** the frame bound (2.8) degenerates. Free lattice Maxwell has covariance symbol `∼1/k̂²` with `min→0` as `L→∞`; its nonconstructive `(GC*_1)` does not contradict (2.9). The report bounded nonlinear toy witness has an independent massless latent field and also fails `m>0`.
- **Not a Wilson theorem:** interacting 4D SU(2) Wilson is non-Gaussian; no covariance bounds `m,M` for its gauge-invariant observables are known. This is a barrier theorem for a natural Gaussian quadratic-chaos class, not a claim about actual Wilson `(GC*_1)`/`(CD−)`.

---

## 3. Certified exact-rational computations (`checks.py`, `checks.log`)

All arithmetic in the inequalities is exact `fractions.Fraction`. Positive definiteness is certified by exact Sylvester leading-principal-minor determinants; `m_lo,M_hi` are rational bounds with `C−m_loI≻0` and `M_hiI−C≻0`, certifying `m_lo/M_hi≤m/M`. The code is pure Python 3 stdlib, deterministic, and reads no external files.

**Models tested (all non-diagonal covariance `C`, all dense symmetric `A`):**

| Model | `C` | cubes | certified `m_lo/M_hi` | exact quadratic `E_n/Var` | exact linear `E_n/Var` |
|---|---|---:|---:|---:|---:|
| 1D `C4`, `n=2` | `I+(1/4)Adj(C4)` | 4 of size 2 | `1/4` (true `1/3`) | `21944/21375 = 1.026620` | `0.979048` |
| 1D `C6`, `n=2` | `I+(1/5)Adj(C6)` | 6 of size 2 | `1/3` (true `3/7`) | `44124298128/31785506695 = 1.388189` | `1.128246` |
| 1D `C6`, `n=3` | same | 6 of size 3 | `1/3` | `6637034209/4984528950 = 1.331527` | `1.084853` |
| 2D `3×2`, `n=2` | `I+(1/20)vv^T`, `v=(1,-2,3,0,1,-1)` | 6 of size 4 | `9/19 = 0.473684` (true `5/9`) | `6734944853821/5093346660050 = 1.322302` | `1.026818` |
| product `C=2I`, one-site `A=E_{00}` | `2I` | 4 of size 2 | `1` | `1` exactly | - |
| adversarial `P=(3/5)I+(36/5)uu^T` | frame test | 4 of size 2 | `a/b=1/4` | frame slack `277.2` on dense `c` | - |

Every exact cross-multiplied inequality passed. UV-wing arithmetic at `k=12`: `β=14`, `L_0=64`, `L=262144`, `n_k=8192`, `d_k=46340`, `δ_k=9.364787`, `3n_k−2≤d_k≤L_k/4`, `2n_0+4≤L_0`, and `logL_0≤2^k/(17k)` all hold.

Reproduce:
```sh
python3 [redacted]/yang-mills/the working archive
# or write checks.log deterministically:
python3 [redacted]/yang-mills/the working archive
```

---

## 4. Agreement with inherited P1/E threads and red-team audit

1. **report §3.2 gap closed.** report left open: “proving that (their Wick identity) summed over cubes is `≥c(m,M)Var` for arbitrary symmetric `A`.” Theorem 2.3 proves exactly this, with `c=m/M`, and does so for non-diagonal `C` and non-stationary fields.
2. **earlier working reports linear theorem.** Their bound `m/M` for linear statistics is recovered by Proposition 2.4 with the same constant; the proof here uses `K_Q⪰mI` and the same incumbency count, so constants agree. No sign/factor discrepancy.
3. **earlier working reports numerical contact data.** Their free-Maxwell Wick-square ratios `≈0.714` (`L=4`), `0.732` (`L=6`), `0.734` (`L=8`) are finite-torus values for an *unbounded* (massless) covariance; the present theorem does not apply there, but in the finite bounded-spectrum truncations it predicts a positive floor and is consistent with those ratios.
4. **Hostile checks performed:** (i) factor `2` in `Var(f_A)=2Tr((AC)^2)` and in (2.6) verified by exact block computation and by the product equality test; (ii) `N` cubes and multiplicity `K` (not `N/K`) normalization checked exactly in all models; (iii) dense `A` with cross-block terms tested (the naïve `Q`-block-only formula is not used; cross terms `A_{Q,Q^c}` are retained via the full formula (2.4)); (iv) strict rational eigenvalue brackets verified by Sylvester minors, so no floating-point eigenvalue enters any certificate.
5. **Known limitation/error guard:** the statement is only for Gaussian `X` and chaos degree `≤2`. It does **not** assert a barrier for arbitrary bounded nonlinear `f`, degree `≥3` chaos, non-Gaussian measures, or actual 4D SU(2) Wilson. The report abstract bounded nonlinear toy witness uses a massless fibre (`m=0`) and hence is outside the theorem, not a counterexample to it.
6. **P1/E status note:** at the time of writing, no report P1 final report was present in `the working archive` (only working scripts), so comparison is against inherited P1/E reports report/311/312/314/315/316/317; if report P1 produces a different quadratic-class lower bound, Theorem 2.3 supplies an explicit `m/M` benchmark against which to check it.

---

## 5. Files, reproducibility, and final labels

- `the working archive` - this report.
- `the working archive` - pure Python 3 stdlib exact-`Fraction` certificates (63 checks).
- `the working archive` - deterministic runner writing `checks.log`.
- `the working archive` - **SUMMARY: PASS=63 FAIL=0**.
- Exploratory helper scripts (`explore.py`, `explore2.py`, `explore3.py`, `check_env.py`) are retained as provenance only; they are not used by the certificates.

**Final labels.**
- Theorem 2.3 (bounded-spectrum Gaussian quadratic-chaos barrier): **PROVED**.
- Proposition 2.4 (degree-`≤2` Gaussian chaos barrier): **PROVED**.
- Lemma 2.2 (translated-cube frame inequality): **PROVED**.
- Exact finite rational certificates: **PROVED** arithmetic / reproducible.
- `(GC*_1)`, `(CD−_poly-W)`, `(CD−_subexp-subseq-W)`, `(SVG-W)` for actual 4D SU(2) Wilson: **OPEN**.
- Degree-`≥3` Gaussian chaos / general bounded nonlinear Gaussian barrier: **OPEN**.
- Full-range `(H2)_diag` no-go: **PROVED-CONDITIONAL** on quoted Cor. 166/102 and a covariance/witness input; **no a breakthrough claim**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
