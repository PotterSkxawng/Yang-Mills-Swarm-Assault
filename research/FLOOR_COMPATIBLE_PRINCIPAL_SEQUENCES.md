# Floor-compatible principal sequences, cumulative floor defect, and rational/irrational floor-correction continuity

## Integrator card

- **Exact claims / labels.**
  - `PROVED` (exact arithmetic): single-step, `K`-step and all-`K` ray floor-compatibility criteria; rational/quadratic-irrational census and prefix-chain densities; cumulative-defect identity `D_K = floor(L^K theta)` with exponential growth and normalized limit `theta/(N_0 s)`; exact prefix-length formula and Fibonacci-convergent table.
  - `PROVED` (real analysis): monotone floor-time correction lemma - convergence of finite nonincreasing traces on a left neighborhood of `t=s`, with left-continuous limit, forces `L_N(s_N)->L(s)` for `s_N = floor(Ns)/N <= s`.
  - `COUNTEREXAMPLE` (abstract positive spectra; **not** actual 4D Wilson): endpoint single-time family with convergence at every fixed `t >= s` but different moving-point limit at `s_N`; floor-compatible-ray-only family independent of `s` (hence `C^infinity` in `s`) that converges along every floor-compatible principal ray yet fails full `(CTL)_s`.
  - `PROVED` analysis + `NUMERICAL` tables: exact floor bias in the solvable 2D `Z_2`, `Z_q`, `U(1)` (cited) and `SU(2)` principal-box benchmarks.
  - `OPEN`: actual 4D `SU(2)` Wilson principal-box `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`; no Wilson-specific uniform floor-smoothing/derivative bound is proved here.
- **Scope.** Deterministic integer/rational arithmetic on principal floor boxes `T_N = floor(N s)` (any dimension/reduced model), exact finite tests, and exact lower-dimensional solvable gauge benchmarks. None of the exact or counterexample results is an actual 4D `SU(2)` Wilson theorem or counterexample.
- **Constants checked.** `c = 1/8192 = 2^{-13} = 1.220703125e-4`; `delta = e^c - 1 = 1.2207776338377108e-4` (exact rational interval of width `8.01e-32` around it); `a_* = log(1/delta) = 9.010852311502157`; exact rational lower bound `log 2 > 0.693146 > c`; 2D `Z_2` threshold `s_* = sqrt(a_*/2) = 2.122598915422` at `sigma=1`.
- **Files.** `REPORT.md`; `checks.py` (pure Python 3 stdlib, no file reads, deterministic); `checks.log` (`SUMMARY: PASS=39334 FAIL=0`). Reproduce with `python3 checks.py > checks.log`.
- **One-line public summary.** Exact floor-compatibility criteria, a cumulative-defect obstruction, and sharp floor-correction continuity results for principal floor boxes with rational and irrational `s`.
- **Opening exploited.** Prior-wave floor-compatibility lemma (`T_{LN}=L T_N` iff `{Ns/L}<1/L`, all-`K` ray iff `N_0 s in Z`), all-ray prime obstruction, shifted-time continuity lemma, and exact solvable 2D `Z_2`/`Z_q`/`U(1)`/`SU(2)` benchmarks.
- **Ledger item moved.** Floor-compatible principal sequences and rational/irrational `s` floor-correction continuity: from `OPEN` to `PROVED` exact characterization/census/cumulative-defect theorem plus `PROVED` conditional continuity lemma and matching `COUNTEREXAMPLE`s in the abstract/testbed scope; the actual-Wilson 4D target remains `OPEN`.

---

## 0. Setup and verdict at a glance

For `s>0`, `N>=1`, let

\[
T_N:=T_N(s):=\lfloor Ns\rfloor,\qquad \theta_N:=\{Ns\}=Ns-T_N\in[0,1),\qquad s_N:=\frac{T_N}{N}=s-\frac{\theta_N}{N}\in[s-1/N,s).
\tag{0.1}
\]

The principal floor box has integer spatial side proportional to `T_N` and normalized box parameter `s_N -> s` with `0 <= s-s_N < 1/N`. Along a geometric ray `N_K=L^K N_0` (`L>=2`), exact straight-path block-spin scaling needs `T_{N_K}=L^K T_{N_0}`. Define the cumulative defect

\[
D_K:=T_{L^K N_0}-L^K T_{N_0}\in\mathbb{Z}_{\ge0}.
\tag{0.2}
\]

**What is new or certified in this note.**

