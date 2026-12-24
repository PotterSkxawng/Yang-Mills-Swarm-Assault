# Pinned tuned-box Wilson trace bound: floor-free strict-margin equivalence, exact failing lemma, and fixed-cutoff norm-tail ceiling

## Integrator card

| Field | Entry |
|---|---|
| **Claims / labels** | Theorem 1 (`PROVED`, using the quoted contraction inequality): the pinned tuned-box bound `X_N(s) <= 1/8192` at one box is equivalent, after the fixed rescaling `s -> 17s`, to a uniform strict relative margin `theta_N <= (1-rho0) delta` and to the strict multiplicity-gap inequality `q_T - log M_eff >= a_* + L0` with explicit `rho0 > 0.4328`, `L0 > 0.5671`. Theorem 2 (`PROVED`, exact algebra): master tuned-box identity and the single failing lemma; neither the edge-gap part nor the multiplicity part alone implies the target. Theorem 3 (`PROVED`, standard Bessel asymptotics): for every fixed character cutoff `K`, the sharp norm/positivity tail radius on the `(1,1,1)` spatial slice tends to `1` as `beta -> infinity` and its absolute tail ceiling diverges as `(2/pi)^{3/2} e^{6 beta} beta^{-9/2}`; this is a certificate-class ceiling, not an actual-Wilson lower bound. Actual 4D SU(2) Wilson `X_N(s) <= 1/8192` and the failing lemma: `OPEN`. |
| **Scope** | Actual 4D SU(2) Wilson pinned principal boxes for Theorem 1 and the equivalence in Theorem 2; Theorem 2 counterexamples are abstract positive-transfer spectra; Theorem 3 concerns the sharp two-block norm/positivity certificate class on the finite `(1,1,1)` spatial slice. No actual-Wilson numerical bound and no actual-Wilson counterexample is claimed. |
| **Exact constants** | `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.22077763383771...e-4`; `a_* = log(1/delta) = 9.010852311502157...`; `u0 = 32/63`; `(32/63)^8/64 = 2^34/63^8 = 6.92301793876e-5 < c`; `rho0 = 1 - (e^{2^34/63^8} - 1)/delta = 0.432881354... > 0.4328`; `L0 = -log(1-rho0) = 0.567186745... > 0.5671`; minimal integer exponent `R_min = 8` (`R = 7` fails). |
| **Files** | `REPORT.md`; `checks.py` (pure Python 3 standard library, exact `Fraction` interval arithmetic); `checks.log` (all checks PASS). |
| **Public one-line summary** | Exact floor-free reduction of the pinned tuned-box Wilson bound to a uniform strict multiplicity-gap margin, plus the precise failing lemma and a fixed-cutoff norm-tail ceiling. |
| **Opening exploited** | Sharp two-block compression/tail theorem for Wilson character truncation; exact tuned-box multiplicity-gap identity; quoted fixed-box contraction inequality. |
| **Ledger item moved** | Actual 4D SU(2) Wilson `X_N(s) <= 1/8192` at one pinned tuned box, or an exact unavoidable ceiling `> c`: reduced to a single exact uniform scalar inequality (failing lemma FL) with explicit margin `L0 > 0.5671`; actual-Wilson status remains `OPEN`, and the fixed-cutoff sharp norm-only tail ceiling is proved to diverge at every fixed cutoff. |

---

## 1. Setup, quantifiers, and exact definitions

Fix a physical time `s > 0` and let `T_N = floor(N s)` be the pinned time extent; the spatial lattice torus has side `2 T_N` (aspect `2:2:2:1`). Let `beta_N -> infinity` be any asymptotic-freedom tuning; no rate beyond `beta_N -> infinity` is used in Theorems 1-2. Let `R_{N,s}` be the normalized positive self-adjoint Wilson transfer operator on gauge-invariant wavefunctions, with eigenvalues

\[
1 = r_0(N,s) \ge r_1(N,s) \ge r_2(N,s) \ge \cdots \ge 0 .
\]

Define the exact finite-box objects (all well-defined without any continuum-limit hypothesis):

\[
X_N(s) := \log \operatorname{Tr} R_{N,s}^{T_N}
=\log\!\Big(1+\sum_{j\ge1} r_j(N,s)^{T_N}\Big)
=\log(1+\theta_N(s)),
\qquad
\theta_N(s):=\sum_{j\ge1} r_j(N,s)^{T_N},
\]

