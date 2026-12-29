# Parity-gated floor-local oscillation at every irrational scale

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (exact integer arithmetic and Diophantine analysis): Define `g(N)=max(1, floor(log_2 log_2 N))`, enumerate reduced rationals in `[0,1)` by increasing denominator, and let `B_N` be the union of the `N`-grid cells containing the first `g(N)` rationals. Define the floor-local diagonal family `R_N^(s)=diag(1, exp(-E_N^(s)))` with `E_N^(s)=1` if `N` is even and `s mod 1` is not in `B_N`, and `E_N^(s)=1+log N` otherwise. Then:
     - for every rational `s>0` and every `t>0`, `L_N^(s)(t) -> 0` as `N -> infinity`;
     - for every irrational `s>0` and every `t>0`, `liminf_N L_N^(s)(t) = 0` and `limsup_N L_N^(s)(t) = exp(-t)`, so `lim_N L_N^(s)(t)` does not exist;
     - the family is floor-local, positive trace-class, has simple top eigenvalue `1` and one excited level `E_N^(s) >= 1`, and satisfies uniform tightness `0 < L_N^(s)(t) <= exp(-t)` for all `N,s,t>0`.
  2. `PROVED` (exact growth/plateau arithmetic): For `m>=2`, `g(N)=m` on the plateau `T_m <= N < T_{m+1}` with `T_m=2^(2^m)`; `Q(N)`, the largest denominator among the first `g(N)` rationals, is constant on each plateau and changes only at the even thresholds `T_m`; and `2^(2^Q)-2 > 2Q(2Q+1)` for all `Q>=4`.
  3. `COUNTEREXAMPLE` (abstract positive trace-class; not actual 4D SU(2) Wilson): the family above is a single floor-local uniformly tight positive trace-class family whose rational-scale limit is `0` at every rational scale and which fails to converge at every irrational scale, with the exact two-sided bounds `liminf=0`, `limsup=exp(-t)` for every `t>0`.
- **Scope.** Exact floor arithmetic for all models; abstract diagonal positive trace-class transfer spectra. This is not an actual 4D SU(2) Wilson transfer family. No actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, Wilson floor smoothing, `(B_tun)`, Smith `E`, or mass-gap claim is made; those remain `OPEN`.
- **Constants.** `T_5=2^32=4294967296`, `N_*=T_5-2=4294967294` (even); `T_7=2^128`; `T_11=2^2048`; `T_13=2^8192`; plateau inequality `2^(2^Q)-2 > 2Q(2Q+1)` for all `Q>=4` (at `Q=4`: `65534 > 72`); sample spike values `exp(-t)=0.606530660, 0.367879441, 0.135335283` at `t=0.5,1,2` (numerical labels for exponentials); exact inherited floor witnesses `L=6,s=1/2,N_0=1`: `T_1=0,T_6=3,T_36=18,T_216=108,T_1296=648,T_7776=3888`; `s=7/10,L=2,N_0=5`: `T_5=3,T_10=7,T_20=14`.
- **Files.** `CLAIM.md`; `REPORT.md`; `checks.py`; `checks.log` (pure Python 3 standard library, deterministic, reads no files; final line `SUMMARY: PASS=6464 FAIL=0`).
- **One-line public summary.** A parity-gated floor-local positive trace-class family whose rational scales all converge to `0` while every irrational scale has `liminf=0` and `limsup=exp(-t)`, so the limit fails at every irrational scale.
- **Opening exploited -> result -> ledger status change.** The prior conull floor-local protected-cell family (`g(N)=floor(sqrt N)`; rational limit `0`, almost-every irrational `limsup=exp(-t)`) left open whether a floor-local family can converge at every rational and differ at every irrational simultaneously. A concurrent adversarial report on this lane proved the one-sided universal `limsup=exp(-t)` statement at every irrational using the same untimed family and explicitly left open whether a floor-local family can converge at every rational while failing by **nonconvergence** (not merely a different limit) at every irrational, noting that its untimed family converges to `exp(-t)` at badly approximable irrationals. This report resolves that residual positively by a distinct construction: parity gating of the same protected-cell geometry with the exact slow growth law `g(N)=floor(log_2 log_2 N)` so that every plateau witness level is even, proving universal pointwise nonconvergence (`liminf=0`, `limsup=exp(-t)` at every irrational scale, including badly approximable irrationals). Ledger item `C02-L5` gains a proved two-sided universal floor-correction discontinuity counterexample; the actual-Wilson floor-smoothing input remains `OPEN`.

---

## 1. Setup and main theorem