1. **Exact criteria and census (Section 1, `PROVED`).** Single-step (`K=1`), `K`-step, and all-`K` ray criteria are re-verified exhaustively in exact arithmetic: `21,600` single-step and `8,640` `K`-step cases (`K=2,3,4`) over rational and quadratic-irrational `s`, plus all-`K` ray scans. Exact densities are tabulated for rational and irrational `s`: base/ray compatibility fractions `1`, `1/L^K`, `ceil(q/L^K)/q`, and unconditional fractions obtained by dividing by `L^K` (recovering the single-step `1/L`, `1/L^2`, `ceil(q/L)/q / L` table).
2. **Exact prefix-length and convergent tables (Section 1.3, `PROVED`).** For `theta>0`, the largest exact-compatible prefix length is the largest `K` with `L^K theta<1`, i.e. `ceil(log_L(1/theta))-1`; verified on `1467` reduced rationals. For golden-ratio Fibonacci bases `N_0=F_j` (`j` odd), `K_max = ceil(j log_2 phi)-1` exactly matches the defect scan up to `j=21`, and the first defect `D_{K_max+1}=1`.
3. **Cumulative-defect theorem (Section 2, `PROVED`).** `D_K=floor(L^K theta)`, so `D_{K+1}>=L D_K`; for `theta>0`, `D_K` grows like `L^K theta` and
   \[
   \frac{D_K}{T_{L^K N_0}}\xrightarrow[K\to\infty]{}\frac{\theta}{N_0 s}\in(0,1).
   \tag{0.3}
   \]
   Thus along an incompatible ray the coarse box side `L^K T_{N_0}` is asymptotically a fixed fraction `theta/(N_0 s)` smaller than the actual fine side `T_{L^K N_0}`: the individual floor error `<1` is multiplied by `L^K` under blocking and is **not** a small error in the block-spin comparison.
4. **Floor-correction continuity lemma and sharp endpoint (Section 3, `PROVED` + `COUNTEREXAMPLE`).** If finite nonincreasing traces `L_N(t)` converge for all fixed `t` in a left neighborhood `(s-eps,s]` to a left-continuous finite `L(t)`, then `L_N(s_N)->L(s)` (squeeze). Convergence only at `t=s` (or on `[s,infinity)`) is insufficient: an exact single-level-plus-cloud family has `L_N(t)` convergent for every fixed `t>=1/2` yet `L_N(s_N)->L(1/2)+1 != L(1/2)`.
5. **Floor-compatible-ray-only obstruction (Section 3.3, `COUNTEREXAMPLE`).** A family independent of `s` (`C^infinity` in `s`) converges along **every** floor-compatible principal ray at rational `s=p/q` to the common limit `e^{-t}` but fails full `(CTL)_s` on the full sequence; this shows that ray convergence over floor-compatible bases plus uniform finite-`N` continuity in `s` does not replace uniformity over non-compatible boxes.
6. **Solvable benchmark floor biases (Section 4, `PROVED` analysis + `NUMERICAL` logs).** In 2D `Z_2`, `X_N^floor(s)>=X_cont(s)` exactly, with asymptotic `N(X_N^floor-X_cont)->theta K(s)`, `K(s)=4s e^{-2s^2}/(1+e^{-2s^2})` and explicit bound `<=4s/N`; in 2D `Z_q` the residual to `4s_N(1-cos(2pi m/q))` decays as `O(N^{-2delta_q})` while the floor bias is `O(theta/N)`; in 2D `SU(2)`, `E_{1/2}=2 sigma T_N/N` exactly at the tuned principal box. Actual 4D Wilson remains `OPEN`.

---

## 1. Exact floor-compatibility criteria and census

### 1.1 Single-step, multi-step and all-`K` ray criteria (`PROVED`)

**Theorem 1.** Fix `s>0`, integer `L>=2`, `K>=1`, `m>=1`, and `T_N=floor(Ns)`.

1. `T_{Lm}=L T_m` iff `{ms}<1/L`.
2. `T_{L^K m}=L^K T_m` (for all `j=1,...,K`) iff `{ms}<1/L^K`.
3. Along the ray `N_K=L^K N_0` (`K>=1`), `T_{L^K N_0}=L^K T_{N_0}` for **all** `K>=1` iff `theta_{N_0}=0`, i.e. `N_0 s in Z`.

*Proof.* (1) Write `ms=q+u`, `q=T_m in Z`, `u={ms} in [0,1)`. Then `T_{Lm}=floor(Lq+Lu)=Lq+floor(Lu)`, so equality to `Lq` iff `floor(Lu)=0` iff `u<1/L`. (2) Write `L^K ms=L^K q+L^K u`; equality `T_{L^K m}=L^K q` iff `floor(L^K u)=0` iff `L^K u<1`; this also forces `floor(L^j u)=0` for all `j<=K`. (3) `T_{L^K N_0}=floor(L^K(m+theta))=L^K T_{N_0}+floor(L^K theta)`. If `theta=0`, the last term vanishes for all `K`. If `theta>0`, choose `K` with `L^K theta>=1`; then `floor(L^K theta)>=1`, so equality fails. ∎

Criterion (1) and the `K=1` all-`K` corollary are the inherited floor-compatibility lemma; Theorem 1(2)-(3) record the exact `K`-step and all-`K` extensions used below. Independent exact checks: for `s` in `{1,1/2,1/3,2/3,3/7,7/10,5/6,13/12,2,5/3,1/100}` and `{sqrt2,sqrt3,phi,1/sqrt2,1/phi,(3+sqrt2)/7,4/sqrt3}`, `L=2..5`, `21,600` single-step cases pass; `L=2,3`, `K=2,3,4`, `8,640` multi-step cases pass; all-`K` scans (`L=2`, `K<=24`, `N_0<=120`) match `q|N_0` for rationals and find none for irrationals. Quadratic irrational floors are computed exactly by integer square roots: `floor(N(a+b sqrt d)/q)=(Na+isqrt(N^2 b^2 d))//q`.