\[
q_{T,N}(s):=-T_N \log r_1(N,s)=s_N E_1^{(N,s)},\qquad s_N:=\frac{T_N}{N},
\]
\[
M_{\mathrm{eff},N}(s):=\sum_{j\ge1}\Big(\frac{r_j(N,s)}{r_1(N,s)}\Big)^{T_N}\ge1,
\qquad
d_{B,N}(s):=q_{T,N}(s)-\log M_{\mathrm{eff},N}(s).
\]

The pinned tuned-box bound is

\[
\tag{T}
\exists s>0\ \exists N_0\ \forall N\ge N_0:\qquad
X_N(s)\le c:=\frac1{8192}.
\]

All chains below use only `T_N >= 3` (which holds for all large `N` once `N s >= 3`).

---

## 2. Theorem 1: floor-free strict-margin equivalence

**Quoted input (fixed-box contraction inequality).** We use the inherited exact contraction inequality (`QUOTE`, prior fixed-box core, Theorem 13(a)): if a box `(2T_0)^3 x T_0` satisfies `X(T_0) <= c` at an integer `T_0 >= 3`, then for every integer `T_1 >= T_0`,

\[
X(T_1) < \frac{u_0^{T_1/(2T_0)}}{64},\qquad u_0:=\frac{32}{63}.
\tag{2.1}
\]

**Theorem 1 (`PROVED`, modulo (2.1)).** Let `q := (32/63)^8/64 = 2^34/63^8`, `rho0 := 1-(e^q-1)/delta`, `L0 := -log(1-rho0)`. Then

\[
q = 6.923017938763898\ldots\times10^{-5} < c=1/8192,
\]
\[
\rho_0 = 0.432881354205626\ldots > 0.4328,
\qquad
L_0 = 0.567186745302569\ldots > 0.5671,
\tag{2.2}
\]

and the following four existential statements are equivalent:

1. `(T)`: `exists s>0, N0: forall N>=N0, X_N(s) <= c`.
2. `exists s>0, N0: forall N>=N0, X_N(s) <= q`.
3. `exists s>0, N0: forall N>=N0, theta_N(s) <= (1-rho0) delta`.
4. `exists s>0, N0: forall N>=N0, d_{B,N}(s) >= a_* + L0`.

*Proof.* Exact integer arithmetic gives `64 * 63^8 > 8192 * 2^34` (equivalently `2^34 * 8192 < 63^8`, checked in `checks.py`), so `q<c`. The exact rational interval evaluation of `e^q-1` and `delta` gives (2.2); `rho0>0` and `L0>0` are certified by rational Taylor bounds.

`(1) => (2)`: Assume `X_N(s) <= c` for all `N >= N0` with `T_N >= 3`. Put `T_0 := T_N = floor(Ns)` and `T_1 := floor(N(17s)) = floor(17Ns)`. For `N s >= 1`,

\[
\frac{T_1}{2T_0} \ge \frac{17Ns-1}{2Ns} = 8.5 - \frac{1}{2Ns} \ge 8.
\tag{2.3}
\]

Since `u0 < 1`, (2.1) yields `X(T_1) < u0^8/64 = q`; this is `X_N(17s) <= q` for all sufficiently large `N`. Thus `(2)` holds with `s` replaced by `17s`.

`(2) <=> (3)`: `X = log(1+theta)` is strictly increasing, and `e^q - 1 = (1-rho0) delta`, so `X_N(s) <= q <=> theta_N(s) <= (1-rho0) delta`.

`(3) <=> (4)`: By definition `theta_N = r_1^{T_N} M_eff = e^{-q_{T,N}} M_eff`, hence

\[
d_{B,N} = q_{T,N} - \log M_{\mathrm{eff},N} = -\log \theta_N(s).
\tag{2.4}
\]

Therefore `theta_N <= (1-rho0) delta = delta e^{-L0}` iff `-log theta_N >= log(1/delta)+L0 = a_*+L0`.

