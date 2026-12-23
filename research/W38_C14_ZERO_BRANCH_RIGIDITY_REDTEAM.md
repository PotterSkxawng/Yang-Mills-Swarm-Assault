# Campaign C14 X3 Red-Team: Zero-branch Wilson rigidity, character-chaos sign reversal, and higher-chaos maxima erratum

**Role:** Adversarial/Red-Team 3 (X3), Campaign C14 (higher chaos, SU(2) character chaos, intermediate laws, rigidity). **Date:** 2026-12-23.
**Checks:** `checks.py`, pure Python 3 standard library, exact `Fraction` arithmetic, deterministic, reads no files; `checks.log` = **66 PASS / 0 FAIL**.
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN` (all results below are finite single-plaquette/model-class statements; actual 4D SU(2) Wilson targets remain `OPEN`).

---

## 0. Verdict at a glance

1. **Wilson-rigidity zero-pattern `COUNTEREXAMPLE` (`PROVED` exact probability measures).** For every `c in (0, 1/25]`, let `a = sqrt(3c(1-c)/2)` and define the central probability measure on SU(2)
   \[
   \mu_c \;=\; (1-c)\,\mathrm{Haar} \;+\; 2a\,\chi_1\,d\mathrm{Haar} \;+\; \frac{c}{2}\delta_I+\frac{c}{2}\delta_{-I}.
   \]
   Its density part is `(1-c)+2a chi_1 >= 1-c-4a >= 0`, its atom weights are positive, and its total mass is `1`. Its normalized character ratios are
   \[
   r_1=a,\qquad r_{2k}=c\ (k\ge1),\qquad r_{2k+1}=0\ (k\ge1),
   \]
   and they satisfy the eliminated Bessel-recurrence invariant `W_n(r)=0` for **every** `n>=1`, yet `mu_c` is neither Haar, nor Wilson, nor supported on the centre. The rational extremal point `c=1/25`, `a=6/25` gives
   \[
   \mu_*=\frac{24}{25}(1+\cos\theta)\,d\mathrm{Haar}+\frac1{50}\delta_I+\frac1{50}\delta_{-I},
   \qquad (r_0,r_1,r_2,r_3,\ldots)=\Bigl(1,\frac6{25},\frac1{25},0,\frac1{25},0,\frac1{25},0,\ldots\Bigr),
   \]
   with `|r_n| <= 6/25 < 1` for all `n`. This refutes the unqualified claim that a probability measure on SU(2) with `W_n=0` for all `n>=1` is Wilson apart from centre-supported atomic laws (`|r_n|=1`). Absolute continuity of the *full* class measure (no nonzero centre atom), or tail decay `r_n -> 0`, is load-bearing; a nonzero density component plus centre atoms is not enough. The legal density-rigidity and nonzero-ratio classification statements are unaffected.

2. **Signed zero-branch `COUNTEREXAMPLE` (`PROVED` bounded sequences, not positive measures).** The bounded sequence `r=(1,a,0,a,0,a,...)` (`|a|<=1`) satisfies `W_n=0` for all `n>=1` but is the character sequence of the signed distribution `Haar + (a/2)(delta_I-delta_{-I})`, which has a negative atom `-a/2` at `-I` for `a>0`. Thus boundedness alone does not force Haar/Wilson on zero branches; positivity is independently essential. This also settles the bounded zero-pattern branch left `OPEN` in the the prior campaign rigidity work: zero branches are nonempty and realizable by positive measures.

3. **SU(2) character-chaos monotonicity `COUNTEREXAMPLE` (`PROVED` exact rational).** Pointwise positivity of a single-plaquette class density does **not** imply that higher character degrees add positive contributions to moments or variance. The strictly positive normalized density
   \[
   w(x)=1-\frac18\chi_2(x)=\frac98-\frac12x^2\ge\frac58>0,\qquad x=\cos\theta\in[-1,1],
   \]
   has character coefficients `t_0=1`, `t_1=0`, `t_2=-1/8`, `t_n=0` (`n>=3`). With `X=\chi_1`, fusion `X^2=\chi_0+\chi_2` and `X^4=2\chi_0+3\chi_2+\chi_4` gives
   \[
   E[X^2]=\frac78<1=E_{D\le1}[X^2],\qquad E[X^4]=\frac{13}8<2=E_{D\le1}[X^4],\qquad \mathrm{Var}_{\rm full}-\mathrm{Var}_{D\le1}=-\frac18<0.
   \]
   Thus first-character truncation is an **upper** bound here, reversing the sign found for the positive-positive-coefficient test density of the prior campaign work. The required strengthened hypothesis is coefficient positivity `t_n>=0` for all `n` (or an equivalent positive-definiteness condition), not pointwise positivity of `w`. The fusion-model projection residuals (group-theoretic) are unaffected.

4. **Product-Gaussian higher-chaos maxima erratum (`PROVED` exact rational, legal `L=8`, `n=2`).** Recomputing the exact product-Gaussian block sectors at the legal torus `L=8=2n+4`, `n=2`, `M=16`, the cumulative maxima through chaos `m=6` do **not** stay at the `m=2` anchor for all five SDPI/Gaussian constants, contrary to the blanket claim in the C14 F2 manifest. Exact values:
   \[
   \begin{array}{c|ccccc}
   m & \beta_{\rm SDPI} & \delta^2 & \varepsilon_D & \ell & \kappa\\ \hline
   1 & 1 & 0 & 0 & 0 & 0\\
   2 & 29/28 & 1/100 & 1/32 & 1/48 & 1/71\\
   3 & 23/22 & 29/3675 & 1/24 & 7/384 & 1/85\\
   4 & \mathbf{299/280} & 1/160 & \mathbf{1/16} & 1/48 & 11/1131\\
   5 & 883/840 & 559/117600 & 3/64 & 5/256 & 1/127\\
   6 & 353/336 & 1927/470400 & 3/64 & 7/384 & 1/127
   \end{array}
   \]
   Already `m=3` beats `m=2` for `beta_SDPI` (`23/22 > 29/28`) and `eps_D` (`1/24 > 1/32`), and `m=4` beats both again. At `L=8` the `m=2` anchor survives only for `delta^2`, `ell`, `kappa` through `m=6`. At the sub-legal torus `L=4` the cumulative maxima of all five quantities do remain at `m=2` through `m=12` (exact control verified). Hence "`m=2` anchors" is a finite-window/sub-legal observation, not a torus-uniform theorem.

---

## 1. Proofs and exact certificates

### 1.1 Convention and invariant

For a central probability measure `mu` on SU(2), let `chi_n` (`n=0,1,2,...` in doubled labels; `chi_n=U_n(cos theta)`, `chi_n(I)=n+1`, `int chi_n chi_m dHaar=delta_{nm}`) and `a_n=int chi_n dmu`, `r_n=a_n/(n+1)`, `r_0=1`, `|r_n|<=1`. The eliminated Bessel-recurrence invariant is
\[
W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}),\qquad n\ge1.
\]
Wilson laws `r_n=I_{n+1}(\beta)/I_1(\beta)` and centre mixtures `r_{2k}=1`, `r_{2k+1}=a` (`mu_a=((1+a)/2)delta_I+((1-a)/2)delta_{-I}`) satisfy `W_n=0` for all `n`.

### 1.2 Theorem A1 (positive zero-branch family; `PROVED`)

Let `0<c<=1/25`, `a=sqrt(3c(1-c)/2)`, and let `mu_c` be the central measure with density part `q(x)=1-c+2a chi_1(x)` relative to normalized Haar plus atoms `c/2` at `I` and `-I`.

**Positivity and normalization.** Since `chi_1=2x in [-2,2]`, `q(x) >= 1-c-4a`. Because `0<c<=1-c`, `a^2=(3/2)c(1-c) <= (3/2)c` and `a <= (1-c)/4` is equivalent (squaring, for `c<1`) to `24c <= 1-c`, i.e. `c <= 1/25`. Thus `q>=0` and `q` is not identically zero. `int q dHaar = 1-c`, atom mass `= c`, so `mu_c` is a probability measure.

**Character ratios.** For `n>=1`,
\[
a_n=\int q\,\chi_n\,d\mathrm{Haar}+\frac{c}{2}\bigl(\chi_n(I)+\chi_n(-I)\bigr)
= (1-c)\delta_{n0}+2a\delta_{n1}+c\,(1+(-1)^n)\frac{n+1}{2}
\]
using orthonormality of `chi_n` and `chi_1`. Dividing by `n+1` and using `a_1=2a` gives `r_1=a`, `r_{2k}=c` for `k>=1`, `r_{2k+1}=0` for `k>=1`.

**Invariant.** `W_1=2r_1(r_1-r_3)-3r_2(r_0-r_2)=2a^2-3c(1-c)=0` by the choice of `a`. For even `n>=2`: `r_n=r_{n+2}=c`, `r_{n+1}=0`, so both terms of `W_n` vanish (for `n=2`, the second term still contains `r_3=0`). For odd `n>=3`: `r_n=r_{n+2}=0` and `r_{n+1}=r_{n-1}=c` (for `n=3`, `r_2=r_4=c`), so both terms vanish. Hence `W_n=0` for all `n>=1`. ∎

**Consequences.** (i) `mu_c` is not Haar (`r_2=c!=0`), not Wilson for finite `beta` (Wilson `r_n -> 0` while `r_{2k}=c` persists), and not centre-supported (`r_2=c!=1`, `|r_n|<=max(a,c)<1`). (ii) At `c=1/25`, `a=6/25` is rational and extremal: `q(x)=(24/25)(1+x)` vanishes only at `x=-1`, and the ratios are `(1,6/25,1/25,0,1/25,0,...)`. For `0<c<1/25`, `q(x)>0` everywhere on `[-1,1]` strictly, but atoms remain. (iii) The prior density-rigidity theorem is untouched: our measure is not absolutely continuous. What we refute is the broader "probability measure + boundedness" classification; the required hypothesis is absolute continuity of the full class measure (no centre atom) or `r_n -> 0`, equivalently exclusion of the non-decaying even branch.

### 1.3 Proposition B1 (signed `k=2` bounded branch; `PROVED`)

For any `a in [-1,1]`, `r=(1,a,0,a,0,a,...)` satisfies `W_n=0` for all `n>=1`: for even `n`, `r_n=r_{n+2}=0` and `r_{n+1}=r_{n-1}=a`; for odd `n`, `r_n=r_{n+2}=a` and `r_{n+1}=r_{n-1}=0`. Its formal character distribution is `Haar + (a/2)(delta_I-delta_{-I})`, since the atom term has odd moments `(a/2)(n+1)(1-(-1))=a(n+1)`. For `a>0` it has negative weight `-a/2` at `-I`, hence is not a probability measure. So `|r_n|<=1` plus all `W_n=0` does not force Haar at zero branches; positivity of the measure is an independent hypothesis.

### 1.4 Counterexample C (positive density, negative `t_2`; `PROVED`)

Take `w(x)=1-(1/8)chi_2(x)`. Since `chi_2(x)=4x^2-1 in [-1,3]` on `[-1,1]`, `w(x)=9/8-x^2/2 >= 5/8>0`; `int w dHaar=1`. Its character coefficients are `t_n=int w chi_n dHaar=delta_{n0}-(1/8)delta_{n2}`. With `X=chi_1`, fusion gives `X^2=chi_0+chi_2`, `X^4=2chi_0+3chi_2+chi_4`, and `E[X]=t_1=0`. Therefore `E[X^2]=t_0+t_2=7/8`, `E[X^4]=2t_0+3t_2+t_4=13/8`, while the first-character truncation `D<=1` (`w_1=1+t_1 chi_1=1`) gives `E_{D<=1}[X^2]=1`, `E_{D<=1}[X^4]=2`. The variance gap is `-1/8`. Thus even strict pointwise positivity (`w>=5/8`) is insufficient for "higher character chaos adds nonnegative variance/moments"; the missing hypothesis is `t_n>=0` for all `n` (or positive-definiteness of the coefficient sequence). The prior positive density `1+sum_{n>=1}(1/4)2^{-n}chi_n` has all `t_n>0`, which is why its gaps were positive; that sign is a property of the chosen coefficients, not of positivity.

### 1.5 Product-Gaussian sector formulas and exact maxima erratum (`PROVED` / `COUNTEREXAMPLE`)

For the 1D product-Gaussian fine torus `M=2L`, coarse torus `L`, block side `2`, fine cube side `n'=2n`, coarse cube side `n`, a fix of block occupation `beta=(beta_0,...,beta_{L-1})`, `sum beta_y=m`, partitions `k_y in {0,...,beta_y}` into even/odd sites with weights `prod C(beta_y,k_y)/2^m`. Let `C` be the number of fine cube anchors whose length-`n'` interval meets the split support, `B` the number of coarse anchors whose length-`n` interval meets the occupied block set, `t_0=C/M`, `t_B=B/L`, `a=L/n`. The exact sector quantities are
\[
\beta_{\rm SDPI}=t_B E[t_0^{-1}],\quad
\delta^2=\frac{t_B}{a}\operatorname{Var}(t_0^{-1}),\quad
\varepsilon_D=1-\frac{E[t_0]}{t_B},\quad
\ell=\frac{a}{t_B}\operatorname{Var}(t_0),\quad
\kappa=1-\frac1{E[t_0]E[t_0^{-1}]}.
\]
Enumerating all `(beta,k)` with exact `Fraction` arithmetic reproduces all cited `L=4` (`m<=12`) and `L=8` (`m<=6`) anchors of the prior campaign/C14 reports, including `L=4` cumulative maxima `(15/14,1/100,1/16,1/48,1/71)` at `m=2` and `L=8` anchors `m=2`: `(29/28,1/100,1/32,1/48,1/71)`. At `L=8`:

- `m=3` maximizer for `beta_SDPI` is `(0,0,0,1,0,1,0,1)` with `23/22 > 29/28`; `eps_D=1/24 > 1/32`.
- `m=4` maximizer for `beta_SDPI` is `(0,1,0,1,0,1,0,1)` with `299/280 > 29/28`; `eps_D=1/16 > 1/32`; `ell=1/48` ties `m=2`.
- `delta^2`, `ell`, `kappa` retain their `m=2` maxima through `m=6` (`1/100`, `1/48`, `1/71`).

Hence the `m=2` cumulative-max statement is false at legal `L=8` for `beta_SDPI` and `eps_D`, and higher chaos (`m=3,4`) dominates the first chaos and the `m=2` anchor there. Because `L=4<2n+4=8` is outside the legal window, the `L=4` `m<=12` cumulative-max table is a sub-legal finite-window fact and must not be quoted as uniform in `L`. This is a `COUNTEREXAMPLE` to the blanket cumulative-max reading, while the exact finite-table arithmetic itself survives.

---

## 2. Red-team consequences for C14 claims and hypotheses

1. **Wilson rigidity.** Strengthen the statement to: a central probability measure on SU(2) with `W_n=0` for all `n>=1` is Wilson (or Haar/centre) **provided** either `r_n != 0` for all `n>=1` and `|r_n|<=1`, or the full measure has no centre atom (equivalently `r_n -> 0`, or absolute continuity). The zero-pattern branch cannot be dismissed by boundedness: `mu_c` is an explicit positive counterexample with `r_3=0` and non-decaying even ratios. A single-plaquette `W_n` test does not separate general intermediate positive laws from Wilson; only the no-atom/tail-decay version does.
2. **SU(2) character chaos.** Any monotonicity claim for higher-character truncations (e.g. "`D<=1` is a lower bound for moments/variance") must include `t_n>=0` for all character coefficients (or an equivalent positivity/positive-definiteness hypothesis). Pointwise density positivity is insufficient: `w=1-(1/8)chi_2` reverses the variance and fourth-moment signs exactly. The group-theoretic fusion-model rank/PSD statements do not use this monotonicity and survive.
3. **Higher-chaos SCPI/Gaussian tables.** Correct the C14 F2 manifest summary: at legal `L=8`, cumulative maxima through `m=6` do NOT stay at the `m=2` anchor for `beta_SDPI` and `eps_D`; the first crossing is already `m=3`, with `m=4` maximal in the tested range. Only `delta^2`, `ell`, `kappa` keep `m=2` anchors at `L=8` through `m=6`; all five keep `m=2` anchors at sub-legal `L=4` through `m=12`. No actual 4D Wilson all-chaos/SDPI bound follows.
4. **Actual 4D Wilson status.** All actual 4D SU(2) Wilson SDPI, all-chaos `H2`, compressed `kappa=O(1/n'^2)`, intermediate-law rigidity, and Clay targets remain `OPEN`; none of the finite single-plaquette or 1D Gaussian results above is a 4D Wilson theorem.

---

## 3. Reproducibility

- `checks.py`: self-contained pure-Python 3 stdlib, exact `Fraction` arithmetic, no file reads, deterministic. Run `python3 checks.py`; `checks.log` reports `SUMMARY PASS=66 FAIL=0`.
- Section A: exact positivity/normalization of `mu_c` at `c=1/25,a=6/25`; moment integration `a_n=...` for `n<=12`; `W_n=0` for `n<=120`; non-Wilson/non-centre/non-Haar checks; general-family boundary `2a^2=3c(1-c)` and strict-positivity check at `c=1/100`.
- Section B: exact `W_n=0` for signed `k=2` branch and signed-measure moment identity.
- Section C: exact positive density `w=1-(1/8)chi_2`, positivity `w>=5/8`, exact coefficients `t_2=-1/8`, fusion moments and negative variance/moment gaps.
- Section D: independent exact product-Gaussian enumeration; `L=4` anchors/cumulative maxima through `m=12`; `L=8` table through `m=6`; explicit exact rational `m=3,4 > m=2` counterexamples for `beta_SDPI` and `eps_D`.
- All files are in this slot's working directory only; shared sources and `the public repository` were read-only. No external code or data was copied.

## 4. Status table

| Item | Result | Label |
|---|---|---|
| Positive zero-branch family `mu_c`, `c in (0,1/25]`, `W_n=0` all `n`, non-Wilson/non-centre | Exact construction + proof; rational point `c=1/25,a=6/25` verified `n<=120` | `PROVED` / `COUNTEREXAMPLE` (to unqualified probability-measure rigidity) |
| Signed bounded branch `(1,a,0,a,0,...)` with `W_n=0` all `n`, not positive for `a>0` | Exact identity; negative atom `-a/2` | `PROVED` |
| Positive density `w=1-(1/8)chi_2` with `t_2=-1/8`, reversed variance/moment gaps | Exact rational values `7/8<1`, `13/8<2`, gap `-1/8` | `COUNTEREXAMPLE` (to positivity-only truncation monotonicity) |
| Product-Gaussian `L=8` cumulative maxima at `m=3,4` beat `m=2` for `beta_SDPI`, `eps_D` | Exact `23/22>29/28`, `299/280>29/28`, `1/24>1/32`, `1/16>1/32` | `COUNTEREXAMPLE` (to blanket `m=2` anchor claim) |
| Product-Gaussian `L=4` cumulative maxima through `m=12` at `m=2`; `L=8` `delta^2,ell,kappa` through `m=6` | Exact enumeration reproduces all anchors | `PROVED` (finite exact arithmetic) |
| Actual 4D SU(2) Wilson all-chaos/SDPI/rigidity/mass gap | No 4D assertion; all remain `OPEN` | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