### 1.2 Rational and irrational `s` census (`PROVED` density theorem + exact finite counts)

Write rational `s=p/q` in lowest terms (`q=1` for integers). Consequences of Theorem 1:

| Quantity (`L>=2`, `K>=1`) | Integer `s` (`q=1`) | Rational `s=p/q` (`q>=2`) | Irrational `s` |
|---|---|---|---|
| bases `N_0` with exact `K`-step prefix | `1` | `ceil(q/L^K)/q` | `1/L^K` |
| all-`K` compatible bases (`N_0 s in Z`) | all `N_0` | multiples of `q` (density `1/q`) | none (density `0`) |
| exact `K`-block chain among all `N=L^K m` | `1/L^K` | `ceil(q/L^K)/(q L^K)` | `1/L^{2K}` |
| single-step (`K=1`) among all `N` | `1/L` | `ceil(q/L)/(q L)` | `1/L^2` |
| prefix length `P(K_max>=K)` | `1` | `ceil(q/L^K)/q` | `1/L^K` |

For rational `s`, `{N_0 s}` takes the `q` residues `k/q` uniformly (`k<q/L^K` gives `ceil(q/L^K)` values). For irrational `s`, `{N_0 s}` is equidistributed by Weyl, giving `P(theta<L^{-K})=L^{-K}`; the all-`K` ray requires exact `theta=0`, impossible for irrational `s`. These recover the inherited single-step densities (`1/L`, `1/L^2`, `ceil(q/L)/(qL)`) and extend them to `K`-step chains.

Exact finite counts (pure integer arithmetic) match the formulas; selected rows (`empirical/theory`):

| `s` | `M` | `L=2,K=1` base | `L=2,K=2` base | `L=2,K=3` base | `L=3,K=1` base | `L=3,K=2` base |
|---:|---:|---:|---:|---:|---:|---:|
| `1` | 2400 | 1.0000/1.0000 | 1.0000/1.0000 | 1.0000/1.0000 | 1.0000/1.0000 | 1.0000/1.0000 |
| `1/2` | 2400 | 0.5000/0.5000 | 0.5000/0.5000 | 0.5000/0.5000 | 0.5000/0.5000 | 0.5000/0.5000 |
| `7/10` | 2400 | 0.5000/0.5000 | 0.3000/0.3000 | 0.2000/0.2000 | 0.4000/0.4000 | 0.2000/0.2000 |
| `5/6` | 2400 | 0.5000/0.5000 | 0.3333/0.3333 | 0.1667/0.1667 | 0.3333/0.3333 | 0.1667/0.1667 |
| `13/12` | 2400 | 0.5000/0.5000 | 0.2500/0.2500 | 0.1667/0.1667 | 0.3333/0.3333 | 0.1667/0.1667 |
| `1/100` | 2400 | 0.5000/0.5000 | 0.2500/0.2500 | 0.1300/0.1300 | 0.3400/0.3400 | 0.1200/0.1200 |
| `sqrt2` | 4800 | 0.5002/0.5000 | 0.2500/0.2500 | 0.1248/0.1250 | 0.3333/0.3333 | 0.1108/0.1111 |
| `phi` | 4800 | 0.5000/0.5000 | 0.2502/0.2500 | 0.1252/0.1250 | 0.3335/0.3333 | 0.1113/0.1111 |
| `(3+sqrt2)/7` | 4800 | 0.4996/0.5000 | 0.2496/0.2500 | 0.1250/0.1250 | 0.3333/0.3333 | 0.1110/0.1111 |

Unconditional `K`-block-chain densities (divide by `L^K`) match similarly, e.g. `s=3/7,L=2,K=2`: `0.07125/0.07143 = ceil(7/4)/(7*4)=2/28`; `s=sqrt2,L=2,K=2`: `0.06271/0.06250`; `s=1/2,L=3,K=3`: `0.01833/0.01852 = 1/54`. Prefix-chain distributions `P(K_max>=K)` for irrationals match geometric `L^{-K}`: e.g. `sqrt2,L=2`: `0.5003,0.2500,0.1250,0.0620` vs `0.5,0.25,0.125,0.0625`; `phi,L=3`: `0.3337,0.1113,0.0370,0.0123` vs `1/3,1/9,1/27,1/81`. Full tables are in `checks.log` Section 2.

### 1.3 Exact prefix length and golden-ratio convergents (`PROVED`)

For `theta>0`, `K_max:=max{K>=0: L^j theta<1 for all j<=K}` equals the largest `K` with `L^K theta<1`, i.e.

\[
K_{\max}=\lceil \log_L(1/\theta)\rceil-1 \quad\text{(equivalently, }L^{K_{\max}}\theta<1\le L^{K_{\max}+1}\theta\text{)}.
\tag{1.1}
\]

Verified exactly on `1467` reduced rationals `theta in (0,1)` with `L=2,3,5`, `q<=40`, by the integer inequality `L^K theta<1<=L^{K+1} theta` (no floating point).