`(2) => (1)`: `q < c` gives `X_N(s) <= q < c`. `(1) => (4)`: apply `(1)=>(2)=>(3)` at `17s` and then the equivalence. `(4) => (1)` directly: `d_B >= a_*+L0` gives `theta <= delta e^{-L0} < delta`, so `X <= c`. `square`

**Consequence (uniform strict margin).** The exact target `X_N(s) <= c` at one pinned box upgrades, without extra hypotheses, to a uniform margin of `43.288%` of `delta` at the rescaled box `17s`, equivalently a uniform additive margin `L0 > 0.5671` in the multiplicity gap `q_T - log M_eff - a_*`. No qualitative “strictly below `c`” hypothesis is needed.

---

## 3. Theorem 2: master identity, single failing lemma, and non-implications

**Theorem 2 (`PROVED`, exact algebra).** For every finite `N,s`,

\[
\tag{3.1}
\theta_N(s) = r_1(N,s)^{T_N} M_{\mathrm{eff},N}(s),
\qquad
X_N(s)\le c
\iff \theta_N(s)\le\delta
\iff q_{T,N}(s)-\log M_{\mathrm{eff},N}(s)\ge a_*.
\]

*Proof.* Factor `r_1^{T_N}` from the sum defining `theta_N`; use `log(1+theta)<=c <=> theta<=e^c-1=delta` and `-log theta = -log(r_1^{T_N}) - log M_eff = q_T - log M_eff`. `square`

### 3.1 Precise failing lemma

By Theorem 1 and Theorem 2, `(T)` is equivalent to the single scalar statement

\[
\tag{FL}
\exists s>0\ \exists N_0\ \forall N\ge N_0:\qquad
q_{T,N}(s)-\log M_{\mathrm{eff},N}(s)\ \ge\ a_* + L_0,
\quad L_0>0.5671.
\]

Every other step in the chain - the finite-box trace identity, the sign/monotonicity of `log`, the equivalence with `theta<=delta`, the floor-free factor-17 upgrade, and the exact constants - is proved above or is a quoted finite-volume identity. Thus `(FL)` is the precise minimal missing lemma: proving a uniform lower bound on the single scalar `d_{B,N}(s)` at one pinned box (or an equivalent uniform upper bound on `theta_N(s)`) closes the pinned tuned-box bound; a counterexample to `(FL)` at every `s` would refute `(B_tun)`.

### 3.2 Neither half of FL suffices

`(FL)` is a joint gap-and-multiplicity inequality. The edge-gap half alone cannot replace it: take an abstract positive transfer spectrum with `d=2` excited states equal to `r = exp(-g/T)` at one-step scaling, with `g = a_* + 0.6`. Then `M_eff = 2` and

\[
q_T-\log M_{\mathrm{eff}} = a_*+0.6-\log 2 < a_* ,
\]
while `q_T = a_*+0.6 >= a_*+L0` (since `L0 < 0.5672 < 0.6`). Moreover `theta = 2 e^{-g} = 2 delta e^{-0.6} > delta` because `2 > e^{0.6}` (exact check: `e^{0.6} < 2`), so `X > c`. Thus `q_T >= a_*+L0` alone does not imply `(T)`. This is an abstract positive-spectrum obstruction, not an actual-Wilson counterexample.

Conversely, fixing the multiplicity without a gap bound cannot imply the target: `M_eff >= 1` always and a gap can be arbitrarily small. The exact finite-rank sharp law `X <= log(1+(d-1)e^{-q_T})` (with equality for the equal-eigenvalue spectrum) makes this quantitative: at fixed rank `d`, the optimal uniform threshold is `q_T >= a_* + log(d-1)`, which diverges with `d`. Hence a uniform multiplicity/thermal-trace bound is genuinely required alongside the edge gap.

### 3.3 Finite-spectrum ambiguity witness

The failure is not repaired by knowing any fixed finite number of leading eigenvalues plus the edge. For `T = 14`, `r = 1/2`, the operator with vacuum `1` and one excited eigenvalue `r^14` has `theta = 2^-14 < delta` and `X < c`; appending two further copies of the same `r` (same first eigenvalue, same edge `q_T = 14 log 2`) gives `theta = 3*2^-14 > delta` and `X > c`. Both comparisons are exact rational inequalities verified in `checks.py`. Thus a tail/multiplicity majorant is essential; the precise missing majorant is the uniform bound in `(FL)`.