For `s>0` and integer `N>=1`, put
\[
T_N(s):=\lfloor Ns\rfloor,\qquad \theta_N(s):=\{Ns\}=Ns-T_N(s),\qquad s_N:=\frac{T_N(s)}{N}.
\tag{1.1}
\]
A floor-local vertical family is one where the data at level `N` depend on `s` only through `T_N(s) mod N`, equivalently only through the grid cell `[m/N,(m+1)/N)` containing `s mod 1`.

### 1.1 Exact growth function and protected rational cells

Define
\[
g(N):=\max\bigl(1,\lfloor \log_2\log_2 N\rfloor\bigr),\qquad N\ge 1,
\tag{1.2}
\]
evaluated exactly by integer arithmetic: if `L=floor(log_2 N)=bit_length(N)-1`, then `g(N)=max(1, bit_length(L)-1)`.

Enumerate the reduced rationals in `[0,1)` by increasing denominator, and by increasing numerator within each denominator:
\[
r_1=\frac01,\ r_2=\frac12,\ r_3=\frac13,\ r_4=\frac23,\ r_5=\frac14,\ r_6=\frac34,\ r_7=\frac15,\ldots
\tag{1.3}
\]
Let `F_N:={r_1,...,r_{g(N)}}`, let
\[
B_N:=\bigcup_{r\in F_N} \Bigl[\frac{\lfloor Nr\rfloor}{N},\frac{\lfloor Nr\rfloor+1}{N}\Bigr)\subset[0,1),
\tag{1.4}
\]
and let `Q(N)` be the largest denominator among the rationals in `F_N`.

### 1.2 Parity-gated family

For `s>0` and `N>=1`, let `s mod 1` denote the fractional part of `s`. Define
\[
E_N^{(s)}:=
\begin{cases}
1, & N \text{ even and } s\bmod 1\notin B_N,\\
1+\log N, & \text{otherwise},
\end{cases}
\qquad
R_N^{(s)}:=\operatorname{diag}\bigl(1,e^{-E_N^{(s)}}\bigr),
\tag{1.5}
\]
with excited trace
\[
L_N^{(s)}(t):=\operatorname{Tr}\bigl(R_N^{(s)}\bigr)^t -1 = e^{-t E_N^{(s)}},
\qquad t>0.
\tag{1.6}
\]
Because `B_N` is a union of `N`-grid cells, `E_N^{(s)}` depends on `s` only through `T_N(s) mod N` and the parity of `N`; the family is floor-local. Also `E_N^{(s)}` is either `1` or `1+\log N`, so `E_N^{(s)}>=1` for every `N>=1`.

### 1.3 Main theorem

**Theorem 1.1 (parity-gated universal oscillation).** For the family (1.5)-(1.6):
1. For every `N,s`, `R_N^{(s)}` is a positive self-adjoint trace-class operator with simple top eigenvalue `1` and one excited level `E_N^{(s)}>=1`.
2. For all `N,s,t>0`, `0 < L_N^{(s)}(t) <= exp(-t)` (uniform tightness).
3. For every rational `s>0` and every `t>0`, `lim_{N->infinity} L_N^{(s)}(t)=0`.
4. For every irrational `s>0` and every `t>0`,
\[
\liminf_{N\to\infty} L_N^{(s)}(t)=0,
\qquad
\limsup_{N\to\infty} L_N^{(s)}(t)=e^{-t}.
\tag{1.7}
\]
In particular the limit does not exist at any irrational scale, and the convergence set of the family is exactly the rationals.

The proof rests on the exact plateau lemma and even-level Diophantine exclusion lemma below.

---

## 2. Exact plateau arithmetic

**Lemma 2.1 (plateaus of `g`, `F_N`, `Q`).**
1. For `m>=2`, `g(N)=m` iff `T_m <= N < T_{m+1}`, where `T_m:=2^{2^m}`; `g(N)=1` for `1<=N<T_2=16`. All `T_m` for `m>=2` are even, and `g(T_m-2)=g(T_m-1)=m-1` for `m>=2` (with `T_m-2>=T_{m-1}`).
2. The function `N -> Q(N)` is nondecreasing, takes every sufficiently large integer value, changes only at the thresholds `T_m` where `g` jumps, and increases by at most `1` at a jump.
3. Let `Q>=1` and let `m` be the first threshold index with `Q(m)>=Q+1`, where `Q(m)` is the largest denominator among `r_1,...,r_m`. Then `Q(m-1)=Q`, and `N_*:=T_m-2` is even and satisfies
\[
g(N_*)=m-1,\qquad Q(N_*)=Q,\qquad N_*\in[T_{m-1},T_m).
\tag{2.1}
\]
Moreover `m>=Q`; consequently for `Q>=4`,
\[
N_* \ge 2^{2^Q}-2 > 2Q(2Q+1).
\tag{2.2}
\]