For `phi=(1+sqrt5)/2`, odd `j`, `N_0=F_j`, one has `{F_j phi}=phi^{-j}` exactly and `floor(F_j phi)=F_{j+1}`. Table (`D_{K_max+1}` always equals `1`; ratio limit `theta/(N_0 phi)` in parentheses):

| `j` | `N_0=F_j` | `theta=phi^{-j}` | `K_max` | `2^{K_max} theta` | `D_{K_max+1}` | `D_25/T_{2^25 N_0}` (limit) |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 5 | 9.02e-2 | 3 | 0.721360 | 1 | 0.01114562 (0.01114562) |
| 7 | 13 | 3.44e-2 | 4 | 0.551070 | 1 | 0.00163740 (0.00163740) |
| 9 | 34 | 1.32e-2 | 6 | 0.841960 | 1 | 0.00023914 (0.00023914) |
| 11 | 89 | 5.02e-3 | 7 | 0.643200 | 1 | 0.00003489 (0.00003489) |
| 13 | 233 | 1.92e-3 | 9 | 0.982722 | 1 | 0.00000509 (0.00000509) |
| 15 | 610 | 7.33e-4 | 10 | 0.750733 | 1 | 0.00000074 (0.00000074) |
| 21 | 10946 | 4.09e-5 | 14 | 0.669390 | 1 | <1e-8 (<1e-8) |

`K_max` matches `ceil(j log_2 phi)-1` for all listed `j`. Even convergents can have a prefix of order `log N_0`, but by Theorem 2 the defect after that prefix grows exponentially; no infinite exact chain exists for irrational `s`.

---

## 2. Cumulative floor defect along an incompatible ray (`PROVED`)

**Theorem 2.** Let `N_0>=1`, `L>=2`, `theta={N_0 s} in [0,1)`, `D_K=T_{L^K N_0}-L^K T_{N_0}`.

1. `D_K=floor(L^K theta)` for every `K>=0`.
2. `D_{K+1} >= L D_K`; if `theta>0`, then `D_K -> infinity` and indeed `D_K >= L^{K-K_0-1}` for `K>K_0:=K_{\max}` (with `D_{K_0+1}=1`).
3. If `theta>0`,
   \[
   \frac{D_K}{T_{L^K N_0}}=\frac{\lfloor L^K\theta\rfloor}{\lfloor L^K N_0 s\rfloor}\xrightarrow[K\to\infty]{}\frac{\theta}{N_0 s}\in(0,1).
   \tag{2.1}
   \]
   Equivalently `L^K T_{N_0}/T_{L^K N_0} -> 1 - theta/(N_0 s)`.

*Proof.* `N_0 s=T_{N_0}+theta`, so `floor(L^K N_0 s)=L^K T_{N_0}+floor(L^K theta)`, giving (1). Write `L^K theta=D_K+u_K`, `u_K in [0,1)`; then `D_{K+1}=floor(L^{K+1}theta)=L D_K+floor(L u_K)>=L D_K`. If `theta>0`, `D_{K_0}=0`, `D_{K_0+1}=floor(L^{K_0+1}theta)=1` because `L^{K_0}theta<1<=L^{K_0+1}theta<L`; induction with `D_{K+1}>=L D_K` gives `D_K>=L^{K-K_0-1}` for `K>K_0`. For (3), `D_K=L^K theta-O(1)` and `T_{L^K N_0}=L^K N_0 s+O(1)`. ∎

**Consequence (sharp floor obstruction to exact all-`L` blocking).** Exact block-spin scaling `T_{N_K}=L^K T_{N_0}` holds for all `K` iff `theta=0`. For irrational `s`, **no** positive base `N_0` gives an all-`K` floor-compatible ray; for rational `s=p/q`, precisely the bases `N_0` divisible by `q` do. Along any other ray the mismatch is not `O(1)`: it is the fraction `theta/(N_0 s)` of the fine box side asymptotically, despite `|Ns-T_N|<1` for every single `N`. This is a floor-arithmetic obstruction to deducing full principal-floor `(CTL)_s` from exact coarse-action identities along incompatible geometric rays; it does not by itself disprove actual-Wilson `(CTL)_s`.

Exact tables (integer arithmetic; `D_K=floor(L^K theta)` checked against `T_{L^K N_0}-L^K T_{N_0}`):

- **Example A:** `s=7/10`, `L=3`, `N_0=2`, `theta=2/5`, limit `2/7=0.285714...` (first step already incompatible: `T_6=4 != 3 T_2=3`).
  `K=1..6`: `D_K=1,3,10,32,97,291`; `T_{N_K}=4,12,37,113,340,1020`; `D_K/T_{N_K}=0.25,0.25,0.270270,0.283186,0.285294,0.285294`; at `K=12`: `T=744017`, `D=212576`, ratio `0.28571390`.