---

## 4. Theorem 3: fixed-cutoff norm/positivity tail ceiling along the tuned sequence

Work on the finite `(1,1,1)` spatial slice with the inherited normalized transfer operator `T = D^{1/2} K D^{1/2}`, `D = diag(prod_i c_{n_i})`, `c_n = 2 I_{n+1}(beta)/beta`, `0 <= K <= e^{3 beta} I`. Let `P_K` be the coordinate character cutoff `max(n_i) <= K`, and define

\[
r_K(\beta):=\frac{c_{K+1}}{c_0}=\frac{I_{K+2}(\beta)}{I_1(\beta)}\in(0,1),
\qquad
\rho_K^\sharp(\beta):=\frac{\sqrt{r_K(\beta)}}{2-\sqrt{r_K(\beta)}},
\qquad
\delta_K^\sharp(\beta):=e^{3\beta} c_0(\beta)^3 \rho_K^\sharp(\beta).
\]

These are the exact sharp relative and absolute operator-norm tails in the norm/positivity class `0<=K<=e^{3 beta}I` (sharp two-block compression theorem; the extremal rank-one `2x2` block is admissible). `rho_K^\sharp` is the radius relative to the trivial norm bound `e^{3 beta} c_0^3`.

**Theorem 3 (`PROVED`, standard Bessel/Laplace expansion).** For every fixed integer `K >= 1`, as `beta -> infinity`,

\[
\tag{4.1}
1-\rho_K^\sharp(\beta)
=\frac{(K+1)(K+3)}{2\beta}+O_K\!\Big(\frac1{\beta^2}\Big),
\qquad
\delta_K^\sharp(\beta)
=\Big(\frac{2}{\pi}\Big)^{3/2}\frac{e^{6\beta}}{\beta^{9/2}}
\Big(1+O_K\!\Big(\frac1\beta\Big)\Big).
\]

Consequently:

1. `lim_{beta->infinity} rho_K^sharp(beta) = 1` and `lim_{beta->infinity} delta_K^sharp(beta) = +infinity`; for every `eta in (0,1)` and every fixed `K`, `rho_K^sharp(beta) >= 1-eta` for all sufficiently large `beta`, and `delta_K^sharp(beta) > c` for all sufficiently large `beta`.
2. Along any asymptotic-freedom tuning `beta_N -> infinity`, every fixed character cutoff `K` has `rho_K^sharp(beta_N) -> 1` and `delta_K^sharp(beta_N) -> infinity`. Hence the sharp norm/positivity tail certificate becomes asymptotically vacuous: its guaranteed tail is asymptotically the full norm bound, and the absolute ceiling is far above `c`.
3. If a cutoff sequence grows only so that `K_N^2/beta_N -> 0` (e.g. `K_N = o(sqrt(beta_N))`), then `rho_{K_N}^sharp(beta_N) -> 1`. If `K_N = o(beta_N)` (e.g. `K_N = o(log N)` along `beta_N ~ c1 log N`), then `log delta_{K_N}^sharp(beta_N) = 6 beta_N - (9/2) log beta_N + O(K_N^2/beta_N) -> +infinity`, so the absolute norm-only ceiling still diverges.
4. The integer exponent `R_min = 8` used in Theorem 1 is minimal: `(32/63)^8/64 < c <= (32/63)^7/64` (both sides checked in exact integer arithmetic).

*Proof.* For fixed `n`, the standard Laplace expansion of `I_n(beta) = (1/pi) int_0^pi e^{beta cos theta} cos(n theta) d theta` gives
`I_n(beta) = e^beta / sqrt(2 pi beta) [1 - (4n^2-1)/(8 beta) + O_n(beta^-2)]`.
Taking `n=1` and `n=K+2` and expanding the quotient,

\[
r_K(\beta)
=1-\frac{(K+2)^2-1}{2\beta}+O_K(\beta^{-2})
=1-\frac{(K+1)(K+3)}{2\beta}+O_K(\beta^{-2}).
\]