*Proof.* (1) For `m>=2`, `floor(log_2 log_2 N)=m` iff `2^m <= log_2 N < 2^{m+1}` iff `2^{2^m} <= N < 2^{2^{m+1}}`. The same holds for `m=1` on `4<=N<16`, and the maximum with `1` extends it to `1<=N<16`. Since `T_m` is an even power of two and `T_m-2>=T_{m-1}` for `T_{m-1}>=4`, both `T_m-2` and `T_m-1` lie in `[T_{m-1},T_m)` and have `g=m-1`.

(2) The denominators in the enumeration (1.3) are nondecreasing, and consecutive reduced fractions differ in denominator by `0` or `1` (all fractions of denominator `q` are listed before denominator `q+1`). Thus `Q(N)` increases by `0` or `1` each time `g(N)` increases by `1`, and it is constant while `g` is constant. Since `g(N)->infinity`, `Q(N)` is unbounded and attains every positive integer.

(3) Let `m` be the first index with `Q(m)>=Q+1`. Since `Q` increments by at most `1`, `Q(m-1)=Q` and `Q(m)=Q+1`. By (1), `g(T_m-1)=m-1` and `g(T_m-2)=m-1`, so `Q(N_*)=Q(m-1)=Q`; `T_m` is even, so `N_*=T_m-2` is even.

For the bound `m>=Q`: all rationals with denominator strictly less than `Q` appear before any rational of denominator `Q`. If `Q(m-1)=Q`, then the first `m-1` rationals include every rational with denominator `<Q`. In particular they include `0/1` and the `Q-2` distinct reduced fractions `1/2,1/3,...,1/(Q-1)`. Hence `m-1>=Q-1`, so `m>=Q` (for `Q>=2`; `Q=1` is immediate). Since `m>=Q` and the thresholds increase, `N_*=T_m-2>=T_Q-2=2^{2^Q}-2`. The inequality `2^{2^Q}-2 > 2Q(2Q+1)` holds at `Q=4` (`65534>72`) and is preserved for larger `Q` because the left side grows doubly exponentially while the right side is quadratic. QED.

**Certified arithmetic.** `checks.py` verifies (i) the bit-length formula for `g(N)` against the definition for `N=1..200000`; (ii) `g(T_m)=m`, `g(T_m-1)=m-1`, and a plateau midpoint for `m=2..12`; (iii) the exact `Q(g)` table for `g<=23` (for example `Q(4)=3`, `Q(5)=4`, `Q(7)=5`, `Q(11)=6`, `Q(13)=7`, `Q(19)=8`, `Q(23)=9`) and increment-in-`{0,1}` for `g<=1200`; (iv) the first threshold above `Q*` for `Q*=1..8`; and (v) the inequality `2^{2^Q}-2>2Q(2Q+1)` directly for `Q=4..12` and via exact exponent-versus-bit-length comparison for `Q=4..256` (with the negative control `2^4=16<=72` at `Q=3`, showing `Q>=4` is sharp for this elementary bound).

---

## 3. Even-level Diophantine exclusion

**Lemma 3.1 (even plateau exclusion).** Let `s>0` be irrational and put `alpha=s mod 1 in (0,1)`. Let `p_k/q_k` be the convergents of `alpha`. For every sufficiently large `k`, put `Q:=floor(q_{k+1}/2)` and let `m` be the first threshold index with `Q(m)>=Q+1`, `N_*:=T_m-2`. Then `N_*` is even, `Q(N_*)=Q`, `N_*>2Q q_{k+1}`, and
\[
\alpha \notin B_{N_*}.
\tag{3.1}
\]
As `k->infinity`, the resulting even integers `N_*` tend to infinity.

*Proof.* Since `q_{k+1}->infinity`, for all sufficiently large `k` we have `Q=floor(q_{k+1}/2)>=4`. By Lemma 2.1(3), `N_*` is even, `g(N_*)=m-1`, `Q(N_*)=Q`, and `N_*>=2^{2^Q}-2>2Q(2Q+1)>=2Q q_{k+1}` since `q_{k+1}<=2Q+1`.