- **Example B:** `s=1/2`, `L=2`, `N_0=1` (odd base; not floor-compatible), `theta=1/2`, limit `1`. `T_{2^K}=2^{K-1}` but `2^K T_1=0`, so the coarse side is identically `0`; `D_K=2^{K-1}`, `D_K/T_{N_K}=1` for all `K>=1`. Example: `K=10: N_K=1024, T=512, D=512`.
- **Example C:** `s=sqrt2`, `L=2`, `N_0=1`, `theta=sqrt2-1=0.41421356...`, limit `1-1/sqrt2=0.29289322`. `K=0..6`: `T_{N_K}=1,2,5,11,22,45,90`; `D_K=0,0,1,3,6,13,26`; ratios `0,0,0.2,0.272727,0.272727,0.288889,0.288889`; `K=12: N=4096,T=5792,D=1696`, ratio `0.29281768`.
- **Example D:** `s=1/100`, `L=2`, `N_0=1`, `theta=1/100`, rational but long exact prefix `K_max=6` (`T_{2^K}=0` for `K<=6`), then `D_7=1,T_{128}=1`; `D_9=5,T_{512}=5`; ratio already `1`, the limit `1`.
- **Golden `j=11`:** `N_0=89`, `theta=phi^{-11}=5.02e-3`, `K_max=7`, `D_8=1`, then `D_25/T_{2^25 89}=0.00003489 -> theta/(89 phi)=0.00003489`.

---

## 3. Rational/irrational floor-correction continuity

### 3.1 Monotone floor-time correction lemma (`PROVED`)

The principal floor box evaluates the time/scale parameter at `s_N=T_N/N=s-theta_N/N <= s` instead of `s`. The following exact lemma isolates when this moving evaluation preserves a limit.

**Lemma 3.** For each `N`, let `L_N:(0,infinity)->[0,infinity)` be finite and nonincreasing. Suppose `s>0` and `L_N(t)->L(t)` in `[0,infinity)` for every `t` in a left neighborhood `(s-eps,s]`, where `L` is finite and left-continuous at `s`. Let `s_N<=s`, `s_N->s`. Then `L_N(s_N)->L(s)`.

*Proof.* Fix `eta>0`. Choose `eps'<eps` with `|L(s-eps')-L(s)|<eta` (left continuity). For all large `N`, `s-eps' <= s_N <= s`. Monotonicity and convergence give
`L(s) = lim_N L_N(s) <= liminf_N L_N(s_N) <= limsup_N L_N(s_N) <= lim_N L_N(s-eps') = L(s-eps') <= L(s)+eta`.
Let `eta downarrow 0`. ∎

**Corollaries.**
1. If convergence holds for all fixed `t>0` to a finite `L(t)`, then `L` is a pointwise limit of completely monotone Laplace transforms finite on `(0,infinity)`, hence is completely monotone (Bernstein) and in particular continuous on `(0,infinity)`. Therefore **full all-`t` convergence automatically implies floor-time correction continuity** `L_N(s_N)->L(s)` for every `s>0`. No rate is implied.
2. If additionally `sup_N sup_{t in [s-1/N,s]} |partial_t L_N(t)| <= C`, then `|L_N(s_N)-L(s)| <= |L_N(s_N)-L_N(s)| + o(1) <= C/N + o(1)`. A uniform derivative/Lipschitz bound upgrades continuity to `O(1/N)`.
3. Convergence at the single time `t=s` only, or merely on `[s,infinity)`, is **not** sufficient; see Counterexample 3.1.

For actual 4D `SU(2)` Wilson, Corollary 1 applies conditionally once `(CTL)_s` (or convergence on a left neighborhood of `t=s`) is proved for a fixed box parameter; Corollary 2 needs a uniform derivative/Schatten bound not presently available. The lemma is solely about the time/scale floor shift `s -> s_N`; it does not identify different integer spatial boxes whose floor side differs by a cumulative defect (Theorem 2).

### 3.2 Sharp endpoint counterexample for single-time convergence (`COUNTEREXAMPLE`, abstract)

Take `s=1/2` and odd `N>=3` (so `T_N=(N-1)/2`, `s_N=(N-1)/(2N)=1/2-1/(2N)`). On odd `N` put one excited level

\[
E_N:=2N\log N\quad\text{with multiplicity }M_N:=N^{N-1},
\tag{3.1}
\]

together with a fixed base level at energy `1`, so

\[
L_N(t)=e^{-t}+M_N\,e^{-t E_N}=e^{-t}+N^{N-1-2Nt}.
\tag{3.2}
\]

**Exact properties.**
- At the floor-shifted point `t=s_N=(N-1)/(2N)`: `M_N e^{-s_N E_N}=N^{N-1} N^{-(N-1)}=1`, so `L_N(s_N)=e^{-s_N}+1 -> e^{-1/2}+1`.
- At `t=s=1/2`: `M_N e^{-E_N/2}=N^{N-1}/N^N=1/N -> 0`, so `L_N(1/2)->e^{-1/2}`.
- For every fixed `t>1/2`: exponent `N-1-2Nt < 0` and `N^{N(1-2t)-1}->0`, so `L_N(t)->e^{-t}`. At `t=1/2` convergence is to `e^{-1/2}`. For every fixed `t<1/2`: exponent `N(1-2t)-1->+infinity`, so `L_N(t)->infinity`.