Since `s -> s/(2-s)` has derivative `2/(2-s)^2 = 2+O(1-s)` at `s=1`, and `sqrt{r_K}=1-((K+1)(K+3))/(4 beta)+O_K(beta^-2)`, one gets `rho_K^sharp = 1-((K+1)(K+3))/(2 beta)+O_K(beta^-2)`. Also `c_0 = 2 I_1(beta)/beta = e^beta sqrt(2/(pi beta^3))(1+O(1/beta))`, so
`e^{3 beta} c_0^3 = (2/pi)^{3/2} e^{6 beta} beta^{-9/2}(1+O(1/beta))`; multiplying by `rho_K^sharp=1+O_K(1/beta)` gives the second expansion. The listed consequences follow immediately; `(4)` is exact arithmetic. `square`

**Scope warning.** Theorem 3 is a ceiling for the sharp norm/positivity truncation certificate class, not a lower bound on the actual Wilson `X_N(s)` at the principal box. It proves quantitatively that no fixed character cutoff, and no cutoff growing slower than the rates in Theorem 3(3), can certify the tuned-box bound within that architecture; it does not prove or refute `(T)` itself.

---

## 5. Audit of inherited claims and exact constants

All checks are reproduced by `python3 checks.py` (exact `Fraction` arithmetic; no floating point enters any assertion).

| Inherited ingredient | Audit result | Exact verification / locator |
|---|---|---|
| `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)` | No erratum; brackets match prior reports | `checks.py` §1: `delta in (1.22077763383770e-4, 1.22077763383772e-4)`, `a_* in (9.01085231150215, 9.01085231150216)` |
| Pinned replacement and rescaling | Old factor `15` has `u0^{15/2}/64 = 9.7138e-5 < c` asymptotically; factor `17` is floor-uniform for all `N s >= 1` and gives the stronger ceiling `2^34/63^8` | exact integer checks `2^34*8192 < 63^8`, `128*32^7 > 63^7`; algebra `(17x-1)/(2x) >= 8` for `x>=1` |
| Master tuned-box identity `theta = r_1^T M_eff` | No erratum; exact algebra | checked on rational spectra of lengths 3, 4, 3 at `T=5,9,14` in `checks.py` §3 |
| Fixed/slow-box obstruction constants `16 T^4 eps <= 3/32` | Re-derived with `1024/31` instead of `34`; constants `6/31`, `186/2821`, `log(60/31)` check exactly at the boundary | `checks.py` §4: `delta_T <= 1024/31 T^2 eps`, `T delta_T <= 6/(31T)`, `q_T <= 186/2821`, `log(60/31) > 1/8192`; scope is fixed/slow boxes, not the principal box |
| Sharp two-block compression/tail formula | Proof line-checked: reduction to self-adjoint quadratic form, `|c'|^2 <= d(1-d)`, `eta = zeta sqrt(d)`, AM-GM `(1-zeta^2)(1-d) <= (1-eta)^2`, quadratic maximum at `eta = a/(2a-b)`; exact extremal `2x2` block attains equality | no erratum; `4-r_N` identity gives the exact ratio between the triangle-tail and sharp-tail bounds; `rho_K -> 1` as in Theorem 3 |
| `O(864)` norm-only ceiling label | Not present in the underlying sharp-tail theorem; replaced by exact `delta_K^sharp`, `rho_K^sharp` formulas above | do not use `O(864)` in downstream claims |
| Actual 4D SU(2) Wilson `X_N(s) <= 1/8192` | Remains `OPEN`; no actual-Wilson proof or counterexample here | reduced exactly to `(FL)`; Theorem 3 is certificate-class only |

---

## 6. Reproduction, files, and closing criterion

- `checks.py` is pure Python 3 standard library (`fractions`), deterministic, reads no external files, and exits 0 only if every check passes; it prints `PASS`/`FAIL` per assertion and `SUMMARY n PASS / 0 FAIL`.
- `checks.log` is the captured run.
- Files: `REPORT.md`, `checks.py`, `checks.log`.

**Status change recorded for the ledger item.** The pinned tuned-box item is moved from a qualitative target to the exact uniform scalar lemma `(FL)` with explicit constants `rho0 > 0.4328`, `L0 > 0.5671`; the fixed-cutoff sharp norm/positivity ceiling is proved to diverge as `beta -> infinity` (Theorem 3). The actual 4D SU(2) Wilson target `(T)` and `(FL)` remain `OPEN`; no toy/finite-slice/testbed statement is upgraded to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