Suppose for contradiction that `alpha in B_{N_*}`. By (1.4), there is a rational `a/q in F_{N_*}` whose cell contains `alpha`. Then `q<=Q(N_*)=Q`, `1<=q<q_{k+1}`, and
\[
|\alpha-a/q| < 1/N_*.
\tag{3.2}
\]
By the best-approximation-of-the-second-kind theorem for continued fractions, for every integer pair `(p,q)` with `1<=q<q_{k+1}`,
\[
|q\alpha-p| \ge |q_k\alpha-p_k|.
\tag{3.3}
\]
The standard convergent error bound gives
\[
|\alpha-p_k/q_k| > \frac{1}{q_k(q_k+q_{k+1})} \ge \frac{1}{2q_k q_{k+1}},
\tag{3.4}
\]
so `|q_k alpha-p_k| = q_k |alpha-p_k/q_k| > 1/(2q_{k+1}) >= 1/(2Q q_{k+1})` (using `q<=Q`). Combining (3.3) with `|q alpha-a| = q|alpha-a/q|` yields
\[
|\alpha-a/q| = \frac{|q\alpha-a|}{q}
\ge \frac{|q_k\alpha-p_k|}{q}
> \frac{1}{2q q_{k+1}}
\ge \frac{1}{2Q q_{k+1}}
> \frac{1}{N_*},
\tag{3.5}
\]
contradicting (3.2). Hence `alpha notin B_{N_*}`. Finally `Q->infinity` implies `m->infinity` and `N_*=T_m-2->infinity`. QED.

**Certified arithmetic.** `checks.py` verifies (i) for every plateau level `m=2..13`, `N_*=2^{2^m}-2` is even, `g(N_*)=m-1`, `Q(N_*)=Q(m-1)`, and each of five non-quadratic-rational sample irrationals `sqrt(2)-1`, `sqrt(3)-1`, `(sqrt(5)-1)/2`, `sqrt(5)-2`, `sqrt(7)-2` lies outside `B_{N_*}` using exact integer `isqrt` floor arithmetic; (ii) for their convergent denominators with `floor(q_{k+1}/2)<=6`, the exact inequality `N_*>2Q q_{k+1}` and exclusion at the corresponding plateau level; (iii) the continued-fraction error bounds (3.4) and `|q_k alpha-p_k| >= 1/(2q_{k+1})` in 80-digit `Decimal`; and (iv) the exact finite witness table for `m=2,5,7,11,13` (`N_*` bit lengths `4, 32, 128, 2048, 8192`) printed in `checks.log`.

---

## 4. Proof of the main theorem

**Proof of Theorem 1.1.**
(1)-(2) `R_N^{(s)}` is diagonal with entries `1` and `exp(-E_N^{(s)})`; the top eigenvalue `1` has multiplicity one because `exp(-E)<1`, and `Tr R_N=1+exp(-E)<infinity`. Since `E>=1`, `0<L_N^{(s)}(t)=exp(-t E_N^{(s)})<=exp(-t)`. Floor-locality is immediate from the definition of `B_N` and the parity rule.

(3) Let `s>0` be rational. Write `alpha=s mod 1=p/q` in lowest terms (`q>=1`); then `alpha=r_j` is the `j`-th rational in (1.3). For all `N` with `g(N)>=j` (all `N>=N_j` for a finite `N_j`), `alpha in F_N`, so the cell containing `alpha` belongs to `B_N`. If `N` is even and `alpha in B_N`, then `alpha` is not in the spike case; if `N` is odd, the spike case is excluded by parity. Hence for every `N>=N_j`, `E_N^{(s)}=1+\log N`, so
\[
L_N^{(s)}(t)=\exp(-t(1+\log N))=N^{-t}e^{-t}\longrightarrow 0.
\tag{4.1}
\]

(4) Let `s>0` be irrational. For odd `N`, `E_N^{(s)}=1+\log N`, so `L_N^{(s)}(t)=N^{-t}e^{-t}->0` along odd `N`; since `L_N>=0`, `liminf_N L_N^{(s)}(t)=0`. By Lemma 3.1, there are infinitely many even `N_*` with `alpha=s mod 1 notin B_{N_*}`. At each such `N_*`, `E_{N_*}^{(s)}=1`, so `L_{N_*}^{(s)}(t)=e^{-t}`. Since `L_N^{(s)}(t)<=e^{-t}` for all `N`, it follows that `limsup_N L_N^{(s)}(t)=e^{-t}`. As `e^{-t}>0`, the sequence is not convergent for any `t>0`. QED.