Hence `L_N` converges at `s=1/2` and at every `t>=1/2`, with continuous limit `e^{-t}` on `[1/2,infinity)`, but at the floor-shifted point `s_N uparrow 1/2` the moving-point limit is `e^{-1/2}+1 != e^{-1/2}`. This shows the left-neighborhood hypothesis (or full `(CTL)`-type convergence all `t>0`) in Lemma 3 is sharp, and a single-time `(B_tun)`-style bound at `t=s` cannot control the floor correction. (Not actual 4D Wilson; ranks/multiplicities are finite for each `N`.) Integer arithmetic checks: `M_N=N^{N-1}`, `M_N e^{-s_N E_N}=1`, `M_N e^{-E_N/2}=1/N`, and exponent `N-1-6N/5<0` at `t=3/5`, for `N=3..13`.

### 3.3 Floor-compatible-ray-only obstruction (`COUNTEREXAMPLE`, abstract)

Fix rational `s=p/q` in lowest terms. Define `a_N:=1` if `q|N` and `N/q` is prime, else `0`; set `E_{N,1}:=1+a_N`, and for `j>=2` set `E_{N,j}:=\log N+(j-1)`. Then

\[
L_N(t)=e^{-t(1+a_N)}+N^{-t}\frac{e^{-t}}{1-e^{-t}},
\tag{3.3}
\]
which is a finite-multiplicity positive Laplace family for every `N`, and is independent of `s` (hence `C^infinity`, even constant, in the box parameter `s`).

- **Floor-compatible rays:** Theorem 1 says these are exactly `N_K=L^K N_0` with `q|N_0`, `L>=2`. Then `N_K/q=L^K(N_0/q)`. For `K>=2`, this is a product of two integers `>1`, hence composite, so `a_{N_K}=0`. (At `K=1`, a hit requires `N_0=q` and prime `L`, giving `N_1=qL`; finitely many such `K=1` terms do not affect `K->infinity`.) The cloud term is `O(N_K^{-t})->0`. Therefore `L_{N_K}(t)->e^{-t}` along **every** floor-compatible principal ray, for every `t>0`, with the same limit `e^{-t}`.
- **Full sequence:** take `N=q p'` with `p'` prime tending to infinity: then `a_N=1`, cloud `->0`, so `L_N(t)->e^{-2t}`. Take `N=q m^2` with `m>=2` composite (e.g. `m=2` power): `a_N=0`, cloud `->0`, so `L_N(t)->e^{-t}`. Hence `L_N(t)` fails to converge for every `t>0`, and `(CTL)_s` fails (while `(U)` holds: `L_N(t)<=e^{-t}+e^{-t}/(N^t(1-e^{-t}))`).

For the representative `s=1/2` (`q=2`), `L=2`: an exact scan of `7200` terms `N=L^K N_0` (`L=2,3,5`, even `N_0<=400`, `K<=12`) finds `0` hits of `N=2p` (`p` odd prime) at `K>=2` and only the allowed `K=1` hits `N=6,10`; numerical witnesses at `t=1/2,1` confirm `a_N=1` at `N=6,10,14,22,46` and `a_N=0` at `N=4,8,16,32`. For `q=1` (integer `s`), `a_N=1_{N prime}` is the prior-wave all-ray prime obstruction; every ray is eventually composite, ray limit `e^{-t}`, while primes give `e^{-2t}`.

**Interpretation.** Convergence along all floor-compatible principal rays - even to a common limit, with `(U)` and with a family `C^infinity` in `s` - does not imply full `(CTL)_s`: uniformity over the non-compatible/primitive boxes is indispensable.

---

## 4. Floor bias in exact solvable 2D benchmarks

### 4.1 2D `Z_2` (`PROVED` sign/asymptotic + `NUMERICAL` table)

Tuned `Z_2` at `sigma=1`: `X_N^floor(s)=log(1+exp(-2 T_N^2/N^2))`, `X_cont(s)=log(1+exp(-2s^2))` (from `E_1=2sigma s_N` and `X_N=log(1+e^{-2s_N^2})`). Since `s_N<=s` and `X_cont` is strictly decreasing for `s>0`, `X_N^floor(s)>=X_cont(s)` exactly; moreover
`N(X_N^floor-X_cont) -> theta_N K(s)` with `K(s)=4s e^{-2s^2}/(1+e^{-2s^2})`, and the exact mean-value bound `X_N^floor-X_cont <= 4s(s-s_N) <= 4s/N` holds. Table:

| `s` | `X_cont(s)` | err `N=16` | err `N=32` | err `N=64` | `N err/(theta_N K(s))` at `N=64` |
|---:|---:|---:|---:|---:|---:|
| `1/2` | 0.4740769842 | 0 | 0 | 0 | (theta=0 for even N) |
| `7/10` | 0.3186799592 | 9.586e-3 | 9.586e-3 | 9.586e-3 | 1.003635 |
| `3/7` | 0.5262476846 | 3.613e-2 | 1.542e-2 | 4.676e-3 | 0.995528 |
| `sqrt2` | 0.0181499279 | 4.388e-3 | 8.261e-4 | 8.261e-4 | 1.019500 |
| `phi` | 0.0053070314 | 2.240e-3 | 8.931e-4 | 3.042e-4 | 1.025566 |
| `5/3` | 0.0038584667 | 1.215e-3 | 2.760e-4 | 2.760e-4 | 1.032048 |

For rational `s`, `theta_N` is periodic and errors can repeat across `N` (e.g. `7/10` at `N=16,32,64` has `theta_N=0.2,0.4,0.8`, so `theta_N/N` is constant); for irrational `s`, `N err` tracks `theta_N K(s)` along subsequences. All sign and bound assertions pass at `N=1..64`.

### 4.2 2D `Z_q` (`PROVED` leading form + `NUMERICAL` residual)

At the tuned principal floor box `e^{-a_q beta_N}=1/N^2`, `a_q=1-cos(2pi/q)`, the finite-box transfer eigenvalues give
`E_m^floor=-2N^2 s_N log(lambda_m/lambda_0)`, `lambda_m=sum_g e^{beta_N cos(2pi g/q)} cos(2pi m g/q)`.
For `q>=3`, `E_m^floor=4 s_N(1-cos(2pi m/q))+O(N^{-2delta_q})`; for `q=2`, `E_1^floor=-2N^2 s_N log((1-z)/(1+z))=4s_N(1+z^2/3+...)->4s_N`, `z=1/N^2`. The nominal-`s` limit is `4s(1-cos(2pi m/q))` (`q>=3`) or `4s` (`q=2`); the floor bias is `4(s-s_N)(1-cos)=4 theta_N(1-cos)/N` (or `4theta_N/N` for `q=2`). Max residual `|E_m^floor - reference(s_N)|`:

| `q` | `s=7/10`: `N=16/32/64/128` | `s=sqrt2`: `N=16/32/64/128` |
|---:|---|---|
| 2 | 1.40e-5 / 8.74e-7 / 5.46e-8 / 3.45e-9 | 2.80e-5 / 1.79e-6 / 1.12e-7 / 7.03e-9 |
| 3 | 7.99e-3 / 2.01e-3 / 5.03e-4 / 1.27e-4 | 1.60e-2 / 4.11e-3 / 1.03e-3 / 2.59e-4 |
| 4 | 2.80e-5 / 1.75e-6 / 1.09e-7 / 6.91e-9 | 5.59e-5 / 3.58e-6 / 2.24e-7 / 1.40e-8 |
| 5 | 9.03e-3 / 2.36e-3 / 6.00e-4 / 1.53e-4 | 1.81e-2 / 4.82e-3 / 1.23e-3 / 3.11e-4 |
| 6 | 7.95e-3 / 2.01e-3 / 5.03e-4 / 1.27e-4 | 1.59e-2 / 4.11e-3 / 1.03e-3 / 2.59e-4 |

The `q=2` closed form shows the nominal-`s` bias directly at `N=128`: `s=7/10`: `E_1^floor=2.78125`, `4s=2.8`, `4s_N=2.78125`, `4s-E=1.875e-2`, `N(4s-E)=2.4=4theta_N`; `s=sqrt2`: `4s-E=6.042e-4`, `N(4s-E)=0.077343=4theta_N`; `s=phi`: `4s-E=3.386e-3`, `N(4s-E)=0.433401=4theta_N`; for `s=1/2` all even `N` have `theta_N=0` and bias `<3e-9` (the `O(N^{-4})` Bessel/log residual). These confirm the floor bias is governed by `theta_N/N`, not by failure of the solvable limit.

### 4.3 2D `SU(2)` (`NUMERICAL` Bessel check of an exact identity)

At the tuned principal box `N^2[-log(I_2(beta_N)/I_1(beta_N))]=1`, the `j=1/2` eigenvalue is `r=(I_2/I_1)^{2T_N}`, so `E_{1/2}=-2N T_N log(I_2/I_1)=2T_N/N` exactly. Numerical log-Bessel series with 90-step bisection confirm at `N=4,8,16,32`:

| `s` | `E_{1/2}` at `N=4,8,16,32` | nominal `2s` |
|---:|---|---:|
| `1/2` | 1, 1, 1, 1 | 1 |
| `7/10` | 1, 1.25, 1.375, 1.375 | 1.4 |
| `sqrt2` | 2.5, 2.75, 2.75, 2.8125 | 2.828427 |
| `phi` | 3, 3, 3.125, 3.1875 | 3.236068 |

The displayed values equal `2T_N/N` to `<1e-8` and satisfy `E_{1/2} <= 2s`, with deficit `2theta_N/N` (floor bias). For the 2D `U(1)` critical benchmark `beta_N=N^2/gamma`, the inherited exact result gives eigenvalues `-> s gamma k^2` with floor correction `-> s_N gamma k^2`, so the same `O(theta_N/N)` floor time-shift applies to the theta-kernel limit (`PROVED` in the cited prior work; not recomputed here).

**Scope guardrail.** All benchmark limits above are exact 2D/reduced-model statements, not actual 4D `SU(2)` Wilson results. They certify that in solvable models the floor correction is exactly the `s -> s_N` time shift of Lemma 3 with `O(1/N)` bias; they do not provide the missing 4D Wilson uniform bound or the missing actual-Wilson `(CTL)_s`.