**Why parity gating is essential for the stronger conclusion.** In the untimed protected-cell family (`E=1` outside `B_N`, `E=1+\log N` inside `B_N`), a badly approximable irrational `alpha` satisfies `dist(alpha, F_N) >= c(alpha)/(9 N^{2/3}) > 1/N` for all large `N`, hence lies outside `B_N` eventually and converges to `e^{-t}` (which differs from the rational limit `0`, but is convergent). The concurrent adversarial report proves for this untimed family only the one-sided universal limsup `e^{-t}` and explicitly leaves open nonconvergence at every irrational. The parity rule forces every odd level to decay like `N^{-t}`, so `liminf=0` at every irrational, while the even plateau spikes force `limsup=e^{-t}` at every irrational. Thus the limit fails to exist at every irrational scale, including all badly approximable scales, resolving the stated residual positively.

---

## 5. Relation to the prior conull result and scope

The prior conull protected-cell construction used `g(N)=floor(sqrt N)` and the untimed rule (`E=1` outside `B_N`, `E=1+\log N` inside), and proved rational limit `0` and `limsup=e^{-t}` for Lebesgue-almost-every irrational. The concurrent adversarial report proves `liminf_N B_N = Q cap [0,1)` for that untimed family, upgrading the one-sided `limsup=e^{-t}` statement to every irrational, and records the residual question whether a floor-local family can converge at every rational while failing by nonconvergence at every irrational. The present report answers that residual positively by changing two things: the exact slow growth law `g(N)=floor(log_2 log_2 N)`, which makes all plateau witness levels even and admits the elementary exact bound (2.2); and the parity gating of the energy, which forces odd-level decay to `0` and upgrades the one-sided conclusion to a two-sided oscillation at every irrational scale.

**Scope guardrail.** This is an abstract positive trace-class diagonal family. It refutes abstract floor-local rational/irrational floor-correction continuity propagation principles in the strongest pointwise form, and it shows that rational convergence plus uniform tightness plus floor-locality can fail to control any irrational scale in either liminf or limsup. It is not an actual 4D SU(2) Wilson transfer operator, does not disprove actual-Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, or Smith `E`, and provides no Wilson-specific uniform floor-smoothing or derivative bound. Those actual-Wilson items remain `OPEN`.

---

## 6. Reproducible checks

All exact assertions are implemented in `checks.py` (pure Python 3 standard library: `math`, `fractions`, `decimal`, `sys`; deterministic; reads no files; no randomness). Run from the report directory:

```
python3 checks.py > checks.log
```

Final line of `checks.log`: `SUMMARY: PASS=6464 FAIL=0`.

Sections of `checks.py`:
- **S0:** inherited exact floor arithmetic: `c=1/8192=2^-13`, `c<2/137`, `3416/3425`; `L=6,s=1/2,N_0=1` witness; `s=1/6` variable-block boundary; `s=7/10,L=2,N_0=5` endpoint; exact chain criterion `P_K theta<1` surveyed over rational `s`, bases `N_0<=7`, and seven block tuples.
- **S1:** exact bit-length evaluation of `g(N)` vs definition for `N=1..200000`; plateau identities for `m=2..12`; exact `Q(g)` table and `0/1` increments; first thresholds for `Q*=1..8`; direct and bit-length certificates of `2^(2^Q)-2>2Q(2Q+1)` for `Q=4..256` plus negative control at `Q=3`; distinctness of unit fractions used in `m>=Q`.
- **S2:** first 20 rationals of (1.3); distinct-cell bound `|B_N cells|<=g(N)` and range checks for `N<=2000` and selected large `N`; rational protection at thresholds and at even/odd plateau representatives.
- **S3:** exact even plateau exclusion for all five sample irrationals at `m=2..13`; convergent plateau certificates `N_*>2Q q_{k+1}` and non-membership for feasible `Q=floor(q_{k+1}/2)<=6`; 80-digit `Decimal` verification of continued-fraction error bounds (3.4).
- **S4:** parity-gated rational eventual-high checks; odd-level high-energy identity; exact even-level outside-`B_N` census for `N<=4000` (counts `1999/2000`, `2000/2000`, `2000/2000`, `1998/2000`, `2000/2000` for the five irrationals); exact plateau witness table with bit lengths `4,32,128,2048,8192`; numerical trace values at `t=0.5,1,2`.
- **S5:** negative controls: `sqrt(2)-1` outside `B_N` at plateau levels (so the untimed family does not force `liminf=0`); `1/2` protected at plateau levels; exact `T_5=2^32`, `T_13=2^8192`; scope guards.

No external data or unlicensed material is used. The protected-cell construction and the `g(N)=floor(sqrt N)` conull mechanism are credited to the prior floor-local report; the continued-fraction best-approximation theorem and standard convergent error bounds are classical; the parity-gated family, exact plateau threshold arithmetic, and universal two-sided oscillation theorem are new here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