---

## 5. Ledger movement, consumers, and remaining OPEN items

| Item | Before | After | Evidence | Scope |
|---|---|---|---|---|
| Floor-compatibility criteria / census | `OPEN` (single-step witness) | `PROVED`: Theorem 1, `K`-step/all-`K` criteria; exact rational/irrational density and finite tables | `checks.py` §§1-2; `checks.log` | principal floor arithmetic (all models), exact |
| Rational/irrational prefix length and convergent prefixes | `OPEN` | `PROVED`: eq. (1.1), exact rational grid, Fibonacci table; `K_max ~ log_L N_0` but no infinite chain for irrational | §1.3; `checks.py` §3 | principal floor arithmetic, exact |
| Cumulative floor defect along incompatible rays | `OPEN` | `PROVED`: `D_K=floor(L^K theta)`, `D_{K+1}>=L D_K`, `D_K/T_{L^K N_0}->theta/(N_0 s)`; sharp obstruction to exact all-`L` blocking off `N_0 s in Z` | Theorem 2; Examples A-D | principal floor arithmetic / exact block-spin hypothesis |
| Floor-correction continuity (time shift `s->s_N`) | informal "shifted-time continuity" | `PROVED` Lemma 3 under left-neighborhood convergence; automatic under full all-`t` convergence; `O(1/N)` under uniform derivative bound; sharp endpoint counterexample without left neighborhood | §3.1-3.2; `checks.py` §5a | abstract positive spectra / analysis; benchmarks |
| Ray-only convergence over floor-compatible bases | not isolated | `COUNTEREXAMPLE` family independent of `s` (`C^infinity`) converging on every floor-compatible ray but failing full `(CTL)_s` | §3.3; `checks.py` §5b-5c | abstract positive spectra, not 4D Wilson |
| Benchmark floor bias | - | `PROVED` sign/asymptotic + `NUMERICAL` tables (`Z_2`, `Z_q`, `SU(2)`; `U(1)` cited) | §4; `checks.py` §4 | exact solvable 2D/reduced models only |
| Actual 4D `SU(2)` Wilson principal-box `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` | `OPEN` | **`OPEN`** (unchanged): no actual-Wilson theorem/proof; no Wilson-specific uniform floor-smoothing bound | throughout | actual 4D Wilson |

**Consumers.** (i) Exact-block-spin and `(RG-LIM)` work: along principal floor boxes, exact all-`L` coarse-action comparisons are available only on bases with `N_0 s in Z`; every other ray carries an asymptotically constant fractional defect `theta/(N_0 s)` (Theorem 2), not a vanishing floor error. (ii) `(CTL)`/tightness work: Lemma 3 shows floor-time correction is free once convergence on a left neighborhood (or all `t>0`) is known; Counterexample 3.1 shows single-time bounds do not transfer to `s_N` without a left-neighborhood/uniform control. (iii) Any proposed "ray convergence plus uniform finite-`N` continuity in `s` implies full `(CTL)_s`" argument must handle Counterexample 3.2: the missing hypothesis is uniformity over non-compatible/primitive cutoffs, not smoothness in `s`.

**Remaining OPEN and next decisive targets.**
1. Actual 4D `SU(2)` Wilson principal-floor `(CTL)_s` and the uniform tightness/derivative or Schatten bounds needed for Lemma 3 Corollary 2 at a fixed box.
2. A Wilson-specific approximate-blocking/translation comparison that controls the cumulative defect fraction `theta/(N_0 s)` (Theorem 2) for non-compatible boxes, or a proof that exact floor-compatible rays already determine the limit for rational `s` with `q|N_0` plus an independent smoothing for the rest.
3. Whether a natural floor-compatible cofinal sequence other than `N_K=L^K N_0` (e.g. allowing non-multiple cutoffs with mismatched lattice spacing) can be defined without changing the coarse lattice spacing; not supplied here, and exact spacing matching requires `N_K=L N_{K-1}`.

---

## 6. Reproducibility

All assertions are in `checks.py` (pure Python 3 stdlib: `math`, `fractions`; deterministic; reads no files). Run from the report directory:

```
python3 checks.py > checks.log
```

Final line of `checks.log`: `SUMMARY: PASS=39334 FAIL=0`. Sections: `0` inherited constants; `1` exact single-/`K`-step/ray criteria; `2` rational/quadratic-irrational census and prefix chains; `3` cumulative defect tables, rational prefix-length grid and Fibonacci convergents; `4` floor-bias tables (`Z_2`, `Z_q`, `SU(2)`); `5` sharp counterexamples (endpoint single-time, floor-compatible-ray-only, integer prime all-ray). Quadratic irrationals are handled by exact integer `math.isqrt` floors; finite counts are exact integers; transcendental/Bessel tables are labelled `NUMERICAL`. No external data or unlicensed material is used; the floor-compatibility criterion and all-ray prime obstruction are credited to earlier wave records, and the standard Weyl equidistribution theorem is used for irrational densities.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
